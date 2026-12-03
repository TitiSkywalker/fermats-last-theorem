import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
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
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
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
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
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
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ModCases
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_FLTPrelim_Ramification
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
namespace P2MW.S_ValuationSubring_isOfFinOrder_units_residueField_of_liesOverPrime
set_option autoImplicit false

namespace FinOrdResidue

open Polynomial

def wt (g : ℤ[X]) : ℕ := g.support.sum fun i => (g.coeff i).natAbs

lemma wt_C_mul_lt {p : ℕ} (hp : 1 < p) {g : ℤ[X]} (hg : g ≠ 0) : wt g < wt (C (p : ℤ) * g) := by
  have hsupp : (C (p : ℤ) * g).support = g.support := by
    ext i
    simp only [mem_support_iff, coeff_C_mul, ne_eq, mul_eq_zero, Int.natCast_eq_zero, not_or]
    constructor
    · rintro ⟨-, h⟩; exact h
    · intro h; exact ⟨by omega, h⟩
  unfold wt
  rw [hsupp]
  apply Finset.sum_lt_sum
  · intro i _
    rw [coeff_C_mul, Int.natAbs_mul, Int.natAbs_natCast]
    exact Nat.le_mul_of_pos_left _ (by omega)
  · obtain ⟨i, hi⟩ : g.support.Nonempty := Polynomial.support_nonempty.mpr hg
    refine ⟨i, hi, ?_⟩
    rw [coeff_C_mul, Int.natAbs_mul, Int.natAbs_natCast]
    have : (g.coeff i).natAbs ≠ 0 := by simpa [Int.natAbs_eq_zero] using mem_support_iff.mp hi
    calc (g.coeff i).natAbs = 1 * (g.coeff i).natAbs := (one_mul _).symm
      _ < p * (g.coeff i).natAbs := Nat.mul_lt_mul_of_pos_right hp (Nat.pos_of_ne_zero this)

