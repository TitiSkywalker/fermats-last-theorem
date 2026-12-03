import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.LocallyCartesianClosed.ChosenPullbacksAlong
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_isReduced_of_flat_of_isReduced_pullback_of_isFractionRing

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TensorProduct

universe u

namespace P2mFlatReduced

theorem isReduced_of_flat_of_isReduced_tensor
    {R : Type u} [CommRing R] [IsDomain R] (K : Type u) [CommRing K] [Algebra R K] [IsFractionRing R K]
    (A : Type u) [CommRing A] [Algebra R A] [Module.Flat R A] [IsReduced (K ⊗[R] A)] :
    IsReduced A := by
  refine ⟨fun a ha => ?_⟩
  have h1 : IsNilpotent ((1 : K) ⊗ₜ[R] a) := by
    have := ha.map (Algebra.TensorProduct.includeRight (R := R) (A := K) (B := A))
    simpa [Algebra.TensorProduct.includeRight_apply] using this
  have h2 : ((1 : K) ⊗ₜ[R] a) = 0 := h1.eq_zero
  have h3 : (TensorProduct.mk R K A 1) a = 0 := h2
  obtain ⟨s, hs⟩ := (IsLocalizedModule.eq_zero_iff (nonZeroDivisors R) (TensorProduct.mk R K A 1)).mp h3
  have hreg := Module.Flat.isSMulRegular_of_nonZeroDivisors (M := A) s.2
  exact hreg (show (s : R) • a = (s : R) • 0 by rw [smul_zero, ← Submonoid.smul_def, hs])

theorem isReduced_of_ringEquiv {A B : Type u} [CommRing A] [CommRing B] (e : A ≃+* B) [IsReduced A] :
    IsReduced B :=
  isReduced_of_injective e.symm.toRingHom e.symm.injective

theorem isReduced_affine
    {R : Type u} [CommRing R] [IsDomain R] (K : Type u) [CommRing K] [Algebra R K] [IsFractionRing R K]
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R)) [Flat f]
    [IsReduced (pullback f (Spec.map (CommRingCat.ofHom (algebraMap R K))))]
    (Y : Scheme.{u}) [IsAffine Y] (u₀ : Y ⟶ X) [IsOpenImmersion u₀] :
    IsReduced Y := by
  set sK := Spec.map (CommRingCat.ofHom (algebraMap R K)) with hsK
  let A : CommRingCat.{u} := Γ(Y, ⊤)
  let u : Spec A ⟶ X := Y.isoSpec.inv ≫ u₀
  let φ : CommRingCat.of R ⟶ A := Spec.preimage (u ≫ f)
  have hφ : Spec.map φ = u ≫ f := Spec.map_preimage _

  letI : Algebra R A := φ.hom.toAlgebra
  haveI : Module.Flat R A := by
    have : Flat (Spec.map φ) := by rw [hφ]; infer_instance
    have hflat : φ.hom.Flat := (HasRingHomProperty.Spec_iff (P := @Flat)).mp this
    exact hflat

  haveI : IsReduced (pullback (u ≫ f) sK) := by
    let e := pullbackRightPullbackFstIso f sK u
    haveI : IsReduced (pullback u (pullback.fst f sK)) :=
      isReduced_of_isOpenImmersion (pullback.snd u (pullback.fst f sK))
    exact isReduced_of_isOpenImmersion e.inv
  haveI : IsReduced (pullback (Spec.map (CommRingCat.ofHom (algebraMap R A))) sK) := by
    have hg : Spec.map (CommRingCat.ofHom (algebraMap R A)) = u ≫ f := hφ
    exact isReduced_of_isOpenImmersion (pullback.congrHom hg rfl).hom
  haveI : IsReduced (Spec (CommRingCat.of (A ⊗[R] K))) :=
    isReduced_of_isOpenImmersion (pullbackSpecIso R A K).inv
  haveI : _root_.IsReduced (A ⊗[R] K) := (affine_isReduced_iff (CommRingCat.of (A ⊗[R] K))).mp inferInstance
  haveI : _root_.IsReduced (K ⊗[R] A) :=
    isReduced_of_ringEquiv (Algebra.TensorProduct.comm R A K).toRingEquiv
  haveI : _root_.IsReduced A := isReduced_of_flat_of_isReduced_tensor (R := R) K A
  haveI : _root_.IsReduced Γ(Y, ⊤) := this
  exact isReduced_of_isAffine_isReduced Y

end P2mFlatReduced

open P2mFlatReduced in

theorem solution
    {R : Type u} [CommRing R] [IsDomain R] (K : Type u) [CommRing K] [Algebra R K] [IsFractionRing R K]
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R)) [Flat f]
    [IsReduced (pullback f (Spec.map (CommRingCat.ofHom (algebraMap R K))))] :
    IsReduced X := by
  haveI : ∀ i, IsReduced (X.affineCover.X i) := fun i =>
    isReduced_affine K f (X.affineCover.X i) (X.affineCover.f i)
  exact IsReduced.of_openCover (𝒰 := X.affineCover)

end S_AlgebraicGeometry_isReduced_of_flat_of_isReduced_pullback_of_isFractionRing
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_isReduced_of_flat_of_isReduced_pullback_of_isFractionRing.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.isReduced_of_flat_of_isReduced_pullback_of_isFractionRing
    {R : Type u} [CommRing R] [IsDomain R] (K : Type u) [CommRing K] [Algebra R K] [IsFractionRing R K]
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R)) [Flat f]
    [IsReduced (pullback f (Spec.map (CommRingCat.ofHom (algebraMap R K))))] :
    IsReduced X := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isReduced_of_flat_of_isReduced_pullback_of_isFractionRing.solution

end
