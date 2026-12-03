import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.CharP.MixedCharZero
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Cyclotomic.CyclotomicCharacter
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.FieldTheory.Galois.Profinite
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Cyclotomic.Gal
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.Invariant.Profinite
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ModCases
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_GaloisRep_StrictOrdinary
import Theorems.Thm_ValuationSubring_exists_mem_inertiaSubgroupIn_apply_eq_pow_of_pow_prime_pow_eq_one
namespace P2MW.S_GaloisRepAdic_quotientScalar_sq_sub_one_mem_maximalIdeal_of_residual_isStrictOrdinaryAt

set_option autoImplicit false

namespace GaloisRepAdic
p2m_export "GaloisRepAdic" "IsStrictOrdinaryAt DetIsCyclotomic det residual ofResidualGaloisRep ρ V"
namespace K3ResidualLineAux
p2m_open "GaloisRepAdic"

open TensorProduct

theorem mem_span_iff_repr_one_eq_zero {R V : Type} [CommRing R] [AddCommGroup V] [Module R V]
    (b : Module.Basis (Fin 2) R V) (v : V) : v ∈ R ∙ b 0 ↔ b.repr v 1 = 0 := by
  constructor
  · intro hv
    obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hv
    simp
  · intro hv
    have := b.sum_repr v
    rw [Fin.sum_univ_two, hv, zero_smul, add_zero] at this
    rw [← this]
    exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)

theorem forall_sub_smul_mem_span_iff {R V : Type} [CommRing R] [AddCommGroup V] [Module R V]
    (b : Module.Basis (Fin 2) R V) (M : Module.End R V) (z : R) :
    (∀ v, M v - z • v ∈ R ∙ b 0) ↔ b.repr (M (b 0)) 1 = 0 ∧ b.repr (M (b 1)) 1 = z := by
  simp_rw [mem_span_iff_repr_one_eq_zero b]
  constructor
  · intro h
    have h0 := h (b 0)
    have h1 := h (b 1)
    simp at h0 h1
    exact ⟨h0, sub_eq_zero.mp h1⟩
  · rintro ⟨h0, h1⟩ v
    have key : (Finsupp.lapply (1 : Fin 2) ∘ₗ b.repr.toLinearMap) ∘ₗ (M - z • LinearMap.id) = 0 := by
      apply b.ext
      refine Fin.forall_fin_two.mpr ⟨?_, ?_⟩
      · simp [h0]
      · simp [h1]
    have := LinearMap.congr_fun key v
    simpa using this

theorem basis_repr_baseChange_apply {A B V : Type} [CommRing A] [CommRing B] [Algebra A B]
    [AddCommGroup V] [Module A V] (b : Module.Basis (Fin 2) A V) (M : Module.End A V)
    (i j : Fin 2) :
    (Algebra.TensorProduct.basis B b).repr
        (M.baseChange B (Algebra.TensorProduct.basis B b j)) i =
      algebraMap A B (b.repr (M (b j)) i) := by
  rw [Algebra.TensorProduct.basis_apply, LinearMap.baseChange_tmul,
    Algebra.TensorProduct.basis_repr_tmul]
  simp

theorem forall_baseChange_sub_smul_mem_span {A B V : Type} [CommRing A] [CommRing B] [Algebra A B]
    [AddCommGroup V] [Module A V] (b : Module.Basis (Fin 2) A V) (M : Module.End A V) (z : A)
    (h : ∀ v, M v - z • v ∈ A ∙ b 0) :
    ∀ v, M.baseChange B v - algebraMap A B z • v ∈ B ∙ Algebra.TensorProduct.basis B b 0 := by
  rw [forall_sub_smul_mem_span_iff] at h ⊢
  rw [basis_repr_baseChange_apply, basis_repr_baseChange_apply, h.1, h.2, map_zero]
  exact ⟨rfl, rfl⟩

theorem eq_repr_of_forall_mem_span_apply_eq_smul {R V : Type} [CommRing R] [AddCommGroup V]
    [Module R V] (b : Module.Basis (Fin 2) R V) (M : Module.End R V) (x : R)
    (hx : ∀ w ∈ R ∙ b 0, M w = x • w) : x = b.repr (M (b 0)) 0 := by
  have := congrArg (fun v => b.repr v 0) (hx (b 0) (Submodule.mem_span_singleton_self _))
  simp at this
  exact this.symm

