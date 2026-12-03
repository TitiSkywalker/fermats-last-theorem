import Mathlib.Data.FinEnum
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.WittVector.Isocrystal
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib
import Definitions.Def_AlgebraicGeometry_OModulePresheafHom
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
namespace P2MW.S_AlgebraicGeometry_OModulePresheaf_AffHom_nonempty_H0_equiv_and_HSucc_equiv_of_bijective

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

namespace P2mCechIso

open AlgebraicGeometry.OModulePresheaf

variable {R : Type u} [CommRing R] {V : Scheme.{u}} {π : V ⟶ Spec (.of R)} [IsSeparated π]
variable {F G : OModulePresheaf π} (φ : AffHom F G) (hφ : ∀ U : V.affineOpens, Function.Bijective (φ.app U))
variable (K : V.OrderedAffineCover)

include hφ in
theorem cochainMap_bijective (i : ℕ) : Function.Bijective (φ.cochainMap K i) := by
  constructor
  · intro x y h
    exact funext fun s => (hφ (K.affineInter π s)).1 (congrFun h s)
  · intro y
    exact ⟨fun s => ((hφ (K.affineInter π s)).2 (y s)).choose,
      funext fun s => ((hφ (K.affineInter π s)).2 (y s)).choose_spec⟩

noncomputable def cochainEquiv (i : ℕ) : F.cochain K i ≃ₗ[R] G.cochain K i :=
  LinearEquiv.ofBijective (φ.cochainMap K i) (cochainMap_bijective φ hφ K i)

theorem cochainEquiv_apply (i : ℕ) (x : F.cochain K i) : cochainEquiv φ hφ K i x = φ.cochainMap K i x := rfl

theorem d_cochainEquiv (i : ℕ) (x : F.cochain K i) :
    G.d K i (cochainEquiv φ hφ K i x) = cochainEquiv φ hφ K (i + 1) (F.d K i x) := by
  rw [cochainEquiv_apply, cochainEquiv_apply, ← LinearMap.comp_apply, ← φ.cochainMap_comp_d K i]
  rfl

theorem map_ker (i : ℕ) :
    (LinearMap.ker (F.d K i)).map (cochainEquiv φ hφ K i : F.cochain K i →ₗ[R] G.cochain K i) =
      LinearMap.ker (G.d K i) := by
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    rw [LinearMap.mem_ker, LinearEquiv.coe_coe, d_cochainEquiv, LinearMap.mem_ker.mp hx, map_zero]
  · intro hy
    refine ⟨(cochainEquiv φ hφ K i).symm y, ?_, LinearEquiv.apply_symm_apply _ _⟩
    rw [SetLike.mem_coe, LinearMap.mem_ker]
    apply (cochainEquiv φ hφ K (i + 1)).injective
    rw [← d_cochainEquiv, LinearEquiv.apply_symm_apply, LinearMap.mem_ker.mp hy, map_zero]

noncomputable def kerEquiv (i : ℕ) : LinearMap.ker (F.d K i) ≃ₗ[R] LinearMap.ker (G.d K i) :=
  LinearEquiv.ofSubmodules (cochainEquiv φ hφ K i) _ _ (map_ker φ hφ K i)

theorem kerEquiv_coe (i : ℕ) (x : LinearMap.ker (F.d K i)) :
    (kerEquiv φ hφ K i x : G.cochain K i) = φ.cochainMap K i x := rfl

theorem map_bdry (i : ℕ) :
    ((LinearMap.range (F.d K i)).comap (LinearMap.ker (F.d K (i + 1))).subtype).map
        (kerEquiv φ hφ K (i + 1) : LinearMap.ker (F.d K (i + 1)) →ₗ[R] LinearMap.ker (G.d K (i + 1))) =
      (LinearMap.range (G.d K i)).comap (LinearMap.ker (G.d K (i + 1))).subtype := by
  ext y
  simp only [Submodule.mem_map, Submodule.mem_comap, Submodule.subtype_apply, LinearMap.mem_range]
  constructor
  · rintro ⟨x, ⟨c, hc⟩, rfl⟩
    refine ⟨cochainEquiv φ hφ K i c, ?_⟩
    rw [LinearEquiv.coe_coe, kerEquiv_coe, d_cochainEquiv, hc]
    rfl
  · rintro ⟨c, hc⟩
    refine ⟨(kerEquiv φ hφ K (i + 1)).symm y, ⟨(cochainEquiv φ hφ K i).symm c, ?_⟩,
      LinearEquiv.apply_symm_apply _ _⟩
    apply (cochainEquiv φ hφ K (i + 1)).injective
    rw [← d_cochainEquiv, LinearEquiv.apply_symm_apply, hc]
    have := congrArg (fun z : LinearMap.ker (G.d K (i + 1)) => (z : G.cochain K (i + 1)))
      (LinearEquiv.apply_symm_apply (kerEquiv φ hφ K (i + 1)) y)
    exact this.symm

noncomputable def HSuccEquiv (i : ℕ) : F.HSucc K i ≃ₗ[R] G.HSucc K i :=
  Submodule.Quotient.equiv _ _ (kerEquiv φ hφ K (i + 1)) (map_bdry φ hφ K i)

include φ hφ in
theorem main :
    Nonempty (F.H0 K ≃ₗ[R] G.H0 K) ∧ ∀ i : ℕ, Nonempty (F.HSucc K i ≃ₗ[R] G.HSucc K i) :=
  ⟨⟨kerEquiv φ hφ K 0⟩, fun i => ⟨HSuccEquiv φ hφ K i⟩⟩

end P2mCechIso

theorem solution
    {R : Type u} [CommRing R] {V : Scheme.{u}} {π : V ⟶ Spec (.of R)} [IsSeparated π]
    {F G : OModulePresheaf π} (φ : OModulePresheaf.AffHom F G)
    (hφ : ∀ U : V.affineOpens, Function.Bijective (φ.app U)) (K : V.OrderedAffineCover) :
    Nonempty (F.H0 K ≃ₗ[R] G.H0 K) ∧ ∀ i : ℕ, Nonempty (F.HSucc K i ≃ₗ[R] G.HSucc K i) :=
  P2mCechIso.main φ hφ K
