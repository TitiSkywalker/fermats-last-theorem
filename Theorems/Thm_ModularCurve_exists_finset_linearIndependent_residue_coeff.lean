module
public import Mathlib
public import Definitions.Def_ModularCurve_ArithmeticGalois
public import Definitions.Def_FLTPrelim_Ramification
public import P2M.Util
public import P2M.Sol.S_ModularCurve_exists_finset_linearIndependent_residue_coeff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open AlgebraicCurve ModularCurve
theorem ModularCurve.exists_finset_linearIndependent_residue_coeff (N : ℕ) [NeZero N] {r : ℕ}
    (s : Fin r → modularFunctionFieldBar N) (hs : LinearIndependent (AlgebraicClosure ℚ) s) :
    ∃ S : Finset ℕ, (∀ p ∈ S, p.Prime) ∧
      ∀ (ℓ : ℕ), ℓ.Prime → ℓ ∉ S → ∀ (A : ValuationSubring (AlgebraicClosure ℚ)), A.LiesOverPrime ℓ →
        ∀ hint : ∀ (i : Fin r) (k : ℤ), ((s i : LaurentSeries (AlgebraicClosure ℚ)).coeff k) ∈ A,
          LinearIndependent (IsLocalRing.ResidueField A)
            (fun i : Fin r => fun k : ℤ => IsLocalRing.residue A ⟨_, hint i k⟩) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_exists_finset_linearIndependent_residue_coeff.solution
