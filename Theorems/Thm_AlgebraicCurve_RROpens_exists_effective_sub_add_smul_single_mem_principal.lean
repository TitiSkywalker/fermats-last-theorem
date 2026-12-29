module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_DivisorClassGroup
public import Definitions.Def_AlgebraicCurve_Repartitions
public import Definitions.Def_AlgebraicCurve_AdelicIndex
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_RROpens_exists_effective_sub_add_smul_single_mem_principal
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v

open AlgebraicCurve

theorem AlgebraicCurve.RROpens.exists_effective_sub_add_smul_single_mem_principal
    {K : Type u} {F : Type v} [Field K] [Field F] [Algebra K F] [HasPrincipalDivisors K F]
    (g : ℕ) (Kc : Divisor K F)
    (hRR : ∀ D : Divisor K F, (ell D : ℤ) - ell (Kc - D) = Divisor.degree D + 1 - g)
    (P : Place K F) (hP : P.deg = 1) (A : Divisor K F) (hA : Divisor.degree A = 0) :
    ∃ E : Divisor K F, (∀ v, 0 ≤ E v) ∧
      E - (A + (g : ℤ) • Finsupp.single P 1) ∈ Divisor.principal (K := K) (F := F) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_RROpens_exists_effective_sub_add_smul_single_mem_principal.solution
