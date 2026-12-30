module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.BoolRing
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Homology.DerivedCategory.Basic
import Mathlib.Algebra.Homology.LocalCohomology
import Mathlib.Algebra.Homology.SpectralObject.Basic
import Mathlib.Algebra.Homology.SpectralSequence.Basic
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewPolynomial.Basic
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.RelativeGluing
import Mathlib.AlgebraicGeometry.Sites.Proetale
import Mathlib.AlgebraicTopology.Quasicategory.TwoTruncated
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.AlgebraicTopology.SimplexCategory.SemiSimplexCategory
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialNerve
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.HomotopyCat
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.FreydMitchell
import Mathlib.CategoryTheory.Action.Continuous
import Mathlib.CategoryTheory.Bicategory.CatEnriched
import Mathlib.CategoryTheory.Bicategory.End
import Mathlib.CategoryTheory.Bicategory.Free
import Mathlib.CategoryTheory.Bicategory.Grothendieck
import Mathlib.CategoryTheory.Bicategory.InducedBicategory
import Mathlib.CategoryTheory.Bicategory.LocallyGroupoid
import Mathlib.CategoryTheory.Bicategory.Opposites
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib.CategoryTheory.Category.Cat.Limit
import Mathlib.CategoryTheory.Category.Factorisation
import Mathlib.CategoryTheory.Category.PartialFun
import Mathlib.CategoryTheory.Category.RelCat
import Mathlib.CategoryTheory.Category.TwoP
import Mathlib.CategoryTheory.CodiscreteCategory
import Mathlib.CategoryTheory.Dialectica.Basic
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Endofunctor.Algebra
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.FiberedCategory.HasFibers
import Mathlib.CategoryTheory.Galois.Prorepresentability
import Mathlib.CategoryTheory.Groupoid.FreeGroupoid
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Join.Basic
import Mathlib.CategoryTheory.Limits.FormalCoproducts.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.Categorical.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Reflexive
import Mathlib.CategoryTheory.Localization.Monoidal.Basic
import Mathlib.CategoryTheory.Localization.Resolution
import Mathlib.CategoryTheory.Monoidal.Bimod
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.CommComon_
import Mathlib.CategoryTheory.Monoidal.DayConvolution.DayFunctor
import Mathlib.CategoryTheory.Monoidal.Free.Basic
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Mod
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.FreydCategory.RightFreyd
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Presentable.ColimitPresentation
import Mathlib.CategoryTheory.Presentable.LocallyPresentable
import Mathlib.CategoryTheory.Shift.Opposite
import Mathlib.CategoryTheory.Shift.Pullback
import Mathlib.CategoryTheory.Shift.Twist
import Mathlib.CategoryTheory.Sigma.Basic
import Mathlib.CategoryTheory.Sites.Descent.DescentDataAsCoalgebra
import Mathlib.CategoryTheory.Sites.Descent.DescentDataPrime
import Mathlib.CategoryTheory.Sites.Point.Category
import Mathlib.CategoryTheory.SmallRepresentatives
import Mathlib.CategoryTheory.Square
import Mathlib.CategoryTheory.Subterminal
import Mathlib.CategoryTheory.Sums.Basic
import Mathlib.CategoryTheory.Triangulated.SpectralObject
import Mathlib.CategoryTheory.Widesubcategory
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.LinearAlgebra.CliffordAlgebra.Basic
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.QuadraticForm.QuadraticModuleCat
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.ModelTheory.ElementarySubstructures
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Nucleus
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Category.SFinKer
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.IdealFilter.Topology
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.Born
import Mathlib.Topology.Category.CompactlyGenerated
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.Locale
import Mathlib.Topology.Category.Sequential
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.Convenient.Category
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.Order.Category.AlexDisc
import Mathlib.Topology.Sets.Order
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_ModularCurve_TwoChartModel
import Lean.Compiler.LCNF.Main
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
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
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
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
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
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
import Lean.Elab.Tactic.Ext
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
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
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
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_TwoChart_germToFunctionField_app_iotaInf_mul_germToFunctionField_app_iotaFin_pow_eq

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

