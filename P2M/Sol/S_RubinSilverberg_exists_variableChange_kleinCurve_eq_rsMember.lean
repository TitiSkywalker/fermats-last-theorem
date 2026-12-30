module
public import Definitions.Def_EllipticCurve_RubinSilverbergFamily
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
import Std.Time.DateTime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_RubinSilverberg_exists_variableChange_kleinCurve_eq_rsMember

open RubinSilverberg

namespace S05

theorem syz {R : Type*} [CommRing R] (u : R) : kleinT u ^ 2 - kleinH u ^ 3 = 1728 * kleinV u ^ 5 := by
  unfold kleinT kleinH kleinV; ring
theorem kleinH_div {K : Type*} [Field K] (n : K) {d : K} (hd : d ≠ 0) : kleinH (n / d) = kleinHHom n d / d ^ 20 := by
  unfold kleinH kleinHHom; field_simp
theorem kleinT_div {K : Type*} [Field K] (n : K) {d : K} (hd : d ≠ 0) : kleinT (n / d) = kleinTHom n d / d ^ 30 := by
  unfold kleinT kleinTHom; field_simp
theorem rel {K : Type*} [Field K] {a b u₀ : K} (hd : IsKleinDatum a b u₀) :
    27 * b ^ 2 * kleinH u₀ ^ 3 + 4 * a ^ 3 * kleinT u₀ ^ 2 = 0 := by
  linear_combination hd.1 + 4 * a ^ 3 * syz u₀
theorem kdH {K : Type*} [Field K] [CharZero K] {a b u₀ : K} (hd : IsKleinDatum a b u₀) (ha : a ≠ 0) : kleinH u₀ ≠ 0 := by
  intro hH
  have h1 : (6912 : K) * a ^ 3 * kleinV u₀ ^ 5 = 0 := by
    linear_combination hd.1 - (4 * a ^ 3 + 27 * b ^ 2) * kleinH u₀ ^ 2 * hH
  simp [ha, hd.2] at h1
theorem kdT {K : Type*} [Field K] [CharZero K] {a b u₀ : K} (hd : IsKleinDatum a b u₀) (hb : b ≠ 0) : kleinT u₀ ≠ 0 := by
  intro hT
  have h2 : (46656 : K) * b ^ 2 * kleinV u₀ ^ 5 = 0 := by
    linear_combination -hd.1 + (4 * a ^ 3 + 27 * b ^ 2) * (kleinT u₀ * hT - syz u₀)
  simp [hb, hd.2] at h2

end S05

theorem solution {K : Type*} [Field K] [CharZero K] {a b u₀ : K} (hd : IsKleinDatum a b u₀) (ha : a ≠ 0) (hb : b ≠ 0) (l t k : K) (hden : rsDen u₀ l t ≠ 0) (hk : k ^ 2 = -18 * (b / a) * kleinH u₀ / kleinT u₀) : ∃ C : WeierstrassCurve.VariableChange K, (↑C.u⁻¹ : K) = k * rsDen u₀ l t ^ 5 ∧ C.r = 0 ∧ C.s = 0 ∧ C.t = 0 ∧ C • kleinCurve (rsNum u₀ l t / rsDen u₀ l t) = rsMember a b u₀ l t := by
  have hH := S05.kdH hd ha
  have hT := S05.kdT hd hb
  have hrel := S05.rel hd
  have hk0 : k ≠ 0 := by
    intro h0
    rw [h0] at hk
    have : (-18 : K) * (b / a) * kleinH u₀ / kleinT u₀ = 0 := by rw [← hk]; ring
    simp [ha, hb, hH, hT] at this
  have hne : k * rsDen u₀ l t ^ 5 ≠ 0 := mul_ne_zero hk0 (pow_ne_zero _ hden)
  refine ⟨⟨(Units.mk0 _ hne)⁻¹, 0, 0, 0⟩, ?_, rfl, rfl, rfl, ?_⟩
  · simp
  · have hu : (↑(⟨(Units.mk0 _ hne)⁻¹, 0, 0, 0⟩ : WeierstrassCurve.VariableChange K).u⁻¹ : K)
        = k * rsDen u₀ l t ^ 5 := by simp
    ext
    · simp [WeierstrassCurve.variableChange_a₁, kleinCurve, rsMember]
    · simp [WeierstrassCurve.variableChange_a₂, kleinCurve, rsMember]
    · simp [WeierstrassCurve.variableChange_a₃, kleinCurve, rsMember]
    · rw [WeierstrassCurve.variableChange_a₄, hu]
      simp only [kleinCurve, rsMember, rsFamilyA, mul_zero, sub_zero, add_zero,
        zero_pow two_ne_zero]
      rw [S05.kleinH_div _ hden, show (k * rsDen u₀ l t ^ 5) ^ 4 = (k ^ 2) ^ 2 * rsDen u₀ l t ^ 20 by ring,
        hk]
      field_simp
      linear_combination (-12 * kleinHHom (rsNum u₀ l t) (rsDen u₀ l t)) * hrel
    · rw [WeierstrassCurve.variableChange_a₆, hu]
      simp only [kleinCurve, rsMember, rsFamilyB, mul_zero, zero_mul, sub_zero, add_zero,
        zero_pow three_ne_zero]
      rw [S05.kleinT_div _ hden, show (k * rsDen u₀ l t ^ 5) ^ 6 = (k ^ 2) ^ 3 * rsDen u₀ l t ^ 30 by ring,
        hk]
      field_simp
      linear_combination (-216 * kleinTHom (rsNum u₀ l t) (rsDen u₀ l t)) * hrel
