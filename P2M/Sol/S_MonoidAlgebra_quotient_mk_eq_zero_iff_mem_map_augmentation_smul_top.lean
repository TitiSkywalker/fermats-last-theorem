import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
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
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.Coalgebra.MonoidAlgebra
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MonoidAlgebra_quotient_mk_eq_zero_iff_mem_map_augmentation_smul_top

set_option autoImplicit false

theorem solution
    {𝒪 A : Type} [CommRing 𝒪] [CommRing A] [Algebra 𝒪 A] {G : Type} [CommGroup G] [Fintype G]
    (ι : MonoidAlgebra 𝒪 G →ₐ[𝒪] A) (Mn : Type) [AddCommGroup Mn] [Module A Mn]
    [Module (MonoidAlgebra 𝒪 G) Mn] [Module 𝒪 Mn] [IsScalarTower 𝒪 (MonoidAlgebra 𝒪 G) Mn]
    (hι : ∀ (c : MonoidAlgebra 𝒪 G) (x : Mn), c • x = ι c • x) (x : Mn) :
    (Submodule.Quotient.mk x :
        Mn ⧸ (RingHom.ker (Bialgebra.counitAlgHom 𝒪 (MonoidAlgebra 𝒪 G)) •
          (⊤ : Submodule (MonoidAlgebra 𝒪 G) Mn))) = 0 ↔
      x ∈ (Ideal.map ι (RingHom.ker (Bialgebra.counitAlgHom 𝒪 (MonoidAlgebra 𝒪 G)))) • (⊤ : Submodule A Mn) := by

  rw [Submodule.Quotient.mk_eq_zero]
  constructor
  · intro hx
    refine Submodule.smul_induction_on hx ?_ ?_
    · intro c hc m _
      rw [hι]
      exact Submodule.smul_mem_smul (Ideal.mem_map_of_mem ι hc) Submodule.mem_top
    · intro a b ha hb
      exact Submodule.add_mem _ ha hb
  · intro hx
    have key : ∀ a ∈ Ideal.map ι (RingHom.ker (Bialgebra.counitAlgHom 𝒪 (MonoidAlgebra 𝒪 G))), ∀ m : Mn,
        a • m ∈ (RingHom.ker (Bialgebra.counitAlgHom 𝒪 (MonoidAlgebra 𝒪 G)) •
          (⊤ : Submodule (MonoidAlgebra 𝒪 G) Mn)) := by
      intro a ha
      rw [Ideal.map] at ha
      refine Submodule.span_induction
        (p := fun a _ => ∀ m : Mn, a • m ∈ (RingHom.ker (Bialgebra.counitAlgHom 𝒪 (MonoidAlgebra 𝒪 G)) •
          (⊤ : Submodule (MonoidAlgebra 𝒪 G) Mn))) ?_ ?_ ?_ ?_ ha
      · rintro _ ⟨c, hc, rfl⟩ m
        rw [← hι]
        exact Submodule.smul_mem_smul hc Submodule.mem_top
      · intro m
        rw [zero_smul]
        exact Submodule.zero_mem _
      · intro a b _ _ ha hb m
        rw [add_smul]
        exact Submodule.add_mem _ (ha m) (hb m)
      · intro s b _ hb m
        rw [smul_eq_mul, mul_comm, mul_smul]
        exact hb (s • m)
    refine Submodule.smul_induction_on hx ?_ ?_
    · intro a ha m _
      exact key a ha m
    · intro a b ha hb
      exact Submodule.add_mem _ ha hb

end S_MonoidAlgebra_quotient_mk_eq_zero_iff_mem_map_augmentation_smul_top
end P2MW

-- merged from Theorems/Thm_MonoidAlgebra_quotient_mk_eq_zero_iff_mem_map_augmentation_smul_top.lean
section
set_option autoImplicit false
theorem MonoidAlgebra.quotient_mk_eq_zero_iff_mem_map_augmentation_smul_top
    {𝒪 A : Type} [CommRing 𝒪] [CommRing A] [Algebra 𝒪 A] {G : Type} [CommGroup G] [Fintype G]
    (ι : MonoidAlgebra 𝒪 G →ₐ[𝒪] A) (Mn : Type) [AddCommGroup Mn] [Module A Mn]
    [Module (MonoidAlgebra 𝒪 G) Mn] [Module 𝒪 Mn] [IsScalarTower 𝒪 (MonoidAlgebra 𝒪 G) Mn]
    (hι : ∀ (c : MonoidAlgebra 𝒪 G) (x : Mn), c • x = ι c • x) (x : Mn) :
    (Submodule.Quotient.mk x :
        Mn ⧸ (RingHom.ker (Bialgebra.counitAlgHom 𝒪 (MonoidAlgebra 𝒪 G)) •
          (⊤ : Submodule (MonoidAlgebra 𝒪 G) Mn))) = 0 ↔
      x ∈ (Ideal.map ι (RingHom.ker (Bialgebra.counitAlgHom 𝒪 (MonoidAlgebra 𝒪 G)))) • (⊤ : Submodule A Mn) := by p2m_exact_reverting @_root_.P2MW.S_MonoidAlgebra_quotient_mk_eq_zero_iff_mem_map_augmentation_smul_top.solution

end
