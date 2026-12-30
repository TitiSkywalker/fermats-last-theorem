module
public import Definitions.Def_CohCarrier_LevelPairing
import Lean.Compiler.LCNF.Main
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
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
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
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
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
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
import Lean.Elab.Tactic.Ext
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
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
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
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
import Std.Time.DateTime.Timestamp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IharaTower_iDegL_one_unitRoot_sub_iDegL_intertwines_heckeT

set_option autoImplicit false

namespace CohL2
namespace Wiles

open CohCarrier IharaLemma IharaTower IharaTower.CornerData CongruenceSubgroup
open scoped MatrixGroups

theorem intertwining {N q : ℕ} [NeZero N] [NeZero q] [NeZero (N * q)]
    {Hs : Subgroup (ZMod N)ˣ} {Hs' : Subgroup (ZMod (N * q))ˣ}
    (h1 : LevelLE N (N * q) Hs Hs' 1) (hq' : LevelLE N (N * q) Hs Hs' q)
    {𝒪 : Type} [CommRing 𝒪] {𝕋 : Type} [CommRing 𝕋] [Algebra 𝒪 𝕋]
    [Module 𝕋 (H1 N Hs 𝒪)] [IsScalarTower 𝒪 𝕋 (H1 N Hs 𝒪)]
    (cd : H1CornerData (𝒪 := 𝒪) N Hs 𝒪 𝕋) (tp αt : cd.cornerRing)
    (hquad : αt * αt - tp * αt + algebraMap 𝒪 cd.cornerRing (q : 𝒪) = 0)
    (hTp : ∀ m : cd.cornerModule, ((tp • m : cd.cornerModule) : H1 N Hs 𝒪) = heckeT N Hs q 𝒪 (m : H1 N Hs 𝒪))
    (hdia : ∀ (σ : Gamma0 N) (v : H1 N Hs 𝒪),
      v ∈ cornerSubmodule (M := H1 N Hs 𝒪) (cd.split.e cd.idx) → diamondRaw N Hs 𝒪 σ v = v)
    (σ : Gamma0 N)
    (hU1 : ∀ v : H1 N Hs 𝒪, heckeT (N * q) Hs' q 𝒪 (iDeg' N (N * q) Hs Hs' 1 𝒪 h1 v) =
      iDeg' N (N * q) Hs Hs' 1 𝒪 h1 (heckeT N Hs q 𝒪 v) - iDeg' N (N * q) Hs Hs' q 𝒪 hq' (diamondRaw N Hs 𝒪 σ v))
    (hUq : ∀ v : H1 N Hs 𝒪, heckeT (N * q) Hs' q 𝒪 (iDeg' N (N * q) Hs Hs' q 𝒪 hq' v) =
      q • iDeg' N (N * q) Hs Hs' 1 𝒪 h1 v)
    (m : cd.cornerModule) :
    iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 ((αt • (αt • m) : cd.cornerModule) : H1 N Hs 𝒪)
        - iDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' ((αt • m : cd.cornerModule) : H1 N Hs 𝒪) =
      heckeT (N * q) Hs' q 𝒪 (iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 ((αt • m : cd.cornerModule) : H1 N Hs 𝒪)
        - iDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (m : H1 N Hs 𝒪)) := by

  set ι1 := iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 with hι1
  set ιq := iDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' with hιq
  have e1 : ∀ v, ι1 v = iDeg' N (N * q) Hs Hs' 1 𝒪 h1 v := fun _ => rfl
  have eq : ∀ v, ιq v = iDeg' N (N * q) Hs Hs' q 𝒪 hq' v := fun _ => rfl
  have hR : heckeT (N * q) Hs' q 𝒪 (ι1 ((αt • m : cd.cornerModule) : H1 N Hs 𝒪)) =
      ι1 ((tp • (αt • m) : cd.cornerModule) : H1 N Hs 𝒪) - ιq ((αt • m : cd.cornerModule) : H1 N Hs 𝒪) := by
    rw [e1, hU1, hdia σ _ (αt • m).2, ← hTp, ← e1, ← eq]
  have hL : heckeT (N * q) Hs' q 𝒪 (ιq (m : H1 N Hs 𝒪)) =
      ι1 ((algebraMap 𝒪 cd.cornerRing (q : 𝒪) • m : cd.cornerModule) : H1 N Hs 𝒪) := by
    rw [eq, hUq, ← e1, algebraMap_smul, Submodule.coe_smul_of_tower, map_smul, Nat.cast_smul_eq_nsmul]
  rw [map_sub (heckeT (N * q) Hs' q 𝒪), hR, hL]
  have hq2 : αt • (αt • m) = tp • (αt • m) - algebraMap 𝒪 cd.cornerRing (q : 𝒪) • m := by
    rw [← show (αt * αt) • m = αt • (αt • m) from mul_smul αt αt m,
      ← show (tp * αt) • m = tp • (αt • m) from mul_smul tp αt m,
      ← show (tp * αt - algebraMap 𝒪 cd.cornerRing (q : 𝒪)) • m =
          (tp * αt) • m - algebraMap 𝒪 cd.cornerRing (q : 𝒪) • m from sub_smul _ _ m]
    congr 1
    linear_combination hquad
  rw [hq2, Submodule.coe_sub, map_sub]
  abel

end CohL2.Wiles

open CohCarrier IharaLemma IharaTower in
theorem solution
    {N q : ℕ} [NeZero N] [NeZero q] [NeZero (N * q)]
    {Hs : Subgroup (ZMod N)ˣ} {Hs' : Subgroup (ZMod (N * q))ˣ}
    (h1 : LevelLE N (N * q) Hs Hs' 1) (hq' : LevelLE N (N * q) Hs Hs' q)
    {𝒪 : Type} [CommRing 𝒪] {𝕋 : Type} [CommRing 𝕋] [Algebra 𝒪 𝕋]
    [Module 𝕋 (H1 N Hs 𝒪)] [IsScalarTower 𝒪 𝕋 (H1 N Hs 𝒪)]
    (cd : H1CornerData (𝒪 := 𝒪) N Hs 𝒪 𝕋) (tp αt : cd.cornerRing)
    (hquad : αt * αt - tp * αt + algebraMap 𝒪 cd.cornerRing (q : 𝒪) = 0)
    (hTp : ∀ m : cd.cornerModule, ((tp • m : cd.cornerModule) : H1 N Hs 𝒪) = heckeT N Hs q 𝒪 (m : H1 N Hs 𝒪))
    (hdia : ∀ (σ : CongruenceSubgroup.Gamma0 N) (v : H1 N Hs 𝒪),
      v ∈ cornerSubmodule (M := H1 N Hs 𝒪) (cd.split.e cd.idx) → diamondRaw N Hs 𝒪 σ v = v)
    (σ : CongruenceSubgroup.Gamma0 N)
    (hU1 : ∀ v : H1 N Hs 𝒪, heckeT (N * q) Hs' q 𝒪 (iDeg' N (N * q) Hs Hs' 1 𝒪 h1 v) =
      iDeg' N (N * q) Hs Hs' 1 𝒪 h1 (heckeT N Hs q 𝒪 v) - iDeg' N (N * q) Hs Hs' q 𝒪 hq' (diamondRaw N Hs 𝒪 σ v))
    (hUq : ∀ v : H1 N Hs 𝒪, heckeT (N * q) Hs' q 𝒪 (iDeg' N (N * q) Hs Hs' q 𝒪 hq' v) =
      q • iDeg' N (N * q) Hs Hs' 1 𝒪 h1 v)
    (m : cd.cornerModule) :
    iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 ((αt • (αt • m) : cd.cornerModule) : H1 N Hs 𝒪)
        - iDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' ((αt • m : cd.cornerModule) : H1 N Hs 𝒪) =
      heckeT (N * q) Hs' q 𝒪 (iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 ((αt • m : cd.cornerModule) : H1 N Hs 𝒪)
        - iDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (m : H1 N Hs 𝒪)) :=
  CohL2.Wiles.intertwining h1 hq' cd tp αt hquad hTp hdia σ hU1 hUq m
