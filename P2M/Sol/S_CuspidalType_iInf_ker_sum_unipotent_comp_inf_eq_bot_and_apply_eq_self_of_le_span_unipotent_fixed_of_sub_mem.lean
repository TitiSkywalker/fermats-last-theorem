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
namespace P2MW.S_CuspidalType_iInf_ker_sum_unipotent_comp_inf_eq_bot_and_apply_eq_self_of_le_span_unipotent_fixed_of_sub_mem

set_option autoImplicit false

private theorem w5c_mem_iff {q : ℕ} [Fact q.Prime] {K : Type} [Field K] {V : Type} [AddCommGroup V]
    [Module K V] (ρ : Representation K (CuspidalType.GL2 q) V) (x : V) :
    x ∈ (⨅ g : CuspidalType.GL2 q,
        LinearMap.ker (∑ t : ZMod q, ρ (CuspidalType.unipotent q t) ∘ₗ ρ g)) ↔
      ∀ g : CuspidalType.GL2 q, ∑ t : ZMod q, ρ (CuspidalType.unipotent q t) (ρ g x) = 0 := by
  simp only [Submodule.mem_iInf, LinearMap.mem_ker, LinearMap.sum_apply, LinearMap.comp_apply]

private theorem w5c_inf_span_eq_bot {q : ℕ} [Fact q.Prime] {K : Type} [Field K] [CharZero K] {V : Type}
    [AddCommGroup V] [Module K V] (ρ : Representation K (CuspidalType.GL2 q) V) (C : Submodule K V)
    (hC : ∀ x : V, x ∈ C ↔
      ∀ g : CuspidalType.GL2 q, ∑ t : ZMod q, ρ (CuspidalType.unipotent q t) (ρ g x) = 0) :
    C ⊓ Submodule.span K {x : V | ∃ (g : CuspidalType.GL2 q) (v : V),
      (∀ t : ZMod q, ρ (CuspidalType.unipotent q t) v = v) ∧ ρ g v = x} = ⊥ := by
  haveI : Nonempty (CuspidalType.GL2 q) := ⟨1⟩
  haveI : Nonempty (ZMod q) := ⟨0⟩
  have hcard : (Fintype.card (CuspidalType.GL2 q) : K) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  have hq : (Fintype.card (ZMod q) : K) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero

  have hstab : ∀ (h : CuspidalType.GL2 q), ∀ x ∈ C, ρ h x ∈ C := by
    intro h x hx
    rw [hC] at hx ⊢
    intro g
    have key : ρ g (ρ h x) = ρ (g * h) x := by rw [map_mul, Module.End.mul_apply]
    rw [key]
    exact hx (g * h)

  have hcomm : ∀ (L : V →ₗ[K] V), (∀ (g : CuspidalType.GL2 q) (y : V), L (ρ g y) = ρ g (L y)) →
      ∀ y : V, ∑ t : ZMod q, ρ (CuspidalType.unipotent q t) (L y) =
        L (∑ t : ZMod q, ρ (CuspidalType.unipotent q t) y) := by
    intro L hL y
    rw [map_sum]
    exact Finset.sum_congr rfl fun t _ => (hL _ y).symm

  obtain ⟨π, hπC, hπid⟩ : ∃ π : V →ₗ[K] V, (∀ v, π v ∈ C) ∧ ∀ x ∈ C, π x = x := by
    obtain ⟨ℓ, hℓ⟩ := LinearMap.exists_leftInverse_of_injective C.subtype (Submodule.ker_subtype C)
    refine ⟨C.subtype ∘ₗ ℓ, fun v => (ℓ v).2, fun x hx => ?_⟩
    have h1 : ℓ x = ⟨x, hx⟩ := by
      have h0 := LinearMap.congr_fun hℓ ⟨x, hx⟩
      rwa [LinearMap.comp_apply, LinearMap.id_apply, Submodule.subtype_apply] at h0
    exact congrArg Subtype.val h1

  obtain ⟨P, hP⟩ : ∃ P : V →ₗ[K] V, ∀ v, P v = ∑ g : CuspidalType.GL2 q, ρ g (π (ρ g⁻¹ v)) :=
    ⟨∑ g : CuspidalType.GL2 q, ρ g ∘ₗ π ∘ₗ ρ g⁻¹, fun v => by
      simp only [LinearMap.sum_apply, LinearMap.comp_apply]⟩
  have hPcomm : ∀ (h : CuspidalType.GL2 q) (v : V), P (ρ h v) = ρ h (P v) := by
    intro h v
    have hsum : ∑ g : CuspidalType.GL2 q, ρ h (ρ g (π (ρ g⁻¹ v))) =
        ∑ g : CuspidalType.GL2 q, ρ g (π (ρ g⁻¹ (ρ h v))) := by
      refine Fintype.sum_bijective (fun g => h * g) (Group.mulLeft_bijective h) _ _ fun g => ?_
      show ρ h (ρ g (π (ρ g⁻¹ v))) = ρ (h * g) (π (ρ (h * g)⁻¹ (ρ h v)))
      have e1 : ρ (h * g)⁻¹ (ρ h v) = ρ g⁻¹ v := by
        rw [← Module.End.mul_apply, ← map_mul, mul_inv_rev, inv_mul_cancel_right]
      have e2 : ρ (h * g) (π (ρ g⁻¹ v)) = ρ h (ρ g (π (ρ g⁻¹ v))) := by
        rw [map_mul, Module.End.mul_apply]
      rw [e1, e2]
    rw [hP, hP, map_sum]
    exact hsum.symm
  have hPC : ∀ v : V, P v ∈ C := by
    intro v
    rw [hP]
    exact Submodule.sum_mem _ fun g _ => hstab g _ (hπC _)
  have hPid : ∀ x ∈ C, P x = (Fintype.card (CuspidalType.GL2 q) : K) • x := by
    intro x hx
    have e : ∀ g : CuspidalType.GL2 q, ρ g (π (ρ g⁻¹ x)) = x := by
      intro g
      rw [hπid _ (hstab g⁻¹ x hx), ← Module.End.mul_apply, ← map_mul, mul_inv_cancel, map_one,
        Module.End.one_apply]
    rw [hP, Finset.sum_congr rfl fun g _ => e g, Finset.sum_const, Finset.card_univ,
      Nat.cast_smul_eq_nsmul]

  have hPfix : ∀ v : V, (∀ t : ZMod q, ρ (CuspidalType.unipotent q t) v = v) → P v = 0 := by
    intro v hv
    have h1 : ∑ t : ZMod q, ρ (CuspidalType.unipotent q t) v = (Fintype.card (ZMod q) : K) • v := by
      rw [Finset.sum_congr rfl fun t _ => hv t, Finset.sum_const, Finset.card_univ,
        Nat.cast_smul_eq_nsmul]
    have h2 : ∑ t : ZMod q, ρ (CuspidalType.unipotent q t) (P v) = 0 := by
      have h3 := (hC (P v)).mp (hPC v) 1
      rwa [map_one, Module.End.one_apply] at h3
    rw [hcomm P hPcomm v, h1, map_smul] at h2
    exact (eq_zero_or_eq_zero_of_smul_eq_zero h2).resolve_left hq
  have hW : Submodule.span K {x : V | ∃ (g : CuspidalType.GL2 q) (v : V),
      (∀ t : ZMod q, ρ (CuspidalType.unipotent q t) v = v) ∧ ρ g v = x} ≤ LinearMap.ker P := by
    rw [Submodule.span_le]
    rintro x ⟨g, v, hv, rfl⟩
    rw [SetLike.mem_coe, LinearMap.mem_ker, hPcomm, hPfix v hv, map_zero]

  rw [Submodule.eq_bot_iff]
  intro x hx
  rw [Submodule.mem_inf] at hx
  have h1 : P x = 0 := LinearMap.mem_ker.mp (hW hx.2)
  rw [hPid x hx.1] at h1
  exact (eq_zero_or_eq_zero_of_smul_eq_zero h1).resolve_left hcard

