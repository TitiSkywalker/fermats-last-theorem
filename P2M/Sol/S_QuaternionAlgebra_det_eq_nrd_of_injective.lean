import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.Rat.Star
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_QuaternionAlgebra_ReducedNorm
import Definitions.Def_CerednikDrinfeld_Ribbon
import Definitions.Def_ModularCurve_ComponentGroup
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
namespace P2MW.S_QuaternionAlgebra_det_eq_nrd_of_injective

set_option autoImplicit false

open scoped MatrixGroups Quaternion
open QuaternionAlgebra CerednikDrinfeld

namespace DetNrd10

theorem ratSmul_eq (r : ℚ) (M : Matrix (Fin 2) (Fin 2) ℝ) : r • M = (r : ℝ) • M := by
  rw [← algebraMap_smul ℝ r M]; rfl

theorem algHom_coe {a b : ℚ} (ι : ℍ[ℚ, a, b] →ₐ[ℚ] Matrix (Fin 2) (Fin 2) ℝ) (r : ℚ) :
    ι ((r : ℚ) : ℍ[ℚ, a, b]) = (r : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) := by
  have : ((r : ℚ) : ℍ[ℚ, a, b]) = algebraMap ℚ ℍ[ℚ, a, b] r := (congrFun QuaternionAlgebra.coe_algebraMap r).symm
  rw [this, AlgHom.commutes, Algebra.algebraMap_eq_smul_one, ratSmul_eq]

theorem self_add_star_eq_trd {a b : ℚ} (x : ℍ[ℚ, a, b]) : x + star x = ((trd x : ℚ) : ℍ[ℚ, a, b]) := by
  obtain ⟨r, s, t, u⟩ := x
  ext <;> simp [trd] <;> ring

theorem quad {a b : ℚ} (x : ℍ[ℚ, a, b]) :
    x * x - ((trd x : ℚ) : ℍ[ℚ, a, b]) * x + ((nrd x : ℚ) : ℍ[ℚ, a, b]) = 0 := by
  rw [← self_add_star_eq_trd, ← QuaternionAlgebra.star_mul_eq_coe_nrd x, add_mul]; abel

theorem cayleyHamilton (A : Matrix (Fin 2) (Fin 2) ℝ) :
    A * A - A.trace • A + A.det • (1 : Matrix (Fin 2) (Fin 2) ℝ) = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.trace_fin_two, Matrix.det_fin_two] <;> ring

theorem eq_coe_re_of_comm {a b : ℚ} (ha : a ≠ 0) (hb : b ≠ 0) (x : ℍ[ℚ, a, b])
    (hi : x * (⟨0, 1, 0, 0⟩ : ℍ[ℚ, a, b]) = (⟨0, 1, 0, 0⟩ : ℍ[ℚ, a, b]) * x)
    (hj : x * (⟨0, 0, 1, 0⟩ : ℍ[ℚ, a, b]) = (⟨0, 0, 1, 0⟩ : ℍ[ℚ, a, b]) * x) :
    x = ((x.re : ℚ) : ℍ[ℚ, a, b]) := by
  obtain ⟨r, s, t, u⟩ := x
  simp [QuaternionAlgebra.ext_iff] at hi hj
  obtain ⟨hi1, hi2⟩ := hi
  obtain ⟨hj1, hj2⟩ := hj
  have hu : u = 0 := by
    have : a * u = 0 := by linarith
    exact (mul_eq_zero.1 this).resolve_left ha
  have ht : t = 0 := by linarith
  have hs : s = 0 := by linarith
  subst hu ht hs
  ext <;> simp

end DetNrd10

theorem solution
    {a b : ℚ} (ha : a ≠ 0) (hb : b ≠ 0)
    (ι : ℍ[ℚ, a, b] →ₐ[ℚ] Matrix (Fin 2) (Fin 2) ℝ) (hι : Function.Injective ι) (x : ℍ[ℚ, a, b]) :
    (ι x).det = ((nrd x : ℚ) : ℝ) := by
  set A := ι x with hA

  have h1 : A * A - ((trd x : ℚ) : ℝ) • A + ((nrd x : ℚ) : ℝ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) = 0 := by
    have := congrArg ι (DetNrd10.quad x)
    rw [map_add, map_sub, map_mul, map_mul, DetNrd10.algHom_coe, DetNrd10.algHom_coe, map_zero,
      smul_one_mul] at this
    exact this
  have h2 := DetNrd10.cayleyHamilton A
  have h3 : (A.trace - ((trd x : ℚ) : ℝ)) • A = (A.det - ((nrd x : ℚ) : ℝ)) • (1 : Matrix (Fin 2) (Fin 2) ℝ) := by
    have := sub_eq_zero.2 (h2.trans h1.symm)
    rw [sub_smul, sub_smul]

    have e : A * A - A.trace • A + A.det • (1 : Matrix (Fin 2) (Fin 2) ℝ) -
        (A * A - ((trd x : ℚ) : ℝ) • A + ((nrd x : ℚ) : ℝ) • 1) =
        -(A.trace • A - ((trd x : ℚ) : ℝ) • A) + (A.det • 1 - ((nrd x : ℚ) : ℝ) • 1) := by abel
    rw [e] at this
    exact (neg_add_eq_zero.1 this)
  by_cases htr : A.trace = ((trd x : ℚ) : ℝ)
  · rw [htr, sub_self, zero_smul] at h3
    have h00 := congrFun (congrFun h3 0) 0
    simp at h00
    linarith
  ·
    exfalso
    have hne : A.trace - ((trd x : ℚ) : ℝ) ≠ 0 := sub_ne_zero.2 htr
    set c := (A.det - ((nrd x : ℚ) : ℝ)) / (A.trace - ((trd x : ℚ) : ℝ)) with hc
    have hAc : A = c • (1 : Matrix (Fin 2) (Fin 2) ℝ) := by
      have := congrArg (fun M => (A.trace - ((trd x : ℚ) : ℝ))⁻¹ • M) h3
      simp only [smul_smul, inv_mul_cancel₀ hne, one_smul] at this
      rw [this, hc, div_eq_inv_mul]
    have hcomm : ∀ y : ℍ[ℚ, a, b], x * y = y * x := by
      intro y
      apply hι
      rw [map_mul, map_mul, ← hA, hAc, smul_one_mul, mul_smul_one]
    have hx := DetNrd10.eq_coe_re_of_comm ha hb x (hcomm _) (hcomm _)
    apply htr
    rw [hA, hx, DetNrd10.algHom_coe, Matrix.trace_smul, Matrix.trace_one]
    simp [trd]
    rw [hx]; simp; ring
