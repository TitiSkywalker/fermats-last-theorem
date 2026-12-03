import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.ModelTheory.Satisfiability
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
import Mathlib.NumberTheory.NumberField.Ideal.KummerDedekind
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.FDRep
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ModCases
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_GaloisRep_Flat
import Theorems.Thm_GaloisRep_isLocalization_ratLocalizedAt
namespace P2MW.S_IsCyclotomicExtension_Rat_isIntegral_ratLocalizedAt_iff_exists_algebraMap_eq_of_isDiscreteValuationRing

set_option autoImplicit false

open IsLocalRing

namespace CycDVRAux

section Overring

variable {V K : Type*} [CommRing V] [IsDomain V] [IsDiscreteValuationRing V]
  [Field K] [Algebra V K] [IsFractionRing V K]

theorem subring_eq_top_of_inv_mem (W : Subring K) (hVW : ∀ v : V, algebraMap V K v ∈ W)
    {ϖ : V} (hϖ : Irreducible ϖ) (hinv : (algebraMap V K ϖ)⁻¹ ∈ W) : W = ⊤ := by
  refine eq_top_iff.mpr fun y _ => ?_
  by_cases hy : y = 0
  · rw [hy]; exact W.zero_mem
  obtain ⟨n, u, rfl⟩ := IsDiscreteValuationRing.exists_units_eq_smul_zpow_of_irreducible hϖ hy
  rw [Units.smul_def, Algebra.smul_def]
  refine W.mul_mem (hVW _) ?_
  by_cases hn : 0 ≤ n
  · obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le hn
    rw [zpow_natCast, ← map_pow]; exact hVW _
  · have hn : n < 0 := lt_of_not_ge hn
    obtain ⟨m, rfl⟩ := Int.exists_eq_neg_ofNat hn.le
    rw [zpow_neg, zpow_natCast, ← inv_pow]; exact W.pow_mem hinv m

theorem exists_algebraMap_eq_of_mem_subring (W : Subring K) (hVW : ∀ v : V, algebraMap V K v ∈ W)
    (hW : W ≠ ⊤) {x : K} (hx : x ∈ W) : ∃ v : V, algebraMap V K v = x := by
  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible V
  by_cases hx0 : x = 0
  · exact ⟨0, by rw [map_zero, hx0]⟩
  obtain ⟨n, u, rfl⟩ := IsDiscreteValuationRing.exists_units_eq_smul_zpow_of_irreducible hϖ hx0
  have hinj := IsFractionRing.injective V K
  have hπ : algebraMap V K ϖ ≠ 0 := (map_ne_zero_iff _ hinj).mpr hϖ.ne_zero
  have hu : algebraMap V K u ≠ 0 := (map_ne_zero_iff _ hinj).mpr u.ne_zero
  by_cases hn : 0 ≤ n
  · obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le hn
    exact ⟨u * ϖ ^ m, by rw [map_mul, map_pow, Units.smul_def, Algebra.smul_def, zpow_natCast]⟩
  · exfalso
    have hn : n < 0 := lt_of_not_ge hn
    obtain ⟨m, rfl⟩ := Int.exists_eq_neg_ofNat hn.le
    obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 :=
      Nat.exists_eq_succ_of_ne_zero (by rintro rfl; simp at hn)
    refine hW (subring_eq_top_of_inv_mem W hVW hϖ ?_)
    have key : (algebraMap V K ϖ)⁻¹ =
        (u • algebraMap V K ϖ ^ (-((k + 1 : ℕ) : ℤ))) * algebraMap V K (↑u⁻¹ * ϖ ^ k) := by
      rw [Units.smul_def, Algebra.smul_def, map_mul, map_pow, zpow_neg, zpow_natCast, map_units_inv]
      field_simp
      ring
    rw [key]
    exact W.mul_mem hx (hVW _)

end Overring

section Lift

variable {A L : Type*} [CommRing A] [IsDomain A] [IsIntegrallyClosed A] [Field L] [Algebra A L]
  [IsFractionRing A L]

