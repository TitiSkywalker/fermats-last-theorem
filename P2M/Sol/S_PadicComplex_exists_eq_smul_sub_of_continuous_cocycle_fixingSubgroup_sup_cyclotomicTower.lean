module
public import Mathlib
public import Definitions.Def_PadicComplex_GaloisAction
public import Definitions.Def_PadicAlgCl_CyclotomicTower
public import P2M.Sol.S_PadicComplex_exists_eq_smul_sub_of_continuous_cocycle_of_forall_exists_trace_eq
public import Theorems.Thm_PadicAlgCl_exists_norm_le_one_and_trace_eq_of_norm_lt_one_sup_cyclotomicTower
public import P2M.Sol.S_PadicAlgCl_exists_norm_le_one_and_trace_eq_of_forall_traceDual_norm_le
public import P2M.Sol.S_PadicAlgCl_norm_mul_aeval_derivative_minpoly_le_one_of_forall_norm_trace_mul_le_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_PadicComplex_exists_eq_smul_sub_of_continuous_cocycle_fixingSubgroup_sup_cyclotomicTower

set_option autoImplicit false

theorem solution
    (p : ℕ) [Fact p.Prime] (K : IntermediateField ℚ_[p] (PadicAlgCl p)) [FiniteDimensional ℚ_[p] K]
    (c : (K ⊔ ⨆ n : ℕ, PadicAlgCl.cyclotomicTower p n).fixingSubgroup → ℂ_[p]) (hc : Continuous c)
    (hcocycle : ∀ σ τ : (K ⊔ ⨆ n : ℕ, PadicAlgCl.cyclotomicTower p n).fixingSubgroup,
      c (σ * τ) = c σ + (σ : PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p) • c τ) :
    ∃ b : ℂ_[p], ∀ σ : (K ⊔ ⨆ n : ℕ, PadicAlgCl.cyclotomicTower p n).fixingSubgroup,
      c σ = (σ : PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p) • b - b :=
  PadicComplex.exists_eq_smul_sub_of_continuous_cocycle_of_forall_exists_trace_eq p
    (K ⊔ ⨆ n : ℕ, PadicAlgCl.cyclotomicTower p n)
    (fun L _ x hx =>
      PadicAlgCl.exists_norm_le_one_and_trace_eq_of_norm_lt_one_sup_cyclotomicTower p K L x hx)
    c hc hcocycle
