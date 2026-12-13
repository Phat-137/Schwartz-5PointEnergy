module

public import FivePointEnergy.PaperV4.B43ProofCommand

@[expose] public section

namespace FivePointEnergy.PaperV4.B43Actual

set_option maxRecDepth 30000
set_option maxHeartbeats 0
set_option exponentiation.threshold 1000000
set_option Elab.async false

#certify_b43_coefficients "Paper/FivePointEnergy/PaperV4/B43/phi.tsv"

end FivePointEnergy.PaperV4.B43Actual
