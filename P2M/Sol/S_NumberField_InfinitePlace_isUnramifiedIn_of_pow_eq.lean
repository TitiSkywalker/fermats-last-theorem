import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.Completion.InfinitePlace
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.InfinitePlace.Ramification
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_NumberField_InfinitePlace_isUnramifiedIn_of_pow_eq

set_option autoImplicit false

theorem solution
    (E M : Type*) [Field E] [NumberField E] [Field M] [NumberField M] [Algebra E M]
    {p : ℕ} (hp : p.Prime) (hζ : (primitiveRoots p E).Nonempty) (u : E) (α : M) (hα : α ^ p = algebraMap E M u)
    (hgen : IntermediateField.adjoin E {α} = ⊤)
    (w : NumberField.InfinitePlace E)
    (hb : w.IsReal → ∃ b : w.Completion, algebraMap E w.Completion u = b ^ p) :
    w.IsUnramifiedIn M := by
  classical
  intro w' hw'
  rw [NumberField.InfinitePlace.isUnramified_iff]
  by_cases hwc : w.IsComplex
  · right
    rw [hw']
    exact hwc
  left
  have hw : w.IsReal := NumberField.InfinitePlace.not_isComplex_iff_isReal.mp hwc

  obtain ⟨ζ, hζ⟩ := hζ
  have hprim : IsPrimitiveRoot ζ p := (mem_primitiveRoots hp.pos).mp hζ
  have hp2 : p = 2 := by
    by_contra hne
    have hlt : 2 < p := lt_of_le_of_ne hp.two_le (Ne.symm hne)
    have h0 := NumberField.InfinitePlace.IsPrimitiveRoot.nrRealPlaces_eq_zero_of_two_lt hlt hprim
    have hpos : 0 < NumberField.InfinitePlace.nrRealPlaces E := Fintype.card_pos_iff.mpr ⟨⟨w, hw⟩⟩
    omega
  subst hp2
  obtain ⟨b, hb⟩ := hb hw

  set φ : M →+* ℂ := w'.embedding with hφ
  set ψ : E →+* ℂ := φ.comp (algebraMap E M) with hψ
  have hψw : NumberField.InfinitePlace.mk ψ = NumberField.InfinitePlace.mk w.embedding := by
    rw [NumberField.InfinitePlace.mk_embedding, hψ, ← NumberField.InfinitePlace.comap_mk, hφ,
      NumberField.InfinitePlace.mk_embedding, hw']
  have hwr : NumberField.ComplexEmbedding.IsReal w.embedding := NumberField.InfinitePlace.isReal_iff.mp hw
  have hcases := NumberField.InfinitePlace.mk_eq_iff.mp hψw
  have hψreal : NumberField.ComplexEmbedding.IsReal ψ := by
    rcases hcases with h | h
    · rw [h]; exact hwr
    · rw [← NumberField.ComplexEmbedding.isReal_conjugate_iff, h]; exact hwr

  have hwu : ∃ r : ℝ, w.embedding u = (r : ℂ) ^ 2 := by
    have h1 : NumberField.InfinitePlace.Completion.extensionEmbedding w (algebraMap E w.Completion u)
        = (NumberField.InfinitePlace.Completion.extensionEmbedding w b) ^ 2 := by
      rw [hb, map_pow]
    rw [show algebraMap E w.Completion u = (((WithAbs.equiv w.1).symm u : WithAbs w.1) : w.Completion) from rfl,
      NumberField.InfinitePlace.Completion.extensionEmbedding_coe] at h1
    simp only [RingEquiv.apply_symm_apply] at h1
    refine ⟨NumberField.InfinitePlace.Completion.extensionEmbeddingOfIsReal hw b, ?_⟩
    rw [h1, NumberField.InfinitePlace.Completion.extensionEmbeddingOfIsReal_apply]
  obtain ⟨r, hr⟩ := hwu
  have hψu : ψ u = (r : ℂ) ^ 2 := by
    rcases hcases with h | h
    · rw [h, hr]
    · have h2 : starRingEnd ℂ (ψ u) = (r : ℂ) ^ 2 := by
        rw [← NumberField.ComplexEmbedding.conjugate_coe_eq, h, hr]
      have h3 := congrArg (starRingEnd ℂ) h2
      rwa [Complex.conj_conj, map_pow, Complex.conj_ofReal] at h3

  have hφα : starRingEnd ℂ (φ α) = φ α := by
    have hsq : (φ α) ^ 2 = (r : ℂ) ^ 2 := by rw [← map_pow, hα, ← hψu]; rfl
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp hsq with h | h
    · rw [h, Complex.conj_ofReal]
    · rw [h, map_neg, Complex.conj_ofReal]

  letI : Algebra E ℂ := ψ.toAlgebra
  let φ₁ : M →ₐ[E] ℂ := { φ with commutes' := fun e => rfl }
  let φ₂ : M →ₐ[E] ℂ :=
    { (starRingEnd ℂ).comp φ with
      commutes' := fun e => by
        show starRingEnd ℂ (ψ e) = ψ e
        exact RingHom.congr_fun hψreal e }
  have halg : IsAlgebraic E α := Algebra.IsAlgebraic.isAlgebraic α
  have hadj : Algebra.adjoin E {α} = ⊤ := by
    rw [← IntermediateField.adjoin_simple_toSubalgebra_of_isAlgebraic halg, hgen]
    rfl
  have heq : φ₂ = φ₁ :=
    AlgHom.ext_of_adjoin_eq_top hadj fun x hx => by
      rw [Set.mem_singleton_iff] at hx
      subst hx
      exact hφα

  rw [NumberField.InfinitePlace.isReal_iff]
  show NumberField.ComplexEmbedding.IsReal φ
  ext x
  exact AlgHom.congr_fun heq x

end S_NumberField_InfinitePlace_isUnramifiedIn_of_pow_eq
end P2MW

-- merged from Theorems/Thm_NumberField_InfinitePlace_isUnramifiedIn_of_pow_eq.lean
section
set_option autoImplicit false
theorem NumberField.InfinitePlace.isUnramifiedIn_of_pow_eq
    (E M : Type*) [Field E] [NumberField E] [Field M] [NumberField M] [Algebra E M]
    {p : ℕ} (hp : p.Prime) (hζ : (primitiveRoots p E).Nonempty) (u : E) (α : M) (hα : α ^ p = algebraMap E M u)
    (hgen : IntermediateField.adjoin E {α} = ⊤)
    (w : NumberField.InfinitePlace E)
    (hb : w.IsReal → ∃ b : w.Completion, algebraMap E w.Completion u = b ^ p) :
    w.IsUnramifiedIn M := by p2m_exact_reverting @_root_.P2MW.S_NumberField_InfinitePlace_isUnramifiedIn_of_pow_eq.solution

end
