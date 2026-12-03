import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneDatum
import Definitions.Def_CerednikDrinfeld_DrinfeldQuadruple
import Definitions.Def_CerednikDrinfeld_GradedCartierModuleData
import Definitions.Def_CerednikDrinfeld_GradedCartierNModule
import Definitions.Def_CerednikDrinfeld_CartierModuleModel
import Definitions.Def_CerednikDrinfeld_CartierQuadruple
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
namespace P2MW.S_CerednikDrinfeld_SpecialFormal_Rigidified_IsCartierQuadruple_ker_uZero_eq_span_of_isEtaSection_of_tangent_eq_neg_mul

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.FormalOmega

open scoped TensorProduct PadicInt Padic

open MvFormalGroup MvFormalGroup.CartierModule

theorem solution
    (p : ℕ) [Fact p.Prime] (k : Type) [Field k] [CharP k p] [IsAlgClosed k]
    (ι : Zp2 p →+* WittVector p k)
    (Φ : FormalODModule p (WittVector p k ⧸ pIdeal p (WittVector p k)))
    (hcΦ : IsCompl (Φ.gradedPiece ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) 0)
      (Φ.gradedPiece ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) 1))
    (rΦ : (Fin 2 → ℤ_[p]) →+ (Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ).NMod)
    {κ : Type} [Field κ] [CharP κ p] [Algebra ℤ_[p] κ] (ψ : WittVector p k →+* κ)
    (t : Rigidified p Φ κ) (Q : DrinfeldDatum (K := ℚ_[p]) (p : ℤ_[p]) κ)
    (hQ : t.IsCartierQuadruple ι hcΦ rΦ ψ Q)
    (hOD : FormalODModule.IsODHom (t.Φbar ψ) t.Xbar t.ρ)
    (x : PrimeSpectrum κ) (f : κ) (hf : f ∉ x.asIdeal)
    (hc : t.IsGradedS ι ψ (Rigidified.awayHom f)) (hcb : t.IsGradedSbar ι ψ (Rigidified.awayHom f))
    (hcΦg : Rigidified.IsGradedPhiS (Φ := Φ) ι ψ (Rigidified.awayHom f))
    (L : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData (Rigidified.jS ι ψ (Rigidified.awayHom f)) hc).M →+ ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData (Rigidified.jS ι ψ (Rigidified.awayHom f)) hc).NMod)
    (hL : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData (Rigidified.jS ι ψ (Rigidified.awayHom f)) hc).IsCanonicalLMap L)
    (e : Module.Basis (Fin 2) ℤ_[p] ↥(Q.N₀ x))
    (z₀ z₁ : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData (Rigidified.jS ι ψ (Rigidified.awayHom f)) hc).NMod)
    (hz₀ : t.IsEtaSection ι hcΦ rΦ ψ hOD (Rigidified.awayHom f) hc hcb hcΦg L hL 0 z₀ ((e 0 : ↥(Q.N₀ x)) : Fin 2 → ℚ_[p]))
    (hz₁ : t.IsEtaSection ι hcΦ rΦ ψ hOD (Rigidified.awayHom f) hc hcb hcΦg L hL 0 z₁ ((e 1 : ↥(Q.N₀ x)) : Fin 2 → ℚ_[p]))
    (m₀ m₁ : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData (Rigidified.jS ι ψ (Rigidified.awayHom f)) hc).M)
    (hm₀ : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData (Rigidified.jS ι ψ (Rigidified.awayHom f)) hc).vRange.mkQ m₀ = ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData (Rigidified.jS ι ψ (Rigidified.awayHom f)) hc).u L hL.isCartierLMap.map_verschiebung ⟨z₀, (AddSubgroup.mem_inf.mp hz₀.1).1⟩)
    (hm₁ : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData (Rigidified.jS ι ψ (Rigidified.awayHom f)) hc).vRange.mkQ m₁ = ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData (Rigidified.jS ι ψ (Rigidified.awayHom f)) hc).u L hL.isCartierLMap.map_verschiebung ⟨z₁, (AddSubgroup.mem_inf.mp hz₁.1).1⟩)
    (c : κ)
    (htan : ∀ j : Fin 2, MvFormalGroup.CartierModule.tangent m₁ j =
      -(Rigidified.awayHom f c) * MvFormalGroup.CartierModule.tangent m₀ j)
    (hne : ∃ j : Fin 2, MvFormalGroup.CartierModule.tangent m₀ j ≠ 0) :
    LinearMap.ker (Q.u₀ x) = Submodule.span (locRing κ x)
      {algebraMap κ (locRing κ x) c ⊗ₜ[ℤ_[p]] (e 0) + (1 : locRing κ x) ⊗ₜ[ℤ_[p]] (e 1)} := by
  classical

  obtain ⟨-, τ₀, τ₁, -, -, hrest⟩ := hQ
  obtain ⟨-, -, hu0, -⟩ := hrest hOD x
  obtain ⟨m₀', s₀, b₀, hmk₀, hu₀, ht₀⟩ := hu0 _ (e 0).2 f hf hc hcb hcΦg L hL z₀ hz₀
  obtain ⟨m₁', s₁, b₁, hmk₁, hu₁, ht₁⟩ := hu0 _ (e 1).2 f hf hc hcb hcΦg L hL z₁ hz₁
  have hue0 : Q.u₀ x ((1 : locRing κ x) ⊗ₜ[ℤ_[p]] (e 0)) = LocalizedModule.mk s₀ b₀ := hu₀
  have hue1 : Q.u₀ x ((1 : locRing κ x) ⊗ₜ[ℤ_[p]] (e 1)) = LocalizedModule.mk s₁ b₁ := hu₁

  have htg : ∀ a b : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData (Rigidified.jS ι ψ (Rigidified.awayHom f)) hc).M, ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData (Rigidified.jS ι ψ (Rigidified.awayHom f)) hc).vRange.mkQ a = ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData (Rigidified.jS ι ψ (Rigidified.awayHom f)) hc).vRange.mkQ b →
      ∀ j, tangent a j = tangent b j := by
    intro a b h j
    obtain ⟨y, hy⟩ := (((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData (Rigidified.jS ι ψ (Rigidified.awayHom f)) hc).mem_vRange_iff _).mp ((Submodule.Quotient.eq _).mp h)
    have hy' : (verschiebungInt y : CartierModule p (t.XS (Rigidified.awayHom f)).F) =
        (a : CartierModule p (t.XS (Rigidified.awayHom f)).F) - (b : CartierModule p (t.XS (Rigidified.awayHom f)).F) := hy
    have h0 : tangent ((a : CartierModule p (t.XS (Rigidified.awayHom f)).F) - (b : CartierModule p (t.XS (Rigidified.awayHom f)).F)) = 0 := by
      rw [← hy', tangent_verschiebungInt]
    have h1 : tangent (a : CartierModule p (t.XS (Rigidified.awayHom f)).F) - tangent (b : CartierModule p (t.XS (Rigidified.awayHom f)).F) = 0 :=
      (map_sub (tangent (Φ := (t.XS (Rigidified.awayHom f)).F)) _ _).symm.trans h0
    have := congrFun h1 j
    rwa [Pi.sub_apply, Pi.zero_apply, sub_eq_zero] at this
  have ht0' : ∀ j, tangent m₀' j = tangent m₀ j := htg m₀' m₀ (hmk₀.trans hm₀.symm)
  have ht1' : ∀ j, tangent m₁' j = tangent m₁ j := htg m₁' m₁ (hmk₁.trans hm₁.symm)

  have hf0 : f ≠ 0 := fun h => hf (h ▸ x.asIdeal.zero_mem)
  have hb0 : ((b₀ : ↥(x.asIdeal.primeCompl)) : κ) ≠ 0 := fun h => b₀.2 (h ▸ x.asIdeal.zero_mem)
  have hb1 : ((b₁ : ↥(x.asIdeal.primeCompl)) : κ) ≠ 0 := fun h => b₁.2 (h ▸ x.asIdeal.zero_mem)
  have hlinj : Function.Injective (Rigidified.locHom x : κ →+* Rigidified.Bloc x) :=
    IsLocalization.injective (Rigidified.Bloc x) x.asIdeal.primeCompl_le_nonZeroDivisors
  have hlift : ∀ y : κ, Rigidified.awayToLoc x f hf (Rigidified.awayHom f y) = Rigidified.locHom x y := fun y => by
    unfold Rigidified.awayToLoc
    exact IsLocalization.Away.lift_eq f _ y
  have hawsurj : Function.Surjective (Rigidified.awayHom f : κ →+* Rigidified.Baway f) := by
    intro z
    obtain ⟨⟨a, ⟨s, hs⟩⟩, h⟩ := IsLocalization.surj (Submonoid.powers f) z
    obtain ⟨n, rfl⟩ := (Submonoid.mem_powers_iff _ _).mp hs
    have hs0 : (f ^ n : κ) ≠ 0 := pow_ne_zero n hf0
    refine ⟨a * (f ^ n)⁻¹, ?_⟩
    have h' : z * Rigidified.awayHom f (f ^ n) = Rigidified.awayHom f a := h
    rw [map_mul, ← h', mul_assoc, ← map_mul, mul_inv_cancel₀ hs0, map_one, mul_one]
  have haTLinj : Function.Injective (Rigidified.awayToLoc x f hf) := by
    intro z₁ z₂ h
    obtain ⟨y₁, rfl⟩ := hawsurj z₁
    obtain ⟨y₂, rfl⟩ := hawsurj z₂
    rw [hlift, hlift] at h
    rw [hlinj h]

  have hLie : ∀ j, Rigidified.locHom x (((b₀ : ↥(x.asIdeal.primeCompl)) : κ) * ((τ₀ s₁ : ↥(t.X.lieZero (structureMap ι ψ))) : t.X.Lie) j) =
      Rigidified.locHom x (-(((b₁ : ↥(x.asIdeal.primeCompl)) : κ) * c) * ((τ₀ s₀ : ↥(t.X.lieZero (structureMap ι ψ))) : t.X.Lie) j) := by
    intro j
    rw [map_mul, map_mul, ht₀ j, ht₁ j, ht0' j, ht1' j, htan j, map_mul, map_neg, hlift, map_neg, map_mul]
    ring
  have hT : ((b₀ : ↥(x.asIdeal.primeCompl)) : κ) • s₁ = (-(((b₁ : ↥(x.asIdeal.primeCompl)) : κ) * c)) • s₀ := by
    apply τ₀.injective
    rw [map_smul, map_smul]
    apply Subtype.ext
    funext j
    exact hlinj (by simpa only [SetLike.val_smul, Pi.smul_apply, smul_eq_mul] using hLie j)

  have hU1 : Q.u₀ x ((1 : locRing κ x) ⊗ₜ[ℤ_[p]] (e 1)) =
      -(algebraMap κ (locRing κ x) c) • Q.u₀ x ((1 : locRing κ x) ⊗ₜ[ℤ_[p]] (e 0)) := by
    rw [hue0, hue1, neg_smul, algebraMap_smul, LocalizedModule.smul'_mk, ← LocalizedModule.mk_neg, LocalizedModule.mk_eq]
    refine ⟨1, ?_⟩
    rw [one_smul, one_smul, Submonoid.smul_def, Submonoid.smul_def, hT, neg_smul, mul_smul, ← smul_neg]

  have hx0 : x.asIdeal = ⊥ := (Ideal.eq_bot_or_top x.asIdeal).resolve_right x.isPrime.ne_top
  have hunit : ∀ r : locRing κ x, r ≠ 0 → IsUnit r := by
    intro r hr
    obtain ⟨⟨a, s⟩, rfl⟩ := IsLocalization.mk'_surjective x.asIdeal.primeCompl r
    have ha : a ≠ 0 := by
      rintro rfl
      exact hr (IsLocalization.mk'_zero _)
    have ha' : a ∈ x.asIdeal.primeCompl := by
      show a ∉ x.asIdeal
      rw [hx0]; exact ha
    have hu : IsUnit (algebraMap κ (locRing κ x) a) := IsLocalization.map_units _ ⟨a, ha'⟩
    rw [← IsLocalization.mk'_spec (locRing κ x) a s] at hu
    exact isUnit_of_mul_isUnit_left hu
  have hU0 : Q.u₀ x ((1 : locRing κ x) ⊗ₜ[ℤ_[p]] (e 0)) ≠ 0 := by
    rw [hue0]
    intro h
    rw [← LocalizedModule.zero_mk b₀, LocalizedModule.mk_eq] at h
    obtain ⟨u, hu⟩ := h
    rw [smul_zero, smul_zero, Submonoid.smul_def, Submonoid.smul_def, smul_eq_zero, smul_eq_zero] at hu
    have hu0 : ((u : ↥(x.asIdeal.primeCompl)) : κ) ≠ 0 := fun h => u.2 (h ▸ x.asIdeal.zero_mem)
    rcases hu with hu | hu | hs
    · exact hu0 hu
    · exact hb0 hu
    ·
      obtain ⟨j, hj⟩ := hne
      apply hj
      have := ht₀ j
      rw [hs, map_zero, ZeroMemClass.coe_zero, Pi.zero_apply, map_zero, ht0' j] at this
      have h2 : Rigidified.awayToLoc x f hf (tangent m₀ j) = 0 := by
        rcases mul_eq_zero.mp this.symm with h | h
        · exact absurd (hlinj (h.trans (map_zero _).symm)) hb0
        · exact h
      exact haTLinj (h2.trans (map_zero _).symm)
  have htors : ∀ r : locRing κ x, r • Q.u₀ x ((1 : locRing κ x) ⊗ₜ[ℤ_[p]] (e 0)) = 0 → r = 0 := by
    intro r hr
    by_contra hr0
    exact hU0 ((hunit r hr0).smul_eq_zero.mp hr)

  set B := Algebra.TensorProduct.basis (locRing κ x) e with hBdef
  have hB : ∀ i, B i = (1 : locRing κ x) ⊗ₜ[ℤ_[p]] (e i) := fun i => Algebra.TensorProduct.basis_apply e i
  have hce : (algebraMap κ (locRing κ x) c) ⊗ₜ[ℤ_[p]] (e 0) =
      (algebraMap κ (locRing κ x) c) • ((1 : locRing κ x) ⊗ₜ[ℤ_[p]] (e 0)) := by
    rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one]
  ext ξ
  rw [LinearMap.mem_ker, Submodule.mem_span_singleton]
  constructor
  · intro hξ
    have hrepr := B.sum_repr ξ
    rw [Fin.sum_univ_two, hB 0, hB 1] at hrepr
    have hcalc : (B.repr ξ 0 + B.repr ξ 1 * -(algebraMap κ (locRing κ x) c)) •
        Q.u₀ x ((1 : locRing κ x) ⊗ₜ[ℤ_[p]] (e 0)) = 0 := by
      rwa [← hrepr, map_add, map_smul, map_smul, hU1, smul_smul, ← add_smul] at hξ
    have hab : B.repr ξ 1 * algebraMap κ (locRing κ x) c = B.repr ξ 0 := by
      have := htors _ hcalc
      linear_combination (-1 : locRing κ x) * this
    refine ⟨B.repr ξ 1, ?_⟩
    rw [hce, smul_add, smul_smul, hab]
    exact hrepr
  · rintro ⟨r, rfl⟩
    rw [map_smul, map_add, hce, map_smul, hU1, ← add_smul, add_neg_cancel, zero_smul, smul_zero]
