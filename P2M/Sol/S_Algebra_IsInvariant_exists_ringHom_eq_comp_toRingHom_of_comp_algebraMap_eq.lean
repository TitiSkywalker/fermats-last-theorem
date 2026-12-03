import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.LinearAlgebra.Matrix.Nonsingular
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Quotient
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Quotient
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_IsInvariant_exists_ringHom_eq_comp_toRingHom_of_comp_algebraMap_eq

open scoped Pointwise
open Polynomial

namespace P2mKcAffineQuotientGeomPoints

variable {A B : Type*} [CommRing A] [CommRing B] [Algebra A B]
  (G : Type*) [Group G] [Finite G] [MulSemiringAction G B] [SMulCommClass G A B]
  {Ω : Type*} [Field Ω]

omit [SMulCommClass G A B] in

theorem exists_apply_eq_apply_smul [Algebra.IsInvariant A B G] (φ₁ φ₂ : B →+* Ω)
    (h : φ₁.comp (algebraMap A B) = φ₂.comp (algebraMap A B)) (b : B) :
    ∃ g : G, φ₂ b = φ₁ (g • b) := by
  classical
  cases nonempty_fintype G
  obtain ⟨p, hp⟩ := (Polynomial.mem_lifts _).mp
    (Algebra.IsInvariant.charpoly_mem_lifts A B G b)

  have h2 : ((MulSemiringAction.charpoly G b).map φ₂).eval (φ₂ b) = 0 := by
    rw [Polynomial.eval_map, Polynomial.eval₂_at_apply, MulSemiringAction.eval_charpoly, map_zero]

  have h12 : (MulSemiringAction.charpoly G b).map φ₂ = (MulSemiringAction.charpoly G b).map φ₁ := by
    rw [← hp, Polynomial.map_map, Polynomial.map_map, ← h]
  rw [h12, MulSemiringAction.charpoly_eq, Polynomial.map_prod, Polynomial.eval_prod,
    Finset.prod_eq_zero_iff] at h2
  obtain ⟨g, -, hg⟩ := h2
  refine ⟨g, ?_⟩
  rwa [Polynomial.map_sub, Polynomial.map_X, Polynomial.map_C, eval_sub, eval_X, eval_C,
    sub_eq_zero] at hg

omit [Finite G] in

theorem ker_comp_toRingHom (φ : B →+* Ω) (g : G) :
    RingHom.ker (φ.comp (MulSemiringAction.toRingHom G B g⁻¹)) = g • RingHom.ker φ := by
  ext b
  rw [RingHom.mem_ker, RingHom.comp_apply, MulSemiringAction.toRingHom_apply,
    Ideal.mem_pointwise_smul_iff_inv_smul_mem, RingHom.mem_ker]

omit [Finite G] in
theorem comp_toRingHom_comp_algebraMap (φ : B →+* Ω) (g : G) :
    (φ.comp (MulSemiringAction.toRingHom G B g)).comp (algebraMap A B) =
      φ.comp (algebraMap A B) := by
  ext a
  simp only [RingHom.comp_apply, MulSemiringAction.toRingHom_apply, smul_algebraMap]

