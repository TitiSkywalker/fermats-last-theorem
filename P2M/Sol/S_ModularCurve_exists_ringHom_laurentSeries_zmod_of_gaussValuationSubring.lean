import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_LaurentCoeff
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
namespace P2MW.S_ModularCurve_exists_ringHom_laurentSeries_zmod_of_gaussValuationSubring

set_option linter.unusedSectionVars false
set_option autoImplicit false

noncomputable section

open ModularCurve

namespace GaussResidue

section ValuationHelpers

variable {K : Type*} [Field K]

theorem isUnit_iff_inv_mem (A : ValuationSubring K) {a : K} (ha : a ∈ A) (ha0 : a ≠ 0) :
    IsUnit (⟨a, ha⟩ : A) ↔ a⁻¹ ∈ A := by
  constructor
  · rintro ⟨u, hu⟩
    have hmul : ((↑u⁻¹ : A) : K) * a = 1 := by
      have := congrArg (fun y : A => (y : K)) u.inv_mul
      simpa [hu] using this
    rw [inv_eq_of_mul_eq_one_left hmul]; exact SetLike.coe_mem _
  · intro h
    exact ⟨⟨⟨a, ha⟩, ⟨a⁻¹, h⟩, Subtype.ext (mul_inv_cancel₀ ha0),
      Subtype.ext (inv_mul_cancel₀ ha0)⟩, rfl⟩

theorem mem_nonunits_iff' (A : ValuationSubring K) (a : K) :
    a ∈ A.nonunits ↔ a ∈ A ∧ (a = 0 ∨ a⁻¹ ∉ A) := by
  rw [ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal]
  constructor
  · rintro ⟨ha, hm⟩
    refine ⟨ha, ?_⟩
    by_cases ha0 : a = 0
    · exact Or.inl ha0
    · right
      intro hinv
      exact ((IsLocalRing.mem_maximalIdeal _).mp hm) ((isUnit_iff_inv_mem A ha ha0).mpr hinv)
  · rintro ⟨ha, h⟩
    refine ⟨ha, (IsLocalRing.mem_maximalIdeal _).mpr fun hu => ?_⟩
    rcases h with h0 | hinv
    · subst h0
      exact not_isUnit_zero (by
        have : (⟨(0 : K), ha⟩ : A) = 0 := Subtype.ext rfl
        rwa [this] at hu)
    · have ha0 : a ≠ 0 := by
        rintro rfl
        have : (⟨(0 : K), ha⟩ : A) = 0 := Subtype.ext rfl
        rw [this] at hu; exact not_isUnit_zero hu
      exact hinv ((isUnit_iff_inv_mem A ha ha0).mp hu)

theorem mul_mem_nonunits (A : ValuationSubring K) {a b : K} (ha : a ∈ A.nonunits) (hb : b ∈ A) :
    a * b ∈ A.nonunits := by
  rw [ValuationSubring.mem_nonunits_iff] at ha ⊢
  rw [map_mul]
  calc A.valuation a * A.valuation b ≤ A.valuation a * 1 :=
        mul_le_mul_right ((A.valuation_le_one_iff b).mpr hb) _
    _ = A.valuation a := mul_one _
    _ < 1 := ha

end ValuationHelpers

section Gauss

variable (p : ℕ) [Fact p.Prime] (F₀ : IntermediateField ℚ (LaurentSeries ℚ))
  (W : ValuationSubring ↥F₀)

abbrev ιQ : LaurentSeries ℤ →+* LaurentSeries ℚ := coeffMap (Int.castRingHom ℚ)

abbrev ϖ : LaurentSeries ℤ →+* LaurentSeries (ZMod p) := coeffMap (Int.castRingHom (ZMod p))

theorem ιQ_injective : Function.Injective ιQ := by
  intro x y h
  ext n
  have h1 := congrArg (fun s : LaurentSeries ℚ => s.coeff n) h
  simp only [coeffMap_coeff, eq_intCast, Int.cast_inj] at h1
  exact h1

def IsPair (f : ↥F₀) (x y : LaurentSeries ℤ) : Prop :=
  ϖ p y ≠ 0 ∧ (f : LaurentSeries ℚ) * ιQ y = ιQ x

variable {p F₀}

