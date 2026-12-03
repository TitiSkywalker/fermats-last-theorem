import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.Tactic.Polynomial.Basic
import Mathlib
import Definitions.Def_PDivisibleGroup_BaseChange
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
namespace P2MW.S_PDivisibleGroup_cotangentBaseChange_bijective

set_option autoImplicit false

open scoped TensorProduct
open Coalgebra

namespace PDivCotBC

variable {R : Type} [CommRing R] {p h : ℕ} (G : PDivisibleGroup R p h)
  (S : Type) [CommRing S] [Algebra R S] (v : ℕ)

open PDivisibleGroup

local notation "A" => G.level v
local notation "I" => G.augIdeal v
local notation "B" => S ⊗[R] G.level v
local notation "IS" => PDivisibleGroup.Hopf.augIdeal S (S ⊗[R] G.level v)

theorem sub_mem (a : A) : a - algebraMap R A (counit (R := R) a) ∈ I :=
  Hopf.sub_algebraMap_counit_mem_augIdeal R _ a

noncomputable def θ : A →ₗ[R] G.Cotangent v where
  toFun a := (I).toCotangent ⟨a - algebraMap R A (counit (R := R) a), sub_mem G v a⟩
  map_add' a b := by
    rw [← map_add]
    congr 1
    ext
    change a + b - algebraMap R A (counit (R := R) (a + b)) = (a - _) + (b - _)
    rw [map_add, map_add]; abel
  map_smul' r a := by
    rw [RingHom.id_apply, ← LinearMap.map_smul_of_tower]
    congr 1
    ext
    change r • a - algebraMap R A (counit (R := R) (r • a)) = r • (a - algebraMap R A (counit (R := R) a))
    rw [map_smul, smul_eq_mul, map_mul, smul_sub, Algebra.smul_def, Algebra.smul_def]

theorem θ_apply (a : A) :
    θ G v a = (I).toCotangent ⟨a - algebraMap R A (counit (R := R) a), sub_mem G v a⟩ := rfl

theorem θ_of_mem {a : A} (ha : a ∈ I) : θ G v a = (I).toCotangent ⟨a, ha⟩ := by
  rw [θ_apply]
  congr 1
  ext
  change a - algebraMap R A (counit (R := R) a) = a
  rw [(G.mem_augIdeal_iff v a).1 ha, map_zero, sub_zero]

theorem θ_eq_zero_of_mem_sq {a : A} (ha : a ∈ I ^ 2) : θ G v a = 0 := by
  rw [θ_of_mem G v (Ideal.pow_le_self two_ne_zero ha), Ideal.toCotangent_eq_zero]
  exact ha

noncomputable def Ψ : B →ₗ[S] S ⊗[R] G.Cotangent v := (θ G v).baseChange S

theorem Ψ_tmul (s : S) (a : A) : Ψ G S v (s ⊗ₜ[R] a) = s ⊗ₜ[R] θ G v a := by
  rw [Ψ, LinearMap.baseChange_tmul]

theorem Ψ_mul_tmul_of_mem_sq (c : B) {z : A} (hz : z ∈ I ^ 2) :
    Ψ G S v (c * ((1 : S) ⊗ₜ[R] z)) = 0 := by
  induction c using TensorProduct.induction_on with
  | zero => rw [zero_mul, map_zero]
  | tmul s a =>
    rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, Ψ_tmul,
      θ_eq_zero_of_mem_sq G v (Ideal.mul_mem_left _ a hz), TensorProduct.tmul_zero]
  | add x y hx hy => rw [add_mul, map_add, hx, hy, add_zero]

theorem augIdeal_eq_span :
    (IS) = Ideal.span ((fun y : A => (1 : S) ⊗ₜ[R] y) '' (I : Set A)) := by
  rw [Hopf.augIdeal_baseChange R S (G.level v), Ideal.map, Set.image]
  rfl

