import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.TotallySplit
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_vertexNondegAt_act_scalarGL_iff

set_option autoImplicit false

open scoped TensorProduct
open LT.LatticeTree CerednikDrinfeld CerednikDrinfeld.FormalOmega

open scoped Matrix

namespace B24VH

variable {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
variable {B : Type} [CommRing B] [Algebra 𝒪 B]

theorem map_sup_smul_top {V W : Type} [AddCommGroup V] [AddCommGroup W] [Module B V] [Module B W]
    (Φ : V ≃ₗ[B] W) (S : Submodule B V) (𝔭 : Ideal B) :
    (S ⊔ 𝔭 • ⊤).map Φ.toLinearMap = S.map Φ.toLinearMap ⊔ 𝔭 • ⊤ := by
  rw [Submodule.map_sup, Submodule.map_smul'', Submodule.map_top, LinearEquiv.range]

theorem act_act (g h : Matrix.GeneralLinearGroup (Fin 2) K) (M : FullLattice 𝒪 K) :
    FullLattice.act g (FullLattice.act h M) = FullLattice.act (g * h) M :=
  Subtype.ext (latticeMap_mul g h M.1).symm

theorem act_one (M : FullLattice 𝒪 K) : FullLattice.act (1 : Matrix.GeneralLinearGroup (Fin 2) K) M = M :=
  Subtype.ext (latticeMap_one M.1)

theorem vertexNondegAt_of_act (π : 𝒪) (d : DeligneDatum (K := K) π B) (𝔭 : Ideal B) (c : Kˣ) (M : FullLattice 𝒪 K)
    (H : d.VertexNondegAt π 𝔭 (FullLattice.act (scalarGL c) M)) : d.VertexNondegAt π 𝔭 M := by
  intro v hv hmem
  have hcv : (c : K) • (v : Fin 2 → K) ∈ (FullLattice.act (scalarGL c) M).1 :=
    mem_latticeMap_scalarGL.mpr ⟨v, v.2, rfl⟩
  apply H ⟨(c : K) • (v : Fin 2 → K), hcv⟩
  · rintro ⟨w', hw'⟩
    obtain ⟨w, hw, hww'⟩ := mem_latticeMap_scalarGL.mp w'.2
    apply hv
    refine ⟨⟨w, hw⟩, ?_⟩
    have h1 : (c : K) • (v : Fin 2 → K) = (c : K) • (algebraMap 𝒪 K π • w) := by
      rw [smul_comm, hww']; exact hw'
    exact smul_right_injective _ c.ne_zero h1
  · rw [d.homothety c M, ← map_sup_smul_top]
    have key : actBaseChange B (scalarGL c) M ((1 : B) ⊗ₜ[𝒪] v) =
        (1 : B) ⊗ₜ[𝒪] (⟨(c : K) • (v : Fin 2 → K), hcv⟩ : ↥(FullLattice.act (scalarGL c) M).1) := by
      show (1 : B) ⊗ₜ[𝒪] latticeMapEquiv (scalarGL c) M.1 v = _
      congr 1
      apply Subtype.ext
      rw [coe_latticeMapEquiv_apply, scalarGL_mulVec]
    rw [← key]
    exact Submodule.mem_map_of_mem hmem

end B24VH

open B24VH in
theorem solution
    {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] (π : 𝒪)
    {B : Type} [CommRing B] [Algebra 𝒪 B] (d : DeligneDatum (K := K) π B) (𝔭 : Ideal B) (c : Kˣ) (M : FullLattice 𝒪 K) :
    d.VertexNondegAt π 𝔭 (FullLattice.act (scalarGL c) M) ↔ d.VertexNondegAt π 𝔭 M := by
  constructor
  · exact vertexNondegAt_of_act π d 𝔭 c M
  · intro h
    have := vertexNondegAt_of_act π d 𝔭 c⁻¹ (FullLattice.act (scalarGL c) M)
    rw [act_act, ← scalarGL_mul, inv_mul_cancel, scalarGL_one, act_one] at this
    exact this h
