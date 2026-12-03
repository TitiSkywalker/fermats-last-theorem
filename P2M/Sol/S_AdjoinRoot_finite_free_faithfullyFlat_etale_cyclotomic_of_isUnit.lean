import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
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
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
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
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AdjoinRoot_finite_free_faithfullyFlat_etale_cyclotomic_of_isUnit

set_option autoImplicit false

open Polynomial

universe u

namespace CycEtale29

variable {R : Type u} [CommRing R]

noncomputable def sepPair (f : R[X]) (hf : f.Monic) (hsep : f.Separable) : StandardEtalePair R where
  f := f
  monic_f := hf
  g := 1
  cond := by
    obtain ⟨a, b, hab⟩ := hsep
    exact ⟨b, a, 0, by rw [pow_zero, ← hab]; ring⟩

lemma sepPair_f (f : R[X]) (hf : f.Monic) (hsep : f.Separable) : (sepPair f hf hsep).f = f := rfl
lemma sepPair_g (f : R[X]) (hf : f.Monic) (hsep : f.Separable) : (sepPair f hf hsep).g = 1 := rfl

noncomputable def sepPresentation (f : R[X]) (hf : f.Monic) (hsep : f.Separable) :
    StandardEtalePresentation R (AdjoinRoot f) where
  __ := sepPair f hf hsep
  x := AdjoinRoot.root f
  hasMap := ⟨by rw [sepPair_f, AdjoinRoot.aeval_eq, AdjoinRoot.mk_self],
    by rw [sepPair_g, map_one]; exact isUnit_one⟩
  lift_bijective := by
    set P := sepPair f hf hsep with hP
    have hX : P.HasMap (AdjoinRoot.root f) :=
      ⟨by rw [sepPair_f, AdjoinRoot.aeval_eq, AdjoinRoot.mk_self],
       by rw [sepPair_g, map_one]; exact isUnit_one⟩
    let ψ : AdjoinRoot f →ₐ[R] P.Ring :=
      AdjoinRoot.liftAlgHom f (Algebra.ofId R P.Ring) P.X
        (by have := P.hasMap_X.1; rwa [sepPair_f] at this)
    have h1 : (P.lift _ hX).comp ψ = AlgHom.id R _ := by
      apply AdjoinRoot.algHom_ext
      simp [ψ, StandardEtalePair.lift_X]
    have h2 : ψ.comp (P.lift _ hX) = AlgHom.id R _ := by
      apply StandardEtalePair.hom_ext
      simp [ψ, StandardEtalePair.lift_X]
    exact (AlgEquiv.ofAlgHom (P.lift _ hX) ψ h1 h2).bijective

theorem isStandardEtale_adjoinRoot (f : R[X]) (hf : f.Monic) (hsep : f.Separable) :
    Algebra.IsStandardEtale R (AdjoinRoot f) :=
  ⟨⟨sepPresentation f hf hsep⟩⟩

theorem separable_cyclotomic (m : ℕ) (hm : IsUnit ((m : ℕ) : R)) : (cyclotomic m R).Separable := by
  have h1 : (X ^ m - C ((1 : Rˣ) : R)).Separable := separable_X_pow_sub_C_unit 1 hm
  rw [Units.val_one, C_1] at h1
  exact h1.of_dvd (cyclotomic.dvd_X_pow_sub_one m R)

end CycEtale29

open CycEtale29 in
theorem solution
    (𝒪 : Type u) [CommRing 𝒪] (m : ℕ) (hm : IsUnit ((m : ℕ) : 𝒪)) :
    Module.Finite 𝒪 (AdjoinRoot (cyclotomic m 𝒪)) ∧ Module.Free 𝒪 (AdjoinRoot (cyclotomic m 𝒪)) ∧
      Module.FaithfullyFlat 𝒪 (AdjoinRoot (cyclotomic m 𝒪)) ∧ Algebra.Etale 𝒪 (AdjoinRoot (cyclotomic m 𝒪)) ∧
      (Nontrivial 𝒪 → Module.finrank 𝒪 (AdjoinRoot (cyclotomic m 𝒪)) = Nat.totient m) := by
  classical
  have hmon : (cyclotomic m 𝒪).Monic := cyclotomic.monic m 𝒪
  haveI hfin : Module.Finite 𝒪 (AdjoinRoot (cyclotomic m 𝒪)) := hmon.finite_adjoinRoot
  let B := AdjoinRoot.powerBasis' (R := 𝒪) hmon
  haveI hfree : Module.Free 𝒪 (AdjoinRoot (cyclotomic m 𝒪)) := Module.Free.of_basis B.basis
  haveI : Algebra.IsStandardEtale 𝒪 (AdjoinRoot (cyclotomic m 𝒪)) :=
    isStandardEtale_adjoinRoot _ hmon (separable_cyclotomic m hm)
  have het : Algebra.Etale 𝒪 (AdjoinRoot (cyclotomic m 𝒪)) := inferInstance
  have hdim : ∀ [Nontrivial 𝒪], B.dim = Nat.totient m := fun {_} => by
    rw [AdjoinRoot.powerBasis'_dim, natDegree_cyclotomic]
  have hff : Module.FaithfullyFlat 𝒪 (AdjoinRoot (cyclotomic m 𝒪)) := by
    rcases subsingleton_or_nontrivial 𝒪 with h𝒪 | h𝒪
    · exact ⟨fun I hI => absurd (Subsingleton.elim I ⊤) hI.ne_top⟩
    · have hm0 : m ≠ 0 := by rintro rfl; simp at hm
      have hpos : 0 < B.dim := by rw [hdim]; exact Nat.totient_pos.mpr (Nat.pos_of_ne_zero hm0)
      haveI : Nontrivial (AdjoinRoot (cyclotomic m 𝒪)) :=
        nontrivial_of_ne (B.basis ⟨0, hpos⟩) 0 (B.basis.ne_zero _)
      exact inferInstance
  refine ⟨hfin, hfree, hff, het, fun h𝒪 => ?_⟩
  rw [Module.finrank_eq_card_basis B.basis, Fintype.card_fin, hdim]

end S_AdjoinRoot_finite_free_faithfullyFlat_etale_cyclotomic_of_isUnit
end P2MW

-- merged from Theorems/Thm_AdjoinRoot_finite_free_faithfullyFlat_etale_cyclotomic_of_isUnit.lean
section
set_option autoImplicit false

open Polynomial

universe u

theorem AdjoinRoot.finite_free_faithfullyFlat_etale_cyclotomic_of_isUnit
    (𝒪 : Type u) [CommRing 𝒪] (m : ℕ) (hm : IsUnit ((m : ℕ) : 𝒪)) :
    Module.Finite 𝒪 (AdjoinRoot (cyclotomic m 𝒪)) ∧ Module.Free 𝒪 (AdjoinRoot (cyclotomic m 𝒪)) ∧
      Module.FaithfullyFlat 𝒪 (AdjoinRoot (cyclotomic m 𝒪)) ∧ Algebra.Etale 𝒪 (AdjoinRoot (cyclotomic m 𝒪)) ∧
      (Nontrivial 𝒪 → Module.finrank 𝒪 (AdjoinRoot (cyclotomic m 𝒪)) = Nat.totient m) := by p2m_exact_reverting @_root_.P2MW.S_AdjoinRoot_finite_free_faithfullyFlat_etale_cyclotomic_of_isUnit.solution

end
