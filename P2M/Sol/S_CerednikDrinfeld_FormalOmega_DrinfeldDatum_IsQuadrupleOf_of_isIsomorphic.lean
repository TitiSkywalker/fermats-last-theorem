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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_DrinfeldDatum_IsQuadrupleOf_of_isIsomorphic

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

open scoped TensorProduct MatrixGroups
open LT.LatticeTree CerednikDrinfeld CerednikDrinfeld.FormalOmega TensorProduct

noncomputable section

namespace P2mKcQuadrupleIsoInv

variable {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] (π : 𝒪)
variable {B : Type} [CommRing B] [Algebra 𝒪 B]

theorem ker_eq_map_transport {C : Type} [CommRing C] [Algebra 𝒪 C] {M₁ M₂ : FullLattice 𝒪 K} (h : M₁.1 = M₂.1)
    {P₁ P₂ : Type} [AddCommGroup P₁] [Module C P₁] [AddCommGroup P₂] [Module C P₂]
    (u₁ : latticeBaseChange 𝒪 K C M₁ →ₗ[C] P₁) (u₂ : latticeBaseChange 𝒪 K C M₂ →ₗ[C] P₂) (φ : P₁ →ₗ[C] P₂)
    (hφ : Function.Injective φ) (hcomm : ∀ z, u₂ (transportEquiv C h z) = φ (u₁ z)) :
    LinearMap.ker u₂ = (LinearMap.ker u₁).map (transportEquiv C h).toLinearMap := by
  ext z
  constructor
  · intro hz
    refine ⟨(transportEquiv C h).symm z, ?_, LinearEquiv.apply_symm_apply _ _⟩
    rw [LinearMap.mem_ker] at hz
    show (transportEquiv C h).symm z ∈ LinearMap.ker u₁
    rw [LinearMap.mem_ker]
    apply hφ
    rw [← hcomm, LinearEquiv.apply_symm_apply, hz, map_zero]
  · rintro ⟨w, hw, rfl⟩
    have hw' : u₁ w = 0 := hw
    rw [LinearMap.mem_ker, LinearEquiv.coe_coe, hcomm, hw', map_zero]

theorem ext_one_tmul {C : Type} [CommRing C] [Algebra 𝒪 C] {M : FullLattice 𝒪 K} {P : Type} [AddCommGroup P] [Module C P]
    (u u' : latticeBaseChange 𝒪 K C M →ₗ[C] P) (h : ∀ v : ↥M.1, u ((1 : C) ⊗ₜ[𝒪] v) = u' ((1 : C) ⊗ₜ[𝒪] v)) : u = u' := by
  apply LinearMap.ext
  intro z
  induction z using TensorProduct.induction_on with
  | zero => rw [map_zero, map_zero]
  | add a b ha hb => rw [map_add, map_add, ha, hb]
  | tmul c v =>
    have hc : (c ⊗ₜ[𝒪] v : latticeBaseChange 𝒪 K C M) = c • ((1 : C) ⊗ₜ[𝒪] v) := by
      rw [smul_tmul', smul_eq_mul, mul_one]
    rw [hc, map_smul, map_smul, h]

variable {π}

theorem ker_transfer (x : PrimeSpectrum B) {N N' : Submodule 𝒪 (Fin 2 → K)} (hN : IsFullLattice N) (hN' : IsFullLattice N')
    (hNN' : N = N') {T T' : Type} [AddCommGroup T] [Module B T] [AddCommGroup T'] [Module B T'] (τ : T ≃ₗ[B] T')
    (u : latticeBaseChange 𝒪 K (locRing B x) ⟨N, hN⟩ →ₗ[locRing B x] stalk B x T)
    (u' : latticeBaseChange 𝒪 K (locRing B x) ⟨N', hN'⟩ →ₗ[locRing B x] stalk B x T')
    (hu : ∀ (v : Fin 2 → K) (hv : v ∈ N) (hv' : v ∈ N'),
      u' ((1 : locRing B x) ⊗ₜ[𝒪] (⟨v, hv'⟩ : ↥N')) =
        LocalizedModule.map x.asIdeal.primeCompl τ.toLinearMap (u ((1 : locRing B x) ⊗ₜ[𝒪] (⟨v, hv⟩ : ↥N))))
    (dloc : DeligneDatum (K := K) π (locRing B x)) (hker : LinearMap.ker u = dloc.line ⟨N, hN⟩) :
    LinearMap.ker u' = dloc.line ⟨N', hN'⟩ := by
  have h1 : (⟨N, hN⟩ : FullLattice 𝒪 K).1 = (⟨N', hN'⟩ : FullLattice 𝒪 K).1 := hNN'
  rw [DeligneDatum.line_transport π dloc h1, ← hker]
  refine ker_eq_map_transport h1 u u'
    ((LocalizedModule.map x.asIdeal.primeCompl τ.toLinearMap).restrictScalars (locRing B x)) ?_ ?_
  · exact LocalizedModule.map_injective _ _ τ.injective
  · intro z

    have key : u' ∘ₗ (transportEquiv (locRing B x) h1).toLinearMap =
        ((LocalizedModule.map x.asIdeal.primeCompl τ.toLinearMap).restrictScalars (locRing B x)) ∘ₗ u := by
      apply ext_one_tmul
      intro v
      rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearEquiv.coe_coe, transportEquiv_tmul,
        LinearMap.restrictScalars_apply]
      have hv' : (v : Fin 2 → K) ∈ N' := hNN' ▸ v.2
      have hofEq : (LinearEquiv.ofEq _ _ h1 v : ↥(⟨N', hN'⟩ : FullLattice 𝒪 K).1) = ⟨v, hv'⟩ := Subtype.ext rfl
      rw [hofEq, hu v v.2 hv']
    exact congrArg (fun F : latticeBaseChange 𝒪 K (locRing B x) ⟨N, hN⟩ →ₗ[locRing B x] stalk B x T' => F z) key

end P2mKcQuadrupleIsoInv

end

open P2mKcQuadrupleIsoInv in
theorem solution
    {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] {π : 𝒪}
    {B : Type} [CommRing B] [Algebra 𝒪 B]
    {Q Q' : DrinfeldDatum (K := K) π B} {d : DeligneDatum (K := K) π B}
    (h : Q.IsQuadrupleOf d) (e : Q.IsIsomorphic Q') : Q'.IsQuadrupleOf d := by
  obtain ⟨e⟩ := e
  intro x
  obtain ⟨hedge, hk₀, hk₁⟩ := h x
  have hL₀ : Q'.L₀ x = Q.L₀ x := Subtype.ext (e.N₀_eq x).symm
  have hL₁ : Q'.L₁ x = Q.L₁ x := Subtype.ext (e.N₁_eq x).symm
  refine ⟨?_, ?_, ?_⟩
  · rw [hL₀, hL₁]; exact hedge
  · exact ker_transfer x (Q.full₀ x) (Q'.full₀ x) (e.N₀_eq x) e.τ₀ (Q.u₀ x) (Q'.u₀ x)
      (fun v hv hv' => e.τ₀_u₀ x v hv hv') _ hk₀
  · exact ker_transfer x (Q.full₁ x) (Q'.full₁ x) (e.N₁_eq x) e.τ₁ (Q.u₁ x) (Q'.u₁ x)
      (fun v hv hv' => e.τ₁_u₁ x v hv hv') _ hk₁
