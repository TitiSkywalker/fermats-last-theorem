module
public import Definitions.Def_CerednikDrinfeld_ShimuraCurve
public import Definitions.Def_CerednikDrinfeld_HeckeTower
public import Definitions.Def_CerednikDrinfeld_ClassSetGraph
public import Definitions.Def_CerednikDrinfeld_MumfordQuotient
public import Definitions.Def_CerednikDrinfeld_DrinfeldHolomorphic
public import Definitions.Def_ValuationSubring_CompletionRatClosure
public import Definitions.Def_CerednikDrinfeld_CosetGraphAtPrime
public import Definitions.Def_CerednikDrinfeld_DescentIntertwining_v2
public import Definitions.Def_CerednikDrinfeld_DescentIntertwiningBase
public import Definitions.Def_CerednikDrinfeld_QMModuli
public import Definitions.Def_CerednikDrinfeld_QMModuliProps
public import Definitions.Def_CerednikDrinfeld_QMModuliTower
public import Definitions.Def_CerednikDrinfeld_QMCoarseModuli

public import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneFunctor
public import Definitions.Def_CerednikDrinfeld_SchemeNilpPoints
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_exists_smul_psi_eq_psi_frobenius_pow_iff_parity_of_decompositionSubgroup
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
set_option linter.unusedVariables false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 400000

open scoped TensorProduct Quaternion NumberField MatrixGroups
open IsDedekindDomain QuaternionAlgebra CerednikDrinfeld ModularCurve AlgebraicCurve
open CerednikDrinfeld.Mumford CerednikDrinfeld.Omega
open scoped Classical
open CategoryTheory AlgebraicGeometry CerednikDrinfeld.QM NeronModelInfra

theorem CerednikDrinfeld.exists_smul_psi_eq_psi_frobenius_pow_iff_parity_of_decompositionSubgroup
    {q : ℕ} [Fact q.Prime]
    (A₂ : ValuationSubring (AlgebraicClosure ℚ)) (hA₂ : A₂.LiesOverPrime q)
    [hiso₂ : Fact (A₂.DecompositionIsometric ℚ)]

    (χ : ↥(A₂.decompositionSubgroup ℚ) →* Multiplicative (ZMod 2))
    (hχ₃ : ∀ τ : ↥(A₂.decompositionSubgroup ℚ), χ τ = 1 ↔ ∀ x : IsLocalRing.ResidueField ↥A₂, x ^ (q ^ 2) = x → τ • x = x)

    (𝒪₀ : Type) [CommRing 𝒪₀] [IsDomain 𝒪₀] [CharZero 𝒪₀] (hdvr₀ : IsDiscreteValuationRing 𝒪₀)
    (π : 𝒪₀) (hπ : Irreducible π) (hcpl : IsAdicComplete (Ideal.span {π}) 𝒪₀) (hres : Nat.card (𝒪₀ ⧸ Ideal.span {π}) = q)
    (hunr : Ideal.span {((q : ℕ) : 𝒪₀)} = Ideal.span {π})
    [Algebra 𝒪₀ ↥(ValuationSubring.ratClosure A₂)] [IsFractionRing 𝒪₀ ↥(ValuationSubring.ratClosure A₂)]

    (Onr : Type) [CommRing Onr] [IsDomain Onr] [CharZero Onr] [Algebra 𝒪₀ Onr] (Fr : Onr ≃ₐ[𝒪₀] Onr)
    (hOc : IsAdicComplete (Ideal.span {algebraMap 𝒪₀ Onr π}) Onr)
    (hOm : (Ideal.span {algebraMap 𝒪₀ Onr π}).IsMaximal)
    (hOcl : ∀ p : Polynomial Onr, p.Monic → 0 < p.natDegree → ∃ x : Onr, Polynomial.eval x p ∈ Ideal.span {algebraMap 𝒪₀ Onr π})
    (hFr : ∀ x : Onr, Fr x - x ^ q ∈ Ideal.span {algebraMap 𝒪₀ Onr π})
    (ψ₀ : Onr →+* A₂.valuation.Completion)
    (hψ₀𝒪 : ψ₀.comp (algebraMap 𝒪₀ Onr) = (algebraMap ↥(ValuationSubring.ratClosure A₂) A₂.valuation.Completion).comp (algebraMap 𝒪₀ ↥(ValuationSubring.ratClosure A₂)))
    :
    ∀ τ : ↥(A₂.decompositionSubgroup ℚ), ∃ n : ℤ, (n = 0 ∨ n = 1) ∧
      (∀ y : Onr, Fr (Fr y) = y → τ • (ψ₀ y) = ψ₀ ((Fr ^ n : Onr ≃ₐ[𝒪₀] Onr) y)) ∧
      (n = 0 ↔ χ τ = 1) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_exists_smul_psi_eq_psi_frobenius_pow_iff_parity_of_decompositionSubgroup.solution