theorem exists_intPoly_map_ne_zero (p : ℕ) [Fact p.Prime] (a : AlgebraicClosure ℚ) :
    ∃ q : ℤ[X], aeval a q = 0 ∧ q.map (Int.castRingHom (ZMod p)) ≠ 0 := by
  have hp := (Fact.out : p.Prime)

  have halg : IsAlgebraic ℚ a := by
    convert (AlgebraicClosure.isAlgebraic ℚ).isAlgebraic a
    rfl
    rfl
  obtain ⟨f, hf0, hfa⟩ := halg
  let g : ℤ[X] := IsLocalization.integerNormalization (nonZeroDivisors ℤ) f
  have hga : aeval a g = 0 := IsLocalization.integerNormalization_aeval_eq_zero (nonZeroDivisors ℤ) f hfa
  have hg0 : g ≠ 0 := by
    intro h
    apply hf0
    have := IsLocalization.integerNormalization_eq_zero_iff (M := nonZeroDivisors ℤ) (p := f) le_rfl
    exact this.mp h

  classical
  have hex : ∃ n, ∃ q : ℤ[X], q ≠ 0 ∧ aeval a q = 0 ∧ wt q = n := ⟨_, g, hg0, hga, rfl⟩
  obtain ⟨q, hq0, hqa, hqw⟩ := Nat.find_spec hex
  refine ⟨q, hqa, ?_⟩
  intro hmap

  have hdvd : (C (p : ℤ)) ∣ q := by
    rw [C_dvd_iff_dvd_coeff]
    intro i
    have : (q.map (Int.castRingHom (ZMod p))).coeff i = 0 := by rw [hmap, coeff_zero]
    rw [coeff_map, Int.coe_castRingHom, ZMod.intCast_zmod_eq_zero_iff_dvd] at this
    exact this
  obtain ⟨q', hq'⟩ := hdvd
  have hq'0 : q' ≠ 0 := by rintro rfl; exact hq0 (by rw [hq', mul_zero])
  have hq'a : aeval a q' = 0 := by
    have : aeval a q = (p : AlgebraicClosure ℚ) * aeval a q' := by
      rw [hq', map_mul, aeval_C]; simp
    rw [hqa] at this
    exact (mul_eq_zero.mp this.symm).resolve_left (by exact_mod_cast hp.ne_zero)
  have hlt : wt q' < wt q := by rw [hq']; exact wt_C_mul_lt hp.one_lt hq'0
  have hmin := Nat.find_min hex (hqw ▸ hlt)
  exact hmin ⟨q', hq'0, hq'a, rfl⟩

end FinOrdResidue

open FinOrdResidue Polynomial in
theorem solution (p : ℕ) [Fact p.Prime]
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
    (u : (IsLocalRing.ResidueField ↥A)ˣ) : IsOfFinOrder u := by
  classical
  have hp := (Fact.out : p.Prime)
  set k := IsLocalRing.ResidueField ↥A

  have hpA : ((p : ℕ) : ↥A) ∈ IsLocalRing.maximalIdeal ↥A := by
    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
    intro hu
    have hval : A.valuation ((p : ℕ) : AlgebraicClosure ℚ) < 1 := (A.mem_nonunits_iff).mp hA
    have h1 : A.valuation (((p : ℕ) : ↥A) : AlgebraicClosure ℚ) = 1 := (A.valuation_eq_one_iff _).mp hu
    simp only [SubringClass.coe_natCast] at h1
    exact (lt_irrefl _) (h1 ▸ hval)
  have hpk : (p : k) = 0 := by
    rw [← map_natCast (IsLocalRing.residue ↥A), IsLocalRing.residue_eq_zero_iff]; exact hpA
  have hc : ringChar k = p := by
    have hdvd := ringChar.dvd hpk
    rcases (Nat.dvd_prime hp).mp hdvd with h | h
    · exact absurd h (CharP.ringChar_ne_one)
    · exact h
  haveI : CharP k p := ringChar.of_eq hc
  letI : Algebra (ZMod p) k := ZMod.algebra k p

  obtain ⟨a, ha⟩ := IsLocalRing.residue_surjective (u : k)
  obtain ⟨q, hqa, hqmap⟩ := exists_intPoly_map_ne_zero p (a : AlgebraicClosure ℚ)

  have hqA : aeval a q = 0 := by
    have hinj : Function.Injective ((A.subtype).toIntAlgHom) := Subtype.val_injective
    apply hinj
    rw [← Polynomial.aeval_algHom_apply, map_zero]
    exact hqa

  have hqk : aeval (u : k) (q.map (Int.castRingHom (ZMod p))) = 0 := by
    rw [Polynomial.aeval_def, Polynomial.eval₂_map]
    have hcomp : (algebraMap (ZMod p) k).comp (Int.castRingHom (ZMod p)) = Int.castRingHom k :=
      RingHom.ext_int _ _
    rw [hcomp, ← ha]
    have h2 : Polynomial.eval₂ (Int.castRingHom k) (IsLocalRing.residue ↥A a) q =
        ((IsLocalRing.residue ↥A : ↥A →+* k).toIntAlgHom) (aeval a q) := by
      rw [← Polynomial.aeval_algHom_apply, Polynomial.aeval_def]
      congr 1
      try exact (RingHom.ext_int _ _)
    rw [h2, hqA, map_zero]

  have halgu : IsAlgebraic (ZMod p) (u : k) := ⟨_, hqmap, hqk⟩
  have hint : IsIntegral (ZMod p) (u : k) := halgu.isIntegral
  let S := Algebra.adjoin (ZMod p) {(u : k)}
  haveI : Module.Finite (ZMod p) ↥S := Algebra.finite_adjoin_simple_of_isIntegral hint
  haveI : Finite ↥S := Module.finite_of_finite (ZMod p)
  have huS : (u : k) ∈ S := Algebra.subset_adjoin rfl

  let f : ℕ → ↥S := fun n => ⟨(u : k) ^ n, pow_mem huS n⟩
  obtain ⟨i, j, hij, hfij⟩ := Finite.exists_ne_map_eq_of_infinite f
  have hpow : (u : k) ^ i = (u : k) ^ j := by
    have := congrArg Subtype.val hfij; simpa [f] using this
  have hunits : u ^ i = u ^ j := Units.ext (by simpa [Units.val_pow_eq_pow_val] using hpow)
  rw [isOfFinOrder_iff_pow_eq_one]
  rcases Nat.lt_or_gt_of_ne hij with hlt | hgt
  · refine ⟨j - i, by omega, ?_⟩
    have : u ^ i * u ^ (j - i) = u ^ i * 1 := by rw [mul_one, ← pow_add, Nat.add_sub_cancel' hlt.le]; exact hunits.symm
    exact mul_left_cancel this
  · refine ⟨i - j, by omega, ?_⟩
    have : u ^ j * u ^ (i - j) = u ^ j * 1 := by rw [mul_one, ← pow_add, Nat.add_sub_cancel' hgt.le]; exact hunits
    exact mul_left_cancel this
