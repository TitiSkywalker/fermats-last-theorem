import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.GroupTheory.IsPerfect
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.AdicCompletion.Algebra
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib
import Definitions.Def_ModularCurve_UVCrossingModel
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
namespace P2MW.S_IsLocalRing_exists_ringHom_ringEquiv_adicCompletion_uvCrossingModel_of_ringEquiv

set_option autoImplicit false

open IsLocalRing ModularCurve ModularCurve.UVCrossingModel

namespace M3cC2

section functorial

variable {R S : Type*} [CommRing R] [CommRing S] (I : Ideal R) (J : Ideal S)

lemma pow_le_comap (g : R →+* S) (hg : I.map g ≤ J) (n : ℕ) : I ^ n ≤ (J ^ n).comap g := by
  rw [← Ideal.map_le_iff_le_comap, Ideal.map_pow]
  exact Ideal.pow_right_mono hg n

lemma complMap_compat (g : R →+* S) (hg : I.map g ≤ J) :
    ∀ {m n : ℕ} (hle : m ≤ n), (Ideal.Quotient.factorPow J hle).comp
      ((Ideal.quotientMap (J ^ n) g (pow_le_comap I J g hg n)).comp (AdicCompletion.evalₐ I n).toRingHom) =
      (Ideal.quotientMap (J ^ m) g (pow_le_comap I J g hg m)).comp (AdicCompletion.evalₐ I m).toRingHom := by
  intro m n hle
  ext x
  obtain ⟨y, rfl⟩ := AdicCompletion.mk_surjective I R x
  simp only [RingHom.coe_comp, Function.comp_apply, AlgHom.toRingHom_eq_coe, AlgHom.coe_toRingHom,
    AdicCompletion.evalₐ_mk, Ideal.quotientMap_mk, Ideal.Quotient.factor_mk]
  rw [Ideal.Quotient.eq, ← map_sub]
  have : y.val n - y.val m ∈ I ^ m := by
    rw [← Ideal.Quotient.eq]; exact AdicCompletion.Ideal.mk_eq_mk I hle y
  exact pow_le_comap I J g hg m this

noncomputable def complMap (g : R →+* S) (hg : I.map g ≤ J) : AdicCompletion I R →+* AdicCompletion J S :=
  AdicCompletion.liftRingHom J
    (fun n => (Ideal.quotientMap (J ^ n) g (pow_le_comap I J g hg n)).comp (AdicCompletion.evalₐ I n).toRingHom)
    (complMap_compat I J g hg)

lemma evalₐ_complMap (g : R →+* S) (hg : I.map g ≤ J) (n : ℕ) (x : AdicCompletion I R) :
    AdicCompletion.evalₐ J n (complMap I J g hg x) =
      Ideal.quotientMap (J ^ n) g (pow_le_comap I J g hg n) (AdicCompletion.evalₐ I n x) := by
  unfold complMap
  exact AdicCompletion.evalₐ_liftRingHom J _ (complMap_compat I J g hg) n x

lemma complMap_of (g : R →+* S) (hg : I.map g ≤ J) (r : R) :
    complMap I J g hg (AdicCompletion.of I R r) = AdicCompletion.of J S (g r) := by
  apply AdicCompletion.ext_evalₐ
  intro n
  rw [evalₐ_complMap, AdicCompletion.evalₐ_of, AdicCompletion.evalₐ_of, Ideal.quotientMap_mk]

end functorial

section equiv

variable {R S : Type*} [CommRing R] [CommRing S] (I : Ideal R) (J : Ideal S)

noncomputable def complEquiv (θ : R ≃+* S) (h₁ : I.map θ.toRingHom ≤ J) (h₂ : J.map θ.symm.toRingHom ≤ I) :
    AdicCompletion I R ≃+* AdicCompletion J S :=
  RingEquiv.ofRingHom (complMap I J θ.toRingHom h₁) (complMap J I θ.symm.toRingHom h₂)
    (RingHom.ext fun x => by
      apply AdicCompletion.ext_evalₐ
      intro n
      simp only [RingHom.coe_comp, Function.comp_apply, RingHom.id_apply, evalₐ_complMap]
      obtain ⟨a, ha⟩ := Ideal.Quotient.mk_surjective (AdicCompletion.evalₐ J n x)
      rw [← ha, Ideal.quotientMap_mk, Ideal.quotientMap_mk]
      simp)
    (RingHom.ext fun x => by
      apply AdicCompletion.ext_evalₐ
      intro n
      simp only [RingHom.coe_comp, Function.comp_apply, RingHom.id_apply, evalₐ_complMap]
      obtain ⟨a, ha⟩ := Ideal.Quotient.mk_surjective (AdicCompletion.evalₐ I n x)
      rw [← ha, Ideal.quotientMap_mk, Ideal.quotientMap_mk]
      simp)

