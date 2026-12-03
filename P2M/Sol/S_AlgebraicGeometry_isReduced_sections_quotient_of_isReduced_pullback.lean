import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Concrete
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicGeometry.Modules.Presheaf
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
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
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
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_isReduced_sections_quotient_of_isReduced_pullback

set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_isReduced_sections_quotient_of_isReduced_pullback.AlgebraicGeometry TensorProduct"

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Spec.map_comp affine_isReduced_iff IsAffineOpen.fromSpec_top IsAffineOpen.SpecMap_appLE_fromSpec Spec Spec.map Scheme pullbackSpecIso Scheme.isoSpec_Spec_inv IsOpenImmersion IsReduced isAffineOpen_top IsAffineOpen isReduced_of_isOpenImmersion Scheme.ΓSpecIso"
namespace ChartSpecialFibreReduced
p2m_open "AlgebraicGeometry"

theorem isReduced_quotient_of_isReduced_tensorProduct {R : Type*} [CommRing R] {κ : Type*} [Field κ] [Algebra R κ]
    (ϖ : R) (hϖ : algebraMap R κ ϖ = 0) (hmax : (Ideal.span {ϖ}).IsMaximal)
    (B : Type*) [CommRing B] [Algebra R B] [_root_.IsReduced (B ⊗[R] κ)] :
    _root_.IsReduced (B ⧸ Ideal.span {algebraMap R B ϖ}) := by
  set I : Ideal R := Ideal.span {ϖ} with hI
  haveI : I.IsMaximal := hmax
  letI : Field (R ⧸ I) := Ideal.Quotient.field I

  have hIle : ∀ r ∈ I, Algebra.ofId R κ r = 0 := by
    intro r hr
    obtain ⟨s, rfl⟩ := Ideal.mem_span_singleton'.mp hr
    rw [map_mul, show Algebra.ofId R κ ϖ = algebraMap R κ ϖ from rfl, hϖ, mul_zero]
  let ι : (R ⧸ I) →ₐ[R] κ := Ideal.Quotient.liftₐ I (Algebra.ofId R κ) hIle
  letI : Algebra (R ⧸ I) κ := ι.toRingHom.toAlgebra
  haveI : IsScalarTower R (R ⧸ I) κ := IsScalarTower.of_algebraMap_eq fun r => by
    show algebraMap R κ r = ι (Ideal.Quotient.mk I r)
    simp [ι]

  have hmap : I.map (algebraMap R B) = Ideal.span {algebraMap R B ϖ} := by
    rw [hI, Ideal.map_span, Set.image_singleton]
  let e : (B ⧸ Ideal.span {algebraMap R B ϖ}) ≃+* B ⊗[R] (R ⧸ I) :=
    (Ideal.quotEquivOfEq hmap.symm).trans (Algebra.TensorProduct.quotIdealMapEquivTensorQuot B I).toRingEquiv

  let g : B ⊗[R] (R ⧸ I) →ₐ[R] B ⊗[R] κ := Algebra.TensorProduct.map (AlgHom.id R B) ι
  have hmk : Function.Injective (TensorProduct.mk (R ⧸ I) κ ((R ⧸ I) ⊗[R] B) 1) :=
    Module.FaithfullyFlat.tensorProduct_mk_injective (A := R ⧸ I) (B := κ) ((R ⧸ I) ⊗[R] B)
  have hg : ∀ x, g x = TensorProduct.comm R κ B
      (TensorProduct.AlgebraTensorModule.cancelBaseChange R (R ⧸ I) (R ⧸ I) κ B
        (TensorProduct.mk (R ⧸ I) κ ((R ⧸ I) ⊗[R] B) 1 (TensorProduct.comm R B (R ⧸ I) x))) := by
    intro x
    induction x using TensorProduct.induction_on with
    | zero => simp
    | tmul b a =>
        simp only [g, Algebra.TensorProduct.map_tmul, AlgHom.id_apply, TensorProduct.comm_tmul, TensorProduct.mk_apply,
          TensorProduct.AlgebraTensorModule.cancelBaseChange_tmul, Algebra.smul_def, mul_one]
        rfl
    | add x y hx hy => simp only [map_add, hx, hy]
  have hginj : Function.Injective g := by
    intro x y hxy
    rw [hg, hg] at hxy
    exact (TensorProduct.comm R B (R ⧸ I)).injective (hmk
      ((TensorProduct.AlgebraTensorModule.cancelBaseChange R (R ⧸ I) (R ⧸ I) κ B).injective
        ((TensorProduct.comm R κ B).injective hxy)))
  haveI : _root_.IsReduced (B ⊗[R] (R ⧸ I)) := isReduced_of_injective g hginj
  exact isReduced_of_injective e e.injective

