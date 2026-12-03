import Definitions.Def_DedekindDomain_Completion_BaseChange
import Definitions.Def_DedekindDomain_AdicValuation_InlineSpecific
import Definitions.Def_Mathlib_Algebra_Algebra_Hom
import Definitions.Def_Mathlib_IsModuleTopology
import Definitions.Def_Mathlib_RightActionInstances
import Definitions.Def_Mathlib_RingTheory_Localization_BaseChange
import Definitions.Def_NumberField_PlaceTransport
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
namespace P2MW.S_HeightOneSpectrum_adicCompletion_baseChangeAlgEquiv_congr_apply_eq_transport

set_option autoImplicit false

open NumberField IsDedekindDomain
open scoped TensorProduct NumberField.PlaceTransport

namespace S3bAux

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (v : HeightOneSpectrum (𝓞 K)) (σ : L ≃ₐ[K] L)

theorem transport_algebraMap {w w' : HeightOneSpectrum (𝓞 L)} (h : σ • w = w') (ℓ : L) :
    NumberField.PlaceTransport.transport σ h (algebraMap L (w.adicCompletion L) ℓ) =
      algebraMap L (w'.adicCompletion L) (σ ℓ) := by
  rw [HeightOneSpectrum.algebraMap_adicCompletion, HeightOneSpectrum.algebraMap_adicCompletion]
  simp only [Function.comp_apply, Algebra.algebraMap_self, RingHom.id_apply]
  exact NumberField.PlaceTransport.transport_coe σ h ((WithVal.equiv (w.valuation L)).symm ℓ)

theorem transport_algebraMap_adicCompletion (w w' : v.Extension (𝓞 L)) (h : σ • w.1 = w'.1)
    (c : v.adicCompletion K) :
    NumberField.PlaceTransport.transport σ h (algebraMap (v.adicCompletion K) (w.1.adicCompletion L) c) =
      algebraMap (v.adicCompletion K) (w'.1.adicCompletion L) c := by
  obtain ⟨c, rfl⟩ := HeightOneSpectrum.adicCompletion.ofCompletion_surjective K v c
  induction c using UniformSpace.Completion.induction_on with
  | hp =>
    exact isClosed_eq
      (((NumberField.PlaceTransport.continuous_transport σ h).comp
        (w.adicCompletionSemialgHom_continuous K L)).comp
        (HeightOneSpectrum.adicCompletion.continuous_ofCompletion K v))
      ((w'.adicCompletionSemialgHom_continuous K L).comp
        (HeightOneSpectrum.adicCompletion.continuous_ofCompletion K v))
  | ih a =>
  change NumberField.PlaceTransport.transport σ h (w.adicCompletionSemialgHom K L (a.ofVal : v.adicCompletion K)) =
    w'.adicCompletionSemialgHom K L (a.ofVal : v.adicCompletion K)
  rw [HeightOneSpectrum.Extension.adicCompletionSemialgHom_coe, HeightOneSpectrum.Extension.adicCompletionSemialgHom_coe]
  have e1 := transport_algebraMap K L σ h (algebraMap K L a.ofVal)
  rw [HeightOneSpectrum.algebraMap_adicCompletion, HeightOneSpectrum.algebraMap_adicCompletion] at e1
  simp only [Function.comp_apply, Algebra.algebraMap_self, RingHom.id_apply, AlgEquiv.commutes] at e1
  exact e1

end S3bAux

theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (v : HeightOneSpectrum (𝓞 K)) (σ : L ≃ₐ[K] L) (w w' : v.Extension (𝓞 L)) (h : σ • w.1 = w'.1)
    (y : L ⊗[K] v.adicCompletion K) :
    HeightOneSpectrum.adicCompletion.baseChangeAlgEquiv K L (𝓞 L) v
        (Algebra.TensorProduct.congr σ (AlgEquiv.refl : v.adicCompletion K ≃ₐ[K] v.adicCompletion K) y) w' =
      NumberField.PlaceTransport.transport σ h
        (HeightOneSpectrum.adicCompletion.baseChangeAlgEquiv K L (𝓞 L) v y w) := by
  induction y using TensorProduct.induction_on with
  | zero => simp only [map_zero, Pi.zero_apply]
  | tmul ℓ c =>
    have h1 : (Algebra.TensorProduct.congr σ (AlgEquiv.refl : v.adicCompletion K ≃ₐ[K] v.adicCompletion K))
        (ℓ ⊗ₜ[K] c) = σ ℓ ⊗ₜ[K] c := rfl
    rw [h1, HeightOneSpectrum.adicCompletion.baseChangeAlgEquiv, AlgEquiv.ofBijective_apply, AlgEquiv.ofBijective_apply,
      HeightOneSpectrum.adicCompletion.baseChange_tmul_apply, HeightOneSpectrum.adicCompletion.baseChange_tmul_apply,
      map_mul, S3bAux.transport_algebraMap K L σ h, S3bAux.transport_algebraMap_adicCompletion K L v σ w w' h]
  | add x y hx hy => simp only [map_add, Pi.add_apply, hx, hy]
