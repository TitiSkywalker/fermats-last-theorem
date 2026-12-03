import Definitions.Def_CerednikDrinfeld_QMRigidification
import Definitions.Def_QuaternionAlgebra_EichlerOrder
import Mathlib.Algebra.Ring.IsFormallyReal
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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_Rigidification_map_hom_comp_germ_eq_germ_of_act_pow_comp_map_comp_act_pow_eq

set_option autoImplicit false

open scoped TensorProduct Quaternion NumberField
open CategoryTheory AlgebraicGeometry QuaternionAlgebra IsDedekindDomain CerednikDrinfeld CerednikDrinfeld.QM CerednikDrinfeld.FormalOmega CerednikDrinfeld.SpecialFormal NeronModelInfra GoodReductionJacobian

namespace GermExactAux

theorem series_map_injective {S S' : Type} [CommRing S] [CommRing S'] (f : S →+* S') (hf : Function.Injective f)
    (φ ψ : CerednikDrinfeld.SpecialFormal.Series S) (h : φ.map f = ψ.map f) : φ = ψ := by
  funext i
  ext n
  apply hf
  have := congrArg (fun F : CerednikDrinfeld.SpecialFormal.Series S' => MvPowerSeries.coeff n (F i)) h
  simpa [CerednikDrinfeld.SpecialFormal.Series.map, MvPowerSeries.coeff_map] using this

end GermExactAux

open GermExactAux in
theorem solution
    {r N : ℕ} [Fact r.Prime] [NeZero N] (hrN : ¬ r ∣ N)
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (Onr : Type) [CommRing Onr] [Algebra 𝒪 Onr]
    {a b : ℚ} (Λ : Submodule ℤ ℍ[ℚ, a, b]) (hΛ : IsMaximalOrder Λ) (hΛℤ : ∀ m : ℤ, ((m : ℚ) : ℍ[ℚ, a, b]) ∈ Λ)
    (coord : ↥Λ → Zp2 r × Zp2 r) (hcoord : IsOrderCoord Λ r coord)
    (A₀ : FakeEllipticCurve Λ N (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}))

    (k : Type) [Field k] [IsAlgClosed k] [Algebra 𝒪 k] (hk : IsNilpotent (algebraMap 𝒪 k π)) (hkr : IsNilpotent ((r : ℕ) : k))
    (ψ : Onr →ₐ[𝒪] k)
    (x x' : FakeEllipticCurve.RigidifiedCurve r π A₀ k ψ)
    (X X' : FormalODModule r k)
    (θ : RelativeGroupLaw.FormalCoordinates x.1.f 2) (θ' : RelativeGroupLaw.FormalCoordinates x'.1.f 2)
    (T₀ : FormalODModule.Hom X X')

    (X₀ : FormalODModule r (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π})) (θ₀ : RelativeGroupLaw.FormalCoordinates A₀.f 2)
    (hA₀ : A₀.IsFormalModuleVia coord X₀ θ₀)
    (θA : RelativeGroupLaw.FormalCoordinates x.2.Ab.f 2)
    (hθA : x.2.Ab.IsFormalModuleVia coord (X₀.map (FakeEllipticCurve.Rigidification.residueLeg π ψ)) θA)
    (hθAg : ∀ (B'' : Type) [CommRing B''] [Algebra (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) B''] [Algebra (k ⧸ Ideal.span {algebraMap 𝒪 k π}) B''],
      algebraMap (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) B'' = (algebraMap (k ⧸ Ideal.span {algebraMap 𝒪 k π}) B'').comp (FakeEllipticCurve.Rigidification.residueLeg π ψ) →
      ∀ (s : Fin 2 → B''), (∀ i, IsNilpotent (s i)) → (θA B'' s).1 ≫ x.2.gA = (θ₀ B'' s).1)

    (θE : RelativeGroupLaw.FormalCoordinates x.2.Eb.f 2) (θE' : RelativeGroupLaw.FormalCoordinates x'.2.Eb.f 2)
    (hθE : x.2.Eb.IsFormalModuleVia coord (X.map (algebraMap k (k ⧸ Ideal.span {algebraMap 𝒪 k π}))) θE)
    (hθE' : x'.2.Eb.IsFormalModuleVia coord (X'.map (algebraMap k (k ⧸ Ideal.span {algebraMap 𝒪 k π}))) θE')
    (hθEg : ∀ (B'' : Type) [CommRing B''] [Algebra k B''] [Algebra (k ⧸ Ideal.span {algebraMap 𝒪 k π}) B'']
      [IsScalarTower k (k ⧸ Ideal.span {algebraMap 𝒪 k π}) B''] (s : Fin 2 → B''),
      (∀ i, IsNilpotent (s i)) → (θE B'' s).1 ≫ x.2.gb = (θ B'' s).1)
    (hθEg' : ∀ (B'' : Type) [CommRing B''] [Algebra k B''] [Algebra (k ⧸ Ideal.span {algebraMap 𝒪 k π}) B'']
      [IsScalarTower k (k ⧸ Ideal.span {algebraMap 𝒪 k π}) B''] (s : Fin 2 → B''),
      (∀ i, IsNilpotent (s i)) → (θE' B'' s).1 ≫ x'.2.gb = (θ' B'' s).1)

    (v : x.2.Ab.A ⟶ x'.2.Ab.A) (hv : FakeEllipticCurve.IsPullbackVia (RingHom.id _) x'.2.Ab x.2.Ab v) (hvg : v ≫ x'.2.gA = x.2.gA)

    (κ : (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) →+* (Onr ⧸ pIdeal r Onr))
    (κB : (k ⧸ Ideal.span {algebraMap 𝒪 k π}) →+* (k ⧸ pIdeal r k))
    (hκB : κB.comp (Ideal.Quotient.mk (Ideal.span {algebraMap 𝒪 k π})) = Ideal.Quotient.mk (pIdeal r k))
    (hκB' : κB.comp (FakeEllipticCurve.Rigidification.residueLeg π ψ) = (residueMap (ψ : Onr →+* k)).comp κ)
    (σ σ' : Series (k ⧸ Ideal.span {algebraMap 𝒪 k π}))
    (hσ0 : ∀ i, MvPowerSeries.constantCoeff (σ i) = 0) (hσ'0 : ∀ i, MvPowerSeries.constantCoeff (σ' i) = 0)
    (hσ : (∀ (B'' : Type) [CommRing B''] [Algebra (k ⧸ Ideal.span {algebraMap 𝒪 k π}) B''] [Algebra k B''] [Algebra (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) B''],
        algebraMap k B'' = (algebraMap (k ⧸ Ideal.span {algebraMap 𝒪 k π}) B'').comp (Ideal.Quotient.mk _) →
        algebraMap (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) B'' =
          (algebraMap (k ⧸ Ideal.span {algebraMap 𝒪 k π}) B'').comp (FakeEllipticCurve.Rigidification.residueLeg π ψ) →
        ∀ (J : Ideal B'') (m : ℕ), J ^ (m + 1) = ⊥ → ∀ s : Fin 2 → B'', (∀ i, s i ∈ J) →
          ∀ PA : Spec (CommRingCat.of B'') ⟶ x.2.Ab.A,
            PA ≫ x.2.Ab.f = Spec.map (CommRingCat.ofHom (algebraMap (k ⧸ Ideal.span {algebraMap 𝒪 k π}) B'')) →
            PA ≫ x.2.gA = (θ₀ B'' s).1 →
              PA ≫ x.2.φ' ≫ x.2.gb = (θ B'' (fun i => MvFormalGroup.nilEval m (σ i) s)).1))
    (hσ' : (∀ (B'' : Type) [CommRing B''] [Algebra (k ⧸ Ideal.span {algebraMap 𝒪 k π}) B''] [Algebra k B''] [Algebra (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) B''],
        algebraMap k B'' = (algebraMap (k ⧸ Ideal.span {algebraMap 𝒪 k π}) B'').comp (Ideal.Quotient.mk _) →
        algebraMap (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) B'' =
          (algebraMap (k ⧸ Ideal.span {algebraMap 𝒪 k π}) B'').comp (FakeEllipticCurve.Rigidification.residueLeg π ψ) →
        ∀ (J : Ideal B'') (m : ℕ), J ^ (m + 1) = ⊥ → ∀ s : Fin 2 → B'', (∀ i, s i ∈ J) →
          ∀ PA : Spec (CommRingCat.of B'') ⟶ x'.2.Ab.A,
            PA ≫ x'.2.Ab.f = Spec.map (CommRingCat.ofHom (algebraMap (k ⧸ Ideal.span {algebraMap 𝒪 k π}) B'')) →
            PA ≫ x'.2.gA = (θ₀ B'' s).1 →
              PA ≫ x'.2.φ' ≫ x'.2.gb = (θ' B'' (fun i => MvFormalGroup.nilEval m (σ' i) s)).1))
    (c₀ c c' : ℕ)
    (heq : (((X'.map (Ideal.Quotient.mk (pIdeal r k))).act ((r : Zp2 r) ^ c)).comp
          ((T₀.toSeries.map (Ideal.Quotient.mk (pIdeal r k))).comp (σ.map κB))).comp
        (((X₀.map κ).map (residueMap (ψ : Onr →+* k))).act ((r : Zp2 r) ^ c₀)) =
      (((X'.map (Ideal.Quotient.mk (pIdeal r k))).act ((r : Zp2 r) ^ c')).comp (σ'.map κB)).comp
        (((X₀.map κ).map (residueMap (ψ : Onr →+* k))).act ((r : Zp2 r) ^ c₀))) :
    (T₀.toSeries.map (algebraMap k (k ⧸ Ideal.span {algebraMap 𝒪 k π}))).comp
        (((X.map (algebraMap k (k ⧸ Ideal.span {algebraMap 𝒪 k π}))).act ((r : Zp2 r) ^ c)).comp
          (σ.comp ((X₀.map (FakeEllipticCurve.Rigidification.residueLeg π ψ)).act ((r : Zp2 r) ^ c₀)))) =
      ((X'.map (algebraMap k (k ⧸ Ideal.span {algebraMap 𝒪 k π}))).act ((r : Zp2 r) ^ c')).comp
        (σ'.comp ((X₀.map (FakeEllipticCurve.Rigidification.residueLeg π ψ)).act ((r : Zp2 r) ^ c₀))) := by
  classical

  have hr0 : ((r : ℕ) : k) = 0 := hkr.eq_zero
  have hκinj : Function.Injective κB := by
    intro z₁ z₂ hz
    rw [← sub_eq_zero] at hz ⊢
    rw [← map_sub] at hz
    obtain ⟨y, hy⟩ := Ideal.Quotient.mk_surjective (z₁ - z₂)
    rw [← hy] at hz ⊢
    have h1 : Ideal.Quotient.mk (pIdeal r k) y = 0 := by rw [← hz, ← RingHom.comp_apply, hκB]
    rw [Ideal.Quotient.eq_zero_iff_mem] at h1
    have hy0 : y = 0 := by
      have : pIdeal r k = ⊥ := by
        show Ideal.span {((r : ℕ) : k)} = ⊥
        rw [hr0, Ideal.span_singleton_eq_bot]
      rw [this] at h1
      exact h1
    rw [hy0, map_zero]

  have cσ := hσ0
  have cσ' := hσ'0
  have cA : ∀ i, MvPowerSeries.constantCoeff ((X₀.map (FakeEllipticCurve.Rigidification.residueLeg π ψ)).act ((r : Zp2 r) ^ c₀) i) = 0 :=
    ((X₀.map _).isLawHom_act _).1
  have cRa : ∀ i, MvPowerSeries.constantCoeff ((X.map (Ideal.Quotient.mk (Ideal.span {algebraMap 𝒪 k π}))).act ((r : Zp2 r) ^ c) i) = 0 :=
    ((X.map _).isLawHom_act _).1
  have cRb : ∀ i, MvPowerSeries.constantCoeff ((X'.map (Ideal.Quotient.mk (Ideal.span {algebraMap 𝒪 k π}))).act ((r : Zp2 r) ^ c') i) = 0 :=
    ((X'.map _).isLawHom_act _).1
  have cRaσ := Series.constantCoeff_comp cRa cσ
  have cRbσ := Series.constantCoeff_comp cRb cσ'
  have cW := Series.constantCoeff_comp cRaσ cA

  have hT : (T₀.toSeries.map (Ideal.Quotient.mk (Ideal.span {algebraMap 𝒪 k π}))).map κB =
      T₀.toSeries.map (Ideal.Quotient.mk (pIdeal r k)) := by
    rw [Series.map_map, hκB]
  have hXa : ((X.map (Ideal.Quotient.mk (Ideal.span {algebraMap 𝒪 k π}))).act ((r : Zp2 r) ^ c)).map κB =
      (X.map (Ideal.Quotient.mk (pIdeal r k))).act ((r : Zp2 r) ^ c) := by
    show ((X.map (Ideal.Quotient.mk (Ideal.span {algebraMap 𝒪 k π}))).map κB).act ((r : Zp2 r) ^ c) = _
    rw [FormalODModule.map_map, hκB]
  have hXb : ((X'.map (Ideal.Quotient.mk (Ideal.span {algebraMap 𝒪 k π}))).act ((r : Zp2 r) ^ c')).map κB =
      (X'.map (Ideal.Quotient.mk (pIdeal r k))).act ((r : Zp2 r) ^ c') := by
    show ((X'.map (Ideal.Quotient.mk (Ideal.span {algebraMap 𝒪 k π}))).map κB).act ((r : Zp2 r) ^ c') = _
    rw [FormalODModule.map_map, hκB]
  have hA : ((X₀.map (FakeEllipticCurve.Rigidification.residueLeg π ψ)).act ((r : Zp2 r) ^ c₀)).map κB =
      ((X₀.map κ).map (residueMap (ψ : Onr →+* k))).act ((r : Zp2 r) ^ c₀) := by
    show ((X₀.map (FakeEllipticCurve.Rigidification.residueLeg π ψ)).map κB).act ((r : Zp2 r) ^ c₀) = _
    rw [FormalODModule.map_map, hκB', ← FormalODModule.map_map]

  have hTod := T₀.isODHom.map (Ideal.Quotient.mk (pIdeal r k))
  have cTr : ∀ i, MvPowerSeries.constantCoeff ((T₀.toSeries.map (Ideal.Quotient.mk (pIdeal r k))) i) = 0 := hTod.constantCoeff
  have cσr : ∀ i, MvPowerSeries.constantCoeff ((σ.map κB) i) = 0 := fun i => by
    show MvPowerSeries.constantCoeff (MvPowerSeries.map κB (σ i)) = 0
    rw [MvPowerSeries.constantCoeff_map, cσ i, map_zero]
  have cRar : ∀ i, MvPowerSeries.constantCoeff ((X.map (Ideal.Quotient.mk (pIdeal r k))).act ((r : Zp2 r) ^ c) i) = 0 :=
    ((X.map _).isLawHom_act _).1
  have hcomm : (T₀.toSeries.map (Ideal.Quotient.mk (pIdeal r k))).comp ((X.map (Ideal.Quotient.mk (pIdeal r k))).act ((r : Zp2 r) ^ c)) =
      ((X'.map (Ideal.Quotient.mk (pIdeal r k))).act ((r : Zp2 r) ^ c)).comp (T₀.toSeries.map (Ideal.Quotient.mk (pIdeal r k))) :=
    hTod.2.1 _

  simp only [Ideal.Quotient.algebraMap_eq]
  rw [← Series.comp_assoc _ _ _ cσ cA, ← Series.comp_assoc _ _ _ cσ' cA]
  apply series_map_injective κB hκinj
  rw [Series.map_comp κB _ _ cW, Series.map_comp κB _ _ cA, Series.map_comp κB _ _ cσ, hT, hXa, hA,
    Series.map_comp κB _ _ cA, Series.map_comp κB _ _ cσ', hXb, hA]
  have cANr : ∀ i, MvPowerSeries.constantCoeff (((X₀.map κ).map (residueMap (ψ : Onr →+* k))).act ((r : Zp2 r) ^ c₀) i) = 0 :=
    (((X₀.map κ).map _).isLawHom_act _).1
  rw [← Series.comp_assoc _ _ _ (Series.constantCoeff_comp cRar cσr) cANr, ← Series.comp_assoc _ _ _ cRar cσr, hcomm,
    Series.comp_assoc _ _ _ cTr cσr]
  exact heq
