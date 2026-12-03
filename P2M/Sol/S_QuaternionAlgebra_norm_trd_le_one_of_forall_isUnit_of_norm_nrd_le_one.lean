import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Homology.HomotopyCategory.HomComplex
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Quaternion
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Padics.Hensel
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_QuaternionAlgebra_ReducedNorm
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
namespace P2MW.S_QuaternionAlgebra_norm_trd_le_one_of_forall_isUnit_of_norm_nrd_le_one

set_option autoImplicit false

open scoped Quaternion
open Polynomial

namespace NPChi

variable {p : ℕ} [Fact p.Prime] {a b : ℚ_[p]}

theorem sq_sub_trd_mul_add_nrd (z : ℍ[ℚ_[p], a, b]) :
    z * z - ((QuaternionAlgebra.trd z : ℚ_[p]) : ℍ[ℚ_[p], a, b]) * z + ((QuaternionAlgebra.nrd z : ℚ_[p]) : ℍ[ℚ_[p], a, b]) = 0 := by
  rw [← QuaternionAlgebra.add_star_eq_coe_trd, ← QuaternionAlgebra.star_mul_eq_coe_nrd, add_mul]
  abel

theorem key_expand (z : ℍ[ℚ_[p], a, b]) (r t : ℚ_[p]) :
    (z - ((r : ℚ_[p]) : ℍ[ℚ_[p], a, b])) * (z - (((t - r : ℚ_[p])) : ℍ[ℚ_[p], a, b])) =
      z * z - ((t : ℚ_[p]) : ℍ[ℚ_[p], a, b]) * z + (((t * r - r * r : ℚ_[p])) : ℍ[ℚ_[p], a, b]) := by
  obtain ⟨z₀, z₁, z₂, z₃⟩ := z
  ext <;> simp <;> ring

theorem exists_root_of_norm_lt_one (ε : ℤ_[p]) (hε : ‖ε‖ < 1) : ∃ y : ℤ_[p], y ^ 2 - y + ε = 0 := by
  let F : Polynomial ℤ_[p] := X ^ 2 - X + C ε
  have hF : ∀ y : ℤ_[p], F.aeval y = y ^ 2 - y + ε := by intro y; simp [F]
  have hF' : ∀ y : ℤ_[p], F.derivative.aeval y = 2 * y - 1 := by
    intro y
    have hd : F.derivative = C (2 : ℤ_[p]) * X - 1 := by
      simp only [F, derivative_sub, derivative_add, derivative_X_pow, derivative_X, derivative_C, add_zero, Nat.cast_ofNat,
        pow_one]
      norm_num
    rw [hd]; simp
  have hnorm : ‖F.aeval (0 : ℤ_[p])‖ < ‖F.derivative.aeval (0 : ℤ_[p])‖ ^ 2 := by
    rw [hF, hF']
    simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, sub_zero, zero_add, mul_zero, zero_sub,
      norm_neg, norm_one, one_pow]
    exact hε
  obtain ⟨y, hy, -⟩ := hensels_lemma hnorm
  exact ⟨y, by rw [hF] at hy; exact hy⟩

