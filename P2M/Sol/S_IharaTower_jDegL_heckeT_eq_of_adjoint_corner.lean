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
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IharaTower_jDegL_heckeT_eq_of_adjoint_corner

set_option autoImplicit false

open CohCarrier IharaLemma IharaTower IharaTower.CornerData CongruenceSubgroup
open scoped MatrixGroups

namespace CohL2
namespace S2

variable {N q : ℕ} [NeZero N] [NeZero q] [NeZero (N * q)]
    {Hs : Subgroup (ZMod N)ˣ} {Hs' : Subgroup (ZMod (N * q))ˣ}
    (h1 : LevelLE N (N * q) Hs Hs' 1) (hq' : LevelLE N (N * q) Hs Hs' q)
    {𝒪 : Type} [CommRing 𝒪]
    {𝕋 𝕋' : Type} [CommRing 𝕋] [CommRing 𝕋'] [Algebra 𝒪 𝕋] [Algebra 𝒪 𝕋']
    [Module 𝕋 (H1 N Hs 𝒪)] [Module 𝕋' (H1 (N * q) Hs' 𝒪)]
    [IsScalarTower 𝒪 𝕋 (H1 N Hs 𝒪)] [IsScalarTower 𝒪 𝕋' (H1 (N * q) Hs' 𝒪)]
    (cd : H1CornerData (𝒪 := 𝒪) N Hs 𝒪 𝕋) (cd' : H1CornerData (𝒪 := 𝒪) (N * q) Hs' 𝒪 𝕋')
    (mi1 : ∀ m : cd.cornerModule, iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 (m : H1 N Hs 𝒪) ∈
      cornerSubmodule (M := H1 (N * q) Hs' 𝒪) (cd'.split.e cd'.idx))
    (miq : ∀ m : cd.cornerModule, iDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (m : H1 N Hs 𝒪) ∈
      cornerSubmodule (M := H1 (N * q) Hs' 𝒪) (cd'.split.e cd'.idx))
    (mjq : ∀ m' : cd'.cornerModule, jDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (m' : H1 (N * q) Hs' 𝒪) ∈
      cornerSubmodule (M := H1 N Hs 𝒪) (cd.split.e cd.idx))
    (mj1 : ∀ m' : cd'.cornerModule, jDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 (m' : H1 (N * q) Hs' 𝒪) ∈
      cornerSubmodule (M := H1 N Hs 𝒪) (cd.split.e cd.idx))
    (hadj0 : ∀ (m' : cd'.cornerModule) (m : cd.cornerModule),
      cd.pairing.B ⟨jDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (m' : H1 (N * q) Hs' 𝒪), mjq m'⟩ m =
        cd'.pairing.B m' ⟨iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 (m : H1 N Hs 𝒪), mi1 m⟩)
    (hadj1 : ∀ (m' : cd'.cornerModule) (m : cd.cornerModule),
      cd.pairing.B ⟨jDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 (m' : H1 (N * q) Hs' 𝒪), mj1 m'⟩ m =
        cd'.pairing.B m' ⟨iDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (m : H1 N Hs 𝒪), miq m⟩)
    (hUm : ∀ m' : cd'.cornerModule, heckeT (N * q) Hs' q 𝒪 (m' : H1 (N * q) Hs' 𝒪) ∈
      cornerSubmodule (M := H1 (N * q) Hs' 𝒪) (cd'.split.e cd'.idx))
    (hmove : ∀ (m' : cd'.cornerModule) (y : cd'.cornerModule),
      cd'.pairing.B ⟨heckeT (N * q) Hs' q 𝒪 (m' : H1 (N * q) Hs' 𝒪), hUm m'⟩ y =
        cd'.pairing.B m' ⟨heckeT (N * q) Hs' q 𝒪 (y : H1 (N * q) Hs' 𝒪), hUm y⟩)

include mi1 miq mjq mj1 hadj0 hadj1 hUm hmove

theorem r1
    (hUq : ∀ v : H1 N Hs 𝒪, heckeT (N * q) Hs' q 𝒪 (iDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' v) =
      q • iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 v)
    (m' : cd'.cornerModule) :
    (⟨jDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 (heckeT (N * q) Hs' q 𝒪 (m' : H1 (N * q) Hs' 𝒪)), mj1 ⟨_, hUm m'⟩⟩ :
        cd.cornerModule) =
      q • (⟨jDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (m' : H1 (N * q) Hs' 𝒪), mjq m'⟩ : cd.cornerModule) := by
  apply cd.pairing.perfect.1
  refine LinearMap.ext fun x => ?_
  rw [map_nsmul, LinearMap.smul_apply, hadj1 ⟨_, hUm m'⟩ x, hmove m' ⟨_, miq x⟩, hadj0 m' x]
  have hUx : (⟨heckeT (N * q) Hs' q 𝒪 (iDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (x : H1 N Hs 𝒪)), hUm ⟨_, miq x⟩⟩ :
        cd'.cornerModule) =
      q • (⟨iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 (x : H1 N Hs 𝒪), mi1 x⟩ : cd'.cornerModule) := by
    apply Subtype.ext
    rw [Submodule.coe_smul_of_tower]
    exact hUq x
  show cd'.pairing.B m' ⟨heckeT (N * q) Hs' q 𝒪 (iDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (x : H1 N Hs 𝒪)), hUm ⟨_, miq x⟩⟩ =
    q • cd'.pairing.B m' ⟨iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 (x : H1 N Hs 𝒪), mi1 x⟩
  rw [hUx, map_nsmul]

theorem r2
    (hdia : ∀ (σ : Gamma0 N) (v : H1 N Hs 𝒪),
      v ∈ cornerSubmodule (M := H1 N Hs 𝒪) (cd.split.e cd.idx) → diamondRaw N Hs 𝒪 σ v = v)
    (Tq : cd.cornerRing)
    (hTq : ∀ m : cd.cornerModule, ((Tq • m : cd.cornerModule) : H1 N Hs 𝒪) = heckeT N Hs q 𝒪 (m : H1 N Hs 𝒪))
    (σ : Gamma0 N)
    (hU1 : ∀ v : H1 N Hs 𝒪, heckeT (N * q) Hs' q 𝒪 (iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 v) =
      iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 (heckeT N Hs q 𝒪 v) - iDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (diamondRaw N Hs 𝒪 σ v))
    (m' : cd'.cornerModule) :
    (⟨jDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (heckeT (N * q) Hs' q 𝒪 (m' : H1 (N * q) Hs' 𝒪)), mjq ⟨_, hUm m'⟩⟩ :
        cd.cornerModule) =
      Tq • (⟨jDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (m' : H1 (N * q) Hs' 𝒪), mjq m'⟩ : cd.cornerModule) -
        ⟨jDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 (m' : H1 (N * q) Hs' 𝒪), mj1 m'⟩ := by
  apply cd.pairing.perfect.1
  refine LinearMap.ext fun x => ?_
  rw [map_sub, LinearMap.sub_apply, cd.pairing.selfAdjoint, hadj0 ⟨_, hUm m'⟩ x, hmove m' ⟨_, mi1 x⟩,
    hadj0 m' (Tq • x), hadj1 m' x]
  have hUx : (⟨heckeT (N * q) Hs' q 𝒪 (iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 (x : H1 N Hs 𝒪)), hUm ⟨_, mi1 x⟩⟩ :
        cd'.cornerModule) =
      (⟨iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 ((Tq • x : cd.cornerModule) : H1 N Hs 𝒪), mi1 (Tq • x)⟩ : cd'.cornerModule) -
        ⟨iDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (x : H1 N Hs 𝒪), miq x⟩ := by
    apply Subtype.ext
    rw [Submodule.coe_sub]
    show heckeT (N * q) Hs' q 𝒪 (iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 (x : H1 N Hs 𝒪)) =
      iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 ((Tq • x : cd.cornerModule) : H1 N Hs 𝒪) - iDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (x : H1 N Hs 𝒪)
    rw [hTq x, hU1, hdia σ _ x.2]
  show cd'.pairing.B m' ⟨heckeT (N * q) Hs' q 𝒪 (iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 (x : H1 N Hs 𝒪)), hUm ⟨_, mi1 x⟩⟩ =
    cd'.pairing.B m' ⟨iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 ((Tq • x : cd.cornerModule) : H1 N Hs 𝒪), mi1 (Tq • x)⟩ -
      cd'.pairing.B m' ⟨iDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (x : H1 N Hs 𝒪), miq x⟩
  rw [hUx, map_sub]

end CohL2.S2

theorem solution
    (N q : ℕ) [NeZero N] [NeZero q] [NeZero (N * q)]
    (Hs : Subgroup (ZMod N)ˣ) (Hs' : Subgroup (ZMod (N * q))ˣ)
    (h1 : LevelLE N (N * q) Hs Hs' 1) (hq' : LevelLE N (N * q) Hs Hs' q)
    {𝒪 : Type} [CommRing 𝒪]
    {𝕋 𝕋' : Type} [CommRing 𝕋] [CommRing 𝕋'] [Algebra 𝒪 𝕋] [Algebra 𝒪 𝕋']
    [Module 𝕋 (H1 N Hs 𝒪)] [Module 𝕋' (H1 (N * q) Hs' 𝒪)]
    [IsScalarTower 𝒪 𝕋 (H1 N Hs 𝒪)] [IsScalarTower 𝒪 𝕋' (H1 (N * q) Hs' 𝒪)]
    (cd : H1CornerData (𝒪 := 𝒪) N Hs 𝒪 𝕋) (cd' : H1CornerData (𝒪 := 𝒪) (N * q) Hs' 𝒪 𝕋')
    [Module.Finite 𝒪 cd.cornerModule] [Module.Free 𝒪 cd.cornerModule]
    (hci : ∀ (k : Fin 2) (v : H1 N Hs 𝒪), v ∈ cornerSubmodule (M := H1 N Hs 𝒪) (cd.split.e cd.idx) →
      ![iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1, iDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq'] k v
        ∈ cornerSubmodule (M := H1 (N * q) Hs' 𝒪) (cd'.split.e cd'.idx))
    (hcj : ∀ (k : Fin 2) (v' : H1 (N * q) Hs' 𝒪),
      v' ∈ cornerSubmodule (M := H1 (N * q) Hs' 𝒪) (cd'.split.e cd'.idx) →
      ![jDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq', jDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1] k v'
        ∈ cornerSubmodule (M := H1 N Hs 𝒪) (cd.split.e cd.idx))
    (hadj : ∀ (k : Fin 2) (m' : cd'.cornerModule) (m : cd.cornerModule),
      cd.pairing.B ⟨![jDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq', jDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1] k m', hcj k _ m'.2⟩ m =
        cd'.pairing.B m' ⟨![iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1, iDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq'] k m, hci k _ m.2⟩)
    (hU : ∀ v' : H1 (N * q) Hs' 𝒪, v' ∈ cornerSubmodule (M := H1 (N * q) Hs' 𝒪) (cd'.split.e cd'.idx) →
      heckeT (N * q) Hs' q 𝒪 v' ∈ cornerSubmodule (M := H1 (N * q) Hs' 𝒪) (cd'.split.e cd'.idx))
    (hUadj : ∀ (x y Ux Uy : cd'.cornerModule),
      (Ux : H1 (N * q) Hs' 𝒪) = heckeT (N * q) Hs' q 𝒪 x → (Uy : H1 (N * q) Hs' 𝒪) = heckeT (N * q) Hs' q 𝒪 y →
      cd'.pairing.B Ux y = cd'.pairing.B x Uy)
    (hdia : ∀ (σ : Gamma0 N) (v : H1 N Hs 𝒪),
      v ∈ cornerSubmodule (M := H1 N Hs 𝒪) (cd.split.e cd.idx) → diamondRaw N Hs 𝒪 σ v = v)
    (Tq : cd.cornerRing)
    (hTq : ∀ m : cd.cornerModule, ((Tq • m : cd.cornerModule) : H1 N Hs 𝒪) = heckeT N Hs q 𝒪 (m : H1 N Hs 𝒪))

    (hUq : ∀ v : H1 N Hs 𝒪, heckeT (N * q) Hs' q 𝒪 (iDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' v) =
      q • iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 v)
    (σ : Gamma0 N)
    (hU1 : ∀ v : H1 N Hs 𝒪, heckeT (N * q) Hs' q 𝒪 (iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 v) =
      iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 (heckeT N Hs q 𝒪 v) - iDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (diamondRaw N Hs 𝒪 σ v)) :
    (∀ m' : cd'.cornerModule,
      jDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 (heckeT (N * q) Hs' q 𝒪 (m' : H1 (N * q) Hs' 𝒪)) =
        q • jDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (m' : H1 (N * q) Hs' 𝒪)) ∧
    (∀ m' : cd'.cornerModule,
      jDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (heckeT (N * q) Hs' q 𝒪 (m' : H1 (N * q) Hs' 𝒪)) =
        heckeT N Hs q 𝒪 (jDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (m' : H1 (N * q) Hs' 𝒪)) -
          jDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 (m' : H1 (N * q) Hs' 𝒪)) := by
  have mi1 : ∀ m : cd.cornerModule, iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 (m : H1 N Hs 𝒪) ∈
      cornerSubmodule (M := H1 (N * q) Hs' 𝒪) (cd'.split.e cd'.idx) := fun m => hci 0 _ m.2
  have miq : ∀ m : cd.cornerModule, iDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (m : H1 N Hs 𝒪) ∈
      cornerSubmodule (M := H1 (N * q) Hs' 𝒪) (cd'.split.e cd'.idx) := fun m => hci 1 _ m.2
  have mjq : ∀ m' : cd'.cornerModule, jDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (m' : H1 (N * q) Hs' 𝒪) ∈
      cornerSubmodule (M := H1 N Hs 𝒪) (cd.split.e cd.idx) := fun m' => hcj 0 _ m'.2
  have mj1 : ∀ m' : cd'.cornerModule, jDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 (m' : H1 (N * q) Hs' 𝒪) ∈
      cornerSubmodule (M := H1 N Hs 𝒪) (cd.split.e cd.idx) := fun m' => hcj 1 _ m'.2
  have hadj0 : ∀ (m' : cd'.cornerModule) (m : cd.cornerModule),
      cd.pairing.B ⟨jDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (m' : H1 (N * q) Hs' 𝒪), mjq m'⟩ m =
        cd'.pairing.B m' ⟨iDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 (m : H1 N Hs 𝒪), mi1 m⟩ := by
    intro m' m; exact hadj 0 m' m
  have hadj1 : ∀ (m' : cd'.cornerModule) (m : cd.cornerModule),
      cd.pairing.B ⟨jDegL N (N * q) Hs Hs' 1 𝒪 𝒪 h1 (m' : H1 (N * q) Hs' 𝒪), mj1 m'⟩ m =
        cd'.pairing.B m' ⟨iDegL N (N * q) Hs Hs' q 𝒪 𝒪 hq' (m : H1 N Hs 𝒪), miq m⟩ := by
    intro m' m; exact hadj 1 m' m
  have hUm : ∀ m' : cd'.cornerModule, heckeT (N * q) Hs' q 𝒪 (m' : H1 (N * q) Hs' 𝒪) ∈
      cornerSubmodule (M := H1 (N * q) Hs' 𝒪) (cd'.split.e cd'.idx) := fun m' => hU _ m'.2
  have hmove : ∀ (m' : cd'.cornerModule) (y : cd'.cornerModule),
      cd'.pairing.B ⟨heckeT (N * q) Hs' q 𝒪 (m' : H1 (N * q) Hs' 𝒪), hUm m'⟩ y =
        cd'.pairing.B m' ⟨heckeT (N * q) Hs' q 𝒪 (y : H1 (N * q) Hs' 𝒪), hUm y⟩ :=
    fun m' y => hUadj m' y ⟨_, hUm m'⟩ ⟨_, hUm y⟩ rfl rfl
  refine ⟨fun m' => ?_, fun m' => ?_⟩
  · have := congrArg (fun z : cd.cornerModule => (z : H1 N Hs 𝒪))
      (CohL2.S2.r1 h1 hq' cd cd' mi1 miq mjq mj1 hadj0 hadj1 hUm hmove hUq m')
    simpa using this
  · have := congrArg (fun z : cd.cornerModule => (z : H1 N Hs 𝒪))
      (CohL2.S2.r2 h1 hq' cd cd' mi1 miq mjq mj1 hadj0 hadj1 hUm hmove hdia Tq hTq σ hU1 m')
    simpa [Submodule.coe_sub, hTq] using this
