import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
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
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.IntegralClosure.GoingDown
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.Tactic.ENatToNat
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.IntegralClosure.Algebra.Ideal
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.SetTheory.Ordinal.Rank
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationRing_exists_algHom_lift_residue_of_finite_flat
open IsLocalRing Polynomial

private theorem monic_splits_of_isAlgClosed_frac {R : Type*} [CommRing R] [IsDomain R]
    [IsIntegrallyClosed R] {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
    [IsAlgClosed K] {p : R[X]} (hp : p.Monic) : p.Splits := by
  have hφ := IsFractionRing.injective R K
  induction hn : p.natDegree using Nat.strong_induction_on generalizing p with
  | _ n ih =>
  rcases Nat.eq_zero_or_pos n with rfl | hn0
  · rw [hp.natDegree_eq_zero.mp hn]; exact .one
  have hdeg : (p.map (algebraMap R K)).degree ≠ 0 := by
    rw [degree_eq_natDegree (hp.map _).ne_zero, hp.natDegree_map, hn]
    exact_mod_cast hn0.ne'
  obtain ⟨α, hα⟩ := IsAlgClosed.exists_root _ hdeg
  have hαint : IsIntegral R α := ⟨p, hp, by
    rw [show eval₂ (algebraMap R K) α p = eval α (p.map (algebraMap R K)) from
      (eval_map _ _).symm]; exact hα⟩
  obtain ⟨a, ha⟩ := (IsIntegrallyClosed.isIntegral_iff (K := K)).mp hαint
  have haroot : p.IsRoot a := by
    refine IsRoot.def.mpr (hφ ?_)
    rw [← eval₂_at_apply, ← eval_map, ha, map_zero]; exact hα
  have hpeel : (X - C a) * (p /ₘ (X - C a)) = p := mul_divByMonic_eq_iff_isRoot.mpr haroot
  have hQmonic : (p /ₘ (X - C a)).Monic := by
    apply (monic_X_sub_C a).of_mul_monic_left; rw [hpeel]; exact hp
  have hQdeg : (p /ₘ (X - C a)).natDegree = n - 1 := by
    rw [natDegree_divByMonic p (monic_X_sub_C a), natDegree_X_sub_C, hn]
  rw [← hpeel]
  exact (Splits.X_sub_C a).mul (ih (n - 1) (Nat.sub_lt hn0 one_pos) hQmonic hQdeg)

theorem exists_algHom_residue_eq_of_finite_flat_valuationRing
    {R : Type*} [CommRing R] [IsDomain R] [ValuationRing R]
    {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K] [IsAlgClosed K]
    {H : Type*} [CommRing H] [Algebra R H] [Module.Finite R H] [Module.Flat R H]
    (φ : H →ₐ[R] ResidueField R) :
    ∃ ψ : H →ₐ[R] R, ∀ h, residue R (ψ h) = φ h := by
  classical
  let m : Ideal H := RingHom.ker φ
  haveI hm_prime : m.IsPrime := RingHom.ker_isPrime φ
  have hm_under : Ideal.under R m = maximalIdeal R := by
    ext a; rw [Ideal.mem_comap, RingHom.mem_ker, φ.commutes]; exact residue_eq_zero_iff a
  obtain ⟨q, hq_le, hq_prime, hq_under⟩ :
      ∃ q ≤ m, q.IsPrime ∧ Ideal.under R q = (⊥ : Ideal R) := by
    rcases eq_or_lt_of_le (bot_le : ⊥ ≤ Ideal.under R m) with h | h
    · exact ⟨m, le_refl m, hm_prime, h.symm⟩
    · obtain ⟨q, hle, hp, hover⟩ :=
        Algebra.HasGoingDown.exists_ideal_le_liesOver_of_lt (R := R) m h
      exact ⟨q, hle, hp, hover.over.symm⟩
  haveI := hq_prime
  have hRinj : Function.Injective (algebraMap R (H ⧸ q)) := by
    rw [RingHom.injective_iff_ker_eq_bot, IsScalarTower.algebraMap_eq R H (H ⧸ q),
      Ideal.Quotient.algebraMap_eq, ← RingHom.comap_ker, Ideal.mk_ker]
    exact hq_under
  haveI : IsDomain (H ⧸ q) := Ideal.Quotient.isDomain q
  haveI : Module.Finite R (H ⧸ q) := .of_surjective
    (Ideal.Quotient.mkₐ R q).toLinearMap Ideal.Quotient.mk_surjective
  haveI : Algebra.IsIntegral R (H ⧸ q) := .of_finite R _

  have hRsurj : Function.Surjective (algebraMap R (H ⧸ q)) := by
    intro b
    obtain ⟨p, hp_monic, hp_eval⟩ := Algebra.IsIntegral.isIntegral (R := R) b
    have hp_splits : p.Splits := monic_splits_of_isAlgClosed_frac (K := K) hp_monic
    have hb_root : (p.map (algebraMap R (H ⧸ q))).IsRoot b := by
      rw [IsRoot, eval_map]; exact hp_eval
    have hroots : (p.map (algebraMap R (H ⧸ q))).roots = p.roots.map (algebraMap R (H ⧸ q)) :=
      (roots_map_of_injective_of_card_eq_natDegree hRinj
        (splits_iff_card_roots.mp hp_splits)).symm
    have hb_mem : b ∈ (p.map (algebraMap R (H ⧸ q))).roots :=
      (mem_roots (hp_monic.map _).ne_zero).mpr hb_root
    rw [hroots, Multiset.mem_map] at hb_mem
    obtain ⟨r, _, hr⟩ := hb_mem
    exact ⟨r, hr⟩

  let e : R ≃ₐ[R] (H ⧸ q) := AlgEquiv.ofBijective (Algebra.ofId R (H ⧸ q)) ⟨hRinj, hRsurj⟩
  let ψ : H →ₐ[R] R := e.symm.toAlgHom.comp (Ideal.Quotient.mkₐ R q)
  refine ⟨ψ, fun h ↦ ?_⟩

  let φbar : (H ⧸ q) →ₐ[R] ResidueField R := Ideal.Quotient.liftₐ q φ
    (fun a ha ↦ by have := hq_le ha; rwa [RingHom.mem_ker] at this)
  have heq : ∀ x : H ⧸ q, algebraMap R (H ⧸ q) (e.symm x) = x := fun x ↦ e.apply_symm_apply x
  calc residue R (ψ h)
      = algebraMap R (ResidueField R) (e.symm (Ideal.Quotient.mk q h)) := rfl
    _ = φbar (algebraMap R (H ⧸ q) (e.symm (Ideal.Quotient.mk q h))) := (φbar.commutes _).symm
    _ = φbar (Ideal.Quotient.mk q h) := by rw [heq]
    _ = φ h := rfl

theorem solution
    {R : Type*} [CommRing R] [IsDomain R] [ValuationRing R]
    {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K] [IsAlgClosed K]
    {H : Type*} [CommRing H] [Algebra R H] [Module.Finite R H] [Module.Flat R H]
    (φ : H →ₐ[R] IsLocalRing.ResidueField R) :
    ∃ ψ : H →ₐ[R] R, ∀ h, IsLocalRing.residue R (ψ h) = φ h :=
  exists_algHom_residue_eq_of_finite_flat_valuationRing (K := K) φ

end S_ValuationRing_exists_algHom_lift_residue_of_finite_flat
end P2MW

-- merged from Theorems/Thm_ValuationRing_exists_algHom_lift_residue_of_finite_flat.lean
section
theorem ValuationRing.exists_algHom_lift_residue_of_finite_flat
    {R : Type*} [CommRing R] [IsDomain R] [ValuationRing R]
    {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K] [IsAlgClosed K]
    {H : Type*} [CommRing H] [Algebra R H] [Module.Finite R H] [Module.Flat R H]
    (φ : H →ₐ[R] IsLocalRing.ResidueField R) :
    ∃ ψ : H →ₐ[R] R, ∀ h, IsLocalRing.residue R (ψ h) = φ h := by p2m_exact_reverting @_root_.P2MW.S_ValuationRing_exists_algHom_lift_residue_of_finite_flat.solution

end
