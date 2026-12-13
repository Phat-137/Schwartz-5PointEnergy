module

public import FivePointEnergy.PaperV4.B43Blocks
public meta import FivePointEnergy.PaperV4.B43Pairing
public meta import FivePointEnergy.PaperV4.B43Table
import Lean

/-! Read the already generated numerator table and bind its independently
checked integer arithmetic to the coefficient type in Lemma 6.12. -/

public meta section

namespace FivePointEnergy.PaperV4

open Lean Meta Elab Command

private instance : Inhabited B43Term := ⟨⟨⟨0,0,0,0⟩,0⟩⟩

private def readRows (path : System.FilePath) : IO (Array B43Term) := do
  let source ← IO.FS.readFile path
  let mut rows := #[]
  let mut last := none
  for line in source.splitOn "\n" do
    let line := line.trimAscii.toString
    if line.isEmpty then continue
    let [a,b,c,d,n] := line.splitOn "\t" |
      throw (IO.userError "Expected four exponents and an integer coefficient")
    let some a := a.toNat? | throw (IO.userError "Invalid a exponent")
    let some b := b.toNat? | throw (IO.userError "Invalid b exponent")
    let some c := c.toNat? | throw (IO.userError "Invalid c exponent")
    let some d := d.toNat? | throw (IO.userError "Invalid d exponent")
    let some n := n.toInt? | throw (IO.userError "Invalid coefficient")
    let row : B43Term := ⟨⟨a,b,c,d⟩,n⟩
    if !row.inRange || n == 0 || last.any (· ≥ row.key) then
      throw (IO.userError "Invalid or unsorted term in the numerator table")
    rows := rows.push row
    last := some row.key
  return rows

