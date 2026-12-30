module
public import Definitions.Def_IharaLemma_IdempotentSplitting
import Mathlib.LinearAlgebra.Dimension.Torsion.Finite
import Mathlib.LinearAlgebra.Dimension.RankNullity
import Mathlib.LinearAlgebra.Dimension.Localization
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
public import Mathlib.RingTheory.DiscreteValuationRing.Basic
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
namespace P2MW.S_IharaLemma_map_codRestrict_eq_of_residual

set_option autoImplicit false

namespace IharaLemmaSol

variable {R : Type} [CommRing R]

private def Saturated {M : Type} [AddCommGroup M] [Module R M] (P : Submodule R M) : Prop :=
  ∀ (c : R) (x : M), c ≠ 0 → c • x ∈ P → x ∈ P

private theorem Saturated.eq_of_le_of_finrank_le [IsDomain R]
    {M : Type} [AddCommGroup M] [Module R M] [IsNoetherian R M]
    {P Q : Submodule R M} (hPQ : P ≤ Q) (hP : Saturated P)
    (hrank : Module.finrank R Q ≤ Module.finrank R P) : P = Q := by
  refine le_antisymm hPQ ?_
  intro q hq
  set P' : Submodule R Q := Submodule.comap Q.subtype P with hP'
  have hfin : Module.finrank R P' = Module.finrank R P :=
    LinearEquiv.finrank_eq (Submodule.comapSubtypeEquivOfLe hPQ)
  have hrn := Submodule.finrank_quotient_add_finrank P'
  have hzero : Module.finrank R (Q ⧸ P') = 0 := by omega
  have htors : Module.IsTorsion R (Q ⧸ P') :=
    (Module.finrank_eq_zero_iff_isTorsion).mp hzero
  obtain ⟨⟨a, ha⟩, hax⟩ := @htors (Submodule.Quotient.mk ⟨q, hq⟩)
  have ha0 : (a : R) ≠ 0 := nonZeroDivisors.ne_zero ha
  have hax' : (Submodule.Quotient.mk (p := P') (a • (⟨q, hq⟩ : Q))) = 0 := by
    rw [Submodule.Quotient.mk_smul]
    exact hax
  have hmem : a • (⟨q, hq⟩ : Q) ∈ P' := (Submodule.Quotient.mk_eq_zero P').mp hax'
  have hmem' : a • q ∈ P := by
    simpa [hP'] using hmem
  exact hP a q ha0 hmem'

private theorem saturated_range_of_residual [IsDomain R] [IsDiscreteValuationRing R]
    {M M' : Type} [AddCommGroup M] [Module R M] [AddCommGroup M'] [Module R M']
    [Module.IsTorsionFree R M']
    (i : M →ₗ[R] M') {ϖ : R} (hϖ : Irreducible ϖ)
    (hres : ∀ (m : M) (x' : M'), i m = ϖ • x' → ∃ m₁ : M, m = ϖ • m₁) :
    Saturated (LinearMap.range i) := by
  have hϖ0 : ϖ ≠ 0 := hϖ.ne_zero
  have hstep : ∀ x' : M', ϖ • x' ∈ LinearMap.range i → x' ∈ LinearMap.range i := by
    intro x' hx
    obtain ⟨m, hm⟩ := hx
    obtain ⟨m₁, rfl⟩ := hres m x' hm
    refine ⟨m₁, ?_⟩
    have h : ϖ • (i m₁ - x') = 0 := by
      rw [smul_sub, ← map_smul, hm, sub_self]
    exact sub_eq_zero.mp ((smul_eq_zero.mp h).resolve_left hϖ0)
  have hpow : ∀ (n : ℕ) (x' : M'), ϖ ^ n • x' ∈ LinearMap.range i → x' ∈ LinearMap.range i := by
    intro n
    induction n with
    | zero => intro x' hx; simpa using hx
    | succ n ih =>
      intro x' hx
      apply ih
      apply hstep
      rw [← mul_smul, ← pow_succ']
      exact hx
  intro c x' hc hcx
  obtain ⟨n, u, rfl⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible hc hϖ
  apply hpow n x'
  have : ϖ ^ n • x' = ((u⁻¹ : Rˣ) : R) • (((u : R) * ϖ ^ n) • x') := by
    rw [← mul_smul, ← mul_assoc, Units.inv_mul, one_mul]
  rw [this]
  exact Submodule.smul_mem _ _ hcx

private theorem Saturated.map {M M' : Type} [AddCommGroup M] [Module R M] [AddCommGroup M']
    [Module R M'] {i : M →ₗ[R] M'} (hi : Function.Injective i)
    (hrange : Saturated (LinearMap.range i)) {A : Submodule R M} (hA : Saturated A) :
    Saturated (Submodule.map i A) := by
  intro c x' hc hcx
  have hx'range : x' ∈ LinearMap.range i := by
    apply hrange c x' hc
    exact LinearMap.map_le_range hcx
  obtain ⟨m, rfl⟩ := hx'range
  obtain ⟨a, haA, ha⟩ := hcx
  have hcm : c • m = a := by
    apply hi
    rw [map_smul, ha]
  have hm : m ∈ A := hA c m hc (hcm ▸ haA)
  exact Submodule.mem_map_of_mem hm

private theorem map_eq_of_saturated_residual [IsDomain R] [IsDiscreteValuationRing R]
    {M M' : Type} [AddCommGroup M] [Module R M] [AddCommGroup M'] [Module R M']
    [IsNoetherian R M'] [Module.IsTorsionFree R M']
    (i : M →ₗ[R] M') (hi : Function.Injective i) {ϖ : R} (hϖ : Irreducible ϖ)
    (hres : ∀ (m : M) (x' : M'), i m = ϖ • x' → ∃ m₁ : M, m = ϖ • m₁)
    {A : Submodule R M} (hA : Saturated A) {B : Submodule R M'}
    (hle : Submodule.map i A ≤ B) (hrank : Module.finrank R B ≤ Module.finrank R A) :
    Submodule.map i A = B := by
  have hsat : Saturated (Submodule.map i A) :=
    (saturated_range_of_residual i hϖ hres).map hi hA
  refine hsat.eq_of_le_of_finrank_le hle ?_
  rw [LinearEquiv.finrank_eq (Submodule.equivMapOfInjective i hi A).symm]
  exact hrank

end IharaLemmaSol

open IharaLemma

theorem solution {𝒪 : Type} [CommRing 𝒪] {B : Type}
    [CommRing B] [Algebra 𝒪 B] {W : Type} [AddCommGroup W] [Module B W] [Module 𝒪 W]
    [IsScalarTower 𝒪 B W] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪]
    [Module.Finite 𝒪 W] [Module.Free 𝒪 W] {V : Type} [AddCommGroup V] [Module 𝒪 V]
    (i : V →ₗ[𝒪] W) (e : B)
    (hmem : ∀ v : V, i v ∈ (cornerSubmodule (M := W) e).restrictScalars 𝒪)
    (hi : Function.Injective i) {ϖ : 𝒪} (hϖ : Irreducible ϖ)
    (hres : ∀ (v : V) (x : W), i v = ϖ • x → ∃ v₁ : V, v = ϖ • v₁)
    {A : Submodule 𝒪 V} (hA : ∀ (c : 𝒪) (x : V), c ≠ 0 → c • x ∈ A → x ∈ A)
    {Bc : Submodule 𝒪 ((cornerSubmodule (M := W) e).restrictScalars 𝒪)}
    (hle : Submodule.map (LinearMap.codRestrict
      ((cornerSubmodule (M := W) e).restrictScalars 𝒪) i hmem) A ≤ Bc)
    (hrank : Module.finrank 𝒪 Bc ≤ Module.finrank 𝒪 A) :
    Submodule.map (LinearMap.codRestrict
      ((cornerSubmodule (M := W) e).restrictScalars 𝒪) i hmem) A = Bc := by
  haveI : IsNoetherian 𝒪 W := isNoetherian_of_isNoetherianRing_of_finite 𝒪 W
  haveI : Module.IsTorsionFree 𝒪 ((cornerSubmodule (M := W) e).restrictScalars 𝒪) :=
    Function.Injective.moduleIsTorsionFree (fun z => (z : W)) Subtype.val_injective
      (fun _ _ => rfl)
  refine IharaLemmaSol.map_eq_of_saturated_residual _ ?_ hϖ ?_ hA hle hrank
  · intro a b h
    exact hi (congrArg Subtype.val h)
  · intro v z h
    refine hres v (z : W) ?_
    have := congrArg Subtype.val h
    exact this
