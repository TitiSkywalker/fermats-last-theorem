module
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.Subquiver
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.ElementarySubstructures
import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Nucleus
import Mathlib.Order.Shrink
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Sets.Order
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Subalgebra
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.CofilteredSystem
import Mathlib.CategoryTheory.Groupoid.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Constructions.Cylinders
import Mathlib.MeasureTheory.Function.ConditionalExpectation.Real
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.MeasurableSpace.PreorderRestrict
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Definability
import Mathlib.ModelTheory.ElementaryMaps
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Types.Defs
import Mathlib.Order.UpperLower.Relative
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
public import Definitions.Def_AlgebraicCurve_DivisorClassGroup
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
namespace P2MW.S_AlgebraicCurve_Place_exists_of_orderMap

set_option autoImplicit false

open WithZero

theorem solution {K F : Type*} [Field K] [Field F] [Algebra K F]
    (μ : F → WithTop ℤ) (h_top : ∀ x, μ x = ⊤ ↔ x = 0)
    (h_mul : ∀ x y, μ (x * y) = μ x + μ y) (h_add : ∀ x y, min (μ x) (μ y) ≤ μ (x + y))
    (h_const : ∀ c : K, c ≠ 0 → μ (algebraMap K F c) = 0) (h_nontriv : ∃ x, 0 < μ x ∧ μ x ≠ ⊤) :
    ∃ (P : AlgebraicCurve.Place K F) (e : ℕ), 0 < e ∧
      (∀ x, x ∈ P.toValuationSubring ↔ 0 ≤ μ x) ∧
      ∀ x, x ≠ 0 → μ x = (((e : ℤ) * P.ord x : ℤ) : WithTop ℤ) := by
  classical

  let w : WithTop ℤ → ℤᵐ⁰ := fun a => WithTop.recTopCoe (0 : ℤᵐ⁰) (fun n : ℤ => exp (-n)) a
  have w_top : w ⊤ = 0 := rfl
  have w_coe : ∀ n : ℤ, w n = exp (-n) := fun n => rfl
  have w_zero : w 0 = 1 := by rw [← WithTop.coe_zero, w_coe, neg_zero, exp_zero]
  have w_add : ∀ a b, w (a + b) = w a * w b := by
    intro a b
    induction a with
    | top => rw [top_add, w_top, zero_mul]
    | coe a =>
      induction b with
      | top => rw [add_top, w_top, mul_zero]
      | coe b => rw [← WithTop.coe_add, w_coe, w_coe, w_coe, ← exp_add, neg_add]
  have w_le : ∀ a b, w a ≤ w b ↔ b ≤ a := by
    intro a b
    induction a with
    | top =>
      induction b with
      | top => simp [w_top]
      | coe b => simp [w_top]
    | coe a =>
      induction b with
      | top => simp [w_top, w_coe]
      | coe b =>
        rw [w_coe, w_coe, exp_le_exp, neg_le_neg_iff, WithTop.coe_le_coe]
  have μ_one : μ 1 = 0 := by simpa using h_const 1 one_ne_zero
  let v : Valuation F ℤᵐ⁰ :=
    { toFun := fun x => w (μ x)
      map_zero' := by show w (μ 0) = 0; rw [(h_top 0).mpr rfl, w_top]
      map_one' := by show w (μ 1) = 1; rw [μ_one, w_zero]
      map_mul' := fun x y => by show w (μ (x * y)) = w (μ x) * w (μ y); rw [h_mul, w_add]
      map_add_le_max' := fun x y => by
        show w (μ (x + y)) ≤ max (w (μ x)) (w (μ y))
        rcases le_total (μ x) (μ y) with hxy | hxy
        · refine le_trans ?_ (le_max_left _ _)
          rw [w_le]; exact le_trans (by simp [hxy]) (h_add x y)
        · refine le_trans ?_ (le_max_right _ _)
          rw [w_le]; exact le_trans (by simp [hxy]) (h_add x y) }
  have v_apply : ∀ x, v x = w (μ x) := fun x => rfl
  have mem_iff : ∀ x, x ∈ v.valuationSubring ↔ 0 ≤ μ x := by
    intro x
    rw [Valuation.mem_valuationSubring_iff, v_apply, ← w_zero, w_le]

  obtain ⟨x₀, hx₀pos, hx₀top⟩ := h_nontriv
  have hx₀ne : x₀ ≠ 0 := fun h => hx₀top ((h_top x₀).mpr h)
  haveI hnt : v.IsNontrivial := by
    refine ⟨x₀, ?_, ?_⟩
    · rw [v_apply]
      obtain ⟨n, hn⟩ := WithTop.ne_top_iff_exists.mp hx₀top
      rw [← hn, w_coe]; exact exp_ne_zero
    · rw [v_apply, ne_eq, ← w_zero]
      intro h
      have h1 := (w_le 0 (μ x₀)).mp h.ge
      exact absurd (lt_of_lt_of_le hx₀pos h1) (lt_irrefl _)
  haveI : Nontrivial (MonoidWithZeroHom.valueGroup (.ofClass v)) := inferInstance
  haveI : IsCyclic (MonoidWithZeroHom.valueGroup (.ofClass v)) := inferInstance
  haveI hPIR : IsPrincipalIdealRing v.valuationSubring :=
    Valuation.valuationSubring_isPrincipalIdealRing v

  have hK : ∀ a : K, algebraMap K F a ∈ v.valuationSubring := by
    intro a
    rw [mem_iff]
    rcases eq_or_ne a 0 with rfl | ha
    · rw [map_zero, (h_top 0).mpr rfl]; exact le_top
    · rw [h_const a ha]
  have hne : v.valuationSubring ≠ ⊤ := by
    intro h
    have : x₀⁻¹ ∈ v.valuationSubring := h ▸ ValuationSubring.mem_top _
    rw [mem_iff] at this
    have hinv : μ x₀⁻¹ + μ x₀ = 0 := by rw [← h_mul, inv_mul_cancel₀ hx₀ne, μ_one]
    obtain ⟨n, hn⟩ := WithTop.ne_top_iff_exists.mp hx₀top
    have hitop : μ x₀⁻¹ ≠ ⊤ := by
      rw [ne_eq, h_top]; exact inv_ne_zero hx₀ne
    obtain ⟨m, hm⟩ := WithTop.ne_top_iff_exists.mp hitop
    rw [← hn, ← hm, ← WithTop.coe_add, ← WithTop.coe_zero, WithTop.coe_eq_coe] at hinv
    rw [← hm, ← WithTop.coe_zero, WithTop.coe_le_coe] at this
    rw [← hn, ← WithTop.coe_zero, WithTop.coe_lt_coe] at hx₀pos
    omega
  let P : AlgebraicCurve.Place K F :=
    { toValuationSubring := v.valuationSubring
      algebraMap_mem' := hK
      ne_top' := hne
      isPrincipalIdealRing' := hPIR }

  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible P.toValuationSubring
  have hϖ0 : (ϖ : F) ≠ 0 := by
    simpa [ne_eq] using hϖ.ne_zero
  have hϖtop : μ (ϖ : F) ≠ ⊤ := by rwa [ne_eq, h_top]
  have hϖmem : 0 ≤ μ (ϖ : F) := (mem_iff _).mp ϖ.2

  have μ_unit : ∀ u : (P.toValuationSubring)ˣ, μ ((u : P.toValuationSubring) : F) = 0 := by
    intro u
    have h1 : 0 ≤ μ ((u : P.toValuationSubring) : F) :=
      (mem_iff _).mp (u : P.toValuationSubring).2
    have h2 : 0 ≤ μ (((u⁻¹ : (P.toValuationSubring)ˣ) : P.toValuationSubring) : F) :=
      (mem_iff _).mp ((u⁻¹ : (P.toValuationSubring)ˣ) : P.toValuationSubring).2
    have h3 : μ ((u : P.toValuationSubring) : F) +
        μ (((u⁻¹ : (P.toValuationSubring)ˣ) : P.toValuationSubring) : F) = 0 := by
      rw [← h_mul, ← Subring.coe_mul, Units.mul_inv, OneMemClass.coe_one, μ_one]
    have hut : μ ((u : P.toValuationSubring) : F) ≠ ⊤ := by
      intro h; rw [h, top_add] at h3; exact WithTop.top_ne_zero h3
    have hu't : μ (((u⁻¹ : (P.toValuationSubring)ˣ) : P.toValuationSubring) : F) ≠ ⊤ := by
      intro h; rw [h, add_top] at h3; exact WithTop.top_ne_zero h3
    obtain ⟨a, ha⟩ := WithTop.ne_top_iff_exists.mp hut
    obtain ⟨b, hb⟩ := WithTop.ne_top_iff_exists.mp hu't
    rw [← ha, ← hb, ← WithTop.coe_add, ← WithTop.coe_zero, WithTop.coe_eq_coe] at h3
    rw [← ha, ← WithTop.coe_zero, WithTop.coe_le_coe] at h1
    rw [← hb, ← WithTop.coe_zero, WithTop.coe_le_coe] at h2
    rw [← ha, ← WithTop.coe_zero, WithTop.coe_eq_coe]
    omega

  have hϖpos : 0 < μ (ϖ : F) := by
    rcases hϖmem.lt_or_eq with h | h
    · exact h
    · exfalso
      apply hϖ.not_isUnit
      have hinv : (ϖ : F)⁻¹ ∈ P.toValuationSubring := by
        refine (mem_iff _).mpr ?_
        have : μ (ϖ : F)⁻¹ + μ (ϖ : F) = 0 := by rw [← h_mul, inv_mul_cancel₀ hϖ0, μ_one]
        rw [← h, add_zero] at this
        rw [this]
      exact ⟨⟨ϖ, ⟨(ϖ : F)⁻¹, hinv⟩, Subtype.ext (mul_inv_cancel₀ hϖ0),
        Subtype.ext (inv_mul_cancel₀ hϖ0)⟩, rfl⟩
  obtain ⟨e, he⟩ := WithTop.ne_top_iff_exists.mp hϖtop
  rw [← he, ← WithTop.coe_zero, WithTop.coe_lt_coe] at hϖpos
  refine ⟨P, e.toNat, by omega, mem_iff, fun x hx => ?_⟩

  obtain ⟨u, hu⟩ := P.exists_unit_mul_zpow hx hϖ
  have μ_zpow : ∀ n : ℤ, μ ((ϖ : F) ^ n) = ((n * e : ℤ) : WithTop ℤ) := by
    have μ_pow : ∀ n : ℕ, μ ((ϖ : F) ^ n) = ((n * e : ℤ) : WithTop ℤ) := by
      intro n
      induction n with
      | zero => rw [pow_zero, μ_one]; simp
      | succ n ih =>
        rw [pow_succ, h_mul, ih, ← he, ← WithTop.coe_add]
        congr 1; push_cast; ring
    intro n
    rcases Int.eq_nat_or_neg n with ⟨m, rfl | rfl⟩
    · rw [zpow_natCast, μ_pow]
    · rw [zpow_neg, zpow_natCast]
      have hpm : μ ((ϖ : F) ^ m)⁻¹ + μ ((ϖ : F) ^ m) = 0 := by
        rw [← h_mul, inv_mul_cancel₀ (pow_ne_zero _ hϖ0), μ_one]
      have hpt : μ ((ϖ : F) ^ m)⁻¹ ≠ ⊤ := by
        rw [ne_eq, h_top]; exact inv_ne_zero (pow_ne_zero _ hϖ0)
      obtain ⟨c, hc⟩ := WithTop.ne_top_iff_exists.mp hpt
      rw [μ_pow, ← hc, ← WithTop.coe_add, ← WithTop.coe_zero, WithTop.coe_eq_coe] at hpm
      rw [← hc, WithTop.coe_eq_coe]
      linarith
  have hfin : μ x = ((P.ord x * e : ℤ) : WithTop ℤ) := by
    conv_lhs => rw [hu]
    rw [h_mul, μ_unit, zero_add, μ_zpow]
  rw [hfin, Int.toNat_of_nonneg hϖpos.le, mul_comm]
