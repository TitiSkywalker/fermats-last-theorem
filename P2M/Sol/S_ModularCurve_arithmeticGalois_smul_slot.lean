import Definitions.Def_ModularCurve_PhiGen
import Definitions.Def_ModularCurve_QAdicPlace
import Definitions.Def_AlgebraicCurve_BaseChangeGalois
import Definitions.Def_ModularCurve_ArithmeticGalois
import Definitions.Def_ModularCurve_CoeffSemilinearAut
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
namespace P2MW.S_ModularCurve_arithmeticGalois_smul_slot

set_option autoImplicit false

open ModularCurve AlgebraicCurve

namespace JacJ9Slot

section Bricks

variable {R S : Type*} [CommRing R] [CommRing S]

private theorem coeffMap_qTwist (f : R →+* S) (u : Rˣ) (x : LaurentSeries R) :
    coeffMap f (qTwist u x) = qTwist (Units.map (f : R →* S) u) (coeffMap f x) := by
  ext k
  rw [coeffMap_coeff, qTwist_coeff, qTwist_coeff, coeffMap_coeff, map_mul, ← map_zpow,
    Units.coe_map]
  rfl

private theorem order_coeffMap {f : R →+* S} (hf : Function.Injective f) (x : LaurentSeries R) :
    (coeffMap f x).order = x.order := by
  by_cases hx : x = 0
  · subst hx
    simp
  have hx' : x.coeff x.order ≠ 0 := fun h => hx (HahnSeries.coeff_order_eq_zero.mp h)
  have hfx : coeffMap f x ≠ 0 := fun h => hx' (hf (((coeffMap_coeff f x x.order).symm.trans
    ((congrArg (fun y : LaurentSeries S => y.coeff x.order) h).trans HahnSeries.coeff_zero)).trans
      (map_zero f).symm))
  have hfx' : (coeffMap f x).coeff (coeffMap f x).order ≠ 0 := fun h =>
    hfx (HahnSeries.coeff_order_eq_zero.mp h)
  apply le_antisymm
  · apply HahnSeries.order_le_of_coeff_ne_zero
    rw [coeffMap_coeff]
    exact fun h => hx' (hf (h.trans (map_zero f).symm))
  · apply HahnSeries.order_le_of_coeff_ne_zero
    intro h
    apply hfx'
    rw [coeffMap_coeff, h, map_zero]

private theorem unitsMap_zeta_pow {K : Type*} [Field K] [Algebra ℚ K] (ζ : Kˣ) (a b c : ℕ)
    (σ : K ≃ₐ[ℚ] K) (hσ : σ (ζ : K) = (ζ : K) ^ c) :
    Units.map ((σ : K →+* K) : K →* K) (ζ ^ (b * a)) = ζ ^ (c * b * a) := by
  ext
  rw [Units.coe_map, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val, MonoidHom.coe_coe,
    map_pow]
  change (σ (ζ : K)) ^ (b * a) = (ζ : K) ^ (c * b * a)
  rw [hσ, ← pow_mul, mul_assoc]

end Bricks

section Conj

variable {K : Type*} [Field K] [Algebra ℚ K] (F₀ : IntermediateField ℚ (LaurentSeries ℚ))

private theorem arithmeticRingAut_symm_algebraMap (σ : K ≃ₐ[ℚ] K) (r : K) :
    (arithmeticRingAut F₀ σ).symm (algebraMap K (laurentBaseChange K F₀) r)
      = algebraMap K (laurentBaseChange K F₀) (σ.symm r) := by
  rw [RingEquiv.symm_apply_eq, arithmeticRingAut_algebraMap, AlgEquiv.apply_symm_apply]

private theorem symm_coeffEmb (σ : K ≃ₐ[ℚ] K) (y : LaurentSeries ℚ)
    (hy : coeffEmb K y ∈ laurentBaseChange K F₀) :
    (arithmeticRingAut F₀ σ).symm ⟨coeffEmb K y, hy⟩ = ⟨coeffEmb K y, hy⟩ :=
  Subtype.ext <| by
    show coeffMap (σ.symm : K →+* K) (coeffEmb K y) = coeffEmb K y
    exact coeffMap_coeffEmb σ.symm y

