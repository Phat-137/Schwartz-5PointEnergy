import argparse
import json
from fractions import Fraction
from itertools import combinations
from pathlib import Path

parser=argparse.ArgumentParser()
parser.add_argument("input", type=Path)
parser.add_argument("output", type=Path)
args=parser.parse_args()
doc=json.loads(args.input.read_text(encoding="utf-8-sig"))
sample=doc["fixtures"][0]
edges=list(combinations(range(5),2))
local_edges=list(combinations(range(4),2))
bounds=[[Fraction(x) for x in b] for b in sample['bounds']]
def rat(x):
    f=Fraction(x)
    return f"({f.numerator} / {f.denominator} : ℚ)"
def real(x):
    f=Fraction(x)
    return f"({f.numerator} / {f.denominator} : ℝ)"
slots=[]
for i,j in edges:
    slots.append((f'chordBase x {i} {j}', f'base_mem hx {i} {j}'))
for i,j in edges:
    slots.append((f'chordBase x {i} {j} ^ 3', f'cube_mem x {i} {j}'))
for i in range(4):
    for k in range(3):
        slots.append((f'coord x {i} {k}', f'coord_mem hx {i} {k}'))
for i,j in local_edges:
    for k in range(3):
        slots.append((f'product x {i} {j} {k}', f'product_mem hx {i} {j} {k}'))
assert len(slots)==50
emit=[
 'import FivePointEnergy.Tasks.G6.GeometryDual.Cubic',
 'import FivePointEnergy.Tasks.G6.Batches.g3_root0_1023031.Base',
 'import Mathlib.Tactic.FinCases',
 'import Mathlib.Tactic.NormNum',
 '',
 'open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6',
 'open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic',
 '',
 'namespace FivePointEnergy.G6.GeometryDual.CubicFixture',
 'noncomputable section',
 '',
 'private def box : Block := ![']
for index,row in enumerate(sample['boxGrid']):
    emit.append('  ⟨'+', '.join(f'{v} / {doc["grid"]}' for v in row)+'⟩'
                + (',' if index+1 < len(sample['boxGrid']) else ''))
emit+= [']', 'private def lo : Fin 50 → ℚ := ![' +', '.join(rat(b[0]) for b in bounds)+']',
        'private def hi : Fin 50 → ℚ := ![' +', '.join(rat(b[1]) for b in bounds)+']',
        'private def objective : Fin 50 → ℚ := sparse ['+', '.join(f'({i},1)' for i in range(10,20))+']',
        'private def values (x : Configuration) : Fin 50 → ℝ := !['+',\n  '.join(s[0] for s in slots)+']',
        '',
        'private theorem widen {b : ℚ × ℚ} {v : ℝ} {l h : ℚ}',
        '    (hbound : (b.1 : ℝ) ≤ v ∧ v ≤ (b.2 : ℝ))',
        '    (hl : l ≤ b.1) (hh : b.2 ≤ h) : (l : ℝ) ≤ v ∧ v ≤ (h : ℝ) :=',
        '  ⟨(Rat.cast_le.mpr hl).trans hbound.1, hbound.2.trans (Rat.cast_le.mpr hh)⟩',
        '',
        'private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :',
        '    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) := by',
        '  fin_cases i'
        ]
for i,(expr,lemma) in enumerate(slots):
    emit.append(f'  · change (lo {i} : ℝ) ≤ {expr} ∧ {expr} ≤ (hi {i} : ℝ)')
    if 10<=i<20:
        emit.append(f'    have h := {lemma}')
        emit.append('    simpa [lo, hi] using h')
    else:
        emit.append(f'    exact widen ({lemma}) (by decide +kernel) (by decide +kernel)')
names=[]
for n,t in enumerate(sample['witness']):
    row=f'r{n}'
    names.append(row)
    entries=t['entries']
    assert all(isinstance(e,list) for e in entries)
    common=', '.join(f'({i}, {rat(v)})' for i,v in entries)
    emit+=['', f'private def {row} : Term ℚ 50 := ⟨⟨sparse [{common}], {rat(t["rhs"])}⟩, {rat(t["multiplier"])}⟩',
      f'private theorem {row}_valid (x : Configuration) (_hx : Contains box x) :',
      f'    ({row}.row.rhs : ℝ) ≤ dot (fun i => ({row}.row.weights i : ℝ)) (values x) := by',
      f'  change ({rat(t["rhs"])} : ℝ) ≤ dot (fun i => (sparse [{common}] i : ℝ)) (values x)',
      f'  rw [dot_sparse]',
      '  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]',
      f'  change ({rat(t["rhs"])} : ℝ) ≤ '+ ' + ('.join(f'({rat(v)} : ℝ) * ({slots[i][0]})' for i,v in entries)+' + (0'+')'*len(entries)]
    tag,*a=t['label']
    if tag=='tan':
        e,p=a
        i,j=edges[e]
        emit.append(f'  have h := tangent x {i} {j} (t := {real(p)}) (by norm_num)')
        emit+=['  norm_num at h ⊢', '  linarith only [h]']
    elif tag=='identity':
        e,sgn=a
        i,j=edges[e]
        theorem='north_eq' if j==4 else 'pair_eq'
        arg='' if j==4 else f' {j}'
        emit.append(f'  have h := {theorem} x {i}{arg}')
        emit+=['  norm_num at *', '  linarith only [h]']
    elif tag=='mc':
        i,j,k,sgn,l,h=a
        li,ui=bounds[20+3*i+k]
        lj,uj=bounds[20+3*j+k]
        truecase={(1,li,lj):'.1',(1,ui,uj):'.2.1',(-1,ui,lj):'.2.2.1',(-1,li,uj):'.2.2.2'}
        case=truecase[(sgn,Fraction(l),Fraction(h))]
        emit.append(f'  have h1 := valueBounds x _hx {20+3*i+k}')
        emit.append(f'  have h2 := valueBounds x _hx {20+3*j+k}')
        emit.append(f'  change (lo {20+3*i+k} : ℝ) ≤ coord x {i} {k} ∧ coord x {i} {k} ≤ (hi {20+3*i+k} : ℝ) at h1')
        emit.append(f'  change (lo {20+3*j+k} : ℝ) ≤ coord x {j} {k} ∧ coord x {j} {k} ≤ (hi {20+3*j+k} : ℝ) at h2')
        emit.append(f'  have h := (productRows h1 h2){case}')
        emit+=['  dsimp [product]','  norm_num [lo, hi] at h ⊢','  linarith only [h]']
    else:
        raise ValueError(t)