omit [IsDomain A] in
theorem exists_algebraMap_eq_of_isIntegral_int {x : L} (hx : IsIntegral ℤ x) :
    ∃ a : A, algebraMap A L a = x :=
  IsIntegrallyClosed.algebraMap_eq_of_integral
    (hx.map_of_comp_eq (algebraMap ℤ A) (RingHom.id L) (Subsingleton.elim _ _))

variable {B : Type*} [CommRing B] [Algebra B L] (hB : ∀ b : B, IsIntegral ℤ (algebraMap B L b))

noncomputable def liftHom : B →+* A where
  toFun b := (exists_algebraMap_eq_of_isIntegral_int (A := A) (hB b)).choose
  map_one' := IsFractionRing.injective A L (by
    rw [(exists_algebraMap_eq_of_isIntegral_int (A := A) (hB 1)).choose_spec, map_one, map_one])
  map_mul' x y := IsFractionRing.injective A L (by
    rw [(exists_algebraMap_eq_of_isIntegral_int (A := A) (hB _)).choose_spec, map_mul, map_mul,
      (exists_algebraMap_eq_of_isIntegral_int (A := A) (hB x)).choose_spec,
      (exists_algebraMap_eq_of_isIntegral_int (A := A) (hB y)).choose_spec])
  map_zero' := IsFractionRing.injective A L (by
    rw [(exists_algebraMap_eq_of_isIntegral_int (A := A) (hB 0)).choose_spec, map_zero, map_zero])
  map_add' x y := IsFractionRing.injective A L (by
    rw [(exists_algebraMap_eq_of_isIntegral_int (A := A) (hB _)).choose_spec, map_add, map_add,
      (exists_algebraMap_eq_of_isIntegral_int (A := A) (hB x)).choose_spec,
      (exists_algebraMap_eq_of_isIntegral_int (A := A) (hB y)).choose_spec])

omit [IsDomain A] in
theorem algebraMap_liftHom (b : B) : algebraMap A L (liftHom (A := A) hB b) = algebraMap B L b :=
  (exists_algebraMap_eq_of_isIntegral_int (A := A) (hB b)).choose_spec

end Lift

theorem isUnit_of_not_dvd {p : ℕ} (hp : p.Prime) {A : Type*} [CommRing A] [IsLocalRing A]
    (hAp : (p : A) ∈ maximalIdeal A) {n : ℤ} (hn : ¬ (p : ℤ) ∣ n) : IsUnit ((n : ℤ) : A) := by
  by_contra hnu
  have hmem : ((n : ℤ) : A) ∈ maximalIdeal A := (mem_maximalIdeal _).mpr hnu
  have hcop : IsCoprime n (p : ℤ) := by
    rw [Int.isCoprime_iff_gcd_eq_one]
    have h1 : Int.gcd n p ∣ p := by exact_mod_cast Int.gcd_dvd_right n p
    rcases (Nat.dvd_prime hp).mp h1 with h | h
    · exact h
    · exfalso; apply hn
      have := Int.gcd_dvd_left n p
      rw [h] at this
      exact_mod_cast this
  obtain ⟨u, v, huv⟩ := hcop
  have h1 : ((u * n + v * p : ℤ) : A) = 1 := by rw [huv, Int.cast_one]
  apply (maximalIdeal.isMaximal A).ne_top
  rw [Ideal.eq_top_iff_one, ← h1]
  push_cast
  exact add_mem (Ideal.mul_mem_left _ _ hmem) (Ideal.mul_mem_left _ _ (by exact_mod_cast hAp))

section Cyc

open NumberField

variable (p : ℕ) [hp : Fact p.Prime] (L : Type) [Field L] [NumberField L] [hL : IsCyclotomicExtension {p} ℚ L]
  (A : Type) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [Algebra A L] [IsFractionRing A L]

noncomputable def φ : 𝓞 L →+* A :=
  liftHom (A := A) (L := L) (B := 𝓞 L) RingOfIntegers.isIntegral_coe

omit [NumberField L] in
theorem algebraMap_φ (x : 𝓞 L) : algebraMap A L (φ L A x) = (x : L) :=
  algebraMap_liftHom (A := A) _ x