private noncomputable def conjChart (σ : K ≃ₐ[ℚ] K)
    (ι : laurentBaseChange K F₀ →ₐ[K] LaurentSeries K) :
    laurentBaseChange K F₀ →ₐ[K] LaurentSeries K :=
  AlgHom.mk
    ((coeffMap (σ : K →+* K)).comp (ι.toRingHom.comp (arithmeticRingAut F₀ σ).symm.toRingHom))
    fun r => by
      show coeffMap (σ : K →+* K) (ι ((arithmeticRingAut F₀ σ).symm
        (algebraMap K (laurentBaseChange K F₀) r))) = algebraMap K (LaurentSeries K) r
      rw [arithmeticRingAut_symm_algebraMap, AlgHom.commutes, coeffMap_algebraMap]
      show algebraMap K (LaurentSeries K) (σ (σ.symm r)) = algebraMap K (LaurentSeries K) r
      rw [AlgEquiv.apply_symm_apply]

private theorem conjChart_apply (σ : K ≃ₐ[ℚ] K)
    (ι : laurentBaseChange K F₀ →ₐ[K] LaurentSeries K) (x : laurentBaseChange K F₀) :
    conjChart F₀ σ ι x = coeffMap (σ : K →+* K) (ι ((arithmeticRingAut F₀ σ).symm x)) :=
  rfl

end Conj

end JacJ9Slot

theorem solution (K : Type*) [Field K] [Algebra ℚ K] (N : ℕ) [NeZero N]
    (ζ : Kˣ) (a b c : ℕ) [NeZero a]
    (σ : K ≃ₐ[ℚ] K) (hσ : σ (ζ : K) = (ζ : K) ^ c)
    (ι : laurentBaseChange K (modularFunctionFieldFull N) →ₐ[K] LaurentSeries K)
    (hι₁ : ι ⟨coeffEmb K jq, coeffEmb_mem_laurentBaseChange K (jq_mem_full N)⟩ =
        qExpand K N (coeffEmb K jq))
    (hι₂ : ι ⟨coeffEmb K (jqN N), coeffEmb_mem_laurentBaseChange K (jqd_mem_full N (dvd_refl N))⟩ =
        qExpand K (a * a) (qTwist (ζ ^ (b * a)) (coeffEmb K jq)))
    (w : Place K (laurentBaseChange K (modularFunctionFieldFull N))) (γ : ℤ)
    (hw : ∀ x, w.ord x * γ = (ι x).order) :
    ∃ ι' : laurentBaseChange K (modularFunctionFieldFull N) →ₐ[K] LaurentSeries K,
      ι' ⟨coeffEmb K jq, coeffEmb_mem_laurentBaseChange K (jq_mem_full N)⟩ =
          qExpand K N (coeffEmb K jq) ∧
      ι' ⟨coeffEmb K (jqN N), coeffEmb_mem_laurentBaseChange K (jqd_mem_full N (dvd_refl N))⟩ =
          qExpand K (a * a) (qTwist (ζ ^ (c * b * a)) (coeffEmb K jq)) ∧
      ∀ x, (arithmeticGalois (modularFunctionFieldFull N) σ • w).ord x * γ = (ι' x).order := by
  refine ⟨JacJ9Slot.conjChart (modularFunctionFieldFull N) σ ι, ?_, ?_, ?_⟩
  · rw [JacJ9Slot.conjChart_apply, JacJ9Slot.symm_coeffEmb, hι₁,
      coeffSemilinearAut.coeffMap_qExpand, coeffMap_coeffEmb]
  · rw [JacJ9Slot.conjChart_apply, JacJ9Slot.symm_coeffEmb, hι₂,
      coeffSemilinearAut.coeffMap_qExpand, JacJ9Slot.coeffMap_qTwist, coeffMap_coeffEmb,
      JacJ9Slot.unitsMap_zeta_pow ζ a b c σ hσ]
  · intro x
    have h := SemilinearAut.ord_smul (arithmeticGalois (modularFunctionFieldFull N) σ) w
      ((arithmeticRingAut (modularFunctionFieldFull N) σ).symm x)
    rw [SemilinearAut.smul_def, toRingAut_arithmeticGalois, RingEquiv.apply_symm_apply] at h
    rw [h, hw, JacJ9Slot.conjChart_apply, JacJ9Slot.order_coeffMap (σ : K →+* K).injective]
