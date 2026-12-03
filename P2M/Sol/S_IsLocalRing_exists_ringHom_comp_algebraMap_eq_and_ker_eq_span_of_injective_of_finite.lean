import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_exists_ringHom_comp_algebraMap_eq_and_ker_eq_span_of_injective_of_finite

set_option autoImplicit false

open IsLocalRing

theorem solution
    {A S : Type*} [CommRing A] [IsLocalRing A] [CommRing S] [Algebra A S] (t : S)
    [Module.Finite A (S ⧸ Ideal.span ({t} : Set S))]
    (hinj : Function.Injective (algebraMap A (S ⧸ Ideal.span ({t} : Set S))))
    (hfib : ∀ s : S, ∃ a : A,
      s - algebraMap A S a ∈ Ideal.span ({t} : Set S) ⊔ (maximalIdeal A).map (algebraMap A S)) :
    ∃ χ : S →+* A, (∀ a : A, χ (algebraMap A S a) = a) ∧ RingHom.ker χ = Ideal.span ({t} : Set S) := by
  classical
  set I : Ideal S := Ideal.span ({t} : Set S) with hI
  set π : S →+* S ⧸ I := Ideal.Quotient.mk I with hπ
  have hφ : ∀ a : A, algebraMap A (S ⧸ I) a = π (algebraMap A S a) := fun a => rfl

  have hsurj : Function.Surjective (algebraMap A (S ⧸ I)) := by
    let N : Submodule A (S ⧸ I) := LinearMap.range (Algebra.linearMap A (S ⧸ I))
    have htop : (⊤ : Submodule A (S ⧸ I)) ≤ N ⊔ (maximalIdeal A) • (⊤ : Submodule A (S ⧸ I)) := by
      rintro m -
      obtain ⟨s, rfl⟩ := Ideal.Quotient.mk_surjective m
      obtain ⟨a, ha⟩ := hfib s
      have h1 : π (s - algebraMap A S a) ∈ (maximalIdeal A).map (algebraMap A (S ⧸ I)) := by
        obtain ⟨u, hu, v, hv, huv⟩ := Submodule.mem_sup.mp ha
        rw [← huv, map_add, (Ideal.Quotient.eq_zero_iff_mem).mpr hu, zero_add]
        have : (maximalIdeal A).map (algebraMap A (S ⧸ I)) = ((maximalIdeal A).map (algebraMap A S)).map π := by
          rw [Ideal.map_map]; rfl
        rw [this]
        exact Ideal.mem_map_of_mem _ hv
      rw [← Submodule.restrictScalars_mem A, ← Ideal.smul_top_eq_map] at h1
      have h2 : π s = algebraMap A (S ⧸ I) a + π (s - algebraMap A S a) := by
        rw [hφ, ← map_add, add_sub_cancel]
      rw [h2]
      exact Submodule.add_mem_sup ⟨a, rfl⟩ h1
    have hN : (⊤ : Submodule A (S ⧸ I)) ≤ N :=
      Submodule.le_of_le_smul_of_le_jacobson_bot Module.Finite.fg_top
        (by rw [IsLocalRing.jacobson_eq_maximalIdeal ⊥ bot_ne_top]) htop
    intro m
    obtain ⟨a, ha⟩ := hN (Submodule.mem_top : m ∈ ⊤)
    exact ⟨a, ha⟩
  let e : A ≃+* S ⧸ I := RingEquiv.ofBijective (algebraMap A (S ⧸ I)) ⟨hinj, hsurj⟩
  refine ⟨e.symm.toRingHom.comp π, fun a => ?_, ?_⟩
  · show e.symm (π (algebraMap A S a)) = a
    rw [← hφ]
    exact e.symm_apply_apply a
  · ext x
    simp only [RingHom.mem_ker, RingHom.coe_comp, Function.comp_apply, RingEquiv.toRingHom_eq_coe,
      RingEquiv.coe_toRingHom, map_eq_zero_iff _ e.symm.injective]
    exact Ideal.Quotient.eq_zero_iff_mem

end S_IsLocalRing_exists_ringHom_comp_algebraMap_eq_and_ker_eq_span_of_injective_of_finite
end P2MW

-- merged from Theorems/Thm_IsLocalRing_exists_ringHom_comp_algebraMap_eq_and_ker_eq_span_of_injective_of_finite.lean
section
set_option autoImplicit false

open IsLocalRing

theorem IsLocalRing.exists_ringHom_comp_algebraMap_eq_and_ker_eq_span_of_injective_of_finite
    {A S : Type*} [CommRing A] [IsLocalRing A] [CommRing S] [Algebra A S] (t : S)
    [Module.Finite A (S ⧸ Ideal.span ({t} : Set S))]
    (hinj : Function.Injective (algebraMap A (S ⧸ Ideal.span ({t} : Set S))))
    (hfib : ∀ s : S, ∃ a : A,
      s - algebraMap A S a ∈ Ideal.span ({t} : Set S) ⊔ (maximalIdeal A).map (algebraMap A S)) :
    ∃ χ : S →+* A, (∀ a : A, χ (algebraMap A S a) = a) ∧ RingHom.ker χ = Ideal.span ({t} : Set S) := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_exists_ringHom_comp_algebraMap_eq_and_ker_eq_span_of_injective_of_finite.solution

end
