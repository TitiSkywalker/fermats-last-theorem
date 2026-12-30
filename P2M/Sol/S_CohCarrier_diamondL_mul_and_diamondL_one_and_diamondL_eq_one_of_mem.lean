module
public import Definitions.Def_CohCarrier_Inst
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
namespace P2MW.S_CohCarrier_diamondL_mul_and_diamondL_one_and_diamondL_eq_one_of_mem

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace DiamondActionSol

open CongruenceSubgroup
open scoped MatrixGroups

variable (M : ℕ) (H : Subgroup (ZMod M)ˣ) (A : Type) [AddCommGroup A]

theorem diamondRaw_apply (σ : Gamma0 M) (φ : CohCarrier.H1 M H A)
    (a : Additive ↥(CohCarrier.GammaH M H)) :
    CohCarrier.diamondRaw M H A σ φ a =
      φ (Additive.ofMul (CohCarrier.conjHom M H σ (Additive.toMul a))) := rfl

theorem diamondRaw_mul (σ τ : Gamma0 M) (φ : CohCarrier.H1 M H A) :
    CohCarrier.diamondRaw M H A (σ * τ) φ =
      CohCarrier.diamondRaw M H A τ (CohCarrier.diamondRaw M H A σ φ) := by
  refine AddMonoidHom.ext fun a => ?_
  simp only [diamondRaw_apply, toMul_ofMul]
  congr 2
  apply Subtype.ext
  simp only [CohCarrier.conjHom, MonoidHom.coe_mk, OneHom.coe_mk, Subgroup.coe_mul]
  group

theorem diamondRaw_one (φ : CohCarrier.H1 M H A) : CohCarrier.diamondRaw M H A 1 φ = φ := by
  refine AddMonoidHom.ext fun a => ?_
  rw [diamondRaw_apply]
  congr 1
  have : CohCarrier.conjHom M H 1 (Additive.toMul a) = Additive.toMul a := by
    apply Subtype.ext
    simp [CohCarrier.conjHom]
  rw [this, ofMul_toMul]

theorem diamondRaw_eq_self_of_mem (σ : Gamma0 M) (hσ : (σ : SL(2, ℤ)) ∈ CohCarrier.GammaH M H)
    (φ : CohCarrier.H1 M H A) : CohCarrier.diamondRaw M H A σ φ = φ := by
  set κ : ↥(CohCarrier.GammaH M H) := ⟨(σ : SL(2, ℤ)), hσ⟩ with hκ
  refine AddMonoidHom.ext fun a => ?_
  rw [diamondRaw_apply]
  have hconj : CohCarrier.conjHom M H σ (Additive.toMul a) = κ * Additive.toMul a * κ⁻¹ := by
    apply Subtype.ext
    simp [CohCarrier.conjHom, hκ]
  rw [hconj, ofMul_mul, ofMul_mul, ofMul_inv, map_add, map_add, map_neg, ofMul_toMul]
  abel

variable [NeZero M] (𝒪 : Type) [CommRing 𝒪]

theorem diamondL_mul (u v : (ZMod M)ˣ) (φ : CohCarrier.H1 M H 𝒪) :
    CohCarrier.diamondL M H 𝒪 (u * v) φ =
      CohCarrier.diamondL M H 𝒪 u (CohCarrier.diamondL M H 𝒪 v φ) := by
  obtain ⟨σ, hσ⟩ := CohCarrier.gamma0Units_surjective M u
  obtain ⟨τ, hτ⟩ := CohCarrier.gamma0Units_surjective M v
  have hlift : CohCarrier.gamma0Units M (τ * σ) = u * v := by rw [map_mul, hσ, hτ, mul_comm]
  rw [CohCarrier.diamondL_eq_diamondRaw M H 𝒪 (u * v) (τ * σ) hlift, diamondRaw_mul,
    CohCarrier.diamondL_eq_diamondRaw M H 𝒪 v τ hτ, CohCarrier.diamondL_eq_diamondRaw M H 𝒪 u σ hσ]

theorem diamondL_one (φ : CohCarrier.H1 M H 𝒪) : CohCarrier.diamondL M H 𝒪 1 φ = φ := by
  rw [CohCarrier.diamondL_eq_diamondRaw M H 𝒪 1 1 (map_one _), diamondRaw_one]

theorem diamondL_eq_self_of_mem (u : (ZMod M)ˣ) (hu : u ∈ H) (φ : CohCarrier.H1 M H 𝒪) :
    CohCarrier.diamondL M H 𝒪 u φ = φ := by
  obtain ⟨σ, hσ⟩ := CohCarrier.gamma0Units_surjective M u
  rw [CohCarrier.diamondL_eq_diamondRaw M H 𝒪 u σ hσ]
  refine diamondRaw_eq_self_of_mem M H 𝒪 σ ?_ φ
  rw [CohCarrier.mem_GammaH_iff]
  exact ⟨σ.2, by rw [Subtype.coe_eta, hσ]; exact hu⟩

end DiamondActionSol

open DiamondActionSol in
theorem solution
    (M : ℕ) [NeZero M] (H : Subgroup (ZMod M)ˣ) (𝒪 : Type) [CommRing 𝒪] :
    (∀ u v : (ZMod M)ˣ, CohCarrier.diamondL M H 𝒪 (u * v) =
        CohCarrier.diamondL M H 𝒪 u * CohCarrier.diamondL M H 𝒪 v) ∧
    CohCarrier.diamondL M H 𝒪 1 = 1 ∧
    (∀ u ∈ H, CohCarrier.diamondL M H 𝒪 u = 1) :=
  ⟨fun u v => LinearMap.ext fun φ => diamondL_mul M H 𝒪 u v φ,
    LinearMap.ext fun φ => diamondL_one M H 𝒪 φ,
    fun u hu => LinearMap.ext fun φ => diamondL_eq_self_of_mem M H 𝒪 u hu φ⟩