noncomputable def 𝔮 : Ideal (𝓞 L) := (maximalIdeal A).comap (φ L A)

scoped instance : (𝔮 L A).IsPrime := Ideal.comap_isPrime _ _

omit [NumberField L] in
theorem isUnit_φ {s : 𝓞 L} (hs : s ∉ 𝔮 L A) : IsUnit (φ L A s) := by
  by_contra h
  exact hs ((mem_maximalIdeal _).mpr h)

scoped instance isPrime_span_p : (Ideal.span {(p : ℤ)}).IsPrime :=
  (Ideal.span_singleton_prime (by exact_mod_cast hp.out.ne_zero)).mpr
    (Nat.prime_iff_prime_int.mp hp.out)

theorem isMaximal_span_p : (Ideal.span {(p : ℤ)}).IsMaximal :=
  (isPrime_span_p p).isMaximal (by simpa using hp.out.ne_zero)

variable (hAp : (p : A) ∈ maximalIdeal A)
include hAp

omit hp [NumberField L] hL in
theorem p_mem_𝔮 : (p : 𝓞 L) ∈ 𝔮 L A := by
  change φ L A p ∈ maximalIdeal A
  rwa [map_natCast]

omit [NumberField L] hL in
theorem liesOver : (𝔮 L A).LiesOver (Ideal.span {(p : ℤ)}) := by
  refine ⟨(isMaximal_span_p p).eq_of_le ?_ ?_⟩
  · exact Ideal.comap_ne_top _ (Ideal.IsPrime.ne_top inferInstance)
  · rw [Ideal.span_le, Set.singleton_subset_iff]
    change algebraMap ℤ (𝓞 L) p ∈ 𝔮 L A
    rw [map_natCast]
    exact p_mem_𝔮 p L A hAp

theorem 𝔮_eq_span :
    𝔮 L A = Ideal.span {(IsCyclotomicExtension.zeta_spec p ℚ L).toInteger - 1} := by
  haveI := liesOver p L A hAp
  exact IsCyclotomicExtension.Rat.eq_span_zeta_sub_one_of_liesOver' p L
    (IsCyclotomicExtension.zeta_spec p ℚ L) _

omit hL in
theorem 𝔮_ne_bot : 𝔮 L A ≠ ⊥ := by
  intro h
  have := p_mem_𝔮 p L A hAp
  rw [h, Ideal.mem_bot] at this
  exact hp.out.ne_zero (by exact_mod_cast this)

theorem eq_𝔮_of_isPrime (P : Ideal (𝓞 L)) [P.IsPrime] (hP : (p : 𝓞 L) ∈ P) : P = 𝔮 L A := by
  haveI : P.LiesOver (Ideal.span {(p : ℤ)}) := by
    refine ⟨(isMaximal_span_p p).eq_of_le ?_ ?_⟩
    · exact Ideal.comap_ne_top _ (Ideal.IsPrime.ne_top inferInstance)
    · rw [Ideal.span_le, Set.singleton_subset_iff]
      change algebraMap ℤ (𝓞 L) p ∈ P
      rwa [map_natCast]
  rw [𝔮_eq_span p L A hAp]
  exact IsCyclotomicExtension.Rat.eq_span_zeta_sub_one_of_liesOver' p L
    (IsCyclotomicExtension.zeta_spec p ℚ L) _

omit hL in

