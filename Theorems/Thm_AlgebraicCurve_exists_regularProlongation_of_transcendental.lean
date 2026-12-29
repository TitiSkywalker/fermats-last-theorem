module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_RegularProlongation
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_exists_regularProlongation_of_transcendental
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open AlgebraicCurve IsLocalRing

theorem AlgebraicCurve.exists_regularProlongation_of_transcendental
    {L : Type*} [Field L] [IsAlgClosed L] (A : ValuationSubring L)
    {F : Type*} [Field F] [Algebra L F]
    (f : F) (htrL : Transcendental L f)
    [Algebra.IsAlgebraic (IntermediateField.adjoin L ({f} : Set F)) F] :
    ∃ (W : ValuationSubring F)
      (_ : Algebra (IsLocalRing.ResidueField A) (IsLocalRing.ResidueField W))
      (R : RegularProlongation A F (IsLocalRing.ResidueField W)),
      R.integers = W ∧ ∃ hfR : f ∈ R.integers,
        Transcendental (IsLocalRing.ResidueField A) (R.residue ⟨f, hfR⟩) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_exists_regularProlongation_of_transcendental.solution
