import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Geometrically.Integral
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Geometrically.Irreducible
import Mathlib.AlgebraicGeometry.Geometrically.Reduced
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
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
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.LocallyCartesianClosed.ChosenPullbacksAlong
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.CountableDenseLinearOrder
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
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCover
import Theorems.Thm_AlgebraicGeometry_Scheme_TwoAffineOpenCover_exists_baseChangeIsos_structureSheaf
namespace P2MW.S_AlgebraicGeometry_Scheme_TwoAffineOpenCover_isIntegral_pullback_and_nonempty_of_isDomain_tensorProduct

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry
open scoped TensorProduct

namespace F1Aux

theorem preirreducibleSpace_of_two_opens {X : Type*} [TopologicalSpace X] {U₁ U₂ : Set X}
    (h₁ : IsPreirreducible U₁) (h₂ : IsPreirreducible U₂) (ho₁ : IsOpen U₁)
    (hcov : U₁ ∪ U₂ = Set.univ) (hmeet : (U₁ ∩ U₂).Nonempty) : PreirreducibleSpace X := by
  have key : ∀ w : Set X, IsOpen w → w.Nonempty → (U₁ ∩ w).Nonempty := by
    intro w hw ⟨x, hx⟩
    have hx' : x ∈ U₁ ∪ U₂ := hcov ▸ Set.mem_univ x
    rcases hx' with h | h
    · exact ⟨x, h, hx⟩
    · obtain ⟨y, hy⟩ := hmeet
      have := h₂ w U₁ hw ho₁ ⟨x, h, hx⟩ ⟨y, hy.2, hy.1⟩
      obtain ⟨z, _, hzw, hz1⟩ := this
      exact ⟨z, hz1, hzw⟩
  refine PreirreducibleSpace.of_forall_nonempty_inter fun u v hu hv hune hvne => ?_
  obtain ⟨z, _, hz⟩ := h₁ u v hu hv (key u hu hune) (key v hv hvne)
  exact ⟨z, hz⟩

theorem isIntegral_and_nonempty_of_isAffineOpen_of_isDomain {Y : Scheme.{u}} (U : Y.Opens) (hU : IsAffineOpen U)
    [IsDomain Γ(Y, U)] : IsIntegral (U : Scheme.{u}) ∧ Nonempty U := by
  haveI : IsIntegral (Spec Γ(Y, U)) := (affine_isIntegral_iff _).mpr inferInstance
  haveI hne : Nonempty (U : Scheme.{u}) := Nonempty.map hU.isoSpec.inv.base inferInstance
  exact ⟨isIntegral_of_isOpenImmersion hU.isoSpec.hom, hne⟩

theorem nonempty_of_isAffineOpen_of_nontrivial {Y : Scheme.{u}} (U : Y.Opens) (hU : IsAffineOpen U)
    [Nontrivial Γ(Y, U)] : Nonempty U :=
  Nonempty.map hU.isoSpec.inv.base inferInstance

end F1Aux