theorem exists_eq_div (a : A) :
    ∃ x s : 𝓞 L, s ∉ 𝔮 L A ∧ algebraMap A L a = (x : L) * ((s : L))⁻¹ := by
  let W : Subring L := (algebraMap A L).range
  let V := Localization.subalgebra.ofField L (𝔮 L A).primeCompl
    (Ideal.primeCompl_le_nonZeroDivisors _)
  haveI : IsDiscreteValuationRing V :=
    IsLocalization.AtPrime.isDiscreteValuationRing_of_dedekind_domain (𝓞 L) (𝔮_ne_bot p L A hAp) V
  have hVW : ∀ v : V, algebraMap V L v ∈ W := by
    rintro ⟨v, x, s, hs, rfl⟩
    refine W.mul_mem ⟨φ L A x, algebraMap_φ L A x⟩ ?_
    obtain ⟨u, hu⟩ := isUnit_φ L A hs
    refine ⟨↑u⁻¹, ?_⟩
    rw [map_units_inv, hu, algebraMap_φ]
  have hW : W ≠ ⊤ := by
    intro h
    have : ((p : L))⁻¹ ∈ W := h ▸ Subring.mem_top _
    obtain ⟨a, ha⟩ := this
    have : a * p = 1 := IsFractionRing.injective A L (by
      rw [map_mul, map_natCast, ha, map_one, inv_mul_cancel₀]
      exact_mod_cast hp.out.ne_zero)
    exact (mem_maximalIdeal _).mp hAp ⟨⟨(p : A), a, by rw [mul_comm]; exact this, this⟩, rfl⟩
  obtain ⟨⟨v, x, s, hs, rfl⟩, hv⟩ :=
    exists_algebraMap_eq_of_mem_subring (V := V) (K := L) W hVW hW (x := algebraMap A L a) ⟨a, rfl⟩
  exact ⟨x, s, hs, hv.symm⟩

theorem not_dvd_absNorm {s : 𝓞 L} (hs : s ∉ 𝔮 L A) : ¬ p ∣ Ideal.absNorm (Ideal.span {s}) := by
  intro h
  obtain ⟨P, hPmax, hPunder, hPdvd⟩ := Ideal.exists_isMaximal_dvd_of_dvd_absNorm' hp.out _ h
  haveI := hPmax.isPrime
  have hpP : (p : 𝓞 L) ∈ P := by
    have : (p : ℤ) ∈ P.under ℤ := hPunder ▸ Ideal.mem_span_singleton_self _
    rw [Ideal.under_def, Ideal.mem_comap, map_natCast] at this
    exact this
  rw [eq_𝔮_of_isPrime p L A hAp P hpP] at hPdvd
  exact hs (Ideal.dvd_iff_le.mp hPdvd (Ideal.mem_span_singleton_self s))

end Cyc

section RatLoc

variable (p : ℕ) [hp : Fact p.Prime] (L : Type) [Field L] [CharZero L]

omit hp in
theorem isIntegral_ratLocalizedAt_of_isIntegral_int {x : L} (hx : IsIntegral ℤ x) :
    IsIntegral (GaloisRep.ratLocalizedAt p) x :=
  hx.map_of_comp_eq (algebraMap ℤ (GaloisRep.ratLocalizedAt p)) (RingHom.id L) (Subsingleton.elim _ _)

theorem isIntegral_ratLocalizedAt_inv_natCast {N : ℕ} (hN : ¬ p ∣ N) :
    IsIntegral (GaloisRep.ratLocalizedAt p) ((N : L))⁻¹ := by
  have hN0 : N ≠ 0 := by rintro rfl; exact hN (dvd_zero p)
  have hmem : ((N : ℚ))⁻¹ ∈ GaloisRep.ratLocalizedAt p := by
    change ((N : ℚ)⁻¹).den.Coprime p
    rw [Rat.inv_natCast_den_of_pos (Nat.pos_of_ne_zero hN0)]
    exact ((Nat.Prime.coprime_iff_not_dvd hp.out).mpr hN).symm
  have : ((N : L))⁻¹ = algebraMap (GaloisRep.ratLocalizedAt p) L ⟨_, hmem⟩ := by
    change _ = algebraMap ℚ L ((N : ℚ))⁻¹
    rw [map_inv₀, map_natCast]
  rw [this]
  exact isIntegral_algebraMap

end RatLoc

section Main

open NumberField

variable (p : ℕ) [hp : Fact p.Prime] (L : Type) [Field L] [CharZero L] [hL : IsCyclotomicExtension {p} ℚ L]
  (A : Type) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [Algebra A L] [IsFractionRing A L]
  (hAp : (p : A) ∈ maximalIdeal A)
include hAp