theorem IsPair.mul {f g : ↥F₀} {x y x' y' : LaurentSeries ℤ} (h : IsPair p F₀ f x y)
    (h' : IsPair p F₀ g x' y') : IsPair p F₀ (f * g) (x * x') (y * y') := by
  refine ⟨?_, ?_⟩
  · rw [map_mul]; exact mul_ne_zero h.1 h'.1
  · rw [IntermediateField.coe_mul, map_mul, map_mul, ← h.2, ← h'.2]; ring

theorem IsPair.add {f g : ↥F₀} {x y x' y' : LaurentSeries ℤ} (h : IsPair p F₀ f x y)
    (h' : IsPair p F₀ g x' y') : IsPair p F₀ (f + g) (x * y' + x' * y) (y * y') := by
  refine ⟨?_, ?_⟩
  · rw [map_mul]; exact mul_ne_zero h.1 h'.1
  · rw [IntermediateField.coe_add, map_mul, map_add, map_mul, map_mul, ← h.2, ← h'.2]; ring

theorem isPair_one : IsPair p F₀ 1 1 1 := by
  refine ⟨by rw [map_one]; exact one_ne_zero, ?_⟩
  rw [IntermediateField.coe_one, map_one, one_mul]

theorem isPair_zero : IsPair p F₀ 0 0 1 := by
  refine ⟨by rw [map_one]; exact one_ne_zero, ?_⟩
  rw [IntermediateField.coe_zero, map_one, map_zero, zero_mul]

theorem IsPair.red_eq {f : ↥F₀} {x y x' y' : LaurentSeries ℤ} (h : IsPair p F₀ f x y)
    (h' : IsPair p F₀ f x' y') : ϖ p x * (ϖ p y)⁻¹ = ϖ p x' * (ϖ p y')⁻¹ := by
  have key : x * y' = x' * y := by
    apply ιQ_injective
    rw [map_mul, map_mul, ← h.2, ← h'.2]; ring
  rw [mul_inv_eq_iff_eq_mul₀ h.1, mul_assoc, mul_comm _ (ϖ p y), ← mul_assoc,
    eq_comm, mul_inv_eq_iff_eq_mul₀ h'.1, ← map_mul, ← map_mul, key, mul_comm]

variable (p F₀)

def divP (x : LaurentSeries ℤ) : LaurentSeries ℤ where
  coeff n := x.coeff n / p
  isPWO_support' := x.isPWO_support.mono (by
    intro n hn
    change x.coeff n / p ≠ 0 at hn
    change x.coeff n ≠ 0
    intro h0
    apply hn
    rw [h0, Int.zero_ediv])

theorem natCast_mul_divP {x : LaurentSeries ℤ} (hx : ϖ p x = 0) :
    ((p : ℤ) : LaurentSeries ℤ) * divP p x = x := by
  have hC : ((p : ℤ) : LaurentSeries ℤ) = HahnSeries.C (p : ℤ) :=
    (map_natCast (HahnSeries.C : ℤ →+* LaurentSeries ℤ) p).symm
  rw [hC, HahnSeries.C_mul_eq_smul]
  ext n
  rw [HahnSeries.coeff_smul, smul_eq_mul]
  change (p : ℤ) * (x.coeff n / p) = x.coeff n
  have hdvd : (p : ℤ) ∣ x.coeff n := by
    have h1 : (ϖ p x).coeff n = 0 := by rw [hx]; rfl
    rw [coeffMap_coeff, eq_intCast, ZMod.intCast_zmod_eq_zero_iff_dvd] at h1
    exact h1
  exact Int.mul_ediv_cancel' hdvd

theorem coe_p_inv : ((((p : ℕ) : ↥F₀)⁻¹ : ↥F₀) : LaurentSeries ℚ) = ((p : ℕ) : LaurentSeries ℚ)⁻¹ := by
  rw [IntermediateField.coe_inv]
  push_cast
  rfl

theorem ϖ_natCast_p : ϖ p ((p : ℤ) : LaurentSeries ℤ) = 0 := by
  rw [map_intCast, Int.cast_natCast, ← map_natCast (HahnSeries.C : ZMod p →+* LaurentSeries (ZMod p)) p,
    ZMod.natCast_self, map_zero]

theorem ιQ_natCast_p : ιQ ((p : ℤ) : LaurentSeries ℤ) = ((p : ℕ) : LaurentSeries ℚ) := by
  rw [map_intCast, Int.cast_natCast]

variable (hW : ∀ f : ↥F₀, f ∈ W ↔ ∃ x y : LaurentSeries ℤ, ϖ p y ≠ 0 ∧
    (f : LaurentSeries ℚ) * ιQ y = ιQ x)

include hW

theorem exists_isPair (f : ↥W) : ∃ xy : LaurentSeries ℤ × LaurentSeries ℤ, IsPair p F₀ f xy.1 xy.2 := by
  obtain ⟨x, y, hy, hxy⟩ := (hW f).mp f.2
  exact ⟨(x, y), hy, hxy⟩

def redFun (f : ↥W) : LaurentSeries (ZMod p) :=
  ϖ p (Classical.choose (exists_isPair p F₀ W hW f)).1 *
    (ϖ p (Classical.choose (exists_isPair p F₀ W hW f)).2)⁻¹

theorem redFun_eq {f : ↥W} {x y : LaurentSeries ℤ} (h : IsPair p F₀ f x y) :
    redFun p F₀ W hW f = ϖ p x * (ϖ p y)⁻¹ :=
  (Classical.choose_spec (exists_isPair p F₀ W hW f)).red_eq h

theorem redFun_mul_eq {f : ↥W} {x y : LaurentSeries ℤ} (h : IsPair p F₀ f x y) :
    redFun p F₀ W hW f * ϖ p y = ϖ p x := by
  rw [redFun_eq p F₀ W hW h, inv_mul_cancel_right₀ h.1]

def red : ↥W →+* LaurentSeries (ZMod p) where
  toFun := redFun p F₀ W hW
  map_one' := by
    have h := redFun_mul_eq p F₀ W hW (f := (1 : ↥W)) (by exact isPair_one)
    rwa [map_one, mul_one] at h
  map_mul' f g := by
    obtain ⟨⟨x, y⟩, h⟩ := exists_isPair p F₀ W hW f
    obtain ⟨⟨x', y'⟩, h'⟩ := exists_isPair p F₀ W hW g
    have hfg : IsPair p F₀ ((f * g : ↥W) : ↥F₀) (x * x') (y * y') := h.mul h'
    rw [redFun_eq p F₀ W hW hfg, redFun_eq p F₀ W hW h, redFun_eq p F₀ W hW h', map_mul, map_mul,
      mul_inv]
    ring
  map_zero' := by
    have h := redFun_mul_eq p F₀ W hW (f := (0 : ↥W)) (by exact isPair_zero)
    rwa [map_one, mul_one, map_zero] at h
  map_add' f g := by
    obtain ⟨⟨x, y⟩, h⟩ := exists_isPair p F₀ W hW f
    obtain ⟨⟨x', y'⟩, h'⟩ := exists_isPair p F₀ W hW g
    have hfg : IsPair p F₀ ((f + g : ↥W) : ↥F₀) (x * y' + x' * y) (y * y') := h.add h'
    rw [redFun_eq p F₀ W hW hfg, redFun_eq p F₀ W hW h, redFun_eq p F₀ W hW h', map_mul, map_add,
      map_mul, map_mul, mul_inv]
    have hy := h.1
    have hy' := h'.1
    field_simp

theorem p_inv_notMem : ((p : ℕ) : ↥F₀)⁻¹ ∉ W := by
  intro h
  obtain ⟨x, y, hy, hxy⟩ := (hW _).mp h
  apply hy
  have hp0 : ((p : ℕ) : LaurentSeries ℚ) ≠ 0 := by
    rw [← map_natCast (HahnSeries.C : ℚ →+* LaurentSeries ℚ) p]
    exact HahnSeries.C_ne_zero (by exact_mod_cast (Fact.out : p.Prime).ne_zero)
  have h1 : ιQ y = ιQ (((p : ℤ) : LaurentSeries ℤ) * x) := by
    rw [map_mul, ιQ_natCast_p, ← hxy, coe_p_inv, ← mul_assoc, mul_inv_cancel₀ hp0, one_mul]
  rw [ιQ_injective h1, map_mul, ϖ_natCast_p, zero_mul]

theorem p_mem_nonunits : ((p : ℕ) : ↥F₀) ∈ W.nonunits := by
  rw [mem_nonunits_iff']
  refine ⟨(hW _).mpr ⟨((p : ℤ) : LaurentSeries ℤ), 1, by rw [map_one]; exact one_ne_zero, ?_⟩,
    Or.inr (p_inv_notMem p F₀ W hW)⟩
  rw [map_one, mul_one, ιQ_natCast_p]
  push_cast
  rfl

theorem red_eq_zero_iff (f : ↥W) : red p F₀ W hW f = 0 ↔ (f : ↥F₀) ∈ W.nonunits := by
  obtain ⟨⟨x, y⟩, h⟩ := exists_isPair p F₀ W hW f
  have hred : red p F₀ W hW f * ϖ p y = ϖ p x := redFun_mul_eq p F₀ W hW h
  have hp0 : ((p : ℕ) : LaurentSeries ℚ) ≠ 0 := by
    rw [← map_natCast (HahnSeries.C : ℚ →+* LaurentSeries ℚ) p]
    exact HahnSeries.C_ne_zero (by exact_mod_cast (Fact.out : p.Prime).ne_zero)
  have hp0F : ((p : ℕ) : ↥F₀) ≠ 0 := by exact_mod_cast (Fact.out : p.Prime).ne_zero
  constructor
  · intro h0
    have hx : ϖ p x = 0 := by rw [← hred, h0, zero_mul]

    have hg : (f : ↥F₀) * ((p : ℕ) : ↥F₀)⁻¹ ∈ W := by
      rw [hW]
      refine ⟨divP p x, y, h.1, ?_⟩
      apply mul_left_cancel₀ hp0
      rw [IntermediateField.coe_mul, coe_p_inv]
      calc ((p : ℕ) : LaurentSeries ℚ) * (((f : ↥F₀) : LaurentSeries ℚ) *
            ((p : ℕ) : LaurentSeries ℚ)⁻¹ * ιQ y)
          = ((f : ↥F₀) : LaurentSeries ℚ) * ιQ y := by field_simp
        _ = ιQ x := h.2
        _ = ιQ (((p : ℤ) : LaurentSeries ℤ) * divP p x) := by rw [natCast_mul_divP p hx]
        _ = ((p : ℕ) : LaurentSeries ℚ) * ιQ (divP p x) := by rw [map_mul, ιQ_natCast_p]
    have hf : (f : ↥F₀) = ((p : ℕ) : ↥F₀) * ((f : ↥F₀) * ((p : ℕ) : ↥F₀)⁻¹) := by
      field_simp
    rw [hf]
    exact mul_mem_nonunits W (p_mem_nonunits p F₀ W hW) hg
  · intro hn
    by_contra h0
    have hx : ϖ p x ≠ 0 := by rw [← hred]; exact mul_ne_zero h0 h.1
    have hf0 : ((f : ↥F₀) : LaurentSeries ℚ) ≠ 0 := by
      intro e
      apply hx
      have h2 : ιQ x = ιQ 0 := by rw [← h.2, e, zero_mul, map_zero]
      rw [ιQ_injective h2, map_zero]
    have hf0' : (f : ↥F₀) ≠ 0 := fun e => hf0 (by rw [e]; rfl)
    have hinv : (f : ↥F₀)⁻¹ ∈ W := by
      rw [hW]
      refine ⟨y, x, hx, ?_⟩
      rw [IntermediateField.coe_inv, ← h.2, inv_mul_cancel_left₀ hf0]
    exact ((mem_nonunits_iff' W _).mp hn).2.elim hf0' (fun h' => h' hinv)

end Gauss

end GaussResidue

end

open ModularCurve in
theorem solution
    (p : ℕ) [Fact p.Prime] (F₀ : IntermediateField ℚ (LaurentSeries ℚ))
    (W : ValuationSubring ↥F₀)
    (hW : ∀ f : ↥F₀, f ∈ W ↔
      ∃ x y : LaurentSeries ℤ, coeffMap (Int.castRingHom (ZMod p)) y ≠ 0 ∧
        (f : LaurentSeries ℚ) * coeffMap (Int.castRingHom ℚ) y = coeffMap (Int.castRingHom ℚ) x) :
    ∃ red : ↥W →+* LaurentSeries (ZMod p),
      (∀ f : ↥W, red f = 0 ↔ (f : ↥F₀) ∈ W.nonunits) ∧
      ∀ (f : ↥W) (x y : LaurentSeries ℤ), coeffMap (Int.castRingHom (ZMod p)) y ≠ 0 →
        ((f : ↥F₀) : LaurentSeries ℚ) * coeffMap (Int.castRingHom ℚ) y =
          coeffMap (Int.castRingHom ℚ) x →
        red f * coeffMap (Int.castRingHom (ZMod p)) y = coeffMap (Int.castRingHom (ZMod p)) x :=
  ⟨GaussResidue.red p F₀ W hW, GaussResidue.red_eq_zero_iff p F₀ W hW,
    fun _ _ _ hy hxy => GaussResidue.redFun_mul_eq p F₀ W hW ⟨hy, hxy⟩⟩
