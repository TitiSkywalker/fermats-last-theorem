import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Interval.Finset.Box
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Disjointed
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.Ring.Prod
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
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
import Mathlib.Order.Quotient
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_JqCoeff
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
namespace P2MW.S_ModularCurve_forall_coeff_mem_of_forall_coeff_aeval_jqModC_mem

set_option autoImplicit false

open Polynomial ModularCurve

namespace GaussJE96

variable {L : Type*} [Field L]

theorem algebraMap_laurent (c : L) : algebraMap L (LaurentSeries L) c = HahnSeries.C c := by
  rw [RingHom.algebraMap_toAlgebra, RingHom.comp_apply]
  show HahnSeries.ofPowerSeries ℤ L (algebraMap L (PowerSeries L) c) = _
  rw [← PowerSeries.C_eq_algebraMap, HahnSeries.ofPowerSeries_C]

theorem coeff_algebraMap_mul (c : L) (x : LaurentSeries L) (m : ℤ) :
    (algebraMap L (LaurentSeries L) c * x).coeff m = c * x.coeff m := by
  rw [algebraMap_laurent, HahnSeries.C_mul_eq_smul, HahnSeries.coeff_smul, smul_eq_mul]

theorem jqModC_pow (n : ℕ) :
    jqModC L ^ n = HahnSeries.single (-(n : ℤ)) 1 *
      HahnSeries.ofPowerSeries ℤ L ((jNum ^ n).map (Int.castRingHom L)) := by
  rw [jqModC, mul_pow, HahnSeries.single_pow, one_pow, ← map_pow, ← map_pow]
  congr 2
  simp

theorem coeff_jqModC_pow (n : ℕ) (m : ℤ) :
    (jqModC L ^ n).coeff m =
      if m + n < 0 then 0 else (((jNum ^ n).coeff (m + n).toNat : ℤ) : L) := by
  rw [jqModC_pow]
  have hm : m = (m + n) + (-(n : ℤ)) := by ring
  conv_lhs => rw [hm]
  rw [HahnSeries.coeff_single_mul_add, one_mul]
  split_ifs with hlt
  · exact ofPowerSeries_coeff_of_neg _ hlt
  · have h0 : 0 ≤ m + n := by omega
    obtain ⟨k, hk⟩ := Int.eq_ofNat_of_zero_le h0
    rw [hk, Int.toNat_natCast]
    rw [show ((k : ℕ) : ℤ) = (k : ℤ) from rfl, HahnSeries.ofPowerSeries_apply_coeff, PowerSeries.coeff_map,
      eq_intCast]

theorem coeff_jqModC_pow_of_lt {n : ℕ} {m : ℤ} (hm : m < -(n : ℤ)) : (jqModC L ^ n).coeff m = 0 := by
  rw [coeff_jqModC_pow, if_pos (by omega)]

theorem coeff_jqModC_pow_self (n : ℕ) : (jqModC L ^ n).coeff (-(n : ℤ)) = 1 := by
  rw [coeff_jqModC_pow, if_neg (by omega)]
  have : (-(n : ℤ) + n).toNat = 0 := by simp
  rw [this, PowerSeries.coeff_zero_eq_constantCoeff_apply, map_pow, constantCoeff_jNum, one_pow, Int.cast_one]

theorem coeff_jqModC_pow_mem (R : Subring L) (n : ℕ) (m : ℤ) : (jqModC L ^ n).coeff m ∈ R := by
  rw [coeff_jqModC_pow]
  split_ifs
  · exact R.zero_mem
  · exact intCast_mem R _

theorem coeff_finset_sum {ι : Type*} (s : Finset ι) (f : ι → LaurentSeries L) (m : ℤ) :
    (∑ i ∈ s, f i).coeff m = ∑ i ∈ s, (f i).coeff m := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih => rw [Finset.sum_insert ha, Finset.sum_insert ha, HahnSeries.coeff_add, ih]

theorem coeff_aeval (P : Polynomial L) (m : ℤ) :
    (aeval (jqModC L) P).coeff m = ∑ i ∈ Finset.range (P.natDegree + 1), P.coeff i * (jqModC L ^ i).coeff m := by
  conv_lhs => rw [aeval_eq_sum_range]
  rw [coeff_finset_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Algebra.smul_def, coeff_algebraMap_mul]

theorem coeff_aeval_neg_natDegree (P : Polynomial L) :
    (aeval (jqModC L) P).coeff (-(P.natDegree : ℤ)) = P.leadingCoeff := by
  rw [coeff_aeval, Finset.sum_eq_single_of_mem P.natDegree (Finset.mem_range.mpr (Nat.lt_succ_self _))]
  · rw [coeff_jqModC_pow_self, mul_one]; rfl
  · intro i hi hne
    have hi' : i < P.natDegree := by rw [Finset.mem_range] at hi; omega
    rw [coeff_jqModC_pow_of_lt (by omega), mul_zero]