theorem isIntegral_ratLocalizedAt_iff (y : L) :
    IsIntegral ↥(GaloisRep.ratLocalizedAt p) y ↔ ∃ a : A, algebraMap A L a = y := by
  haveI := IsCyclotomicExtension.numberField {p} ℚ L
  constructor
  · intro hy
    haveI := GaloisRep.isLocalization_ratLocalizedAt (p := p) hp.out
    obtain ⟨⟨m, hm⟩, hint⟩ := IsIntegral.exists_multiple_integral_of_isLocalization
      (Ideal.span {(p : ℤ)}).primeCompl y hy
    have hint' : IsIntegral ℤ ((m : L) * y) := by
      simpa [Submonoid.smul_def, zsmul_eq_mul] using hint
    obtain ⟨a₀, ha₀⟩ := exists_algebraMap_eq_of_isIntegral_int (A := A) hint'
    have hm' : ¬ (p : ℤ) ∣ m := fun h => hm (Ideal.mem_span_singleton.mpr h)
    have hm0 : (m : L) ≠ 0 := by
      have : m ≠ 0 := fun h => hm' (h ▸ dvd_zero _)
      exact_mod_cast this
    obtain ⟨u, hu⟩ := isUnit_of_not_dvd hp.out hAp hm'
    refine ⟨↑u⁻¹ * a₀, ?_⟩
    rw [map_mul, map_units_inv, hu, ha₀, map_intCast]
    field_simp
  · rintro ⟨a, rfl⟩
    obtain ⟨x, s, hs, hx⟩ := exists_eq_div p L A hAp a
    rw [hx]
    refine IsIntegral.mul
      (isIntegral_ratLocalizedAt_of_isIntegral_int p L (RingOfIntegers.isIntegral_coe x)) ?_
    have hN : ¬ p ∣ Ideal.absNorm (Ideal.span {s}) := not_dvd_absNorm p L A hAp hs
    obtain ⟨t, ht⟩ : ∃ t : 𝓞 L, (Ideal.absNorm (Ideal.span {s}) : 𝓞 L) = t * s := by
      have := Ideal.absNorm_mem (Ideal.span {s})
      rw [Ideal.mem_span_singleton'] at this
      obtain ⟨t, ht⟩ := this
      exact ⟨t, ht.symm⟩
    have hs0 : (s : L) ≠ 0 := by
      have : s ≠ 0 := by rintro rfl; exact hs (zero_mem _)
      exact_mod_cast this
    have hN0 : ((Ideal.absNorm (Ideal.span {s}) : ℕ) : L) ≠ 0 := by
      have : Ideal.absNorm (Ideal.span {s}) ≠ 0 := fun h => hN (h ▸ dvd_zero p)
      exact_mod_cast this
    have key : ((s : L))⁻¹ = (t : L) * (((Ideal.absNorm (Ideal.span {s}) : ℕ) : L))⁻¹ := by
      have h' : ((Ideal.absNorm (Ideal.span {s}) : ℕ) : L) = (t : L) * (s : L) := by
        have := congrArg (algebraMap (𝓞 L) L) ht
        rw [map_mul, map_natCast] at this
        exact this
      field_simp
      linear_combination h'
    rw [key]
    exact IsIntegral.mul (isIntegral_ratLocalizedAt_of_isIntegral_int p L (RingOfIntegers.isIntegral_coe t))
      (isIntegral_ratLocalizedAt_inv_natCast p L hN)

end Main

section MainB

open NumberField

end MainB

end CycDVRAux
p2m_reactivate "P2MW.S_IsCyclotomicExtension_Rat_isIntegral_ratLocalizedAt_iff_exists_algebraMap_eq_of_isDiscreteValuationRing.CycDVRAux"

theorem solution
    (p : ℕ) [Fact p.Prime] (L : Type) [Field L] [CharZero L] [IsCyclotomicExtension {p} ℚ L]
    (A : Type) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [Algebra A L] [IsFractionRing A L]
    (hAp : (p : A) ∈ IsLocalRing.maximalIdeal A) (y : L) :
    IsIntegral ↥(GaloisRep.ratLocalizedAt p) y ↔ ∃ a : A, algebraMap A L a = y :=
  CycDVRAux.isIntegral_ratLocalizedAt_iff p L A hAp y
