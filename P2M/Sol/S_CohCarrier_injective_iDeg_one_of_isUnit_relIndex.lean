module
public import Definitions.Def_CohCarrier_Level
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
namespace P2MW.S_CohCarrier_injective_iDeg_one_of_isUnit_relIndex

set_option autoImplicit false
set_option maxHeartbeats 1600000

open CongruenceSubgroup

namespace Ws23D3b

open CongruenceSubgroup CohCarrier
open scoped MatrixGroups

variable (M : ℕ) [NeZero M] (H H' : Subgroup (ZMod M)ˣ)

theorem coe_iotaDeg_one (h : LevelLE M M H' H 1) (γ : ↥(GammaH M H)) :
    ((iotaDeg M M H' H 1 h γ : ↥(GammaH M H')) : SL(2, ℤ)) = (γ : SL(2, ℤ)) := by
  show conjLowerMat 1 (γ : SL(2, ℤ)) (h.dvd_entry γ) = _
  apply Matrix.SpecialLinearGroup.ext
  intro i j
  fin_cases i <;> fin_cases j <;> simp [conjLowerMat]

theorem pow_relIndex_mem (δ : ↥(GammaH M H')) :
    ((δ ^ H.relIndex H' : ↥(GammaH M H')) : SL(2, ℤ)) ∈ GammaH M H := by
  obtain ⟨hδ0, hδH'⟩ := mem_GammaH_iff.mp δ.2
  rw [Subgroup.coe_pow, mem_GammaH_iff]
  refine ⟨Subgroup.pow_mem _ hδ0 _, ?_⟩

  set u : (ZMod M)ˣ := gamma0Units M ⟨(δ : SL(2, ℤ)), hδ0⟩ with hu
  have hu' : u ∈ H' := hδH'
  have hpow : (⟨u, hu'⟩ : ↥H') ^ (H.subgroupOf H').index ∈ H.subgroupOf H' :=
    Subgroup.pow_index_mem (H.subgroupOf H') ⟨u, hu'⟩
  rw [Subgroup.mem_subgroupOf, SubgroupClass.coe_pow] at hpow
  have e : gamma0Units M ⟨((⟨(δ : SL(2, ℤ)), hδ0⟩ : Gamma0 M) ^ H.relIndex H' : Gamma0 M), Subgroup.pow_mem _ hδ0 _⟩
      = u ^ H.relIndex H' := by
    rw [← map_pow]
  convert hpow using 1
  exact e

variable (R : Type) [CommRing R] (A : Type) [AddCommGroup A] [Module R A]

theorem main (h : LevelLE M M H' H 1) (hunit : IsUnit ((H.relIndex H' : ℕ) : R)) :
    Function.Injective (iDeg' M M H' H 1 A h) := by
  rw [injective_iff_map_eq_zero]
  intro φ hφ
  refine AddMonoidHom.ext fun x => ?_
  obtain ⟨δ, rfl⟩ := Additive.ofMul.surjective x

  have hvan : ∀ (γ : ↥(GammaH M H')) (hγ : (γ : SL(2, ℤ)) ∈ GammaH M H), φ (Additive.ofMul γ) = 0 := by
    intro γ hγ
    have h1 := DFunLike.congr_fun hφ (Additive.ofMul (⟨(γ : SL(2, ℤ)), hγ⟩ : ↥(GammaH M H)))
    rw [AddMonoidHom.zero_apply] at h1
    have h2 : (iotaDeg M M H' H 1 h ⟨(γ : SL(2, ℤ)), hγ⟩ : ↥(GammaH M H')) = γ :=
      Subtype.ext (coe_iotaDeg_one M H H' h ⟨(γ : SL(2, ℤ)), hγ⟩)
    rw [← h2]
    exact h1

  set m : ℕ := H.relIndex H' with hm
  have hmul : m • φ (Additive.ofMul δ) = 0 := by
    rw [← map_nsmul, ← ofMul_pow]
    exact hvan (δ ^ m) (pow_relIndex_mem M H H' δ)
  obtain ⟨w, hw⟩ := hunit
  rw [AddMonoidHom.zero_apply]
  calc φ (Additive.ofMul δ) = ((w⁻¹ : Rˣ) : R) • ((w : R) • φ (Additive.ofMul δ)) := by
        rw [smul_smul, Units.inv_mul, one_smul]
    _ = 0 := by rw [hw, Nat.cast_smul_eq_nsmul, hmul, smul_zero]

end Ws23D3b

open CongruenceSubgroup in
theorem solution
    (M : ℕ) [NeZero M] (H H' : Subgroup (ZMod M)ˣ)
    (R : Type) [CommRing R] (A : Type) [AddCommGroup A] [Module R A]
    (h : CohCarrier.LevelLE M M H' H 1)
    (hunit : IsUnit ((H.relIndex H' : ℕ) : R)) :
    Function.Injective (CohCarrier.iDeg' M M H' H 1 A h) :=
  Ws23D3b.main M H H' R A h hunit
