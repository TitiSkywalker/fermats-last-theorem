import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.AffineScheme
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.DedekindDomain.Instances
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.GammaSpecAdjunction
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Limits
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.DedekindDomain.PID
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Finite
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Sheaves.CommRingCat
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_CerednikDrinfeld_exists_torsionFree_surjective_comp_eq_forall_isUnit

set_option autoImplicit false

theorem solution
    (p : ℕ) {S B : Type} [CommRing S] [CommRing B]
    (q : S →+* B) (hq : Function.Surjective q) (hS : ∀ s : S, (p : S) * s = 0 → s = 0) :
    ∃ (S' : Type) (_ : CommRing S') (ι : S →+* S') (q' : S' →+* B),
      (∀ s : S', (p : S') * s = 0 → s = 0) ∧ Function.Surjective q' ∧ q'.comp ι = q ∧
      ∀ s : S', IsUnit (q' s) → IsUnit s := by
  classical
  let M : Submonoid S := (IsUnit.submonoid B).comap q
  have hM : ∀ m : M, IsUnit (q (m : S)) := fun m => m.2
  let L : Type := Localization M
  let q' : L →+* B := IsLocalization.lift (M := M) (S := L) hM
  refine ⟨L, inferInstance, algebraMap S L, q', ?_, ?_, ?_, ?_⟩
  ·
    intro x hx
    obtain ⟨⟨s, m⟩, rfl⟩ := IsLocalization.mk'_surjective M x
    dsimp only at *
    have h1 : (p : L) * IsLocalization.mk' L s m = IsLocalization.mk' L ((p : S) * s) m := by
      rw [IsLocalization.mk'_eq_mul_mk'_one, IsLocalization.mk'_eq_mul_mk'_one (x := (p : S) * s),
        map_mul, map_natCast, mul_assoc]
    rw [h1, IsLocalization.mk'_eq_zero_iff] at hx
    obtain ⟨c, hc⟩ := hx
    rw [IsLocalization.mk'_eq_zero_iff]
    refine ⟨c, hS _ ?_⟩
    rw [← hc]; ring
  ·
    intro b
    obtain ⟨s, rfl⟩ := hq b
    exact ⟨algebraMap S L s, IsLocalization.lift_eq hM s⟩
  ·
    exact RingHom.ext fun s => IsLocalization.lift_eq hM s
  ·
    intro x hx
    obtain ⟨⟨s, m⟩, rfl⟩ := IsLocalization.mk'_surjective M x
    dsimp only at *
    have hspec : q s = q (m : S) * q' (IsLocalization.mk' L s m) :=
      (IsLocalization.lift_mk'_spec (M := M) (S := L) hM s _ m).mp rfl
    have hs : IsUnit (q s) := by rw [hspec]; exact (hM m).mul hx
    have hsM : s ∈ M := hs
    rw [IsLocalization.mk'_eq_mul_mk'_one]
    refine (IsLocalization.map_units L (⟨s, hsM⟩ : M)).mul ?_
    refine IsUnit.of_mul_eq_one (algebraMap S L (m : S)) ?_
    rw [IsLocalization.mk'_spec, map_one]

end S_CerednikDrinfeld_exists_torsionFree_surjective_comp_eq_forall_isUnit
end P2MW

-- merged from Theorems/Thm_CerednikDrinfeld_exists_torsionFree_surjective_comp_eq_forall_isUnit.lean
section
set_option autoImplicit false

theorem CerednikDrinfeld.exists_torsionFree_surjective_comp_eq_forall_isUnit
    (p : ℕ) {S B : Type} [CommRing S] [CommRing B]
    (q : S →+* B) (hq : Function.Surjective q) (hS : ∀ s : S, (p : S) * s = 0 → s = 0) :
    ∃ (S' : Type) (_ : CommRing S') (ι : S →+* S') (q' : S' →+* B),
      (∀ s : S', (p : S') * s = 0 → s = 0) ∧ Function.Surjective q' ∧ q'.comp ι = q ∧
      ∀ s : S', IsUnit (q' s) → IsUnit s := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_exists_torsionFree_surjective_comp_eq_forall_isUnit.solution

end