universe u

noncomputable section
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry IsLocalRing
namespace K6card
namespace M

section TwoChartM

open ModularCurve.TwoChart

variable (R : Type u) [CommRing R] (F : Type u) [Field F] [Algebra R F] (j : F) [Fact (j ≠ 0)]

theorem span_overlap_aux {X Y Z : Scheme.{u}} (f : X ⟶ Y) (g : X ⟶ Z) (y : Y) (z : Z)
    (k : WalkingSpan) (fi : k ⟶ WalkingSpan.left) (fj : k ⟶ WalkingSpan.right)
    (w : (span f g).obj k) (h₁ : (span f g).map fi w = y) (h₂ : (span f g).map fj w = z) :
    ∃ x : X, f.base x = y ∧ g.base x = z := by
  match k, fi, fj, w, h₁, h₂ with
  | none, WidePushoutShape.Hom.init _, WidePushoutShape.Hom.init _, w, h₁, h₂ => exact ⟨w, h₁, h₂⟩

theorem ιFin_eq_ιInf_iff (x₀ : XFin R F j) (xi : XInf R F j) :
    (ιFin R F j).base x₀ = (ιInf R F j).base xi ↔
      ∃ w : XMid R F j, (fFin R F j).base w = x₀ ∧ (fInf R F j).base w = xi := by
  constructor
  · intro h
    obtain ⟨k, fi, fj, w, h₁, h₂⟩ :=
      (Scheme.IsLocallyDirected.ι_eq_ι_iff (F := span (fFin R F j) (fInf R F j))
        (i := WalkingSpan.left) (j := WalkingSpan.right) (xi := x₀) (xj := xi)).mp h
    exact span_overlap_aux _ _ _ _ k fi fj w h₁ h₂
  · rintro ⟨w, rfl, rfl⟩
    change (fFin R F j ≫ ιFin R F j).base w = (fInf R F j ≫ ιInf R F j).base w
    rw [glue_condition]

variable {R F j}

end TwoChartM
end M

section InfRead

open ModularCurve.TwoChart

theorem stalkMap_germ_congr {X Y : Scheme.{u}} (F₁ F₂ : X ⟶ Y) (hF : F₁ = F₂) (x : X) (U : Y.Opens) (s : Γ(Y, U))
    (h₁ : F₁.base x ∈ U) (h₂ : F₂.base x ∈ U) :
    (F₁.stalkMap x).hom ((Y.presheaf.germ U (F₁.base x) h₁).hom s) = (F₂.stalkMap x).hom ((Y.presheaf.germ U (F₂.base x) h₂).hom s) := by
  subst hF; rfl

