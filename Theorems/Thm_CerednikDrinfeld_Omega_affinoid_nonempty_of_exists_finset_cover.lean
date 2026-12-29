module
public import Definitions.Def_CerednikDrinfeld_DrinfeldHolomorphic
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_Omega_affinoid_nonempty_of_exists_finset_cover
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CerednikDrinfeld.Omega

theorem CerednikDrinfeld.Omega.affinoid_nonempty_of_exists_finset_cover
    (K₀ : Type) [Field K₀] (K : Type) [Field K] [Algebra K₀ K]
    {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀] [IsAlgClosed K]
    (ϖ : PseudoUniformizer K₀ K) (n : ℕ)
    (hfin : ∃ T : Finset K₀, ∀ a : K₀,
      Valued.v (algebraMap K₀ K a) ≤ (Valued.v (algebraMap K₀ K ϖ.ϖ))⁻¹ ^ n →
        ∃ t ∈ T, Valued.v (algebraMap K₀ K a - algebraMap K₀ K t) < (Valued.v (algebraMap K₀ K ϖ.ϖ)) ^ n) :
    (affinoid ϖ n).Nonempty := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_Omega_affinoid_nonempty_of_exists_finset_cover.solution
