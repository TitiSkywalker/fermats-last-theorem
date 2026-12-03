import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Graph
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
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.AlgClosed.Basic
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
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
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Satisfiability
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
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_CurveModel
import Lean.Compiler.LCNF.Main
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinDo.For
import Lean.Elab.BuiltinDo.If
import Lean.Elab.BuiltinDo.Jump
import Lean.Elab.BuiltinDo.Let
import Lean.Elab.BuiltinDo.Match
import Lean.Elab.BuiltinDo.MatchExpr
import Lean.Elab.BuiltinDo.Misc
import Lean.Elab.BuiltinDo.Repeat
import Lean.Elab.BuiltinDo.TryCatch
import Lean.Elab.BuiltinEvalCommand
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.DocString
import Lean.Elab.ErrorExplanation
import Lean.Elab.Extra
import Lean.Elab.GenInjective
import Lean.Elab.GuardMsgs
import Lean.Elab.Idbg
import Lean.Elab.Inductive
import Lean.Elab.InfoTrees
import Lean.Elab.InheritDoc
import Lean.Elab.LetRec
import Lean.Elab.Macro
import Lean.Elab.MacroRules
import Lean.Elab.MatchExpr
import Lean.Elab.Mixfix
import Lean.Elab.Print
import Lean.Elab.Quotation
import Lean.Elab.RecommendedSpelling
import Lean.Elab.StructInst
import Lean.Elab.Structure
import Lean.Elab.Tactic.AsAuxLemma
import Lean.Elab.Tactic.BVDecide.BVTrace
import Lean.Elab.Tactic.BVDecide.Normalize
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Rewrite
import Lean.Elab.Tactic.Conv.Unfold
import Lean.Elab.Tactic.Decide
import Lean.Elab.Tactic.DiscrTreeKey
import Lean.Elab.Tactic.Do.Internal.VCGen.Frontend
import Lean.Elab.Tactic.Do.ProofMode.Cases
import Lean.Elab.Tactic.Do.ProofMode.Clear
import Lean.Elab.Tactic.Do.ProofMode.Constructor
import Lean.Elab.Tactic.Do.ProofMode.Delab
import Lean.Elab.Tactic.Do.ProofMode.Exfalso
import Lean.Elab.Tactic.Do.ProofMode.Have
import Lean.Elab.Tactic.Do.ProofMode.LeftRight
import Lean.Elab.Tactic.Do.ProofMode.Refine
import Lean.Elab.Tactic.Do.ProofMode.RenameI
import Lean.Elab.Tactic.Do.ProofMode.Revert
import Lean.Elab.Tactic.Do.ProofMode.Specialize
import Lean.Elab.Tactic.Do.Spec
import Lean.Elab.Tactic.Do.Syntax
import Lean.Elab.Tactic.ExposeNames
import Lean.Elab.Tactic.Generalize
import Lean.Elab.Tactic.Grind.BuiltinTactic
import Lean.Elab.Tactic.Grind.Cbv
import Lean.Elab.Tactic.Grind.DSimp
import Lean.Elab.Tactic.Grind.DSimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Have
import Lean.Elab.Tactic.Grind.Lint
import Lean.Elab.Tactic.Grind.RegisterSymDSimp
import Lean.Elab.Tactic.Grind.RegisterSymSimp
import Lean.Elab.Tactic.Grind.Rewrite
import Lean.Elab.Tactic.Grind.ShowState
import Lean.Elab.Tactic.Grind.SimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Sym
import Lean.Elab.Tactic.Grind.Trace
import Lean.Elab.Tactic.Guard
import Lean.Elab.Tactic.Impossible
import Lean.Elab.Tactic.Injection
import Lean.Elab.Tactic.Match
import Lean.Elab.Tactic.NormCast
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Delta
import Lean.Elab.Tactic.Do.Internal.VCGen.Driver
import Lean.Elab.Tactic.Do.Internal.VCGen.FrameProcAttr
import Lean.Elab.Tactic.Do.ProofMode.Assumption
import Lean.Elab.Tactic.Do.ProofMode.Frame
import Lean.Elab.Tactic.Do.ProofMode.Intro
import Lean.Elab.Tactic.Do.ProofMode.Pure
import Lean.Elab.Tactic.Do.VCGen
import Lean.Elab.Tactic.Do.VCGen.SuggestInvariant
import Lean.Elab.Tactic.Grind.Filter
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
namespace P2MW.S_AlgebraicCurve_CurveModel_ffEquiv_symm_germToFunctionField_sub_algebraMap_mem_nonunits_pointEquivPlace_of_comp_eq_specMap_comp

