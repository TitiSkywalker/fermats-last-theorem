import Mathlib.Algebra.Category.ModuleCat.ChangeOfRings
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Colimits
import Mathlib.Algebra.Category.ModuleCat.Limits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MulSemiringAction_mem_of_forall_smul_sub_mem_and_exists_forall_smul_sub_mem_of_forall_sup_smul_eq_top

set_option autoImplicit false

open scoped Pointwise

theorem solution
    {B : Type*} [CommRing B] {G : Type*} [Group G] [Finite G] [MulSemiringAction G B]
    (I P : Ideal B) (hIP : I ≤ P) (hI : ∀ (g : G) (b : B), b ∈ I → g • b ∈ I)
    (hmax : ∀ g : G, g • P ≠ P → P ⊔ g • P = ⊤)
    (hinf : ∀ b : B, (∀ g : G, g • b ∈ P) → b ∈ I) :
    (∀ b : B, (∀ g : G, g • b - b ∈ I) → b ∈ P → b ∈ I) ∧
    (∀ s : B, (∀ g : G, g • P = P → g • s - s ∈ P) →
      ∃ r : B, (∀ g : G, g • r - r ∈ I) ∧ r - s ∈ P) := by
  classical
  refine ⟨?_, ?_⟩
  · intro b hb hbP
    apply hinf
    intro g
    have : g • b = (g • b - b) + b := by abel
    rw [this]
    exact P.add_mem (hIP (hb g)) hbP
  · intro s hs

    let ι : Type _ := ↥(Set.range fun g : G => g • P)
    have hch : ∀ Q : ι, ∃ g : G, g • P = Q.1 := fun Q => Q.2
    choose gsel hgsel using hch

    have hall : ∀ b : B, (∀ Q : ι, b ∈ Q.1) → b ∈ I := by
      intro b hb
      apply hinf
      intro h
      rw [← Ideal.mem_inv_pointwise_smul_iff]
      exact hb ⟨h⁻¹ • P, h⁻¹, rfl⟩

    have hcop : Pairwise (Function.onFun IsCoprime fun Q : ι => Q.1) := by
      intro Q Q' hne
      change IsCoprime Q.1 Q'.1
      rw [Ideal.isCoprime_iff_sup_eq, ← hgsel Q, ← hgsel Q']
      have hne' : ((gsel Q)⁻¹ * gsel Q') • P ≠ P := by
        intro h
        apply hne
        apply Subtype.ext
        rw [← hgsel Q, ← hgsel Q']
        calc gsel Q • P = gsel Q • (((gsel Q)⁻¹ * gsel Q') • P) := by rw [h]
          _ = gsel Q' • P := by rw [smul_smul, mul_inv_cancel_left]
      have h1 := hmax _ hne'
      calc gsel Q • P ⊔ gsel Q' • P = gsel Q • (P ⊔ ((gsel Q)⁻¹ * gsel Q') • P) := by
            rw [Ideal.smul_sup, smul_smul, mul_inv_cancel_left]
        _ = ⊤ := by rw [h1, ← Ideal.one_eq_top, smul_one]

    obtain ⟨r, hr⟩ := Ideal.exists_forall_sub_mem_ideal hcop (fun Q : ι => gsel Q • s)
    have key : ∀ (g : G) (Q : ι), g • r - r ∈ Q.1 := by
      intro g Q
      let Q' : ι := ⟨g⁻¹ • Q.1, g⁻¹ * gsel Q, by show (g⁻¹ * gsel Q) • P = g⁻¹ • Q.1; rw [mul_smul, hgsel Q]⟩

      have h1 : g • r - (g * gsel Q') • s ∈ Q.1 := by
        have := Ideal.smul_mem_pointwise_smul g _ _ (hr Q')
        have hQ : g • (Q'.1) = Q.1 := by
          change g • (g⁻¹ • Q.1) = Q.1
          rw [smul_inv_smul]
        rw [hQ, smul_sub, ← mul_smul] at this
        exact this

      have hstab : ((gsel Q)⁻¹ * (g * gsel Q')) • P = P := by
        rw [mul_smul, mul_smul, hgsel Q']
        change (gsel Q)⁻¹ • g • (g⁻¹ • Q.1) = P
        rw [smul_inv_smul, ← hgsel Q, inv_smul_smul]
      have h2 : (g * gsel Q') • s - gsel Q • s ∈ Q.1 := by
        have := Ideal.smul_mem_pointwise_smul (gsel Q) _ _ (hs _ hstab)
        rw [smul_sub, smul_smul, mul_inv_cancel_left, hgsel Q] at this
        exact this
      have h3 := hr Q
      have : g • r - r = (g • r - (g * gsel Q') • s) + ((g * gsel Q') • s - gsel Q • s) - (r - gsel Q • s) := by
        abel
      rw [this]
      exact Q.1.sub_mem (Q.1.add_mem h1 h2) h3
    refine ⟨r, fun g => hall _ (key g), ?_⟩

    let Q₀ : ι := ⟨P, 1, one_smul _ _⟩
    have h1 := hr Q₀
    have h2 : gsel Q₀ • s - s ∈ P := hs _ (hgsel Q₀)
    have : r - s = (r - gsel Q₀ • s) + (gsel Q₀ • s - s) := by abel
    rw [this]
    exact P.add_mem h1 h2

end S_MulSemiringAction_mem_of_forall_smul_sub_mem_and_exists_forall_smul_sub_mem_of_forall_sup_smul_eq_top
end P2MW

-- merged from Theorems/Thm_MulSemiringAction_mem_of_forall_smul_sub_mem_and_exists_forall_smul_sub_mem_of_forall_sup_smul_eq_top.lean
section
set_option autoImplicit false

open scoped Pointwise

theorem MulSemiringAction.mem_of_forall_smul_sub_mem_and_exists_forall_smul_sub_mem_of_forall_sup_smul_eq_top
    {B : Type*} [CommRing B] {G : Type*} [Group G] [Finite G] [MulSemiringAction G B]
    (I P : Ideal B) (hIP : I ≤ P) (hI : ∀ (g : G) (b : B), b ∈ I → g • b ∈ I)
    (hmax : ∀ g : G, g • P ≠ P → P ⊔ g • P = ⊤)
    (hinf : ∀ b : B, (∀ g : G, g • b ∈ P) → b ∈ I) :
    (∀ b : B, (∀ g : G, g • b - b ∈ I) → b ∈ P → b ∈ I) ∧
    (∀ s : B, (∀ g : G, g • P = P → g • s - s ∈ P) →
      ∃ r : B, (∀ g : G, g • r - r ∈ I) ∧ r - s ∈ P) := by p2m_exact_reverting @_root_.P2MW.S_MulSemiringAction_mem_of_forall_smul_sub_mem_and_exists_forall_smul_sub_mem_of_forall_sup_smul_eq_top.solution

end
