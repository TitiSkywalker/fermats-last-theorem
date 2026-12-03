import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.Isocrystal
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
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
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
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

namespace P2MW.S_Module_finrank_eq_mul_of_tensorProduct_linearEquiv_baseChange

set_option autoImplicit false

open TensorProduct

universe u

namespace TorsorRank

theorem isLocalRing_quotient_maximal_pow {R : Type*} [CommRing R] (m : Ideal R) [hm : m.IsMaximal] {n : ℕ}
    (hn : n ≠ 0) : IsLocalRing (R ⧸ m ^ n) := by
  have hsurj : Function.Surjective (Ideal.Quotient.mk (m ^ n)) := Ideal.Quotient.mk_surjective
  have hbot : Ideal.comap (Ideal.Quotient.mk (m ^ n)) ⊥ = m ^ n := by
    rw [← RingHom.ker_eq_comap_bot, Ideal.mk_ker]
  refine IsLocalRing.of_unique_max_ideal ⟨m.map (Ideal.Quotient.mk (m ^ n)), ?_, ?_⟩
  · rcases Ideal.map_eq_top_or_isMaximal_of_surjective _ hsurj hm with h | h
    · exfalso
      have := congrArg (Ideal.comap (Ideal.Quotient.mk (m ^ n))) h
      rw [Ideal.comap_map_of_surjective _ hsurj, hbot, Ideal.comap_top,
        sup_eq_left.mpr (Ideal.pow_le_self hn)] at this
      exact hm.ne_top this
    · exact h
  · intro J hJ
    have hJ' : (J.comap (Ideal.Quotient.mk (m ^ n))).IsMaximal := Ideal.comap_isMaximal_of_surjective _ hsurj
    have hle : m ≤ J.comap (Ideal.Quotient.mk (m ^ n)) := by
      rw [← Ideal.IsPrime.pow_le_iff (I := m) hn]
      intro x hx
      rw [Ideal.mem_comap, Ideal.Quotient.eq_zero_iff_mem.mpr hx]
      exact J.zero_mem
    have heq : J.comap (Ideal.Quotient.mk (m ^ n)) = m := (hm.eq_of_le hJ'.ne_top hle).symm
    rw [← Ideal.map_comap_of_surjective _ hsurj J, heq]

end TorsorRank

open TorsorRank in
theorem solution
    {κ : Type u} [Field κ] {B C D : Type u} [CommRing B] [CommRing C] [Algebra κ B] [Algebra κ C]
    [Algebra B C] [IsScalarTower κ B C] [AddCommGroup D] [Module κ D]
    [Module.Finite κ B] [Module.Finite κ C] [Module.Finite κ D] [Module.FaithfullyFlat B C]
    (e : C ⊗[B] C ≃ₗ[C] C ⊗[κ] D) :
    Module.finrank κ C = Module.finrank κ D * Module.finrank κ B := by
  classical

  rcases subsingleton_or_nontrivial C with hC | hC
  · haveI : Subsingleton B := by
      by_contra h
      haveI : Nontrivial B := not_subsingleton_iff_nontrivial.mp h
      obtain ⟨m, hm⟩ := Ideal.exists_maximal B
      exact Module.FaithfullyFlat.submodule_ne_top (R := B) (M := C) hm (Subsingleton.elim _ _)
    rw [Module.finrank_zero_of_subsingleton, Module.finrank_zero_of_subsingleton (R := κ) (M := B), mul_zero]
  haveI : Module.Finite B C := Module.Finite.of_restrictScalars_finite κ B C

  set d := Module.finrank κ D with hd
  have hrank : ∀ q : PrimeSpectrum C, Module.rankAtStalk (R := B) C (q.comap (algebraMap B C)) = d := by
    intro q
    have h1 := Module.rankAtStalk_tensorProduct_of_isScalarTower (R := B) (M := C) (S := C) C q
    have h2 := Module.rankAtStalk_tensorProduct_of_isScalarTower (R := κ) (M := D) (S := C) C q
    have h3 := congrFun (Module.rankAtStalk_eq_of_equiv e) q
    rw [h1, h2, Module.rankAtStalk_self, Pi.one_apply, one_mul, one_mul,
      Module.rankAtStalk_eq_finrank_of_free (R := κ) (M := D)] at h3
    exact h3
  have hrank' : ∀ p : PrimeSpectrum B, Module.rankAtStalk (R := B) C p = d := fun p => by
    obtain ⟨q, rfl⟩ := PrimeSpectrum.comap_surjective_of_faithfullyFlat (A := B) (B := C) p
    exact hrank q

  haveI : IsArtinianRing B := IsArtinianRing.of_finite κ B
  obtain ⟨n, hn⟩ := IsArtinianRing.isNilpotent_nilradical (R := B)
  have hN : (⊥ : Ideal B) = nilradical B ^ (n + 1) := by
    rw [pow_succ, hn, zero_mul]; rfl
  haveI : Fintype (MaximalSpectrum B) := Fintype.ofFinite _
  let Bi : MaximalSpectrum B → Type u := fun i => B ⧸ i.asIdeal ^ (n + 1)
  let φ : B ≃ₐ[B] ((i : MaximalSpectrum B) → Bi i) :=
    (AlgEquiv.quotientBot B B).symm.trans
      ((Ideal.quotientEquivAlgOfEq B hN).trans (IsArtinianRing.quotNilradicalPowEquivPi B (n + 1)))

  have hBdim : Module.finrank κ B = ∑ i, Module.finrank κ (Bi i) := by
    rw [← Module.finrank_pi_fintype κ]
    exact (φ.toLinearEquiv.restrictScalars κ).finrank_eq

  let ψ : C ≃ₗ[B] ((i : MaximalSpectrum B) → Bi i ⊗[B] C) :=
    (TensorProduct.lid B C).symm ≪≫ₗ TensorProduct.congr φ.toLinearEquiv (LinearEquiv.refl B C) ≪≫ₗ
      TensorProduct.piLeft B C Bi
  have hfac : ∀ i : MaximalSpectrum B, Module.finrank κ (Bi i ⊗[B] C) = Module.finrank κ (Bi i) * d := by
    intro i
    haveI := i.isMaximal
    haveI : IsLocalRing (Bi i) := isLocalRing_quotient_maximal_pow i.asIdeal n.succ_ne_zero
    haveI : Nontrivial (Bi i) := Ideal.Quotient.nontrivial_iff.mpr
      (fun h => i.isMaximal.ne_top (by
        have := Ideal.pow_le_self (I := i.asIdeal) n.succ_ne_zero
        rw [h] at this
        exact top_le_iff.mp this))
    haveI : Module.Free (Bi i) (Bi i ⊗[B] C) := Module.free_of_flat_of_isLocalRing
    have hr : Module.finrank (Bi i) (Bi i ⊗[B] C) = d := by
      have h1 := congrFun (Module.rankAtStalk_eq_finrank_of_free (R := Bi i) (M := Bi i ⊗[B] C))
        ⟨IsLocalRing.maximalIdeal (Bi i), inferInstance⟩
      rw [Module.rankAtStalk_baseChange, hrank'] at h1
      exact_mod_cast h1.symm
    rw [← Module.finrank_mul_finrank κ (Bi i) (Bi i ⊗[B] C), hr]
  haveI : ∀ i : MaximalSpectrum B, Module.Finite κ (Bi i ⊗[B] C) := fun i =>
    Module.Finite.trans (Bi i) (Bi i ⊗[B] C)
  haveI : ∀ i : MaximalSpectrum B, Module.Free κ (Bi i ⊗[B] C) := fun i => Module.Free.of_divisionRing κ _
  have hCdim : Module.finrank κ C = ∑ i, Module.finrank κ (Bi i ⊗[B] C) := by
    rw [← Module.finrank_pi_fintype κ]
    exact (ψ.restrictScalars κ).finrank_eq
  rw [hCdim, hBdim, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [hfac i, mul_comm]

end S_Module_finrank_eq_mul_of_tensorProduct_linearEquiv_baseChange
end P2MW

-- merged from Theorems/Thm_Module_finrank_eq_mul_of_tensorProduct_linearEquiv_baseChange.lean
section
set_option autoImplicit false

open TensorProduct

universe u

theorem Module.finrank_eq_mul_of_tensorProduct_linearEquiv_baseChange
    {κ : Type u} [Field κ] {B C D : Type u} [CommRing B] [CommRing C] [Algebra κ B] [Algebra κ C]
    [Algebra B C] [IsScalarTower κ B C] [AddCommGroup D] [Module κ D]
    [Module.Finite κ B] [Module.Finite κ C] [Module.Finite κ D] [Module.FaithfullyFlat B C]
    (e : C ⊗[B] C ≃ₗ[C] C ⊗[κ] D) :
    Module.finrank κ C = Module.finrank κ D * Module.finrank κ B := by p2m_exact_reverting @_root_.P2MW.S_Module_finrank_eq_mul_of_tensorProduct_linearEquiv_baseChange.solution

end
