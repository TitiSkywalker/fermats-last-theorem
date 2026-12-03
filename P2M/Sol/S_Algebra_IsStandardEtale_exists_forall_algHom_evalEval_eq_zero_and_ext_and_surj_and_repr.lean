import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Extension.Presentation.Submersive
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_IsStandardEtale_exists_forall_algHom_evalEval_eq_zero_and_ext_and_surj_and_repr

set_option autoImplicit false

open Polynomial
open scoped Polynomial.Bivariate

p2m_open "Polynomial Polynomial.Bivariate.Polynomial"
p2m_open_scoped "Polynomial.Bivariate Polynomial.Bivariate.Polynomial.Bivariate"

theorem solution
    (k : Type) [Field k] (A : Type) [CommRing A] [Algebra k A] [Algebra k[X] A] [IsScalarTower k k[X] A]
    [Algebra.IsStandardEtale k[X] A] :
    ∃ (x : A) (F G : k[X][Y]),
      (∀ τ : A →ₐ[k] k,
        Polynomial.evalEval (τ (algebraMap k[X] A Polynomial.X)) (τ x) F = 0 ∧
        Polynomial.evalEval (τ (algebraMap k[X] A Polynomial.X)) (τ x) G ≠ 0 ∧
        Polynomial.evalEval (τ (algebraMap k[X] A Polynomial.X)) (τ x) (Polynomial.derivative F) ≠ 0) ∧
      (∀ τ τ' : A →ₐ[k] k, τ (algebraMap k[X] A Polynomial.X) = τ' (algebraMap k[X] A Polynomial.X) → τ x = τ' x → τ = τ') ∧
      (∀ z w : k, Polynomial.evalEval z w F = 0 → Polynomial.evalEval z w G ≠ 0 →
        ∃ τ : A →ₐ[k] k, τ (algebraMap k[X] A Polynomial.X) = z ∧ τ x = w) ∧
      (∀ s : A, ∃ (h : k[X][Y]) (n : ℕ), ∀ τ : A →ₐ[k] k,
        τ s * (Polynomial.evalEval (τ (algebraMap k[X] A Polynomial.X)) (τ x) G) ^ n =
          Polynomial.evalEval (τ (algebraMap k[X] A Polynomial.X)) (τ x) h) := by
  classical
  obtain ⟨P⟩ := (Algebra.IsStandardEtale.nonempty_standardEtalePresentation :
    Nonempty (StandardEtalePresentation k[X] A))

  have hring : ∀ τ : A →ₐ[k] k, (τ : A →+* k).comp (algebraMap k[X] A) =
      evalRingHom (τ (algebraMap k[X] A Polynomial.X)) := by
    intro τ
    apply Polynomial.ringHom_ext
    · intro a
      show τ (algebraMap k[X] A (C a)) = eval _ (C a)
      rw [eval_C, ← Polynomial.algebraMap_eq, ← IsScalarTower.algebraMap_apply, AlgHom.commutes, Algebra.algebraMap_self, RingHom.id_apply]
    · show τ (algebraMap k[X] A Polynomial.X) = eval _ Polynomial.X
      rw [eval_X]
  have hev : ∀ (τ : A →ₐ[k] k) (q : k[X][Y]),
      τ (aeval P.x q) = q.evalEval (τ (algebraMap k[X] A Polynomial.X)) (τ P.x) := by
    intro τ q
    rw [aeval_def, show τ (eval₂ (algebraMap k[X] A) P.x q) = (τ : A →+* k) (eval₂ (algebraMap k[X] A) P.x q) from rfl,
      hom_eval₂, hring τ, eval₂_evalRingHom]
    rfl
  obtain ⟨hf0, hgU⟩ := P.hasMap
  refine ⟨P.x, P.f, P.g, ?_, ?_, ?_, ?_⟩
  ·
    intro τ
    refine ⟨?_, ?_, ?_⟩
    · rw [← hev, hf0, map_zero]
    · rw [← hev]; exact (hgU.map τ).ne_zero
    · rw [← hev]; exact (P.hasMap.isUnit_derivative_f.map τ).ne_zero
  ·
    intro τ τ' hX hx
    letI instk : Algebra k[X] k := (evalRingHom (τ (algebraMap k[X] A Polynomial.X))).toAlgebra
    let τR : A →ₐ[k[X]] k :=
      { toRingHom := (τ : A →+* k)
        commutes' := fun p => by
          show ((τ : A →+* k).comp (algebraMap k[X] A)) p = _
          rw [hring τ]; rfl }
    let τR' : A →ₐ[k[X]] k :=
      { toRingHom := (τ' : A →+* k)
        commutes' := fun p => by
          show ((τ' : A →+* k).comp (algebraMap k[X] A)) p = _
          rw [hring τ', ← hX]; rfl }
    have hcomp : τR.comp (P.equivRing.symm : P.Ring →ₐ[k[X]] A) = τR'.comp (P.equivRing.symm : P.Ring →ₐ[k[X]] A) := by
      apply StandardEtalePair.hom_ext
      show τ (P.equivRing.symm P.X) = τ' (P.equivRing.symm P.X)
      rw [P.equivRing_symm_X]; exact hx
    apply AlgHom.ext
    intro s
    have := congrArg (fun φ : P.Ring →ₐ[k[X]] k => φ (P.equivRing s)) hcomp
    simp at this
    exact this
  ·
    intro z w hF hG
    letI instk : Algebra k[X] k := (evalRingHom z).toAlgebra
    have haev : ∀ q : k[X][Y], aeval (R := k[X]) w q = q.evalEval z w := by
      intro q
      rw [aeval_def, show algebraMap k[X] k = evalRingHom z from rfl, eval₂_evalRingHom]
    have hmap : P.HasMap (S := k) w := ⟨by rw [haev]; exact hF, isUnit_iff_ne_zero.2 (by rw [haev]; exact hG)⟩
    let ψ : P.Ring →ₐ[k[X]] k := P.lift w hmap
    let θ : A →ₐ[k[X]] k := ψ.comp (P.equivRing : A ≃ₐ[k[X]] P.Ring).toAlgHom
    let τ : A →ₐ[k] k :=
      { toRingHom := (θ : A →+* k)
        commutes' := fun c => by
          show θ (algebraMap k A c) = c
          rw [IsScalarTower.algebraMap_apply k k[X] A, AlgHom.commutes]
          show eval z (algebraMap k k[X] c) = c
          rw [Polynomial.algebraMap_eq, eval_C] }
    refine ⟨τ, ?_, ?_⟩
    · show θ (algebraMap k[X] A Polynomial.X) = z
      rw [AlgHom.commutes]
      show eval z Polynomial.X = z
      rw [eval_X]
    · show ψ (P.equivRing P.x) = w
      rw [P.equivRing_x]
      exact P.lift_X w hmap
  ·
    intro s
    obtain ⟨p, n, hp⟩ := P.exists_mul_aeval_x_g_pow_eq_aeval_x s
    refine ⟨p, n, fun τ => ?_⟩
    have := congrArg τ hp
    rw [map_mul, map_pow, hev, hev] at this
    exact this

end S_Algebra_IsStandardEtale_exists_forall_algHom_evalEval_eq_zero_and_ext_and_surj_and_repr
end P2MW

-- merged from Theorems/Thm_Algebra_IsStandardEtale_exists_forall_algHom_evalEval_eq_zero_and_ext_and_surj_and_repr.lean
section
set_option autoImplicit false

open Polynomial
open scoped Polynomial.Bivariate

theorem Algebra.IsStandardEtale.exists_forall_algHom_evalEval_eq_zero_and_ext_and_surj_and_repr
    (k : Type) [Field k] (A : Type) [CommRing A] [Algebra k A] [Algebra k[X] A] [IsScalarTower k k[X] A]
    [Algebra.IsStandardEtale k[X] A] :
    ∃ (x : A) (F G : k[X][Y]),
      (∀ τ : A →ₐ[k] k,
        Polynomial.evalEval (τ (algebraMap k[X] A Polynomial.X)) (τ x) F = 0 ∧
        Polynomial.evalEval (τ (algebraMap k[X] A Polynomial.X)) (τ x) G ≠ 0 ∧
        Polynomial.evalEval (τ (algebraMap k[X] A Polynomial.X)) (τ x) (Polynomial.derivative F) ≠ 0) ∧
      (∀ τ τ' : A →ₐ[k] k, τ (algebraMap k[X] A Polynomial.X) = τ' (algebraMap k[X] A Polynomial.X) → τ x = τ' x → τ = τ') ∧
      (∀ z w : k, Polynomial.evalEval z w F = 0 → Polynomial.evalEval z w G ≠ 0 →
        ∃ τ : A →ₐ[k] k, τ (algebraMap k[X] A Polynomial.X) = z ∧ τ x = w) ∧
      (∀ s : A, ∃ (h : k[X][Y]) (n : ℕ), ∀ τ : A →ₐ[k] k,
        τ s * (Polynomial.evalEval (τ (algebraMap k[X] A Polynomial.X)) (τ x) G) ^ n =
          Polynomial.evalEval (τ (algebraMap k[X] A Polynomial.X)) (τ x) h) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_IsStandardEtale_exists_forall_algHom_evalEval_eq_zero_and_ext_and_surj_and_repr.solution

end
