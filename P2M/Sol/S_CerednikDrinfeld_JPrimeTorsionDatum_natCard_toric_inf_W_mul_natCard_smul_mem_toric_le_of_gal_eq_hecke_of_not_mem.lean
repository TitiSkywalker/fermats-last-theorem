import Definitions.Def_CerednikDrinfeld_JPrimeTorsionDatum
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
namespace P2MW.S_CerednikDrinfeld_JPrimeTorsionDatum_natCard_toric_inf_W_mul_natCard_smul_mem_toric_le_of_gal_eq_hecke_of_not_mem

set_option autoImplicit false
open ModularCurve CerednikDrinfeld

theorem solution
    {p : ℕ} {E V : Type} [Fintype E] [Fintype V] [DecidableEq V]
    {A : ValuationSubring (AlgebraicClosure ℚ)}
    (Dm : JPrimeTorsionDatum p E V A)
    (q' : ℕ) (hq' : q'.Prime)
    (𝔪 : Ideal HeckeAlg) [𝔪.IsMaximal]
    (htoric : ∀ (x : HeckeAlg) (t : Dm.T), t ∈ Dm.toric → Dm.hecke x t ∈ Dm.toric)
    (φ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
    (hφsub : ∀ t : Dm.T, t ∈ Dm.toric →
      Dm.gal φ t = Dm.hecke ((q' : HeckeAlg) * heckeGen ⟨q', hq'⟩) t)
    (hφquot : ∀ t : Dm.T, Dm.gal φ t - Dm.hecke (heckeGen ⟨q', hq'⟩) t ∈ Dm.toric)
    (hincong : ((q' : HeckeAlg) - 1) * heckeGen ⟨q', hq'⟩ ∉ 𝔪) :
    Nat.card ↥(Dm.toric ⊓ Dm.W 𝔪) *
        Nat.card {t : Dm.T // ∀ x ∈ 𝔪, Dm.hecke x t ∈ Dm.toric} ≤
      Nat.card ↥(Dm.W 𝔪) * Nat.card ↥Dm.toric := by
  classical

  obtain ⟨v, m, hm, hvm⟩ := Ideal.IsMaximal.exists_inv ‹𝔪.IsMaximal› hincong

  have memW : ∀ t : Dm.T, t ∈ Dm.W 𝔪 ↔ ∀ x ∈ 𝔪, Dm.hecke x t = 0 := by
    intro t
    simp [JPrimeTorsionDatum.W, AddSubgroup.mem_iInf, AddMonoidHom.mem_ker]

  have hcomm : ∀ (x : HeckeAlg) (t : Dm.T),
      Dm.gal φ (Dm.hecke x t) = Dm.hecke x (Dm.gal φ t) := fun x t => Dm.comm φ x t
  have hhc : ∀ (x y : HeckeAlg) (t : Dm.T),
      Dm.hecke x (Dm.hecke y t) = Dm.hecke y (Dm.hecke x t) := by
    intro x y t
    rw [← Module.End.mul_apply, ← map_mul, mul_comm, map_mul, Module.End.mul_apply]
  have hinv : ∀ t : Dm.T,
      Dm.hecke v (Dm.hecke (((q' : HeckeAlg) - 1) * heckeGen ⟨q', hq'⟩) t) + Dm.hecke m t = t := by
    intro t
    have h := congrArg (fun f : Module.End ℤ Dm.T => f t) (congrArg Dm.hecke hvm)
    simpa [map_add, map_mul, Module.End.mul_apply] using h

  set b : Dm.T → Dm.T := fun t => Dm.gal φ t - Dm.hecke (heckeGen ⟨q', hq'⟩) t with hbdef
  set a : Dm.T → Dm.T := fun t => Dm.gal φ t - Dm.hecke ((q' : HeckeAlg) * heckeGen ⟨q', hq'⟩) t
    with hadef
  have hb : ∀ t, b t ∈ Dm.toric := fun t => hφquot t
  have ha : ∀ t ∈ Dm.toric, a t = 0 := fun t ht => sub_eq_zero.mpr (hφsub t ht)
  have hba : ∀ t, b t - a t = Dm.hecke (((q' : HeckeAlg) - 1) * heckeGen ⟨q', hq'⟩) t := by
    intro t
    simp only [hadef, hbdef, sub_mul, one_mul, map_sub, LinearMap.sub_apply]
    abel
  have hb_sub : ∀ s t, b (s - t) = b s - b t := by
    intro s t; simp only [hbdef, map_sub]; abel
  have ha_sub : ∀ s t, a (s - t) = a s - a t := by
    intro s t; simp only [hadef, map_sub]; abel
  have ha_hecke : ∀ (x : HeckeAlg) (t : Dm.T), a (Dm.hecke x t) = Dm.hecke x (a t) := by
    intro x t
    simp only [hadef, map_sub, hcomm x t, hhc ((q' : HeckeAlg) * heckeGen ⟨q', hq'⟩) x t]
  have hab : ∀ t, b (a t) = a (b t) := by
    intro t
    simp only [hadef, hbdef, map_sub, hcomm, hhc ((q' : HeckeAlg) * heckeGen ⟨q', hq'⟩) (heckeGen ⟨q', hq'⟩)]
    abel

  have hzero : ∀ t : Dm.T, t ∈ Dm.toric → t ∈ Dm.W 𝔪 → b t = 0 → t = 0 := by
    intro t ht hW hbt
    have h1 : Dm.hecke (((q' : HeckeAlg) - 1) * heckeGen ⟨q', hq'⟩) t = 0 := by
      rw [← hba t, hbt, ha t ht, sub_zero]
    have h2 := hinv t
    rw [h1, map_zero, (memW t).mp hW m hm, zero_add] at h2
    exact h2.symm

  let K := {k : Dm.T // k ∈ Dm.W 𝔪 ∧ b k = 0}

  let f₁ : ↥(Dm.toric ⊓ Dm.W 𝔪) × K → ↥(Dm.W 𝔪) := fun sk =>
    ⟨(sk.1 : Dm.T) + (sk.2 : Dm.T), AddSubgroup.add_mem _ (AddSubgroup.mem_inf.mp sk.1.2).2 sk.2.2.1⟩
  have hf₁ : Function.Injective f₁ := by
    rintro ⟨⟨s, hs⟩, ⟨k, hkW, hkb⟩⟩ ⟨⟨s', hs'⟩, ⟨k', hk'W, hk'b⟩⟩ h
    have hsum : s + k = s' + k' := congrArg Subtype.val h
    obtain ⟨hsT, hsW⟩ := AddSubgroup.mem_inf.mp hs
    obtain ⟨hs'T, hs'W⟩ := AddSubgroup.mem_inf.mp hs'
    have hx : s - s' = k' - k := by
      rw [sub_eq_sub_iff_add_eq_add]; exact hsum.trans (add_comm _ _)
    have hxT : s - s' ∈ Dm.toric := Dm.toric.sub_mem hsT hs'T
    have hxW : s - s' ∈ Dm.W 𝔪 := (Dm.W 𝔪).sub_mem hsW hs'W
    have hxb : b (s - s') = 0 := by rw [hx, hb_sub, hk'b, hkb, sub_zero]
    have hss' : s = s' := sub_eq_zero.mp (hzero _ hxT hxW hxb)
    subst hss'
    have hkk' : k = k' := add_left_cancel hsum
    subst hkk'
    rfl

  let P := {t : Dm.T // ∀ x ∈ 𝔪, Dm.hecke x t ∈ Dm.toric}
  have haK : ∀ t : P, a (t : Dm.T) ∈ Dm.W 𝔪 ∧ b (a (t : Dm.T)) = 0 := by
    rintro ⟨t, ht⟩
    refine ⟨(memW _).mpr fun x hx => ?_, ?_⟩
    · rw [← ha_hecke]; exact ha _ (ht x hx)
    · rw [hab]; exact ha _ (hb t)
  have hfst : ∀ t : P, Dm.hecke v (b (t : Dm.T)) + Dm.hecke m (t : Dm.T) ∈ Dm.toric := by
    rintro ⟨t, ht⟩
    exact Dm.toric.add_mem (htoric v _ (hb t)) (ht m hm)
  let f₂ : P → ↥Dm.toric × K := fun t =>
    (⟨Dm.hecke v (b (t : Dm.T)) + Dm.hecke m (t : Dm.T), hfst t⟩, ⟨a (t : Dm.T), haK t⟩)
  have hrec : ∀ t : P,
      (t : Dm.T) = (Dm.hecke v (b (t : Dm.T)) + Dm.hecke m (t : Dm.T)) - Dm.hecke v (a (t : Dm.T)) := by
    intro t
    have h := hinv (t : Dm.T)
    rw [← hba, map_sub] at h
    rw [add_sub_right_comm, h]
  have hf₂ : Function.Injective f₂ := by
    intro t t' h
    have h1 : Dm.hecke v (b (t : Dm.T)) + Dm.hecke m (t : Dm.T)
        = Dm.hecke v (b (t' : Dm.T)) + Dm.hecke m (t' : Dm.T) :=
      congrArg Subtype.val (congrArg Prod.fst h)
    have h2 : a (t : Dm.T) = a (t' : Dm.T) := congrArg Subtype.val (congrArg Prod.snd h)
    apply Subtype.ext
    rw [hrec t, hrec t', h1, h2]

  have h₁ : Nat.card ↥(Dm.toric ⊓ Dm.W 𝔪) * Nat.card K ≤ Nat.card ↥(Dm.W 𝔪) := by
    rw [← Nat.card_prod]; exact Nat.card_le_card_of_injective f₁ hf₁
  have h₂ : Nat.card P ≤ Nat.card ↥Dm.toric * Nat.card K := by
    rw [← Nat.card_prod]; exact Nat.card_le_card_of_injective f₂ hf₂
  calc Nat.card ↥(Dm.toric ⊓ Dm.W 𝔪) * Nat.card P
      ≤ Nat.card ↥(Dm.toric ⊓ Dm.W 𝔪) * (Nat.card ↥Dm.toric * Nat.card K) :=
        Nat.mul_le_mul_left _ h₂
    _ = Nat.card ↥Dm.toric * (Nat.card ↥(Dm.toric ⊓ Dm.W 𝔪) * Nat.card K) := by ring
    _ ≤ Nat.card ↥Dm.toric * Nat.card ↥(Dm.W 𝔪) := Nat.mul_le_mul_left _ h₁
    _ = Nat.card ↥(Dm.W 𝔪) * Nat.card ↥Dm.toric := Nat.mul_comm _ _
