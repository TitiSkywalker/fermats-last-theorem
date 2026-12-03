import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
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
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_formallyUnramified_iff_traceForm_nondegenerate_of_finite

set_option autoImplicit false

universe u

namespace TraceFormCrit

theorem nondeg_iff {R S : Type*} [CommRing R] [CommRing S] [Algebra R S] :
    (Algebra.traceForm R S).Nondegenerate ↔
      ∀ x : S, (∀ y, Algebra.trace R S (x * y) = 0) → x = 0 := by
  constructor
  · intro h x hx
    exact h.1 x (fun y => by rw [Algebra.traceForm_apply]; exact hx y)
  · intro h
    refine ⟨fun x hx => h x fun y => ?_, fun y hy => h y fun x => ?_⟩
    · have := hx y
      rwa [Algebra.traceForm_apply] at this
    · have := hy x
      rwa [Algebra.traceForm_apply, mul_comm] at this

theorem nondeg_of_algEquiv {R B C : Type*} [CommRing R] [CommRing B] [CommRing C]
    [Algebra R B] [Algebra R C] (e : B ≃ₐ[R] C) (h : (Algebra.traceForm R C).Nondegenerate) :
    (Algebra.traceForm R B).Nondegenerate := by
  rw [nondeg_iff] at h ⊢
  intro x hx
  have hex : e x = 0 := h (e x) fun z => by
    obtain ⟨y, rfl⟩ := e.surjective z
    rw [← map_mul, Algebra.trace_eq_of_algEquiv]
    exact hx y
  exact (map_eq_zero_iff e e.injective).mp hex

theorem nondeg_iff_of_algEquiv {R B C : Type*} [CommRing R] [CommRing B] [CommRing C]
    [Algebra R B] [Algebra R C] (e : B ≃ₐ[R] C) :
    (Algebra.traceForm R B).Nondegenerate ↔ (Algebra.traceForm R C).Nondegenerate :=
  ⟨nondeg_of_algEquiv e.symm, nondeg_of_algEquiv e⟩

theorem trace_pi_apply {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι]
    {A : ι → Type*} [∀ i, CommRing (A i)] [∀ i, Algebra R (A i)]
    [∀ i, Module.Free R (A i)] [∀ i, Module.Finite R (A i)] (x : ∀ i, A i) :
    Algebra.trace R (∀ i, A i) x = ∑ i, Algebra.trace R (A i) (x i) := by
  classical
  let b := fun i => Module.Free.chooseBasis R (A i)
  rw [Algebra.trace_eq_matrix_trace (Pi.basis b) x, Matrix.trace]
  simp only [Matrix.diag_apply, Algebra.leftMulMatrix_eq_repr_mul, Pi.basis_repr, Pi.basis_apply,
    Pi.mul_apply]
  rw [← Finset.univ_sigma_univ, Finset.sum_sigma]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Algebra.trace_eq_matrix_trace (b i) (x i), Matrix.trace]
  refine Finset.sum_congr rfl fun k _ => ?_
  simp only [Matrix.diag_apply, Algebra.leftMulMatrix_eq_repr_mul]
  rw [Pi.single_eq_same]

theorem nondeg_pi_iff {K : Type*} [Field K] {ι : Type*} [Fintype ι] [DecidableEq ι]
    {A : ι → Type*} [∀ i, CommRing (A i)] [∀ i, Algebra K (A i)] [∀ i, Module.Finite K (A i)] :
    (Algebra.traceForm K (∀ i, A i)).Nondegenerate ↔
      ∀ i, (Algebra.traceForm K (A i)).Nondegenerate := by
  simp only [nondeg_iff]
  constructor
  · intro h i x hx
    have key := h (Pi.single i x) fun y => by
      rw [trace_pi_apply]
      refine Finset.sum_eq_zero fun j _ => ?_
      by_cases hj : j = i
      · subst hj
        rw [Pi.mul_apply, Pi.single_eq_same]
        exact hx (y j)
      · rw [Pi.mul_apply, Pi.single_eq_of_ne hj, zero_mul, map_zero]
    have := congrFun key i
    rwa [Pi.single_eq_same] at this
  · intro h x hx
    funext i
    refine h i (x i) fun y => ?_
    have key := hx (Pi.single i y)
    rw [trace_pi_apply, Finset.sum_eq_single i] at key
    · rwa [Pi.mul_apply, Pi.single_eq_same] at key
    · intro j _ hj
      rw [Pi.mul_apply, Pi.single_eq_of_ne hj, mul_zero, map_zero]
    · intro hi
      exact absurd (Finset.mem_univ i) hi