open F1Aux in
theorem solution
    {R : Type u} [CommRing R] {X : Scheme.{u}} (𝒱 : X.TwoAffineOpenCover) (c : X ⟶ Spec (.of R))
    (k : Type u) [CommRing k] [Algebra R k]
    [IsDomain (k ⊗[R] (𝒱.cover c).A0)] [IsDomain (k ⊗[R] (𝒱.cover c).A1)]
    [Nontrivial (k ⊗[R] (𝒱.cover c).A01)] :
    IsIntegral (Limits.pullback c (Scheme.TwoAffineOpenCover.specMap R k)) ∧
      Nonempty (𝒱.pullback c k).U0 ∧ Nonempty (𝒱.pullback c k).U1 := by

  obtain ⟨e0, e1, e01, -, -, -, -, -, -, -⟩ :=
    AlgebraicGeometry.Scheme.TwoAffineOpenCover.exists_baseChangeIsos_structureSheaf 𝒱 c k
  set Y := Limits.pullback c (Scheme.TwoAffineOpenCover.specMap R k) with hY
  set c' := Limits.pullback.snd c (Scheme.TwoAffineOpenCover.specMap R k) with hc'
  set 𝒲 := 𝒱.pullback c k with h𝒲

  haveI hd0 : IsDomain Γ(Y, 𝒲.U0) := by
    show IsDomain (𝒲.cover c').A0
    exact MulEquiv.isDomain _ e0.symm.toMulEquiv
  haveI hd1 : IsDomain Γ(Y, 𝒲.U1) := by
    show IsDomain (𝒲.cover c').A1
    exact MulEquiv.isDomain _ e1.symm.toMulEquiv
  haveI hn01 : Nontrivial Γ(Y, 𝒲.U0 ⊓ 𝒲.U1) := by
    show Nontrivial (𝒲.cover c').A01
    exact e01.symm.toEquiv.nontrivial

  obtain ⟨hi0, hne0⟩ := isIntegral_and_nonempty_of_isAffineOpen_of_isDomain 𝒲.U0 𝒲.isAffineOpen_U0
  obtain ⟨hi1, hne1⟩ := isIntegral_and_nonempty_of_isAffineOpen_of_isDomain 𝒲.U1 𝒲.isAffineOpen_U1
  have hne01 : Nonempty (𝒲.U0 ⊓ 𝒲.U1 : Y.Opens) :=
    nonempty_of_isAffineOpen_of_nontrivial (𝒲.U0 ⊓ 𝒲.U1) 𝒲.isAffineOpen_inf
  refine ⟨?_, hne0, hne1⟩
  rw [isIntegral_iff_irreducibleSpace_and_isReduced]
  refine ⟨?_, ?_⟩
  ·
    have hirr : ∀ (U : Y.Opens), IsIntegral (U : Scheme.{u}) → IsPreirreducible (U : Set Y) := by
      intro U hU
      haveI : IrreducibleSpace (U : Scheme.{u}) := inferInstance
      haveI : PreirreducibleSpace (U : Set Y) := by
        show PreirreducibleSpace (U : Scheme.{u}); infer_instance
      exact IsPreirreducible.of_subtype
    have hcov : (𝒲.U0 : Set Y) ∪ (𝒲.U1 : Set Y) = Set.univ := by
      rw [← TopologicalSpace.Opens.coe_sup, 𝒲.sup_eq_top, TopologicalSpace.Opens.coe_top]
    have hmeet : ((𝒲.U0 : Set Y) ∩ (𝒲.U1 : Set Y)).Nonempty := by
      obtain ⟨z⟩ := hne01
      exact ⟨z.1, z.2⟩
    haveI : PreirreducibleSpace Y :=
      preirreducibleSpace_of_two_opens (hirr _ hi0) (hirr _ hi1)
        𝒲.U0.isOpen hcov hmeet
    obtain ⟨y, -⟩ := hmeet
    exact ⟨⟨y⟩⟩
  ·
    have hU : TopologicalSpace.IsOpenCover (fun b : Bool => cond b 𝒲.U0 𝒲.U1) := by
      rw [TopologicalSpace.IsOpenCover, eq_top_iff]
      rintro y -
      have hy : y ∈ (𝒲.U0 ⊔ 𝒲.U1 : Y.Opens) := by rw [𝒲.sup_eq_top]; trivial
      rcases hy with h | h
      · exact TopologicalSpace.Opens.mem_iSup.mpr ⟨true, h⟩
      · exact TopologicalSpace.Opens.mem_iSup.mpr ⟨false, h⟩
    let 𝒰 : Y.OpenCover := Y.openCoverOfIsOpenCover (fun b : Bool => cond b 𝒲.U0 𝒲.U1) hU
    haveI hred : ∀ b : Bool, IsReduced ((cond b 𝒲.U0 𝒲.U1 : Y.Opens) : Scheme.{u}) := by
      intro b
      cases b
      · change IsReduced (𝒲.U1 : Scheme.{u}); haveI := hi1; infer_instance
      · change IsReduced (𝒲.U0 : Scheme.{u}); haveI := hi0; infer_instance
    haveI : ∀ b, IsReduced (𝒰.X b) := fun b => hred b
    exact IsReduced.of_openCover _ 𝒰
