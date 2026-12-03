import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Data.Seq.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_CohCarrier_Level
import Definitions.Def_ModularForm_AtkinLehnerDatum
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
namespace P2MW.S_ModularForm_alSlash_eq_alSlash_of_gammaH

set_option autoImplicit false

open scoped MatrixGroups ModularForm

namespace ALIndep

theorem Gamma1_le_GammaH (M : ℕ) (H : Subgroup (ZMod M)ˣ) :
    CongruenceSubgroup.Gamma1 M ≤ CohCarrier.GammaH M H := by
  intro g hg
  rw [CongruenceSubgroup.Gamma1_mem] at hg
  obtain ⟨h00, h11, h10⟩ := hg
  have hg0 : g ∈ CongruenceSubgroup.Gamma0 M := by rw [CongruenceSubgroup.Gamma0_mem]; exact h10
  refine CohCarrier.mem_GammaH_iff.mpr ⟨hg0, ?_⟩
  have : CohCarrier.gamma0Units M ⟨g, hg0⟩ = 1 := by
    apply Units.ext
    rw [CohCarrier.val_gamma0Units, Units.val_one]
    exact h11
  rw [this]
  exact one_mem H

def transl (n : ℤ) : SL(2, ℤ) := ⟨!![1, n; 0, 1], by rw [Matrix.det_fin_two_of]; ring⟩

theorem transl_mem_Gamma1 (M : ℕ) (n : ℤ) : transl n ∈ CongruenceSubgroup.Gamma1 M := by
  rw [CongruenceSubgroup.Gamma1_mem]
  simp [transl]

theorem mat_eq_transl_mul {M q : ℕ} [NeZero M] (W W' : ModularForm.AtkinLehnerDatum M q) :
    W'.mat = (transl (W.a * W'.b - W'.a * W.b) : Matrix (Fin 2) (Fin 2) ℤ) * W.mat := by
  have hq : 0 < q := W.q_pos
  have hR : W'.R = W.R := by
    have := W'.hM.symm.trans W.hM
    exact Nat.eq_of_mul_eq_mul_left hq this
  have bz := W.bezout
  have bz' := W'.bezout
  rw [hR] at bz'
  ext i j
  fin_cases i <;> fin_cases j
  · simp [ModularForm.AtkinLehnerDatum.mat, transl, Matrix.mul_apply, Fin.sum_univ_two, hR]
    linear_combination (-(q : ℤ) * W'.a) * bz + ((q : ℤ) * W.a) * bz'
  · simp [ModularForm.AtkinLehnerDatum.mat, transl, Matrix.mul_apply, Fin.sum_univ_two, hR]
    linear_combination (-W'.b) * bz + W.b * bz'
  · simp [ModularForm.AtkinLehnerDatum.mat, transl, Matrix.mul_apply, Fin.sum_univ_two, hR]
  · simp [ModularForm.AtkinLehnerDatum.mat, transl, Matrix.mul_apply, Fin.sum_univ_two, hR]

theorem alGL_eq_mapGL_transl_mul {M q : ℕ} [NeZero M] (W W' : ModularForm.AtkinLehnerDatum M q) :
    W'.alGL = Matrix.SpecialLinearGroup.mapGL ℝ (transl (W.a * W'.b - W'.a * W.b)) * W.alGL := by
  apply Units.ext
  rw [Units.val_mul, ModularForm.AtkinLehnerDatum.alGL_coe, ModularForm.AtkinLehnerDatum.alGL_coe,
    mat_eq_transl_mul W W', Matrix.map_mul]
  congr 1

end ALIndep

open ALIndep in
theorem solution
    (M : ℕ) [NeZero M] (q : ℕ) (H : Subgroup (ZMod M)ˣ) (k : ℤ)
    (W W' : ModularForm.AtkinLehnerDatum M q) (f : CuspForm (CohCarrier.GammaH M H) k) :
    ModularForm.alSlash W' k (⇑f) = ModularForm.alSlash W k (⇑f) := by
  rw [ModularForm.alSlash_def, ModularForm.alSlash_def, alGL_eq_mapGL_transl_mul W W', SlashAction.slash_mul]
  congr 1
  apply SlashInvariantForm.slash_action_eqn
  exact Subgroup.mem_map_of_mem _ (Gamma1_le_GammaH M H (transl_mem_Gamma1 M _))
