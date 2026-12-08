// Fast rejection of sparse dual witnesses before exact rational verification.
#include <algorithm>
#include <array>
#include <chrono>
#include <cmath>
#include <iomanip>
#include <iostream>
#include <stdexcept>
#include <vector>

struct Product {
    int variable;
    long double coefficient;
};

struct Term {
    long double multiplier;
    long double rhs;
    std::vector<Product> products;
};

struct Witness {
    unsigned id;
    long double threshold;
    std::array<std::array<long double, 2>, 50> bounds;
    std::vector<Term> terms;
};

long double lower_bound(const Witness& witness) {
    std::array<long double, 50> residual{};
    std::fill(residual.begin() + 10, residual.begin() + 20, 1);
    long double lower = 0;
    for (const auto& term : witness.terms) {
        if (term.multiplier == 0) continue;
        lower += term.multiplier * term.rhs;
        for (const auto& product : term.products)
            residual[product.variable] -= term.multiplier * product.coefficient;
    }
    for (std::size_t i = 0; i < witness.bounds.size(); ++i)
        lower += residual[i] * witness.bounds[i][residual[i] >= 0 ? 0 : 1];
    return lower;
}

int main(int argc, char** argv) {
    try {
        if (argc > 3 || (argc == 3 && std::string(argv[2]) != "--prune"))
            throw std::runtime_error("usage: dual [run-count] [--prune]");
        const unsigned repeats = argc >= 2 ? std::stoul(argv[1]) : 1;
        const bool prune = argc == 3;
        if (repeats == 0) throw std::runtime_error("run-count must be positive");
        std::vector<Witness> fixtures;
        Witness witness{};
        std::size_t size;
        while (std::cin >> witness.id) {
            if (!(std::cin >> witness.threshold >> size) || !std::isfinite(witness.threshold) || size > 1000)
                throw std::runtime_error("invalid candidate header");
            for (auto& bounds : witness.bounds)
                if (!(std::cin >> bounds[0] >> bounds[1]) || bounds[0] > bounds[1])
                    throw std::runtime_error("invalid variable bounds");
            witness.terms.resize(size);
            for (auto& term : witness.terms) {
                if (!(std::cin >> term.multiplier >> term.rhs >> size) || term.multiplier < 0 || size > 50)
                    throw std::runtime_error("invalid dual term");
                term.products.resize(size);
                for (auto& p : term.products)
                    if (!(std::cin >> p.variable >> p.coefficient) || p.variable < 0 || p.variable >= 50)
                        throw std::runtime_error("invalid variable index");
            }
            fixtures.push_back(witness);
        }
        if (!std::cin.eof() || fixtures.empty()) throw std::runtime_error("invalid or empty input");

        std::vector<long double> margins(fixtures.size());
        std::vector<std::vector<std::size_t>> drops(fixtures.size());
        const auto started = std::chrono::steady_clock::now();
        for (unsigned run = 0; run < repeats; ++run) {
            for (std::size_t i = 0; i < fixtures.size(); ++i) {
                const auto& original = fixtures[i];
                margins[i] = lower_bound(original) - original.threshold;
                if (!prune || margins[i] <= 0 || original.terms.empty()) continue;
                auto proposal = original;
                auto& omitted = drops[i];
                omitted.clear();
                std::vector<std::size_t> order(proposal.terms.size());
                for (std::size_t j = 0; j < order.size(); ++j) order[j] = j;
                std::stable_sort(order.begin(), order.end(), [&](auto a, auto b) {
                    return original.terms[a].multiplier < original.terms[b].multiplier;
                });
                const auto limit = std::max(margins[i] / 2, 1e-9L * (1 + std::abs(original.threshold)));
                for (const auto row : order) {
                    const auto multiplier = proposal.terms[row].multiplier;
                    proposal.terms[row].multiplier = 0;
                    const auto new_margin = lower_bound(proposal) - original.threshold;
                    if (new_margin > limit) {
                        omitted.push_back(row);
                        margins[i] = new_margin;
                    } else {
                        proposal.terms[row].multiplier = multiplier;
                    }
                }
            }
        }
        const auto elapsed = std::chrono::steady_clock::now() - started;
        std::size_t selected = 0;
        for (std::size_t i = 0; i < fixtures.size(); ++i) {
            if (margins[i] <= 1e-10L * (1 + std::abs(fixtures[i].threshold))) continue;
            std::cout << fixtures[i].id;
            for (const auto omitted : drops[i]) std::cout << ' ' << omitted;
            std::cout << '\n';
            ++selected;
        }
        std::cerr << std::setprecision(8) << "rows=" << fixtures.size()
                  << " repeats=" << repeats << " candidates=" << selected << " meanScreenSeconds="
                  << std::chrono::duration<double>(elapsed).count() / repeats << '\n';
    } catch (const std::exception& error) {
        std::cerr << error.what() << '\n';
        return 1;
    }
}
