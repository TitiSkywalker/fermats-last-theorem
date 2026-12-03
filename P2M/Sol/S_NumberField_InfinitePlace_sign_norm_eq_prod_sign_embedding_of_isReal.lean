import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Quotient
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_NumberField_InfinitePlace_sign_norm_eq_prod_sign_embedding_of_isReal

set_option autoImplicit false

namespace P2mSignNorm

open NumberField NumberField.InfinitePlace
open scoped Classical

noncomputable def placeFactor {K : Type} [Field K] (w : InfinitePlace K) (x : K) : ℝ :=
  if hw : IsReal w then embedding_of_isReal hw x else Complex.normSq (w.embedding x)

theorem prod_fiber_eq {K : Type} [Field K] [NumberField K] (w : InfinitePlace K) (x : K) :
    (∏ φ ∈ ({φ | InfinitePlace.mk φ = w} : Finset (K →+* ℂ)), φ x) = (placeFactor w x : ℂ) := by
  classical
  have hfibset : ({φ | InfinitePlace.mk φ = w} : Finset (K →+* ℂ))
      = {w.embedding, NumberField.ComplexEmbedding.conjugate w.embedding} := by
    ext φ
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
      Finset.mem_singleton]
    constructor
    · intro h
      have h' : InfinitePlace.mk φ = InfinitePlace.mk w.embedding :=
        h.trans (InfinitePlace.mk_embedding w).symm
      rcases InfinitePlace.mk_eq_iff.mp h' with h1 | h2
      · exact Or.inl h1
      · exact Or.inr ((star_star φ).symm.trans (congrArg star h2))
    · rintro (h | h)
      · rw [h, InfinitePlace.mk_embedding]
      · rw [h, InfinitePlace.mk_conjugate_eq, InfinitePlace.mk_embedding]
  by_cases hw : InfinitePlace.IsReal w
  · have hre : NumberField.ComplexEmbedding.conjugate w.embedding = w.embedding :=
      NumberField.ComplexEmbedding.isReal_iff.mp (InfinitePlace.isReal_iff.mp hw)
    rw [hfibset, hre, Finset.insert_eq_self.mpr (Finset.mem_singleton_self _),
      Finset.prod_singleton, placeFactor, dif_pos hw, InfinitePlace.embedding_of_isReal_apply hw]
  · have hne : w.embedding ≠ NumberField.ComplexEmbedding.conjugate w.embedding := by
      intro h
      exact hw (InfinitePlace.isReal_iff.mpr
        (NumberField.ComplexEmbedding.isReal_iff.mpr h.symm))
    rw [hfibset, Finset.prod_pair hne, NumberField.ComplexEmbedding.conjugate_coe_eq,
      Complex.mul_conj, placeFactor, dif_neg hw]

theorem norm_eq_prod_placeFactor {K : Type} [Field K] [NumberField K] (x : K) :
    ((Algebra.norm ℚ x : ℚ) : ℝ) = ∏ w : InfinitePlace K, placeFactor w x := by
  classical
  have htot : algebraMap ℚ ℂ (Algebra.norm ℚ x) =
      ((∏ w : InfinitePlace K, placeFactor w x : ℝ) : ℂ) := by
    rw [Algebra.norm_eq_prod_embeddings ℚ ℂ x,
      ← Fintype.prod_equiv (RingHom.equivRatAlgHom K ℂ) (fun φ : K →+* ℂ => φ x)
        (fun σ : K →ₐ[ℚ] ℂ => σ x)
        (fun φ => by simp [RingHom.equivRatAlgHom_apply]),
      ← Finset.prod_fiberwise Finset.univ InfinitePlace.mk (fun φ : K →+* ℂ => φ x),
      Finset.prod_congr rfl fun w _ => prod_fiber_eq w x, ← Complex.ofReal_prod]
  have hofreal : (((Algebra.norm ℚ x : ℚ) : ℝ) : ℂ) =
      ((∏ w : InfinitePlace K, placeFactor w x : ℝ) : ℂ) := by
    rw [← htot, eq_ratCast (algebraMap ℚ ℂ) (Algebra.norm ℚ x), Complex.ofReal_ratCast]
  exact Complex.ofReal_inj.mp hofreal

open scoped Classical in
theorem main (K : Type) [Field K] [NumberField K] {x : K} (hx : x ≠ 0) :
    SignType.sign (Algebra.norm ℚ x) =
      ∏ w : {w : InfinitePlace K // w.IsReal}, SignType.sign (embedding_of_isReal w.2 x) := by
  have hcast : SignType.sign (Algebra.norm ℚ x) = SignType.sign ((Algebra.norm ℚ x : ℚ) : ℝ) := by
    rcases lt_trichotomy (Algebra.norm ℚ x) 0 with h | h | h
    · rw [sign_neg h, sign_neg (by exact_mod_cast h)]
    · rw [h, sign_zero, Rat.cast_zero, sign_zero]
    · rw [sign_pos h, sign_pos (by exact_mod_cast h)]
  rw [hcast, norm_eq_prod_placeFactor x]
  rw [show SignType.sign (∏ w : InfinitePlace K, placeFactor w x) =
      ∏ w : InfinitePlace K, SignType.sign (placeFactor w x) from map_prod signHom _ _]

  rw [← Fintype.prod_subtype_mul_prod_subtype (fun w : InfinitePlace K => IsReal w)]
  have hcomplex : ∏ w : {w : InfinitePlace K // ¬ IsReal w}, SignType.sign (placeFactor w.1 x) = 1 := by
    refine Finset.prod_eq_one fun w _ => ?_
    rw [placeFactor, dif_neg w.2]
    apply sign_pos
    apply Complex.normSq_pos.mpr
    rw [← map_zero w.1.embedding]
    exact fun h => hx (w.1.embedding.injective h)
  rw [hcomplex, mul_one]
  refine Finset.prod_congr rfl fun w _ => ?_
  rw [placeFactor, dif_pos w.2]

end P2mSignNorm

open NumberField NumberField.InfinitePlace in
open scoped Classical in
theorem solution
    (K : Type) [Field K] [NumberField K] {x : K} (hx : x ≠ 0) :
    SignType.sign (Algebra.norm ℚ x) =
      ∏ w : {w : InfinitePlace K // w.IsReal}, SignType.sign (embedding_of_isReal w.2 x) :=
  P2mSignNorm.main K hx

end S_NumberField_InfinitePlace_sign_norm_eq_prod_sign_embedding_of_isReal
end P2MW

-- merged from Theorems/Thm_NumberField_InfinitePlace_sign_norm_eq_prod_sign_embedding_of_isReal.lean
section
set_option autoImplicit false

open NumberField NumberField.InfinitePlace

open scoped Classical in

theorem NumberField.InfinitePlace.sign_norm_eq_prod_sign_embedding_of_isReal
    (K : Type) [Field K] [NumberField K] {x : K} (hx : x ≠ 0) :
    SignType.sign (Algebra.norm ℚ x) =
      ∏ w : {w : InfinitePlace K // w.IsReal}, SignType.sign (embedding_of_isReal w.2 x) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_InfinitePlace_sign_norm_eq_prod_sign_embedding_of_isReal.solution

end
