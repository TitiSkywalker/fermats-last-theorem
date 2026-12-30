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
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.RelativeGluing
import Mathlib.AlgebraicGeometry.Sites.AffineEtale
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.Quasicategory.TwoTruncated
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.AlgebraicTopology.SimplexCategory.SemiSimplexCategory
import Mathlib.AlgebraicTopology.SimplicialNerve
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.HomotopyCat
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
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Join.Basic
import Mathlib.CategoryTheory.Limits.FormalCoproducts.Basic
import Mathlib.CategoryTheory.Limits.Indization.Category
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
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.QuadraticForm.QuadraticModuleCat
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Category.SFinKer
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Rep.Basic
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
import Mathlib.SetTheory.Ordinal.Notation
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
import Mathlib.Topology.Category.Born
import Mathlib.Topology.Category.CompactlyGenerated
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.Locale
import Mathlib.Topology.Category.Sequential
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Convenient.Category
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.Order.Category.AlexDisc
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_AlgebraicGeometry_OModulePresheafCechPushforward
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
namespace P2MW.S_AlgebraicGeometry_OModulePresheaf_isQuasicoherent_cechPushforward_of_isSeparated

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

namespace C2QC

open AlgebraicGeometry.OModulePresheaf

variable {R : Type u} [CommRing R] {V : Scheme.{u}} {π : V ⟶ Spec (.of R)} (G : OModulePresheaf π)

theorem res_eq_zero_of_eq {W W₁ W₂ : V.Opens} (e : W₁ = W₂) (h₁ : W₁ ≤ W) (h₂ : W₂ ≤ W) (x : G.obj W)
    (hx : G.res h₁ x = 0) : G.res h₂ x = 0 := by
  subst e; exact hx

theorem res_via {W₀ W₁ W : V.Opens} (h₀₁ : W₀ ≤ W₁) (h₁ : W₁ ≤ W) (h₀ : W₀ ≤ W) (x : G.obj W) :
    G.res h₀ x = G.res h₀₁ (G.res h₁ x) := by
  rw [G.res_res]

theorem res_res_of_eq {W₁ W₂ : V.Opens} (h₁₂ : W₁ ≤ W₂) (h₂₁ : W₂ ≤ W₁) (x : G.obj W₁) :
    G.res h₁₂ (G.res h₂₁ x) = x := by
  rw [G.res_res, G.res_refl_apply]

