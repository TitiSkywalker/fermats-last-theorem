import Definitions.Def_Mathlib_Algebra_Algebra_Hom
import Definitions.Def_Mathlib_RingTheory_Localization_BaseChange
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.NumberField.Ideal.Basic
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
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
namespace P2MW.S_IsDedekindDomain_HeightOneSpectrum_ramificationIdx_eq_one_and_inertiaDeg_dvd_of_baseChange_of_unramified

set_option autoImplicit false

open NumberField IsDedekindDomain IsDedekindDomain.HeightOneSpectrum
open scoped Polynomial

namespace CMPAux

attribute [local instance] Ideal.Quotient.field

theorem isGalois_of_adjoin_range (K L K' M : Type) [Field K] [Field L] [Field K'] [Field M]
    [Algebra K L] [Algebra K K'] [Algebra K M] [Algebra L M] [Algebra K' M]
    [IsScalarTower K L M] [IsScalarTower K K' M] [FiniteDimensional K L] [IsGalois K L]
    (hcomp : ∀ x : M, x ∈ Algebra.adjoin K' (Set.range (algebraMap L M))) :
    IsGalois K' M := by
  obtain ⟨T, hT₁, hT₂⟩ := IsGalois.is_separable_splitting_field K L
  haveI := hT₂
  have hsplit : (T.map (algebraMap K L)).Splits := Polynomial.IsSplittingField.splits L T
  have hadj : Algebra.adjoin K (T.rootSet L) = ⊤ := Polynomial.IsSplittingField.adjoin_rootSet L T
  have hsplitM : ((T.map (algebraMap K K')).map (algebraMap K' M)).Splits := by
    rw [Polynomial.map_map, ← IsScalarTower.algebraMap_eq]
    exact Polynomial.Splits.of_algHom hsplit (IsScalarTower.toAlgHom K L M)
  have h' : (T.map (algebraMap K K')).rootSet M = T.rootSet M := by
    ext a
    rw [Polynomial.mem_rootSet', Polynomial.mem_rootSet', Polynomial.map_map,
      ← IsScalarTower.algebraMap_eq, Polynomial.aeval_map_algebraMap]
  have hrange : Algebra.adjoin K (T.rootSet M) = (IsScalarTower.toAlgHom K L M).range :=
    (hsplit.adjoin_rootSet_eq_range (IsScalarTower.toAlgHom K L M)).mpr hadj
  have hsub : Set.range (algebraMap L M) ⊆ (Algebra.adjoin K' (T.rootSet M) : Set M) := by
    rintro _ ⟨y, rfl⟩
    have hy : algebraMap L M y ∈ Algebra.adjoin K (T.rootSet M) := by
      rw [hrange]; exact ⟨y, rfl⟩
    have hKK' : Algebra.adjoin K (T.rootSet M) ≤
        (Algebra.adjoin K' (T.rootSet M)).restrictScalars K :=
      Algebra.adjoin_le Algebra.subset_adjoin
    exact hKK' hy
  have hadjM : Algebra.adjoin K' ((T.map (algebraMap K K')).rootSet M) = ⊤ := by
    rw [h', eq_top_iff]
    intro x _
    exact Algebra.adjoin_le hsub (hcomp x)
  haveI : (T.map (algebraMap K K')).IsSplittingField K' M := ⟨hsplitM, hadjM⟩
  exact IsGalois.of_separable_splitting_field (p := T.map (algebraMap K K')) hT₁.map

theorem isSeparable_residueField (F M : Type) [Field F] [NumberField F] [Field M] [NumberField M]
    [Algebra F M] (p : Ideal (𝓞 F)) (P : Ideal (𝓞 M)) [p.IsMaximal] [P.IsMaximal]
    [P.LiesOver p] : Algebra.IsSeparable (𝓞 F ⧸ p) (𝓞 M ⧸ P) :=
  Algebra.IsAlgebraic.isSeparable_of_perfectField

theorem coe_smul_ringOfIntegers {F M : Type} [Field F] [Field M] [Algebra F M]
    (σ : M ≃ₐ[F] M) (x : 𝓞 M) : ((σ • x : 𝓞 M) : M) = σ (x : M) := rfl

theorem coe_algebraMap_ringOfIntegers {L M : Type} [Field L] [Field M] [Algebra L M]
    (y : 𝓞 L) : ((algebraMap (𝓞 L) (𝓞 M) y : 𝓞 M) : M) = algebraMap L M (y : L) := rfl

theorem eq_one_of_mem_inertia
    (K L K' M : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Field K'] [NumberField K']
    [Field M] [NumberField M]
    [Algebra K L] [Algebra K K'] [Algebra K M] [Algebra L M] [Algebra K' M]
    [IsScalarTower K L M] [IsScalarTower K K' M] [IsGalois K L]
    (hcomp : ∀ x : M, x ∈ Algebra.adjoin K' (Set.range (algebraMap L M)))
    (v : HeightOneSpectrum (𝓞 K))
    (hv : ∀ w : v.Extension (𝓞 L), Ideal.ramificationIdx' v.asIdeal w.1.asIdeal = 1)
    (𝔳 : v.Extension (𝓞 K')) (𝔴 : 𝔳.1.Extension (𝓞 M))
    (σ : M ≃ₐ[K'] M) (hσ : σ ∈ 𝔴.1.asIdeal.inertia (M ≃ₐ[K'] M)) : σ = 1 := by
  classical
  let σK : M ≃ₐ[K] M := σ.restrictScalars K
  let τ : L ≃ₐ[K] L := σK.restrictNormal L
  have hτ : ∀ y : L, algebraMap L M (τ y) = σ (algebraMap L M y) := fun y =>
    AlgEquiv.restrictNormal_commutes σK L y

  let W : Ideal (𝓞 L) := 𝔴.1.asIdeal.under (𝓞 L)
  have hWv : W.under (𝓞 K) = v.asIdeal := by
    have h1 : W.under (𝓞 K) = 𝔴.1.asIdeal.under (𝓞 K) := Ideal.under_under _
    have h2 : (𝔴.1.asIdeal.under (𝓞 K')).under (𝓞 K) = 𝔴.1.asIdeal.under (𝓞 K) :=
      Ideal.under_under _
    have h3 : 𝔴.1.asIdeal.under (𝓞 K') = 𝔳.1.asIdeal := by
      have := congrArg HeightOneSpectrum.asIdeal 𝔴.2
      simpa only [HeightOneSpectrum.under_asIdeal] using this
    have h4 : 𝔳.1.asIdeal.under (𝓞 K) = v.asIdeal := by
      have := congrArg HeightOneSpectrum.asIdeal 𝔳.2
      simpa only [HeightOneSpectrum.under_asIdeal] using this
    rw [h1, ← h2, h3, h4]
  haveI : W.IsPrime := Ideal.IsPrime.under (𝓞 L) 𝔴.1.asIdeal
  haveI hWover : W.LiesOver v.asIdeal := ⟨hWv.symm⟩
  have hWne : W ≠ ⊥ := Ideal.ne_bot_of_liesOver_of_ne_bot v.ne_bot W
  let w : HeightOneSpectrum (𝓞 L) := ⟨W, inferInstance, hWne⟩
  have hw : w.under (𝓞 K) = v := HeightOneSpectrum.ext_iff.mpr hWv
  have he1 : Ideal.ramificationIdx' v.asIdeal W = 1 := hv ⟨w, hw⟩
  haveI : W.IsMaximal := w.isMaximal
  haveI : v.asIdeal.IsMaximal := v.isMaximal
  haveI : Algebra.IsSeparable (𝓞 K ⧸ v.asIdeal) (𝓞 L ⧸ W) := isSeparable_residueField K L _ _
  have hcard : Nat.card (W.inertia (L ≃ₐ[K] L)) = 1 := by
    rw [Ideal.card_inertia_eq_ramificationIdxIn (G := L ≃ₐ[K] L) v.asIdeal W,
      Ideal.ramificationIdxIn_eq_ramificationIdx v.asIdeal W (L ≃ₐ[K] L),
      ← Ideal.ramificationIdx'_eq_ramificationIdx (p := v.asIdeal) (q := W) v.ne_bot, he1]
  have hτmem : τ ∈ W.inertia (L ≃ₐ[K] L) := by
    intro y
    show algebraMap (𝓞 L) (𝓞 M) (τ • y - y) ∈ 𝔴.1.asIdeal
    have hmap : algebraMap (𝓞 L) (𝓞 M) (τ • y) = σ • algebraMap (𝓞 L) (𝓞 M) y := by
      apply RingOfIntegers.ext
      simp only [coe_algebraMap_ringOfIntegers, coe_smul_ringOfIntegers]
      exact hτ y
    rw [map_sub, hmap]
    exact hσ _
  have hτ1 : τ = 1 := by
    haveI : Subsingleton (W.inertia (L ≃ₐ[K] L)) := (Nat.card_eq_one_iff_unique.mp hcard).1
    have := Subsingleton.elim (⟨τ, hτmem⟩ : W.inertia (L ≃ₐ[K] L)) ⟨1, one_mem _⟩
    exact congrArg Subtype.val this
  have hfix : ∀ y : L, σ (algebraMap L M y) = algebraMap L M y := fun y => by
    rw [← hτ, hτ1, AlgEquiv.one_apply]
  have hle : Algebra.adjoin K' (Set.range (algebraMap L M)) ≤
      AlgHom.equalizer (σ : M →ₐ[K'] M) (AlgHom.id K' M) := by
    refine Algebra.adjoin_le ?_
    rintro _ ⟨y, rfl⟩
    simpa [AlgHom.mem_equalizer] using hfix y
  ext x
  simpa [AlgHom.mem_equalizer] using hle (hcomp x)

end CMPAux

open CMPAux in

theorem solution
    (K L K' M : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Field K'] [NumberField K']
    [Field M] [NumberField M]
    [Algebra K L] [Algebra K K'] [Algebra K M] [Algebra L M] [Algebra K' M]
    [IsScalarTower K L M] [IsScalarTower K K' M] [IsGalois K L]
    (hdisj : Module.finrank K' M = Module.finrank K L)
    (hcomp : ∀ x : M, x ∈ Algebra.adjoin K' (Set.range (algebraMap L M)))
    (v : HeightOneSpectrum (𝓞 K))
    (hv : ∀ w : v.Extension (𝓞 L), Ideal.ramificationIdx' v.asIdeal w.1.asIdeal = 1)
    (𝔳 : v.Extension (𝓞 K')) (𝔴 : 𝔳.1.Extension (𝓞 M)) :
    Ideal.ramificationIdx' 𝔳.1.asIdeal 𝔴.1.asIdeal = 1 ∧
      Ideal.inertiaDeg' 𝔳.1.asIdeal 𝔴.1.asIdeal ∣ Module.finrank K L := by
  classical
  haveI : IsGalois K' M := isGalois_of_adjoin_range K L K' M hcomp
  haveI : (𝔴.1.asIdeal).IsMaximal := 𝔴.1.isMaximal
  haveI : (𝔳.1.asIdeal).IsMaximal := 𝔳.1.isMaximal
  haveI hPp : (𝔴.1.asIdeal).LiesOver 𝔳.1.asIdeal := ⟨by
    have h := congrArg HeightOneSpectrum.asIdeal 𝔴.2
    simp only [HeightOneSpectrum.under_asIdeal] at h
    exact h.symm⟩
  haveI : Algebra.IsSeparable (𝓞 K' ⧸ 𝔳.1.asIdeal) (𝓞 M ⧸ 𝔴.1.asIdeal) :=
    isSeparable_residueField K' M _ _
  have hI : (𝔴.1.asIdeal).inertia (M ≃ₐ[K'] M) = ⊥ := by
    rw [eq_bot_iff]
    intro σ hσ
    rw [Subgroup.mem_bot]
    exact eq_one_of_mem_inertia K L K' M hcomp v hv 𝔳 𝔴 σ hσ
  have hcard1 : Nat.card ((𝔴.1.asIdeal).inertia (M ≃ₐ[K'] M)) = 1 := by
    rw [hI]; exact Subgroup.card_bot
  refine ⟨?_, ?_⟩
  · rw [Ideal.ramificationIdx'_eq_ramificationIdx (p := 𝔳.1.asIdeal) (q := 𝔴.1.asIdeal) 𝔳.1.ne_bot,
      ← Ideal.ramificationIdxIn_eq_ramificationIdx 𝔳.1.asIdeal 𝔴.1.asIdeal (M ≃ₐ[K'] M),
      ← Ideal.card_inertia_eq_ramificationIdxIn (G := M ≃ₐ[K'] M) 𝔳.1.asIdeal 𝔴.1.asIdeal, hcard1]
  · have hfund := Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn 𝔳.1.asIdeal (𝓞 M)
      (M ≃ₐ[K'] M)
    rw [IsGaloisGroup.card_eq_finrank (M ≃ₐ[K'] M) K' M, hdisj,
      Ideal.inertiaDegIn_eq_inertiaDeg 𝔳.1.asIdeal 𝔴.1.asIdeal (M ≃ₐ[K'] M),
      ← Ideal.inertiaDeg'_eq_inertiaDeg (p := 𝔳.1.asIdeal) (q := 𝔴.1.asIdeal)] at hfund
    exact Dvd.intro_left _ ((mul_assoc _ _ _).trans hfund)
