import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.Order.Archimedean.Real.Hom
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
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.GroupTheory.IsPerfect
import Mathlib.Order.CompletePartialOrder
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
namespace P2MW.S_QuaternionAlgebra_exists_isUnitOf_smul_eq_of_smul_qmPeriodLattice_eq

set_option autoImplicit false
set_option linter.unusedSimpArgs false

open scoped Quaternion

namespace QMPeriodLatticeOrbit

abbrev M2 := Matrix (Fin 2) (Fin 2) ℝ

section Phi

open Matrix

noncomputable def Phi (τ : ℂ) : M2 →ₗ[ℝ] (Fin 2 → ℂ) where
  toFun M := (M.map (algebraMap ℝ ℂ)).mulVec ![τ, 1]
  map_add' M N := by simp [Matrix.map_add, Matrix.add_mulVec]
  map_smul' c M := by
    ext i
    fin_cases i <;>
      simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.map_apply, Matrix.smul_apply, mul_add,
        mul_assoc]

theorem Phi_apply (τ : ℂ) (M : M2) : Phi τ M = (M.map (algebraMap ℝ ℂ)).mulVec ![τ, 1] := rfl

theorem Phi_apply_zero (τ : ℂ) (M : M2) : Phi τ M 0 = (M 0 0 : ℂ) * τ + M 0 1 := by
  simp [Phi_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_two]

theorem Phi_apply_one (τ : ℂ) (M : M2) : Phi τ M 1 = (M 1 0 : ℂ) * τ + M 1 1 := by
  simp [Phi_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_two]

theorem real_pair_eq_zero {τ : ℂ} (hτ : τ.im ≠ 0) {p q : ℝ} (h : (p : ℂ) * τ + q = 0) :
    p = 0 ∧ q = 0 := by
  have him := congrArg Complex.im h
  simp only [Complex.add_im, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, zero_mul, add_zero,
    Complex.zero_im] at him
  have hp : p = 0 := by
    rcases mul_eq_zero.mp him with h0 | h0
    · exact h0
    · exact absurd h0 hτ
  refine ⟨hp, ?_⟩
  rw [hp] at h
  simpa using h

theorem Phi_injective {τ : ℂ} (hτ : τ.im ≠ 0) : Function.Injective (Phi τ) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro M hM
  have h0 := congrFun hM 0
  have h1 := congrFun hM 1
  rw [Phi_apply_zero, Pi.zero_apply] at h0
  rw [Phi_apply_one, Pi.zero_apply] at h1
  obtain ⟨h00, h01⟩ := real_pair_eq_zero hτ h0
  obtain ⟨h10, h11⟩ := real_pair_eq_zero hτ h1
  ext i j
  fin_cases i <;> fin_cases j <;> simp [h00, h01, h10, h11]

end Phi

section T3

variable {a b : ℚ}

open QuaternionAlgebra UpperHalfPlane
open scoped Pointwise MatrixGroups

