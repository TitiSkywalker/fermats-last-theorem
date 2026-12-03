import Definitions.Def_CerednikDrinfeld_QMRigidification
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.MvPolynomial.Ideal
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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_Rigidification_eq_of_represents_of_represents_of_constantCoeff_eq_zero

set_option autoImplicit false

open scoped TensorProduct Quaternion NumberField
open CategoryTheory AlgebraicGeometry QuaternionAlgebra CerednikDrinfeld CerednikDrinfeld.QM CerednikDrinfeld.SpecialFormal NeronModelInfra GoodReductionJacobian

theorem RUu4_nilEval_mem {B : Type} [CommRing B] {g : ℕ} (B' : Type) [CommRing B'] [Algebra B B'] (J : Ideal B') (m : ℕ)
    (φ : MvPowerSeries (Fin g) B) (hφ : φ.constantCoeff = 0) (s : Fin g → B') (hs : ∀ i, s i ∈ J) :
    MvFormalGroup.nilEval m φ s ∈ J := by
  classical
  rw [← Ideal.Quotient.eq_zero_iff_mem]
  unfold MvFormalGroup.nilEval
  have hs0 : (fun i => (Ideal.Quotient.mkₐ B J) (s i)) = 0 := by
    funext i
    exact (Ideal.Quotient.eq_zero_iff_mem).mpr (hs i)
  have e1 : (Ideal.Quotient.mkₐ B J)
      (MvPolynomial.aeval s (MvPowerSeries.trunc' B (Finsupp.equivFunOnFinite.symm fun _ => m) φ)) =
      MvPolynomial.aeval (fun i => (Ideal.Quotient.mkₐ B J) (s i))
        (MvPowerSeries.trunc' B (Finsupp.equivFunOnFinite.symm fun _ => m) φ) := by
    rw [← MvPolynomial.comp_aeval, AlgHom.comp_apply]
  change (Ideal.Quotient.mkₐ B J) _ = 0
  rw [e1, hs0, MvPolynomial.aeval_zero]
  have : MvPolynomial.constantCoeff (MvPowerSeries.trunc' B (Finsupp.equivFunOnFinite.symm fun _ => m) φ) = 0 := by
    change MvPolynomial.coeff 0 _ = 0
    rw [MvPowerSeries.coeff_trunc', if_pos (show (0 : Fin g →₀ ℕ) ≤ _ from bot_le), MvPowerSeries.coeff_zero_eq_constantCoeff_apply]
    exact hφ
  rw [this, map_zero]

theorem RUu4_eq_of_forall_nilEval_eq {B : Type} [CommRing B] {g : ℕ} (φ ψ : MvPowerSeries (Fin g) B)
    (hφψ : ∀ (B' : Type) [CommRing B'] [Algebra B B'] (J : Ideal B') (m : ℕ), J ^ (m + 1) = ⊥ →
      ∀ s : Fin g → B', (∀ i, s i ∈ J) → MvFormalGroup.nilEval m φ s = MvFormalGroup.nilEval m ψ s) : φ = ψ := by
  classical
  ext e
  set m : ℕ := e.degree with hm
  let I : Ideal (MvPolynomial (Fin g) B) := MvPolynomial.idealOfVars (Fin g) B ^ (m + 1)
  have hJ : (Ideal.map (Ideal.Quotient.mk I) (MvPolynomial.idealOfVars (Fin g) B)) ^ (m + 1) = ⊥ := by
    rw [← Ideal.map_pow, Ideal.map_quotient_self]
  have hs : ∀ i : Fin g, Ideal.Quotient.mk I (MvPolynomial.X i) ∈
      Ideal.map (Ideal.Quotient.mk I) (MvPolynomial.idealOfVars (Fin g) B) :=
    fun i => Ideal.mem_map_of_mem _ (Ideal.subset_span ⟨i, rfl⟩)
  have key := hφψ (MvPolynomial (Fin g) B ⧸ I) _ m hJ (fun i => Ideal.Quotient.mk I (MvPolynomial.X i)) hs
  have hev : ∀ p : MvPolynomial (Fin g) B,
      MvPolynomial.aeval (fun i => Ideal.Quotient.mk I (MvPolynomial.X i)) p = Ideal.Quotient.mk I p := by
    intro p
    have : MvPolynomial.aeval (R := B) (fun i => Ideal.Quotient.mk I (MvPolynomial.X i)) =
        Ideal.Quotient.mkₐ B I := by
      apply MvPolynomial.algHom_ext
      intro i
      rw [MvPolynomial.aeval_X]
      rfl
    exact congrArg (fun F => F p) this
  unfold MvFormalGroup.nilEval at key
  rw [hev, hev, Ideal.Quotient.eq, MvPolynomial.mem_pow_idealOfVars_iff'] at key
  have hdeg : e.degree < m + 1 := by omega
  have := key e hdeg
  rw [MvPolynomial.coeff_sub, sub_eq_zero, MvPowerSeries.coeff_trunc', MvPowerSeries.coeff_trunc'] at this
  have hle : e ≤ Finsupp.equivFunOnFinite.symm (fun _ : Fin g => m) := by
    rw [Finsupp.le_def]
    intro i
    rw [Finsupp.coe_equivFunOnFinite_symm]
    exact (Finsupp.le_degree i e).trans (le_of_eq hm.symm)
  simpa [hle] using this

theorem solution
    {r N : ℕ} [Fact r.Prime]
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪)
    (Onr : Type) [CommRing Onr] [Algebra 𝒪 Onr]
    {a b : ℚ} (Λ : Submodule ℤ ℍ[ℚ, a, b]) (coord : ↥Λ → Zp2 r × Zp2 r)
    (A₀ : FakeEllipticCurve Λ N (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}))
    (θ₀ : RelativeGroupLaw.FormalCoordinates A₀.f 2)
    (B : Type) [CommRing B] [Algebra 𝒪 B] (ψ : Onr →ₐ[𝒪] B)
    (E : FakeEllipticCurve Λ N B) (ρ : FakeEllipticCurve.Rigidification r π A₀ ψ E)
    (X : FormalODModule r B) (θ : RelativeGroupLaw.FormalCoordinates E.f 2) (hX : E.IsFormalModuleVia coord X θ)
    (σ₁ σ₂ : Series (B ⧸ Ideal.span {algebraMap 𝒪 B π}))
    (h0₁ : ∀ i, MvPowerSeries.constantCoeff (σ₁ i) = 0) (h0₂ : ∀ i, MvPowerSeries.constantCoeff (σ₂ i) = 0)
    (h₁ : (∀ (B'' : Type) [CommRing B''] [Algebra (B ⧸ Ideal.span {algebraMap 𝒪 B π}) B''] [Algebra B B'']
        [Algebra (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) B''],
        algebraMap B B'' = (algebraMap (B ⧸ Ideal.span {algebraMap 𝒪 B π}) B'').comp (Ideal.Quotient.mk _) →
        algebraMap (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) B'' = (algebraMap (B ⧸ Ideal.span {algebraMap 𝒪 B π}) B'').comp (FakeEllipticCurve.Rigidification.residueLeg π ψ) →
        ∀ (J : Ideal B'') (m : ℕ), J ^ (m + 1) = ⊥ → ∀ s : Fin 2 → B'', (∀ i, s i ∈ J) →
          ∀ PA : Spec (CommRingCat.of B'') ⟶ ρ.Ab.A,
            PA ≫ ρ.Ab.f = Spec.map (CommRingCat.ofHom (algebraMap (B ⧸ Ideal.span {algebraMap 𝒪 B π}) B'')) →
            PA ≫ ρ.gA = (θ₀ B'' s).1 →
              PA ≫ ρ.φ' ≫ ρ.gb = (θ B'' (fun i => MvFormalGroup.nilEval m (σ₁ i) s)).1))
    (h₂ : (∀ (B'' : Type) [CommRing B''] [Algebra (B ⧸ Ideal.span {algebraMap 𝒪 B π}) B''] [Algebra B B'']
        [Algebra (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) B''],
        algebraMap B B'' = (algebraMap (B ⧸ Ideal.span {algebraMap 𝒪 B π}) B'').comp (Ideal.Quotient.mk _) →
        algebraMap (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) B'' = (algebraMap (B ⧸ Ideal.span {algebraMap 𝒪 B π}) B'').comp (FakeEllipticCurve.Rigidification.residueLeg π ψ) →
        ∀ (J : Ideal B'') (m : ℕ), J ^ (m + 1) = ⊥ → ∀ s : Fin 2 → B'', (∀ i, s i ∈ J) →
          ∀ PA : Spec (CommRingCat.of B'') ⟶ ρ.Ab.A,
            PA ≫ ρ.Ab.f = Spec.map (CommRingCat.ofHom (algebraMap (B ⧸ Ideal.span {algebraMap 𝒪 B π}) B'')) →
            PA ≫ ρ.gA = (θ₀ B'' s).1 →
              PA ≫ ρ.φ' ≫ ρ.gb = (θ B'' (fun i => MvFormalGroup.nilEval m (σ₂ i) s)).1)) :
    σ₁ = σ₂ := by
  classical
  funext i
  apply RUu4_eq_of_forall_nilEval_eq
  intro C _ _ J m hJ s hs

  letI iB : Algebra B C :=
    ((algebraMap (B ⧸ Ideal.span {algebraMap 𝒪 B π}) C).comp (Ideal.Quotient.mk (Ideal.span {algebraMap 𝒪 B π}))).toAlgebra
  letI iK : Algebra (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) C :=
    ((algebraMap (B ⧸ Ideal.span {algebraMap 𝒪 B π}) C).comp (FakeEllipticCurve.Rigidification.residueLeg π ψ)).toAlgebra
  have hc1 : algebraMap B C =
      (algebraMap (B ⧸ Ideal.span {algebraMap 𝒪 B π}) C).comp (Ideal.Quotient.mk (Ideal.span {algebraMap 𝒪 B π})) := rfl
  have hc2 : algebraMap (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) C =
      (algebraMap (B ⧸ Ideal.span {algebraMap 𝒪 B π}) C).comp (FakeEllipticCurve.Rigidification.residueLeg π ψ) := rfl

  obtain ⟨hsq, -, -, -⟩ := ρ.isPullback_Ab
  have w : (θ₀ C s).1 ≫ A₀.f =
      Spec.map (CommRingCat.ofHom (algebraMap (B ⧸ Ideal.span {algebraMap 𝒪 B π}) C)) ≫
        Spec.map (CommRingCat.ofHom (FakeEllipticCurve.Rigidification.residueLeg π ψ)) := by
    rw [(θ₀ C s).2, ← Spec.map_comp, ← CommRingCat.ofHom_comp, ← hc2]
  set PA : Spec (CommRingCat.of C) ⟶ ρ.Ab.A := hsq.lift (θ₀ C s).1
    (Spec.map (CommRingCat.ofHom (algebraMap (B ⧸ Ideal.span {algebraMap 𝒪 B π}) C))) w with hPA
  have hPAg : PA ≫ ρ.gA = (θ₀ C s).1 := hsq.lift_fst _ _ w
  have hPAf : PA ≫ ρ.Ab.f = Spec.map (CommRingCat.ofHom (algebraMap (B ⧸ Ideal.span {algebraMap 𝒪 B π}) C)) :=
    hsq.lift_snd _ _ w
  have e₁ := h₁ C hc1 hc2 J m hJ s hs PA hPAf hPAg
  have e₂ := h₂ C hc1 hc2 J m hJ s hs PA hPAf hPAg

  have hθinj := (hX.1.2 C J m hJ).2.1
    (fun i => MvFormalGroup.nilEval m (σ₁ i) s) (fun i => MvFormalGroup.nilEval m (σ₂ i) s)
    (fun i => RUu4_nilEval_mem C J m _ (h0₁ i) s hs) (fun i => RUu4_nilEval_mem C J m _ (h0₂ i) s hs)
    (Subtype.ext (e₁.symm.trans e₂))
  exact congrFun hθinj i
