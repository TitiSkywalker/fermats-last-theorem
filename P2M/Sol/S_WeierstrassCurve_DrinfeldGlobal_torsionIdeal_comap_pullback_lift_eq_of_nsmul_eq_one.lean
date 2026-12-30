module
import Mathlib.Algebra.Category.BoolRing
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Homology.LocalCohomology
import Mathlib.Algebra.Homology.SpectralObject.Basic
import Mathlib.Algebra.Homology.SpectralSequence.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.RingQuot
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.RelativeGluing
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.Quasicategory.TwoTruncated
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.AlgebraicTopology.SimplexCategory.SemiSimplexCategory
import Mathlib.AlgebraicTopology.SimplicialNerve
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.HomotopyCat
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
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
import Mathlib.CategoryTheory.Enriched.Limits.HasConicalLimits
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.FiberedCategory.HasFibers
import Mathlib.CategoryTheory.Galois.Prorepresentability
import Mathlib.CategoryTheory.Groupoid.FreeGroupoid
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Join.Basic
import Mathlib.CategoryTheory.Limits.FormalCoproducts.Basic
import Mathlib.CategoryTheory.Limits.Indization.Category
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.Categorical.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.IsPullback.BicartesianSq
import Mathlib.CategoryTheory.Limits.Shapes.Reflexive
import Mathlib.CategoryTheory.Localization.Monoidal.Basic
import Mathlib.CategoryTheory.Localization.Resolution
import Mathlib.CategoryTheory.Monoidal.Bimod
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.CommComon_
import Mathlib.CategoryTheory.Monoidal.DayConvolution.DayFunctor
import Mathlib.CategoryTheory.Monoidal.Free.Basic
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Mod
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.FreydCategory.RightFreyd
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Presentable.ColimitPresentation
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
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.BitVec
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Data.Num.ZNum
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.QuadraticForm.QuadraticModuleCat
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Probability.Kernel.Category.SFinKer
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Category.CompHausLike.Limits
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
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib
import Definitions.Def_WeierstrassCurve_ProjModel
public import Definitions.Def_WeierstrassCurve_DrinfeldBasisGlobal
import Definitions.Def_ModularCurve_LevelModuliPackage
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
namespace P2MW.S_WeierstrassCurve_DrinfeldGlobal_torsionIdeal_comap_pullback_lift_eq_of_nsmul_eq_one

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory CategoryTheory.Limits NeronModelInfra WeierstrassProjModel WeierstrassCurve.DrinfeldGlobal IsLocalRing HomogeneousLocalization

attribute [local instance] MvPolynomial.gradedAlgebra

namespace A2Body

open AlgebraicGeometry CategoryTheory CategoryTheory.Limits NeronModelInfra WeierstrassProjModel

universe v

section generic
variable {R : Type v} [CommRing R] {A : Scheme.{v}} {f : A ⟶ Spec (CommRingCat.of R)}

theorem nsmul_eq_pow (G : RelativeGroupLaw R f) {X : Scheme.{v}} (t : X ⟶ Spec (CommRingCat.of R)) (n : ℕ)
    (x : SchemeHomOver t f) :
    letI : Group (SchemeHomOver t f) := G.pointGroup t
    G.nsmul t n x = x ^ n := by
  letI : Group (SchemeHomOver t f) := G.pointGroup t
  induction n with
  | zero => rfl
  | succ n ih =>
      rw [RelativeGroupLaw.nsmul_succ, pow_succ, ← ih]
      rfl

