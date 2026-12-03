import Mathlib.GroupTheory.MonoidLocalization.Order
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
namespace P2MW.S_CerednikDrinfeld_SpecialFormal_Rigidified_IsCartierQuadruple_isIsomorphic

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.FormalOmega

open scoped PadicInt Padic

open MvFormalGroup MvFormalGroup.CartierModule CerednikDrinfeld.SpecialFormal.Rigidified

theorem solution
    (p : ℕ) [Fact p.Prime] {O : Type} [CommRing O] (ι : Zp2 p →+* O)
    (Φ : FormalODModule p (O ⧸ pIdeal p O))
    (hΦ : Φ.IsSpecial (Rigidified.jbar ι)) (hΦ4 : Φ.HasHeight 4)
    (hcΦ : IsCompl (Φ.gradedPiece (Rigidified.jbar ι) 0) (Φ.gradedPiece (Rigidified.jbar ι) 1))
    (rΦ : (Fin 2 → ℤ_[p]) →+ (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).NMod)
    (hrΦ : ∀ (L : (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).M →+
        (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).NMod)
      (hL : (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).IsCanonicalLMap L),
      Set.BijOn rΦ Set.univ
        ((Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).etaPiece L
          hL.isCartierLMap.map_verschiebung 0 : Set _))
    {B : Type} [CommRing B] [IsNoetherianRing B] [Algebra ℤ_[p] B] (ψ : O →+* B)
    (hB : IsNilpotent (p : B))
    (t : Rigidified p Φ B) (ht : t.IsAdmissible ι ψ)
    (Q Q' : DrinfeldDatum (K := ℚ_[p]) (p : ℤ_[p]) B)
    (hQ : t.IsCartierQuadruple ι hcΦ rΦ ψ Q) (hQ' : t.IsCartierQuadruple ι hcΦ rΦ ψ Q') :
    Q.IsIsomorphic Q' := by
  classical
  obtain ⟨hOD, τ₀, τ₁, hT0, hT1, H⟩ := hQ
  obtain ⟨-, τ₀', τ₁', hT0', hT1', H'⟩ := hQ'
  have HN0 : ∀ x, Q.N₀ x = Q'.N₀ x := fun x =>
    Submodule.ext fun v => ((H hOD x).1 v).trans ((H' hOD x).1 v).symm
  have HN1 : ∀ x, Q.N₁ x = Q'.N₁ x := fun x =>
    Submodule.ext fun v => ((H hOD x).2.1 v).trans ((H' hOD x).2.1 v).symm
  refine ⟨{ N₀_eq := HN0, N₁_eq := HN1, τ₀ := τ₀.trans τ₀'.symm, τ₁ := τ₁.trans τ₁'.symm,
            τ₁_Pi₀ := ?_, τ₀_Pi₁ := ?_, τ₀_u₀ := ?_, τ₁_u₁ := ?_ }⟩
  · intro s
    apply τ₁'.injective
    simp only [LinearEquiv.trans_apply, LinearEquiv.apply_symm_apply]
    apply Subtype.ext
    rw [hT0, hT0', LinearEquiv.apply_symm_apply]
  · intro s
    apply τ₀'.injective
    simp only [LinearEquiv.trans_apply, LinearEquiv.apply_symm_apply]
    apply Subtype.ext
    rw [hT1, hT1', LinearEquiv.apply_symm_apply]
  · intro x v hv hv'
    obtain ⟨f, hf, hc, hcb, hcΦf, L, hL, z, hz⟩ := ((H hOD x).1 v).1 hv
    obtain ⟨m, s, b, hm, hu, hco⟩ := (H hOD x).2.2.1 v hv f hf hc hcb hcΦf L hL z hz
    obtain ⟨m', s', b', hm', hu', hco'⟩ := (H' hOD x).2.2.1 v hv' f hf hc hcb hcΦf L hL z hz
    have htan : tangent m = tangent m' := by
      have hmm : ((t.XS (awayHom f)).toGradedCartierModuleData _ hc).vRange.mkQ m =
          ((t.XS (awayHom f)).toGradedCartierModuleData _ hc).vRange.mkQ m' := hm.trans hm'.symm
      rw [Submodule.mkQ_apply, Submodule.mkQ_apply, Submodule.Quotient.eq] at hmm
      obtain ⟨y, hy⟩ := hmm
      have h2 := congrArg tangent hy
      erw [tangent_verschiebungInt] at h2
      have h3 : tangent m - tangent m' = 0 := by rw [← map_sub]; exact h2.symm
      exact sub_eq_zero.1 h3
    rw [hu', hu, LocalizedModule.map_mk]

    have hcoord : ∀ i, ∃ c : x.asIdeal.primeCompl,
        (c : B) * (((τ₀ s : _) : t.X.Lie) i * (b' : B)) = (c : B) * (((τ₀' s' : _) : t.X.Lie) i * (b : B)) := by
      intro i
      have h1 := hco i
      have h2 := hco' i
      rw [← htan] at h2
      have h3 : locHom x ((((τ₀ s : _) : t.X.Lie) i) * (b' : B)) =
          locHom x ((((τ₀' s' : _) : t.X.Lie) i) * (b : B)) := by
        rw [map_mul, map_mul, h1, h2]; ring
      exact (IsLocalization.eq_iff_exists x.asIdeal.primeCompl (Bloc x)).1 h3
    obtain ⟨c0, hc0⟩ := hcoord 0
    obtain ⟨c1, hc1⟩ := hcoord 1
    rw [LocalizedModule.mk_eq]
    refine ⟨c0 * c1, ?_⟩
    apply τ₀'.injective
    apply Subtype.ext
    refine funext (Fin.forall_fin_two.2 ⟨?_, ?_⟩) <;>
      simp only [Submonoid.smul_def, map_smul, LinearEquiv.coe_toLinearMap, LinearEquiv.trans_apply,
        LinearEquiv.apply_symm_apply, Submodule.coe_smul, Pi.smul_apply, smul_eq_mul, Submonoid.coe_mul]
    · linear_combination (-(c1 : B)) * hc0
    · linear_combination (-(c0 : B)) * hc1
  · intro x v hv hv'
    obtain ⟨f, hf, hc, hcb, hcΦf, L, hL, z, hz⟩ := ((H hOD x).2.1 v).1 hv
    obtain ⟨m, s, b, hm, hu, hco⟩ := (H hOD x).2.2.2 v hv f hf hc hcb hcΦf L hL z hz
    obtain ⟨m', s', b', hm', hu', hco'⟩ := (H' hOD x).2.2.2 v hv' f hf hc hcb hcΦf L hL z hz
    have htan : tangent m = tangent m' := by
      have hmm : ((t.XS (awayHom f)).toGradedCartierModuleData _ hc).vRange.mkQ m =
          ((t.XS (awayHom f)).toGradedCartierModuleData _ hc).vRange.mkQ m' := hm.trans hm'.symm
      rw [Submodule.mkQ_apply, Submodule.mkQ_apply, Submodule.Quotient.eq] at hmm
      obtain ⟨y, hy⟩ := hmm
      have h2 := congrArg tangent hy
      erw [tangent_verschiebungInt] at h2
      have h3 : tangent m - tangent m' = 0 := by rw [← map_sub]; exact h2.symm
      exact sub_eq_zero.1 h3
    rw [hu', hu, LocalizedModule.map_mk]

    have hcoord : ∀ i, ∃ c : x.asIdeal.primeCompl,
        (c : B) * (((τ₁ s : _) : t.X.Lie) i * (b' : B)) = (c : B) * (((τ₁' s' : _) : t.X.Lie) i * (b : B)) := by
      intro i
      have h1 := hco i
      have h2 := hco' i
      rw [← htan] at h2
      have h3 : locHom x ((((τ₁ s : _) : t.X.Lie) i) * (b' : B)) =
          locHom x ((((τ₁' s' : _) : t.X.Lie) i) * (b : B)) := by
        rw [map_mul, map_mul, h1, h2]; ring
      exact (IsLocalization.eq_iff_exists x.asIdeal.primeCompl (Bloc x)).1 h3
    obtain ⟨c0, hc0⟩ := hcoord 0
    obtain ⟨c1, hc1⟩ := hcoord 1
    rw [LocalizedModule.mk_eq]
    refine ⟨c0 * c1, ?_⟩
    apply τ₁'.injective
    apply Subtype.ext
    refine funext (Fin.forall_fin_two.2 ⟨?_, ?_⟩) <;>
      simp only [Submonoid.smul_def, map_smul, LinearEquiv.coe_toLinearMap, LinearEquiv.trans_apply,
        LinearEquiv.apply_symm_apply, Submodule.coe_smul, Pi.smul_apply, smul_eq_mul, Submonoid.coe_mul]
    · linear_combination (-(c1 : B)) * hc0
    · linear_combination (-(c0 : B)) * hc1
