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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_DrinfeldDatum_BaseChangeAlong_exists_comp

set_option autoImplicit false

open scoped TensorProduct
open LT.LatticeTree CerednikDrinfeld CerednikDrinfeld.FormalOmega

namespace B25H1

open CerednikDrinfeld.FormalOmega.DrinfeldDatum

variable {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] {π : 𝒪}
    {B : Type} [CommRing B] [Algebra 𝒪 B] {B' : Type} [CommRing B'] [Algebra 𝒪 B']
    {B'' : Type} [CommRing B''] [Algebra 𝒪 B'']

def compSL (g : B →ₐ[𝒪] B') (h : B' →ₐ[𝒪] B'')
    {M : Type} [AddCommGroup M] [Module B M] {M' : Type} [AddCommGroup M'] [Module B' M']
    {M'' : Type} [AddCommGroup M''] [Module B'' M'']
    (τ : M →ₛₗ[(g : B →+* B')] M') (τ' : M' →ₛₗ[(h : B' →+* B'')] M'') :
    M →ₛₗ[((h.comp g) : B →+* B'')] M'' where
  toFun t := τ' (τ t)
  map_add' a b := by simp
  map_smul' b t := by
    rw [LinearMap.map_smulₛₗ, LinearMap.map_smulₛₗ]
    rfl

theorem compSL_apply (g : B →ₐ[𝒪] B') (h : B' →ₐ[𝒪] B'')
    {M : Type} [AddCommGroup M] [Module B M] {M' : Type} [AddCommGroup M'] [Module B' M']
    {M'' : Type} [AddCommGroup M''] [Module B'' M'']
    (τ : M →ₛₗ[(g : B →+* B')] M') (τ' : M' →ₛₗ[(h : B' →+* B'')] M'') (t : M) :
    compSL g h τ τ' t = τ' (τ t) := rfl

theorem span_range_compSL (g : B →ₐ[𝒪] B') (h : B' →ₐ[𝒪] B'')
    {M : Type} [AddCommGroup M] [Module B M] {M' : Type} [AddCommGroup M'] [Module B' M']
    {M'' : Type} [AddCommGroup M''] [Module B'' M'']
    (τ : M →ₛₗ[(g : B →+* B')] M') (τ' : M' →ₛₗ[(h : B' →+* B'')] M'')
    (h1 : Submodule.span B' (Set.range τ) = ⊤) (h2 : Submodule.span B'' (Set.range τ') = ⊤) :
    Submodule.span B'' (Set.range (compSL g h τ τ')) = ⊤ := by
  apply top_le_iff.mp
  rw [← h2]
  apply Submodule.span_le.mpr
  rintro _ ⟨t', rfl⟩
  have ht' : t' ∈ Submodule.span B' (Set.range τ) := by rw [h1]; trivial
  induction ht' using Submodule.span_induction with
  | mem x hx =>
      obtain ⟨t, rfl⟩ := hx
      exact Submodule.subset_span ⟨t, rfl⟩
  | zero => simp
  | add x y _ _ hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
  | smul b x _ hx => rw [LinearMap.map_smulₛₗ]; exact Submodule.smul_mem _ _ hx

end B25H1

open B25H1 in
theorem solution
    {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] {π : 𝒪}
    {B : Type} [CommRing B] [Algebra 𝒪 B] {B' : Type} [CommRing B'] [Algebra 𝒪 B']
    {B'' : Type} [CommRing B''] [Algebra 𝒪 B''] (g : B →ₐ[𝒪] B') (h : B' →ₐ[𝒪] B'')
    {Q : DrinfeldDatum (K := K) π B} {Q' : DrinfeldDatum (K := K) π B'} {Q'' : DrinfeldDatum (K := K) π B''}
    (W : Q.BaseChangeAlong g Q') (W' : Q'.BaseChangeAlong h Q'') :
    ∃ W'' : Q.BaseChangeAlong (h.comp g) Q'',
      (∀ t, W''.τ₀ t = W'.τ₀ (W.τ₀ t)) ∧ (∀ t, W''.τ₁ t = W'.τ₁ (W.τ₁ t)) := by
  refine ⟨{ N₀_eq := ?_, N₁_eq := ?_, τ₀ := compSL g h W.τ₀ W'.τ₀, τ₁ := compSL g h W.τ₁ W'.τ₁,
            span_range_τ₀ := span_range_compSL g h _ _ W.span_range_τ₀ W'.span_range_τ₀,
            span_range_τ₁ := span_range_compSL g h _ _ W.span_range_τ₁ W'.span_range_τ₁,
            τ₁_Pi₀ := ?_, τ₀_Pi₁ := ?_, u₀_eq := ?_, u₁_eq := ?_ }, fun _ => rfl, fun _ => rfl⟩
  · intro x''; rw [W'.N₀_eq, W.N₀_eq]; rfl
  · intro x''; rw [W'.N₁_eq, W.N₁_eq]; rfl
  · intro t; simp only [compSL_apply, W.τ₁_Pi₀, W'.τ₁_Pi₀]
  · intro t; simp only [compSL_apply, W.τ₀_Pi₁, W'.τ₀_Pi₁]
  · intro x'' v hv hv'' t s hs H
    have hv' : v ∈ Q'.N₀ (DrinfeldDatum.pointUnder h x'') := by rw [W.N₀_eq]; exact hv
    have h1 := W.u₀_eq (DrinfeldDatum.pointUnder h x'') v hv hv' t s hs H
    exact W'.u₀_eq x'' v hv' hv'' (W.τ₀ t) (g s) hs h1
  · intro x'' v hv hv'' t s hs H
    have hv' : v ∈ Q'.N₁ (DrinfeldDatum.pointUnder h x'') := by rw [W.N₁_eq]; exact hv
    have h1 := W.u₁_eq (DrinfeldDatum.pointUnder h x'') v hv hv' t s hs H
    exact W'.u₁_eq x'' v hv' hv'' (W.τ₁ t) (g s) hs h1
