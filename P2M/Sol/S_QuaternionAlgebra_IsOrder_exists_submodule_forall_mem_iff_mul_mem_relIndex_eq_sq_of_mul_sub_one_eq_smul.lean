module
import Batteries.Recycling.RBTree.Basic
public import Definitions.Def_QuaternionAlgebra_Order
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Data.Num.Basic
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.StructureGroupoid
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Sheaves.Init
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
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
namespace P2MW.S_QuaternionAlgebra_IsOrder_exists_submodule_forall_mem_iff_mul_mem_relIndex_eq_sq_of_mul_sub_one_eq_smul

set_option autoImplicit false

open scoped Quaternion Pointwise
open QuaternionAlgebra

theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : IsOrder Λ) (ℓ : ℕ)
    (J : Submodule ℤ ℍ[ℚ, a, b]) (hJ : J ≤ Λ) (hℓJ : ∀ x : ↥Λ, (ℓ : ℚ) • (x : ℍ[ℚ, a, b]) ∈ J)
    (hJ_left : ∀ (y : ↥Λ) (x : ℍ[ℚ, a, b]), x ∈ J → (y : ℍ[ℚ, a, b]) * x ∈ J)
    (hJ_index : J.toAddSubgroup.relIndex Λ.toAddSubgroup = ℓ ^ 2)
    (w : ↥Λ) (hwu : ∃ w' : ↥Λ, ∃ y : ↥Λ, (w' : ℍ[ℚ, a, b]) * (w : ℍ[ℚ, a, b]) - 1 = (ℓ : ℚ) • (y : ℍ[ℚ, a, b])) :
    ∃ L₀ : Submodule ℤ ℍ[ℚ, a, b], L₀ ≤ Λ ∧ (∀ x : ↥Λ, (ℓ : ℚ) • (x : ℍ[ℚ, a, b]) ∈ L₀) ∧
      (∀ (y : ↥Λ) (x : ℍ[ℚ, a, b]), x ∈ L₀ → (y : ℍ[ℚ, a, b]) * x ∈ L₀) ∧
      L₀.toAddSubgroup.relIndex Λ.toAddSubgroup = ℓ ^ 2 ∧

      (∀ z : ℍ[ℚ, a, b], z ∈ L₀ ↔ z ∈ Λ ∧ z * (w : ℍ[ℚ, a, b]) ∈ J) ∧

      (∀ x : ℍ[ℚ, a, b], x ∈ J ↔
        ∃ z ∈ L₀, ∃ y : ↥Λ, x = z * (w : ℍ[ℚ, a, b]) + (ℓ : ℚ) • (y : ℍ[ℚ, a, b])) := by
  obtain ⟨w', y₁, hy₁⟩ := hwu
  have hw'w : (w' : ℍ[ℚ, a, b]) * (w : ℍ[ℚ, a, b]) = 1 + (ℓ : ℚ) • (y₁ : ℍ[ℚ, a, b]) := by
    rw [← hy₁]; abel

  have hkey : ∀ x : ℍ[ℚ, a, b],
      x * (w' : ℍ[ℚ, a, b]) * (w : ℍ[ℚ, a, b]) = x + (ℓ : ℚ) • (x * (y₁ : ℍ[ℚ, a, b])) := by
    intro x
    rw [mul_assoc, hw'w, mul_add, mul_one, mul_smul_comm]
  let L₀ : Submodule ℤ ℍ[ℚ, a, b] :=
    { carrier := {z | z ∈ Λ ∧ z * (w : ℍ[ℚ, a, b]) ∈ J}
      add_mem' := fun {x y} hx hy => ⟨Λ.add_mem hx.1 hy.1, by rw [add_mul]; exact J.add_mem hx.2 hy.2⟩
      zero_mem' := ⟨Λ.zero_mem, by rw [zero_mul]; exact J.zero_mem⟩
      smul_mem' := fun n {x} hx => ⟨Λ.smul_mem n hx.1, by
        show (n • x) * (w : ℍ[ℚ, a, b]) ∈ J
        rw [smul_mul_assoc]; exact J.smul_mem n hx.2⟩ }
  have hmem : ∀ z : ℍ[ℚ, a, b], z ∈ L₀ ↔ z ∈ Λ ∧ z * (w : ℍ[ℚ, a, b]) ∈ J := fun z => Iff.rfl
  refine ⟨L₀, fun z hz => ((hmem z).1 hz).1, ?_, ?_, ?_, hmem, ?_⟩
  ·
    intro x
    refine (hmem _).2 ⟨hJ (hℓJ x), ?_⟩
    rw [smul_mul_assoc]
    exact hℓJ ⟨(x : ℍ[ℚ, a, b]) * (w : ℍ[ℚ, a, b]), hΛ.mul_mem x.2 w.2⟩
  ·
    intro y x hx
    obtain ⟨hxΛ, hxw⟩ := (hmem x).1 hx
    refine (hmem _).2 ⟨hΛ.mul_mem y.2 hxΛ, ?_⟩
    rw [mul_assoc]
    exact hJ_left y _ hxw
  ·
    let f : ℍ[ℚ, a, b] →+ ℍ[ℚ, a, b] := AddMonoidHom.mulRight (w : ℍ[ℚ, a, b])
    have hL₀eq : L₀.toAddSubgroup = J.toAddSubgroup.comap f ⊓ Λ.toAddSubgroup := by
      ext z
      simp only [Submodule.mem_toAddSubgroup, AddSubgroup.mem_comap, hmem]
      constructor
      · rintro ⟨h1, h2⟩; exact ⟨h2, h1⟩
      · rintro ⟨h1, h2⟩; exact ⟨h2, h1⟩
    have hsup : Λ.toAddSubgroup.map f ⊔ J.toAddSubgroup = Λ.toAddSubgroup := by
      refine le_antisymm (sup_le ?_ ?_) fun x hx => ?_
      · rintro _ ⟨z, hz, rfl⟩
        exact hΛ.mul_mem hz w.2
      · intro x hx; exact hJ hx
      · have hx' : x = x * (w' : ℍ[ℚ, a, b]) * (w : ℍ[ℚ, a, b]) - (ℓ : ℚ) • (x * (y₁ : ℍ[ℚ, a, b])) := by
          rw [hkey]; abel
        rw [hx']
        refine AddSubgroup.sub_mem _ (AddSubgroup.mem_sup_left ⟨x * (w' : ℍ[ℚ, a, b]), hΛ.mul_mem hx w'.2, rfl⟩)
          (AddSubgroup.mem_sup_right ?_)
        exact hℓJ ⟨x * (y₁ : ℍ[ℚ, a, b]), hΛ.mul_mem hx y₁.2⟩
    rw [hL₀eq, AddSubgroup.inf_relIndex_right, AddSubgroup.relIndex_comap,
      ← AddSubgroup.relIndex_sup_right (Λ.toAddSubgroup.map f) J.toAddSubgroup, hsup]
    exact hJ_index
  ·
    intro x
    constructor
    · intro hx
      have hxΛ : x ∈ Λ := hJ hx
      refine ⟨x * (w' : ℍ[ℚ, a, b]), (hmem _).2 ⟨hΛ.mul_mem hxΛ w'.2, ?_⟩,
        ⟨-(x * (y₁ : ℍ[ℚ, a, b])), Λ.neg_mem (hΛ.mul_mem hxΛ y₁.2)⟩, ?_⟩
      · rw [hkey]
        exact J.add_mem hx (hℓJ ⟨x * (y₁ : ℍ[ℚ, a, b]), hΛ.mul_mem hxΛ y₁.2⟩)
      · simp only [hkey, smul_neg]
        abel
    · rintro ⟨z, hz, y, rfl⟩
      exact J.add_mem ((hmem z).1 hz).2 (hℓJ y)
