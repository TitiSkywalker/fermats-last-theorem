import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.GroupWithZero.Submonoid.CancelMulZero
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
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
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.AdicCompletion.AsTensorProduct
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.GradedAlgebra.Noetherian
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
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
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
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
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.RingTheory.AdicCompletion.Exactness
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_integralClosure_finite_and_isDiscreteValuationRing_and_isAdicComplete_maximalIdeal

open scoped TensorProduct

namespace SolIntClosDVR
open AdicCompletion IsLocalRing Polynomial

universe u

theorem isAdicComplete_of_finite_aux {R : Type u} [CommRing R] [IsNoetherianRing R]
    (I : Ideal R) [IsAdicComplete I R]
    (M : Type u) [AddCommGroup M] [Module R M] [Module.Finite R M] : IsAdicComplete I M := by
  rw [← AdicCompletion.of_bijective_iff]
  let e1 : M ≃ₗ[R] R ⊗[R] M := (TensorProduct.lid R M).symm
  let e2 : R ⊗[R] M ≃ₗ[R] AdicCompletion I R ⊗[R] M :=
     LinearEquiv.rTensor M (AdicCompletion.ofLinearEquiv I R)
  let e3 : AdicCompletion I R ⊗[R] M ≃ₗ[R] AdicCompletion I M :=
    (AdicCompletion.ofTensorProductEquivOfFiniteNoetherian I M).restrictScalars R
  have : (of I M : M → _) = e3 ∘ e2 ∘ e1 := by
    funext x
    simp only [e1, e2, e3, Function.comp_apply, LinearEquiv.restrictScalars_apply,
      ofTensorProductEquivOfFiniteNoetherian_apply, TensorProduct.lid_symm_apply,
      LinearEquiv.rTensor_tmul, ofLinearEquiv_apply, ofTensorProduct_tmul]
    have h1 : (of I R) 1 = 1 := by
      have := (AdicCompletion.algebraMap_apply (S := R) (I := I) (1 : R)).symm
      rw [map_one] at this
      simpa using this
    rw [h1, one_smul]
  rw [this]; exact e3.bijective.comp (e2.bijective.comp e1.bijective)

