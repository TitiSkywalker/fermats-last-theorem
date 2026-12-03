import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.ModuleCat.ChangeOfRings
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib
import Definitions.Def_QuaternionAlgebra_ReducedNorm
import Definitions.Def_Submodule_LocalBox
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
namespace P2MW.S_QuaternionAlgebra_det_ringEquiv_tmul_one_eq_algebraMap_nrd

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option linter.style.multiGoal false
set_option linter.unusedSimpArgs false

open scoped TensorProduct Quaternion
open IsDedekindDomain NumberField

noncomputable section

namespace DetNrdCC

section Quadratic

variable {R : Type*} [CommRing R] {a b : R}

theorem sq_sub_trd_smul_add_nrd (x : ℍ[R, a, b]) :
    x * x - QuaternionAlgebra.trd x • x + QuaternionAlgebra.nrd x • (1 : ℍ[R, a, b]) = 0 := by
  obtain ⟨x0, x1, x2, x3⟩ := x
  ext <;> simp [QuaternionAlgebra.nrd, QuaternionAlgebra.trd] <;> ring

end Quadratic

section Matrices

variable {K : Type*} [Field K]

theorem mat_sq_sub_trace_smul_add_det (A : Matrix (Fin 2) (Fin 2) K) :
    A * A - A.trace • A + A.det • (1 : Matrix (Fin 2) (Fin 2) K) = 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.det_fin_two, Matrix.trace_fin_two] <;> ring

theorem det_eq_or_exists_eq_smul_one (A : Matrix (Fin 2) (Fin 2) K) (t n : K)
    (h : A * A - t • A + n • (1 : Matrix (Fin 2) (Fin 2) K) = 0) :
    A.det = n ∨ ∃ κ : K, A = κ • (1 : Matrix (Fin 2) (Fin 2) K) := by
  have h2 := mat_sq_sub_trace_smul_add_det A
  have h3 : (A.trace - t) • A = (A.det - n) • (1 : Matrix (Fin 2) (Fin 2) K) := by
    have := sub_eq_zero.2 (h.trans h2.symm)
    rw [sub_smul, sub_smul]
    rw [← sub_eq_zero]
    rw [← sub_eq_zero] at this
    convert this using 1
    abel
  by_cases ht : A.trace = t
  · left
    rw [ht, sub_self, zero_smul] at h3
    have := congrFun (congrFun h3.symm 0) 0
    simp at this
    exact sub_eq_zero.1 this
  · right
    have hne : A.trace - t ≠ 0 := sub_ne_zero.2 ht
    have := congrArg (fun M => (A.trace - t)⁻¹ • M) h3
    simp only [smul_smul, inv_mul_cancel₀ hne, one_smul] at this
    exact ⟨_, this⟩

end Matrices

section Chart

variable {R : Type*} [CommRing R] {K : Type*} [Field K] [Algebra R K] {a b : R}

