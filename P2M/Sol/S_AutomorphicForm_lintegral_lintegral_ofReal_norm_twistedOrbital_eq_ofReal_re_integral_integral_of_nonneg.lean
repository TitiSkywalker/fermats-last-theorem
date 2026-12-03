import Definitions.Def_AutomorphicForm_AdelicLsXi
import Definitions.Def_AutomorphicForm_SigmaAdelicAction
import Definitions.Def_Mathlib_IsModuleTopology
import Definitions.Def_NumberField_AdelicBox
import Definitions.Def_NumberField_AdelicLevel
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Topology.Category.TopCommRingCat
import Definitions.Def_M4aHerbrand_IdeleClassVocab
import Definitions.Def_NumberField_AdelicHaar
import Mathlib
import Definitions.Def_M4aHerbrand_ModuleTopologyBridge
import Definitions.Def_HaarQuotient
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
namespace P2MW.S_AutomorphicForm_lintegral_lintegral_ofReal_norm_twistedOrbital_eq_ofReal_re_integral_integral_of_nonneg

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicBox NumberField.AdelicHaar
open IsDedekindDomain
open scoped TensorProduct Pointwise ComplexConjugate

attribute [local instance] NumberField.AdelicHaar.glBorel

namespace K42P3B

open MeasureTheory Topology NumberField AutomorphicForm

theorem bridge {X Z : Type*} [MeasurableSpace X] [MeasurableSpace Z] (μ : Measure X) (ν : Measure Z)
    (F : X → Z → ℂ) (hre : ∀ x z, 0 ≤ (F x z).re) (him : ∀ x z, (F x z).im = 0)
    (hin : ∀ x, Integrable (F x) ν) (hout : Integrable (fun x => ∫ z, F x z ∂ν) μ) :
    (∫⁻ x, (∫⁻ z, ENNReal.ofReal ‖F x z‖ ∂ν) ∂μ) = ENNReal.ofReal (∫ x, (∫ z, F x z ∂ν) ∂μ).re := by
  have hnorm : ∀ x z, ‖F x z‖ = (F x z).re := by
    intro x z
    have h : F x z = ((F x z).re : ℂ) := Complex.ext rfl (by simp [him x z])
    rw [h, Complex.norm_real, Real.norm_of_nonneg (hre x z), Complex.ofReal_re]
  have hre_int : ∀ x, ∫ z, (F x z).re ∂ν = (∫ z, F x z ∂ν).re := by
    intro x
    have h := integral_re (hin x)
    simp only [RCLike.re_to_complex] at h
    exact h
  have hin_re : ∀ x, Integrable (fun z => (F x z).re) ν := by
    intro x
    have h := (hin x).re
    simp only [RCLike.re_to_complex] at h
    exact h
  have hinner : ∀ x, (∫⁻ z, ENNReal.ofReal ‖F x z‖ ∂ν) = ENNReal.ofReal (∫ z, F x z ∂ν).re := by
    intro x
    simp_rw [hnorm x]
    rw [← ofReal_integral_eq_lintegral_ofReal (hin_re x) (ae_of_all _ (hre x)), hre_int]
  rw [lintegral_congr hinner]
  have hg0 : ∀ x, 0 ≤ (∫ z, F x z ∂ν).re := fun x => by
    rw [← hre_int]
    exact integral_nonneg (hre x)
  have hout_re : Integrable (fun x => (∫ z, F x z ∂ν).re) μ := by
    have h := hout.re
    simp only [RCLike.re_to_complex] at h
    exact h
  have hre_out : ∫ x, (∫ z, F x z ∂ν).re ∂μ = (∫ x, (∫ z, F x z ∂ν) ∂μ).re := by
    have h := integral_re hout
    simp only [RCLike.re_to_complex] at h
    exact h
  rw [← ofReal_integral_eq_lintegral_ofReal hout_re (ae_of_all _ hg0), hre_out]