theorem det_eq_of_repr_one_eq_zero {R V : Type} [CommRing R] [AddCommGroup V] [Module R V]
    (b : Module.Basis (Fin 2) R V) (M : Module.End R V) (h0 : b.repr (M (b 0)) 1 = 0) :
    LinearMap.det M = b.repr (M (b 0)) 0 * b.repr (M (b 1)) 1 := by
  rw [← LinearMap.det_toMatrix b, Matrix.det_fin_two]
  simp only [LinearMap.toMatrix_apply]
  rw [h0]; ring

theorem eq_zero_of_mem_of_mem_of_span_ne {K V : Type} [Field K] [AddCommGroup V] [Module K V]
    {u u' : V} (hne : (K ∙ u) ≠ (K ∙ u')) {v : V} (hv : v ∈ K ∙ u) (hv' : v ∈ K ∙ u') :
    v = 0 := by
  by_contra h
  obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hv
  have hc : c ≠ 0 := by
    rintro rfl
    exact h (zero_smul _ _)
  obtain ⟨c', hc'⟩ := Submodule.mem_span_singleton.mp hv'
  have hc'0 : c' ≠ 0 := by
    rintro rfl
    rw [zero_smul] at hc'
    exact h hc'.symm
  apply hne
  apply le_antisymm
  · rw [Submodule.span_singleton_le_iff_mem]
    exact (Submodule.smul_mem_iff _ hc).mp hv'
  · rw [Submodule.span_singleton_le_iff_mem, ← Submodule.smul_mem_iff _ hc'0, hc']
    exact hv