theorem coords_of_tmul_one_eq_one_tmul (x : ℍ[R, a, b]) (κ : K)
    (h : x ⊗ₜ[R] (1 : K) = (1 : ℍ[R, a, b]) ⊗ₜ[R] κ) :
    algebraMap R K x.re = κ ∧ algebraMap R K x.imI = 0 ∧
      algebraMap R K x.imJ = 0 ∧ algebraMap R K x.imK = 0 := by
  have h' : ((1 : K) ⊗ₜ[R] x : K ⊗[R] ℍ[R, a, b]) = κ ⊗ₜ[R] (1 : ℍ[R, a, b]) := by
    have := congrArg (TensorProduct.comm R ℍ[R, a, b] K) h
    simpa [TensorProduct.comm_tmul] using this
  let B := Algebra.TensorProduct.basis K (QuaternionAlgebra.basisOneIJK (R := R) a 0 b)
  have hi : ∀ i : Fin 4, B.repr ((1 : K) ⊗ₜ[R] x) i = B.repr (κ ⊗ₜ[R] (1 : ℍ[R, a, b])) i :=
    fun i => by rw [h']
  have h0 := hi 0
  have h1 := hi 1
  have h2 := hi 2
  have h3 := hi 3
  simp only [B, Algebra.TensorProduct.basis_repr_tmul, one_smul, Finsupp.coe_smul,
    Finsupp.mapRange_apply, Pi.smul_apply, QuaternionAlgebra.coe_basisOneIJK_repr,
    smul_eq_mul] at h0 h1 h2 h3
  simp [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons] at h0 h1 h2 h3
  exact ⟨h0, h1, h2, h3⟩

theorem det_ringEquiv_tmul_one_eq (φ : ℍ[R, a, b] ⊗[R] K ≃+* Matrix (Fin 2) (Fin 2) K)
    (hφ : ∀ t : K, φ ((1 : ℍ[R, a, b]) ⊗ₜ[R] t) = t • (1 : Matrix (Fin 2) (Fin 2) K))
    (x : ℍ[R, a, b]) :
    (φ (x ⊗ₜ[R] (1 : K))).det = algebraMap R K (QuaternionAlgebra.nrd x) := by

  have hsmul : ∀ (r : R) (y : ℍ[R, a, b]),
      φ ((r • y) ⊗ₜ[R] (1 : K)) = algebraMap R K r • φ (y ⊗ₜ[R] (1 : K)) := fun r y => by
    have e1 : (r • y) ⊗ₜ[R] (1 : K) = y ⊗ₜ[R] (algebraMap R K r) := by
      rw [TensorProduct.smul_tmul, Algebra.smul_def, mul_one]
    have e2 : (y ⊗ₜ[R] (algebraMap R K r) : ℍ[R, a, b] ⊗[R] K) =
        (y ⊗ₜ[R] (1 : K)) * ((1 : ℍ[R, a, b]) ⊗ₜ[R] (algebraMap R K r)) := by
      rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
    rw [e1, e2, map_mul, hφ, Matrix.mul_smul, mul_one]
  set A := φ (x ⊗ₜ[R] (1 : K)) with hA

  have hrel : A * A - algebraMap R K (QuaternionAlgebra.trd x) • A +
      algebraMap R K (QuaternionAlgebra.nrd x) • (1 : Matrix (Fin 2) (Fin 2) K) = 0 := by
    have h0 := congrArg (fun y : ℍ[R, a, b] => φ (y ⊗ₜ[R] (1 : K))) (sq_sub_trd_smul_add_nrd x)
    rw [TensorProduct.add_tmul, TensorProduct.sub_tmul, map_add, map_sub, hsmul, hsmul,
      TensorProduct.zero_tmul, map_zero,
      show (x * x) ⊗ₜ[R] (1 : K) = (x ⊗ₜ[R] (1 : K)) * (x ⊗ₜ[R] (1 : K)) by
        rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one],
      map_mul, hφ, one_smul] at h0
    exact h0

  rcases det_eq_or_exists_eq_smul_one A _ _ hrel with hdet | ⟨κ, hκ⟩
  · exact hdet
  ·
    have hx : x ⊗ₜ[R] (1 : K) = (1 : ℍ[R, a, b]) ⊗ₜ[R] κ :=
      φ.injective (by rw [← hA, hκ, hφ])
    obtain ⟨hre, hI, hJ, hK⟩ := coords_of_tmul_one_eq_one_tmul x κ hx
    rw [hκ, Matrix.det_smul, Matrix.det_one, mul_one, Fintype.card_fin, QuaternionAlgebra.nrd]
    simp only [map_add, map_sub, map_mul, map_pow, hre, hI, hJ, hK]
    ring

end Chart

end DetNrdCC

end

open scoped TensorProduct Quaternion
open IsDedekindDomain NumberField QuaternionAlgebra

theorem solution
    {a b : ℚ} (v : HeightOneSpectrum (𝓞 ℚ))
    (φ : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ ≃+* Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ))
    (hφ : ∀ t : v.adicCompletion ℚ,
      φ ((1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] t) = t • (1 : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)))
    (x : ℍ[ℚ, a, b]) :
    (φ (x ⊗ₜ[ℚ] (1 : v.adicCompletion ℚ))).det = algebraMap ℚ (v.adicCompletion ℚ) (QuaternionAlgebra.nrd x) :=
  DetNrdCC.det_ringEquiv_tmul_one_eq φ hφ x