theorem stalkMap_germ_sec {B : CommRingCat.{u}} {Y : Scheme.{u}} (ι : Spec B ⟶ Y) [IsOpenImmersion ι] (x : Spec B) (b : B)
    (hx : ι.base x ∈ ι ''ᵁ ⊤) :
    (ι.stalkMap x).hom ((Y.presheaf.germ (ι ''ᵁ ⊤) (ι.base x) hx).hom ((ι.appIso ⊤).inv ((Scheme.ΓSpecIso B).inv b))) =
      ((Spec B).presheaf.germ ⊤ x trivial).hom ((Scheme.ΓSpecIso B).inv b) := by
  rw [Scheme.Hom.germ_stalkMap_apply ι (ι ''ᵁ ⊤) x hx, ← CommRingCat.comp_apply (ι.appIso ⊤).inv, Scheme.Hom.appIso_inv_app,
    TopCat.Presheaf.germ_res_apply']

theorem stalkMap_germ_top_spec {B C : CommRingCat.{u}} (φ : B ⟶ C) (x : Spec C) (b : B) :
    ((Spec.map φ).stalkMap x).hom (((Spec B).presheaf.germ ⊤ ((Spec.map φ).base x) trivial).hom ((Scheme.ΓSpecIso B).inv b)) =
      ((Spec C).presheaf.germ ⊤ x trivial).hom ((Scheme.ΓSpecIso C).inv (φ b)) := by
  rw [Scheme.Hom.germ_stalkMap_apply (Spec.map φ) ⊤ x trivial]
  congr 1
  change ((Scheme.ΓSpecIso B).inv ≫ (Spec.map φ).appTop) b = _
  rw [← Scheme.ΓSpecIso_inv_naturality]
  rfl

variable (A : Type u) [CommRing A] (K : Type u) [Field K] [Algebra A K] (j : K) [Fact (j ≠ 0)]

abbrev ιMid : XMid A K j ⟶ ModularCurve.TwoChartModel A K j := fFin A K j ≫ ιFin A K j

theorem germ_secInf_mul_germ_secFin_pow_eq (q : XMid A K j)
    (b' : ↥(chartAlgInf A K j)) (a : ↥(chartAlgFin A K j)) (n : ℕ) (hab : (b' : K) * j ^ n = (a : K))
    (p : ModularCurve.TwoChartModel A K j) (hp : (ιMid A K j).base q = p)
    (hpF : p ∈ (ιFin A K j) ''ᵁ ⊤) (hpI : p ∈ (ιInf A K j) ''ᵁ ⊤) :
    ((ModularCurve.TwoChartModel A K j).presheaf.germ ((ιInf A K j) ''ᵁ ⊤) p hpI).hom
        (((ιInf A K j).appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of ↥(chartAlgInf A K j))).inv b')) *
      (((ModularCurve.TwoChartModel A K j).presheaf.germ ((ιFin A K j) ''ᵁ ⊤) p hpF).hom
        (((ιFin A K j).appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of ↥(chartAlgFin A K j))).inv (jChartFin A K j)))) ^ n =
      ((ModularCurve.TwoChartModel A K j).presheaf.germ ((ιFin A K j) ''ᵁ ⊤) p hpF).hom
        (((ιFin A K j).appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of ↥(chartAlgFin A K j))).inv a)) := by
  subst hp

  haveI : IsIso ((ιMid A K j).stalkMap q) := inferInstance
  apply ((ConcreteCategory.bijective_of_isIso ((ιMid A K j).stalkMap q)).1)
  rw [map_mul, map_pow]

  have hF : ∀ (c : ↥(chartAlgFin A K j)) (hc : (ιMid A K j).base q ∈ (ιFin A K j) ''ᵁ ⊤),
      ((ιMid A K j).stalkMap q).hom (((ModularCurve.TwoChartModel A K j).presheaf.germ ((ιFin A K j) ''ᵁ ⊤) ((ιMid A K j).base q) hc).hom
        (((ιFin A K j).appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of ↥(chartAlgFin A K j))).inv c))) =
      ((XMid A K j).presheaf.germ ⊤ q trivial).hom ((Scheme.ΓSpecIso (CommRingCat.of ↥(chartAlgMid A K j))).inv (inclFin A K j c)) := by
    intro c hc
    rw [Scheme.Hom.stalkMap_comp]
    show ((fFin A K j).stalkMap q).hom (((ιFin A K j).stalkMap ((fFin A K j).base q)).hom
      ((((ModularCurve.TwoChartModel A K j).presheaf.germ ((ιFin A K j) ''ᵁ ⊤) ((ιFin A K j).base ((fFin A K j).base q)) hc).hom
        (((ιFin A K j).appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of ↥(chartAlgFin A K j))).inv c))))) = _
    rw [stalkMap_germ_sec (ιFin A K j) ((fFin A K j).base q) c]
    exact stalkMap_germ_top_spec (CommRingCat.ofHom (inclFin A K j).toRingHom) q c
  have hI : ∀ (c : ↥(chartAlgInf A K j)) (hc : (ιMid A K j).base q ∈ (ιInf A K j) ''ᵁ ⊤),
      ((ιMid A K j).stalkMap q).hom (((ModularCurve.TwoChartModel A K j).presheaf.germ ((ιInf A K j) ''ᵁ ⊤) ((ιMid A K j).base q) hc).hom
        (((ιInf A K j).appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of ↥(chartAlgInf A K j))).inv c))) =
      ((XMid A K j).presheaf.germ ⊤ q trivial).hom ((Scheme.ΓSpecIso (CommRingCat.of ↥(chartAlgMid A K j))).inv (inclInf A K j c)) := by
    intro c hc
    have hc' : (fInf A K j ≫ ιInf A K j).base q ∈ (ιInf A K j) ''ᵁ ⊤ := by rw [← glue_condition]; exact hc
    rw [stalkMap_germ_congr (ιMid A K j) (fInf A K j ≫ ιInf A K j) (glue_condition A K j) q _ _ hc hc', Scheme.Hom.stalkMap_comp]
    show ((fInf A K j).stalkMap q).hom (((ιInf A K j).stalkMap ((fInf A K j).base q)).hom
      ((((ModularCurve.TwoChartModel A K j).presheaf.germ ((ιInf A K j) ''ᵁ ⊤) ((ιInf A K j).base ((fInf A K j).base q)) hc').hom
        (((ιInf A K j).appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of ↥(chartAlgInf A K j))).inv c))))) = _
    rw [stalkMap_germ_sec (ιInf A K j) ((fInf A K j).base q) c]
    exact stalkMap_germ_top_spec (CommRingCat.ofHom (inclInf A K j).toRingHom) q c
  rw [hF, hF, hI, ← map_pow, ← map_mul, ← map_pow, ← map_mul]
  congr 2
  apply Subtype.ext
  simp only [Subalgebra.coe_mul, coe_chartIncl, coe_jChartFin]
  exact hab