theorem isClosedEmbedding_glScalar {R : Type*} [CommRing R] [TopologicalSpace R] [IsTopologicalRing R]
    [T2Space R] : IsClosedEmbedding (Matrix.GeneralLinearGroup.scalar (Fin 2) : Rˣ → GL (Fin 2) R) := by
  haveI : T2Space (Matrix (Fin 2) (Fin 2) R) := inferInstanceAs (T2Space (Fin 2 → Fin 2 → R))
  have hsc : IsClosedEmbedding ((Matrix.scalar (Fin 2) : R →+* Matrix (Fin 2) (Fin 2) R).toMonoidHom) := by
    refine Function.LeftInverse.isClosedEmbedding (f := fun m : Matrix (Fin 2) (Fin 2) R => m 0 0)
      (fun a => ?_) ?_ ?_
    · show (Matrix.scalar (Fin 2) a) 0 0 = a
      rw [Matrix.scalar_apply, Matrix.diagonal_apply_eq]
    · exact continuous_id.matrix_elem 0 0
    · show Continuous fun a : R => Matrix.scalar (Fin 2) a
      simp_rw [Matrix.scalar_apply]
      exact (continuous_pi fun _ => continuous_id).matrix_diagonal
  exact hsc.units_map

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (D : M4aHerbrand.IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)

noncomputable def sigmaHomeo : AdelicGL2 (𝓞 L) L ≃ₜ AdelicGL2 (𝓞 L) L where
  toFun := sigmaAdelicAct K L D σ
  invFun := sigmaAdelicAct K L D σ⁻¹
  left_inv x := by
    show ((sigmaAdelicAct K L D σ⁻¹).comp (sigmaAdelicAct K L D σ)) x = x
    rw [← sigmaAdelicAct_mul, inv_mul_cancel, sigmaAdelicAct_one]
    rfl
  right_inv x := by
    show ((sigmaAdelicAct K L D σ).comp (sigmaAdelicAct K L D σ⁻¹)) x = x
    rw [← sigmaAdelicAct_mul, mul_inv_cancel, sigmaAdelicAct_one]
    rfl
  continuous_toFun := continuous_sigmaAdelicAct K L D σ
  continuous_invFun := continuous_sigmaAdelicAct K L D σ⁻¹

theorem isClosedEmbedding_centralScalar :
    IsClosedEmbedding (centralScalar (𝓞 L) L : (AdeleRing (𝓞 L) L)ˣ → AdelicGL2 (𝓞 L) L) :=
  isClosedEmbedding_glScalar

omit [NumberField K] in

theorem integrable_inner [MeasurableSpace (AdeleRing (𝓞 L) L)ˣ] [BorelSpace (AdeleRing (𝓞 L) L)ˣ]
    (νZL : Measure (AdeleRing (𝓞 L) L)ˣ) [νZL.IsHaarMeasure]
    (φ : AdelicGL2 (𝓞 L) L → ℂ) (hφc : Continuous φ) (hφs : HasCompactSupport φ)
    (A B : AdelicGL2 (𝓞 L) L) :
    Integrable (fun z : (AdeleRing (𝓞 L) L)ˣ =>
      φ (A * sigmaAdelicAct K L D σ (centralScalar (𝓞 L) L z * B))) νZL := by
  have h1 : HasCompactSupport
      ((((φ ∘ ⇑(Homeomorph.mulLeft A)) ∘ ⇑(sigmaHomeo K L D σ)) ∘ ⇑(Homeomorph.mulRight B)) ∘
        ⇑(centralScalar (𝓞 L) L)) :=
    (((hφs.comp_homeomorph _).comp_homeomorph _).comp_homeomorph _).comp_isClosedEmbedding
      (isClosedEmbedding_centralScalar L)
  have h2 : Continuous
      ((((φ ∘ ⇑(Homeomorph.mulLeft A)) ∘ ⇑(sigmaHomeo K L D σ)) ∘ ⇑(Homeomorph.mulRight B)) ∘
        ⇑(centralScalar (𝓞 L) L)) :=
    (((hφc.comp (Homeomorph.continuous _)).comp (Homeomorph.continuous _)).comp
      (Homeomorph.continuous _)).comp (isClosedEmbedding_centralScalar L).continuous
  exact h2.integrable_of_hasCompactSupport h1

end K42P3B

open AutomorphicForm in

theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L] [IsGalois K L]
    [MeasurableSpace (AdeleRing (𝓞 L) L)ˣ] [BorelSpace (AdeleRing (𝓞 L) L)ˣ] (νZL : Measure (AdeleRing (𝓞 L) L)ˣ)
    [νZL.IsHaarMeasure]
    (D : M4aHerbrand.IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L) (hgen : ∀ τ : L ≃ₐ[K] L, τ ∈ Subgroup.zpowers σ)
    (H : Subgroup (AdelicGL2 (𝓞 L) L)) (hHc : IsClosed (H : Set (AdelicGL2 (𝓞 L) L)))
    (hH : ∀ h : AdelicGL2 (𝓞 L) L, h ∈ H ↔
      ((h : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 L) L)) 1 0 = 0 ∧
       (h : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 L) L)) 0 1 = 0 ∧
       AutomorphicForm.sigmaAdelicAct K L D σ h * h⁻¹ ∈ Subgroup.center (AdelicGL2 (𝓞 L) L)))
    (μH : Measure H) [μH.IsHaarMeasure] [μH.IsMulRightInvariant]
    (t : GL (Fin 2) L) (ht₁ : (t : Matrix (Fin 2) (Fin 2) L) 1 0 = 0) (ht₂ : (t : Matrix (Fin 2) (Fin 2) L) 0 1 = 0)
    (hreg : Algebra.norm K ((t : Matrix (Fin 2) (Fin 2) L) 0 0 / (t : Matrix (Fin 2) (Fin 2) L) 1 1) ≠ 1)
    (φ : AdelicGL2 (𝓞 L) L → ℂ) (hφc : Continuous φ) (hφs : HasCompactSupport φ)
    (hφ0 : ∀ g : AdelicGL2 (𝓞 L) L, 0 ≤ (φ g).re ∧ (φ g).im = 0)
    (hint : Integrable (fun q : MulAction.orbitRel.Quotient H (AdelicGL2 (𝓞 L) L) =>
          (∫ z, φ (((q.out : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L t *
                AutomorphicForm.sigmaAdelicAct K L D σ (AutomorphicForm.centralScalar (𝓞 L) L z * ((q.out : AdelicGL2 (𝓞 L) L)))) ∂νZL))
      (HaarQuotient.measure (adelicGLHaar (Fin 2) (𝓞 L) L) H μH)) :
    (∫⁻ q : MulAction.orbitRel.Quotient H (AdelicGL2 (𝓞 L) L),
          (∫⁻ z, ENNReal.ofReal ‖φ (((q.out : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L t *
                AutomorphicForm.sigmaAdelicAct K L D σ (AutomorphicForm.centralScalar (𝓞 L) L z * ((q.out : AdelicGL2 (𝓞 L) L))))‖ ∂νZL)
          ∂(HaarQuotient.measure (adelicGLHaar (Fin 2) (𝓞 L) L) H μH)) =
      ENNReal.ofReal
        (∫ q : MulAction.orbitRel.Quotient H (AdelicGL2 (𝓞 L) L),
            (∫ z, φ (((q.out : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L t *
                AutomorphicForm.sigmaAdelicAct K L D σ (AutomorphicForm.centralScalar (𝓞 L) L z * ((q.out : AdelicGL2 (𝓞 L) L)))) ∂νZL)
            ∂(HaarQuotient.measure (adelicGLHaar (Fin 2) (𝓞 L) L) H μH)).re := by
  have hin : ∀ q : MulAction.orbitRel.Quotient H (AdelicGL2 (𝓞 L) L),
      Integrable (fun z : (AdeleRing (𝓞 L) L)ˣ =>
        φ (((q.out : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L t *
          AutomorphicForm.sigmaAdelicAct K L D σ
            (AutomorphicForm.centralScalar (𝓞 L) L z * ((q.out : AdelicGL2 (𝓞 L) L))))) νZL := fun q =>
    K42P3B.integrable_inner K L D σ νZL φ hφc hφs
      (((q.out : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L t) (q.out : AdelicGL2 (𝓞 L) L)
  have key := K42P3B.bridge (HaarQuotient.measure (adelicGLHaar (Fin 2) (𝓞 L) L) H μH) νZL
    (fun (q : MulAction.orbitRel.Quotient H (AdelicGL2 (𝓞 L) L)) (z : (AdeleRing (𝓞 L) L)ˣ) =>
      φ (((q.out : AdelicGL2 (𝓞 L) L))⁻¹ * AutomorphicForm.globalPoints (𝓞 L) L t *
        AutomorphicForm.sigmaAdelicAct K L D σ
          (AutomorphicForm.centralScalar (𝓞 L) L z * ((q.out : AdelicGL2 (𝓞 L) L)))))
    (fun q z => (hφ0 _).1) (fun q z => (hφ0 _).2) hin hint
  exact key