theorem coeff_aeval_of_lt (P : Polynomial L) {m : ℤ} (hm : m < -(P.natDegree : ℤ)) :
    (aeval (jqModC L) P).coeff m = 0 := by
  rw [coeff_aeval]
  refine Finset.sum_eq_zero fun i hi => ?_
  rw [Finset.mem_range] at hi
  rw [coeff_jqModC_pow_of_lt (by omega), mul_zero]

theorem coeff_mem (R : Subring L) : ∀ (N : ℕ) (P : Polynomial L), P.natDegree ≤ N →
    (∀ n : ℤ, (aeval (jqModC L) P).coeff n ∈ R) → ∀ i : ℕ, P.coeff i ∈ R := by
  intro N
  induction N with
  | zero =>
    intro P hP h i
    rcases Nat.eq_zero_or_pos i with rfl | hi
    · have h0 := h 0
      have hlead := coeff_aeval_neg_natDegree (L := L) P
      rw [Nat.le_zero.mp hP] at hlead
      simp only [Nat.cast_zero, neg_zero] at hlead
      rw [hlead] at h0
      rw [Polynomial.leadingCoeff, Nat.le_zero.mp hP] at h0
      exact h0
    · rw [coeff_eq_zero_of_natDegree_lt (by omega)]; exact R.zero_mem
  | succ N ih =>
    intro P hP h i

    have htop : P.coeff (N + 1) ∈ R := by
      by_cases hdeg : P.natDegree = N + 1
      · have h1 := h (-((N + 1 : ℕ) : ℤ))
        rw [← hdeg, coeff_aeval_neg_natDegree] at h1
        rw [← hdeg]; exact h1
      · rw [coeff_eq_zero_of_natDegree_lt (by omega)]; exact R.zero_mem

    set c := P.coeff (N + 1) with hc
    set P' := P - C c * X ^ (N + 1) with hP'
    have hP'coeff : ∀ i, P'.coeff i = if i = N + 1 then 0 else P.coeff i := by
      intro i
      rw [hP', coeff_sub, coeff_C_mul_X_pow]
      split_ifs with hi
      · rw [hi, hc, sub_self]
      · rw [sub_zero]
    have hP'deg : P'.natDegree ≤ N := by
      rw [natDegree_le_iff_coeff_eq_zero]
      intro i hi
      rw [hP'coeff]
      split_ifs with hi'
      · rfl
      · exact coeff_eq_zero_of_natDegree_lt (by omega)
    have hP'aeval : ∀ n : ℤ, (aeval (jqModC L) P').coeff n ∈ R := by
      intro n
      have : aeval (jqModC L) P' = aeval (jqModC L) P - algebraMap L (LaurentSeries L) c * jqModC L ^ (N + 1) := by
        rw [hP', map_sub, map_mul, aeval_C, map_pow, aeval_X]
      rw [this, HahnSeries.coeff_sub, coeff_algebraMap_mul]
      exact R.sub_mem (h n) (R.mul_mem htop (coeff_jqModC_pow_mem R _ _))
    have hIH := ih P' hP'deg hP'aeval
    by_cases hi : i = N + 1
    · rw [hi]; exact htop
    · have := hIH i
      rw [hP'coeff, if_neg hi] at this
      exact this

end GaussJE96

theorem solution
    {L : Type*} [Field L] (R : Subring L) (P : Polynomial L)
    (h : ∀ n : ℤ, (Polynomial.aeval (ModularCurve.jqModC L) P).coeff n ∈ R) :
    (∀ i : ℕ, P.coeff i ∈ R) ∧
      (P ≠ 0 → (Polynomial.aeval (ModularCurve.jqModC L) P).order = -(P.natDegree : ℤ)) := by
  classical
  refine ⟨GaussJE96.coeff_mem R P.natDegree P le_rfl h, fun hP => ?_⟩
  have hlead : (aeval (jqModC L) P).coeff (-(P.natDegree : ℤ)) ≠ 0 := by
    rw [GaussJE96.coeff_aeval_neg_natDegree]; exact leadingCoeff_ne_zero.mpr hP
  have hne : aeval (jqModC L) P ≠ 0 := fun h0 => hlead (by rw [h0]; rfl)
  apply le_antisymm
  · exact HahnSeries.order_le_of_coeff_ne_zero hlead
  · by_contra hlt
    push Not at hlt
    exact hne (HahnSeries.coeff_order_eq_zero.mp (GaussJE96.coeff_aeval_of_lt P hlt))