set_option autoImplicit false

universe u v

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicCurve Opposite

namespace ChartValueCongruence

variable {K : Type u} [Field K]

theorem eq_closedPoint (x : Spec (CommRingCat.of K)) : x = IsLocalRing.closedPoint K :=
  Subsingleton.elim _ _

theorem top_le_preimage {X : Scheme.{u}} (z : Spec (CommRingCat.of K) ⟶ X) (U : X.Opens)
    (h : z.base (IsLocalRing.closedPoint K) ∈ U) : (⊤ : (Spec (CommRingCat.of K)).Opens) ≤ z ⁻¹ᵁ U := by
  rintro x -
  show z.base x ∈ U
  rwa [eq_closedPoint x]

noncomputable def ev {X : Scheme.{u}} (z : Spec (CommRingCat.of K) ⟶ X) (U : X.Opens)
    (h : z.base (IsLocalRing.closedPoint K) ∈ U) : Γ(X, U) →+* K :=
  (Scheme.ΓSpecIso (CommRingCat.of K)).hom.hom.comp (z.appLE U ⊤ (top_le_preimage z U h)).hom

theorem ev_eq_stalkClosedPointTo {X : Scheme.{u}} (z : Spec (CommRingCat.of K) ⟶ X) (U : X.Opens)
    (h : z.base (IsLocalRing.closedPoint K) ∈ U) (t : Γ(X, U)) :
    ev z U h t = (Scheme.stalkClosedPointTo z).hom ((X.presheaf.germ U _ h).hom t) := by
  have H := Scheme.germ_stalkClosedPointTo z U h
  have h2 := congrArg (fun φ => φ.hom t) H
  simp only [CommRingCat.hom_comp, RingHom.comp_apply] at h2
  rw [h2]
  simp only [ev, RingHom.comp_apply, Iso.trans_hom, Functor.mapIso_hom, Iso.op_hom, CommRingCat.hom_comp,
    Scheme.Hom.appLE]
  congr 3

