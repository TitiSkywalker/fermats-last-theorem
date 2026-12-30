module
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.LocalRing.ResidueField.Basic
import Mathlib.RingTheory.Localization.AtPrime.Basic
public import Definitions.Def_IharaLemma_IdempotentSplitting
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
namespace P2MW.S_IharaLemma_exists_pow_smul_corner_mem_maximalIdeal_smul

set_option autoImplicit false

namespace CohL2
namespace E1b

open IsLocalRing

theorem exists_pow_mem_map_pow {𝒪 : Type} [CommRing 𝒪] [IsLocalRing 𝒪]
    {R : Type} [CommRing R] [IsLocalRing R] [Algebra 𝒪 R] [Module.Finite 𝒪 R]
    (x : R) (hx : x ∈ maximalIdeal R) (k : ℕ) :
    ∃ n : ℕ, x ^ n ∈ (maximalIdeal 𝒪 ^ k).map (algebraMap 𝒪 R) := by
  set I : Ideal R := (maximalIdeal 𝒪).map (algebraMap 𝒪 R) with hI
  haveI : Module.Finite 𝒪 (R ⧸ I) :=
    Module.Finite.of_surjective (Ideal.Quotient.mkₐ 𝒪 I).toLinearMap (Ideal.Quotient.mkₐ_surjective 𝒪 I)
  haveI : IsArtinianRing (𝒪 ⧸ maximalIdeal 𝒪) := inferInstanceAs (IsArtinianRing (ResidueField 𝒪))
  haveI : Module.Finite (𝒪 ⧸ maximalIdeal 𝒪) (R ⧸ I) :=
    Module.Finite.of_restrictScalars_finite 𝒪 (𝒪 ⧸ maximalIdeal 𝒪) (R ⧸ I)
  haveI : IsArtinianRing (R ⧸ I) := IsArtinianRing.of_finite (𝒪 ⧸ maximalIdeal 𝒪) (R ⧸ I)
  obtain ⟨N, hN⟩ := IsLocalRing.exists_maximalIdeal_pow_le_of_isArtinianRing_quotient I
  refine ⟨N * k, ?_⟩
  rw [pow_mul, Ideal.map_pow]
  exact Ideal.pow_mem_pow (hN (Ideal.pow_mem_pow hx N)) k

theorem smul_mem_of_mem_map {𝒪 : Type} [CommRing 𝒪] {R : Type} [CommRing R] [Algebra 𝒪 R]
    {M : Type} [AddCommGroup M] [Module R M] [Module 𝒪 M] [IsScalarTower 𝒪 R M]
    (J : Ideal 𝒪) (y : R) (hy : y ∈ J.map (algebraMap 𝒪 R)) (m : M) :
    y • m ∈ (J • ⊤ : Submodule 𝒪 M) := by
  revert m
  refine Submodule.span_induction (p := fun y _ => ∀ m : M, y • m ∈ (J • ⊤ : Submodule 𝒪 M)) ?_ ?_ ?_ ?_ hy
  · rintro _ ⟨a, ha, rfl⟩ m
    rw [algebraMap_smul]
    exact Submodule.smul_mem_smul ha Submodule.mem_top
  · intro m; rw [zero_smul]; exact Submodule.zero_mem _
  · intro y z _ _ hy hz m; rw [add_smul]; exact Submodule.add_mem _ (hy m) (hz m)
  · intro r y _ hy m
    rw [smul_eq_mul, mul_comm, mul_smul]
    exact hy (r • m)

end CohL2.E1b

open CohL2.E1b IharaLemma in
theorem solution
    {𝒪 : Type} [CommRing 𝒪] [IsLocalRing 𝒪] {B : Type} [CommRing B] [Algebra 𝒪 B] [Module.Finite 𝒪 B]
    (S : IdempotentSplitting B) (i : Fin S.n) (b : B) (hb : b ∈ S.𝔪 i)
    {V : Type} [AddCommGroup V] [Module 𝒪 V] [Module B V] [IsScalarTower 𝒪 B V] (k : ℕ) :
    ∃ n : ℕ, ∀ v : V, v ∈ cornerSubmodule (M := V) (S.e i) →
      (b ^ n) • v ∈ ((IsLocalRing.maximalIdeal 𝒪) ^ k • ⊤ : Submodule 𝒪 V) := by

  haveI : Module.Finite 𝒪 ↥(cornerSubmodule (M := B) (S.e i)) :=
    Module.Finite.of_surjective ((toCorner (M := B) (S.e i)).restrictScalars 𝒪)
      (LinearMap.surjective_rangeRestrict _)
  haveI : Module.Finite 𝒪 (S.CornerRing i) :=
    Module.Finite.equiv (S.cornerRingLinearEquiv i 𝒪).symm
  set x : S.CornerRing i := algebraMap B (S.CornerRing i) b with hxdef
  have hx : x ∈ IsLocalRing.maximalIdeal (S.CornerRing i) := by
    rw [← IsLocalization.AtPrime.map_eq_maximalIdeal (S.𝔪 i) (S.CornerRing i), hxdef]
    exact Ideal.mem_map_of_mem _ hb
  obtain ⟨n, hn⟩ := exists_pow_mem_map_pow (𝒪 := 𝒪) x hx k
  refine ⟨n, fun v hv => ?_⟩

  have key := smul_mem_of_mem_map (M := ↥(cornerSubmodule (M := V) (S.e i)))
    (IsLocalRing.maximalIdeal 𝒪 ^ k) (x ^ n) hn ⟨v, hv⟩
  have hmap := Submodule.mem_map_of_mem
    (f := ((cornerSubmodule (M := V) (S.e i)).subtype.restrictScalars 𝒪)) key
  rw [Submodule.map_smul''] at hmap
  replace hmap := Submodule.smul_mono (le_refl (IsLocalRing.maximalIdeal 𝒪 ^ k)) (le_top (a := Submodule.map _ ⊤)) hmap
  simp only [LinearMap.restrictScalars_apply] at hmap
  have hcoe : ((((x ^ n) • (⟨v, hv⟩ : ↥(cornerSubmodule (M := V) (S.e i)))) :
      ↥(cornerSubmodule (M := V) (S.e i))) : V) = (b ^ n) • v := by
    rw [IdempotentSplitting.coe_cornerSmul, hxdef, ← map_pow,
      IdempotentSplitting.algebraMap_cornerRing_coe]
    have hev : S.e i • v = v := S.e_smul_coe i ⟨v, hv⟩
    show (S.e i * b ^ n * S.e i) • v = b ^ n • v
    rw [mul_smul, hev, mul_comm, mul_smul, hev]
  rw [← hcoe]
  exact hmap