theorem T3 (ι : ℍ[ℚ, a, b] →ₐ[ℚ] M2) (hι : Function.Injective ι) (Λ : Submodule ℤ ℍ[ℚ, a, b])
    (hone : (1 : ℍ[ℚ, a, b]) ∈ Λ) (τ τ' : UpperHalfPlane) (c : ℂ)
    (h : c • qmPeriodLattice ι Λ τ = qmPeriodLattice ι Λ τ') :
    ∃ u : ℍ[ℚ, a, b], IsUnitOf Λ u ∧ ∃ g : GL (Fin 2) ℝ, (g : M2) = ι u ∧ 0 < g.det.val ∧
      g • τ = τ' ∧ c * denom g τ = 1 := by
  haveI : IsArtinianRing ℍ[ℚ, a, b] := isArtinian_of_tower ℚ inferInstance

  set v : Fin 2 → ℂ := ![(τ : ℂ), 1] with hv
  set v' : Fin 2 → ℂ := ![(τ' : ℂ), 1] with hv'
  have hPM : ∀ (σ : UpperHalfPlane) (x : ℍ[ℚ, a, b]),
      qmPeriodMap ι σ x = ((ι x).map (algebraMap ℝ ℂ)).mulVec ![(σ : ℂ), 1] := fun _ _ => rfl
  have h1v : ∀ σ : UpperHalfPlane, qmPeriodMap ι σ 1 = ![(σ : ℂ), 1] := by
    intro σ; rw [hPM, map_one, Matrix.map_one _ (map_zero _) (map_one _), Matrix.one_mulVec]

  have hv'mem : v' ∈ c • qmPeriodLattice ι Λ τ := by
    rw [h, mem_qmPeriodLattice_iff]; exact ⟨1, hone, h1v τ'⟩
  obtain ⟨w, hw, hcw⟩ := (Submodule.mem_smul_pointwise_iff_exists _ _ _).mp hv'mem
  obtain ⟨α, hα, rfl⟩ := (mem_qmPeriodLattice_iff ι Λ τ w).mp hw

  have hcvmem : c • v ∈ qmPeriodLattice ι Λ τ' := by
    rw [← h]
    exact Submodule.smul_mem_pointwise_smul _ _ _ ((mem_qmPeriodLattice_iff ι Λ τ v).mpr ⟨1, hone, h1v τ⟩)
  obtain ⟨β, hβ, hβv⟩ := (mem_qmPeriodLattice_iff ι Λ τ' _).mp hcvmem

  have hαβ : α * β = 1 := by
    apply (Phi_injective (τ := (τ' : ℂ)) τ'.im_ne_zero).comp hι
    show qmPeriodMap ι τ' (α * β) = qmPeriodMap ι τ' 1
    rw [h1v, hPM, map_mul, Matrix.map_mul, ← Matrix.mulVec_mulVec, ← hPM τ' β, hβv, Matrix.mulVec_smul,
      ← hPM τ α, hcw]
  have hβα : β * α = 1 := mul_eq_one_comm.mp hαβ
  refine ⟨α, ⟨hα, β, hβ, hαβ, hβα⟩, ?_⟩

  set uα : (ℍ[ℚ, a, b])ˣ := ⟨α, β, hαβ, hβα⟩ with huα
  set g : GL (Fin 2) ℝ := Units.map (ι : ℍ[ℚ, a, b] →* M2) uα with hg
  have hgcoe : (g : M2) = ι α := rfl

  have hc0 : c * num g τ = (τ' : ℂ) := by
    have := congrFun hcw 0
    simpa [hPM, Matrix.mulVec, dotProduct, Fin.sum_univ_two, num, hgcoe, hv'] using this
  have hc1 : c * denom g τ = 1 := by
    have := congrFun hcw 1
    simpa [hPM, Matrix.mulVec, dotProduct, Fin.sum_univ_two, denom, hgcoe, hv'] using this
  have hd : denom g τ ≠ 0 := denom_ne_zero g τ
  have hquot : num g τ / denom g τ = (τ' : ℂ) := by
    rw [← hc0, div_eq_iff hd, mul_comm c, mul_assoc, hc1, mul_one]

  have hdet : 0 < g.det.val := by
    have him := moebius_im g τ
    rw [hquot] at him
    have hpos : 0 < g.det.val * τ.im / Complex.normSq (denom g τ) := him ▸ τ'.im_pos
    have hn : 0 < Complex.normSq (denom g τ) := Complex.normSq_pos.mpr hd
    have := (div_pos_iff_of_pos_right hn).mp hpos
    exact (pos_iff_pos_of_mul_pos this).mpr τ.im_pos
  refine ⟨g, hgcoe, hdet, ?_, hc1⟩
  ext1
  rw [coe_smul_of_det_pos hdet, hquot]

end T3

end QMPeriodLatticeOrbit

open scoped MatrixGroups Pointwise in
open QuaternionAlgebra in
theorem solution
    {a b : ℚ} (ι : ℍ[ℚ, a, b] →ₐ[ℚ] Matrix (Fin 2) (Fin 2) ℝ) (hι : Function.Injective ι)
    (Λ : Submodule ℤ ℍ[ℚ, a, b]) (hone : (1 : ℍ[ℚ, a, b]) ∈ Λ) (τ τ' : UpperHalfPlane) (c : ℂ)
    (h : c • qmPeriodLattice ι Λ τ = qmPeriodLattice ι Λ τ') :
    ∃ u : ℍ[ℚ, a, b], IsUnitOf Λ u ∧ ∃ g : GL (Fin 2) ℝ, (g : Matrix (Fin 2) (Fin 2) ℝ) = ι u ∧
      0 < g.det.val ∧ g • τ = τ' ∧ c * UpperHalfPlane.denom g τ = 1 :=
  QMPeriodLatticeOrbit.T3 ι hι Λ hone τ τ' c h
