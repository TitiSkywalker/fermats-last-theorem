import Definitions.Def_LanglandsTunnell_CubicInduction_EnvelopingAction3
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
namespace P2MW.S_LanglandsTunnell_CubicInduction_WhittakerBlock_casimir_commute_archDeriv_and_sum_reversed_cubic_eq

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

noncomputable section

namespace R1CasimirCentral

section Formal

variable {R : Type*} [Ring R] (D : Fin 3 → Fin 3 → R)
  (hD : ∀ a b c d : Fin 3, ⁅D a b, D c d⁆ = (if b = c then D a d else 0) - (if d = a then D c b else 0))

theorem lie_mul₂ (x y z : R) : ⁅x, y * z⁆ = ⁅x, y⁆ * z + y * ⁅x, z⁆ := by
  simp only [Ring.lie_def]; noncomm_ring

theorem sum_sum_ite_eq_outer (b : Fin 3) (f : Fin 3 → Fin 3 → R) :
    (∑ i : Fin 3, ∑ j : Fin 3, if b = i then f i j else 0) = ∑ j : Fin 3, f b j := by
  rw [Finset.sum_eq_single b]
  · simp
  · intro i _ hi; simp [Ne.symm hi]
  · simp

theorem sum_sum_ite_eq_outer' (b : Fin 3) (f : Fin 3 → Fin 3 → R) :
    (∑ i : Fin 3, ∑ j : Fin 3, if i = b then f i j else 0) = ∑ j : Fin 3, f b j := by
  rw [Finset.sum_eq_single b]
  · simp
  · intro i _ hi; simp [hi]
  · simp

theorem sum_sum_sum_ite_eq_outer (b : Fin 3) (f : Fin 3 → Fin 3 → Fin 3 → R) :
    (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, if b = i then f i j k else 0) = ∑ j : Fin 3, ∑ k : Fin 3, f b j k := by
  rw [Finset.sum_eq_single b]
  · simp
  · intro i _ hi; simp [Ne.symm hi]
  · simp

theorem sum_sum_sum_ite_eq_outer' (b : Fin 3) (f : Fin 3 → Fin 3 → Fin 3 → R) :
    (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, if i = b then f i j k else 0) = ∑ j : Fin 3, ∑ k : Fin 3, f b j k := by
  rw [Finset.sum_eq_single b]
  · simp
  · intro i _ hi; simp [hi]
  · simp

private theorem lie_sum' {ι : Type*} (a : R) (s : Finset ι) (f : ι → R) :
    ⁅a, ∑ i ∈ s, f i⁆ = ∑ i ∈ s, ⁅a, f i⁆ := by
  simp only [Ring.lie_def, Finset.mul_sum, Finset.sum_mul, Finset.sum_sub_distrib]

include hD

