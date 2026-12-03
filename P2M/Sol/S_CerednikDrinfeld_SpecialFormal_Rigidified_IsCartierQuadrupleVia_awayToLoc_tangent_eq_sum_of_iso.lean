import Mathlib.Algebra.DualNumber
import Mathlib.Analysis.Normed.Algebra.TrivSqZeroExt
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
import Definitions.Def_CerednikDrinfeld_CartierQuadrupleVia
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
namespace P2MW.S_CerednikDrinfeld_SpecialFormal_Rigidified_IsCartierQuadrupleVia_awayToLoc_tangent_eq_sum_of_iso

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.FormalOmega

open scoped PadicInt Padic

open scoped TensorProduct

set_option maxHeartbeats 4000000 in

theorem solution
(p : ℕ) [Fact p.Prime] (k : Type) [Field k] [CharP k p] [IsAlgClosed k]
(ι : Zp2 p →+* WittVector p k)
(Φ : FormalODModule p (WittVector p k ⧸ pIdeal p (WittVector p k)))
(hΦ : Φ.IsSpecial ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι))
(hΦ4 : Φ.HasHeight 4)
(h0 : ∀ m ∈ Φ.lieZero ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι), Φ.lieVarpi m = 0)
(hcΦ : IsCompl (Φ.gradedPiece ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) 0) (Φ.gradedPiece ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) 1))
(rΦ : (Fin 2 → ℤ_[p]) →+ (Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ).NMod)
(hrΦ : ∀ (L : (Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ).M →+ (Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ).NMod)
  (hL : (Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ).IsCanonicalLMap L),
  Set.BijOn rΦ Set.univ ((Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ).etaPiece L hL.isCartierLMap.map_verschiebung 0 : Set _))
    (κ : Type) [Field κ] [IsAlgClosed κ] [Algebra ℤ_[p] κ]
    (ψR : WittVector p k →+* DualNumber κ) (hR : IsNilpotent (p : DualNumber κ))
    (t t' : Rigidified p Φ (DualNumber κ)) (ht : t.IsAdmissible ι ψR) (ht' : t'.IsAdmissible ι ψR)
    (Q Q' : FormalOmega.DrinfeldDatum (K := ℚ_[p]) (p : ℤ_[p]) (DualNumber κ))
    (σ₀ : Q.T₀ ≃ₗ[DualNumber κ] ↥(t.X.lieZero (structureMap ι ψR)))
    (σ₁ : Q.T₁ ≃ₗ[DualNumber κ] ↥(t.X.lieOne (structureMap ι ψR)))
    (hQ : t.IsCartierQuadrupleVia ι hcΦ rΦ ψR Q σ₀ σ₁)
    (σ₀' : Q'.T₀ ≃ₗ[DualNumber κ] ↥(t'.X.lieZero (structureMap ι ψR)))
    (σ₁' : Q'.T₁ ≃ₗ[DualNumber κ] ↥(t'.X.lieOne (structureMap ι ψR)))
    (hQ' : t'.IsCartierQuadrupleVia ι hcΦ rΦ ψR Q' σ₀' σ₁')
    (Λ : t.X.Lie ≃ₗ[DualNumber κ] t'.X.Lie)
    (I : Q.Iso Q')
    (hΛ₀ : ∀ s : Q.T₀, Λ ((σ₀ s : ↥(t.X.lieZero (structureMap ι ψR))) : t.X.Lie) =
      ((σ₀' (I.τ₀ s) : ↥(t'.X.lieZero (structureMap ι ψR))) : t'.X.Lie))
    (hΛ₁ : ∀ s : Q.T₁, Λ ((σ₁ s : ↥(t.X.lieOne (structureMap ι ψR))) : t.X.Lie) =
      ((σ₁' (I.τ₁ s) : ↥(t'.X.lieOne (structureMap ι ψR))) : t'.X.Lie))
    (x : PrimeSpectrum (DualNumber κ)) (i : Fin 2) (v : Fin 2 → ℚ_[p])
    (f : DualNumber κ) (hf : f ∉ x.asIdeal) (hc : t.IsGradedS ι ψR (Rigidified.awayHom f))
    (hcb : t.IsGradedSbar ι ψR (Rigidified.awayHom f)) (hcΦf : Rigidified.IsGradedPhiS (Φ := Φ) ι ψR (Rigidified.awayHom f))
    (L : _) (hL : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData (Rigidified.jS ι ψR (Rigidified.awayHom f)) hc).IsCanonicalLMap L)
    (z : _) (hz : t.IsEtaSection ι hcΦ rΦ ψR ht.2.2.1 (Rigidified.awayHom f) hc hcb hcΦf L hL i z v)
    (m : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData (Rigidified.jS ι ψR (Rigidified.awayHom f)) hc).M)
    (hm : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData (Rigidified.jS ι ψR (Rigidified.awayHom f)) hc).vRange.mkQ m =
      ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData (Rigidified.jS ι ψR (Rigidified.awayHom f)) hc).u L hL.isCartierLMap.map_verschiebung ⟨z, (AddSubgroup.mem_inf.mp hz.1).1⟩)
    (f' : DualNumber κ) (hf' : f' ∉ x.asIdeal) (hc' : t'.IsGradedS ι ψR (Rigidified.awayHom f'))
    (hcb' : t'.IsGradedSbar ι ψR (Rigidified.awayHom f')) (hcΦf' : Rigidified.IsGradedPhiS (Φ := Φ) ι ψR (Rigidified.awayHom f'))
    (L' : _) (hL' : ((t'.XS (Rigidified.awayHom f')).toGradedCartierModuleData (Rigidified.jS ι ψR (Rigidified.awayHom f')) hc').IsCanonicalLMap L')
    (z' : _) (hz' : t'.IsEtaSection ι hcΦ rΦ ψR ht'.2.2.1 (Rigidified.awayHom f') hc' hcb' hcΦf' L' hL' i z' v)
    (m' : ((t'.XS (Rigidified.awayHom f')).toGradedCartierModuleData (Rigidified.jS ι ψR (Rigidified.awayHom f')) hc').M)
    (hm' : ((t'.XS (Rigidified.awayHom f')).toGradedCartierModuleData (Rigidified.jS ι ψR (Rigidified.awayHom f')) hc').vRange.mkQ m' =
      ((t'.XS (Rigidified.awayHom f')).toGradedCartierModuleData (Rigidified.jS ι ψR (Rigidified.awayHom f')) hc').u L' hL'.isCartierLMap.map_verschiebung ⟨z', (AddSubgroup.mem_inf.mp hz'.1).1⟩) :
    ∀ j : Fin 2, Rigidified.awayToLoc x f' hf' (MvFormalGroup.CartierModule.tangent m' j) =
        ∑ l : Fin 2, Rigidified.locHom x (Λ (Pi.single l 1) j) * Rigidified.awayToLoc x f hf (MvFormalGroup.CartierModule.tangent m l) := by
  classical
  fin_cases i
  ·
    intro j
    obtain ⟨hN0, hN1, hu0, hu1⟩ := hQ.2.2.2 ht.2.2.1 x
    obtain ⟨hN0', hN1', hu0', hu1'⟩ := hQ'.2.2.2 ht'.2.2.1 x
    have hv : v ∈ Q.N₀ x := (hN0 v).mpr ⟨f, hf, hc, hcb, hcΦf, L, hL, z, hz⟩
    have hv' : v ∈ Q'.N₀ x := (hN0' v).mpr ⟨f', hf', hc', hcb', hcΦf', L', hL', z', hz'⟩
    obtain ⟨m₁, s, b, hmu₁, hQu, htan₁⟩ := hu0 v hv f hf hc hcb hcΦf L hL z hz
    obtain ⟨m₁', s', b', hmu₁', hQu', htan₁'⟩ := hu0' v hv' f' hf' hc' hcb' hcΦf' L' hL' z' hz'

    have htm : MvFormalGroup.CartierModule.tangent m₁ = MvFormalGroup.CartierModule.tangent m := by
      have hmm : m₁ - m ∈ ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData (Rigidified.jS ι ψR (Rigidified.awayHom f)) hc).vRange := by
        rw [← Submodule.Quotient.eq, ← Submodule.mkQ_apply, ← Submodule.mkQ_apply]
        exact hmu₁.trans hm.symm
      obtain ⟨y, hy⟩ := hmm
      have h0 : MvFormalGroup.CartierModule.tangent (m₁ - m) = 0 := by
        rw [← hy]; exact MvFormalGroup.CartierModule.tangent_verschiebungInt y
      have h1 := AddMonoidHom.map_sub (MvFormalGroup.CartierModule.tangent (p := p) (Φ := (t.XS (Rigidified.awayHom f)).F)) m₁ m
      exact sub_eq_zero.mp (h1.symm.trans h0)
    have htm' : MvFormalGroup.CartierModule.tangent m₁' = MvFormalGroup.CartierModule.tangent m' := by
      have hmm : m₁' - m' ∈ ((t'.XS (Rigidified.awayHom f')).toGradedCartierModuleData (Rigidified.jS ι ψR (Rigidified.awayHom f')) hc').vRange := by
        rw [← Submodule.Quotient.eq, ← Submodule.mkQ_apply, ← Submodule.mkQ_apply]
        exact hmu₁'.trans hm'.symm
      obtain ⟨y, hy⟩ := hmm
      have h0 : MvFormalGroup.CartierModule.tangent (m₁' - m') = 0 := by
        rw [← hy]; exact MvFormalGroup.CartierModule.tangent_verschiebungInt y
      have h1 := AddMonoidHom.map_sub (MvFormalGroup.CartierModule.tangent (p := p) (Φ := (t'.XS (Rigidified.awayHom f')).F)) m₁' m'
      exact sub_eq_zero.mp (h1.symm.trans h0)

    have hiso := I.τ₀_u₀ x v hv hv'
    rw [hQu', hQu, LocalizedModule.map_mk, LocalizedModule.mk_eq] at hiso
    obtain ⟨u, hu⟩ := hiso
    have hcomp : ∀ j : Fin 2, ((u : DualNumber κ) * (b : DualNumber κ)) * ((σ₀' s' : ↥(t'.X.lieZero (structureMap ι ψR))) : t'.X.Lie) j =
        ((u : DualNumber κ) * (b' : DualNumber κ)) * (Λ ((σ₀ s : ↥(t.X.lieZero (structureMap ι ψR))) : t.X.Lie)) j := by
      intro j
      have h := congrArg (fun w : Q'.T₀ => ((σ₀' w : ↥(t'.X.lieZero (structureMap ι ψR))) : t'.X.Lie) j) hu
      simp only [Submonoid.smul_def, smul_smul, map_smul, Submodule.coe_smul, Pi.smul_apply, smul_eq_mul,
        LinearEquiv.coe_coe] at h
      rw [hΛ₀ s]
      exact h

    have hΛsum : ∀ j : Fin 2, (Λ ((σ₀ s : ↥(t.X.lieZero (structureMap ι ψR))) : t.X.Lie)) j =
        ∑ l : Fin 2, ((σ₀ s : ↥(t.X.lieZero (structureMap ι ψR))) : t.X.Lie) l * (Λ (Pi.single l 1)) j := by
      intro j
      have hy : ∀ y : t.X.Lie, y = ∑ l : Fin 2, y l • (Pi.single l (1 : DualNumber κ) : t.X.Lie) := by
        intro y
        funext l'
        rw [Fin.sum_univ_two, Pi.add_apply, Pi.smul_apply, Pi.smul_apply, Pi.single_apply, Pi.single_apply]
        fin_cases l' <;> simp
      conv_lhs => rw [hy ((σ₀ s : ↥(t.X.lieZero (structureMap ι ψR))) : t.X.Lie)]
      rw [map_sum, Finset.sum_apply]
      refine Finset.sum_congr rfl fun l _ => ?_
      rw [map_smul, Pi.smul_apply, smul_eq_mul]

    have hUu : IsUnit (Rigidified.locHom x (u : DualNumber κ)) := IsLocalization.map_units (Rigidified.Bloc x) u
    have hUb : IsUnit (Rigidified.locHom x (b : DualNumber κ)) := IsLocalization.map_units (Rigidified.Bloc x) b
    have hUb' : IsUnit (Rigidified.locHom x (b' : DualNumber κ)) := IsLocalization.map_units (Rigidified.Bloc x) b'
    have E1 := htan₁' j
    rw [htm'] at E1
    have E20 := htan₁ 0
    have E21 := htan₁ 1
    rw [htm] at E20 E21
    have E3 := congrArg (Rigidified.locHom x) (hcomp j)
    rw [map_mul, map_mul, map_mul, map_mul, hΛsum j, map_sum, Fin.sum_univ_two, map_mul, map_mul] at E3
    rw [Fin.sum_univ_two]
    refine (hUu.mul (hUb.mul hUb')).mul_left_cancel ?_
    linear_combination (-(Rigidified.locHom x (u : DualNumber κ) * Rigidified.locHom x (b : DualNumber κ))) * E1 + E3 +
      (Rigidified.locHom x (u : DualNumber κ) * Rigidified.locHom x (b' : DualNumber κ) * Rigidified.locHom x ((Λ (Pi.single 0 1)) j)) * E20 +
      (Rigidified.locHom x (u : DualNumber κ) * Rigidified.locHom x (b' : DualNumber κ) * Rigidified.locHom x ((Λ (Pi.single 1 1)) j)) * E21
  ·
    intro j
    obtain ⟨hN0, hN1, hu0, hu1⟩ := hQ.2.2.2 ht.2.2.1 x
    obtain ⟨hN0', hN1', hu0', hu1'⟩ := hQ'.2.2.2 ht'.2.2.1 x
    have hv : v ∈ Q.N₁ x := (hN1 v).mpr ⟨f, hf, hc, hcb, hcΦf, L, hL, z, hz⟩
    have hv' : v ∈ Q'.N₁ x := (hN1' v).mpr ⟨f', hf', hc', hcb', hcΦf', L', hL', z', hz'⟩
    obtain ⟨m₁, s, b, hmu₁, hQu, htan₁⟩ := hu1 v hv f hf hc hcb hcΦf L hL z hz
    obtain ⟨m₁', s', b', hmu₁', hQu', htan₁'⟩ := hu1' v hv' f' hf' hc' hcb' hcΦf' L' hL' z' hz'

    have htm : MvFormalGroup.CartierModule.tangent m₁ = MvFormalGroup.CartierModule.tangent m := by
      have hmm : m₁ - m ∈ ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData (Rigidified.jS ι ψR (Rigidified.awayHom f)) hc).vRange := by
        rw [← Submodule.Quotient.eq, ← Submodule.mkQ_apply, ← Submodule.mkQ_apply]
        exact hmu₁.trans hm.symm
      obtain ⟨y, hy⟩ := hmm
      have h0 : MvFormalGroup.CartierModule.tangent (m₁ - m) = 0 := by
        rw [← hy]; exact MvFormalGroup.CartierModule.tangent_verschiebungInt y
      have h1 := AddMonoidHom.map_sub (MvFormalGroup.CartierModule.tangent (p := p) (Φ := (t.XS (Rigidified.awayHom f)).F)) m₁ m
      exact sub_eq_zero.mp (h1.symm.trans h0)
    have htm' : MvFormalGroup.CartierModule.tangent m₁' = MvFormalGroup.CartierModule.tangent m' := by
      have hmm : m₁' - m' ∈ ((t'.XS (Rigidified.awayHom f')).toGradedCartierModuleData (Rigidified.jS ι ψR (Rigidified.awayHom f')) hc').vRange := by
        rw [← Submodule.Quotient.eq, ← Submodule.mkQ_apply, ← Submodule.mkQ_apply]
        exact hmu₁'.trans hm'.symm
      obtain ⟨y, hy⟩ := hmm
      have h0 : MvFormalGroup.CartierModule.tangent (m₁' - m') = 0 := by
        rw [← hy]; exact MvFormalGroup.CartierModule.tangent_verschiebungInt y
      have h1 := AddMonoidHom.map_sub (MvFormalGroup.CartierModule.tangent (p := p) (Φ := (t'.XS (Rigidified.awayHom f')).F)) m₁' m'
      exact sub_eq_zero.mp (h1.symm.trans h0)

    have hiso := I.τ₁_u₁ x v hv hv'
    rw [hQu', hQu, LocalizedModule.map_mk, LocalizedModule.mk_eq] at hiso
    obtain ⟨u, hu⟩ := hiso
    have hcomp : ∀ j : Fin 2, ((u : DualNumber κ) * (b : DualNumber κ)) * ((σ₁' s' : ↥(t'.X.lieOne (structureMap ι ψR))) : t'.X.Lie) j =
        ((u : DualNumber κ) * (b' : DualNumber κ)) * (Λ ((σ₁ s : ↥(t.X.lieOne (structureMap ι ψR))) : t.X.Lie)) j := by
      intro j
      have h := congrArg (fun w : Q'.T₁ => ((σ₁' w : ↥(t'.X.lieOne (structureMap ι ψR))) : t'.X.Lie) j) hu
      simp only [Submonoid.smul_def, smul_smul, map_smul, Submodule.coe_smul, Pi.smul_apply, smul_eq_mul,
        LinearEquiv.coe_coe] at h
      rw [hΛ₁ s]
      exact h

    have hΛsum : ∀ j : Fin 2, (Λ ((σ₁ s : ↥(t.X.lieOne (structureMap ι ψR))) : t.X.Lie)) j =
        ∑ l : Fin 2, ((σ₁ s : ↥(t.X.lieOne (structureMap ι ψR))) : t.X.Lie) l * (Λ (Pi.single l 1)) j := by
      intro j
      have hy : ∀ y : t.X.Lie, y = ∑ l : Fin 2, y l • (Pi.single l (1 : DualNumber κ) : t.X.Lie) := by
        intro y
        funext l'
        rw [Fin.sum_univ_two, Pi.add_apply, Pi.smul_apply, Pi.smul_apply, Pi.single_apply, Pi.single_apply]
        fin_cases l' <;> simp
      conv_lhs => rw [hy ((σ₁ s : ↥(t.X.lieOne (structureMap ι ψR))) : t.X.Lie)]
      rw [map_sum, Finset.sum_apply]
      refine Finset.sum_congr rfl fun l _ => ?_
      rw [map_smul, Pi.smul_apply, smul_eq_mul]

    have hUu : IsUnit (Rigidified.locHom x (u : DualNumber κ)) := IsLocalization.map_units (Rigidified.Bloc x) u
    have hUb : IsUnit (Rigidified.locHom x (b : DualNumber κ)) := IsLocalization.map_units (Rigidified.Bloc x) b
    have hUb' : IsUnit (Rigidified.locHom x (b' : DualNumber κ)) := IsLocalization.map_units (Rigidified.Bloc x) b'
    have E1 := htan₁' j
    rw [htm'] at E1
    have E20 := htan₁ 0
    have E21 := htan₁ 1
    rw [htm] at E20 E21
    have E3 := congrArg (Rigidified.locHom x) (hcomp j)
    rw [map_mul, map_mul, map_mul, map_mul, hΛsum j, map_sum, Fin.sum_univ_two, map_mul, map_mul] at E3
    rw [Fin.sum_univ_two]
    refine (hUu.mul (hUb.mul hUb')).mul_left_cancel ?_
    linear_combination (-(Rigidified.locHom x (u : DualNumber κ) * Rigidified.locHom x (b : DualNumber κ))) * E1 + E3 +
      (Rigidified.locHom x (u : DualNumber κ) * Rigidified.locHom x (b' : DualNumber κ) * Rigidified.locHom x ((Λ (Pi.single 0 1)) j)) * E20 +
      (Rigidified.locHom x (u : DualNumber κ) * Rigidified.locHom x (b' : DualNumber κ) * Rigidified.locHom x ((Λ (Pi.single 1 1)) j)) * E21