theorem main (hdiv : ∀ x : ℍ[ℚ_[p], a, b], x ≠ 0 → IsUnit x)
    (z : ℍ[ℚ_[p], a, b]) (hz : ‖QuaternionAlgebra.nrd z‖ ≤ 1) : ‖QuaternionAlgebra.trd z‖ ≤ 1 := by
  set t := QuaternionAlgebra.trd z with ht
  set n := QuaternionAlgebra.nrd z with hn
  by_contra hlt
  push Not at hlt
  have ht0 : t ≠ 0 := by intro h; rw [h, norm_zero] at hlt; exact not_lt.mpr zero_le_one hlt

  have hnorm_inv : ‖t⁻¹‖ < 1 := by rw [norm_inv]; exact inv_lt_one_of_one_lt₀ hlt
  have hε1 : ‖n * t⁻¹ ^ 2‖ < 1 := by
    rw [norm_mul, norm_pow]
    calc ‖n‖ * ‖t⁻¹‖ ^ 2 ≤ 1 * ‖t⁻¹‖ ^ 2 := by gcongr
      _ < 1 := by rw [one_mul]; exact pow_lt_one₀ (norm_nonneg _) hnorm_inv two_ne_zero
  set ε : ℤ_[p] := ⟨n * t⁻¹ ^ 2, hε1.le⟩ with hεdef
  obtain ⟨y, hy⟩ := exists_root_of_norm_lt_one ε (by simpa [hεdef] using hε1)

  set r : ℚ_[p] := t * (y : ℚ_[p]) with hr
  have hroot : r ^ 2 - t * r + n = 0 := by
    have hy' : ((y : ℚ_[p])) ^ 2 - (y : ℚ_[p]) + n * t⁻¹ ^ 2 = 0 := by
      have := congrArg (fun w : ℤ_[p] => (w : ℚ_[p])) hy
      simpa [hεdef] using this
    have : r ^ 2 - t * r + n = t ^ 2 * (((y : ℚ_[p])) ^ 2 - (y : ℚ_[p]) + n * t⁻¹ ^ 2) := by
      rw [hr]; field_simp
    rw [this, hy', mul_zero]

  have hfac : (z - ((r : ℚ_[p]) : ℍ[ℚ_[p], a, b])) * (z - (((t - r : ℚ_[p])) : ℍ[ℚ_[p], a, b])) = 0 := by
    have hch := sq_sub_trd_mul_add_nrd z
    rw [← ht, ← hn] at hch
    have hn' : n = t * r - r * r := by linear_combination hroot

    rw [key_expand z r t, ← hn']
    exact hch

  have hscalar : ∃ s : ℚ_[p], z = ((s : ℚ_[p]) : ℍ[ℚ_[p], a, b]) := by
    by_cases h1 : z - ((r : ℚ_[p]) : ℍ[ℚ_[p], a, b]) = 0
    · exact ⟨r, sub_eq_zero.mp h1⟩
    · obtain ⟨u, hu⟩ := hdiv _ h1
      have : z - (((t - r : ℚ_[p])) : ℍ[ℚ_[p], a, b]) = 0 := by
        have := congrArg (fun w => (↑u⁻¹ : ℍ[ℚ_[p], a, b]) * w) hfac
        simpa [← hu, ← mul_assoc] using this
      exact ⟨t - r, sub_eq_zero.mp this⟩
  obtain ⟨s, hs⟩ := hscalar

  have hts : t = 2 * s := by rw [ht, hs]; simp [QuaternionAlgebra.trd]
  have hns : n = s ^ 2 := by rw [hn, hs]; exact QuaternionAlgebra.nrd_coe s
  have hs1 : ‖s‖ ≤ 1 := by
    have : ‖s‖ ^ 2 ≤ 1 := by rw [← norm_pow, ← hns]; exact hz
    nlinarith [norm_nonneg s]
  have : ‖t‖ ≤ 1 := by
    rw [hts, norm_mul]
    calc ‖(2 : ℚ_[p])‖ * ‖s‖ ≤ 1 * 1 := by
          gcongr
          · exact_mod_cast Padic.norm_int_le_one (p := p) 2
      _ = 1 := one_mul 1
  exact not_lt.mpr this hlt

end NPChi

theorem solution
    (p : ℕ) [Fact p.Prime] (a b : ℚ_[p])
    (hdiv : ∀ x : ℍ[ℚ_[p], a, b], x ≠ 0 → IsUnit x)
    (z : ℍ[ℚ_[p], a, b]) (hz : ‖QuaternionAlgebra.nrd z‖ ≤ 1) :
    ‖QuaternionAlgebra.trd z‖ ≤ 1 :=
  NPChi.main hdiv z hz
