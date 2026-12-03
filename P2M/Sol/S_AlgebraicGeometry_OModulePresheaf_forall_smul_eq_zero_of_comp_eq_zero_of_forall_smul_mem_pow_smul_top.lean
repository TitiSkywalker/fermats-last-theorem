import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.Data.FinEnum
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ReduceModChar
import Mathlib
import Definitions.Def_AlgebraicGeometry_OModulePresheafHom
import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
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
namespace P2MW.S_AlgebraicGeometry_OModulePresheaf_forall_smul_eq_zero_of_comp_eq_zero_of_forall_smul_mem_pow_smul_top

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry TopologicalSpace

universe u

namespace PG3KerAnnih

open AlgebraicGeometry.OModulePresheaf

variable {A : Type u} [CommRing A] {P : Scheme.{u}} {q : P ⟶ Spec (CommRingCat.of A)}

noncomputable def iter (K : ℕ → OModulePresheaf q) (κ : ∀ k, AffHom (K (k + 1)) (K k))
    (U : P.affineOpens) (k : ℕ) : ∀ m : ℕ, (K (k + m)).obj U.1 →ₗ[A] (K k).obj U.1
  | 0 => LinearMap.id
  | m + 1 => iter K κ U k m ∘ₗ (κ (k + m)).app U

theorem iter_surjective (K : ℕ → OModulePresheaf q) (κ : ∀ k, AffHom (K (k + 1)) (K k))
    (hκs : ∀ (k : ℕ) (U : P.affineOpens), Function.Surjective ((κ k).app U))
    (U : P.affineOpens) (k : ℕ) : ∀ m : ℕ, Function.Surjective (iter K κ U k m)
  | 0 => fun y => ⟨y, rfl⟩
  | m + 1 => (iter_surjective K κ hκs U k m).comp (hκs (k + m) U)

theorem iter_smul (K : ℕ → OModulePresheaf q) (κ : ∀ k, AffHom (K (k + 1)) (K k))
    (U : P.affineOpens) (k : ℕ) :
    ∀ (m : ℕ) (a : Γ(P, U.1)) (x : (K (k + m)).obj U.1),
      iter K κ U k m (a • x) = a • iter K κ U k m x
  | 0, _, _ => rfl
  | m + 1, a, x => by
    show iter K κ U k m ((κ (k + m)).app U (a • x)) = a • iter K κ U k m ((κ (k + m)).app U x)
    rw [(κ (k + m)).app_smul]
    exact iter_smul K κ U k m a _

theorem iter_comm (K F : ℕ → OModulePresheaf q) (κ : ∀ k, AffHom (K (k + 1)) (K k))
    (φ : ∀ k, AffHom (F (k + 1)) (F k)) (j : ∀ k, AffHom (K k) (F k))
    (hjc : ∀ (k : ℕ) (U : P.affineOpens),
      (φ k).app U ∘ₗ (j (k + 1)).app U = (j k).app U ∘ₗ (κ k).app U)
    (U : P.affineOpens) (k : ℕ) :
    ∀ (m : ℕ) (x : (K (k + m)).obj U.1),
      (j k).app U (iter K κ U k m x) = iter F φ U k m ((j (k + m)).app U x)
  | 0, _ => rfl
  | m + 1, x => by
    show (j k).app U (iter K κ U k m ((κ (k + m)).app U x)) =
      iter F φ U k m ((φ (k + m)).app U ((j (k + m + 1)).app U x))
    rw [iter_comm K F κ φ j hjc U k m]
    exact congrArg (iter F φ U k m) (LinearMap.congr_fun (hjc (k + m) U) x).symm

theorem iter_map_smul_top_le (K : ℕ → OModulePresheaf q) (κ : ∀ k, AffHom (K (k + 1)) (K k))
    (U : P.affineOpens) (k m : ℕ) (J : Ideal A) (x : (K (k + m)).obj U.1)
    (hx : x ∈ J • (⊤ : Submodule A ((K (k + m)).obj U.1))) :
    iter K κ U k m x ∈ J • (⊤ : Submodule A ((K k).obj U.1)) := by
  have := Submodule.mem_map_of_mem (f := iter K κ U k m) hx
  rw [Submodule.map_smul''] at this
  exact Submodule.smul_mono le_rfl le_top this

