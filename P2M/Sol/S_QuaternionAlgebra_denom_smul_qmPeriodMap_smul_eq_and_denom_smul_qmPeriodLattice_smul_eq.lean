import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.GroupTheory.Nilpotent
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib
import Definitions.Def_QuaternionAlgebra_Order
import Definitions.Def_QuaternionAlgebra_QMPeriodLattice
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
namespace P2MW.S_QuaternionAlgebra_denom_smul_qmPeriodMap_smul_eq_and_denom_smul_qmPeriodLattice_smul_eq

set_option autoImplicit false
set_option linter.unusedSimpArgs false

open scoped Quaternion

namespace QMPeriodLatticeEquiv

abbrev M2 := Matrix (Fin 2) (Fin 2) ℝ

section T2

variable {a b : ℚ}

open QuaternionAlgebra UpperHalfPlane
open scoped Pointwise MatrixGroups

theorem smul_vec_smul (g : GL (Fin 2) ℝ) (τ : UpperHalfPlane) (hdet : 0 < g.det.val) :
    denom g τ • (![((g • τ : UpperHalfPlane) : ℂ), 1] : Fin 2 → ℂ) =
      ((g : M2).map (algebraMap ℝ ℂ)).mulVec ![(τ : ℂ), 1] := by
  have hd : denom g τ ≠ 0 := denom_ne_zero g τ
  rw [coe_smul_of_det_pos hdet]
  ext i
  fin_cases i
  · simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, num, mul_div_cancel₀ _ hd]
  · simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, denom]

theorem T2_point (ι : ℍ[ℚ, a, b] →ₐ[ℚ] M2) (x : ℍ[ℚ, a, b]) (g : GL (Fin 2) ℝ) (hg : (g : M2) = ι x)
    (hdet : 0 < g.det.val) (τ : UpperHalfPlane) (y : ℍ[ℚ, a, b]) :
    denom g τ • qmPeriodMap ι (g • τ) y = qmPeriodMap ι τ (y * x) := by
  rw [qmPeriodMap_apply, qmPeriodMap_apply, ← Matrix.mulVec_smul, smul_vec_smul g τ hdet, hg,
    Matrix.mulVec_mulVec, map_mul, ← Matrix.map_mul]

theorem T2_mem (ι : ℍ[ℚ, a, b] →ₐ[ℚ] M2) (Λ : Submodule ℤ ℍ[ℚ, a, b]) (x : ℍ[ℚ, a, b])
    (g : GL (Fin 2) ℝ) (hg : (g : M2) = ι x) (hdet : 0 < g.det.val) (τ : UpperHalfPlane)
    (v : Fin 2 → ℂ) :
    v ∈ denom g τ • qmPeriodLattice ι Λ (g • τ) ↔ ∃ y ∈ Λ, qmPeriodMap ι τ (y * x) = v := by
  rw [Submodule.mem_smul_pointwise_iff_exists]
  constructor
  · rintro ⟨w, hw, rfl⟩
    obtain ⟨y, hy, rfl⟩ := (mem_qmPeriodLattice_iff ι Λ _ w).mp hw
    exact ⟨y, hy, (T2_point ι x g hg hdet τ y).symm⟩
  · rintro ⟨y, hy, rfl⟩
    exact ⟨qmPeriodMap ι (g • τ) y, (mem_qmPeriodLattice_iff ι Λ _ _).mpr ⟨y, hy, rfl⟩,
      T2_point ι x g hg hdet τ y⟩

theorem T2_unit (ι : ℍ[ℚ, a, b] →ₐ[ℚ] M2) (Λ : Submodule ℤ ℍ[ℚ, a, b]) (x : ℍ[ℚ, a, b])
    (g : GL (Fin 2) ℝ) (hg : (g : M2) = ι x) (hdet : 0 < g.det.val) (τ : UpperHalfPlane)
    (hmul : ∀ ⦃y z : ℍ[ℚ, a, b]⦄, y ∈ Λ → z ∈ Λ → y * z ∈ Λ) (hx : IsUnitOf Λ x) :
    denom g τ • qmPeriodLattice ι Λ (g • τ) = qmPeriodLattice ι Λ τ := by
  obtain ⟨hxΛ, x', hx'Λ, hxx', hx'x⟩ := hx
  ext v
  rw [T2_mem ι Λ x g hg hdet τ v, mem_qmPeriodLattice_iff]
  constructor
  · rintro ⟨y, hy, rfl⟩
    exact ⟨y * x, hmul hy hxΛ, rfl⟩
  · rintro ⟨y, hy, rfl⟩
    refine ⟨y * x', hmul hy hx'Λ, ?_⟩
    rw [mul_assoc, hx'x, mul_one]

end T2

end QMPeriodLatticeEquiv

open scoped MatrixGroups Pointwise in
open QuaternionAlgebra in
theorem solution
    {a b : ℚ} (ι : ℍ[ℚ, a, b] →ₐ[ℚ] Matrix (Fin 2) (Fin 2) ℝ) (Λ : Submodule ℤ ℍ[ℚ, a, b])
    (x : ℍ[ℚ, a, b]) (g : GL (Fin 2) ℝ) (hg : (g : Matrix (Fin 2) (Fin 2) ℝ) = ι x) (hdet : 0 < g.det.val)
    (τ : UpperHalfPlane) :
    (∀ y : ℍ[ℚ, a, b], UpperHalfPlane.denom g τ • qmPeriodMap ι (g • τ) y = qmPeriodMap ι τ (y * x)) ∧
      (∀ v : Fin 2 → ℂ, v ∈ UpperHalfPlane.denom g τ • qmPeriodLattice ι Λ (g • τ) ↔
        ∃ y ∈ Λ, qmPeriodMap ι τ (y * x) = v) ∧
      ((∀ ⦃y z : ℍ[ℚ, a, b]⦄, y ∈ Λ → z ∈ Λ → y * z ∈ Λ) → IsUnitOf Λ x →
        UpperHalfPlane.denom g τ • qmPeriodLattice ι Λ (g • τ) = qmPeriodLattice ι Λ τ) :=
  ⟨QMPeriodLatticeEquiv.T2_point ι x g hg hdet τ, QMPeriodLatticeEquiv.T2_mem ι Λ x g hg hdet τ,
    QMPeriodLatticeEquiv.T2_unit ι Λ x g hg hdet τ⟩