theorem germToFunctionField_secInf_mul_pow_eq {Z : Scheme.{u}} [IsIntegral Z] (h : Z ⟶ ModularCurve.TwoChartModel A K j)
    [hUF : Nonempty (Scheme.Opens.toScheme (h ⁻¹ᵁ ((ιFin A K j) ''ᵁ ⊤)))]
    [hUI : Nonempty (Scheme.Opens.toScheme (h ⁻¹ᵁ ((ιInf A K j) ''ᵁ ⊤)))]
    (b' : ↥(chartAlgInf A K j)) (a : ↥(chartAlgFin A K j)) (n : ℕ) (hab : (b' : K) * j ^ n = (a : K)) :
    (Z.germToFunctionField (h ⁻¹ᵁ ((ιInf A K j) ''ᵁ ⊤)))
        ((h.app ((ιInf A K j) ''ᵁ ⊤)).hom (((ιInf A K j).appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of ↥(chartAlgInf A K j))).inv b'))) *
      ((Z.germToFunctionField (h ⁻¹ᵁ ((ιFin A K j) ''ᵁ ⊤)))
        ((h.app ((ιFin A K j) ''ᵁ ⊤)).hom (((ιFin A K j).appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of ↥(chartAlgFin A K j))).inv (jChartFin A K j))))) ^ n =
      (Z.germToFunctionField (h ⁻¹ᵁ ((ιFin A K j) ''ᵁ ⊤)))
        ((h.app ((ιFin A K j) ''ᵁ ⊤)).hom (((ιFin A K j).appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of ↥(chartAlgFin A K j))).inv a))) := by

  have hξF : genericPoint Z ∈ h ⁻¹ᵁ ((ιFin A K j) ''ᵁ ⊤) :=
    (genericPoint_spec Z).mem_open_set_iff (h ⁻¹ᵁ ((ιFin A K j) ''ᵁ ⊤)).2 |>.mpr (by
      obtain ⟨⟨z, hz⟩⟩ := hUF; exact ⟨z, Set.mem_univ _, hz⟩)
  have hξI : genericPoint Z ∈ h ⁻¹ᵁ ((ιInf A K j) ''ᵁ ⊤) :=
    (genericPoint_spec Z).mem_open_set_iff (h ⁻¹ᵁ ((ιInf A K j) ''ᵁ ⊤)).2 |>.mpr (by
      obtain ⟨⟨z, hz⟩⟩ := hUI; exact ⟨z, Set.mem_univ _, hz⟩)

  have hread : ∀ (U : (ModularCurve.TwoChartModel A K j).Opens) [Nonempty (Scheme.Opens.toScheme (h ⁻¹ᵁ U))] (hξ : genericPoint Z ∈ h ⁻¹ᵁ U) (s : (ModularCurve.TwoChartModel A K j).presheaf.obj (Opposite.op U)),
      (Z.germToFunctionField (h ⁻¹ᵁ U)) ((h.app U).hom s) =
        (h.stalkMap (genericPoint Z)).hom (((ModularCurve.TwoChartModel A K j).presheaf.germ U (h.base (genericPoint Z)) hξ).hom s) := by
    intro U _ hξ s
    rw [Scheme.Hom.germ_stalkMap_apply h U (genericPoint Z) hξ]
  rw [hread _ hξI, hread _ hξF, hread _ hξF, ← map_pow, ← map_mul]
  congr 1

  obtain ⟨x₀, -, hx₀⟩ := hξF
  obtain ⟨xi, -, hxi⟩ := hξI
  obtain ⟨q, hq₀, hqi⟩ := (K6card.M.ιFin_eq_ιInf_iff A K j x₀ xi).mp (hx₀.trans hxi.symm)
  have hp : (ιMid A K j).base q = h.base (genericPoint Z) := by
    rw [← hx₀, ← hq₀]; rfl
  exact germ_secInf_mul_germ_secFin_pow_eq A K j q b' a n hab _ hp _ _