theorem ev_chart {X : Scheme.{u}} {Y : Scheme.{u}} (f : X ⟶ Y) {B : Type u} [CommRing B]
    (ι : Spec (CommRingCat.of B) ⟶ Y) [IsOpenImmersion ι]
    (z : Spec (CommRingCat.of K) ⟶ X) (β : B →+* K) (hz : z ≫ f = Spec.map (CommRingCat.ofHom β) ≫ ι)
    (h : z.base (IsLocalRing.closedPoint K) ∈ f ⁻¹ᵁ (ι ''ᵁ ⊤)) (b : B) :
    ev z (f ⁻¹ᵁ (ι ''ᵁ ⊤)) h ((f.app (ι ''ᵁ ⊤)).hom ((ι.appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of B)).inv b))) = β b := by
  simp only [ev, RingHom.comp_apply]
  have h1 : (f.app (ι ''ᵁ ⊤) ≫ z.appLE (f ⁻¹ᵁ (ι ''ᵁ ⊤)) ⊤ (top_le_preimage z _ h)) =
      (z ≫ f).appLE (ι ''ᵁ ⊤) ⊤ (top_le_preimage z _ h) := (Scheme.Hom.comp_appLE z f _ _ _).symm
  have key : ∀ {g g' : Spec (CommRingCat.of K) ⟶ Y} (hg : g = g') (e : (⊤ : (Spec (CommRingCat.of K)).Opens) ≤ g ⁻¹ᵁ (ι ''ᵁ ⊤)),
      g.appLE (ι ''ᵁ ⊤) ⊤ e = g'.appLE (ι ''ᵁ ⊤) ⊤ (hg ▸ e) := by
    intro g g' hg e
    subst hg
    rfl
  have h2 : (z ≫ f).appLE (ι ''ᵁ ⊤) ⊤ (top_le_preimage z _ h) =
      ι.appLE (ι ''ᵁ ⊤) ⊤ (by rw [Scheme.Hom.preimage_image_eq]) ≫ (Spec.map (CommRingCat.ofHom β)).appLE ⊤ ⊤ le_top := by
    rw [key hz, Scheme.Hom.appLE_comp_appLE]
  have h3 : (ι.appIso ⊤).inv ≫ ι.appLE (ι ''ᵁ ⊤) ⊤ (by rw [Scheme.Hom.preimage_image_eq]) = 𝟙 _ := by
    rw [Scheme.Hom.appIso_inv_appLE]
    convert (Spec (CommRingCat.of B)).presheaf.map_id _
    rfl
  have h4 : (Spec.map (CommRingCat.ofHom β)).appLE ⊤ ⊤ le_top = (Spec.map (CommRingCat.ofHom β)).appTop :=
    Scheme.Hom.appLE_eq_app _
  have h3' : ∀ {W : CommRingCat} (k : Γ(Spec (CommRingCat.of B), ⊤) ⟶ W),
      (ι.appIso ⊤).inv ≫ ι.appLE (ι ''ᵁ ⊤) ⊤ (by rw [Scheme.Hom.preimage_image_eq]) ≫ k = k := by
    intro W k
    rw [← Category.assoc, h3, Category.id_comp]
  have hcomp : (Scheme.ΓSpecIso (CommRingCat.of B)).inv ≫ ((ι.appIso ⊤).inv ≫
      ((f.app (ι ''ᵁ ⊤) ≫ z.appLE (f ⁻¹ᵁ (ι ''ᵁ ⊤)) ⊤ (top_le_preimage z _ h)) ≫
        (Scheme.ΓSpecIso (CommRingCat.of K)).hom)) = CommRingCat.ofHom β := by
    rw [h1, h2, Category.assoc, h3', h4, ← Category.assoc, ← Scheme.ΓSpecIso_inv_naturality,
      Category.assoc, Iso.inv_hom_id, Category.comp_id]
  have := congrArg (fun φ : CommRingCat.of B ⟶ CommRingCat.of K => φ.hom b) hcomp
  simpa using this

noncomputable def cst {X : Scheme.{u}} (g : X ⟶ Spec (CommRingCat.of K)) (U : X.Opens) (c : K) : Γ(X, U) :=
  (X.presheaf.map (homOfLE (le_top : U ≤ ⊤)).op).hom
    ((Scheme.Hom.appTop g).hom ((Scheme.ΓSpecIso (CommRingCat.of K)).inv.hom c))