theorem res_smul' {W W' : V.Opens} (h : W ≤ W') (a : Γ(V, W')) (x : G.obj W') :
    G.res h (a • x) = (V.presheaf.map (homOfLE h).op).hom a • G.res h x := G.res_smul h a x

end C2QC

open C2QC in
theorem solution
    {A : Type u} [CommRing A]
    {P : Scheme.{u}} (q : P ⟶ Spec (CommRingCat.of A)) [IsSeparated q]
    {V' : Scheme.{u}} (p : V' ⟶ P) [IsSeparated p]
    (K' : V'.OrderedAffineCover) (G : OModulePresheaf (p ≫ q)) (hqc : G.IsQuasicoherent) :
    (OModulePresheaf.cechPushforward p q K' G).IsQuasicoherent := by
  classical
  haveI : IsSeparated (p ≫ q) := inferInstance
  rw [OModulePresheaf.isQuasicoherent_iff]
  intro U f

  have hD : P.basicOpen f ≤ U.1 := P.basicOpen_le f
  have hpre : p ⁻¹ᵁ P.basicOpen f ≤ p ⁻¹ᵁ U.1 := (TopologicalSpace.Opens.map p.base).monotone hD

  have hW : ∀ i : K'.ι, IsAffineOpen (OModulePresheaf.cechPushforward.chart p K' U.1 i) := fun i =>
    Scheme.OrderedAffineCover.fiberAffineOpen p q (K'.isAffineOpen i) U.2
  have hW2 : ∀ i j : K'.ι, IsAffineOpen (OModulePresheaf.cechPushforward.chart p K' U.1 i ⊓
      OModulePresheaf.cechPushforward.chart p K' U.1 j) := fun i j =>
    Scheme.OrderedAffineCover.isAffineOpen_inf_of_isSeparated (p ≫ q) (hW i) (hW j)

  have hch : ∀ i : K'.ι, OModulePresheaf.cechPushforward.chart p K' U.1 i ≤ p ⁻¹ᵁ U.1 := fun i => inf_le_right
  let g : ∀ (W : V'.Opens), W ≤ p ⁻¹ᵁ U.1 → Γ(V', W) := fun W h => (p.appLE U.1 W h).hom f
  have g_res : ∀ (W W' : V'.Opens) (h' : W' ≤ p ⁻¹ᵁ U.1) (e : W ≤ W'),
      (V'.presheaf.map (homOfLE e).op).hom (g W' h') = g W (e.trans h') := by
    intro W W' h' e
    show (p.appLE U.1 W' h' ≫ V'.presheaf.map (homOfLE e).op).hom f = _
    rw [Scheme.Hom.appLE_map]
  have g_D : ∀ (W : V'.Opens) (h : W ≤ p ⁻¹ᵁ P.basicOpen f) (r : Γ(P, U.1)),
      (p.appLE (P.basicOpen f) W h).hom ((P.presheaf.map (homOfLE hD).op).hom r) = (p.appLE U.1 W (h.trans hpre)).hom r := by
    intro W h r
    show (P.presheaf.map (homOfLE hD).op ≫ p.appLE (P.basicOpen f) W h).hom r = _
    rw [Scheme.Hom.map_appLE]

  have bo : ∀ (W : V'.Opens) (h : W ≤ p ⁻¹ᵁ U.1), V'.basicOpen (g W h) = W ⊓ p ⁻¹ᵁ P.basicOpen f := fun W h =>
    Scheme.basicOpen_appLE p W U.1 h f

  have eD : ∀ i : K'.ι, OModulePresheaf.cechPushforward.chart p K' (P.basicOpen f) i =
      V'.basicOpen (g _ (hch i)) := by
    intro i
    rw [bo]
    apply le_antisymm
    · exact le_inf (le_inf inf_le_left (inf_le_right.trans hpre)) inf_le_right
    · exact le_inf (inf_le_left.trans inf_le_left) inf_le_right
  have eD2 : ∀ i j : K'.ι, OModulePresheaf.cechPushforward.chart p K' (P.basicOpen f) i ⊓
      OModulePresheaf.cechPushforward.chart p K' (P.basicOpen f) j =
      V'.basicOpen (g _ ((inf_le_left.trans (hch i)) :
        OModulePresheaf.cechPushforward.chart p K' U.1 i ⊓ OModulePresheaf.cechPushforward.chart p K' U.1 j ≤ _)) := by
    intro i j
    rw [bo, eD, eD, bo, bo]
    apply le_antisymm
    · exact le_inf (le_inf (inf_le_left.trans inf_le_left) (inf_le_right.trans inf_le_left)) (inf_le_left.trans inf_le_right)
    · exact le_inf (le_inf (inf_le_left.trans inf_le_left) inf_le_right) (le_inf (inf_le_left.trans inf_le_right) inf_le_right)
  refine ⟨?_, ?_⟩
  ·
    intro x

    have hx' : ∀ i : K'.ι, ∃ (n : ℕ) (y : G.obj (OModulePresheaf.cechPushforward.chart p K' U.1 i)),
        G.res (V'.basicOpen_le (g _ (hch i))) y =
          (V'.presheaf.map (homOfLE (V'.basicOpen_le (g _ (hch i)))).op).hom (g _ (hch i) ^ n) •
            G.res (eD i).ge (x.1 i) := fun i =>
      (hqc ⟨_, hW i⟩ (g _ (hch i))).1 (G.res (eD i).ge (x.1 i))
    choose n y hy using hx'
    let N : ℕ := Finset.univ.sup n
    have hnN : ∀ i, n i ≤ N := fun i => Finset.le_sup (Finset.mem_univ i)

    let y' : ∀ i : K'.ι, G.obj (OModulePresheaf.cechPushforward.chart p K' U.1 i) := fun i => g _ (hch i) ^ (N - n i) • y i
    have hy' : ∀ i, G.res (V'.basicOpen_le (g _ (hch i))) (y' i) =
        (V'.presheaf.map (homOfLE (V'.basicOpen_le (g _ (hch i)))).op).hom (g _ (hch i)) ^ N •
          G.res (eD i).ge (x.1 i) := by
      intro i
      simp only [y']
      rw [res_smul' G _ (g _ (hch i) ^ (N - n i)) (y i), hy i, smul_smul, ← map_mul, ← pow_add, Nat.sub_add_cancel (hnN i), map_pow]

    let δ : ∀ i j : K'.ι, G.obj (OModulePresheaf.cechPushforward.chart p K' U.1 i ⊓
        OModulePresheaf.cechPushforward.chart p K' U.1 j) := fun i j =>
      G.res inf_le_left (y' i) - G.res inf_le_right (y' j)
    have hδ : ∀ i j, G.res (V'.basicOpen_le (g _ ((inf_le_left.trans (hch i)) :
        OModulePresheaf.cechPushforward.chart p K' U.1 i ⊓ OModulePresheaf.cechPushforward.chart p K' U.1 j ≤ _)))
        (δ i j) = 0 := by
      intro i j

      have hBi : V'.basicOpen (g _ ((inf_le_left.trans (hch i)) :
          OModulePresheaf.cechPushforward.chart p K' U.1 i ⊓ OModulePresheaf.cechPushforward.chart p K' U.1 j ≤ _)) ≤
          V'.basicOpen (g _ (hch i)) := by rw [bo, bo]; exact inf_le_inf_right _ inf_le_left
      have hBj : V'.basicOpen (g _ ((inf_le_left.trans (hch i)) :
          OModulePresheaf.cechPushforward.chart p K' U.1 i ⊓ OModulePresheaf.cechPushforward.chart p K' U.1 j ≤ _)) ≤
          V'.basicOpen (g _ (hch j)) := by rw [bo, bo]; exact inf_le_inf_right _ inf_le_right
      simp only [δ, map_sub]
      rw [G.res_res, G.res_res]
      rw [res_via G hBi (V'.basicOpen_le _) _ (y' i), res_via G hBj (V'.basicOpen_le _) _ (y' j), hy' i, hy' j,
        res_smul' G hBi, res_smul' G hBj, map_pow, map_pow, g_res, g_res, g_res, g_res, G.res_res, G.res_res]

      have hc := (OModulePresheaf.cechPushforward.mem_cocycles_iff p q K' G _ x.1).mp x.2 i j
      have key : G.res ((eD2 i j).ge.trans inf_le_left) (x.1 i) = G.res ((eD2 i j).ge.trans inf_le_right) (x.1 j) := by
        rw [res_via G (eD2 i j).ge inf_le_left, res_via G (eD2 i j).ge inf_le_right, hc]
      rw [key, sub_self]
    have hm : ∀ i j, ∃ m : ℕ, (g _ ((inf_le_left.trans (hch i)) :
        OModulePresheaf.cechPushforward.chart p K' U.1 i ⊓ OModulePresheaf.cechPushforward.chart p K' U.1 j ≤ _)) ^ m • δ i j = 0 :=
      fun i j => (hqc ⟨_, hW2 i j⟩ _).2 (δ i j) (hδ i j)
    choose m hm' using hm
    let M : ℕ := Finset.univ.sup (fun ij : K'.ι × K'.ι => m ij.1 ij.2)
    have hmM : ∀ i j, m i j ≤ M := fun i j => Finset.le_sup (f := fun ij : K'.ι × K'.ι => m ij.1 ij.2) (Finset.mem_univ (i, j))

    let z : ∀ i : K'.ι, G.obj (OModulePresheaf.cechPushforward.chart p K' U.1 i) := fun i => g _ (hch i) ^ M • y' i
    have hz : z ∈ OModulePresheaf.cechPushforward.cocycles p q K' G U.1 := by
      rw [OModulePresheaf.cechPushforward.mem_cocycles_iff]
      intro i j
      simp only [z]
      rw [res_smul' G inf_le_left (g _ (hch i) ^ M) (y' i), res_smul' G inf_le_right (g _ (hch j) ^ M) (y' j),
        map_pow, map_pow, g_res, g_res, ← sub_eq_zero, ← smul_sub]
      change (g _ ((inf_le_left.trans (hch i)) :
        OModulePresheaf.cechPushforward.chart p K' U.1 i ⊓ OModulePresheaf.cechPushforward.chart p K' U.1 j ≤ _)) ^ M • δ i j = 0
      rw [← Nat.sub_add_cancel (hmM i j), pow_add, mul_smul, hm' i j, smul_zero]
    refine ⟨M + N, ⟨z, hz⟩, ?_⟩
    apply OModulePresheaf.cechPushforward.ext
    intro i
    rw [OModulePresheaf.cechPushforward.coe_res, OModulePresheaf.cechPushforward.coe_sectionsSMul]
    change G.res _ (z i) = (p.appLE (P.basicOpen f) _ _).hom ((P.presheaf.map (homOfLE hD).op).hom (f ^ (M + N))) • x.1 i
    rw [g_D, map_pow]
    simp only [z]
    rw [res_via G (eD i).le (V'.basicOpen_le _) _ (g _ (hch i) ^ M • y' i), res_smul' G _ (g _ (hch i) ^ M) (y' i), hy' i,
      res_smul' G (eD i).le, res_smul' G (eD i).le, res_res_of_eq, smul_smul]
    simp only [map_pow, g_res, ← pow_add]
    rfl
  ·
    intro yy hyy
    have hy0 : ∀ i : K'.ι, G.res (V'.basicOpen_le (g _ (hch i))) (yy.1 i) = 0 := by
      intro i
      have h1 : G.res (OModulePresheaf.cechPushforward.chart_mono p K' hD i) (yy.1 i) = 0 := by
        have := congrArg (fun w => w.1 i) hyy
        exact this
      exact res_eq_zero_of_eq G (eD i) _ _ _ h1
    have hn : ∀ i : K'.ι, ∃ n : ℕ, (g _ (hch i)) ^ n • yy.1 i = 0 := fun i =>
      (hqc ⟨_, hW i⟩ (g _ (hch i))).2 (yy.1 i) (hy0 i)
    choose n hn' using hn
    refine ⟨Finset.univ.sup n, ?_⟩
    apply OModulePresheaf.cechPushforward.ext
    intro i
    rw [OModulePresheaf.cechPushforward.coe_sectionsSMul]
    change (p.appLE U.1 _ _).hom (f ^ Finset.univ.sup n) • yy.1 i = 0
    rw [map_pow]
    change g _ (hch i) ^ Finset.univ.sup n • yy.1 i = 0
    rw [← Nat.sub_add_cancel (Finset.le_sup (f := n) (Finset.mem_univ i)), pow_add, mul_smul, hn' i, smul_zero]
