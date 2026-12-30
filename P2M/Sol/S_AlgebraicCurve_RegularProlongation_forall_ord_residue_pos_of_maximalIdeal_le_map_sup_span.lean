module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.ModuleCat.ExteriorPower
import Mathlib.Algebra.Field.Shrink
import Mathlib.Algebra.Field.ULift
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.Cochain
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Real.Hyperreal
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.SemistandardTableau
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Convex.ConvexSpace.AffineMap
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.FreeGroup.IsFreeGroup
import Mathlib.GroupTheory.GroupExtension.Defs
import Mathlib.GroupTheory.Perm.Centralizer
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.AddContent
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.ProbabilityMassFunction.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.Descriptive.Tree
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Convenient.ContinuousMapGeneratedBy
import Mathlib.Topology.Hom.Open
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Hom.Esakia
import Mathlib.Topology.Sets.Order
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_AlgebraicCurve_RegularProlongation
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
namespace P2MW.S_AlgebraicCurve_RegularProlongation_forall_ord_residue_pos_of_maximalIdeal_le_map_sup_span

set_option autoImplicit false
set_option maxHeartbeats 3200000

open AlgebraicCurve IsLocalRing

namespace RegularProlongationPosAscentSol

theorem min_ord_le_ord_add {K F : Type*} [Field K] [Field F] [Algebra K F] (v : Place K F)
    {a b : F} (ha : a ≠ 0) (hb : b ≠ 0) (hab : a + b ≠ 0) :
    min (v.ord a) (v.ord b) ≤ v.ord (a + b) := by
  have h := v.adicValuation.map_add a b
  have hva := v.adicValuation_ne_zero ha
  have hvb := v.adicValuation_ne_zero hb
  have hvab := v.adicValuation_ne_zero hab
  change min (-(WithZero.log (v.adicValuation a))) (-(WithZero.log (v.adicValuation b))) ≤
    -(WithZero.log (v.adicValuation (a + b)))
  rcases le_total (v.adicValuation a) (v.adicValuation b) with hle | hle
  · have h1 : v.adicValuation (a + b) ≤ v.adicValuation b := h.trans (max_le hle le_rfl)
    have h2 : WithZero.log (v.adicValuation (a + b)) ≤ WithZero.log (v.adicValuation b) :=
      (WithZero.log_le_log hvab hvb).2 h1
    exact min_le_of_right_le (by linarith)
  · have h1 : v.adicValuation (a + b) ≤ v.adicValuation a := h.trans (max_le le_rfl hle)
    have h2 : WithZero.log (v.adicValuation (a + b)) ≤ WithZero.log (v.adicValuation a) :=
      (WithZero.log_le_log hvab hva).2 h1
    exact min_le_of_left_le (by linarith)

section Pos

variable {L : Type*} [Field L] (A : ValuationSubring L) {F : Type*} [Field F] [Algebra L F]
  {Fbar : Type*} [Field Fbar] [Algebra (ResidueField A) Fbar]