theorem ev_cst {X : Scheme.{u}} (g : X ⟶ Spec (CommRingCat.of K)) (z : Spec (CommRingCat.of K) ⟶ X)
    (hz : z ≫ g = 𝟙 _) (U : X.Opens) (h : z.base (IsLocalRing.closedPoint K) ∈ U) (c : K) :
    ev z U h (cst g U c) = c := by
  have hcomp : (Scheme.ΓSpecIso (CommRingCat.of K)).inv ≫ Scheme.Hom.appTop g ≫
      X.presheaf.map (homOfLE (le_top : U ≤ ⊤)).op ≫ z.appLE U ⊤ (top_le_preimage z U h) ≫
        (Scheme.ΓSpecIso (CommRingCat.of K)).hom = 𝟙 _ := by
    rw [Scheme.Hom.map_appLE_assoc]
    have key : ∀ {g₁ g₂ : Spec (CommRingCat.of K) ⟶ Spec (CommRingCat.of K)} (hg : g₁ = g₂)
        (e : (⊤ : (Spec (CommRingCat.of K)).Opens) ≤ g₁ ⁻¹ᵁ ⊤),
        g₁.appLE ⊤ ⊤ e = g₂.appLE ⊤ ⊤ (hg ▸ e) := by
      intro g₁ g₂ hg e
      subst hg
      rfl
    have : Scheme.Hom.appTop g ≫ z.appLE ⊤ ⊤ ((top_le_preimage z U h).trans
        ((TopologicalSpace.Opens.map z.base).map (homOfLE (le_top : U ≤ ⊤))).le) = 𝟙 _ := by
      rw [Scheme.Hom.appTop]
      change g.app ⊤ ≫ z.appLE (g ⁻¹ᵁ ⊤) ⊤ _ = _
      rw [← Scheme.Hom.comp_appLE, key hz, Scheme.Hom.appLE, Scheme.Hom.id_app]
      erw [Category.id_comp]
      convert (Spec (CommRingCat.of K)).presheaf.map_id _
      rfl
    rw [← Category.assoc (Scheme.Hom.appTop g), this, Category.id_comp, Iso.inv_hom_id]
  have := congrArg (fun φ : CommRingCat.of K ⟶ CommRingCat.of K => φ.hom c) hcomp
  simp only [CommRingCat.hom_comp, RingHom.comp_apply, CommRingCat.hom_id, RingHom.id_apply] at this
  exact this

theorem ffEquiv_symm_germToFunctionField_cst {L : Type v} [Field L] [Algebra K L] (N : CurveModel K L)
    (U : N.C.Opens) [Nonempty (Scheme.Opens.toScheme U)] (c : K) :
    N.ffEquiv.symm (N.C.germToFunctionField U (cst N.toBase U c)) = algebraMap K L c := by
  rw [RingEquiv.symm_apply_eq, N.ffEquiv_algebraMap]
  simp only [cst]
  rw [← CommRingCat.comp_apply, Scheme.germToFunctionField, TopCat.Presheaf.germ_res]
  rfl

end ChartValueCongruence