theorem nsmul_mul_of_comm (G : RelativeGroupLaw R f)
    (hcomm : ∀ {X : Scheme.{v}} (t : X ⟶ Spec (CommRingCat.of R)) (x y : SchemeHomOver t f), G.mul t x y = G.mul t y x)
    {X : Scheme.{v}} (t : X ⟶ Spec (CommRingCat.of R)) (n : ℕ) (x y : SchemeHomOver t f) :
    G.nsmul t n (G.mul t x y) = G.mul t (G.nsmul t n x) (G.nsmul t n y) := by
  letI : CommGroup (SchemeHomOver t f) := { G.pointGroup t with mul_comm := hcomm t }
  have h1 := nsmul_eq_pow G t n (G.mul t x y)
  have h2 := nsmul_eq_pow G t n x
  have h3 := nsmul_eq_pow G t n y
  rw [h1, h2, h3]
  exact mul_pow x y n

theorem comp_schemeNsmul (G : RelativeGroupLaw R f) {X : Scheme.{v}} (t : X ⟶ Spec (CommRingCat.of R)) (n : ℕ)
    (y : SchemeHomOver t f) : y.1 ≫ G.schemeNsmul n = (G.nsmul t n y).1 := by
  have hy : y.1 ≫ f = t := y.2
  have key := G.nsmul_natural f t y.1 hy n RelativeGroupLaw.idPoint
  have h1 : schemeHomOverComp y.1 hy (RelativeGroupLaw.idPoint (f := f)) = y := by
    apply Subtype.ext
    simp
  rw [h1] at key
  have lhs : (schemeHomOverComp y.1 hy (G.nsmul f n RelativeGroupLaw.idPoint)).1 = y.1 ≫ G.schemeNsmul n := rfl
  rw [← lhs, key]