theorem stage_killed (I : Ideal A) (K : ℕ → OModulePresheaf q) (κ : ∀ k, AffHom (K (k + 1)) (K k))
    (hκs : ∀ (k : ℕ) (U : P.affineOpens), Function.Surjective ((κ k).app U))
    (hκk : ∀ (k : ℕ) (U : P.affineOpens),
      LinearMap.ker ((κ k).app U) = I ^ (k + 1) • (⊤ : Submodule A ((K (k + 1)).obj U.1)))
    (k : ℕ) (U : P.affineOpens) (z : (K k).obj U.1)
    (hz : z ∈ I ^ (k + 1) • (⊤ : Submodule A ((K k).obj U.1))) : z = 0 := by
  refine Submodule.smul_induction_on hz ?_ ?_
  · intro r hr w _
    obtain ⟨w', rfl⟩ := hκs k U w
    rw [← map_smul, ← LinearMap.mem_ker, hκk]
    exact Submodule.smul_mem_smul hr Submodule.mem_top
  · intro x y hx hy; rw [hx, hy, add_zero]

end PG3KerAnnih

open PG3KerAnnih AlgebraicGeometry.OModulePresheaf in
theorem solution
    {A : Type u} [CommRing A] (I : Ideal A)
    {P : Scheme.{u}} {q : P ⟶ Spec (CommRingCat.of A)}
    (F : ℕ → OModulePresheaf q) (φ : ∀ k, OModulePresheaf.AffHom (F (k + 1)) (F k))
    (hφs : ∀ (k : ℕ) (U : P.affineOpens), Function.Surjective ((φ k).app U))
    (hφk : ∀ (k : ℕ) (U : P.affineOpens),
      LinearMap.ker ((φ k).app U) = I ^ (k + 1) • (⊤ : Submodule A ((F (k + 1)).obj U.1)))
    (K : ℕ → OModulePresheaf q) (κ : ∀ k, OModulePresheaf.AffHom (K (k + 1)) (K k))
    (hκs : ∀ (k : ℕ) (U : P.affineOpens), Function.Surjective ((κ k).app U))
    (hκk : ∀ (k : ℕ) (U : P.affineOpens),
      LinearMap.ker ((κ k).app U) = I ^ (k + 1) • (⊤ : Submodule A ((K (k + 1)).obj U.1)))
    (j : ∀ k, OModulePresheaf.AffHom (K k) (F k))
    (hjc : ∀ (k : ℕ) (U : P.affineOpens), (φ k).app U ∘ₗ (j (k + 1)).app U = (j k).app U ∘ₗ (κ k).app U)
    (hji : ∀ U : P.affineOpens, ∃ c : ℕ, ∀ k : ℕ,
      LinearMap.ker ((j (k + c)).app U) ≤ I ^ (k + 1) • (⊤ : Submodule A ((K (k + c)).obj U.1)))
    (Ps : ℕ → OModulePresheaf q) (u : ∀ k, OModulePresheaf.AffHom (F k) (Ps k))
    (huj : ∀ (k : ℕ) (U : P.affineOpens), (u k).app U ∘ₗ (j k).app U = 0)
    (𝓙 : P.IdealSheafData) (N : ℕ)
    (hker : ∀ U : P.affineOpens, ∃ c : ℕ, ∀ (k : ℕ) (x : (F (k + c)).obj U.1), (u (k + c)).app U x = 0 →
      ∀ a : Γ(P, U.1), a ∈ 𝓙.ideal U ^ N → a • x ∈ I ^ (k + 1) • (⊤ : Submodule A ((F (k + c)).obj U.1))) :
    ∀ (k : ℕ) (U : P.affineOpens), ∀ a ∈ 𝓙.ideal U ^ N, ∀ y : (K k).obj U.1, a • y = 0 := by
  intro k U a ha y
  obtain ⟨c, hc⟩ := hji U
  obtain ⟨c', hc'⟩ := hker U
  obtain ⟨y₁, rfl⟩ := iter_surjective K κ hκs U k c y
  obtain ⟨y₂, rfl⟩ := iter_surjective K κ hκs U (k + c) c' y₁
  rw [← iter_smul, ← iter_smul]

  have hu : (u (k + c + c')).app U ((j (k + c + c')).app U y₂) = 0 := by
    rw [← LinearMap.comp_apply, huj]; rfl
  have h1 : a • (j (k + c + c')).app U y₂ ∈
      I ^ (k + c + 1) • (⊤ : Submodule A ((F (k + c + c')).obj U.1)) := hc' (k + c) _ hu a ha

  have h2 : (j (k + c)).app U (iter K κ U (k + c) c' (a • y₂)) = 0 := by
    rw [iter_comm K F κ φ j hjc U (k + c) c', (j (k + c + c')).app_smul]
    exact stage_killed I F φ hφs hφk (k + c) U _ (iter_map_smul_top_le F φ U (k + c) c' _ _ h1)

  have h3 : iter K κ U (k + c) c' (a • y₂) ∈ I ^ (k + 1) • (⊤ : Submodule A ((K (k + c)).obj U.1)) :=
    hc k (LinearMap.mem_ker.mpr h2)
  exact stage_killed I K κ hκs hκk k U _ (iter_map_smul_top_le K κ U k c _ _ h3)
