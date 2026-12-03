import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.SimpleRing.Principal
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
namespace P2MW.S_QuaternionAlgebra_nrd_eq_det_of_ringEquiv

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 6400000

open scoped TensorProduct Quaternion
open IsDedekindDomain NumberField

namespace DetEqNrd

theorem mul_self_eq_two {K : Type*} [CommRing K] (C : Matrix (Fin 2) (Fin 2) K) :
    C * C = C.trace • C - C.det • (1 : Matrix (Fin 2) (Fin 2) K) := by
  ext i j
  rw [Matrix.trace_fin_two, Matrix.det_fin_two]
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply] <;> ring

theorem mul_self_eq_quat {K : Type*} [CommRing K] {a' b' : K} (X : ℍ[K, a', b']) :
    X * X = ((QuaternionAlgebra.trd X : K) : ℍ[K, a', b']) * X - ((QuaternionAlgebra.nrd X : K) : ℍ[K, a', b']) := by
  have h1 : X * (X + star X) = X * X + ((QuaternionAlgebra.nrd X : K) : ℍ[K, a', b']) := by
    rw [mul_add, QuaternionAlgebra.mul_star_eq_coe_nrd]
  rw [QuaternionAlgebra.add_star_eq_coe_trd, ← QuaternionAlgebra.coe_commutes] at h1
  rw [h1]; abel

theorem nrd_mul {K : Type*} [CommRing K] {a' b' : K} (x y : ℍ[K, a', b']) :
    QuaternionAlgebra.nrd (x * y) = QuaternionAlgebra.nrd x * QuaternionAlgebra.nrd y := by
  obtain ⟨x₀, x₁, x₂, x₃⟩ := x
  obtain ⟨y₀, y₁, y₂, y₃⟩ := y
  simp only [QuaternionAlgebra.mk_mul_mk, QuaternionAlgebra.nrd_mk]
  ring

end DetEqNrd

open DetEqNrd in
theorem solution
    {a b : ℚ} (v : HeightOneSpectrum (𝓞 ℚ))
    (φ : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ ≃+* Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ))
    (hφ : ∀ r : v.adicCompletion ℚ,
      φ ((1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] r) = r • (1 : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)))
    (ψ : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ ≃+*
      ℍ[v.adicCompletion ℚ, algebraMap ℚ (v.adicCompletion ℚ) a, algebraMap ℚ (v.adicCompletion ℚ) b])
    (hψ : ∀ (z : ℍ[ℚ, a, b]) (r : v.adicCompletion ℚ),
      ψ (z ⊗ₜ[ℚ] r) = r • (⟨algebraMap ℚ (v.adicCompletion ℚ) z.re,
        algebraMap ℚ (v.adicCompletion ℚ) z.imI, algebraMap ℚ (v.adicCompletion ℚ) z.imJ,
        algebraMap ℚ (v.adicCompletion ℚ) z.imK⟩ :
          ℍ[v.adicCompletion ℚ, algebraMap ℚ (v.adicCompletion ℚ) a, algebraMap ℚ (v.adicCompletion ℚ) b]))
    (x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) :
    QuaternionAlgebra.nrd (ψ x) = (φ x).det := by

  have hψ1 : ∀ r : v.adicCompletion ℚ, ψ ((1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] r) =
      ((r : v.adicCompletion ℚ) : ℍ[v.adicCompletion ℚ, algebraMap ℚ (v.adicCompletion ℚ) a,
        algebraMap ℚ (v.adicCompletion ℚ) b]) := by
    intro r; rw [hψ]; ext <;> simp
  have hψs : ∀ r : v.adicCompletion ℚ, ψ.symm ((r : v.adicCompletion ℚ) : ℍ[v.adicCompletion ℚ,
      algebraMap ℚ (v.adicCompletion ℚ) a, algebraMap ℚ (v.adicCompletion ℚ) b]) = (1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] r := by
    intro r; rw [← hψ1, ψ.symm_apply_apply]
  have hφs : ∀ r : v.adicCompletion ℚ, φ.symm (r • (1 : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ))) =
      (1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] r := by
    intro r; rw [← hφ, φ.symm_apply_apply]
  obtain ⟨τ₁, hτ₁⟩ : ∃ t : v.adicCompletion ℚ, t = QuaternionAlgebra.trd (ψ x) := ⟨_, rfl⟩
  obtain ⟨ν₁, hν₁⟩ : ∃ t : v.adicCompletion ℚ, t = QuaternionAlgebra.nrd (ψ x) := ⟨_, rfl⟩
  obtain ⟨τ₂, hτ₂⟩ : ∃ t : v.adicCompletion ℚ, t = (φ x).trace := ⟨_, rfl⟩
  obtain ⟨ν₂, hν₂⟩ : ∃ t : v.adicCompletion ℚ, t = (φ x).det := ⟨_, rfl⟩
  rw [← hν₁, ← hν₂]

  have E1 : x * x = ((1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] τ₁) * x - (1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] ν₁ := by
    apply ψ.injective
    rw [ψ.map_sub, ψ.map_mul, ψ.map_mul, hψ1, hψ1, mul_self_eq_quat, ← hτ₁, ← hν₁]
  have E2 : x * x = ((1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] τ₂) * x - (1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] ν₂ := by
    apply φ.injective
    rw [φ.map_sub, φ.map_mul, φ.map_mul, hφ, hφ, mul_self_eq_two, smul_mul_assoc, one_mul, ← hτ₂, ← hν₂]
  have E3 : ((1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] (τ₁ - τ₂)) * x = (1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] (ν₁ - ν₂) := by
    rw [TensorProduct.tmul_sub, TensorProduct.tmul_sub, sub_mul]
    have := E1.symm.trans E2

    rw [sub_eq_sub_iff_sub_eq_sub] at this
    exact this
  by_cases hτ : τ₁ - τ₂ = 0
  ·
    rw [hτ, TensorProduct.tmul_zero, zero_mul] at E3
    have h0 : (ν₁ - ν₂) • (1 : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) = 0 := by
      rw [← hφ, ← E3, φ.map_zero]
    have h00 := congrFun (congrFun h0 0) 0
    simp at h00
    exact sub_eq_zero.mp h00
  ·
    have hq : (τ₁ - τ₂) ^ 2 * QuaternionAlgebra.nrd (ψ x) = (ν₁ - ν₂) ^ 2 := by
      have h : ψ (((1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] (τ₁ - τ₂)) * x) = ψ ((1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] (ν₁ - ν₂)) := by rw [E3]
      rw [ψ.map_mul, hψ1, hψ1] at h
      have h2 := congrArg QuaternionAlgebra.nrd h
      rwa [nrd_mul, QuaternionAlgebra.nrd_coe, QuaternionAlgebra.nrd_coe] at h2
    have hm : (τ₁ - τ₂) ^ 2 * (φ x).det = (ν₁ - ν₂) ^ 2 := by
      have h : φ (((1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] (τ₁ - τ₂)) * x) = φ ((1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] (ν₁ - ν₂)) := by rw [E3]
      rw [φ.map_mul, hφ, hφ, smul_mul_assoc, one_mul] at h
      have h2 := congrArg Matrix.det h
      rwa [Matrix.det_smul, Matrix.det_smul, Matrix.det_one, Fintype.card_fin, mul_one] at h2
    rw [hν₁, hν₂]
    exact mul_left_cancel₀ (pow_ne_zero 2 hτ) (hq.trans hm.symm)
