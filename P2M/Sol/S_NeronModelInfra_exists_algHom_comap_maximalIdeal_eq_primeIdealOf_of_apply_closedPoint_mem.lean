module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.BoolRing
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Homology.DerivedCategory.Basic
import Mathlib.Algebra.Homology.LocalCohomology
import Mathlib.Algebra.Homology.SpectralObject.Basic
import Mathlib.Algebra.Homology.SpectralSequence.Basic
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.Sites.Proetale
import Mathlib.AlgebraicGeometry.Sites.SmallAffineZariski
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.Quasicategory.TwoTruncated
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.AlgebraicTopology.SimplexCategory.SemiSimplexCategory
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialNerve
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.HomotopyCat
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Continuous
import Mathlib.CategoryTheory.Bicategory.CatEnriched
import Mathlib.CategoryTheory.Bicategory.End
import Mathlib.CategoryTheory.Bicategory.Free
import Mathlib.CategoryTheory.Bicategory.Grothendieck
import Mathlib.CategoryTheory.Bicategory.InducedBicategory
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
import Mathlib.CategoryTheory.Limits.Indization.Category
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.Categorical.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Reflexive
import Mathlib.CategoryTheory.Localization.Monoidal.Basic
import Mathlib.CategoryTheory.Localization.Resolution
import Mathlib.CategoryTheory.Monoidal.Bimod
import Mathlib.CategoryTheory.Monoidal.CommComon_
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.DayConvolution.DayFunctor
import Mathlib.CategoryTheory.Monoidal.Free.Basic
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Mod
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.FreydCategory.RightFreyd
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Presentable.ColimitPresentation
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
import Mathlib.Combinatorics.Colex
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.Reduce
import Mathlib.Data.BitVec
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PSigma.Order
import Mathlib.Data.Semiquot
import Mathlib.Data.Sigma.Order
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.QuadraticForm.QuadraticModuleCat
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.ModelTheory.ElementarySubstructures
import Mathlib.ModelTheory.PartialEquiv
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Interval.Lex
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Shrink
import Mathlib.Order.Sublocale
import Mathlib.Order.Types.Defs
import Mathlib.Probability.Kernel.Category.SFinKer
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
public import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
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
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Category.AlexDisc
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
import Lean.Compiler.LCNF.Main
import Lean.Compiler.LCNF.PassManager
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
import Aesop.Tree.Data
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_NeronModelInfra_exists_algHom_comap_maximalIdeal_eq_primeIdealOf_of_apply_closedPoint_mem

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra TensorProduct

universe u

namespace ChartDict29