lemma complEquiv_of (θ : R ≃+* S) (h₁ : I.map θ.toRingHom ≤ J) (h₂ : J.map θ.symm.toRingHom ≤ I) (r : R) :
    complEquiv I J θ h₁ h₂ (AdicCompletion.of I R r) = AdicCompletion.of J S (θ r) :=
  complMap_of I J θ.toRingHom h₁ r

end equiv

end M3cC2

open M3cC2 in
theorem solution
    {A₀ : Type} [CommRing A₀] [IsLocalRing A₀] (ϖ₀ : A₀) (w : ℕ)
    {R : Type} [CommRing R] [IsLocalRing R] (b : A₀ →+* R)
    (e : AdicCompletion (maximalIdeal R) R ≃+*
      UVCrossingModel (AdicCompletion (maximalIdeal A₀) A₀)
        ((algebraMap A₀ (AdicCompletion (maximalIdeal A₀) A₀) ϖ₀) ^ w))
    (he : ∀ a : A₀,
      e (algebraMap R (AdicCompletion (maximalIdeal R) R) (b a)) =
        const ((algebraMap A₀ (AdicCompletion (maximalIdeal A₀) A₀) ϖ₀) ^ w)
          (algebraMap A₀ (AdicCompletion (maximalIdeal A₀) A₀) a))
    {N : Type} [CommRing N] [IsLocalRing N] (θ : R ≃+* N) :
    let Â₀ := AdicCompletion (maximalIdeal A₀) A₀
    ∃ (σ : Â₀ →+* AdicCompletion (maximalIdeal N) N)
      (ι : AdicCompletion (maximalIdeal N) N ≃+* UVCrossingModel Â₀ ((algebraMap A₀ Â₀ ϖ₀) ^ w)),
      (∀ a : A₀, σ (algebraMap A₀ Â₀ a) = algebraMap N (AdicCompletion (maximalIdeal N) N) (θ (b a))) ∧
      (∀ o : Â₀, ι (σ o) = const ((algebraMap A₀ Â₀ ϖ₀) ^ w) o) ∧
      (∀ r : R, ι (algebraMap N (AdicCompletion (maximalIdeal N) N) (θ r)) =
        e (algebraMap R (AdicCompletion (maximalIdeal R) R) r)) := by
  intro Â₀

  have hunit : ∀ r : R, IsUnit (θ r) → IsUnit r := fun r h => by
    simpa using h.map θ.symm.toRingHom
  have hunit' : ∀ s : N, IsUnit (θ.symm s) → IsUnit s := fun s h => by
    simpa using h.map θ.toRingHom
  have h₁ : (maximalIdeal R).map θ.toRingHom ≤ maximalIdeal N := by
    rw [Ideal.map_le_iff_le_comap]
    intro r hr
    rw [Ideal.mem_comap, mem_maximalIdeal, mem_nonunits_iff]
    exact fun hu => ((mem_maximalIdeal _).mp hr) (hunit r hu)
  have h₂ : (maximalIdeal N).map θ.symm.toRingHom ≤ maximalIdeal R := by
    rw [Ideal.map_le_iff_le_comap]
    intro s hs
    rw [Ideal.mem_comap, mem_maximalIdeal, mem_nonunits_iff]
    exact fun hu => ((mem_maximalIdeal _).mp hs) (hunit' s hu)
  let T := complEquiv (maximalIdeal R) (maximalIdeal N) θ h₁ h₂
  have hT : ∀ r : R, T (algebraMap R _ r) = algebraMap N _ (θ r) := fun r =>
    complEquiv_of (maximalIdeal R) (maximalIdeal N) θ h₁ h₂ r
  let ι : AdicCompletion (maximalIdeal N) N ≃+* UVCrossingModel Â₀ ((algebraMap A₀ Â₀ ϖ₀) ^ w) :=
    T.symm.trans e
  have hι : ∀ r : R, ι (algebraMap N _ (θ r)) = e (algebraMap R _ r) := fun r => by
    show e (T.symm (algebraMap N _ (θ r))) = _
    rw [← hT, RingEquiv.symm_apply_apply]
  let σ : Â₀ →+* AdicCompletion (maximalIdeal N) N :=
    ι.symm.toRingHom.comp (constHom ((algebraMap A₀ Â₀ ϖ₀) ^ w))
  have hσ : ∀ o, σ o = ι.symm (const ((algebraMap A₀ Â₀ ϖ₀) ^ w) o) := fun o => rfl
  refine ⟨σ, ι, fun a => ?_, fun o => ?_, hι⟩
  · rw [hσ, RingEquiv.symm_apply_eq, hι, he]
  · rw [hσ, RingEquiv.apply_symm_apply]
