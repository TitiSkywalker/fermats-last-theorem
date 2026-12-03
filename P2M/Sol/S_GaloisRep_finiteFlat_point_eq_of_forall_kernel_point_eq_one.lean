import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Morphisms.FiniteType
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
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ModCases
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_FLTPrelim_Ramification
import Definitions.Def_GaloisRep_Flat
import P2M.Util
namespace P2MW.S_GaloisRep_finiteFlat_point_eq_of_forall_kernel_point_eq_one

set_option autoImplicit false

section interface
p2m_open "Coalgebra TensorProduct Coalgebra.TensorProduct WithConv"
variable {R A C : Type*} [CommSemiring R] [Semiring C] [Bialgebra R C] [CommSemiring A] [Algebra R A]

lemma algHom_convOne_apply (c : C) :
    (1 : WithConv (C →ₐ[R] A)) c = algebraMap R A (counit c) :=
  AlgHom.convOne_apply c

lemma algHom_convMul_apply (f g : WithConv (C →ₐ[R] A)) (c : C) :
    (f * g) c = LinearMap.mul' R A (TensorProduct.map f.ofConv.toLinearMap g.ofConv.toLinearMap (comul c)) := by
  change (Algebra.TensorProduct.lmul' R (S := A)) (Algebra.TensorProduct.map f.ofConv g.ofConv (comul c)) = _
  induction (comul (R := R) c) using TensorProduct.induction_on with
  | zero => simp
  | tmul x y => simp
  | add x y hx hy => simp only [map_add, hx, hy]

end interface

section CK
p2m_open "Coalgebra TensorProduct Coalgebra.TensorProduct WithConv"

variable (ℓ : ℕ)

lemma ck_algebraMap_fixed (σ : (AlgebraicClosure ℚ) ≃ₐ[ℚ] (AlgebraicClosure ℚ)) (r : (GaloisRep.ratLocalizedAt ℓ)) : σ (algebraMap (GaloisRep.ratLocalizedAt ℓ) (AlgebraicClosure ℚ) r) = algebraMap (GaloisRep.ratLocalizedAt ℓ) (AlgebraicClosure ℚ) r :=
  σ.commutes (r : ℚ)

variable (H : Type) [CommRing H] [HopfAlgebra (GaloisRep.ratLocalizedAt ℓ) H]

lemma ck_sweedler (f g : WithConv (H →ₐ[(GaloisRep.ratLocalizedAt ℓ)] (AlgebraicClosure ℚ))) {c : H} {ι𝓡 : Type*} (𝓡 : Coalgebra.Repr (GaloisRep.ratLocalizedAt ℓ) c ι𝓡) :
    (f * g) c = ∑ i ∈ 𝓡.index, f (𝓡.left i) * g (𝓡.right i) := by
  rw [algHom_convMul_apply, ← 𝓡.eq, map_sum, map_sum]
  simp only [TensorProduct.map_tmul, LinearMap.mul'_apply, AlgHom.toLinearMap_apply]

lemma ck_fixed_mul (D : Subgroup ((AlgebraicClosure ℚ) ≃ₐ[ℚ] (AlgebraicClosure ℚ))) (f g : WithConv (H →ₐ[(GaloisRep.ratLocalizedAt ℓ)] (AlgebraicClosure ℚ)))
    (hf : ∀ σ : (AlgebraicClosure ℚ) ≃ₐ[ℚ] (AlgebraicClosure ℚ), σ ∈ D → ∀ h : H, σ (f h) = f h)
    (hg : ∀ σ : (AlgebraicClosure ℚ) ≃ₐ[ℚ] (AlgebraicClosure ℚ), σ ∈ D → ∀ h : H, σ (g h) = g h) :
    ∀ σ : (AlgebraicClosure ℚ) ≃ₐ[ℚ] (AlgebraicClosure ℚ), σ ∈ D → ∀ h : H, σ ((f * g) h) = (f * g) h := by
  intro σ hσ c
  rw [ck_sweedler ℓ H f g (Coalgebra.Repr.arbitrary (GaloisRep.ratLocalizedAt ℓ) c), map_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [map_mul, hf σ hσ, hg σ hσ]

lemma ck_fixed_one (D : Subgroup ((AlgebraicClosure ℚ) ≃ₐ[ℚ] (AlgebraicClosure ℚ))) :
    ∀ σ : (AlgebraicClosure ℚ) ≃ₐ[ℚ] (AlgebraicClosure ℚ), σ ∈ D → ∀ h : H, σ ((1 : WithConv (H →ₐ[(GaloisRep.ratLocalizedAt ℓ)] (AlgebraicClosure ℚ))) h) = (1 : WithConv (H →ₐ[(GaloisRep.ratLocalizedAt ℓ)] (AlgebraicClosure ℚ))) h := by
  intro σ _ c
  rw [algHom_convOne_apply]
  exact ck_algebraMap_fixed ℓ σ _

lemma ck_fixed_pow (D : Subgroup ((AlgebraicClosure ℚ) ≃ₐ[ℚ] (AlgebraicClosure ℚ))) (f : WithConv (H →ₐ[(GaloisRep.ratLocalizedAt ℓ)] (AlgebraicClosure ℚ)))
    (hf : ∀ σ : (AlgebraicClosure ℚ) ≃ₐ[ℚ] (AlgebraicClosure ℚ), σ ∈ D → ∀ h : H, σ (f h) = f h) (n : ℕ) :
    ∀ σ : (AlgebraicClosure ℚ) ≃ₐ[ℚ] (AlgebraicClosure ℚ), σ ∈ D → ∀ h : H, σ ((f ^ n) h) = (f ^ n) h := by
  induction n with
  | zero => rw [pow_zero]; exact ck_fixed_one ℓ H D
  | succ n ih => rw [pow_succ]; exact ck_fixed_mul ℓ H D _ _ ih hf

variable (A : ValuationSubring (AlgebraicClosure ℚ))

lemma ck_val_algebraMap_le_one (hA : A.LiesOverPrime ℓ) (r : (GaloisRep.ratLocalizedAt ℓ)) :
    A.valuation (algebraMap (GaloisRep.ratLocalizedAt ℓ) (AlgebraicClosure ℚ) r) ≤ 1 := by
  have hr : (r : ℚ).den.Coprime ℓ := r.2
  have hℓ : A.valuation (ℓ : (AlgebraicClosure ℚ)) < 1 := (A.mem_nonunits_iff).1 hA
  have hnum : A.valuation ((r : ℚ).num : (AlgebraicClosure ℚ)) ≤ 1 := A.valuation_le_one ⟨_, intCast_mem A _⟩
  have hden1 : A.valuation ((r : ℚ).den : (AlgebraicClosure ℚ)) ≤ 1 := A.valuation_le_one ⟨_, natCast_mem A _⟩
  have hden : A.valuation ((r : ℚ).den : (AlgebraicClosure ℚ)) = 1 := by
    refine le_antisymm hden1 (not_lt.1 fun hlt => ?_)
    obtain ⟨u, w, huw⟩ := Nat.isCoprime_iff_coprime.2 hr
    have h1 : (u : (AlgebraicClosure ℚ)) * ((r : ℚ).den : (AlgebraicClosure ℚ)) + (w : (AlgebraicClosure ℚ)) * (ℓ : (AlgebraicClosure ℚ)) = 1 := by exact_mod_cast congrArg (Int.cast : ℤ → (AlgebraicClosure ℚ)) huw
    have hu : A.valuation (u : (AlgebraicClosure ℚ)) ≤ 1 := A.valuation_le_one ⟨_, intCast_mem A _⟩
    have hw : A.valuation (w : (AlgebraicClosure ℚ)) ≤ 1 := A.valuation_le_one ⟨_, intCast_mem A _⟩
    have hx : A.valuation ((u : (AlgebraicClosure ℚ)) * ((r : ℚ).den : (AlgebraicClosure ℚ))) < 1 := by
      rw [map_mul]; exact (mul_le_mul' hu le_rfl).trans_lt (by rwa [one_mul])
    have hy : A.valuation ((w : (AlgebraicClosure ℚ)) * (ℓ : (AlgebraicClosure ℚ))) < 1 := by
      rw [map_mul]; exact (mul_le_mul' hw le_rfl).trans_lt (by rwa [one_mul])
    have := A.valuation.map_add_lt hx hy
    rw [h1, map_one] at this
    exact lt_irrefl _ this
  have e : algebraMap (GaloisRep.ratLocalizedAt ℓ) (AlgebraicClosure ℚ) r = ((r : ℚ) : (AlgebraicClosure ℚ)) := by
    change algebraMap ℚ (AlgebraicClosure ℚ) (r : ℚ) = _
    exact eq_ratCast _ _
  rw [e, Rat.cast_def, map_div₀, hden, div_one]
  exact hnum

variable [Module.Finite (GaloisRep.ratLocalizedAt ℓ) H]

lemma ck_val_apply_le_one (hA : A.LiesOverPrime ℓ) (φ : H →ₐ[(GaloisRep.ratLocalizedAt ℓ)] (AlgebraicClosure ℚ)) (h : H) :
    A.valuation (φ h) ≤ 1 := by
  have hint : IsIntegral (GaloisRep.ratLocalizedAt ℓ) (φ h) := (Algebra.IsIntegral.isIntegral (R := GaloisRep.ratLocalizedAt ℓ) h).map φ
  obtain ⟨p, hp, hp0⟩ := hint
  refine le_of_not_gt fun hlt => ?_
  rw [Polynomial.eval₂_eq_sum_range, Finset.sum_range_succ, hp.coeff_natDegree, map_one, one_mul,
    add_eq_zero_iff_eq_neg] at hp0
  apply_fun A.valuation at hp0
  rw [Valuation.map_neg, Valuation.map_pow] at hp0
  refine ne_of_lt (A.valuation.map_sum_lt ?_ ?_) hp0
  · exact pow_ne_zero _ (ne_of_gt (lt_trans zero_lt_one hlt))
  · intro i hi
    rw [Finset.mem_range] at hi
    rw [map_mul, map_pow]
    calc A.valuation (algebraMap (GaloisRep.ratLocalizedAt ℓ) (AlgebraicClosure ℚ) (p.coeff i)) * A.valuation (φ h) ^ i
        ≤ 1 * A.valuation (φ h) ^ i := mul_le_mul' (ck_val_algebraMap_le_one ℓ A hA _) le_rfl
      _ = A.valuation (φ h) ^ i := one_mul _
      _ < A.valuation (φ h) ^ p.natDegree := pow_lt_pow_right₀ hlt hi

lemma ck_kernel_estimate (hA : A.LiesOverPrime ℓ) (f g g' : WithConv (H →ₐ[(GaloisRep.ratLocalizedAt ℓ)] (AlgebraicClosure ℚ))) (hgg' : g * g' = 1)
    (hfg : ∀ h : H, A.valuation (f h - g h) < 1) (c : H) :
    A.valuation ((f * g') c - algebraMap (GaloisRep.ratLocalizedAt ℓ) (AlgebraicClosure ℚ) (counit c)) < 1 := by
  have e1 : algebraMap (GaloisRep.ratLocalizedAt ℓ) (AlgebraicClosure ℚ) (counit c) = (g * g') c := by rw [hgg', algHom_convOne_apply]
  rw [e1, ck_sweedler ℓ H f g' (Coalgebra.Repr.arbitrary (GaloisRep.ratLocalizedAt ℓ) c),
    ck_sweedler ℓ H g g' (Coalgebra.Repr.arbitrary (GaloisRep.ratLocalizedAt ℓ) c), ← Finset.sum_sub_distrib]
  refine A.valuation.map_sum_lt one_ne_zero fun i _ => ?_
  rw [← sub_mul, map_mul]
  calc A.valuation (f _ - g _) * A.valuation (g' _)
      ≤ A.valuation (f _ - g _) * 1 := mul_le_mul' le_rfl (ck_val_apply_le_one ℓ H A hA g'.ofConv _)
    _ < 1 := by rw [mul_one]; exact hfg _

end CK

theorem solution
    (ℓ : ℕ) [Fact ℓ.Prime] (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime ℓ)
    (H : Type) [CommRing H] [HopfAlgebra (GaloisRep.ratLocalizedAt ℓ) H]
    [Module.Finite (GaloisRep.ratLocalizedAt ℓ) H] [Module.Flat (GaloisRep.ratLocalizedAt ℓ) H] [Coalgebra.IsCocomm (GaloisRep.ratLocalizedAt ℓ) H]
    (k : ℕ) (hord : ∀ f : WithConv (H →ₐ[GaloisRep.ratLocalizedAt ℓ] AlgebraicClosure ℚ), f ^ ℓ ^ k = 1)
    (hker : ∀ φ : WithConv (H →ₐ[GaloisRep.ratLocalizedAt ℓ] AlgebraicClosure ℚ), (∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ, σ ∈ A.decompositionSubgroup ℚ → ∀ h : H, σ (φ h) = φ h) → (∀ h : H, A.valuation (φ h - algebraMap (GaloisRep.ratLocalizedAt ℓ) (AlgebraicClosure ℚ) (Coalgebra.counit h)) < 1) → φ ^ ℓ ^ k = 1 → φ = 1)
    (f g : WithConv (H →ₐ[GaloisRep.ratLocalizedAt ℓ] AlgebraicClosure ℚ)) (hf : (∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ, σ ∈ A.decompositionSubgroup ℚ → ∀ h : H, σ (f h) = f h)) (hg : (∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ, σ ∈ A.decompositionSubgroup ℚ → ∀ h : H, σ (g h) = g h))
    (hfg : ∀ h : H, A.valuation (f h - g h) < 1) :
    f = g := by

  obtain ⟨m, hm⟩ : ∃ m, ℓ ^ k = m + 1 :=
    Nat.exists_eq_add_one_of_ne_zero (pow_ne_zero k (Fact.out : ℓ.Prime).ne_zero)
  set g' : WithConv (H →ₐ[GaloisRep.ratLocalizedAt ℓ] AlgebraicClosure ℚ) := g ^ m with hg'
  have hgg' : g * g' = 1 := by rw [hg', ← pow_succ', ← hm]; exact hord g
  have hg'g : g' * g = 1 := by rw [hg', ← pow_succ, ← hm]; exact hord g

  have hφ : f * g' = 1 :=
    hker (f * g')
      (ck_fixed_mul ℓ H _ f g' hf (ck_fixed_pow ℓ H _ g hg m))
      (ck_kernel_estimate ℓ H A hA f g g' hgg' hfg)
      (hord _)
  calc f = f * (g' * g) := by rw [hg'g, mul_one]
    _ = (f * g') * g := (mul_assoc _ _ _).symm
    _ = g := by rw [hφ, one_mul]