theorem reg_pos (R : RegularProlongation A F Fbar) (xp : Place (ResidueField A) Fbar)
    (N0 N1 : Subring F) [IsLocalRing ↥N0] [IsLocalRing ↥N1] (h01 : N0 ≤ N1)
    (hN1 : ∀ f : F, f ∈ N1 → f ∈ R.integers)
    (hreg0 : ∀ (f : ↥N0) (h : (f : F) ∈ R.integers), 0 ≤ xp.ord (R.residue ⟨f, h⟩) ∧
      (¬ IsUnit f → R.residue ⟨f, h⟩ ≠ 0 → 0 < xp.ord (R.residue ⟨f, h⟩)))
    (hreg1 : ∀ (f : ↥N1) (h : (f : F) ∈ R.integers), 0 ≤ xp.ord (R.residue ⟨f, h⟩))
    (w : F) (hw1 : w ∈ N1) (hwres : ∀ h : w ∈ R.integers, R.residue ⟨w, h⟩ = 0)
    (hmax : maximalIdeal ↥N1 ≤ (maximalIdeal ↥N0).map (Subring.inclusion h01) ⊔ Ideal.span {⟨w, hw1⟩}) :
    ∀ (f : ↥N1) (h : (f : F) ∈ R.integers), 0 ≤ xp.ord (R.residue ⟨f, h⟩) ∧
      (¬ IsUnit f → R.residue ⟨f, h⟩ ≠ 0 → 0 < xp.ord (R.residue ⟨f, h⟩)) := by
  classical

  let red : ↥N1 → Fbar := fun f => R.residue ⟨(f : F), hN1 _ f.2⟩
  have hred : ∀ (f : ↥N1) (h : (f : F) ∈ R.integers), R.residue ⟨f, h⟩ = red f := fun f h => rfl
  have red_add : ∀ f g : ↥N1, red (f + g) = red f + red g := by
    intro f g
    change R.residue _ = R.residue _ + R.residue _
    rw [← map_add]
    rfl
  have red_mul : ∀ f g : ↥N1, red (f * g) = red f * red g := by
    intro f g
    change R.residue _ = R.residue _ * R.residue _
    rw [← map_mul]
    rfl
  have red_zero : red 0 = 0 := by
    change R.residue _ = 0
    have : (⟨((0 : ↥N1) : F), hN1 _ (0 : ↥N1).2⟩ : ↥R.integers) = 0 := Subtype.ext rfl
    rw [this, map_zero]

  let I : Ideal ↥N1 :=
    { carrier := {f | red f = 0 ∨ 0 < xp.ord (red f)}
      add_mem' := by
        intro f g hf hg
        simp only [Set.mem_setOf_eq] at hf hg ⊢
        rw [red_add]
        by_cases hs : red f + red g = 0
        · exact Or.inl hs
        right
        rcases hf with hf | hf
        · rw [hf, zero_add] at hs ⊢
          exact hg.resolve_left hs
        rcases hg with hg | hg
        · rw [hg, add_zero] at hs ⊢
          exact hf
        have hf0 : red f ≠ 0 := by
          intro h0; rw [h0, Place.ord_zero] at hf; exact lt_irrefl _ hf
        have hg0 : red g ≠ 0 := by
          intro h0; rw [h0, Place.ord_zero] at hg; exact lt_irrefl _ hg
        exact lt_of_lt_of_le (lt_min hf hg) (min_ord_le_ord_add xp hf0 hg0 hs)
      zero_mem' := by
        simp only [Set.mem_setOf_eq]
        exact Or.inl red_zero
      smul_mem' := by
        intro c f hf
        simp only [Set.mem_setOf_eq, smul_eq_mul] at hf ⊢
        rw [red_mul]
        by_cases hs : red c * red f = 0
        · exact Or.inl hs
        right
        have hc0 : red c ≠ 0 := fun h0 => hs (by rw [h0, zero_mul])
        have hf0 : red f ≠ 0 := fun h0 => hs (by rw [h0, mul_zero])
        rw [Place.ord_mul _ hc0 hf0]
        have hcn : 0 ≤ xp.ord (red c) := hreg1 c (hN1 _ c.2)
        rcases hf with hf | hf
        · exact absurd hf hf0
        linarith }
  have hI_mem : ∀ f : ↥N1, f ∈ I ↔ (red f = 0 ∨ 0 < xp.ord (red f)) := fun f => Iff.rfl

  have hmapI : (maximalIdeal ↥N0).map (Subring.inclusion h01) ≤ I := by
    rw [Ideal.map_le_iff_le_comap]
    intro m hm
    rw [Ideal.mem_comap, hI_mem]
    have hmnu : ¬ IsUnit m := (IsLocalRing.mem_maximalIdeal m).mp hm
    have hmR : ((m : ↥N0) : F) ∈ R.integers := hN1 _ (h01 m.2)
    have key := (hreg0 m hmR).2 hmnu
    have hval : red (Subring.inclusion h01 m) = R.residue ⟨(m : F), hmR⟩ := rfl
    rw [hval]
    by_cases h0 : R.residue ⟨(m : F), hmR⟩ = 0
    · exact Or.inl h0
    · exact Or.inr (key h0)
  have hwI : Ideal.span {(⟨w, hw1⟩ : ↥N1)} ≤ I := by
    rw [Ideal.span_le, Set.singleton_subset_iff]
    change red ⟨w, hw1⟩ = 0 ∨ 0 < xp.ord (red ⟨w, hw1⟩)
    exact Or.inl (hwres (hN1 _ hw1))
  have hmaxI : maximalIdeal ↥N1 ≤ I := hmax.trans (sup_le hmapI hwI)

  intro f h
  refine ⟨hreg1 f h, fun hnu hne => ?_⟩
  have hfI : f ∈ I := hmaxI ((IsLocalRing.mem_maximalIdeal f).mpr hnu)
  rw [hI_mem] at hfI
  rw [hred] at hne ⊢
  exact hfI.resolve_left hne

end Pos

end RegularProlongationPosAscentSol

theorem solution
    {L : Type*} [Field L] (A : ValuationSubring L) {F : Type*} [Field F] [Algebra L F]
    {Fbar : Type*} [Field Fbar] [Algebra (ResidueField A) Fbar]
    (R : RegularProlongation A F Fbar) (x : Place (ResidueField A) Fbar)
    (N₀ N₁ : Subring F) [IsLocalRing ↥N₀] [IsLocalRing ↥N₁] (h01 : N₀ ≤ N₁)
    (hN₁ : ∀ f : F, f ∈ N₁ → f ∈ R.integers)
    (hreg₀ : ∀ (f : ↥N₀) (h : (f : F) ∈ R.integers), 0 ≤ x.ord (R.residue ⟨f, h⟩) ∧
      (¬ IsUnit f → R.residue ⟨f, h⟩ ≠ 0 → 0 < x.ord (R.residue ⟨f, h⟩)))
    (hreg₁ : ∀ (f : ↥N₁) (h : (f : F) ∈ R.integers), 0 ≤ x.ord (R.residue ⟨f, h⟩))
    (w : F) (hw : w ∈ N₁) (hwres : ∀ h : w ∈ R.integers, R.residue ⟨w, h⟩ = 0)
    (hmax : maximalIdeal ↥N₁ ≤ (maximalIdeal ↥N₀).map (Subring.inclusion h01) ⊔ Ideal.span {⟨w, hw⟩}) :
    ∀ (f : ↥N₁) (h : (f : F) ∈ R.integers), 0 ≤ x.ord (R.residue ⟨f, h⟩) ∧
      (¬ IsUnit f → R.residue ⟨f, h⟩ ≠ 0 → 0 < x.ord (R.residue ⟨f, h⟩)) :=
  RegularProlongationPosAscentSol.reg_pos A R x N₀ N₁ h01 hN₁ hreg₀ hreg₁ w hw hwres hmax
