import Mathlib
import Definitions.Def_CerednikDrinfeld_DrinfeldQuadrupleRelations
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_DrinfeldDatum_BaseChangeAlong_exists_iso

set_option autoImplicit false

open scoped TensorProduct
open LT.LatticeTree CerednikDrinfeld CerednikDrinfeld.FormalOmega

namespace B25H3

theorem exists_equiv {B : Type} [CommRing B] {B' : Type} [CommRing B'] (φ : B →+* B')
    (T : Type) [AddCommGroup T] [Module B T] [Module.Invertible B T]
    (T' : Type) [AddCommGroup T'] [Module B' T'] [Module.Invertible B' T']
    (T'' : Type) [AddCommGroup T''] [Module B' T''] [Module.Invertible B' T'']
    (τ' : T →ₛₗ[φ] T') (τ'' : T →ₛₗ[φ] T'')
    (h' : Submodule.span B' (Set.range τ') = ⊤) (h'' : Submodule.span B' (Set.range τ'') = ⊤) :
    ∃ e : T' ≃ₗ[B'] T'', ∀ t, e (τ' t) = τ'' t := by
  letI : Algebra B B' := φ.toAlgebra
  letI : Module B T' := Module.compHom T' φ
  letI : Module B T'' := Module.compHom T'' φ
  haveI : IsScalarTower B B' T' := ⟨fun b c t => by
    show (b • c) • t = (φ b) • (c • t); rw [Algebra.smul_def, mul_smul]; rfl⟩
  haveI : IsScalarTower B B' T'' := ⟨fun b c t => by
    show (b • c) • t = (φ b) • (c • t); rw [Algebra.smul_def, mul_smul]; rfl⟩
  let σ' : T →ₗ[B] T' :=
    { toFun := τ'
      map_add' := fun a b => map_add τ' a b
      map_smul' := fun b t => by rw [LinearMap.map_smulₛₗ]; rfl }
  let σ'' : T →ₗ[B] T'' :=
    { toFun := τ''
      map_add' := fun a b => map_add τ'' a b
      map_smul' := fun b t => by rw [LinearMap.map_smulₛₗ]; rfl }
  have hs' : Function.Surjective (σ'.liftBaseChange B') := by
    rw [← LinearMap.range_eq_top, LinearMap.range_liftBaseChange, ← top_le_iff, ← h']
    exact Submodule.span_mono (by rintro _ ⟨t, rfl⟩; exact ⟨t, rfl⟩)
  have hs'' : Function.Surjective (σ''.liftBaseChange B') := by
    rw [← LinearMap.range_eq_top, LinearMap.range_liftBaseChange, ← top_le_iff, ← h'']
    exact Submodule.span_mono (by rintro _ ⟨t, rfl⟩; exact ⟨t, rfl⟩)
  let e' := LinearEquiv.ofBijective _ (Module.Invertible.bijective_of_surjective hs')
  let e'' := LinearEquiv.ofBijective _ (Module.Invertible.bijective_of_surjective hs'')
  refine ⟨e'.symm.trans e'', fun t => ?_⟩
  have h1 : e' ((1 : B') ⊗ₜ[B] t) = τ' t := by
    rw [LinearEquiv.ofBijective_apply, LinearMap.liftBaseChange_tmul, one_smul]; rfl
  have h2 : e'' ((1 : B') ⊗ₜ[B] t) = τ'' t := by
    rw [LinearEquiv.ofBijective_apply, LinearMap.liftBaseChange_tmul, one_smul]; rfl
  rw [LinearEquiv.trans_apply, ← h1, LinearEquiv.symm_apply_apply, h2]

theorem exists_mk {B : Type} [CommRing B] (S : Submonoid B) {M : Type} [AddCommGroup M] [Module B M]
    (m : LocalizedModule S M) : ∃ (t : M) (s : S), m = LocalizedModule.mk t s := by
  induction m using LocalizedModule.induction_on with
  | h t s => exact ⟨t, s, rfl⟩

end B25H3

open B25H3 in
theorem solution
    {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] {π : 𝒪}
    {B : Type} [CommRing B] [Algebra 𝒪 B] {B' : Type} [CommRing B'] [Algebra 𝒪 B'] (g : B →ₐ[𝒪] B')
    {Q : DrinfeldDatum (K := K) π B} {Q' Q'' : DrinfeldDatum (K := K) π B'}
    (W : Q.BaseChangeAlong g Q') (W' : Q.BaseChangeAlong g Q'') :
    ∃ e : Q'.Iso Q'', (∀ t, e.τ₀ (W.τ₀ t) = W'.τ₀ t) ∧ (∀ t, e.τ₁ (W.τ₁ t) = W'.τ₁ t) := by
  obtain ⟨e₀, he₀⟩ := exists_equiv (g : B →+* B') Q.T₀ Q'.T₀ Q''.T₀ W.τ₀ W'.τ₀ W.span_range_τ₀ W'.span_range_τ₀
  obtain ⟨e₁, he₁⟩ := exists_equiv (g : B →+* B') Q.T₁ Q'.T₁ Q''.T₁ W.τ₁ W'.τ₁ W.span_range_τ₁ W'.span_range_τ₁
  refine ⟨{ N₀_eq := fun x' => by rw [W.N₀_eq, W'.N₀_eq], N₁_eq := fun x' => by rw [W.N₁_eq, W'.N₁_eq],
            τ₀ := e₀, τ₁ := e₁, τ₁_Pi₀ := ?_, τ₀_Pi₁ := ?_, τ₀_u₀ := ?_, τ₁_u₁ := ?_ }, he₀, he₁⟩
  ·
    have key : e₁.toLinearMap ∘ₗ Q'.Pi₀ = Q''.Pi₀ ∘ₗ e₀.toLinearMap := by
      apply LinearMap.ext_on W.span_range_τ₀
      rintro _ ⟨t, rfl⟩
      simp only [LinearMap.coe_comp, Function.comp_apply, LinearEquiv.coe_coe]
      rw [← W.τ₁_Pi₀, he₁, W'.τ₁_Pi₀, he₀]
    intro t
    exact congrArg (fun f => f t) (congrArg DFunLike.coe key)
  · have key : e₀.toLinearMap ∘ₗ Q'.Pi₁ = Q''.Pi₁ ∘ₗ e₁.toLinearMap := by
      apply LinearMap.ext_on W.span_range_τ₁
      rintro _ ⟨t, rfl⟩
      simp only [LinearMap.coe_comp, Function.comp_apply, LinearEquiv.coe_coe]
      rw [← W.τ₀_Pi₁, he₀, W'.τ₀_Pi₁, he₁]
    intro t
    exact congrArg (fun f => f t) (congrArg DFunLike.coe key)
  · intro x' v hv hv'
    have hvQ : v ∈ Q.N₀ (DrinfeldDatum.pointUnder g x') := by rw [← W.N₀_eq]; exact hv
    obtain ⟨t, s, H⟩ := exists_mk _ (Q.u₀ (DrinfeldDatum.pointUnder g x')
      ((1 : locRing B (DrinfeldDatum.pointUnder g x')) ⊗ₜ[𝒪] (⟨v, hvQ⟩ : ↥(Q.N₀ (DrinfeldDatum.pointUnder g x')))))
    have h1 := W.u₀_eq x' v hvQ hv t s s.2 H
    have h2 := W'.u₀_eq x' v hvQ hv' t s s.2 H
    rw [h1, h2, LocalizedModule.map_mk]
    exact congrArg (fun m => LocalizedModule.mk m _) (he₀ t).symm
  · intro x' v hv hv'
    have hvQ : v ∈ Q.N₁ (DrinfeldDatum.pointUnder g x') := by rw [← W.N₁_eq]; exact hv
    obtain ⟨t, s, H⟩ := exists_mk _ (Q.u₁ (DrinfeldDatum.pointUnder g x')
      ((1 : locRing B (DrinfeldDatum.pointUnder g x')) ⊗ₜ[𝒪] (⟨v, hvQ⟩ : ↥(Q.N₁ (DrinfeldDatum.pointUnder g x')))))
    have h1 := W.u₁_eq x' v hvQ hv t s s.2 H
    have h2 := W'.u₁_eq x' v hvQ hv' t s s.2 H
    rw [h1, h2, LocalizedModule.map_mk]
    exact congrArg (fun m => LocalizedModule.mk m _) (he₁ t).symm
