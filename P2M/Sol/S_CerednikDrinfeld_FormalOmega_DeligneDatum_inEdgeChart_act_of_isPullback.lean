import Mathlib
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlanePoints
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_of_isPullback

set_option autoImplicit false

open scoped TensorProduct
open LT.LatticeTree CerednikDrinfeld CerednikDrinfeld.FormalOmega

open scoped Matrix

namespace B24T

variable {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
variable {B : Type} [CommRing B] [Algebra 𝒪 B]

theorem comap_sup_smul_top {V W : Type} [AddCommGroup V] [AddCommGroup W] [Module B V] [Module B W]
    (Φ : V ≃ₗ[B] W) (S : Submodule B W) (𝔭 : Ideal B) :
    (S ⊔ 𝔭 • ⊤).comap Φ.toLinearMap = S.comap Φ.toLinearMap ⊔ 𝔭 • ⊤ := by
  rw [Submodule.comap_equiv_eq_map_symm, Submodule.comap_equiv_eq_map_symm, Submodule.map_sup,
    Submodule.map_smul'', Submodule.map_top, LinearEquiv.range]

theorem edgeNondegAt_act_of_isPullback
    {π : 𝒪} (h : Matrix.GeneralLinearGroup (Fin 2) K) {d d' : DeligneDatum (K := K) π B}
    (hd : DeligneDatum.IsPullback (K := K) (π := π) B h d d')
    {M' M : FullLattice 𝒪 K} (𝔭 : Ideal B) (hd' : d'.EdgeNondegAt π 𝔭 M' M) :
    d.EdgeNondegAt π 𝔭 (FullLattice.act h M') (FullLattice.act h M) := by
  obtain ⟨hle, hπ, h1, h2⟩ := hd'
  refine ⟨latticeMap_mono h hle, ?_, ?_, ?_⟩
  · intro v
    obtain ⟨w, hw, hwv⟩ := mem_latticeMap.mp v.2
    rw [← hwv, ← Matrix.mulVec_smul]
    exact mulVec_mem_latticeMap (hπ ⟨w, hw⟩)
  · intro v hv hmem
    obtain ⟨w, hw, hwv⟩ := mem_latticeMap.mp v.2
    have hw' : (w : Fin 2 → K) ∉ M'.1 := by
      intro hw'
      apply hv
      rw [← hwv]
      exact mulVec_mem_latticeMap hw'
    apply h1 ⟨w, hw⟩ hw'
    rw [hd M, ← comap_sup_smul_top, Submodule.mem_comap]
    have key : (actBaseChange B h M).toLinearMap ((1 : B) ⊗ₜ[𝒪] (⟨w, hw⟩ : ↥M.1)) = (1 : B) ⊗ₜ[𝒪] v := by
      show (1 : B) ⊗ₜ[𝒪] latticeMapEquiv h M.1 ⟨w, hw⟩ = (1 : B) ⊗ₜ[𝒪] v
      congr 1
      apply Subtype.ext
      rw [coe_latticeMapEquiv_apply]
      exact hwv
    rw [key]
    exact hmem
  · intro v' hv' hmem
    obtain ⟨w', hw', hwv'⟩ := mem_latticeMap.mp v'.2
    have hnd : ¬ ∃ u : ↥M.1, ((⟨w', hw'⟩ : ↥M'.1) : Fin 2 → K) = algebraMap 𝒪 K π • (u : Fin 2 → K) := by
      rintro ⟨u, hu⟩
      apply hv'
      refine ⟨⟨(h : Matrix (Fin 2) (Fin 2) K) *ᵥ (u : Fin 2 → K), mulVec_mem_latticeMap u.2⟩, ?_⟩
      show (v' : Fin 2 → K) = algebraMap 𝒪 K π • ((h : Matrix (Fin 2) (Fin 2) K) *ᵥ (u : Fin 2 → K))
      rw [← Matrix.mulVec_smul, ← hwv']
      exact congrArg _ hu
    apply h2 ⟨w', hw'⟩ hnd
    rw [hd M', ← comap_sup_smul_top, Submodule.mem_comap]
    have key : (actBaseChange B h M').toLinearMap ((1 : B) ⊗ₜ[𝒪] (⟨w', hw'⟩ : ↥M'.1)) = (1 : B) ⊗ₜ[𝒪] v' := by
      show (1 : B) ⊗ₜ[𝒪] latticeMapEquiv h M'.1 ⟨w', hw'⟩ = (1 : B) ⊗ₜ[𝒪] v'
      congr 1
      apply Subtype.ext
      rw [coe_latticeMapEquiv_apply]
      exact hwv'
    rw [key]
    exact hmem

end B24T

theorem solution
    {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] {π : 𝒪}
    {B : Type} [CommRing B] [Algebra 𝒪 B]
    (h : Matrix.GeneralLinearGroup (Fin 2) K) {d d' : DeligneDatum (K := K) π B}
    (hd : DeligneDatum.IsPullback (K := K) (π := π) B h d d')
    {M' M : FullLattice 𝒪 K} (hd' : d'.InEdgeChart π M' M) :
    d.InEdgeChart π (FullLattice.act h M') (FullLattice.act h M) :=
  fun 𝔭 h𝔭 => B24T.edgeNondegAt_act_of_isPullback h hd 𝔭 (hd' 𝔭 h𝔭)
