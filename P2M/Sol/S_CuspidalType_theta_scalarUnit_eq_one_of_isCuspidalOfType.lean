module
public import Definitions.Def_CuspidalType_IsCuspidalOfType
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
import Std.Time.DateTime.Timestamp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspidalType_theta_scalarUnit_eq_one_of_isCuspidalOfType

set_option autoImplicit false

open Polynomial CuspidalType

namespace CuStSmallRows

variable {q : ℕ} [Fact q.Prime] {K : Type*} [Field K]
variable {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
variable {V' : Type*} [AddCommGroup V'] [Module K V'] [FiniteDimensional K V']

private noncomputable def sUnit (q : ℕ) [Fact q.Prime] (c : (ZMod q)ˣ) : (GaloisField q 2)ˣ :=
  Units.map (algebraMap (ZMod q) (GaloisField q 2)).toMonoidHom c

private theorem torus_sUnit (c : (ZMod q)ˣ) : torus q (sUnit q c) = scalarElem q c := by
  apply Units.ext
  change LinearMap.toMatrix (quadBasis q) (quadBasis q)
      (Algebra.lmul (ZMod q) (GaloisField q 2) (algebraMap (ZMod q) (GaloisField q 2) (c : ZMod q))) =
    Matrix.scalar (Fin 2) (c : ZMod q)
  have hl : Algebra.lmul (ZMod q) (GaloisField q 2) (algebraMap (ZMod q) (GaloisField q 2) (c : ZMod q)) =
      (c : ZMod q) • LinearMap.id := by
    ext x
    simp
  rw [hl, map_smul, LinearMap.toMatrix_id]
  ext i j
  simp [Matrix.one_apply, Matrix.diagonal_apply]

private theorem scalarElem_smul' (c : (ZMod q)ˣ) (x : ProjLine q) : scalarElem q c • x = x := by
  induction x using Projectivization.ind with
  | h v hv =>
    change Matrix.GeneralLinearGroup.toLin (scalarElem q c) • Projectivization.mk (ZMod q) v hv = _
    rw [Projectivization.smul_mk, Projectivization.mk_eq_mk_iff']
    refine ⟨(c : ZMod q), ?_⟩
    change (c : ZMod q) • v = Matrix.toLin' (Matrix.scalar (Fin 2) (c : ZMod q)) v
    rw [Matrix.toLin'_apply]
    ext i
    fin_cases i <;> simp [dotProduct, Matrix.scalar_apply, Matrix.diagonal_apply]

private theorem ind_scalarElem' (c : (ZMod q)ˣ) : ind q K (scalarElem q c) = LinearMap.id := by
  apply Finsupp.lhom_ext
  intro x r
  rw [ind, Representation.ofMulActionFinsupp_single, scalarElem_smul']
  rfl

end CuStSmallRows

open CuStSmallRows in

theorem solution {q : ℕ} [Fact q.Prime] {K : Type*} [Field K]
    {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    {θ : (GaloisField q 2)ˣ →* Kˣ} {ρ : Representation K (GL2 q) V}
    (h : IsCuspidalOfType θ ρ) (c : (ZMod q)ˣ) :
    θ (Units.map (algebraMap (ZMod q) (GaloisField q 2)).toMonoidHom c) = 1 := by
  change θ (sUnit q c) = 1
  have hfield := h.torus_charpoly (sUnit q c)
  rw [torus_sUnit, h.central, ind_scalarElem', ← Module.End.one_eq_id, ← Module.End.one_eq_id,
    LinearMap.charpoly_one, LinearMap.charpoly_one, h.finrank_eq, finrank_ind] at hfield
  have hq : q + 1 = (q - 1) + 2 := by
    have := (Fact.out : q.Prime).one_lt
    omega
  rw [hq, pow_add] at hfield
  have hquad := mul_left_cancel₀ (pow_ne_zero (q - 1) (X_sub_C_ne_zero (1 : K))) (hfield)
  have hev := congrArg (Polynomial.eval (1 : K)) hquad
  simp only [eval_mul, eval_sub, eval_X, eval_C, eval_pow, eval_one] at hev
  have hor : (1 : K) - ((θ (sUnit q c) : Kˣ) : K) = 0 ∨ (1 : K) - (((θ (sUnit q c) : Kˣ) : K))⁻¹ = 0 := by
    simpa using hev
  have hval : ((θ (sUnit q c) : Kˣ) : K) = 1 := by
    rcases hor with h1 | h1
    · exact (sub_eq_zero.1 h1).symm
    · exact inv_eq_one.1 (sub_eq_zero.1 h1).symm
  exact Units.ext (by rw [Units.val_one]; exact hval)