emit+=['', 'private def terms : List (Term ℚ 50) := ['+', '.join(names)+']',
 'private theorem admissible (x : Configuration) (hx : Contains box x) :',
 '    ∀ t ∈ terms, (t.row.rhs : ℝ) ≤ dot (fun i => (t.row.weights i : ℝ)) (values x) := by',
 '  intro t ht',
 '  simp only [terms, List.mem_cons, List.not_mem_nil, or_false] at ht',
 '  rcases ht with ' + ' | '.join('rfl' for _ in names),
 *[f'  · exact {name}_valid x hx' for name in names],
 '', 'set_option maxRecDepth 4096 in',
 'private theorem arithmetic : check lo hi objective terms 51 = true := by',
 '  decide +kernel',
 '',
 'set_option maxRecDepth 4096 in',
 'theorem certificate : StrictOnBlock .g3 box := by',
 '  intro x hx _',
 '  have h := check_sound lo hi objective (values x) terms 51',
 '    (valueBounds x hx) (admissible x hx) arithmetic',
 '  rw [PotentialId.tbpEnergy_eq, energy_eq]',
 '  change (51 : ℝ) < dot (fun i => (sparse ['+', '.join(f'({i},1)' for i in range(10,20))+'] i : ℝ)) (values x) at h',
 '  rw [dot_sparse] at h',
 '  simpa [values, add_assoc] using h',
 '',
 'private def address : List (Fin 7 × Bool) := ['+
   ', '.join(f'({axis}, {str(bool(side)).lower()})' for axis,side in sample['address'])+']',
 'private theorem rect_ext {r s : Rect} (hx0 : r.xlo = s.xlo) (hx1 : r.xhi = s.xhi)',
 '    (hy0 : r.ylo = s.ylo) (hy1 : r.yhi = s.yhi) : r = s := by',
 '  cases r',
 '  cases s',
 '  simp_all',
 'open FivePointEnergy.Tasks.G6.Batches.g3_root0_1023031 (checkedRoot boxAt)',
 'open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)',
]
scale=doc['grid']
base=[(scale,13*scale//8,0,0),(-scale,0,-scale,0),(-2*scale,-scale,0,scale),(-scale,0,0,scale)]
def box_literal(rects):
    return '!['+', '.join('⟨'+', '.join(f'{v}/{scale}' for v in r)+'⟩' for r in rects)+']'
emit+=['private def stage0 : Block := '+box_literal(base),
       'private theorem stage0_eq : checkedRoot = stage0 := by',
       '  funext i', '  fin_cases i <;> apply rect_ext <;> decide +kernel']
for k,(axis,side) in enumerate(sample['address'],start=1):
    point=(axis+1)//2
    field=2 if axis!=0 and axis%2==0 else 0
    rect=list(base[point])
    assert (rect[field]+rect[field+1])%2==0
    rect[field if side else field+1]=(rect[field]+rect[field+1])//2
    base[point]=tuple(rect)
    new=f'stage{k}'
    emit.append(f'private def {new} : Block := '+box_literal(base))
    emit += [f'private theorem stage{k}_eq : child stage{k-1} {axis} {str(bool(side)).lower()} = {new} := by',
             '  funext i', '  fin_cases i <;> apply rect_ext <;> decide +kernel']
assert all(a<=x<=y<=b and c<=u<=v<=d
   for (x,y,u,v),(a,b,c,d) in zip(base,sample['boxGrid']))
last=f"stage{len(sample['address'])}"
emit += [
 f'private theorem box_decoded : boxAt address = {last} := by',
 '  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]',
 '  rw ['+', '.join(f'stage{k}_eq' for k in range(len(sample['address'])+1))+']',
 'theorem adoptedAddress : StrictOnBlock .g3',
 '    (FivePointEnergy.Tasks.G6.Batches.g3_root0_1023031.boxAt address) := by',
 '  rw [box_decoded]',
 '  intro x hx hd',
 f'  have hs (i : Fin 4) : subrect ({last} i) (box i) = true := by',
 '    fin_cases i <;> decide +kernel',
 '  exact certificate x (fun i => subrect_sound (hs i) (hx i)) hd',
 '',
 '#print axioms certificate',
 '#print axioms adoptedAddress',
 '',
 'end',
 'end FivePointEnergy.G6.GeometryDual.CubicFixture',
 '']
args.output.write_text('\n'.join(emit),encoding='utf-8')
