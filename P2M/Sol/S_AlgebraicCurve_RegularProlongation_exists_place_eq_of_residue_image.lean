module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Field.Shrink
import Mathlib.Algebra.Field.ULift
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.Algebra.Tropical.Basic
import Mathlib.Algebra.WithConv
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Real.Hyperreal
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Subobject.Lattice
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Quiver.Subquiver
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.PowersetCard
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.IsPerfect
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Shrink
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.Sets.Order
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_AlgebraicCurve_RegularProlongation
public import Definitions.Def_AlgebraicCurve_PlaceEvaluation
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
namespace P2MW.S_AlgebraicCurve_RegularProlongation_exists_place_eq_of_residue_image

set_option autoImplicit false

open AlgebraicCurve IsLocalRing

set_option maxHeartbeats 3200000 in
theorem solution
    {L F : Type} [Field L] [Field F] [Algebra L F] (A : ValuationSubring L)
    {Fbar : Type} [Field Fbar] [Algebra (ResidueField ↥A) Fbar]
    (R : RegularProlongation A F Fbar)
    (S : Subring F) [IsLocalRing ↥S]
    (hSR : ∀ f : ↥S, (f : F) ∈ R.integers)
    (hAS : ∀ a : ↥A, algebraMap L F (a : L) ∈ S)

    (O : ValuationSubring Fbar) (hOtop : O ≠ ⊤) (hOpir : IsPrincipalIdealRing ↥O)
    (hO : ∀ g : Fbar, g ∈ O ↔ ∃ f : ↥S, R.residue ⟨(f : F), hSR f⟩ = g)

    (hloc : ∀ f : ↥S, f ∈ maximalIdeal ↥S ↔ R.residue ⟨(f : F), hSR f⟩ ∈ O.nonunits)

    (hrat : ∀ f : ↥S, ∃ a : ↥A, f - ⟨algebraMap L F (a : L), hAS a⟩ ∈ maximalIdeal ↥S) :
    ∃ Q : Place (ResidueField ↥A) Fbar,
      Q.toValuationSubring = O ∧
      Q.IsRational ∧
      (∀ f : ↥S, ∃ hR : (f : F) ∈ R.integers, R.residue ⟨(f : F), hR⟩ ∈ Q.toValuationSubring) ∧
      (∀ g : Fbar, g ∈ Q.toValuationSubring →
        ∃ (f : F) (hf : f ∈ R.integers), f ∈ S ∧ R.residue ⟨f, hf⟩ = g) ∧
      (∀ (f : ↥S) (hR : (f : F) ∈ R.integers),
        IsUnit f ↔ Q.ord (R.residue ⟨(f : F), hR⟩) = 0 ∧ R.residue ⟨(f : F), hR⟩ ≠ 0) ∧
      (∃ (T : ↥S) (hR : (T : F) ∈ R.integers), Q.ord (R.residue ⟨(T : F), hR⟩) = 1) ∧
      (∀ Q' : Place (ResidueField ↥A) Fbar,
        (∀ f : ↥S, ∃ hR : (f : F) ∈ R.integers, R.residue ⟨(f : F), hR⟩ ∈ Q'.toValuationSubring) → Q' = Q) := by
  classical
  let red : ↥S → Fbar := fun f => R.residue ⟨(f : F), hSR f⟩
  have hred : ∀ f, red f = R.residue ⟨(f : F), hSR f⟩ := fun f => rfl
  let ρ₀ : ↥S →+* ↥R.integers := (S.subtype).codRestrict R.integers.toSubring (fun f => hSR f)
  let redH : ↥S →+* Fbar := R.residue.comp ρ₀
  have hredH : ∀ f, redH f = red f := fun f => rfl

  have hconstS : ∀ a : ↥A, red ⟨algebraMap L F (a : L), hAS a⟩ = algebraMap (ResidueField ↥A) Fbar (IsLocalRing.residue ↥A a) := by
    intro a
    rw [hred, ← R.residue_algebraMap a]
  have hconst : ∀ z : ResidueField ↥A, algebraMap (ResidueField ↥A) Fbar z ∈ O := by
    intro z
    obtain ⟨a, rfl⟩ := IsLocalRing.residue_surjective z
    rw [hO]
    exact ⟨⟨algebraMap L F (a : L), hAS a⟩, hconstS a⟩

  obtain ⟨Q, rfl⟩ : ∃ Q : Place (ResidueField ↥A) Fbar, Q.toValuationSubring = O := ⟨⟨O, hconst, hOtop, hOpir⟩, rfl⟩
  have hredO : ∀ f : ↥S, red f ∈ Q.toValuationSubring := fun f => (hO _).mpr ⟨f, rfl⟩

  have hunitO : ∀ (g : Fbar) (hg : g ∈ Q.toValuationSubring), IsUnit (⟨g, hg⟩ : ↥Q.toValuationSubring) ↔ g ∉ Q.toValuationSubring.nonunits := by
    intro g hg
    rw [ValuationSubring.valuation_eq_one_iff, ValuationSubring.mem_nonunits_iff, not_lt]
    constructor
    · intro h; exact h.symm.le
    · intro h; exact le_antisymm (Q.toValuationSubring.valuation_le_one ⟨g, hg⟩) h
  have hunitS : ∀ f : ↥S, IsUnit f ↔ IsUnit (⟨red f, hredO f⟩ : ↥Q.toValuationSubring) := by
    intro f
    rw [hunitO, ← hloc, IsLocalRing.mem_maximalIdeal, mem_nonunits_iff, not_not]
  obtain ⟨π, hπ⟩ := IsDiscreteValuationRing.exists_irreducible ↥Q.toValuationSubring
  have hπ0 : ((π : ↥Q.toValuationSubring) : Fbar) ≠ 0 := fun h0 => hπ.ne_zero (Subtype.ext h0)
  have hordO : ∀ (g : Fbar) (hg : g ∈ Q.toValuationSubring), IsUnit (⟨g, hg⟩ : ↥Q.toValuationSubring) ↔ Q.ord g = 0 ∧ g ≠ 0 := by
    intro g hg
    constructor
    · intro hu
      refine ⟨?_, ?_⟩
      · have := Q.ord_coe_unit hu.unit
        rwa [IsUnit.unit_spec] at this
      · intro h0
        rw [show (⟨g, hg⟩ : ↥Q.toValuationSubring) = 0 from Subtype.ext h0] at hu
        exact not_isUnit_zero hu
    · rintro ⟨h0, hne⟩
      obtain ⟨u, hu⟩ := Q.exists_unit_mul_zpow hne hπ
      rw [h0, zpow_zero, mul_one] at hu
      have : (⟨g, hg⟩ : ↥Q.toValuationSubring) = (u : ↥Q.toValuationSubring) := Subtype.ext hu
      rw [this]; exact u.isUnit
  refine ⟨Q, rfl, ?_, ?_, ?_, ?_, ?_, ?_⟩
  ·
    intro y
    obtain ⟨g, rfl⟩ := IsLocalRing.residue_surjective y
    obtain ⟨f, hf⟩ := (hO (g : Fbar)).mp g.2
    obtain ⟨a, ha⟩ := hrat f
    refine ⟨IsLocalRing.residue ↥A a, ?_⟩
    have h1 : red (f - ⟨algebraMap L F (a : L), hAS a⟩) ∈ Q.toValuationSubring.nonunits := (hloc _).mp ha
    have h2 : red (f - ⟨algebraMap L F (a : L), hAS a⟩) = red f - red ⟨algebraMap L F (a : L), hAS a⟩ := by
      rw [← hredH, ← hredH, ← hredH, map_sub]
    rw [h2, hconstS] at h1
    have h3 : (g - algebraMap (ResidueField ↥A) ↥Q.toValuationSubring (IsLocalRing.residue ↥A a) : ↥Q.toValuationSubring) ∈
        maximalIdeal ↥Q.toValuationSubring := by
      rw [ValuationSubring.valuation_lt_one_iff, ← ValuationSubring.mem_nonunits_iff]
      have : ((g - algebraMap (ResidueField ↥A) ↥Q.toValuationSubring (IsLocalRing.residue ↥A a) : ↥Q.toValuationSubring) : Fbar) =
          red f - algebraMap (ResidueField ↥A) Fbar (IsLocalRing.residue ↥A a) := by
        push_cast; rw [Place.coe_algebraMap, ← hf]
      rw [this]; exact h1

    have h4 : IsLocalRing.residue ↥Q.toValuationSubring g =
        IsLocalRing.residue ↥Q.toValuationSubring (algebraMap (ResidueField ↥A) ↥Q.toValuationSubring (IsLocalRing.residue ↥A a)) := by
      rw [← sub_eq_zero, ← map_sub, IsLocalRing.residue_eq_zero_iff]; exact h3
    rw [h4]
    first
      | rfl
      | (rw [← IsLocalRing.ResidueField.algebraMap_eq, ← IsScalarTower.algebraMap_apply])
  ·
    intro f; exact ⟨hSR f, hredO f⟩
  ·
    intro g hg
    obtain ⟨f, hf⟩ := (hO g).mp hg
    exact ⟨(f : F), hSR f, f.2, hf⟩
  ·
    intro f hR
    have : R.residue ⟨(f : F), hR⟩ = red f := rfl
    rw [this, hunitS, hordO]
  ·
    obtain ⟨T, hT⟩ := (hO (π : Fbar)).mp π.2
    refine ⟨T, hSR T, ?_⟩
    show Q.ord (red T) = 1
    rw [hred, hT]; exact Q.ord_coe_irreducible hπ
  ·
    intro Q' hQ'
    have hle : Q.toValuationSubring ≤ Q'.toValuationSubring := by
      intro g hg
      obtain ⟨f, hf⟩ := (hO g).mp hg
      obtain ⟨hR, hm⟩ := hQ' f
      rw [← hf]; exact hm
    apply Place.ext
    by_contra hne
    apply Q'.ne_top'
    obtain ⟨g, hgQ', hgO⟩ : ∃ g, g ∈ Q'.toValuationSubring ∧ g ∉ Q.toValuationSubring := by
      by_contra h
      push Not at h
      exact hne (le_antisymm (fun g hg => h g hg) hle)
    have hg0 : g ≠ 0 := fun h0 => hgO (h0 ▸ Q.toValuationSubring.zero_mem)
    obtain ⟨u, hu⟩ := Q.exists_unit_mul_zpow hg0 hπ
    have hordneg : Q.ord g < 0 := by
      by_contra h
      push Not at h
      apply hgO
      rw [hu]
      refine mul_mem (u : ↥Q.toValuationSubring).2 ?_
      obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le h
      rw [hn, zpow_natCast]; exact pow_mem π.2 n

    have hπinv : ((π : ↥Q.toValuationSubring) : Fbar)⁻¹ ∈ Q'.toValuationSubring := by
      obtain ⟨m, hm⟩ := Int.exists_eq_neg_ofNat (le_of_lt hordneg)
      have hm1 : 1 ≤ m := by omega
      set u' : Fbar := (((u⁻¹ : (↥Q.toValuationSubring)ˣ) : ↥Q.toValuationSubring) : Fbar) with hu'def
      have huinv : ((u : ↥Q.toValuationSubring) : Fbar) * u' = 1 := congrArg Subtype.val u.mul_inv
      have hgu : g * u' = ((π : ↥Q.toValuationSubring) : Fbar) ^ (-(m : ℤ)) := by
        rw [hu, hm, mul_assoc, mul_comm (((π : ↥Q.toValuationSubring) : Fbar) ^ _), ← mul_assoc, huinv, one_mul]
      have e1 : ((π : ↥Q.toValuationSubring) : Fbar)⁻¹ = g * u' * ((π : ↥Q.toValuationSubring) : Fbar) ^ (m - 1) := by
        rw [hgu, ← zpow_natCast, Nat.cast_sub hm1, Nat.cast_one, ← zpow_add₀ hπ0]
        have : (-(m : ℤ) + ((m : ℤ) - 1)) = -1 := by ring
        rw [this, zpow_neg_one]
      rw [e1]
      exact mul_mem (mul_mem hgQ' (hle ((u⁻¹ : (↥Q.toValuationSubring)ˣ) : ↥Q.toValuationSubring).2)) (pow_mem (hle π.2) _)
    refine eq_top_iff.mpr fun x _ => ?_
    rcases eq_or_ne x 0 with rfl | hx0
    · exact zero_mem _
    obtain ⟨v, hv⟩ := Q.exists_unit_mul_zpow hx0 hπ
    rw [hv]
    refine mul_mem (hle (v : ↥Q.toValuationSubring).2) ?_
    rcases le_or_gt 0 (Q.ord x) with h | h
    · obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le h
      rw [hn, zpow_natCast]; exact pow_mem (hle π.2) n
    · obtain ⟨n, hn⟩ := Int.exists_eq_neg_ofNat (le_of_lt h)
      rw [hn, zpow_neg, zpow_natCast, ← inv_pow]; exact pow_mem hπinv n
