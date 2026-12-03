import Definitions.Def_Mathlib_Algebra_Algebra_Hom
import Definitions.Def_Mathlib_RingTheory_Localization_BaseChange
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Order.Quantale
import Mathlib.AlgebraicGeometry.Morphisms.FormallyUnramified
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.NumberField.Ideal.Basic
import Mathlib.Order.Category.Semilat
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
namespace P2MW.S_IsDedekindDomain_HeightOneSpectrum_inertiaDeg_eq_one_of_inertiaDeg_eq_two_of_finrank_eq_two_of_baseChange

set_option autoImplicit false

open NumberField IsDedekindDomain IsDedekindDomain.HeightOneSpectrum
open scoped Polynomial

namespace UQAux

theorem eq_top_of_forall_mem {K L K' M : Type} [Field K] [Field L] [Field K'] [Field M]
    [Algebra K L] [Algebra K K'] [Algebra K M] [Algebra L M] [Algebra K' M] [IsScalarTower K K' M]
    (hcomp : ∀ x : M, x ∈ Algebra.adjoin K' (Set.range (algebraMap L M)))
    (S : Subalgebra K M) (hK' : ∀ k : K', algebraMap K' M k ∈ S) (hL : ∀ y : L, algebraMap L M y ∈ S) :
    S = ⊤ := by
  let S' : Subalgebra K' M :=
    { carrier := S
      mul_mem' := fun ha hb => S.mul_mem ha hb
      one_mem' := S.one_mem
      add_mem' := fun ha hb => S.add_mem ha hb
      zero_mem' := S.zero_mem
      algebraMap_mem' := hK' }
  have h : Algebra.adjoin K' (Set.range (algebraMap L M)) ≤ S' :=
    Algebra.adjoin_le (by rintro _ ⟨y, rfl⟩; exact hL y)
  rw [eq_top_iff]
  intro x _
  exact h (hcomp x)

theorem normal_of_compositum (K L K' M : Type) [Field K] [Field L] [Field K'] [Field M]
    [Algebra K L] [Algebra K K'] [Algebra K M] [Algebra L M] [Algebra K' M]
    [IsScalarTower K L M] [IsScalarTower K K' M] [Normal K L] [Normal K K']
    (hcomp : ∀ x : M, x ∈ Algebra.adjoin K' (Set.range (algebraMap L M))) : Normal K M := by
  let fL : L →ₐ[K] M := IsScalarTower.toAlgHom K L M
  let fK : K' →ₐ[K] M := IsScalarTower.toAlgHom K K' M
  haveI hnL : Normal K fL.fieldRange := Normal.of_algEquiv (AlgEquiv.ofInjectiveField fL)
  haveI hnK : Normal K fK.fieldRange := Normal.of_algEquiv (AlgEquiv.ofInjectiveField fK)
  have htop : fL.fieldRange ⊔ fK.fieldRange = ⊤ := by
    have h := eq_top_of_forall_mem hcomp (fL.fieldRange ⊔ fK.fieldRange).toSubalgebra
      (fun k => (le_sup_right : fK.fieldRange ≤ fL.fieldRange ⊔ fK.fieldRange) ⟨k, rfl⟩)
      (fun y => (le_sup_left : fL.fieldRange ≤ fL.fieldRange ⊔ fK.fieldRange) ⟨y, rfl⟩)
    rw [eq_top_iff]
    intro x _
    have hx : x ∈ (fL.fieldRange ⊔ fK.fieldRange).toSubalgebra := by rw [h]; trivial
    exact hx
  haveI : Normal K (fL.fieldRange ⊔ fK.fieldRange : IntermediateField K M) :=
    IntermediateField.normal_sup K M _ _
  exact Normal.of_algEquiv ((IntermediateField.equivOfEq htop).trans IntermediateField.topEquiv)

theorem mul_self_eq_one (K L K' M : Type) [Field K] [Field L] [Field K'] [Field M]
    [Algebra K L] [Algebra K K'] [Algebra K M] [Algebra L M] [Algebra K' M]
    [IsScalarTower K L M] [IsScalarTower K K' M]
    [FiniteDimensional K L] [IsGalois K L] [FiniteDimensional K K'] [IsGalois K K']
    (hL : Module.finrank K L = 2) (hK' : Module.finrank K K' = 2)
    (hcomp : ∀ x : M, x ∈ Algebra.adjoin K' (Set.range (algebraMap L M))) (σ : M ≃ₐ[K] M) :
    σ * σ = 1 := by
  have hL1 : (σ * σ).restrictNormal L = 1 := by
    show AlgEquiv.restrictNormalHom L (σ * σ) = 1
    rw [map_mul, ← sq, ← hL, ← IsGalois.card_aut_eq_finrank K L]
    exact pow_card_eq_one'
  have hK1 : (σ * σ).restrictNormal K' = 1 := by
    show AlgEquiv.restrictNormalHom K' (σ * σ) = 1
    rw [map_mul, ← sq, ← hK', ← IsGalois.card_aut_eq_finrank K K']
    exact pow_card_eq_one'
  have hLfix : ∀ y : L, (σ * σ) (algebraMap L M y) = algebraMap L M y := fun y => by
    rw [← AlgEquiv.restrictNormal_commutes (σ * σ) L y, hL1, AlgEquiv.one_apply]
  have hKfix : ∀ k : K', (σ * σ) (algebraMap K' M k) = algebraMap K' M k := fun k => by
    rw [← AlgEquiv.restrictNormal_commutes (σ * σ) K' k, hK1, AlgEquiv.one_apply]
  have htop := eq_top_of_forall_mem hcomp
    (AlgHom.equalizer ((σ * σ : M ≃ₐ[K] M) : M →ₐ[K] M) (AlgHom.id K M))
    (fun k => by simpa [AlgHom.mem_equalizer] using hKfix k)
    (fun y => by simpa [AlgHom.mem_equalizer] using hLfix y)
  ext x
  have hx : x ∈ AlgHom.equalizer ((σ * σ : M ≃ₐ[K] M) : M →ₐ[K] M) (AlgHom.id K M) := by
    rw [htop]; trivial
  simpa [AlgHom.mem_equalizer] using hx

end UQAux

attribute [local instance] Ideal.Quotient.field in

theorem solution
    (K L K' M : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Field K'] [NumberField K']
    [Field M] [NumberField M]
    [Algebra K L] [Algebra K K'] [Algebra K M] [Algebra L M] [Algebra K' M]
    [IsScalarTower K L M] [IsScalarTower K K' M] [IsGalois K L]
    (hL : Module.finrank K L = 2) (hK' : Module.finrank K K' = 2)
    (hdisj : Module.finrank K' M = Module.finrank K L)
    (hcomp : ∀ x : M, x ∈ Algebra.adjoin K' (Set.range (algebraMap L M)))
    (v : HeightOneSpectrum (𝓞 K))
    (hv : ∀ w : v.Extension (𝓞 L), Ideal.ramificationIdx' v.asIdeal w.1.asIdeal = 1)
    (𝔳 : v.Extension (𝓞 K')) (h𝔳 : Ideal.inertiaDeg' v.asIdeal 𝔳.1.asIdeal = 2)
    (𝔴 : 𝔳.1.Extension (𝓞 M)) :
    Ideal.inertiaDeg' 𝔳.1.asIdeal 𝔴.1.asIdeal = 1 := by
  classical

  haveI : FiniteDimensional K K' := Module.finite_of_finrank_eq_succ hK'
  haveI : Algebra.IsQuadraticExtension K K' := ⟨hK'⟩
  haveI : IsGalois K K' := Algebra.IsQuadraticExtension.isGalois K K'
  haveI : FiniteDimensional K' M := Module.finite_of_finrank_eq_succ (hdisj.trans hL)
  haveI : FiniteDimensional K M := Module.Finite.trans K' M
  haveI : Normal K M := UQAux.normal_of_compositum K L K' M hcomp
  haveI : IsGalois K M := IsGalois.mk

  haveI : (𝔴.1.asIdeal).IsMaximal := 𝔴.1.isMaximal
  haveI : (𝔳.1.asIdeal).IsMaximal := 𝔳.1.isMaximal
  haveI : (v.asIdeal).IsMaximal := v.isMaximal
  haveI hPq : (𝔴.1.asIdeal).LiesOver 𝔳.1.asIdeal := ⟨by
    have h := congrArg HeightOneSpectrum.asIdeal 𝔴.2
    simp only [HeightOneSpectrum.under_asIdeal] at h
    exact h.symm⟩
  haveI hqp : (𝔳.1.asIdeal).LiesOver v.asIdeal := ⟨by
    have h := congrArg HeightOneSpectrum.asIdeal 𝔳.2
    simp only [HeightOneSpectrum.under_asIdeal] at h
    exact h.symm⟩
  haveI hPp : (𝔴.1.asIdeal).LiesOver v.asIdeal := Ideal.LiesOver.trans 𝔴.1.asIdeal 𝔳.1.asIdeal v.asIdeal

  have hexp : ∀ τ : ((𝓞 M ⧸ 𝔴.1.asIdeal) ≃ₐ[𝓞 K ⧸ v.asIdeal] (𝓞 M ⧸ 𝔴.1.asIdeal)), τ ^ 2 = 1 := by
    intro τ
    obtain ⟨σ, rfl⟩ := Ideal.Quotient.stabilizerHom_surjective (M ≃ₐ[K] M) v.asIdeal 𝔴.1.asIdeal τ
    have hσ : σ ^ 2 = 1 := Subtype.ext (by
      rw [Subgroup.coe_pow, sq, Subgroup.coe_one]
      exact UQAux.mul_self_eq_one K L K' M hL hK' hcomp σ.1)
    rw [← map_pow, hσ, map_one]
  have hdvd : Ideal.inertiaDeg' v.asIdeal 𝔴.1.asIdeal ∣ 2 := by
    rw [Ideal.inertiaDeg_algebraMap,
      ← IsGalois.card_aut_eq_finrank (𝓞 K ⧸ v.asIdeal) (𝓞 M ⧸ 𝔴.1.asIdeal), ← IsCyclic.exponent_eq_card]
    exact Monoid.exponent_dvd_of_forall_pow_eq_one hexp

  rw [Ideal.inertiaDeg_algebra_tower v.asIdeal 𝔳.1.asIdeal 𝔴.1.asIdeal, h𝔳] at hdvd
  have hpos : 0 < Ideal.inertiaDeg' 𝔳.1.asIdeal 𝔴.1.asIdeal := Ideal.inertiaDeg'_pos 𝔳.1.asIdeal 𝔴.1.asIdeal
  have hle : 2 * Ideal.inertiaDeg' 𝔳.1.asIdeal 𝔴.1.asIdeal ≤ 2 := Nat.le_of_dvd two_pos hdvd
  omega