theorem ΓSpecIso_inv_hom_apply (R : Type u) [CommRing R] (r : R) :
    (Scheme.ΓSpecIso (CommRingCat.of R)).hom.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r) = r := by
  change ((Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ (Scheme.ΓSpecIso (CommRingCat.of R)).hom).hom r = r
  rw [Iso.inv_hom_id]; rfl

theorem ΓSpecIso_nat_apply {R S : Type u} [CommRing R] [CommRing S] (g : R →+* S) (r : Γ(Spec (CommRingCat.of R), ⊤)) :
    (Scheme.ΓSpecIso (CommRingCat.of S)).hom.hom ((Spec.map (CommRingCat.ofHom g)).appTop.hom r) =
      g ((Scheme.ΓSpecIso (CommRingCat.of R)).hom.hom r) := by
  have := Scheme.ΓSpecIso_naturality (CommRingCat.ofHom g)
  have h := congrArg (fun k : Γ(Spec (CommRingCat.of R), ⊤) ⟶ CommRingCat.of S => k.hom r) this
  simpa only [CommRingCat.hom_comp, RingHom.comp_apply, CommRingCat.hom_ofHom] using h

theorem topIso_inv_map {X : Scheme.{u}} (U : X.Opens) (s : Γ(X, ⊤)) :
    U.topIso.inv.hom ((X.presheaf.map (homOfLE (le_top : U ≤ ⊤)).op).hom s) = U.ι.appTop.hom s := by
  simp only [Scheme.Opens.topIso_inv, ← CommRingCat.comp_apply]
  erw [← X.presheaf.map_comp]
  rfl

end ChartDict29

open ChartDict29

theorem solution
    {R : Type u} [CommRing R] {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R))
    (R' : Type u) [CommRing R'] [IsLocalRing R'] [Algebra R R']
    (x : SchemeHomOver (Spec.map (CommRingCat.ofHom (algebraMap R R'))) f)
    (U : X.Opens) (hU : IsAffineOpen U) (hxU : x.1 (IsLocalRing.closedPoint R') ∈ U) :
    letI : Algebra R Γ(X, U) :=
      ((X.presheaf.map (homOfLE le_top).op).hom.comp
        (f.appTop.hom.comp (Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom)).toAlgebra
    ∃ c : Γ(X, U) →ₐ[R] R',
      (IsLocalRing.maximalIdeal R').comap c = (hU.primeIdealOf ⟨x.1 (IsLocalRing.closedPoint R'), hxU⟩).asIdeal := by
  letI : Algebra R Γ(X, U) :=
    ((X.presheaf.map (homOfLE le_top).op).hom.comp (f.appTop.hom.comp (Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom)).toAlgebra

  have hpre : x.1 ⁻¹ᵁ U = ⊤ := (IsLocalRing.closedPoint_mem_iff _).mp hxU
  have hrange : Set.range x.1.base ⊆ Set.range U.ι.base := by
    rw [Scheme.Opens.range_ι]
    rintro _ ⟨p, rfl⟩
    have : p ∈ x.1 ⁻¹ᵁ U := by rw [hpre]; trivial
    exact this
  let φU : Spec (CommRingCat.of R') ⟶ (U : Scheme.{u}) := IsOpenImmersion.lift U.ι x.1 hrange
  have hφU : φU ≫ U.ι = x.1 := IsOpenImmersion.lift_fac U.ι x.1 hrange

  let c₀ : Γ(X, U) →+* R' :=
    (Scheme.ΓSpecIso (CommRingCat.of R')).hom.hom.comp (φU.appTop.hom.comp U.topIso.inv.hom)
  have hc₀ : ∀ r : R, c₀ (algebraMap R Γ(X, U) r) = algebraMap R R' r := by
    intro r
    show (Scheme.ΓSpecIso (CommRingCat.of R')).hom.hom (φU.appTop.hom (U.topIso.inv.hom
      ((X.presheaf.map (homOfLE le_top).op).hom (f.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r))))) = _
    rw [topIso_inv_map]
    have h1 : ∀ t, φU.appTop.hom (U.ι.appTop.hom (f.appTop.hom t)) = ((φU ≫ U.ι) ≫ f).appTop.hom t := fun t => by
      simp only [Scheme.Hom.comp_appTop, CommRingCat.hom_comp, RingHom.comp_apply]
    rw [h1, hφU, x.2, ΓSpecIso_nat_apply, ΓSpecIso_inv_hom_apply]
  let c : Γ(X, U) →ₐ[R] R' := AlgHom.mk c₀ hc₀
  refine ⟨c, ?_⟩

  have hSpec : Spec.map (CommRingCat.ofHom c₀) = φU ≫ U.toSpecΓ := by
    show Spec.map (CommRingCat.ofHom ((Scheme.ΓSpecIso (CommRingCat.of R')).hom.hom.comp (φU.appTop.hom.comp U.topIso.inv.hom))) = _
    rw [CommRingCat.ofHom_comp, CommRingCat.ofHom_comp, CommRingCat.ofHom_hom, CommRingCat.ofHom_hom, CommRingCat.ofHom_hom,
      Spec.map_comp, Spec.map_comp, SpecMap_ΓSpecIso_hom, Scheme.Opens.toSpecΓ, ← Category.assoc, ← Category.assoc,
      ← Scheme.toSpecΓ_naturality]
  have hpt : φU.base (IsLocalRing.closedPoint R') = ⟨x.1.base (IsLocalRing.closedPoint R'), hxU⟩ := by
    apply Subtype.ext
    change (φU ≫ U.ι).base (IsLocalRing.closedPoint R') = _
    rw [hφU]
  show Ideal.comap c₀ (IsLocalRing.maximalIdeal R') = (hU.isoSpec.hom.base ⟨x.1.base (IsLocalRing.closedPoint R'), hxU⟩).asIdeal
  rw [IsAffineOpen.isoSpec_hom, ← hpt]
  change _ = ((φU ≫ U.toSpecΓ).base (IsLocalRing.closedPoint R')).asIdeal
  rw [← hSpec]
  rfl
