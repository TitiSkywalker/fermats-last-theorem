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
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspidalType_IsCuspidalOfType_baseChange

set_option autoImplicit false

open scoped TensorProduct

open CuspidalType
open scoped CuspidalType

private theorem charpoly_ind_map {q : ℕ} [Fact q.Prime] (K : Type*) [Field K] (K' : Type*) [Field K'] [Algebra K K']
    (g : GL2 q) : (ind q K' g).charpoly = (ind q K g).charpoly.map (algebraMap K K') := by
  classical
  haveI : Fintype (ProjLine q) := Fintype.ofFinite _
  rw [← LinearMap.charpoly_toMatrix (ind q K' g) Finsupp.basisSingleOne,
    ← LinearMap.charpoly_toMatrix (ind q K g) Finsupp.basisSingleOne, ← Matrix.charpoly_map]
  congr 1
  ext i j
  simp [LinearMap.toMatrix_apply, Finsupp.single_apply]

private theorem eq_zero_of_forall_baseChange_eq_zero {K : Type*} [Field K] {V : Type*} [AddCommGroup V] [Module K V]
    {ι : Type*} [Fintype ι] (f : ι → Module.End K V) (hf : ∀ v : V, (∀ t, f t v = 0) → v = 0) (K' : Type*) [Field K']
    [Algebra K K'] (x : K' ⊗[K] V) (hx : ∀ t, (f t).baseChange K' x = 0) : x = 0 := by
  classical
  let Φ : V →ₗ[K] (ι → V) := LinearMap.pi f
  have hΦ : LinearMap.ker Φ = ⊥ := by
    rw [LinearMap.ker_eq_bot']
    intro v hv
    exact hf v fun t => by simpa [Φ] using congrFun hv t
  obtain ⟨ψ, hψ⟩ := LinearMap.exists_leftInverse_of_injective Φ hΦ
  have hid : ∀ v : V, ∑ t, ψ (LinearMap.single K (fun _ : ι => V) t (f t v)) = v := by
    intro v
    rw [← map_sum]
    have h1 : (∑ t, LinearMap.single K (fun _ : ι => V) t (f t v)) = Φ v := by
      ext s
      simp [Φ, Finset.sum_apply, Pi.single_apply]
    rw [h1]
    exact LinearMap.congr_fun hψ v
  have hall : ∀ y : K' ⊗[K] V,
      ∑ t, (ψ ∘ₗ LinearMap.single K (fun _ : ι => V) t).baseChange K' ((f t).baseChange K' y) = y := by
    intro y
    induction y using TensorProduct.induction_on with
    | zero => simp
    | tmul a v =>
      simp only [LinearMap.baseChange_tmul, LinearMap.comp_apply, ← TensorProduct.tmul_sum, hid]
    | add y z hy hz =>
      simp only [map_add, Finset.sum_add_distrib, hy, hz]
  rw [← hall x]
  simp [hx]

open CuspidalType in
theorem solution
    {q : ℕ} [Fact q.Prime] {K : Type*} [Field K] {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    {θ : (GaloisField q 2)ˣ →* Kˣ} {σ : Representation K (GL2 q) V} (h : IsCuspidalOfType θ σ)
    (K' : Type*) [Field K'] [Algebra K K'] :
    IsCuspidalOfType ((Units.map (algebraMap K K').toMonoidHom).comp θ)
      ((Module.End.baseChangeHom K K' V : Module.End K V →* Module.End K' (K' ⊗[K] V)).comp σ) := by
  have hρ' : ∀ g : GL2 q,
      ((Module.End.baseChangeHom K K' V : Module.End K V →* Module.End K' (K' ⊗[K] V)).comp σ) g =
        (σ g).baseChange K' := fun _ => rfl
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [Module.finrank_baseChange, h.finrank_eq]
  · intro v hv
    refine eq_zero_of_forall_baseChange_eq_zero (fun t : ZMod q => σ (unipotent q t) - LinearMap.id) ?_ K' v ?_
    · intro w hw
      refine h.cuspidal w fun t => ?_
      have hwt := hw t
      rwa [LinearMap.sub_apply, LinearMap.id_apply, sub_eq_zero] at hwt
    · intro t
      rw [LinearMap.baseChange_sub, LinearMap.baseChange_id, LinearMap.sub_apply, LinearMap.id_apply, sub_eq_zero]
      exact hv t
  · intro c
    rw [hρ', h.central c, LinearMap.baseChange_id]
  · intro α
    rw [hρ', LinearMap.charpoly_baseChange, charpoly_ind_map K K', ← h.torus_charpoly α, Polynomial.map_mul,
      Polynomial.map_mul, Polynomial.map_sub, Polynomial.map_sub, Polynomial.map_X, Polynomial.map_C,
      Polynomial.map_C]
    simp [MonoidHom.coe_coe]