open ChartValueCongruence in
theorem solution
    {K : Type u} [Field K] [IsAlgClosed K] {L : Type v} [Field L] [Algebra K L] (N : CurveModel K L)
    {Y : Scheme.{u}} (f : N.C ⟶ Y) {B : Type u} [CommRing B] (ι : Spec (CommRingCat.of B) ⟶ Y) [IsOpenImmersion ι]
    [Nonempty (Scheme.Opens.toScheme (f ⁻¹ᵁ (ι ''ᵁ ⊤)))]
    (z : {q : Spec (CommRingCat.of K) ⟶ N.C // q ≫ N.toBase = 𝟙 _}) (β : B →+* K)
    (hz : z.1 ≫ f = Spec.map (CommRingCat.ofHom β) ≫ ι) (b : B) :
    N.ffEquiv.symm (N.C.germToFunctionField (f ⁻¹ᵁ (ι ''ᵁ ⊤))
        ((f.app (ι ''ᵁ ⊤)).hom ((ι.appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of B)).inv b)))) -
      algebraMap K L (β b) ∈ (N.pointEquivPlace z).toValuationSubring.nonunits := by
  have hpt : z.1.base (IsLocalRing.closedPoint K) ∈ f ⁻¹ᵁ (ι ''ᵁ ⊤) := by
    show (z.1 ≫ f).base (IsLocalRing.closedPoint K) ∈ ι ''ᵁ ⊤
    rw [hz, Scheme.Hom.image_top_eq_opensRange]
    exact ⟨_, rfl⟩

  let x : closedPoints N.C := pointEquivClosedPoint N.toBase z
  let φ : (N.C.presheaf.stalk (z.1.base (IsLocalRing.closedPoint K))) →+* L :=
    N.ffEquiv.symm.toRingHom.comp
      (algebraMap (N.C.presheaf.stalk (z.1.base (IsLocalRing.closedPoint K))) N.C.functionField)
  have hφinj : Function.Injective φ :=
    N.ffEquiv.symm.injective.comp
      (IsFractionRing.injective (N.C.presheaf.stalk (z.1.base (IsLocalRing.closedPoint K))) N.C.functionField)
  have hrange : φ.range = (N.placeOfPoint x).toValuationSubring.toSubring := N.range_stalk_eq x
  have hread : ∀ t : Γ(N.C, f ⁻¹ᵁ (ι ''ᵁ ⊤)),
      N.ffEquiv.symm (N.C.germToFunctionField (f ⁻¹ᵁ (ι ''ᵁ ⊤)) t) =
        φ ((N.C.presheaf.germ (f ⁻¹ᵁ (ι ''ᵁ ⊤)) _ hpt).hom t) := by
    intro t
    show N.ffEquiv.symm _ = N.ffEquiv.symm ((N.C.presheaf.stalkSpecializes _).hom
      ((N.C.presheaf.germ (f ⁻¹ᵁ (ι ''ᵁ ⊤)) _ hpt).hom t))
    rw [← CommRingCat.comp_apply, TopCat.Presheaf.germ_stalkSpecializes]

  have hm : (N.C.presheaf.germ (f ⁻¹ᵁ (ι ''ᵁ ⊤)) _ hpt).hom
      ((f.app (ι ''ᵁ ⊤)).hom ((ι.appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of B)).inv b)) -
        cst N.toBase (f ⁻¹ᵁ (ι ''ᵁ ⊤)) (β b)) ∈ IsLocalRing.maximalIdeal _ := by
    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
    intro hu
    have h1 := hu.map (Scheme.stalkClosedPointTo z.1).hom
    rw [← ev_eq_stalkClosedPointTo, map_sub, ev_chart f ι z.1 β hz hpt b, ev_cst N.toBase z.1 z.2 _ hpt,
      sub_self] at h1
    exact not_isUnit_zero h1

  rw [CurveModel.pointEquivPlace_apply, ← ffEquiv_symm_germToFunctionField_cst N (f ⁻¹ᵁ (ι ''ᵁ ⊤)) (β b),
    ← map_sub, ← map_sub, hread]
  set m := (N.C.presheaf.germ (f ⁻¹ᵁ (ι ''ᵁ ⊤)) _ hpt).hom
      ((f.app (ι ''ᵁ ⊤)).hom ((ι.appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of B)).inv b)) -
        cst N.toBase (f ⁻¹ᵁ (ι ''ᵁ ⊤)) (β b)) with hm_def
  have hmem : φ m ∈ (N.placeOfPoint x).toValuationSubring := by
    have : φ m ∈ φ.range := ⟨m, rfl⟩
    rw [hrange] at this
    exact this
  rw [show φ m = ((⟨φ m, hmem⟩ : (N.placeOfPoint x).toValuationSubring) : L) from rfl,
    ValuationSubring.coe_mem_nonunits_iff, IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
  intro hu
  obtain ⟨w, hw⟩ := hu.exists_right_inv
  have hw' : (w : L) ∈ φ.range := by
    rw [hrange]
    exact w.2
  obtain ⟨m', hm'⟩ := hw'
  have h1 : φ (m * m') = φ 1 := by
    rw [map_mul, hm', map_one]
    exact congrArg Subtype.val hw
  have hunit : IsUnit m := IsUnit.of_mul_eq_one m' (hφinj h1)
  exact (IsLocalRing.mem_maximalIdeal _).mp hm hunit