theorem nondeg_iff_isSeparable (K L : Type*) [Field K] [Field L] [Algebra K L]
    [FiniteDimensional K L] :
    (Algebra.traceForm K L).Nondegenerate ↔ Algebra.IsSeparable K L := by
  constructor
  · intro h
    by_contra hs
    have h0 := Algebra.trace_eq_zero_of_not_isSeparable hs
    rw [nondeg_iff] at h
    exact one_ne_zero (h 1 fun y => by rw [h0, LinearMap.zero_apply])
  · intro _
    exact traceForm_nondegenerate K L

theorem main_of_isReduced (K : Type u) [Field K] (B : Type u) [CommRing B] [Algebra K B]
    [Module.Finite K B] [IsReduced B] :
    Algebra.FormallyUnramified K B ↔ (Algebra.traceForm K B).Nondegenerate := by
  classical
  haveI : IsArtinianRing B := IsArtinianRing.of_finite K B
  letI : ∀ I : MaximalSpectrum B, Field (B ⧸ I.asIdeal) := fun I => Ideal.Quotient.field I.asIdeal
  haveI : ∀ I : MaximalSpectrum B, Module.Finite K (B ⧸ I.asIdeal) := fun I =>
    Module.Finite.of_surjective (Ideal.Quotient.mkₐ K I.asIdeal).toLinearMap
      (Ideal.Quotient.mkₐ_surjective K I.asIdeal)
  haveI : Fintype (MaximalSpectrum B) := Fintype.ofFinite _
  let e : B ≃ₐ[K] ∀ I : MaximalSpectrum B, B ⧸ I.asIdeal :=
    (IsArtinianRing.equivPi B).restrictScalars K
  have h1 : Algebra.FormallyUnramified K B ↔
      Algebra.FormallyUnramified K (∀ I : MaximalSpectrum B, B ⧸ I.asIdeal) :=
    ⟨fun _ => Algebra.FormallyUnramified.of_equiv e,
     fun _ => Algebra.FormallyUnramified.of_equiv e.symm⟩
  rw [h1, Algebra.FormallyUnramified.pi_iff, nondeg_iff_of_algEquiv e, nondeg_pi_iff]
  refine forall_congr' fun I => ?_
  rw [Algebra.FormallyUnramified.iff_isSeparable K (B ⧸ I.asIdeal), nondeg_iff_isSeparable]

theorem isReduced_of_nondeg (K B : Type*) [Field K] [CommRing B] [Algebra K B]
    (h : (Algebra.traceForm K B).Nondegenerate) : IsReduced B := by
  refine ⟨fun x hx => (nondeg_iff.mp h) x fun y => ?_⟩
  exact (Algebra.isNilpotent_trace_of_isNilpotent
    (Commute.isNilpotent_mul_right (Commute.all x y) hx)).eq_zero

end TraceFormCrit

open TraceFormCrit in
theorem solution
    (K : Type u) [Field K] (B : Type u) [CommRing B] [Algebra K B] [Module.Finite K B] :
    Algebra.FormallyUnramified K B ↔ (Algebra.traceForm K B).Nondegenerate := by
  constructor
  · intro h
    haveI : IsReduced B := Algebra.FormallyUnramified.isReduced_of_field K B
    exact (main_of_isReduced K B).mp h
  · intro h
    haveI : IsReduced B := isReduced_of_nondeg K B h
    exact (main_of_isReduced K B).mpr h

end S_Algebra_formallyUnramified_iff_traceForm_nondegenerate_of_finite
end P2MW

-- merged from Theorems/Thm_Algebra_formallyUnramified_iff_traceForm_nondegenerate_of_finite.lean
section
set_option autoImplicit false

universe u

theorem Algebra.formallyUnramified_iff_traceForm_nondegenerate_of_finite
    (K : Type u) [Field K] (B : Type u) [CommRing B] [Algebra K B] [Module.Finite K B] :
    Algebra.FormallyUnramified K B ↔ (Algebra.traceForm K B).Nondegenerate := by p2m_exact_reverting @_root_.P2MW.S_Algebra_formallyUnramified_iff_traceForm_nondegenerate_of_finite.solution

end