end AlgebraicGeometry.ChartSpecialFibreReduced

open AlgebraicGeometry.ChartSpecialFibreReduced in

theorem solution
    {R : Type u} [CommRing R] {κ : Type u} [Field κ] (φ : R →+* κ) (ϖ : R)
    (hϖ : φ ϖ = 0) (hmax : (Ideal.span {ϖ}).IsMaximal)
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R)) [IsReduced (pullback f (Spec.map (CommRingCat.ofHom φ)))]
    (V : X.Opens) (hV : IsAffineOpen V) :
    letI := ((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ f.appLE ⊤ V le_top).hom.toAlgebra
    _root_.IsReduced (Γ(X, V) ⧸ Ideal.span {algebraMap R Γ(X, V) ϖ}) := by
  letI hRB := ((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ f.appLE ⊤ V le_top).hom.toAlgebra
  letI := φ.toAlgebra

  have e₁ : Spec.map (CommRingCat.ofHom (algebraMap R Γ(X, V))) = hV.fromSpec ≫ f := by
    change Spec.map (CommRingCat.ofHom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ f.appLE ⊤ V le_top).hom) = _
    rw [CommRingCat.ofHom_hom, Spec.map_comp, ← Scheme.isoSpec_Spec_inv, ← IsAffineOpen.fromSpec_top,
      IsAffineOpen.SpecMap_appLE_fromSpec f (isAffineOpen_top _) hV le_top]
  let j : Spec (CommRingCat.of (Γ(X, V) ⊗[R] κ)) ⟶ pullback f (Spec.map (CommRingCat.ofHom φ)) :=
    (pullbackSpecIso R Γ(X, V) κ).inv ≫ (pullback.congrHom e₁ rfl).hom ≫
      (pullbackRightPullbackFstIso f (Spec.map (CommRingCat.ofHom φ)) hV.fromSpec).inv ≫
        pullback.snd hV.fromSpec (pullback.fst f (Spec.map (CommRingCat.ofHom φ)))
  haveI : IsOpenImmersion j := inferInstance
  haveI : IsReduced (Spec (CommRingCat.of (Γ(X, V) ⊗[R] κ))) := isReduced_of_isOpenImmersion j
  haveI : _root_.IsReduced (Γ(X, V) ⊗[R] κ) := (affine_isReduced_iff (CommRingCat.of (Γ(X, V) ⊗[R] κ))).mp inferInstance
  exact isReduced_quotient_of_isReduced_tensorProduct (κ := κ) ϖ hϖ hmax Γ(X, V)

end S_AlgebraicGeometry_isReduced_sections_quotient_of_isReduced_pullback
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_isReduced_sections_quotient_of_isReduced_pullback.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TensorProduct

theorem AlgebraicGeometry.isReduced_sections_quotient_of_isReduced_pullback
    {R : Type u} [CommRing R] {κ : Type u} [Field κ] (φ : R →+* κ) (ϖ : R)
    (hϖ : φ ϖ = 0) (hmax : (Ideal.span {ϖ}).IsMaximal)
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R)) [IsReduced (pullback f (Spec.map (CommRingCat.ofHom φ)))]
    (V : X.Opens) (hV : IsAffineOpen V) :
    letI := ((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ f.appLE ⊤ V le_top).hom.toAlgebra
    _root_.IsReduced (Γ(X, V) ⧸ Ideal.span {algebraMap R Γ(X, V) ϖ}) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isReduced_sections_quotient_of_isReduced_pullback.solution

end
