module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_DivisorClassGroup
public import Definitions.Def_AlgebraicCurve_Repartitions
public import Definitions.Def_AlgebraicCurve_IsCurveOver
public import Definitions.Def_AlgebraicCurve_AdelicIndex
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_RROpens_exists_injective_forall_forall_mem_ell_sub_sum_single_add_eq_ell_of_lt_card
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v w

open AlgebraicCurve

theorem AlgebraicCurve.RROpens.exists_injective_forall_forall_mem_ell_sub_sum_single_add_eq_ell_of_lt_card
    {K : Type u} {F : Type v} [Field K] [Field F] [Algebra K F] [IsCurveOver K F]
    {N : ℕ} (D : Fin N → Divisor K F) (e ρ : ℕ)
    (hℓ : ∀ k, e ≤ ell (D k)) (hdeg : ∀ k, Divisor.degree (D k) ≤ ρ)
    {ι : Type w} [Fintype ι] [DecidableEq ι] (B : ι → Finset (Place K F))
    (hB : ∀ i, ∀ v ∈ B i, v.deg = 1) (hdisj : ∀ i i', i ≠ i' → Disjoint (B i) (B i'))
    {b : ℕ} (hb1 : 1 ≤ b) (hb : ∀ i, (B i).card ≤ b)
    (hcard : N * ρ * b ^ e + e < Fintype.card ι) :
    ∃ a : Fin e → ι, Function.Injective a ∧
      ∀ k, ∀ v : Fin e → Place K F, (∀ j, v j ∈ B (a j)) →
        ell (D k - ∑ j : Fin e, Finsupp.single (v j) 1) + e = ell (D k) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_RROpens_exists_injective_forall_forall_mem_ell_sub_sum_single_add_eq_ell_of_lt_card.solution
