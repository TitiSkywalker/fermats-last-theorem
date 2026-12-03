import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Skeleton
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
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CuspFormSubmodule
import Mathlib.NumberTheory.ModularForms.Discriminant
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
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

namespace P2MW.S_IsLocalRing_moduleFinite_quotient_maximalIdeal_pow_of_residueField_map_surjective

set_option autoImplicit false

theorem solution
    {R S : Type*} [CommRing R] [CommRing S] [IsNoetherianRing S]
    [IsLocalRing R] [IsLocalRing S] [Algebra R S] [IsLocalHom (algebraMap R S)]
    (hres : Function.Surjective (IsLocalRing.ResidueField.map (algebraMap R S))) (k : ℕ) :
    Module.Finite R (S ⧸ IsLocalRing.maximalIdeal S ^ k) := by
  classical
  set 𝔪 : Ideal S := IsLocalRing.maximalIdeal S with h𝔪

  have hlift : ∀ a : S, ∃ r : R, a - algebraMap R S r ∈ 𝔪 := fun a => by
    obtain ⟨ρ, hρ⟩ := hres (IsLocalRing.residue S a)
    obtain ⟨r, rfl⟩ := IsLocalRing.residue_surjective ρ
    rw [IsLocalRing.ResidueField.map_residue] at hρ
    exact ⟨r, Ideal.Quotient.eq.mp hρ.symm⟩
  induction k with
  | zero =>
    haveI : Subsingleton (S ⧸ 𝔪 ^ 0) := Ideal.Quotient.subsingleton_iff.mpr (by rw [pow_zero, Ideal.one_eq_top])
    exact Module.Finite.of_surjective (Algebra.linearMap R (S ⧸ 𝔪 ^ 0)) fun q => ⟨0, Subsingleton.elim _ _⟩
  | succ k ih =>
    have hle : 𝔪 ^ (k + 1) ≤ 𝔪 ^ k := Ideal.pow_le_pow_right (Nat.le_succ k)
    let π : (S ⧸ 𝔪 ^ (k + 1)) →ₐ[R] (S ⧸ 𝔪 ^ k) := Ideal.Quotient.factorₐ R hle
    have hπ : ∀ s : S, π (Ideal.Quotient.mk (𝔪 ^ (k + 1)) s) = Ideal.Quotient.mk (𝔪 ^ k) s := fun s => rfl
    rw [Module.finite_def]
    refine Submodule.fg_of_fg_map_of_fg_inf_ker π.toLinearMap ?_ ?_
    · have hsurjπ : Function.Surjective π.toLinearMap := fun q => by
        obtain ⟨s, rfl⟩ := Ideal.Quotient.mk_surjective q
        exact ⟨Ideal.Quotient.mk _ s, hπ s⟩
      rw [Submodule.map_top, LinearMap.range_eq_top.mpr hsurjπ]
      exact Module.finite_def.mp ih
    · rw [top_inf_eq]
      obtain ⟨G, hG⟩ := IsNoetherian.noetherian (𝔪 ^ k)
      have hker : LinearMap.ker π.toLinearMap =
          Submodule.span R ((Ideal.Quotient.mk (𝔪 ^ (k + 1))) '' (G : Set S)) := by
        apply le_antisymm
        · intro q hq
          obtain ⟨s, rfl⟩ := Ideal.Quotient.mk_surjective q
          have hs : s ∈ 𝔪 ^ k := by
            rw [LinearMap.mem_ker] at hq
            change π (Ideal.Quotient.mk (𝔪 ^ (k + 1)) s) = 0 at hq
            rw [hπ] at hq
            exact Ideal.Quotient.eq_zero_iff_mem.mp hq
          clear hq
          rw [← hG] at hs
          induction hs using Submodule.span_induction with
          | mem x hx => exact Submodule.subset_span ⟨x, hx, rfl⟩
          | zero => rw [map_zero]; exact Submodule.zero_mem _
          | add x y _ _ hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
          | smul a x hx ihx =>
            obtain ⟨r, hr⟩ := hlift a
            have hx' : x ∈ 𝔪 ^ k := hG ▸ hx
            have hm : (a - algebraMap R S r) * x ∈ 𝔪 ^ (k + 1) := by
              rw [pow_succ']
              exact Ideal.mul_mem_mul hr hx'
            have hsplit : Ideal.Quotient.mk (𝔪 ^ (k + 1)) (a • x) = r • Ideal.Quotient.mk (𝔪 ^ (k + 1)) x := by
              rw [smul_eq_mul, show a * x = algebraMap R S r * x + (a - algebraMap R S r) * x by ring, map_add,
                Ideal.Quotient.eq_zero_iff_mem.mpr hm, add_zero, map_mul, Algebra.smul_def,
                ← Ideal.Quotient.mk_algebraMap]
            rw [hsplit]
            exact Submodule.smul_mem _ r ihx
        · rw [Submodule.span_le]
          rintro _ ⟨g, hg, rfl⟩
          rw [SetLike.mem_coe, LinearMap.mem_ker]
          change π (Ideal.Quotient.mk (𝔪 ^ (k + 1)) g) = 0
          rw [hπ]
          exact Ideal.Quotient.eq_zero_iff_mem.mpr (hG ▸ Submodule.subset_span hg)
      rw [hker]
      exact Submodule.fg_span ((G.finite_toSet).image _)

end S_IsLocalRing_moduleFinite_quotient_maximalIdeal_pow_of_residueField_map_surjective
end P2MW

-- merged from Theorems/Thm_IsLocalRing_moduleFinite_quotient_maximalIdeal_pow_of_residueField_map_surjective.lean
section
set_option autoImplicit false

theorem IsLocalRing.moduleFinite_quotient_maximalIdeal_pow_of_residueField_map_surjective
    {R S : Type*} [CommRing R] [CommRing S] [IsNoetherianRing S]
    [IsLocalRing R] [IsLocalRing S] [Algebra R S] [IsLocalHom (algebraMap R S)]
    (hres : Function.Surjective (IsLocalRing.ResidueField.map (algebraMap R S))) (k : ℕ) :
    Module.Finite R (S ⧸ IsLocalRing.maximalIdeal S ^ k) := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_moduleFinite_quotient_maximalIdeal_pow_of_residueField_map_surjective.solution

end
