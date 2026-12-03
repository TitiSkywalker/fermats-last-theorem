import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.RingTheory.Coalgebra.CoassocSimps
import Mathlib
import Definitions.Def_AlgebraicGeometry_DoubleComplex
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
namespace P2MW.S_DirectSum_toModule_injective_of_forall_diag_injective_of_isInternal

set_option autoImplicit false

open scoped DirectSum

universe u

theorem solution
    {R : Type u} [CommRing R] {H' : Type u} [AddCommGroup H'] [Module R H']
    (𝒜' : ℕ → Submodule R H') (h𝒜' : DirectSum.IsInternal 𝒜')
    (M : ℕ × ℕ → Type u) [∀ ab, AddCommGroup (M ab)] [∀ ab, Module R (M ab)]
    (Ψ : ∀ ab : ℕ × ℕ, M ab →ₗ[R] H') (hΨ : ∀ (ab : ℕ × ℕ) (x : M ab), Ψ ab x ∈ 𝒜' (ab.1 + ab.2))
    (hinj : ∀ n : ℕ, Function.Injective (DirectSum.toModule R (DoubleComplex.Diag n) H' (fun i => Ψ i.1))) :
    Function.Injective (DirectSum.toModule R (ℕ × ℕ) H' Ψ) := by
  classical

  let N : ℕ → Type u := fun n => DirectSum (DoubleComplex.Diag n) (fun i => M i.1)
  let Tn : ∀ n, N n →ₗ[R] H' := fun n => DirectSum.toModule R (DoubleComplex.Diag n) H' (fun i => Ψ i.1)
  have hTn : ∀ (n : ℕ) (y : N n), Tn n y ∈ 𝒜' n := by
    intro n y
    induction y using DirectSum.induction_on with
    | zero => rw [map_zero]; exact Submodule.zero_mem _
    | of i x =>
      have h1 : Tn n (DirectSum.lof R (DoubleComplex.Diag n) (fun i => M i.1) i x) = Ψ i.1 x := by
        show DirectSum.toModule R (DoubleComplex.Diag n) H' (fun i => Ψ i.1) _ = _
        exact DirectSum.toModule_lof (M := fun i : DoubleComplex.Diag n => M i.1) R i x
      rw [show DirectSum.of (fun i : DoubleComplex.Diag n => M i.1) i x = DirectSum.lof R (DoubleComplex.Diag n) (fun i => M i.1) i x
        from rfl, h1]
      have := hΨ i.1 x
      rwa [i.2] at this
    | add x y hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
  let Tn' : ∀ n, N n →ₗ[R] 𝒜' n := fun n => LinearMap.codRestrict (𝒜' n) (Tn n) (hTn n)
  have hTn' : ∀ n, Function.Injective (Tn' n) := by
    intro n a b h
    exact hinj n (congrArg Subtype.val h)

  let Φ : DirectSum (ℕ × ℕ) (fun ab => M ab) →ₗ[R] DirectSum ℕ (fun n => N n) :=
    DirectSum.toModule R (ℕ × ℕ) _ (fun ab =>
      (DirectSum.lof R ℕ N (ab.1 + ab.2)).comp (DirectSum.lof R (DoubleComplex.Diag (ab.1 + ab.2)) (fun i => M i.1) ⟨ab, rfl⟩))
  let Φ' : DirectSum ℕ (fun n => N n) →ₗ[R] DirectSum (ℕ × ℕ) (fun ab => M ab) :=
    DirectSum.toModule R ℕ _ (fun n => DirectSum.toModule R (DoubleComplex.Diag n) _ (fun i => DirectSum.lof R (ℕ × ℕ) M i.1))
  have hΦΦ' : Φ'.comp Φ = LinearMap.id := by
    apply DirectSum.linearMap_ext
    intro ab
    apply LinearMap.ext
    intro x
    simp only [LinearMap.comp_apply, LinearMap.id_comp]
    rw [show Φ (DirectSum.lof R (ℕ × ℕ) M ab x) = _ from DirectSum.toModule_lof R ab x, LinearMap.comp_apply,
      show Φ' _ = _ from DirectSum.toModule_lof R (ab.1 + ab.2) _, DirectSum.toModule_lof]
  have hΦ : Function.Injective Φ := by
    intro a b h
    have := congrArg Φ' h
    rwa [← LinearMap.comp_apply, ← LinearMap.comp_apply, hΦΦ'] at this

  let G : DirectSum ℕ (fun n => N n) →ₗ[R] DirectSum ℕ (fun n => ↥(𝒜' n)) := DirectSum.lmap Tn'
  have hG : Function.Injective G := (DirectSum.lmap_injective Tn').mpr hTn'
  have hcoe : Function.Injective (DirectSum.coeLinearMap 𝒜') := h𝒜'.injective

  have hfac : DirectSum.toModule R (ℕ × ℕ) H' Ψ = (DirectSum.coeLinearMap 𝒜').comp (G.comp Φ) := by
    apply DirectSum.linearMap_ext
    intro ab
    apply LinearMap.ext
    intro x
    simp only [LinearMap.comp_apply]
    rw [DirectSum.toModule_lof]
    have e1 : Φ (DirectSum.lof R (ℕ × ℕ) M ab x) =
        DirectSum.lof R ℕ N (ab.1 + ab.2) (DirectSum.lof R (DoubleComplex.Diag (ab.1 + ab.2)) (fun i => M i.1) ⟨ab, rfl⟩ x) :=
      DirectSum.toModule_lof R ab x
    have e2 : ∀ (n : ℕ) (y : N n), G (DirectSum.lof R ℕ N n y) = DirectSum.lof R ℕ (fun n => ↥(𝒜' n)) n (Tn' n y) :=
      fun n y => DirectSum.lmap_lof Tn' n y
    have e3 : ∀ (n : ℕ) (z : ↥(𝒜' n)), DirectSum.coeLinearMap 𝒜' (DirectSum.lof R ℕ (fun n => ↥(𝒜' n)) n z) = z :=
      fun n z => DirectSum.coeLinearMap_of 𝒜' n z
    rw [e1, e2, e3]
    show Ψ ab x = Tn (ab.1 + ab.2) (DirectSum.lof R (DoubleComplex.Diag (ab.1 + ab.2)) (fun i => M i.1) ⟨ab, rfl⟩ x)
    symm
    show DirectSum.toModule R (DoubleComplex.Diag (ab.1 + ab.2)) H' (fun i => Ψ i.1) _ = _
    exact DirectSum.toModule_lof (M := fun i : DoubleComplex.Diag (ab.1 + ab.2) => M i.1) R ⟨ab, rfl⟩ x
  rw [hfac]
  exact hcoe.comp (hG.comp hΦ)
