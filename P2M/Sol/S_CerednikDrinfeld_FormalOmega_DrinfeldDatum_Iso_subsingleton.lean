import Mathlib
import Definitions.Def_CerednikDrinfeld_DrinfeldQuadruple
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_DrinfeldDatum_Iso_subsingleton

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.FormalOmega

theorem solution
    {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] {π : 𝒪}
    {B : Type} [CommRing B] [Algebra 𝒪 B]
    (Q Q' : DrinfeldDatum (K := K) π B) : Subsingleton (Q.Iso Q') := by
  classical
  refine ⟨fun I I' => ?_⟩

  have h0 : I.τ₀ = I'.τ₀ := by
    apply LinearEquiv.toLinearMap_injective
    apply LinearMap.ext
    intro t
    apply Module.eq_of_localization_maximal (fun (P : Ideal B) _ => LocalizedModule P.primeCompl Q'.T₀)
      (fun (P : Ideal B) _ => LocalizedModule.mkLinearMap P.primeCompl Q'.T₀)
    intro P hP
    let x : PrimeSpectrum B := ⟨P, hP.isPrime⟩
    have key : ∀ w : stalk B x Q.T₀,
        LocalizedModule.map x.asIdeal.primeCompl I.τ₀.toLinearMap w = LocalizedModule.map x.asIdeal.primeCompl I'.τ₀.toLinearMap w := by
      intro w
      obtain ⟨z, rfl⟩ := Q.u₀_surjective x w
      induction z using TensorProduct.induction_on with
      | zero => simp only [map_zero]
      | tmul b v =>
        have hv' : (v : Fin 2 → K) ∈ Q'.N₀ x := by rw [← I.N₀_eq]; exact v.2
        have e : b ⊗ₜ[𝒪] v = b • ((1 : locRing B x) ⊗ₜ[𝒪] v) := by
          rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one]
        rw [e, map_smul, map_smul, map_smul]
        have h1 := I.τ₀_u₀ x v v.2 hv'
        have h2 := I'.τ₀_u₀ x v v.2 hv'
        rw [Subtype.coe_eta] at h1 h2
        rw [← h1, ← h2]
      | add z₁ z₂ h₁ h₂ => simp only [map_add, h₁, h₂]
    have := key (LocalizedModule.mkLinearMap x.asIdeal.primeCompl Q.T₀ t)
    rw [LocalizedModule.mkLinearMap_apply, LocalizedModule.map_mk, LocalizedModule.map_mk] at this
    exact this

  have h1 : I.τ₁ = I'.τ₁ := by
    apply LinearEquiv.toLinearMap_injective
    apply LinearMap.ext
    intro t
    apply Module.eq_of_localization_maximal (fun (P : Ideal B) _ => LocalizedModule P.primeCompl Q'.T₁)
      (fun (P : Ideal B) _ => LocalizedModule.mkLinearMap P.primeCompl Q'.T₁)
    intro P hP
    let x : PrimeSpectrum B := ⟨P, hP.isPrime⟩
    have key : ∀ w : stalk B x Q.T₁,
        LocalizedModule.map x.asIdeal.primeCompl I.τ₁.toLinearMap w = LocalizedModule.map x.asIdeal.primeCompl I'.τ₁.toLinearMap w := by
      intro w
      obtain ⟨z, rfl⟩ := Q.u₁_surjective x w
      induction z using TensorProduct.induction_on with
      | zero => simp only [map_zero]
      | tmul b v =>
        have hv' : (v : Fin 2 → K) ∈ Q'.N₁ x := by rw [← I.N₁_eq]; exact v.2
        have e : b ⊗ₜ[𝒪] v = b • ((1 : locRing B x) ⊗ₜ[𝒪] v) := by
          rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one]
        rw [e, map_smul, map_smul, map_smul]
        have h1 := I.τ₁_u₁ x v v.2 hv'
        have h2 := I'.τ₁_u₁ x v v.2 hv'
        rw [Subtype.coe_eta] at h1 h2
        rw [← h1, ← h2]
      | add z₁ z₂ h₁ h₂ => simp only [map_add, h₁, h₂]
    have := key (LocalizedModule.mkLinearMap x.asIdeal.primeCompl Q.T₁ t)
    rw [LocalizedModule.mkLinearMap_apply, LocalizedModule.map_mk, LocalizedModule.map_mk] at this
    exact this

  cases I; cases I'
  simp only at h0 h1
  subst h0; subst h1
  rfl
