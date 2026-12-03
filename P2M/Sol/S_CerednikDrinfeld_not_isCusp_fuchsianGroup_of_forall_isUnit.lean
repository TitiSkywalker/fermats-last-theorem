import Definitions.Def_CerednikDrinfeld_ShimuraCurve
import Mathlib.Algebra.Order.Quantale
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.NumberTheory.ModularForms.Cusps
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.Tactic.Polynomial.Basic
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
namespace P2MW.S_CerednikDrinfeld_not_isCusp_fuchsianGroup_of_forall_isUnit

set_option autoImplicit false

open scoped Quaternion MatrixGroups TensorProduct NumberField
open IsDedekindDomain QuaternionAlgebra CerednikDrinfeld

namespace NoCuspBody

variable {a b : ℚ}

theorem mul_self_eq (u : ℍ[ℚ, a, b]) :
    u * u = (trd u) • u - (nrd u) • (1 : ℍ[ℚ, a, b]) := by
  ext <;> simp [QuaternionAlgebra.nrd, QuaternionAlgebra.trd] <;> ring

theorem not_isParabolic (hdiv : ∀ x : ℍ[ℚ, a, b], x ≠ 0 → IsUnit x)
    (ι : ℍ[ℚ, a, b] →ₐ[ℚ] Matrix (Fin 2) (Fin 2) ℝ) (hι : Function.Injective ι)
    (u : ℍ[ℚ, a, b]) : ¬ (ι u).IsParabolic := by
  intro hp
  obtain ⟨c, n, hmn, hn0, hnsq⟩ := Matrix.isParabolic_iff_exists.mp hp
  set t : ℝ := algebraMap ℚ ℝ (trd u) with ht
  set s : ℝ := algebraMap ℚ ℝ (nrd u) with hs
  have hq1 : ι u * ι u = t • ι u - s • (1 : Matrix (Fin 2) (Fin 2) ℝ) := by
    rw [← map_mul, mul_self_eq, map_sub, map_smul, map_smul, map_one, ht, hs,
      algebraMap_smul, algebraMap_smul]
  have hsc : Matrix.scalar (Fin 2) c = c • (1 : Matrix (Fin 2) (Fin 2) ℝ) := by
    rw [Matrix.scalar_apply, Matrix.smul_one_eq_diagonal]
  have hn : n = ι u - c • (1 : Matrix (Fin 2) (Fin 2) ℝ) := by
    rw [hmn, hsc]; abel
  have hq2 : ι u * ι u = (2 * c) • ι u - (c ^ 2) • (1 : Matrix (Fin 2) (Fin 2) ℝ) := by
    have h2 : (ι u - c • (1 : Matrix (Fin 2) (Fin 2) ℝ)) * (ι u - c • 1) = 0 := by
      rw [← hn, ← sq]; exact hnsq
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one] at h2
    rw [← sub_eq_zero, ← h2]
    module
  have hlin : (t - 2 * c) • ι u = (s - c ^ 2) • (1 : Matrix (Fin 2) (Fin 2) ℝ) := by
    linear_combination (norm := module) hq2 - hq1
  by_cases htc : t - 2 * c = 0
  · have hc : c = algebraMap ℚ ℝ u.re := by
      have : t = 2 * algebraMap ℚ ℝ u.re := by
        rw [ht, QuaternionAlgebra.trd, map_mul, map_ofNat]
      linarith
    set w : ℍ[ℚ, a, b] := u - u.re • (1 : ℍ[ℚ, a, b]) with hw
    have hnw : n = ι w := by
      rw [hn, hw, map_sub, map_smul, map_one, hc, algebraMap_smul]
    have hww : w * w = 0 := hι (by rw [map_mul, ← hnw, map_zero, ← sq, hnsq])
    have hw0 : w = 0 := by
      by_contra hw0
      exact hw0 ((hdiv w hw0).mul_right_eq_zero.mp hww)
    exact hn0 (by rw [hnw, hw0, map_zero])
  · apply hp.1
    refine ⟨(t - 2 * c)⁻¹ * (s - c ^ 2), ?_⟩
    rw [Matrix.scalar_apply, ← Matrix.smul_one_eq_diagonal, ← smul_smul, ← hlin, smul_smul,
      inv_mul_cancel₀ htc, one_smul]

end NoCuspBody

open NoCuspBody in
theorem solution {a b : ℚ}
    (hdiv : ∀ x : ℍ[ℚ, a, b], x ≠ 0 → IsUnit x)
    (R : Submodule ℤ ℍ[ℚ, a, b]) (ι : ℍ[ℚ, a, b] →ₐ[ℚ] Matrix (Fin 2) (Fin 2) ℝ)
    (hι : Function.Injective ι) (c : OnePoint ℝ) :
    ¬ IsCusp c (fuchsianGroup R ι) := by
  rintro ⟨g, hg, hpar, -⟩
  obtain ⟨hgmap, -⟩ := Subgroup.mem_inf.mp hg
  obtain ⟨v, -, rfl⟩ := Subgroup.mem_map.mp hgmap
  exact not_isParabolic hdiv ι hι (v : ℍ[ℚ, a, b]) (by exact hpar)