theorem Ψ_mul_mul_tmul_eq_zero {u : B} (hu : u ∈ IS) {y : A} (hy : y ∈ I) (c : B) :
    Ψ G S v (c * u * ((1 : S) ⊗ₜ[R] y)) = 0 := by
  rw [augIdeal_eq_span] at hu
  induction hu using Submodule.span_induction generalizing c with
  | mem x hx =>
    obtain ⟨z, hz, rfl⟩ := hx
    rw [mul_assoc, Algebra.TensorProduct.tmul_mul_tmul, mul_one]
    exact Ψ_mul_tmul_of_mem_sq G S v c (by rw [pow_two]; exact Ideal.mul_mem_mul hz hy)
  | zero => rw [mul_zero, zero_mul, map_zero]
  | add x x' _ _ hx hx' => rw [mul_add, add_mul, map_add, hx, hx', add_zero]
  | smul b x _ hx => rw [smul_eq_mul, ← mul_assoc c b x]; exact hx (c * b)

theorem Ψ_mul_eq_zero {u w : B} (hu : u ∈ IS) (hw : w ∈ IS) : Ψ G S v (u * w) = 0 := by
  rw [augIdeal_eq_span] at hw
  induction hw using Submodule.span_induction generalizing u with
  | mem x hx =>
    obtain ⟨y, hy, rfl⟩ := hx
    have := Ψ_mul_mul_tmul_eq_zero G S v hu hy 1
    rwa [one_mul] at this
  | zero => rw [mul_zero, map_zero]
  | add x x' _ _ hx hx' => rw [mul_add, map_add, hx hu, hx' hu, add_zero]
  | smul b x _ hx =>
    rw [smul_eq_mul, ← mul_assoc, mul_comm u b, mul_assoc]
    have hbu : b * u ∈ IS := Ideal.mul_mem_left _ b hu
    rw [← mul_assoc]
    exact hx hbu

noncomputable def ΨI : (IS) →ₗ[S] S ⊗[R] G.Cotangent v :=
  (Ψ G S v).comp ((Submodule.subtype (IS)).restrictScalars S)

theorem ΨI_apply (u : IS) : ΨI G S v u = Ψ G S v (u : B) := rfl

noncomputable def Ψbar : (IS).Cotangent →ₗ[S] S ⊗[R] G.Cotangent v :=
  Ideal.Cotangent.lift (ΨI G S v) fun x y => by
    rw [ΨI_apply]
    exact Ψ_mul_eq_zero G S v x.2 y.2

theorem Ψbar_toCotangent (u : IS) : Ψbar G S v ((IS).toCotangent u) = Ψ G S v (u : B) := by
  rw [Ψbar, Ideal.Cotangent.lift_toCotangent]
  rfl

theorem Ψbar_comp_cotangentBaseChange :
    (Ψbar G S v).comp (G.cotangentBaseChange S v) = LinearMap.id := by
  refine TensorProduct.AlgebraTensorModule.ext fun s y => ?_
  rw [LinearMap.comp_apply, LinearMap.id_apply, cotangentBaseChange_tmul, map_smul]
  obtain ⟨x, rfl⟩ := (I).toCotangent_surjective y
  rw [cotangentToBaseChange_toCotangent, Ψbar_toCotangent]
  change s • Ψ G S v ((1 : S) ⊗ₜ[R] (x : A)) = _
  rw [Ψ_tmul, θ_of_mem G v x.2, TensorProduct.smul_tmul', smul_eq_mul, mul_one]

theorem injective : Function.Injective (G.cotangentBaseChange S v) := by
  intro a b hab
  have h1 := congrArg (Ψbar G S v) hab
  have h2 := LinearMap.congr_fun (Ψbar_comp_cotangentBaseChange G S v)
  rw [← LinearMap.comp_apply, ← LinearMap.comp_apply, h2, h2] at h1
  exact h1

theorem toCotangent_smul (s : S) (x : IS) :
    (IS).toCotangent (s • x) = s • (IS).toCotangent x := rfl

theorem toCotangent_mul_tmul_mem_range (c : B) {y : A} (hy : y ∈ I)
    (hcy : c * ((1 : S) ⊗ₜ[R] y) ∈ IS) :
    (IS).toCotangent ⟨c * ((1 : S) ⊗ₜ[R] y), hcy⟩ ∈ LinearMap.range (G.cotangentBaseChange S v) := by
  induction c using TensorProduct.induction_on with
  | zero =>
    have : (⟨0 * ((1 : S) ⊗ₜ[R] y), hcy⟩ : IS) = 0 := by ext; exact zero_mul _
    rw [this, map_zero]
    exact zero_mem _
  | tmul s a =>
    refine ⟨s ⊗ₜ[R] (I).toCotangent ⟨a * y, Ideal.mul_mem_left _ a hy⟩, ?_⟩
    rw [cotangentBaseChange_tmul, cotangentToBaseChange_toCotangent, ← toCotangent_smul]
    congr 1
    ext
    change s • ((1 : S) ⊗ₜ[R] (a * y)) = (s ⊗ₜ[R] a) * ((1 : S) ⊗ₜ[R] y)
    rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, TensorProduct.smul_tmul', smul_eq_mul, mul_one]
  | add c c' hc hc' =>
    have hcm : c * ((1 : S) ⊗ₜ[R] y) ∈ IS :=
      Ideal.mul_mem_left _ c (G.augIdeal_le_comap_includeRight S v hy)
    have hcm' : c' * ((1 : S) ⊗ₜ[R] y) ∈ IS :=
      Ideal.mul_mem_left _ c' (G.augIdeal_le_comap_includeRight S v hy)
    have : (⟨(c + c') * ((1 : S) ⊗ₜ[R] y), hcy⟩ : IS) = ⟨_, hcm⟩ + ⟨_, hcm'⟩ := by
      ext; exact add_mul _ _ _
    rw [this, map_add]
    exact add_mem (hc hcm) (hc' hcm')

theorem toCotangent_mul_mem_range {u : B}
    (hu : u ∈ Ideal.span ((fun y : A => (1 : S) ⊗ₜ[R] y) '' (I : Set A))) :
    ∀ (c : B) (hcu : c * u ∈ IS),
      (IS).toCotangent ⟨c * u, hcu⟩ ∈ LinearMap.range (G.cotangentBaseChange S v) := by
  induction hu using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨y, hy, rfl⟩ := hx
    intro c hcu
    exact toCotangent_mul_tmul_mem_range G S v c hy hcu
  | zero =>
    intro c hcu
    have : (⟨c * 0, hcu⟩ : IS) = 0 := by ext; exact mul_zero _
    rw [this, map_zero]; exact zero_mem _
  | add x x' hx hx' ihx ihx' =>
    intro c hcu
    have hxm : x ∈ IS := by rw [augIdeal_eq_span]; exact hx
    have hxm' : x' ∈ IS := by rw [augIdeal_eq_span]; exact hx'
    have : (⟨c * (x + x'), hcu⟩ : IS) =
        ⟨c * x, Ideal.mul_mem_left _ c hxm⟩ + ⟨c * x', Ideal.mul_mem_left _ c hxm'⟩ := by
      ext; exact mul_add _ _ _
    rw [this, map_add]
    exact add_mem (ihx _ _) (ihx' _ _)
  | smul b x hx ihx =>
    intro c hcu
    have hxm : x ∈ IS := by rw [augIdeal_eq_span]; exact hx
    have : (⟨c * (b • x), hcu⟩ : IS) = ⟨(c * b) * x, Ideal.mul_mem_left _ _ hxm⟩ := by
      ext; change c * (b * x) = c * b * x; rw [mul_assoc]
    rw [this]
    exact ihx _ _

theorem surjective : Function.Surjective (G.cotangentBaseChange S v) := by
  intro z
  obtain ⟨⟨u, hu⟩, rfl⟩ := (IS).toCotangent_surjective z
  have hu' : u ∈ Ideal.span ((fun y : A => (1 : S) ⊗ₜ[R] y) '' (I : Set A)) := by
    rw [← augIdeal_eq_span]; exact hu
  have h1 : (1 : B) * u ∈ IS := by rw [one_mul]; exact hu
  obtain ⟨t, ht⟩ := toCotangent_mul_mem_range G S v hu' 1 h1
  refine ⟨t, ?_⟩
  rw [ht]
  congr 1
  ext
  exact one_mul u

end PDivCotBC

theorem solution
    {R : Type} [CommRing R] {p h : ℕ} (G : PDivisibleGroup R p h)
    (S : Type) [CommRing S] [Algebra R S] [Nontrivial S] (v : ℕ) :
    Function.Bijective (G.cotangentBaseChange S v) :=
  ⟨PDivCotBC.injective G S v, PDivCotBC.surjective G S v⟩