theorem isAdicComplete_of_linearEquiv {R : Type*} [CommRing R] (I : Ideal R)
    {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
    (e : M ≃ₗ[R] N) [IsAdicComplete I M] : IsAdicComplete I N := by
  rw [← AdicCompletion.of_bijective_iff]
  have h : (of I N : N → _) = (AdicCompletion.congr I e) ∘ (of I M) ∘ e.symm := by
    funext x
    simp [AdicCompletion.congr_apply, map_of]
  rw [h]
  exact (AdicCompletion.congr I e).bijective.comp
    ((AdicCompletion.of_bijective I M).comp e.symm.bijective)

theorem isAdicComplete_of_finite {R : Type*} [CommRing R] [IsNoetherianRing R] (I : Ideal R)
    [IsAdicComplete I R]
    (M : Type*) [AddCommGroup M] [Module R M] [Module.Finite R M] : IsAdicComplete I M := by
  obtain ⟨n, p, hp⟩ := Module.Finite.exists_fin' R M
  haveI : IsAdicComplete I ((Fin n → R) ⧸ LinearMap.ker p) := isAdicComplete_of_finite_aux I _
  exact isAdicComplete_of_linearEquiv I (p.quotKerEquivOfSurjective hp)

theorem isAdicComplete_of_pow_le_of_le {R : Type*} [CommRing R] {I J : Ideal R}
    {M : Type*} [AddCommGroup M] [Module R M] [IsAdicComplete I M]
    {k : ℕ} (hJI : J ^ k ≤ I) (hIJ : I ≤ J) : IsAdicComplete J M := by
  have hpow : ∀ n : ℕ, (J ^ ((k + 1) * n) • ⊤ : Submodule R M) ≤ I ^ n • ⊤ := by
    intro n
    apply Submodule.smul_mono_left
    rw [pow_mul]
    exact Ideal.pow_right_mono (le_trans (Ideal.pow_le_pow_right (Nat.le_succ k)) hJI) n
  have hpow' : ∀ n : ℕ, (I ^ n • ⊤ : Submodule R M) ≤ J ^ n • ⊤ := fun n =>
    Submodule.smul_mono_left (Ideal.pow_right_mono hIJ n)
  have hH : IsHausdorff J M := by
    constructor
    intro x hx
    refine IsHausdorff.haus (I := I) inferInstance x fun n => ?_
    exact (hx ((k + 1) * n)).mono (hpow n)
  have hP : IsPrecomplete J M := by
    constructor
    intro f hf
    obtain ⟨L, hL⟩ := IsPrecomplete.prec (I := I) inferInstance
      (f := fun n => f ((k + 1) * n)) fun {m n} hmn =>
        (hf (Nat.mul_le_mul_left (k + 1) hmn)).mono (hpow m)
    refine ⟨L, fun n => ?_⟩
    have h1 : f n ≡ f ((k + 1) * n) [SMOD (J ^ n • ⊤ : Submodule R M)] :=
      hf (by nlinarith)
    exact h1.trans ((hL n).mono (hpow' n))
  exact ⟨⟩

theorem trivial_idem_quot {B : Type*} [CommRing B] (J : Ideal B) [HenselianRing B J]
    (hB : ∀ e : B, IsIdempotentElem e → e = 0 ∨ e = 1) :
    ∀ e : B ⧸ J, IsIdempotentElem e → e = 0 ∨ e = 1 := by
  intro e he
  obtain ⟨b, rfl⟩ := Ideal.Quotient.mk_surjective e
  set f : B[X] := X ^ 2 - X with hf
  have hmonic : f.Monic := by
    rw [hf]
    exact Polynomial.monic_X_pow_sub (lt_of_le_of_lt degree_X_le (by norm_num))
  have hbJ : b * b - b ∈ J := by
    rw [← Ideal.Quotient.eq_zero_iff_mem, map_sub, map_mul]
    exact sub_eq_zero.mpr he.eq
  have heval : f.eval b ∈ J := by
    simpa [hf, sq] using hbJ
  have hder : IsUnit (Ideal.Quotient.mk J (f.derivative.eval b)) := by
    have hd : f.derivative.eval b = 2 * b - 1 := by
      simp [hf]; ring
    rw [hd]
    refine IsUnit.of_mul_eq_one (Ideal.Quotient.mk J (2 * b - 1)) ?_
    rw [← map_mul, ← (Ideal.Quotient.mk J).map_one, Ideal.Quotient.eq]
    have : (2 * b - 1) * (2 * b - 1) - 1 = 4 * (b * b - b) := by ring
    rw [this]
    exact J.mul_mem_left _ hbJ
  obtain ⟨a, ha, hab⟩ := HenselianRing.is_henselian f hmonic b heval hder
  have haid : IsIdempotentElem a := by
    have : a ^ 2 - a = 0 := by simpa [hf] using ha
    rw [IsIdempotentElem, ← sq]
    exact sub_eq_zero.mp this
  have hba : Ideal.Quotient.mk J b = Ideal.Quotient.mk J a := by
    rw [eq_comm, Ideal.Quotient.eq]; exact hab
  rcases hB a haid with h | h
  · left; rw [hba, h, _root_.map_zero]
  · right; rw [hba, h, _root_.map_one]

theorem isUnit_or_isUnit_one_sub {A : Type*} [CommRing A] [IsArtinianRing A]
    (hA : ∀ e : A, IsIdempotentElem e → e = 0 ∨ e = 1) (a : A) :
    IsUnit a ∨ IsUnit (1 - a) := by
  obtain ⟨n, y, hy⟩ := IsArtinian.exists_pow_succ_smul_dvd a (1 : A)
  simp only [smul_eq_mul, mul_one] at hy
  have key : ∀ k : ℕ, a ^ n = a ^ (n + k) * y ^ k := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      calc a ^ n = a ^ (n + k) * y ^ k := ih
        _ = a ^ k * a ^ n * y ^ k := by ring
        _ = a ^ k * (a ^ (n + 1) * y) * y ^ k := by rw [hy]
        _ = a ^ (n + (k + 1)) * y ^ (k + 1) := by ring
  set e := a ^ n * y ^ n with he
  have hidem : IsIdempotentElem e := by
    change e * e = e
    calc e * e = (a ^ (n + n) * y ^ n) * y ^ n := by rw [he]; ring
      _ = a ^ n * y ^ n := by rw [← key n]
  rcases hA e hidem with h0 | h1
  · right
    have hn : a ^ n = 0 := by
      calc a ^ n = a ^ (n + n) * y ^ n := key n
        _ = a ^ n * e := by rw [he]; ring
        _ = 0 := by rw [h0, mul_zero]
    exact (IsNilpotent.isUnit_one_sub ⟨n, hn⟩)
  · left
    rcases Nat.eq_zero_or_pos n with hn | hn
    · subst hn
      simp only [pow_one, pow_zero] at hy
      exact IsUnit.of_mul_eq_one _ hy
    · apply isUnit_of_dvd_one
      rw [← h1, he]
      exact Dvd.dvd.mul_right (dvd_pow_self a hn.ne') _

theorem isLocalRing_of_henselian {B : Type*} [CommRing B] [Nontrivial B] (J : Ideal B)
    [HenselianRing B J] [IsArtinianRing (B ⧸ J)]
    (hB : ∀ e : B, IsIdempotentElem e → e = 0 ∨ e = 1) : IsLocalRing B := by
  have hJ := trivial_idem_quot J hB
  haveI := isLocalHom_of_le_jacobson_bot J (HenselianRing.jac)
  refine IsLocalRing.of_isUnit_or_isUnit_one_sub_self fun b => ?_
  rcases isUnit_or_isUnit_one_sub hJ (Ideal.Quotient.mk J b) with h | h
  · exact Or.inl (IsUnit.of_map (Ideal.Quotient.mk J) b h)
  · refine Or.inr (IsUnit.of_map (Ideal.Quotient.mk J) (1 - b) ?_)
    simpa using h

section Main

variable (𝒪 : Type*) [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪]
    (L : Type*) [Field L] [Algebra 𝒪 L] [IsFractionRing 𝒪 L]
    (L' : Type*) [Field L'] [Algebra 𝒪 L'] [Algebra L L'] [IsScalarTower 𝒪 L L']

include L in
omit [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] in
theorem algebraMap_injective : Function.Injective (algebraMap 𝒪 (integralClosure 𝒪 L')) := by
  have h : Function.Injective (algebraMap 𝒪 L') := by
    rw [IsScalarTower.algebraMap_eq 𝒪 L L']
    exact (algebraMap L L').injective.comp (IsFractionRing.injective 𝒪 L)
  rw [IsScalarTower.algebraMap_eq 𝒪 (integralClosure 𝒪 L') L', RingHom.coe_comp] at h
  exact Function.Injective.of_comp h

include L in
private theorem _root_.SolIntClosDVR.not_isField : ¬ IsField (integralClosure 𝒪 L') := by
  rw [← Algebra.IsIntegral.isField_iff_isField (algebraMap_injective 𝒪 L L')]
  exact IsDiscreteValuationRing.not_isField 𝒪

p2m_export "SolIntClosDVR" "not_isField"
theorem isArtinianRing_quotient [Module.Finite 𝒪 (integralClosure 𝒪 L')] :
    IsArtinianRing (integralClosure 𝒪 L' ⧸
      (maximalIdeal 𝒪).map (algebraMap 𝒪 (integralClosure 𝒪 L'))) := by
  letI : Field (𝒪 ⧸ maximalIdeal 𝒪) := Ideal.Quotient.field _
  have : Module.Finite (𝒪 ⧸ maximalIdeal 𝒪) (integralClosure 𝒪 L' ⧸
      (maximalIdeal 𝒪).map (algebraMap 𝒪 (integralClosure 𝒪 L'))) :=
    Module.Finite.of_restrictScalars_finite 𝒪 _ _
  exact IsArtinianRing.of_finite (𝒪 ⧸ maximalIdeal 𝒪) _

end Main

end SolIntClosDVR

open SolIntClosDVR IsLocalRing in
theorem solution
    (𝒪 : Type*) [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪]
    [IsAdicComplete (IsLocalRing.maximalIdeal 𝒪) 𝒪]
    (L : Type*) [Field L] [Algebra 𝒪 L] [IsFractionRing 𝒪 L]
    (L' : Type*) [Field L'] [Algebra 𝒪 L'] [Algebra L L'] [IsScalarTower 𝒪 L L']
    [FiniteDimensional L L'] [Algebra.IsSeparable L L'] :
    Module.Finite 𝒪 (integralClosure 𝒪 L') ∧
    ∃ _ : IsDiscreteValuationRing (integralClosure 𝒪 L'),
      IsAdicComplete (IsLocalRing.maximalIdeal (integralClosure 𝒪 L'))
        (integralClosure 𝒪 L') := by
  haveI hfin : Module.Finite 𝒪 (integralClosure 𝒪 L') := IsIntegralClosure.finite 𝒪 L L' _
  haveI hD : IsDedekindDomain (integralClosure 𝒪 L') :=
    IsIntegralClosure.isDedekindDomain 𝒪 L L' _
  set J : Ideal (integralClosure 𝒪 L') :=
    (maximalIdeal 𝒪).map (algebraMap 𝒪 (integralClosure 𝒪 L')) with hJdef
  haveI hJ : IsAdicComplete J (integralClosure 𝒪 L') :=
    (IsAdicComplete.map_algebraMap_iff (maximalIdeal 𝒪) (integralClosure 𝒪 L')).mpr
      (isAdicComplete_of_finite (maximalIdeal 𝒪) (integralClosure 𝒪 L'))
  haveI : IsArtinianRing (integralClosure 𝒪 L' ⧸ J) := isArtinianRing_quotient 𝒪 L'
  haveI hloc : IsLocalRing (integralClosure 𝒪 L') :=
    isLocalRing_of_henselian J fun e he => IsIdempotentElem.iff_eq_zero_or_one.mp he
  haveI hdvr : IsDiscreteValuationRing (integralClosure 𝒪 L') :=
    ((IsDiscreteValuationRing.TFAE (integralClosure 𝒪 L') (not_isField 𝒪 L L')).out 2 0).mp hD
  refine ⟨hfin, hdvr, ?_⟩
  obtain ⟨n, hn⟩ := exists_maximalIdeal_pow_le_of_isArtinianRing_quotient J
  have hJle : J ≤ maximalIdeal (integralClosure 𝒪 L') := by
    rw [← jacobson_eq_maximalIdeal (⊥ : Ideal (integralClosure 𝒪 L')) bot_ne_top]
    exact IsAdicComplete.le_jacobson_bot J
  exact isAdicComplete_of_pow_le_of_le hn hJle

end S_integralClosure_finite_and_isDiscreteValuationRing_and_isAdicComplete_maximalIdeal
end P2MW

-- merged from Theorems/Thm_integralClosure_finite_and_isDiscreteValuationRing_and_isAdicComplete_maximalIdeal.lean
section
theorem integralClosure.finite_and_isDiscreteValuationRing_and_isAdicComplete_maximalIdeal
    (𝒪 : Type*) [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪]
    [IsAdicComplete (IsLocalRing.maximalIdeal 𝒪) 𝒪]
    (L : Type*) [Field L] [Algebra 𝒪 L] [IsFractionRing 𝒪 L]
    (L' : Type*) [Field L'] [Algebra 𝒪 L'] [Algebra L L'] [IsScalarTower 𝒪 L L']
    [FiniteDimensional L L'] [Algebra.IsSeparable L L'] :
    Module.Finite 𝒪 (integralClosure 𝒪 L') ∧
    ∃ _ : IsDiscreteValuationRing (integralClosure 𝒪 L'),
      IsAdicComplete (IsLocalRing.maximalIdeal (integralClosure 𝒪 L'))
        (integralClosure 𝒪 L') := by p2m_exact_reverting @_root_.P2MW.S_integralClosure_finite_and_isDiscreteValuationRing_and_isAdicComplete_maximalIdeal.solution

end