theorem exists_eq_comp_toRingHom_of_ker_eq [Algebra.IsInvariant A B G] (φ₁ φ₂ : B →+* Ω)
    (h : φ₁.comp (algebraMap A B) = φ₂.comp (algebraMap A B))
    (hker : RingHom.ker φ₁ = RingHom.ker φ₂) :
    ∃ g : G, φ₂ = φ₁.comp (MulSemiringAction.toRingHom G B g) := by
  classical
  cases nonempty_fintype G
  set Q : Ideal B := RingHom.ker φ₁ with hQdef
  haveI hQ : Q.IsPrime := RingHom.ker_isPrime φ₁
  set P : Ideal A := Q.under A with hPdef
  haveI : Q.LiesOver P := ⟨rfl⟩
  haveI hP : P.IsPrime := Ideal.IsPrime.under A Q

  have hle₁ : Q ≤ RingHom.ker φ₁ := le_rfl
  have hle₂ : Q ≤ RingHom.ker φ₂ := hker.le
  set ψ₁ : B ⧸ Q →+* Ω := Ideal.Quotient.lift Q φ₁ fun b hb => hle₁ hb with hψ₁
  set ψ₂ : B ⧸ Q →+* Ω := Ideal.Quotient.lift Q φ₂ fun b hb => hle₂ hb with hψ₂
  have hψ₁inj : Function.Injective ψ₁ := by
    rw [hψ₁, Ideal.injective_lift_iff]
  have hψ₂inj : Function.Injective ψ₂ := by
    rw [hψ₂, Ideal.injective_lift_iff]; exact hker.symm

  let K := FractionRing (A ⧸ P)
  let L := FractionRing (B ⧸ Q)
  letI : Algebra K L := FractionRing.liftAlgebra (A ⧸ P) L

  set θ₁ : L →+* Ω := IsFractionRing.lift hψ₁inj with hθ₁
  set θ₂ : L →+* Ω := IsFractionRing.lift hψ₂inj with hθ₂
  have hθ₁B : ∀ b : B, θ₁ (algebraMap (B ⧸ Q) L (Ideal.Quotient.mk Q b)) = φ₁ b := fun b => by
    rw [hθ₁, IsFractionRing.lift_algebraMap, hψ₁, Ideal.Quotient.lift_mk]
  have hθ₂B : ∀ b : B, θ₂ (algebraMap (B ⧸ Q) L (Ideal.Quotient.mk Q b)) = φ₂ b := fun b => by
    rw [hθ₂, IsFractionRing.lift_algebraMap, hψ₂, Ideal.Quotient.lift_mk]

  have hθK : ∀ k : K, θ₂ (algebraMap K L k) = θ₁ (algebraMap K L k) := by
    suffices hc : θ₂.comp (algebraMap K L) = θ₁.comp (algebraMap K L) from
      fun k => congrArg (fun f : K →+* Ω => f k) hc
    apply IsFractionRing.ringHom_ext (A := A ⧸ P)
    intro x
    obtain ⟨a, rfl⟩ := Ideal.Quotient.mk_surjective x
    simp only [RingHom.comp_apply]
    rw [← IsScalarTower.algebraMap_apply (A ⧸ P) K L,
      IsScalarTower.algebraMap_apply (A ⧸ P) (B ⧸ Q) L,
      Ideal.Quotient.algebraMap_mk_of_liesOver, hθ₁B, hθ₂B]
    exact (congrArg (fun f : A →+* Ω => f a) h).symm

  letI : Algebra K Ω := (θ₁.comp (algebraMap K L)).toAlgebra
  let η₁ : L →ₐ[K] Ω := ⟨θ₁, fun k => rfl⟩
  let η₂ : L →ₐ[K] Ω := ⟨θ₂, fun k => hθK k⟩
  have hη₁ : ∀ x, η₁ x = θ₁ x := fun x => rfl
  have hη₂ : ∀ x, η₂ x = θ₂ x := fun x => rfl

  haveI : Algebra.IsIntegral A B := Algebra.IsInvariant.isIntegral A B G
  have hgen : ∀ x : L, ∃ (k : K) (b : B), x = k • algebraMap (B ⧸ Q) L (Ideal.Quotient.mk Q b) := by
    intro x
    obtain ⟨x, y, hy, rfl⟩ := IsFractionRing.div_surjective (A := B ⧸ Q) x
    have hy0 : y ≠ 0 := nonZeroDivisors.ne_zero hy
    obtain ⟨c, d, hd, hcd⟩ :=
      Algebra.IsAlgebraic.exists_smul_eq_mul (A ⧸ P) x hy0
    obtain ⟨c, rfl⟩ := Ideal.Quotient.mk_surjective c
    refine ⟨(algebraMap (A ⧸ P) K d)⁻¹, c, ?_⟩
    have hd' : algebraMap (A ⧸ P) L d ≠ 0 := by
      rwa [Ne, IsScalarTower.algebraMap_apply (A ⧸ P) K L, map_eq_zero_iff _
        (algebraMap K L).injective, map_eq_zero_iff _
        (FaithfulSMul.algebraMap_injective (A ⧸ P) K)]
    have hyL : algebraMap (B ⧸ Q) L y ≠ 0 :=
      mt (map_eq_zero_iff _ (IsFractionRing.injective (B ⧸ Q) L)).mp hy0
    rw [div_eq_iff hyL, Algebra.smul_def, map_inv₀, ← IsScalarTower.algebraMap_apply,
      mul_assoc, eq_inv_mul_iff_mul_eq₀ hd', IsScalarTower.algebraMap_apply (A ⧸ P) (B ⧸ Q) L,
      ← map_mul, ← map_mul, ← Algebra.smul_def, hcd, mul_comm]

  have hrange : ∀ (χ₁ χ₂ : B →+* Ω) (μ₁ μ₂ : L →ₐ[K] Ω),
      χ₁.comp (algebraMap A B) = χ₂.comp (algebraMap A B) →
      (∀ b : B, μ₁ (algebraMap (B ⧸ Q) L (Ideal.Quotient.mk Q b)) = χ₁ b) →
      (∀ b : B, μ₂ (algebraMap (B ⧸ Q) L (Ideal.Quotient.mk Q b)) = χ₂ b) →
      μ₂.range ≤ μ₁.range := by
    intro χ₁ χ₂ μ₁ μ₂ hχ h₁ h₂ y hy
    rw [AlgHom.mem_range] at hy
    obtain ⟨x, rfl⟩ := hy
    obtain ⟨k, b, rfl⟩ := hgen x
    rw [map_smul]
    refine Subalgebra.smul_mem _ ?_ k
    obtain ⟨g, hg⟩ := exists_apply_eq_apply_smul G χ₁ χ₂ hχ b
    rw [h₂, hg, ← h₁]
    exact AlgHom.mem_range_self μ₁ _
  have hR : η₂.range = η₁.range :=
    le_antisymm (hrange φ₁ φ₂ η₁ η₂ h hθ₁B hθ₂B) (hrange φ₂ φ₁ η₂ η₁ h.symm hθ₂B hθ₁B)

  let e₁ : L ≃ₐ[K] η₁.range := AlgEquiv.ofInjectiveField η₁
  let e₂ : L ≃ₐ[K] η₂.range := AlgEquiv.ofInjectiveField η₂
  let σ : L ≃ₐ[K] L := (e₂.trans (Subalgebra.equivOfEq _ _ hR)).trans e₁.symm
  have hσ : ∀ x : L, θ₁ (σ x) = θ₂ x := by
    intro x
    have h1 : (e₁ (σ x) : Ω) = θ₁ (σ x) := AlgEquiv.ofInjective_apply _ _ _
    rw [← h1]
    change ((e₁ (e₁.symm ((Subalgebra.equivOfEq _ _ hR) (e₂ x)))) : Ω) = θ₂ x
    rw [AlgEquiv.apply_symm_apply]
    change ((e₂ x : η₂.range) : Ω) = θ₂ x
    exact AlgEquiv.ofInjective_apply _ _ _

  obtain ⟨g, hg⟩ := IsFractionRing.stabilizerHom_surjective G P Q K L σ
  refine ⟨(g : G), RingHom.ext fun b => ?_⟩
  rw [RingHom.comp_apply, MulSemiringAction.toRingHom_apply, ← hθ₂B, ← hσ, ← hg,
    ← MulAction.subgroup_smul_def, IsFractionRing.stabilizerHom_apply_apply_mk, hθ₁B]
  rfl