theorem
    solution
    (q : ℕ) [Fact q.Prime] (K : Type) [Field K] [CharZero K] (V : Type) [AddCommGroup V] [Module K V]
    (ρ : Representation K (CuspidalType.GL2 q) V) (τ : V →ₗ[K] V)
    (hτ : ∀ g : CuspidalType.GL2 q, τ ∘ₗ ρ g = ρ g ∘ₗ τ)
    (T : Submodule K V)
    (hT : T ≤ Submodule.span K {x : V | ∃ (g : CuspidalType.GL2 q) (v : V),
      (∀ t : ZMod q, ρ (CuspidalType.unipotent q t) v = v) ∧ ρ g v = x})
    (hτT : ∀ v : V, τ v - v ∈ T) :
    (⨅ g : CuspidalType.GL2 q,
        LinearMap.ker (∑ t : ZMod q, ρ (CuspidalType.unipotent q t) ∘ₗ ρ g)) ⊓ T = ⊥ ∧
      ∀ v ∈ ⨅ g : CuspidalType.GL2 q,
        LinearMap.ker (∑ t : ZMod q, ρ (CuspidalType.unipotent q t) ∘ₗ ρ g), τ v = v := by
  have hmem := w5c_mem_iff ρ
  have hcore := w5c_inf_span_eq_bot ρ _ hmem
  have hbot : (⨅ g : CuspidalType.GL2 q,
      LinearMap.ker (∑ t : ZMod q, ρ (CuspidalType.unipotent q t) ∘ₗ ρ g)) ⊓ T = ⊥ :=
    le_antisymm (le_trans (inf_le_inf_left _ hT) hcore.le) bot_le
  refine ⟨hbot, fun v hv => ?_⟩

  have hτC : τ v ∈ ⨅ g : CuspidalType.GL2 q,
      LinearMap.ker (∑ t : ZMod q, ρ (CuspidalType.unipotent q t) ∘ₗ ρ g) := by
    rw [hmem] at hv ⊢
    intro g
    have e1 : ρ g (τ v) = τ (ρ g v) := (LinearMap.congr_fun (hτ g) v).symm
    have e2 : ∑ t : ZMod q, ρ (CuspidalType.unipotent q t) (τ (ρ g v)) =
        τ (∑ t : ZMod q, ρ (CuspidalType.unipotent q t) (ρ g v)) := by
      rw [map_sum]
      exact Finset.sum_congr rfl fun t _ =>
        (LinearMap.congr_fun (hτ (CuspidalType.unipotent q t)) (ρ g v)).symm
    rw [e1, e2, hv g, map_zero]
  have hsub : τ v - v ∈ (⨅ g : CuspidalType.GL2 q,
      LinearMap.ker (∑ t : ZMod q, ρ (CuspidalType.unipotent q t) ∘ₗ ρ g)) ⊓ T :=
    Submodule.mem_inf.mpr ⟨Submodule.sub_mem _ hτC hv, hτT v⟩
  rw [hbot, Submodule.mem_bot, sub_eq_zero] at hsub
  exact hsub