private def termExpr (row : B43Term) : Expr :=
  mkApp2 (mkConst ``B43Term.mk)
    (mkAppN (mkConst ``B43Exponent.mk)
      #[mkNatLit row.exponent.a, mkNatLit row.exponent.b, mkNatLit row.exponent.c, mkNatLit row.exponent.d])
    (mkIntLit row.coefficient)

private def listTy : Expr := mkApp (mkConst ``List [.zero]) (mkConst ``B43Term)
private def truth : Expr := mkConst ``Bool.true
private def refl (ty x : Expr) : Expr := mkApp2 (mkConst ``Eq.refl [.succ .zero]) ty x
private def reflTrue : Expr := refl (mkConst ``Bool) truth

private def recordDef (n : Name) (type value : Expr) : CommandElabM Expr := do
  liftCoreM <| addDecl (.defnDecl {
    name := n
    levelParams := []
    type
    value
    hints := .regular 1
    safety := .safe
  }) (forceExpose := true)
  return mkConst n

private def recordThm (n : Name) (value : Expr) : CommandElabM Expr := do
  let type ← liftTermElabM <| inferType value
  liftCoreM <| addDecl (.thmDecl { name := n, levelParams := [], type, value })
  return mkConst n

private def signedShift (n : Int) (bits : Nat) : Int :=
  if n < 0 then -(Int.ofNat (n.natAbs <<< bits)) else Int.ofNat (n.natAbs <<< bits)

private def normalizedPack (rows : Array B43Term) : Int := Id.run do
  let mut acc := 0
  let mut prev := rows.back!.key
  for row in rows.reverse do
    acc := row.coefficient + signedShift acc (512*(prev-row.key))
    prev := row.key
  return acc

private structure Block where
  rows : Expr
  low : Nat
  high : Nat
  norm : Expr
  removed : Expr
  packed : Expr
  proof : Expr
  clean : Expr
  cleanProof : Expr
  deriving Inhabited

private def appendRows (left right : Expr) : Expr :=
  mkApp3 (mkConst ``List.append [.zero]) (mkConst ``B43Term) left right

private def makeBlock (stem : Name) (rows : Array B43Term) : CommandElabM Block := do
  let low := rows[0]!.key
  let high := rows.back!.key
  let norm := mkNatLit <| rows.foldl (fun acc row => acc+row.coefficient.natAbs) 0
  let removed := mkNatLit <| rows.foldl (fun acc row =>
    acc + b43RemovedIndicator row.coefficient) 0
  let packed := mkIntLit (normalizedPack rows)
  let raw ← liftTermElabM <| mkListLit (mkConst ``B43Term) (rows.toList.map termExpr)
  let rowDecl ← recordDef (stem ++ `rows) listTy raw
  let proof ← recordThm (stem ++ `checked) (mkAppN (mkConst ``b43_make_horner_block)
    #[rowDecl, mkNatLit low, mkNatLit high, norm, removed, packed,
      reflTrue, reflTrue, reflTrue, reflTrue, refl (mkConst ``Nat) norm,
      refl (mkConst ``Nat) removed, refl (mkConst ``Int) packed])
  let cleaned := (rows.map B43Term.rounded).filter (·.coefficient != 0)
  let cleanRaw ← liftTermElabM <| mkListLit (mkConst ``B43Term) (cleaned.toList.map termExpr)
  let clean ← recordDef (stem ++ `clean) listTy cleanRaw
  let cleanType := mkApp3 (mkConst ``Eq [.succ .zero]) listTy
    (mkApp (mkConst ``b43UncompensatedRows) rowDecl) clean
  let cleanProofName := stem ++ `cleanProof
  liftCoreM <| addDecl (.thmDecl {
    name := cleanProofName, levelParams := [], type := cleanType, value := refl listTy clean })
  return ⟨rowDecl,low,high,norm,removed,packed,proof,clean,mkConst cleanProofName⟩

private def combine (stem : Name) (x y : Block) : CommandElabM Block := do
  let rows ← recordDef (stem ++ `rows) listTy (appendRows x.rows y.rows)
  let norm := mkApp2 (mkConst ``Nat.add) x.norm y.norm
  let removed := mkApp2 (mkConst ``Nat.add) x.removed y.removed
  let packed := mkApp2 (mkConst ``Int.add) x.packed <|
    mkApp2 (mkConst ``Int.mul)
      (mkApp2 (mkConst ``Int.pow) (mkConst ``b43BlockRadix)
        (mkApp2 (mkConst ``Nat.sub) (mkNatLit y.low) (mkNatLit x.low)))
      y.packed
  let proof ← recordThm (stem ++ `checked) (mkAppN (mkConst ``b43_merge_checked)
    #[x.rows, y.rows, mkNatLit x.low, mkNatLit x.high, x.norm, x.removed,
      mkNatLit y.low, mkNatLit y.high, y.norm, y.removed, x.packed, y.packed,
      reflTrue, reflTrue, reflTrue, x.proof, y.proof])
  let clean ← recordDef (stem ++ `clean) listTy (appendRows x.clean y.clean)
  let cleanProof ← recordThm (stem ++ `cleanProof) (mkAppN (mkConst ``b43_rounding_join)
    #[x.rows, y.rows, x.clean, y.clean, x.cleanProof, y.cleanProof])
  return ⟨rows,x.low,y.high,norm,removed,packed,proof,clean,cleanProof⟩

/-- Compile the concrete numerator into typed row and packed-equality declarations. -/
elab "#certify_b43_coefficients " table:str : command => do
  -- The table path is relative to the Lean source invoking this command.
  let some dir := (System.FilePath.mk (← getFileName)).parent
    | throwError "Cannot locate the B43 source directory"
  let rows ← readRows (dir / table.getString)
  if rows.size != 102218 then throwError "Expected the original 102218-term numerator table"
  let start ← IO.monoMsNow
  let stem ← getCurrNamespace
  let root := stem ++ `B43CoefficientsChecked
  let mut blocks := #[]
  let chunk := 128
  let blockCount := (rows.size+chunk-1)/chunk
  for i in [:blockCount] do
    let block ← makeBlock ((root ++ `leaf).num i) (rows.extract (i*chunk) ((i+1)*chunk))
    blocks := blocks.push block
    if i == 0 || (i+1)%25 == 0 then
      let out ← IO.getStdout
      out.putStrLn s!"B43 typed data: {i+1}/{blockCount} blocks"
      out.flush
  let mut level := 0
  while blocks.size > 1 do
    let mut next := #[]
    for i in [:(blocks.size+1)/2] do
      if 2*i+1 < blocks.size then
        next := next.push (← combine (((root ++ `join).num level).num i) blocks[2*i]! blocks[2*i+1]!)
      else
        next := next.push blocks[2*i]!
    blocks := next
    level := level+1
  let block := blocks[0]!
  let sourceName := root ++ `rawRows
  let sourceRows ← recordDef sourceName listTy block.rows
  let hn ← recordThm (root ++ `noDuplicate) (mkAppN (mkConst ``b43_block_nodup)
    #[sourceRows, mkNatLit block.low, mkNatLit block.high, block.norm, block.removed,
      block.packed, block.proof])
  let _ := hn
  let _ ← recordDef (root ++ `roundedRows) listTy
    (appendRows block.clean (mkConst ``b43CompensationRows))
  let _ ← recordThm (root ++ `checkedRounding) (mkAppN (mkConst ``b43_rounding_complete)
    #[sourceRows, block.clean, block.cleanProof])
  let organized := mkApp2 (mkConst ``Int.mul) (mkIntLit 65536)
    (mkApp2 (mkConst ``Int.mul)
      (mkApp2 (mkConst ``Int.pow) (mkConst ``b43BlockRadix) (mkNatLit block.low)) block.packed)
  let data := mkAppN (mkConst ``b43_data_of_checked_block_decide)
    #[sourceRows, mkNatLit block.low, mkNatLit block.high, block.norm, block.removed, block.packed,
      block.proof, reflTrue, refl (mkConst ``Nat) (mkNatLit 37760), refl (mkConst ``Int) organized]
  let _ ← recordDef (root ++ `data) (mkConst ``B43CoefficientData) data
  logInfo s!"B43 typed numerator, range, uniqueness and rounding checked in {(← IO.monoMsNow)-start} ms"

end FivePointEnergy.PaperV4
