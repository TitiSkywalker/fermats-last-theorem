import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Geometrically.Connected
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Geometrically.Basic
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyOpen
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
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.LocallyCartesianClosed.ChosenPullbacksAlong
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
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
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCover
import P2M.Util
namespace P2MW.S_AlgebraicGeometry_geometricallyConnected_of_bijective_algebraMap_sections

set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_geometricallyConnected_of_bijective_algebraMap_sections.AlgebraicGeometry Opposite TopologicalSpace"

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Spec IsIntegral Scheme geometrically_iff_of_commRing_of_isClosedUnderIsomorphisms GeometricallyConnected IsIntegral.of_isIso Scheme.TwoAffineOpenCover Scheme.TwoAffineOpenCover.specMap Scheme.TwoAffineOpenCover.algebraOfHom"
namespace Ws35Q1
p2m_open "AlgebraicGeometry"

theorem connectedSpace_of_forall_isIdempotentElem {X : Scheme.{u}} [Nontrivial Γ(X, ⊤)]
    (h : ∀ e : Γ(X, ⊤), IsIdempotentElem e → e = 0 ∨ e = 1) : ConnectedSpace X := by
  classical
  rw [connectedSpace_iff_clopen]
  refine ⟨?_, fun s hs => ?_⟩
  · by_contra hX
    haveI : IsEmpty X := not_nonempty_iff.mp hX
    have htop : (⊤ : X.Opens) = ⊥ := le_bot_iff.mp fun x _ => (IsEmpty.false x).elim
    haveI : Subsingleton Γ(X, ⊤) :=
      CommRingCat.subsingleton_of_isTerminal (X.sheaf.isTerminalOfEqEmpty htop)
    exact false_of_nontrivial_of_subsingleton Γ(X, ⊤)
  · let U : X.Opens := ⟨s, hs.isOpen⟩
    let V : X.Opens := ⟨sᶜ, hs.compl.isOpen⟩
    have hUV : U ⊓ V = ⊥ := TopologicalSpace.Opens.ext (Set.inter_compl_self s)
    have htop : U ⊔ V = ⊤ := by
      ext x
      simp only [Opens.coe_sup, Set.mem_union, Opens.coe_top, Set.mem_univ, iff_true]
      exact em (x ∈ s)
    have hsub : Subsingleton (X.sheaf.1.obj (op (U ⊓ V))) :=
      CommRingCat.subsingleton_of_isTerminal (X.sheaf.isTerminalOfEqEmpty hUV)

    let e' : Γ(X, U ⊔ V) := (X.sheaf.objSupIsoProdEqLocus U V).inv ⟨(1, 0), hsub.elim _ _⟩
    have he'U : X.presheaf.map (homOfLE le_sup_left).op e' = 1 :=
      X.sheaf.objSupIsoProdEqLocus_inv_fst U V _
    have he'V : X.presheaf.map (homOfLE le_sup_right).op e' = 0 :=
      X.sheaf.objSupIsoProdEqLocus_inv_snd U V _

    let ι : Γ(X, U ⊔ V) →+* Γ(X, ⊤) := (X.presheaf.map (eqToHom htop.symm).op).hom
    let π : Γ(X, ⊤) →+* Γ(X, U ⊔ V) := (X.presheaf.map (eqToHom htop).op).hom
    have hπι : ∀ z, π (ι z) = z := by
      intro z
      show (X.presheaf.map (eqToHom htop.symm).op ≫ X.presheaf.map (eqToHom htop).op) z = z
      rw [← X.presheaf.map_comp, ← op_comp, eqToHom_trans, eqToHom_refl, op_id, X.presheaf.map_id]
      rfl
    have hidem : IsIdempotentElem e' := by

      apply X.sheaf.eq_of_locally_eq₂ (homOfLE (le_sup_left : U ≤ U ⊔ V)) (homOfLE (le_sup_right : V ≤ U ⊔ V)) le_rfl
      · have := RingHom.map_mul (X.presheaf.map (homOfLE (le_sup_left : U ≤ U ⊔ V)).op).hom e' e'
        refine this.trans ?_
        change X.presheaf.map (homOfLE le_sup_left).op e' * X.presheaf.map (homOfLE le_sup_left).op e' =
          X.presheaf.map (homOfLE le_sup_left).op e'
        rw [he'U, mul_one]
      · have := RingHom.map_mul (X.presheaf.map (homOfLE (le_sup_right : V ≤ U ⊔ V)).op).hom e' e'
        refine this.trans ?_
        change X.presheaf.map (homOfLE le_sup_right).op e' * X.presheaf.map (homOfLE le_sup_right).op e' =
          X.presheaf.map (homOfLE le_sup_right).op e'
        rw [he'V, mul_zero]
    have hcases : e' = 0 ∨ e' = 1 := by
      rcases h (ι e') (hidem.map ι) with h0 | h1
      · left; rw [← hπι e', h0, map_zero]
      · right; rw [← hπι e', h1, map_one]
    rcases hcases with h0 | h1
    ·
      left
      by_contra hne
      obtain ⟨x, hx⟩ := Set.nonempty_iff_ne_empty.mpr hne
      haveI : Nonempty U := ⟨⟨x, hx⟩⟩
      have : (1 : Γ(X, U)) = 0 := by rw [← he'U, h0, map_zero]
      exact one_ne_zero this
    ·
      right
      by_contra hne
      obtain ⟨x, hx⟩ := (Set.ne_univ_iff_exists_notMem s).mp hne
      haveI : Nonempty V := ⟨⟨x, hx⟩⟩
      have : (0 : Γ(X, V)) = 1 := by rw [← he'V, h1, map_one]
      exact zero_ne_one this

theorem connectedSpace_of_bijective {K : Type u} [Field K] {X : Scheme.{u}} (φ : K →+* Γ(X, ⊤))
    (hφ : Function.Bijective φ) : ConnectedSpace X := by
  haveI : Nontrivial Γ(X, ⊤) := hφ.1.nontrivial
  refine connectedSpace_of_forall_isIdempotentElem fun e he => ?_
  obtain ⟨l, rfl⟩ := hφ.2 e
  have hl : IsIdempotentElem l := by
    apply hφ.1
    rw [map_mul]; exact he
  rcases IsIdempotentElem.iff_eq_zero_or_one.mp hl with rfl | rfl
  · left; exact map_zero φ
  · right; exact map_one φ

scoped instance isClosedUnderIsomorphisms_isIntegral :
    ObjectProperty.IsClosedUnderIsomorphisms (C := Scheme.{u}) (fun X : Scheme.{u} => IsIntegral X) :=
  ⟨fun e h => by haveI := h; exact IsIntegral.of_isIso e.hom⟩

end AlgebraicGeometry.Ws35Q1
p2m_reactivate "P2MW.S_AlgebraicGeometry_geometricallyConnected_of_bijective_algebraMap_sections.AlgebraicGeometry P2MW.S_AlgebraicGeometry_geometricallyConnected_of_bijective_algebraMap_sections.AlgebraicGeometry.Ws35Q1"
p2m_reactivate "P2MW.S_AlgebraicGeometry_geometricallyConnected_of_bijective_algebraMap_sections.AlgebraicGeometry"

open AlgebraicGeometry.Ws35Q1 in
theorem solution
    {R : Type u} [CommRing R] {C : Scheme.{u}} (c : C ⟶ Spec (CommRingCat.of R))
    (hH0 : ∀ (A : Type u) [CommRing A] [Algebra R A],
      letI := Scheme.TwoAffineOpenCover.algebraOfHom
        (Limits.pullback.snd c (Scheme.TwoAffineOpenCover.specMap R A)) ⊤
      Function.Bijective (algebraMap A Γ(Limits.pullback c (Scheme.TwoAffineOpenCover.specMap R A), ⊤))) :
    GeometricallyConnected c := by
  refine ⟨(geometrically_iff_of_commRing_of_isClosedUnderIsomorphisms (P := (ConnectedSpace ·))).mpr ?_⟩
  intro K _ _
  letI := Scheme.TwoAffineOpenCover.algebraOfHom
    (Limits.pullback.snd c (Scheme.TwoAffineOpenCover.specMap R K)) ⊤
  exact connectedSpace_of_bijective (algebraMap K Γ(Limits.pullback c (Scheme.TwoAffineOpenCover.specMap R K), ⊤)) (hH0 K)
