import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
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
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.SemidirectProduct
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.EnoughRootsOfUnity
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ModCases
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_FLTPrelim_Ramification
import Definitions.Def_FLTPrelim_FreyPackage
import Definitions.Def_FLTPrelim_GaloisRep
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
namespace P2MW.S_ValuationSubring_apply_eq_self_of_pow_eq_prime_of_mem_inertiaSubgroupIn_of_cyc_eq_one
set_option autoImplicit false
set_option maxHeartbeats 3200000
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
open scoped Pointwise

namespace GaloisRep
namespace SolE747

section Val
variable {K L : Type} [Field K] [Field L] [Algebra K L] (A : ValuationSubring L)

theorem valuation_eq_one_of_pow_eq_one {x : L} {n : ℕ} (hn : n ≠ 0) (hx : x ^ n = 1) : A.valuation x = 1 := by
  have h : A.valuation x ^ n = 1 := by rw [← map_pow, hx, map_one]
  rcases lt_trichotomy (A.valuation x) 1 with hlt | heq | hgt
  · exact absurd h (ne_of_lt (pow_lt_one₀ zero_le' hlt hn))
  · exact heq
  · exact absurd h (ne_of_gt (one_lt_pow₀ hgt hn))

theorem valuation_natCast_eq_one_of_coprime {q m : ℕ} (hq : A.valuation (q : L) < 1) (hm : Nat.Coprime m q) :
    A.valuation (m : L) = 1 := by
  have hle : A.valuation (m : L) ≤ 1 := by rw [ValuationSubring.valuation_le_one_iff]; exact natCast_mem A m
  by_contra hne
  have hlt : A.valuation (m : L) < 1 := lt_of_le_of_ne hle hne
  have hg : (Int.gcd m q : ℤ) = 1 := by exact_mod_cast hm
  have hb := Int.gcd_eq_gcd_ab m q
  rw [hg] at hb
  have h1 : (1 : L) = (m : L) * (Int.gcdA m q : L) + (q : L) * (Int.gcdB m q : L) := by
    exact_mod_cast congrArg (Int.cast : ℤ → L) hb
  have : A.valuation (1 : L) < 1 := by
    rw [h1]
    refine Valuation.map_add_lt _ ?_ ?_
    · rw [map_mul]; exact mul_lt_one_of_lt_of_le hlt (by rw [ValuationSubring.valuation_le_one_iff]; exact intCast_mem A _)
    · rw [map_mul]; exact mul_lt_one_of_lt_of_le hq (by rw [ValuationSubring.valuation_le_one_iff]; exact intCast_mem A _)
  rw [map_one] at this
  exact lt_irrefl _ this

theorem eq_one_of_pow_eq_one_of_valuation_sub_one_lt {q n : ℕ} (hq : A.valuation (q : L) < 1) (hn : Nat.Coprime n q)
    {η : L} (hηn : η ^ n = 1) (hη : A.valuation (η - 1) < 1) : η = 1 := by
  by_contra hne

  have hgeom : (Finset.range n).sum (fun j => η ^ j) = 0 := by
    have h := geom_sum_mul η n
    rw [hηn, sub_self, mul_eq_zero] at h
    exact h.resolve_right (sub_ne_zero.mpr hne)

  have hpow : ∀ j : ℕ, A.valuation (η ^ j - 1) < 1 := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      have : η ^ (j + 1) - 1 = η * (η ^ j - 1) + (η - 1) := by ring
      rw [this]
      refine Valuation.map_add_lt _ ?_ hη
      rw [map_mul, valuation_eq_one_of_pow_eq_one A (fun h0 => ?_) hηn, one_mul]
      · exact ih
      · subst h0; simp at hn; subst hn; simp at hq
  have hsum : A.valuation ((Finset.range n).sum (fun j => η ^ j) - n) < 1 := by
    have : (Finset.range n).sum (fun j => η ^ j) - n = (Finset.range n).sum (fun j => (η ^ j - 1)) := by
      rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one]
    rw [this]
    exact Valuation.map_sum_lt _ one_ne_zero (fun j _ => hpow j)
  rw [hgeom, zero_sub, Valuation.map_neg, valuation_natCast_eq_one_of_coprime A hq hn] at hsum
  exact lt_irrefl _ hsum

end Val

section Inertia
variable {K L : Type} [Field K] [Field L] [Algebra K L] (A : ValuationSubring L)

theorem valuation_sub_lt_one_of_mem_inertiaSubgroupIn {σ : L ≃ₐ[K] L} (hσ : σ ∈ A.inertiaSubgroupIn K)
    {x : L} (hx : x ∈ A) : A.valuation (σ x - x) < 1 := by
  obtain ⟨d, hd, rfl⟩ := Subgroup.mem_map.mp hσ
  have hker : MulSemiringAction.toRingAut (A.decompositionSubgroup K) (IsLocalRing.ResidueField A) d = 1 := hd
  have h1 : (d • (IsLocalRing.residue A ⟨x, hx⟩) : IsLocalRing.ResidueField A) = IsLocalRing.residue A ⟨x, hx⟩ := by
    have := RingEquiv.congr_fun hker (IsLocalRing.residue A ⟨x, hx⟩)
    simpa using this

  have h2 : (d • (IsLocalRing.residue A ⟨x, hx⟩) : IsLocalRing.ResidueField A) = IsLocalRing.residue A (d • ⟨x, hx⟩) := rfl
  rw [h2, ← sub_eq_zero, ← map_sub, IsLocalRing.residue_eq_zero_iff] at h1
  have h3 := (ValuationSubring.valuation_lt_one_iff A _).mp h1
  exact h3

end Inertia

section Cyclo
variable {K L : Type} [Field K] [Field L] [Algebra K L] (A : ValuationSubring L)

theorem valuation_one_sub_eq {q : ℕ} (hq : q.Prime) {ζ μ : L} (hζ : IsPrimitiveRoot ζ q) (hμ : IsPrimitiveRoot μ q) :
    A.valuation (1 - μ) = A.valuation (1 - ζ) := by
  haveI : NeZero q := ⟨hq.ne_zero⟩

  have key : ∀ {a b : L}, IsPrimitiveRoot a q → b ^ q = 1 → A.valuation (1 - b) ≤ A.valuation (1 - a) := by
    intro a b ha hb
    obtain ⟨i, -, rfl⟩ := ha.eq_pow_of_pow_eq_one hb
    have hgs : 1 - a ^ i = (1 - a) * (Finset.range i).sum (fun j => a ^ j) := by
      have h := mul_geom_sum a i
      linear_combination h
    rw [hgs, map_mul]
    refine mul_le_of_le_one_right' ?_
    refine Valuation.map_sum_le _ (fun j _ => ?_)
    rw [map_pow, valuation_eq_one_of_pow_eq_one A hq.ne_zero ha.pow_eq_one, one_pow]
  exact le_antisymm (key hζ hμ.pow_eq_one) (key hμ hζ.pow_eq_one)

theorem valuation_natCast_eq_pow {q : ℕ} (hq : q.Prime) {ζ : L} (hζ : IsPrimitiveRoot ζ q) :
    A.valuation (q : L) = A.valuation (1 - ζ) ^ (q - 1) := by
  haveI : Fact q.Prime := ⟨hq⟩
  have h := Polynomial.eval_one_cyclotomic_prime (R := L) (p := q)
  rw [Polynomial.cyclotomic_eq_prod_X_sub_primitiveRoots hζ, Polynomial.eval_prod] at h
  simp only [Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C] at h
  rw [← h, map_prod, Finset.prod_congr rfl (fun μ hμ => valuation_one_sub_eq A hq hζ ((mem_primitiveRoots hq.pos).mp hμ)),
    Finset.prod_const, hζ.card_primitiveRoots, Nat.totient_prime hq]

end Cyclo

local notation "Γℚ" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

theorem apply_root_eq_self_of_cyc_eq_one {q : ℕ} (hq : q.Prime)
    (P : ValuationSubring (AlgebraicClosure ℚ)) (hP : P.LiesOverPrime q)
    (cyc : Γℚ →* (ZMod q)ˣ)
    (hcyc : ∀ (σ : Γℚ) (μ : AlgebraicClosure ℚ), μ ^ q = 1 → σ μ = μ ^ ((cyc σ : ZMod q).val))
    {σ : Γℚ} (hσ : σ ∈ P.inertiaSubgroupIn ℚ) (hσc : cyc σ = 1)
    (α : AlgebraicClosure ℚ) (hα : α ^ (q - 1) = (q : AlgebraicClosure ℚ)) :
    σ α = α := by
  haveI : NeZero q := ⟨hq.ne_zero⟩
  haveI : Fact (1 < q) := ⟨hq.one_lt⟩
  have hvq : P.valuation (q : AlgebraicClosure ℚ) < 1 := (ValuationSubring.mem_nonunits_iff P).mp hP

  obtain ⟨ζ, hζ⟩ : ∃ ζ : AlgebraicClosure ℚ, IsPrimitiveRoot ζ q := HasEnoughRootsOfUnity.prim
  have hσζ : σ ζ = ζ := by
    rw [hcyc σ ζ hζ.pow_eq_one, hσc, Units.val_one, ZMod.val_one, pow_one]
  have hζ1 : (1 : AlgebraicClosure ℚ) - ζ ≠ 0 := sub_ne_zero.mpr (hζ.ne_one hq.one_lt).symm

  set u : AlgebraicClosure ℚ := (q : AlgebraicClosure ℚ) / (1 - ζ) ^ (q - 1) with hu
  set β : AlgebraicClosure ℚ := α / (1 - ζ) with hβ
  have hσu : σ u = u := by
    rw [hu, map_div₀, map_pow, map_sub, map_one, hσζ, map_natCast]
  have hβu : β ^ (q - 1) = u := by rw [hβ, div_pow, hα]
  have hvu : P.valuation u = 1 := by
    rw [hu, map_div₀, map_pow, valuation_natCast_eq_pow P hq hζ, div_self]
    exact pow_ne_zero _ ((map_ne_zero _).mpr hζ1)
  have hq1 : q - 1 ≠ 0 := (Nat.sub_pos_of_lt hq.one_lt).ne'
  have hvβ : P.valuation β = 1 := by
    have h : P.valuation β ^ (q - 1) = 1 := by rw [← map_pow, hβu, hvu]
    rcases lt_trichotomy (P.valuation β) 1 with hlt | heq | hgt
    · exact absurd h (ne_of_lt (pow_lt_one₀ zero_le' hlt hq1))
    · exact heq
    · exact absurd h (ne_of_gt (one_lt_pow₀ hgt hq1))
  have hβ0 : β ≠ 0 := fun h => by rw [h, map_zero] at hvβ; exact zero_ne_one hvβ
  have hβP : β ∈ P := (P.valuation_le_one_iff β).mp hvβ.le

  have hin : P.valuation (σ β - β) < 1 := valuation_sub_lt_one_of_mem_inertiaSubgroupIn P hσ hβP
  set η : AlgebraicClosure ℚ := σ β / β with hη
  have hηpow : η ^ (q - 1) = 1 := by
    rw [hη, div_pow, ← map_pow, hβu, hσu, div_self]
    rw [← hβu]; exact pow_ne_zero _ hβ0
  have hηv : P.valuation (η - 1) < 1 := by
    have : η - 1 = (σ β - β) / β := by rw [hη, sub_div, div_self hβ0]
    rw [this, map_div₀, hvβ, div_one]
    exact hin
  have hcop : Nat.Coprime (q - 1) q := by
    have : Nat.Coprime (q - 1 + 1) (q - 1) := Nat.coprime_self_add_left.mpr (Nat.coprime_one_left _)
    rw [Nat.sub_add_cancel hq.one_lt.le] at this
    exact this.symm
  have hη1 : η = 1 := eq_one_of_pow_eq_one_of_valuation_sub_one_lt P hvq hcop hηpow hηv
  have hσβ : σ β = β := by rwa [hη, div_eq_one_iff_eq hβ0] at hη1

  have hαβ : α = β * (1 - ζ) := by rw [hβ, div_mul_cancel₀ _ hζ1]
  rw [hαβ, map_mul, hσβ, map_sub, map_one, hσζ]

end GaloisRep.SolE747

open GaloisRep.SolE747 in
theorem solution {q : ℕ} (hq : q.Prime)
    (P : ValuationSubring (AlgebraicClosure ℚ)) (hP : P.LiesOverPrime q)
    (cyc : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →* (ZMod q)ˣ)
    (hcyc : ∀ (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (μ : AlgebraicClosure ℚ), μ ^ q = 1 →
      σ μ = μ ^ ((cyc σ : ZMod q).val))
    {σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ} (hσ : σ ∈ P.inertiaSubgroupIn ℚ) (hσc : cyc σ = 1)
    (α : AlgebraicClosure ℚ) (hα : α ^ (q - 1) = (q : AlgebraicClosure ℚ)) :
    σ α = α :=
  apply_root_eq_self_of_cyc_eq_one hq P hP cyc hcyc hσ hσc α hα
