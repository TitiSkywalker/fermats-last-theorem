import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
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
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_Flat_exists_mem_smul_top_map_eq_of_ker_baseChange_le_range

set_option autoImplicit false

universe u

namespace AlgLiftSol

open TensorProduct

theorem mem_smul_top_of_sum_smul_eq_zero {R : Type*} [CommRing R] (𝔪 : Ideal R) {n : ℕ} (x : Fin n → R)
    (hx : ∀ r : Fin n → R, ∑ b, r b * x b = 0 → ∀ b, r b ∈ 𝔪)
    {M : Type*} [AddCommGroup M] [Module R M] [Module.Flat R M]
    (z : Fin n → M) (hz : ∑ b, x b • z b = 0) (b : Fin n) : z b ∈ 𝔪 • (⊤ : Submodule R M) := by
  obtain ⟨k, a, y, hy, ha⟩ := Module.Flat.isTrivialRelation_of_sum_smul_eq_zero hz
  rw [hy b]
  refine Submodule.sum_mem _ fun j _ => Submodule.smul_mem_smul ?_ Submodule.mem_top
  refine hx (fun i => a i j) ?_ b
  rw [← ha j]
  exact Finset.sum_congr rfl fun i _ => mul_comm _ _

theorem one_tmul_eq_zero_of_mem {R : Type*} [CommRing R] (k : Type*) [CommRing k] [Algebra R k]
    {M : Type*} [AddCommGroup M] [Module R M] (z : M)
    (hz : z ∈ RingHom.ker (algebraMap R k) • (⊤ : Submodule R M)) : (1 : k) ⊗ₜ[R] z = 0 := by
  refine Submodule.smul_induction_on hz (fun μ hμ w _ => ?_) (fun u v hu hv => ?_)
  · rw [tmul_smul, smul_tmul', Algebra.smul_def, RingHom.mem_ker.mp hμ, zero_mul, zero_tmul]
  · rw [tmul_add, hu, hv, add_zero]

theorem smul_eq_zero_of_one_tmul_eq_zero {R : Type*} [CommRing R] (k : Type*) [CommRing k] [Algebra R k]
    (hk : Function.Surjective (algebraMap R k)) (x : R) (hx : ∀ m ∈ RingHom.ker (algebraMap R k), m * x = 0)
    {M : Type*} [AddCommGroup M] [Module R M] (u : M) (hu : (1 : k) ⊗ₜ[R] u = 0) : x • u = 0 := by

  let L : R →ₗ[R] M →ₗ[R] M := (LinearMap.lsmul R M).comp (LinearMap.mulRight R x)
  have hL : ∀ r v, L r v = (r * x) • v := fun r v => rfl
  have hker : (RingHom.ker (algebraMap R k)).restrictScalars R ≤ LinearMap.ker L := by
    intro m hm
    rw [LinearMap.mem_ker]
    ext v
    rw [hL, hx m hm, zero_smul, LinearMap.zero_apply]
  let e := Ideal.quotientKerAlgEquivOfSurjective (f := Algebra.ofId R k) hk
  let L' : k →ₗ[R] M →ₗ[R] M :=
    ((RingHom.ker (algebraMap R k)).liftQ L hker) ∘ₗ e.symm.toLinearEquiv.toLinearMap
  have h1 : L' 1 u = x • u := by
    show ((RingHom.ker (algebraMap R k)).liftQ L hker) (e.symm 1) u = x • u
    rw [map_one]
    show L 1 u = x • u
    rw [hL, one_mul]
  have h2 := congrArg (TensorProduct.lift L') hu
  rw [TensorProduct.lift.tmul, map_zero, h1] at h2
  exact h2

theorem exists_indep_repr {R : Type*} [CommRing R] (𝔪 : Ideal R) [h𝔪 : 𝔪.IsMaximal] (I : Ideal R)
    (hI : I * 𝔪 = ⊥) {M : Type*} [AddCommGroup M] [Module R M] (c : M)
    (hc : c ∈ I • (⊤ : Submodule R M)) :
    ∃ (n : ℕ) (x : Fin n → R), (∀ b, x b ∈ I) ∧
      (∀ r : Fin n → R, ∑ b, r b * x b = 0 → ∀ b, r b ∈ 𝔪) ∧ ∃ m : Fin n → M, c = ∑ b, x b • m b := by
  classical

  have hc' : c ∈ I • Submodule.span R (Set.range (id : M → M)) := by
    rwa [Set.range_id, Submodule.span_univ]
  obtain ⟨a, ha, hsum⟩ := (Submodule.mem_ideal_smul_span_iff_exists_sum I id c).mp hc'

  letI : Field (R ⧸ 𝔪) := Ideal.Quotient.field 𝔪
  have hT : Module.IsTorsionBySet R (↥I) (𝔪 : Set R) := by
    rintro z ⟨μ, hμ⟩
    apply Subtype.ext
    show μ * (z : R) = 0
    have h : (z : R) * μ ∈ I * 𝔪 := Ideal.mul_mem_mul z.2 hμ
    rw [hI, Ideal.mem_bot] at h
    rw [mul_comm, h]
  letI instK : Module (R ⧸ 𝔪) ↥I := hT.module
  have hmk : ∀ (r : R) (z : ↥I), (Ideal.Quotient.mk 𝔪 r) • z = r • z := fun r z => rfl

  let y : ↥a.support → ↥I := fun u => ⟨a u, ha u⟩
  let W : Submodule (R ⧸ 𝔪) ↥I := Submodule.span (R ⧸ 𝔪) (Set.range y)
  haveI : Module.Finite (R ⧸ 𝔪) ↥W := Module.Finite.span_of_finite (R ⧸ 𝔪) (Set.finite_range y)
  let bW := Module.finBasis (R ⧸ 𝔪) ↥W
  have hcoe : ∀ q : Fin (Module.finrank (R ⧸ 𝔪) ↥W) → R,
      (((∑ b, Ideal.Quotient.mk 𝔪 (q b) • bW b : ↥W) : ↥I) : R) = ∑ b, q b * (((bW b : ↥W) : ↥I) : R) := by
    intro q
    rw [Submodule.coe_sum, Submodule.coe_sum]
    refine Finset.sum_congr rfl fun b _ => ?_
    rw [Submodule.coe_smul, hmk]
    rfl
  refine ⟨Module.finrank (R ⧸ 𝔪) ↥W, fun b => (((bW b : ↥W) : ↥I) : R), fun b => ((bW b : ↥W) : ↥I).2, ?_, ?_⟩
  ·
    intro r hr b
    have h0 : ∑ b, Ideal.Quotient.mk 𝔪 (r b) • bW b = 0 := by
      apply Subtype.ext
      apply Subtype.ext
      rw [hcoe r, hr]
      rfl
    exact Ideal.Quotient.eq_zero_iff_mem.mp (Fintype.linearIndependent_iff.mp bW.linearIndependent _ h0 b)
  ·
    have hyW : ∀ u : ↥a.support, y u ∈ W := fun u => Submodule.subset_span ⟨u, rfl⟩
    have hrep : ∀ u : ↥a.support, ∃ q : Fin (Module.finrank (R ⧸ 𝔪) ↥W) → R,
        (a u : R) = ∑ b, q b * (((bW b : ↥W) : ↥I) : R) := by
      intro u
      choose q hq using fun b => Ideal.Quotient.mk_surjective (bW.repr ⟨y u, hyW u⟩ b)
      refine ⟨q, ?_⟩
      have h1 : ∑ b, Ideal.Quotient.mk 𝔪 (q b) • bW b = ⟨y u, hyW u⟩ := by
        rw [← bW.sum_repr ⟨y u, hyW u⟩]
        exact Finset.sum_congr rfl fun b _ => by rw [hq]
      have h2 := congrArg (fun w : ↥W => ((w : ↥I) : R)) h1
      simp only at h2
      rw [hcoe q] at h2
      exact h2.symm
    choose r hr using hrep
    refine ⟨fun b => ∑ u : ↥a.support, r u b • (u : M), ?_⟩
    rw [← hsum]
    calc (a.sum fun i c => c • id i) = ∑ u : ↥a.support, a u • (u : M) := by
          rw [Finsupp.sum, ← Finset.sum_coe_sort]; rfl
      _ = ∑ u : ↥a.support, ∑ b, (((bW b : ↥W) : ↥I) : R) • (r u b • (u : M)) := by
          refine Finset.sum_congr rfl fun u _ => ?_
          rw [hr u, Finset.sum_smul]
          refine Finset.sum_congr rfl fun b _ => ?_
          rw [mul_comm, mul_smul]
      _ = ∑ b, (((bW b : ↥W) : ↥I) : R) • ∑ u : ↥a.support, r u b • (u : M) := by
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun b _ => ?_
          rw [Finset.smul_sum]

end AlgLiftSol

open AlgLiftSol in
theorem solution
    {R : Type u} [CommRing R] (k : Type u) [Field k] [Algebra R k] (hk : Function.Surjective (algebraMap R k))
    (I : Ideal R) (hI : I * RingHom.ker (algebraMap R k) = ⊥)
    {C₀ C₁ C₂ : Type u} [AddCommGroup C₀] [Module R C₀] [AddCommGroup C₁] [Module R C₁] [AddCommGroup C₂] [Module R C₂]
    [Module.Flat R C₁] [Module.Flat R C₂]
    (d₀ : C₀ →ₗ[R] C₁) (d₁ : C₁ →ₗ[R] C₂)
    (hex : LinearMap.ker (d₁.baseChange k) ≤ LinearMap.range (d₀.baseChange k))
    (c : C₁) (hc : c ∈ I • (⊤ : Submodule R C₁)) (hdc : d₁ c = 0) :
    ∃ b ∈ I • (⊤ : Submodule R C₀), d₀ b = c := by
  classical
  haveI : (RingHom.ker (algebraMap R k)).IsMaximal := RingHom.ker_isMaximal_of_surjective (algebraMap R k) hk

  obtain ⟨n, x, hxI, hind, m, rfl⟩ := exists_indep_repr (RingHom.ker (algebraMap R k)) I hI c hc

  have hz : ∀ b, d₁ (m b) ∈ RingHom.ker (algebraMap R k) • (⊤ : Submodule R C₂) :=
    mem_smul_top_of_sum_smul_eq_zero (RingHom.ker (algebraMap R k)) x hind (fun b => d₁ (m b))
      (by rw [← hdc, map_sum]; exact (Finset.sum_congr rfl fun b _ => by rw [map_smul]).symm)

  have h2 : ∀ b, ∃ bb : C₀, (1 : k) ⊗ₜ[R] (d₀ bb) = (1 : k) ⊗ₜ[R] (m b) := by
    intro b
    have hmem : (1 : k) ⊗ₜ[R] m b ∈ LinearMap.ker (d₁.baseChange k) := by
      rw [LinearMap.mem_ker, LinearMap.baseChange_tmul, one_tmul_eq_zero_of_mem k _ (hz b)]
    obtain ⟨t, ht⟩ := hex hmem
    obtain ⟨bb, rfl⟩ := TensorProduct.mk_surjective (R := R) (M := C₀) (S := k) hk t
    exact ⟨bb, by rw [← ht]; exact (LinearMap.baseChange_tmul _ _ _).symm⟩
  choose bb hbb using h2

  refine ⟨∑ b, x b • bb b, Submodule.sum_mem _ fun b _ => Submodule.smul_mem_smul (hxI b) Submodule.mem_top, ?_⟩
  rw [map_sum]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [map_smul]
  have h3 : (1 : k) ⊗ₜ[R] (d₀ (bb b) - m b) = 0 := by rw [TensorProduct.tmul_sub, hbb, sub_self]
  have hx : ∀ μ ∈ RingHom.ker (algebraMap R k), μ * x b = 0 := fun μ hμ => by
    have h : x b * μ ∈ I * RingHom.ker (algebraMap R k) := Ideal.mul_mem_mul (hxI b) hμ
    rw [hI, Ideal.mem_bot] at h
    rw [mul_comm, h]
  have h4 := smul_eq_zero_of_one_tmul_eq_zero k hk (x b) hx _ h3
  rwa [smul_sub, sub_eq_zero] at h4

end S_Module_Flat_exists_mem_smul_top_map_eq_of_ker_baseChange_le_range
end P2MW

-- merged from Theorems/Thm_Module_Flat_exists_mem_smul_top_map_eq_of_ker_baseChange_le_range.lean
section
set_option autoImplicit false

universe u

theorem Module.Flat.exists_mem_smul_top_map_eq_of_ker_baseChange_le_range
    {R : Type u} [CommRing R] (k : Type u) [Field k] [Algebra R k] (hk : Function.Surjective (algebraMap R k))
    (I : Ideal R) (hI : I * RingHom.ker (algebraMap R k) = ⊥)
    {C₀ C₁ C₂ : Type u} [AddCommGroup C₀] [Module R C₀] [AddCommGroup C₁] [Module R C₁] [AddCommGroup C₂] [Module R C₂]
    [Module.Flat R C₁] [Module.Flat R C₂]
    (d₀ : C₀ →ₗ[R] C₁) (d₁ : C₁ →ₗ[R] C₂)
    (hex : LinearMap.ker (d₁.baseChange k) ≤ LinearMap.range (d₀.baseChange k))
    (c : C₁) (hc : c ∈ I • (⊤ : Submodule R C₁)) (hdc : d₁ c = 0) :
    ∃ b ∈ I • (⊤ : Submodule R C₀), d₀ b = c := by p2m_exact_reverting @_root_.P2MW.S_Module_Flat_exists_mem_smul_top_map_eq_of_ker_baseChange_le_range.solution

end
