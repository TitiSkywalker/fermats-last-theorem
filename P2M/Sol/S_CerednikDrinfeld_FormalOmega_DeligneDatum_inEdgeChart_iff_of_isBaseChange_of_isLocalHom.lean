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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_iff_of_isBaseChange_of_isLocalHom

set_option autoImplicit false

open scoped TensorProduct
open LT.LatticeTree CerednikDrinfeld CerednikDrinfeld.FormalOmega

namespace P2mOmegaEdgeOpen

variable {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] (π : 𝒪)
variable {B : Type} [CommRing B] [Algebra 𝒪 B] {B' : Type} [CommRing B'] [Algebra 𝒪 B'] (f : B →ₐ[𝒪] B')

theorem eq_map_of_isBaseChange (d : DeligneDatum (K := K) π B) (d' : DeligneDatum (K := K) π B')
    (h : DeligneDatum.IsBaseChange (K := K) (π := π) f d d') : d' = d.map π f :=
  DeligneDatum.ext' (funext h)

theorem rTensor_mem_lineBaseChange_sup (M : FullLattice 𝒪 K) (N : Submodule B (latticeBaseChange 𝒪 K B M))
    (𝔭 : Ideal B) (𝔭' : Ideal B') (h𝔭 : 𝔭 ≤ 𝔭'.comap f) (x : latticeBaseChange 𝒪 K B M)
    (hx : x ∈ N ⊔ (𝔭 • ⊤ : Submodule B (latticeBaseChange 𝒪 K B M))) :
    LinearMap.rTensor (↥M.1) f.toLinearMap x ∈
      lineBaseChange f M N ⊔ (𝔭' • ⊤ : Submodule B' (latticeBaseChange 𝒪 K B' M)) := by
  obtain ⟨y, hy, z, hz, rfl⟩ := Submodule.mem_sup.mp hx
  rw [map_add]
  refine Submodule.add_mem_sup (Submodule.subset_span ⟨y, hy, rfl⟩) ?_
  refine Submodule.smul_induction_on (p := fun z => LinearMap.rTensor (↥M.1) f.toLinearMap z ∈
      (𝔭' • ⊤ : Submodule B' (latticeBaseChange 𝒪 K B' M))) hz (fun r hr n _ => ?_) (fun a b ha hb => ?_)
  · show LinearMap.rTensor (↥M.1) f.toLinearMap (r • n) ∈ _
    rw [rTensor_smul_left f M r n]
    exact Submodule.smul_mem_smul (h𝔭 hr) Submodule.mem_top
  · show LinearMap.rTensor (↥M.1) f.toLinearMap (a + b) ∈ _
    rw [map_add]
    exact add_mem ha hb

theorem edgeNondegAt_map (d : DeligneDatum (K := K) π B) (𝔭' : Ideal B') [𝔭'.IsPrime] (M' M : FullLattice 𝒪 K)
    (h : d.EdgeNondegAt π (𝔭'.comap f) M' M) : (d.map π f).EdgeNondegAt π 𝔭' M' M := by
  obtain ⟨hle, hπ, h1, h2⟩ := h
  refine ⟨hle, hπ, fun v hv => ?_, fun v' hv' => ?_⟩
  · rw [← rTensor_one_tmul f M v]
    exact rTensor_not_mem_lineBaseChange_sup f M (d.line M) (d.invertible M) 𝔭' _ (h1 v hv)
  · rw [← rTensor_one_tmul f M' v']
    exact rTensor_not_mem_lineBaseChange_sup f M' (d.line M') (d.invertible M') 𝔭' _ (h2 v' hv')

theorem edgeNondegAt_of_map (d : DeligneDatum (K := K) π B) (𝔭 : Ideal B) (𝔭' : Ideal B') (h𝔭 : 𝔭 ≤ 𝔭'.comap f)
    (M' M : FullLattice 𝒪 K) (h : (d.map π f).EdgeNondegAt π 𝔭' M' M) : d.EdgeNondegAt π 𝔭 M' M := by
  obtain ⟨hle, hπ, h1, h2⟩ := h
  refine ⟨hle, hπ, fun v hv hmem => ?_, fun v' hv' hmem => ?_⟩
  · apply h1 v hv
    rw [← rTensor_one_tmul f M v]
    exact rTensor_mem_lineBaseChange_sup f M (d.line M) 𝔭 𝔭' h𝔭 _ hmem
  · apply h2 v' hv'
    rw [← rTensor_one_tmul f M' v']
    exact rTensor_mem_lineBaseChange_sup f M' (d.line M') 𝔭 𝔭' h𝔭 _ hmem

theorem inEdgeChart_map (d : DeligneDatum (K := K) π B) (M' M : FullLattice 𝒪 K) (hd : d.InEdgeChart π M' M) :
    (d.map π f).InEdgeChart π M' M := fun 𝔭' h𝔭' => by
  haveI := h𝔭'
  exact edgeNondegAt_map π f d 𝔭' M' M (hd _ (Ideal.IsPrime.comap f))

theorem inEdgeChart_of_map [IsLocalRing B] [IsLocalRing B'] [IsLocalHom f] (d : DeligneDatum (K := K) π B)
    (M' M : FullLattice 𝒪 K) (hd : (d.map π f).InEdgeChart π M' M) : d.InEdgeChart π M' M := by
  intro 𝔭 h𝔭
  have hcomap : 𝔭 ≤ (IsLocalRing.maximalIdeal B').comap f := by
    intro x hx
    rw [Ideal.mem_comap, IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
    intro hu
    exact (IsLocalRing.le_maximalIdeal h𝔭.ne_top hx) (IsLocalHom.map_nonunit x hu)
  exact edgeNondegAt_of_map π f d 𝔭 (IsLocalRing.maximalIdeal B') hcomap M' M (hd _ inferInstance)

end P2mOmegaEdgeOpen

open P2mOmegaEdgeOpen in

theorem solution
    {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] (π : 𝒪)
    {B : Type} [CommRing B] [Algebra 𝒪 B] [IsLocalRing B]
    {B' : Type} [CommRing B'] [Algebra 𝒪 B'] [IsLocalRing B'] (f : B →ₐ[𝒪] B') [IsLocalHom f]
    (d : DeligneDatum (K := K) π B) (d' : DeligneDatum (K := K) π B')
    (hd' : DeligneDatum.IsBaseChange (K := K) (π := π) f d d') (M' M : FullLattice 𝒪 K) :
    d'.InEdgeChart π M' M ↔ d.InEdgeChart π M' M := by
  rw [eq_map_of_isBaseChange π f d d' hd']
  exact ⟨inEdgeChart_of_map π f d M' M, inEdgeChart_map π f d M' M⟩