theorem comp_inv (G : RelativeGroupLaw R f) {X X' : Scheme.{v}} (t : X ⟶ Spec (CommRingCat.of R))
    (t' : X' ⟶ Spec (CommRingCat.of R)) (ψ : X' ⟶ X) (hψ : ψ ≫ t = t') (x : SchemeHomOver t f) :
    schemeHomOverComp ψ hψ (G.inv t x) = G.inv t' (schemeHomOverComp ψ hψ x) := by
  letI : Group (SchemeHomOver t' f) := G.pointGroup t'
  have hm := G.mul_natural t t' ψ hψ (G.inv t x) x
  rw [G.inv_mul_cancel, G.one_natural] at hm
  have h1 : schemeHomOverComp ψ hψ (G.inv t x) * schemeHomOverComp ψ hψ x = 1 := hm.symm
  exact eq_inv_of_mul_eq_one_left h1

end generic

section weier

open WeierstrassCurve.DrinfeldGlobal

variable {T : Type} [CommRing T] (W : WeierstrassCurve T) (G : RelativeGroupLaw T (projModelStrCR W))

noncomputable def eOf (φ : projModelCR W ⟶ projModelCR W) (hφ : φ ≫ projModelStrCR W = projModelStrCR W) :
    pullback (projModelStrCR W) (𝟙 (base (T := T))) ⟶ pullback (projModelStrCR W) (𝟙 (base (T := T))) :=
  pullback.lift (pullback.fst (projModelStrCR W) (𝟙 (base (T := T))) ≫ φ)
    (pullback.snd (projModelStrCR W) (𝟙 (base (T := T))))
    (by rw [Category.assoc, hφ]; exact pullback.condition)

theorem eOf_comp {φ ψ : projModelCR W ⟶ projModelCR W} (hφ : φ ≫ projModelStrCR W = projModelStrCR W)
    (hψ : ψ ≫ projModelStrCR W = projModelStrCR W) (hφψ : (φ ≫ ψ) ≫ projModelStrCR W = projModelStrCR W) :
    eOf W φ hφ ≫ eOf W ψ hψ = eOf W (φ ≫ ψ) hφψ := by
  apply pullback.hom_ext
  · unfold eOf
    rw [Category.assoc, pullback.lift_fst, ← Category.assoc, pullback.lift_fst, pullback.lift_fst, Category.assoc]
  · unfold eOf
    rw [Category.assoc, pullback.lift_snd, pullback.lift_snd, pullback.lift_snd]

theorem eOf_id : eOf W (𝟙 _) (Category.id_comp _) = 𝟙 _ := by
  apply pullback.hom_ext
  · unfold eOf
    rw [pullback.lift_fst, Category.comp_id, Category.id_comp]
  · unfold eOf
    rw [pullback.lift_snd, Category.id_comp]

theorem toPullbackId_comp_eOf {φ : projModelCR W ⟶ projModelCR W} (hφ : φ ≫ projModelStrCR W = projModelStrCR W) :
    toPullbackId ≫ eOf W φ hφ = φ ≫ toPullbackId := by
  apply pullback.hom_ext
  · unfold eOf WeierstrassCurve.DrinfeldGlobal.toPullbackId
    rw [Category.assoc, pullback.lift_fst, ← Category.assoc, pullback.lift_fst, Category.id_comp,
      Category.assoc, pullback.lift_fst, Category.comp_id]
  · unfold eOf WeierstrassCurve.DrinfeldGlobal.toPullbackId
    rw [Category.assoc, pullback.lift_snd, pullback.lift_snd, Category.assoc, pullback.lift_snd, hφ]

theorem torsionIdeal_le_ker (q : ℕ) (φ : projModelCR W ⟶ projModelCR W) (hφ : φ ≫ projModelStrCR W = projModelStrCR W)
    (R₀ : Section W) (hR : G.nsmul (𝟙 (base (T := T))) q R₀ = G.one (𝟙 (base (T := T))))
    (hcomm : ∀ {X : Scheme.{0}} (t : X ⟶ base (T := T)) (x y : SchemeHomOver t (projModelStrCR W)),
      G.mul t x y = G.mul t y x)
    (hpt : ∀ {X : Scheme.{0}} (t : X ⟶ base (T := T)) (x : SchemeHomOver t (projModelStrCR W)),
      x.1 ≫ φ = (G.mul t x (schemeHomOverComp t (Category.comp_id t) R₀)).1) :
    torsionIdeal G q ≤ ((pullback.fst (G.schemeNsmul q) (G.one (𝟙 (base (T := T)))).1 ≫ toPullbackId) ≫ eOf W φ hφ).ker := by

  set i := pullback.fst (G.schemeNsmul q) (G.one (𝟙 (base (T := T)))).1 with hi
  set s := pullback.snd (G.schemeNsmul q) (G.one (𝟙 (base (T := T)))).1 with hs
  have his : i ≫ projModelStrCR W = s := by
    have h1 : i ≫ G.schemeNsmul q = s ≫ (G.one (𝟙 (base (T := T)))).1 := pullback.condition
    calc i ≫ projModelStrCR W = i ≫ (G.schemeNsmul q ≫ projModelStrCR W) := by rw [G.schemeNsmul_over]
      _ = (i ≫ G.schemeNsmul q) ≫ projModelStrCR W := by rw [Category.assoc]
      _ = (s ≫ (G.one (𝟙 (base (T := T)))).1) ≫ projModelStrCR W := by rw [h1]
      _ = s := by rw [Category.assoc, (G.one (𝟙 (base (T := T)))).2, Category.comp_id]

  let k : SchemeHomOver s (projModelStrCR W) := ⟨i, his⟩
  have hk : G.nsmul s q k = G.one s := by
    apply Subtype.ext
    rw [← comp_schemeNsmul G s q k]
    show i ≫ G.schemeNsmul q = (G.one s).1
    rw [pullback.condition, ← G.one_natural (𝟙 (base (T := T))) s s (Category.comp_id s)]
    rfl
  have hRs : G.nsmul s q (schemeHomOverComp s (Category.comp_id s) R₀) = G.one s := by
    rw [← G.nsmul_natural (𝟙 (base (T := T))) s s (Category.comp_id s) q R₀, hR, G.one_natural]

  have hland : (i ≫ φ) ≫ G.schemeNsmul q = s ≫ (G.one (𝟙 (base (T := T)))).1 := by
    have e1 : i ≫ φ = (G.mul s k (schemeHomOverComp s (Category.comp_id s) R₀)).1 := hpt s k
    rw [e1, comp_schemeNsmul G s q, nsmul_mul_of_comm G hcomm s q, hk, hRs, G.mul_one]
    rw [← G.one_natural (𝟙 (base (T := T))) s s (Category.comp_id s)]
    rfl
  let σ : G.schemeKer q ⟶ G.schemeKer q := pullback.lift (i ≫ φ) s hland
  have hσ : σ ≫ i = i ≫ φ := pullback.lift_fst _ _ _

  have hfac : (i ≫ toPullbackId) ≫ eOf W φ hφ = σ ≫ (i ≫ toPullbackId) := by
    rw [Category.assoc, toPullbackId_comp_eOf W hφ, ← Category.assoc, ← hσ, Category.assoc]
  show (i ≫ toPullbackId).ker ≤ ((i ≫ toPullbackId) ≫ eOf W φ hφ).ker
  rw [hfac]
  exact Scheme.Hom.le_ker_comp _ _

end weier
end A2Body

open AlgebraicGeometry CategoryTheory CategoryTheory.Limits NeronModelInfra WeierstrassProjModel WeierstrassCurve.DrinfeldGlobal IsLocalRing HomogeneousLocalization in
theorem solution
    {T : Type} [CommRing T] (W : WeierstrassCurve T)
    (G : RelativeGroupLaw T (projModelStrCR W))
    (hcomm : ∀ {X : Scheme.{0}} (t : X ⟶ base (T := T)) (x y : SchemeHomOver t (projModelStrCR W)),
      G.mul t x y = G.mul t y x)
    (q : ℕ) (R : Section W) (hR : G.nsmul (𝟙 (base (T := T))) q R = G.one (𝟙 (base (T := T))))
    (τ : projModelCR W ≅ projModelCR W) (hτ : τ.hom ≫ projModelStrCR W = projModelStrCR W)
    (hτpt : ∀ {X : Scheme.{0}} (t : X ⟶ base (T := T)) (x : SchemeHomOver t (projModelStrCR W)),
      x.1 ≫ τ.hom = (G.mul t x (schemeHomOverComp t (Category.comp_id t) R)).1) :
    (torsionIdeal G q).comap (pullback.lift (pullback.fst (projModelStrCR W) (𝟙 (base (T := T))) ≫ τ.hom)
        (pullback.snd (projModelStrCR W) (𝟙 (base (T := T))))
        (by rw [Category.assoc, hτ]; exact pullback.condition)) = torsionIdeal G q := by

  have hτ' : τ.inv ≫ projModelStrCR W = projModelStrCR W := by
    calc τ.inv ≫ projModelStrCR W = τ.inv ≫ (τ.hom ≫ projModelStrCR W) := by rw [hτ]
      _ = projModelStrCR W := by rw [← Category.assoc, τ.inv_hom_id, Category.id_comp]
  have hτpt' : ∀ {X : Scheme.{0}} (t : X ⟶ base (T := T)) (x : SchemeHomOver t (projModelStrCR W)),
      x.1 ≫ τ.inv = (G.mul t x (schemeHomOverComp t (Category.comp_id t) (G.inv _ R))).1 := by
    intro X t x
    letI : Group (SchemeHomOver t (projModelStrCR W)) := G.pointGroup t
    let y : SchemeHomOver t (projModelStrCR W) := ⟨x.1 ≫ τ.inv, by rw [Category.assoc, hτ']; exact x.2⟩
    have hy : y.1 ≫ τ.hom = x.1 := by simp [y]
    have h2 : x = G.mul t y (schemeHomOverComp t (Category.comp_id t) R) := by
      apply Subtype.ext; rw [← hτpt t y]; exact hy.symm
    have h3 : y = G.mul t x (G.inv t (schemeHomOverComp t (Category.comp_id t) R)) := by
      have : x * (schemeHomOverComp t (Category.comp_id t) R)⁻¹ = y := by
        rw [h2]; exact mul_inv_cancel_right y _
      exact this.symm
    rw [A2Body.comp_inv G (𝟙 (base (T := T))) t t (Category.comp_id t) R]
    show y.1 = _
    rw [h3]
  have hR' : G.nsmul (𝟙 (base (T := T))) q (G.inv _ R) = G.one (𝟙 (base (T := T))) := by
    letI : CommGroup (Section W) := { G.pointGroup (𝟙 (base (T := T))) with mul_comm := hcomm _ }
    have e1 := A2Body.nsmul_eq_pow G (𝟙 (base (T := T))) q (G.inv _ R)
    have e2 := A2Body.nsmul_eq_pow G (𝟙 (base (T := T))) q R
    rw [e1]; rw [e2] at hR
    show (R⁻¹) ^ q = 1
    rw [inv_pow]; exact inv_eq_one.mpr hR

  have heq : pullback.lift (pullback.fst (projModelStrCR W) (𝟙 (base (T := T))) ≫ τ.hom)
        (pullback.snd (projModelStrCR W) (𝟙 (base (T := T))))
        (by rw [Category.assoc, hτ]; exact pullback.condition) = A2Body.eOf W τ.hom hτ := rfl
  rw [heq]
  set e := A2Body.eOf W τ.hom hτ with he
  set e' := A2Body.eOf W τ.inv hτ' with he'
  have hee' : e ≫ e' = 𝟙 _ := by
    rw [he, he', A2Body.eOf_comp W hτ hτ' (by rw [τ.hom_inv_id]; exact Category.id_comp _)]
    have : A2Body.eOf W (τ.hom ≫ τ.inv) (by rw [τ.hom_inv_id]; exact Category.id_comp _) = A2Body.eOf W (𝟙 _) (Category.id_comp _) := by
      congr 1; exact τ.hom_inv_id
    rw [this, A2Body.eOf_id]
  have he'e : e' ≫ e = 𝟙 _ := by
    rw [he, he', A2Body.eOf_comp W hτ' hτ (by rw [τ.inv_hom_id]; exact Category.id_comp _)]
    have : A2Body.eOf W (τ.inv ≫ τ.hom) (by rw [τ.inv_hom_id]; exact Category.id_comp _) = A2Body.eOf W (𝟙 _) (Category.id_comp _) := by
      congr 1; exact τ.inv_hom_id
    rw [this, A2Body.eOf_id]

  set I := torsionIdeal G q with hI
  have hIker : I = ((pullback.fst (G.schemeNsmul q) (G.one (𝟙 (base (T := T)))).1 ≫ toPullbackId)).ker := rfl
  have le1 : I ≤ I.map e := by
    rw [hIker, Scheme.IdealSheafData.map_ker]
    exact A2Body.torsionIdeal_le_ker W G q τ.hom hτ R hR hcomm hτpt
  have le2 : I ≤ I.map e' := by
    rw [hIker, Scheme.IdealSheafData.map_ker]
    exact A2Body.torsionIdeal_le_ker W G q τ.inv hτ' (G.inv _ R) hR' hcomm hτpt'
  have c1 : I.comap e ≤ I := Scheme.IdealSheafData.le_map_iff_comap_le.mp le1
  have c2 : I.comap e' ≤ I := Scheme.IdealSheafData.le_map_iff_comap_le.mp le2
  apply le_antisymm c1

  have : I = (I.comap e').comap e := by
    rw [← Scheme.IdealSheafData.comap_comp, hee', Scheme.IdealSheafData.comap_id]
  calc I = (I.comap e').comap e := this
    _ ≤ I.comap e := Scheme.IdealSheafData.comap_mono e c2