theorem exists_eq_comp_toRingHom [Algebra.IsInvariant A B G] (φ₁ φ₂ : B →+* Ω)
    (h : φ₁.comp (algebraMap A B) = φ₂.comp (algebraMap A B)) :
    ∃ g : G, φ₂ = φ₁.comp (MulSemiringAction.toRingHom G B g) := by
  haveI h1 : (RingHom.ker φ₁).IsPrime := RingHom.ker_isPrime φ₁
  haveI h2 : (RingHom.ker φ₂).IsPrime := RingHom.ker_isPrime φ₂
  have hunder : (RingHom.ker φ₁).under A = (RingHom.ker φ₂).under A := by
    rw [Ideal.under_def, Ideal.under_def, RingHom.comap_ker, RingHom.comap_ker, h]
  obtain ⟨g, hg⟩ := Algebra.IsInvariant.exists_smul_of_under_eq A B G _ _ hunder

  set φ₁' := φ₁.comp (MulSemiringAction.toRingHom G B g⁻¹) with hφ₁'
  have hker : RingHom.ker φ₁' = RingHom.ker φ₂ := by rw [hφ₁', ker_comp_toRingHom, hg]
  have h' : φ₁'.comp (algebraMap A B) = φ₂.comp (algebraMap A B) := by
    rw [hφ₁', comp_toRingHom_comp_algebraMap, h]
  obtain ⟨g', hg'⟩ := exists_eq_comp_toRingHom_of_ker_eq G φ₁' φ₂ h' hker
  refine ⟨g⁻¹ * g', ?_⟩
  rw [hg', hφ₁']
  ext b
  simp only [RingHom.comp_apply, MulSemiringAction.toRingHom_apply, mul_smul]

end P2mKcAffineQuotientGeomPoints

theorem solution
    {A B : Type*} [CommRing A] [CommRing B] [Algebra A B]
    (G : Type*) [Group G] [Finite G] [MulSemiringAction G B] [SMulCommClass G A B]
    [Algebra.IsInvariant A B G]
    {Ω : Type*} [Field Ω] (φ₁ φ₂ : B →+* Ω)
    (h : φ₁.comp (algebraMap A B) = φ₂.comp (algebraMap A B)) :
    ∃ g : G, φ₂ = φ₁.comp (MulSemiringAction.toRingHom G B g) :=
  P2mKcAffineQuotientGeomPoints.exists_eq_comp_toRingHom G φ₁ φ₂ h

end S_Algebra_IsInvariant_exists_ringHom_eq_comp_toRingHom_of_comp_algebraMap_eq
end P2MW

-- merged from Theorems/Thm_Algebra_IsInvariant_exists_ringHom_eq_comp_toRingHom_of_comp_algebraMap_eq.lean
section
theorem Algebra.IsInvariant.exists_ringHom_eq_comp_toRingHom_of_comp_algebraMap_eq
    {A B : Type*} [CommRing A] [CommRing B] [Algebra A B]
    (G : Type*) [Group G] [Finite G] [MulSemiringAction G B] [SMulCommClass G A B]
    [Algebra.IsInvariant A B G]
    {Ω : Type*} [Field Ω] (φ₁ φ₂ : B →+* Ω)
    (h : φ₁.comp (algebraMap A B) = φ₂.comp (algebraMap A B)) :
    ∃ g : G, φ₂ = φ₁.comp (MulSemiringAction.toRingHom G B g) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_IsInvariant_exists_ringHom_eq_comp_toRingHom_of_comp_algebraMap_eq.solution

end