end InfRead

end K6card
end

open CategoryTheory AlgebraicGeometry in
theorem solution
    (A : Type u) [CommRing A] (K : Type u) [Field K] [Algebra A K] (j : K) [Fact (j ≠ 0)]
    {Z : Scheme.{u}} [AlgebraicGeometry.IsIntegral Z] (h : Z ⟶ ModularCurve.TwoChartModel A K j)
    [Nonempty (Scheme.Opens.toScheme (h ⁻¹ᵁ ((ModularCurve.TwoChart.ιFin A K j) ''ᵁ ⊤)))]
    [Nonempty (Scheme.Opens.toScheme (h ⁻¹ᵁ ((ModularCurve.TwoChart.ιInf A K j) ''ᵁ ⊤)))]
    (b' : ↥(ModularCurve.TwoChart.chartAlgInf A K j)) (a : ↥(ModularCurve.TwoChart.chartAlgFin A K j)) (n : ℕ) (hab : (b' : K) * j ^ n = (a : K)) :
    (Z.germToFunctionField (h ⁻¹ᵁ ((ModularCurve.TwoChart.ιInf A K j) ''ᵁ ⊤)))
        ((h.app ((ModularCurve.TwoChart.ιInf A K j) ''ᵁ ⊤)).hom (((ModularCurve.TwoChart.ιInf A K j).appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of ↥(ModularCurve.TwoChart.chartAlgInf A K j))).inv b'))) *
      ((Z.germToFunctionField (h ⁻¹ᵁ ((ModularCurve.TwoChart.ιFin A K j) ''ᵁ ⊤)))
        ((h.app ((ModularCurve.TwoChart.ιFin A K j) ''ᵁ ⊤)).hom (((ModularCurve.TwoChart.ιFin A K j).appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of ↥(ModularCurve.TwoChart.chartAlgFin A K j))).inv (ModularCurve.TwoChart.jChartFin A K j))))) ^ n =
      (Z.germToFunctionField (h ⁻¹ᵁ ((ModularCurve.TwoChart.ιFin A K j) ''ᵁ ⊤)))
        ((h.app ((ModularCurve.TwoChart.ιFin A K j) ''ᵁ ⊤)).hom (((ModularCurve.TwoChart.ιFin A K j).appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of ↥(ModularCurve.TwoChart.chartAlgFin A K j))).inv a))) :=
  K6card.germToFunctionField_secInf_mul_pow_eq A K j h b' a n hab
