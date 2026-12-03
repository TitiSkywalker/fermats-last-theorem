import Mathlib.Algebra.Category.ModuleCat.Projective
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneDatum
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneFunctor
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_eq_of_forall_map_algClosed_eq_of_isReduced

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.FormalOmega
open scoped TensorProduct
open LT.LatticeTree TensorProduct

theorem N4Aux.line_le_of_forall_map_eq
    {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] (π : 𝒪)
    {B : Type} [CommRing B] [Algebra 𝒪 B] [IsReduced B]
    (e e' : DeligneDatum (K := K) π B)
    (h : ∀ (Ω : Type) [Field Ω] [IsAlgClosed Ω] [Algebra 𝒪 Ω] (f : B →ₐ[𝒪] Ω),
      DeligneDatum.map (K := K) π f e = DeligneDatum.map (K := K) π f e')
    (M : FullLattice 𝒪 K) : e.line M ≤ e'.line M := by
  intro x hx
  haveI := e'.invertible M
  rw [← Submodule.Quotient.mk_eq_zero, ← Submodule.mkQ_apply, ← Module.forall_dual_apply_eq_zero_iff B]
  intro φ
  apply IsNilpotent.eq_zero
  rw [nilpotent_iff_mem_prime]
  intro 𝔭 h𝔭
  haveI := h𝔭

  let Ω : Type := AlgebraicClosure (FractionRing (B ⧸ 𝔭))
  let f : B →ₐ[𝒪] Ω := IsScalarTower.toAlgHom 𝒪 B Ω
  have hf : ∀ b, algebraMap B Ω b = f b := fun _ => rfl

  suffices hzero : f (φ ((e'.line M).mkQ x)) = 0 by
    have h0 : algebraMap B Ω (φ ((e'.line M).mkQ x)) = 0 := hzero
    rwa [IsScalarTower.algebraMap_apply B (B ⧸ 𝔭) Ω,
      IsScalarTower.algebraMap_apply (B ⧸ 𝔭) (FractionRing (B ⧸ 𝔭)) Ω,
      map_eq_zero_iff _ (algebraMap (FractionRing (B ⧸ 𝔭)) Ω).injective,
      map_eq_zero_iff _ (IsFractionRing.injective (B ⧸ 𝔭) (FractionRing (B ⧸ 𝔭))),
      Ideal.Quotient.algebraMap_eq, Ideal.Quotient.eq_zero_iff_mem] at h0

  let ψ : latticeBaseChange 𝒪 K Ω M →ₗ[Ω] Ω :=
    (AlgebraTensorModule.rid B Ω Ω).toLinearMap ∘ₗ (LinearMap.baseChange Ω φ) ∘ₗ
      Module.Grassmannian.baseChangeMkQ Ω (e'.line M)
  have hψx : ψ (LinearMap.rTensor (↥M.1) f.toLinearMap x) = f (φ ((e'.line M).mkQ x)) := by
    simp only [ψ, LinearMap.comp_apply, LinearEquiv.coe_coe]
    rw [← cancelBaseChange_one_tmul f hf M x, Module.Grassmannian.baseChangeMkQ, LinearMap.comp_apply,
      LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply, LinearMap.baseChange_tmul, Submodule.mkQ_apply,
      LinearMap.baseChange_tmul, AlgebraTensorModule.rid_tmul, Algebra.smul_def, mul_one]
    rfl
  have hψN : ∀ y ∈ lineBaseChange f M (e'.line M), ψ y = 0 := by
    intro y hy
    rw [lineBaseChange_eq_ker f hf M (e'.line M), LinearMap.mem_ker] at hy
    simp only [ψ, LinearMap.comp_apply, hy, map_zero]
  rw [← hψx]
  apply hψN
  have hlines : (DeligneDatum.map (K := K) π f e).line M = (DeligneDatum.map (K := K) π f e').line M := by
    rw [h Ω f]
  change LinearMap.rTensor (↥M.1) f.toLinearMap x ∈ (DeligneDatum.map (K := K) π f e').line M
  rw [← hlines]
  exact Submodule.subset_span ⟨x, hx, rfl⟩

theorem solution
    {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] (π : 𝒪)
    {B : Type} [CommRing B] [Algebra 𝒪 B] [IsReduced B]
    (d d' : DeligneDatum (K := K) π B)
    (h : ∀ (Ω : Type) [Field Ω] [IsAlgClosed Ω] [Algebra 𝒪 Ω] (f : B →ₐ[𝒪] Ω),
      DeligneDatum.map (K := K) π f d = DeligneDatum.map (K := K) π f d') :
    d = d' := by
  apply DeligneDatum.ext'
  funext M
  exact le_antisymm (N4Aux.line_le_of_forall_map_eq π d d' h M)
    (N4Aux.line_le_of_forall_map_eq π d' d (fun Ω _ _ _ f => (h Ω f).symm) M)