theorem lie_K1 (a b : Fin 3) : ⁅D a b, ∑ i : Fin 3, D i i⁆ = 0 := by
  rw [lie_sum']
  simp only [hD]
  rw [Finset.sum_sub_distrib, Finset.sum_ite_eq, Finset.sum_ite_eq']
  simp

theorem lie_K2 (a b : Fin 3) : ⁅D a b, ∑ i : Fin 3, ∑ j : Fin 3, D i j * D j i⁆ = 0 := by
  simp only [lie_sum', lie_mul₂, hD, sub_mul, mul_sub, ite_mul, mul_ite, zero_mul, mul_zero,
    Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_ite_eq, Finset.sum_ite_eq', Finset.mem_univ,
    if_true, sum_sum_ite_eq_outer, sum_sum_ite_eq_outer']
  abel

theorem lie_K3 (a b : Fin 3) : ⁅D a b, ∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, D i j * D j k * D k i⁆ = 0 := by
  simp only [lie_sum', mul_assoc]
  simp only [lie_mul₂, hD, sub_mul, mul_sub, add_mul, mul_add, ite_mul, mul_ite, zero_mul, mul_zero, mul_assoc,
    Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_ite_eq, Finset.sum_ite_eq', Finset.mem_univ,
    if_true, sum_sum_ite_eq_outer, sum_sum_ite_eq_outer', sum_sum_sum_ite_eq_outer, sum_sum_sum_ite_eq_outer']
  abel

theorem mul_comm_rule (a b c d : Fin 3) :
    D a b * D c d = D c d * D a b + ((if b = c then D a d else 0) - (if d = a then D c b else 0)) := by
  rw [← hD, Ring.lie_def]; abel

theorem sum_reversed_eq :
    (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, D j i * D k j * D i k) =
      (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, D i j * D j k * D k i) +
        (∑ i : Fin 3, D i i) * (∑ i : Fin 3, D i i) - (3 : ℕ) • ∑ i : Fin 3, ∑ j : Fin 3, D i j * D j i := by

  have hterm : ∀ i j k : Fin 3, D j i * D k j * D i k =
      D j i * D i k * D k j + ((if j = i then D j i * D k k else 0) - D j i * D i j) := by
    intro i j k
    rw [mul_assoc, mul_comm_rule D hD k j i k, if_pos rfl, mul_add, ← mul_assoc, mul_sub, mul_ite, mul_zero]
  simp only [hterm, Finset.sum_add_distrib, Finset.sum_sub_distrib]

  have h1 : (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, D j i * D i k * D k j) =
      ∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, D i j * D j k * D k i := by
    rw [Finset.sum_comm]
  have h2 : (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, if j = i then D j i * D k k else 0) =
      (∑ i : Fin 3, D i i) * (∑ i : Fin 3, D i i) := by
    rw [Finset.sum_mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [sum_sum_ite_eq_outer']
  have h3 : (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, D j i * D i j) =
      (3 : ℕ) • ∑ i : Fin 3, ∑ j : Fin 3, D i j * D j i := by
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin]
    rw [Finset.sum_comm, Finset.smul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.smul_sum]
  rw [h1, h2, h3]
  abel

end Formal

open LanglandsTunnell.CubicInduction.WhittakerBlock

theorem single_mul_single_sub {S : Type} [Ring S] (i j k l : Fin 3) :
    Matrix.single i j (1 : S) * Matrix.single k l 1 - Matrix.single k l 1 * Matrix.single i j 1 =
      (if j = k then Matrix.single i l (1 : S) else 0) - (if l = i then Matrix.single k j (1 : S) else 0) := by
  congr 1
  · split_ifs with h
    · subst h
      rw [Matrix.single_mul_single_same, mul_one]
    · rw [Matrix.single_mul_single_of_ne (h := h)]
  · split_ifs with h
    · subst h
      rw [Matrix.single_mul_single_same, mul_one]
    · rw [Matrix.single_mul_single_of_ne (h := h)]

theorem lie_derivAction3 (X Y : Matrix (Fin 3) (Fin 3) ℂ) :
    ⁅derivAction3 X, derivAction3 Y⁆ = derivAction3 (X * Y - Y * X) := by
  rw [← derivAction3_lie]; rfl

theorem lie_archDerivₗ (a b c d : Fin 3) :
    ⁅(archDerivₗ a b : Module.End ℂ smoothFunctions3), archDerivₗ c d⁆ =
      (if b = c then archDerivₗ a d else 0) - (if d = a then archDerivₗ c b else 0) := by
  rw [← derivAction3_single a b, ← derivAction3_single c d, lie_derivAction3, single_mul_single_sub, map_sub]
  congr 1 <;> split_ifs <;> simp only [derivAction3_single, map_zero]

end R1CasimirCentral

open LanglandsTunnell.CubicInduction.WhittakerBlock R1CasimirCentral in
theorem solution :
    (∀ a b : Fin 3, Commute (∑ i : Fin 3, archDerivₗ i i) (archDerivₗ a b)) ∧
    (∀ a b : Fin 3, Commute (∑ i : Fin 3, ∑ j : Fin 3, archDerivₗ i j * archDerivₗ j i) (archDerivₗ a b)) ∧
    (∀ a b : Fin 3,
      Commute (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, archDerivₗ i j * archDerivₗ j k * archDerivₗ k i)
        (archDerivₗ a b)) ∧
    (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, archDerivₗ j i * archDerivₗ k j * archDerivₗ i k =
      (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, archDerivₗ i j * archDerivₗ j k * archDerivₗ k i) +
        (∑ i : Fin 3, archDerivₗ i i) * (∑ i : Fin 3, archDerivₗ i i) -
        (3 : ℂ) • ∑ i : Fin 3, ∑ j : Fin 3, archDerivₗ i j * archDerivₗ j i) := by
  have hD : ∀ a b c d : Fin 3, ⁅(archDerivₗ a b : Module.End ℂ smoothFunctions3), archDerivₗ c d⁆ =
      (if b = c then archDerivₗ a d else 0) - (if d = a then archDerivₗ c b else 0) := lie_archDerivₗ
  refine ⟨fun a b => ?_, fun a b => ?_, fun a b => ?_, ?_⟩
  · exact (Commute.symm ((commute_iff_lie_eq).mpr (lie_K1 (fun a b => archDerivₗ a b) hD a b)))
  · exact (Commute.symm ((commute_iff_lie_eq).mpr (lie_K2 (fun a b => archDerivₗ a b) hD a b)))
  · exact (Commute.symm ((commute_iff_lie_eq).mpr (lie_K3 (fun a b => archDerivₗ a b) hD a b)))
  · rw [sum_reversed_eq (fun a b => archDerivₗ a b) hD, ← Nat.cast_smul_eq_nsmul ℂ]
    norm_num