theorem exists_nat_forall_pow_eq_one_apply_eq_pow {F L : Type} [Field F] [Field L] [Algebra F L]
    (σ : L ≃ₐ[F] L) (n : ℕ) [NeZero n] :
    ∃ m : ℕ, ∀ μ : L, μ ^ n = 1 → σ μ = μ ^ m := by
  obtain ⟨m, hm⟩ := rootsOfUnity.integer_power_of_ringEquiv' n (σ : L ≃+* L)
  refine ⟨(m % (n : ℤ)).toNat, fun μ hμ => ?_⟩
  have ht := hm (rootsOfUnity.mkOfPowEq μ hμ : Lˣ) (rootsOfUnity.mkOfPowEq μ hμ).2
  rw [rootsOfUnity.val_mkOfPowEq_coe, AlgEquiv.coe_ringEquiv] at ht
  rw [ht]
  have hn : ((rootsOfUnity.mkOfPowEq μ hμ : Lˣ)) ^ n = 1 := (rootsOfUnity.mkOfPowEq μ hμ).2
  rw [zpow_eq_zpow_emod' m hn]
  have h0 : (0 : ℤ) ≤ m % (n : ℤ) := Int.emod_nonneg _ (by exact_mod_cast (NeZero.ne n))
  conv_lhs => rw [← Int.toNat_of_nonneg h0, zpow_natCast]
  rw [Units.val_pow_eq_pow_val, rootsOfUnity.val_mkOfPowEq_coe]

end GaloisRepAdic.K3ResidualLineAux

theorem solution
    {A : Type} [CommRing A] [IsLocalRing A] (ρ : GaloisRepAdic A) (p : ℕ) [Fact p.Prime]
    (hp2 : p ≠ 2) (hdet : ρ.DetIsCyclotomic p)
    (hstrbar : (GaloisRepAdic.ofResidualGaloisRep ρ.residual).IsStrictOrdinaryAt p)
    (P : ValuationSubring (AlgebraicClosure ℚ)) (hP : P.LiesOverPrime p)
    (L : Submodule A ρ.V) (hLb : ∃ b : Module.Basis (Fin 2) A ρ.V, L = A ∙ b 0)
    (hLI : ∀ σ ∈ P.inertiaSubgroupIn ℚ, ∀ v : ρ.V, ρ.ρ σ v - v ∈ L)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (hσ : σ ∈ P.decompositionSubgroup ℚ)
    (z : A) (hz : ∀ v : ρ.V, ρ.ρ σ v - z • v ∈ L) :
    z * z - 1 ∈ IsLocalRing.maximalIdeal A := by
  classical
  obtain ⟨b, rfl⟩ := hLb
  haveI : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
  have hID : P.inertiaSubgroupIn ℚ ≤ P.decompositionSubgroup ℚ := Subgroup.map_subtype_le _

  have hp0 : (p : IsLocalRing.ResidueField A) = 0 := by
    have h1 := hstrbar.1
    rwa [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff, isUnit_iff_ne_zero, not_not] at h1
  haveI : CharP (IsLocalRing.ResidueField A) p :=
    (CharP.charP_iff_prime_eq_zero Fact.out).mpr hp0
  have hspan0 : ∀ y : IsLocalRing.ResidueField A,
      y ∈ Ideal.span {((p ^ 1 : ℕ) : IsLocalRing.ResidueField A)} → y = 0 := by
    intro y hy
    have hp1 : ((p ^ 1 : ℕ) : IsLocalRing.ResidueField A) = 0 := by rw [pow_one, hp0]
    rwa [hp1, Ideal.mem_span_singleton, zero_dvd_iff] at hy

  rw [← IsLocalRing.residue_eq_zero_iff, map_sub, map_mul, map_one, sub_eq_zero]

  let bk : Module.Basis (Fin 2) (IsLocalRing.ResidueField A)
      (GaloisRepAdic.ofResidualGaloisRep ρ.residual).V :=
    Algebra.TensorProduct.basis (IsLocalRing.ResidueField A) b
  have hzk : ∀ v : (GaloisRepAdic.ofResidualGaloisRep ρ.residual).V,
      (GaloisRepAdic.ofResidualGaloisRep ρ.residual).ρ σ v - IsLocalRing.residue A z • v ∈
        (IsLocalRing.ResidueField A) ∙ bk 0 := by
    intro v
    have := GaloisRepAdic.K3ResidualLineAux.forall_baseChange_sub_smul_mem_span
      (B := IsLocalRing.ResidueField A) b (ρ.ρ σ) z hz v
    rwa [IsLocalRing.ResidueField.algebraMap_eq] at this
  have hIk : ∀ τ ∈ P.inertiaSubgroupIn ℚ, ∀ v : (GaloisRepAdic.ofResidualGaloisRep ρ.residual).V,
      (GaloisRepAdic.ofResidualGaloisRep ρ.residual).ρ τ v - v ∈
        (IsLocalRing.ResidueField A) ∙ bk 0 := by
    intro τ hτ v
    have h1 : ∀ w : ρ.V, ρ.ρ τ w - (1 : A) • w ∈ A ∙ b 0 := fun w => by
      rw [one_smul]; exact hLI τ hτ w
    have := GaloisRepAdic.K3ResidualLineAux.forall_baseChange_sub_smul_mem_span
      (B := IsLocalRing.ResidueField A) b (ρ.ρ τ) 1 h1 v
    rw [map_one, one_smul] at this
    exact this

  obtain ⟨L', ⟨b', rfl⟩, hD', hI', hS'⟩ := hstrbar.2 P hP
  by_cases hlines :
      ((IsLocalRing.ResidueField A) ∙ bk 0 :
          Submodule (IsLocalRing.ResidueField A) (GaloisRepAdic.ofResidualGaloisRep ρ.residual).V) =
        (IsLocalRing.ResidueField A) ∙ b' 0
  ·
    obtain ⟨x', z', hx', hz', hcong⟩ := hS' σ hσ
    obtain ⟨a, ha⟩ :=
      GaloisRepAdic.K3ResidualLineAux.exists_nat_forall_pow_eq_one_apply_eq_pow σ p
    have hμ1 : ∀ μ : AlgebraicClosure ℚ, μ ^ p ^ 1 = 1 → σ μ = μ ^ a := fun μ hμ =>
      ha μ (by rwa [pow_one] at hμ)

    have hdetres :
        IsLocalRing.residue A (LinearMap.det (ρ.ρ σ)) = (a : IsLocalRing.ResidueField A) := by
      have hmem : LinearMap.det (ρ.ρ σ) - (a : A) ∈ IsLocalRing.maximalIdeal A := by
        refine (Ideal.span_singleton_le_iff_mem _).mpr ?_ (hdet.2 1 σ a hμ1)
        rw [pow_one]; exact hdet.1
      rw [← sub_eq_zero, ← map_natCast (IsLocalRing.residue A) a, ← map_sub,
        IsLocalRing.residue_eq_zero_iff]
      exact hmem
    have hdk : LinearMap.det ((GaloisRepAdic.ofResidualGaloisRep ρ.residual).ρ σ) =
        (a : IsLocalRing.ResidueField A) := by
      have := LinearMap.det_baseChange (ρ.ρ σ) (A := IsLocalRing.ResidueField A)
      rw [IsLocalRing.ResidueField.algebraMap_eq, hdetres] at this
      exact this
    have ha0 : (a : IsLocalRing.ResidueField A) ≠ 0 := by
      rw [← hdk]
      exact ((Group.isUnit σ).map
        (LinearMap.det.comp (GaloisRepAdic.ofResidualGaloisRep ρ.residual).ρ)).ne_zero

    rw [hlines] at hzk
    have hzres : b'.repr ((GaloisRepAdic.ofResidualGaloisRep ρ.residual).ρ σ (b' 1)) 1 =
        IsLocalRing.residue A z :=
      ((GaloisRepAdic.K3ResidualLineAux.forall_sub_smul_mem_span_iff b' _ _).mp hzk).2
    have hz'e : b'.repr ((GaloisRepAdic.ofResidualGaloisRep ρ.residual).ρ σ (b' 1)) 1 = z' :=
      ((GaloisRepAdic.K3ResidualLineAux.forall_sub_smul_mem_span_iff b' _ _).mp hz').2
    have h10 : b'.repr ((GaloisRepAdic.ofResidualGaloisRep ρ.residual).ρ σ (b' 0)) 1 = 0 :=
      ((GaloisRepAdic.K3ResidualLineAux.forall_sub_smul_mem_span_iff b' _ _).mp hz').1
    have hx'e : x' = b'.repr ((GaloisRepAdic.ofResidualGaloisRep ρ.residual).ρ σ (b' 0)) 0 :=
      GaloisRepAdic.K3ResidualLineAux.eq_repr_of_forall_mem_span_apply_eq_smul b' _ x' hx'
    have hdet' :
        LinearMap.det ((GaloisRepAdic.ofResidualGaloisRep ρ.residual).ρ σ) = x' * z' := by
      rw [GaloisRepAdic.K3ResidualLineAux.det_eq_of_repr_one_eq_zero b' _ h10, ← hx'e, hz'e]

    have hxaz : x' = (a : IsLocalRing.ResidueField A) * z' := by
      have := hspan0 _ (hcong 1 a hμ1)
      rwa [sub_eq_zero] at this

    rw [← hzres, hz'e]
    apply mul_left_cancel₀ ha0
    rw [mul_one, ← mul_assoc, ← hxaz, ← hdet', hdk]
  ·

    exfalso
    obtain ⟨τ, hτI, hτ⟩ :=
      ValuationSubring.exists_mem_inertiaSubgroupIn_apply_eq_pow_of_pow_prime_pow_eq_one
        P Fact.out hP 1 (-1)
    have hτ1 : ∀ v : (GaloisRepAdic.ofResidualGaloisRep ρ.residual).V,
        (GaloisRepAdic.ofResidualGaloisRep ρ.residual).ρ τ v = v := fun v =>
      sub_eq_zero.mp (GaloisRepAdic.K3ResidualLineAux.eq_zero_of_mem_of_mem_of_span_ne hlines
        (hIk τ hτI v) (hI' τ hτI v))
    obtain ⟨x', z', hx', hz', hcong⟩ := hS' τ (hID hτI)
    have hx'1 : x' = 1 := by
      have := GaloisRepAdic.K3ResidualLineAux.eq_repr_of_forall_mem_span_apply_eq_smul
        b' _ x' hx'
      rw [hτ1] at this
      simpa using this
    have hz'1 : z' = 1 := by
      have := ((GaloisRepAdic.K3ResidualLineAux.forall_sub_smul_mem_span_iff b' _ z').mp hz').2
      rw [hτ1] at this
      simpa using this.symm
    haveI : NeZero (p ^ 1) := ⟨pow_ne_zero _ (Fact.out : p.Prime).ne_zero⟩
    have hval :
        ((((-1 : (ZMod (p ^ 1))ˣ) : ZMod (p ^ 1)).val : ℕ) : IsLocalRing.ResidueField A) = -1 := by
      rw [Units.val_neg, Units.val_one, ZMod.natCast_val, ZMod.cast_neg_one, Nat.cast_pow, hp0,
        zero_pow one_ne_zero, zero_sub]
    have hc := hspan0 _ (hcong 1 _ hτ)
    rw [hx'1, hz'1, hval] at hc
    have h2 : ((2 : ℕ) : IsLocalRing.ResidueField A) = 0 := by
      rw [Nat.cast_two]
      linear_combination hc
    have hdvd : p ∣ 2 := (CharP.cast_eq_zero_iff (IsLocalRing.ResidueField A) p 2).mp h2
    exact hp2 ((Nat.prime_dvd_prime_iff_eq Fact.out Nat.prime_two).mp hdvd)
