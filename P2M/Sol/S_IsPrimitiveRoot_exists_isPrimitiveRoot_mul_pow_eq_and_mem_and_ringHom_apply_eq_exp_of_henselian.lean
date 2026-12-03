import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.RingedSpace.OpenImmersion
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsPrimitiveRoot_exists_isPrimitiveRoot_mul_pow_eq_and_mem_and_ringHom_apply_eq_exp_of_henselian

set_option autoImplicit false

open Polynomial IsLocalRing

namespace XiFromZeta

theorem pow_eq_of_modEq_one {M : Type*} [Monoid M] {x : M} {k N : ℕ} (hk : 1 < k) (hx : x ^ k = 1)
    (hN : N ≡ 1 [MOD k]) : x ^ N = x := by
  have h1 : N % k = 1 := by unfold Nat.ModEq at hN; rwa [Nat.mod_eq_of_lt hk] at hN
  calc x ^ N = x ^ (N % k + k * (N / k)) := by rw [Nat.mod_add_div]
    _ = x := by rw [pow_add, pow_mul, hx, one_pow, mul_one, h1, pow_one]

theorem isUnit_natCast_of_ne {A : Type*} [CommRing A] [IsLocalRing A] (q ℓ : ℕ) [Fact q.Prime] [Fact ℓ.Prime]
    (hℓq : ℓ ≠ q) (hAq : (q : A) ∈ maximalIdeal A) : IsUnit (ℓ : A) := by
  by_contra hℓ
  have hℓm : (ℓ : A) ∈ maximalIdeal A := (IsLocalRing.mem_maximalIdeal _).mpr hℓ
  have hcop : Nat.Coprime ℓ q := (Nat.coprime_primes Fact.out Fact.out).mpr hℓq
  obtain ⟨u, v, huv⟩ := hcop.isCoprime
  have h1 : (1 : A) ∈ maximalIdeal A := by
    have : ((u * ℓ + v * q : ℤ) : A) = 1 := by rw [huv]; simp
    rw [← this]; push_cast
    exact (maximalIdeal A).add_mem ((maximalIdeal A).mul_mem_left _ hℓm) ((maximalIdeal A).mul_mem_left _ hAq)
  exact (maximalIdeal.isMaximal A).ne_top ((Ideal.eq_top_iff_one _).mpr h1)

theorem exists_isPrimitiveRoot_of_henselian {A : Type*} [CommRing A] [IsDomain A] [HenselianLocalRing A]
    [IsAlgClosed (ResidueField A)] (q ℓ : ℕ) [Fact q.Prime] [Fact ℓ.Prime] (hℓq : ℓ ≠ q)
    (hAq : (q : A) ∈ maximalIdeal A) : ∃ a : A, IsPrimitiveRoot a ℓ := by
  have hℓ : ℓ.Prime := Fact.out
  have hℓA : IsUnit (ℓ : A) := isUnit_natCast_of_ne q ℓ hℓq hAq

  have hℓk : (ℓ : ResidueField A) ≠ 0 := by
    intro h0
    have : residue A (ℓ : A) = 0 := by rw [map_natCast, h0]
    rw [residue_eq_zero_iff] at this
    exact (IsLocalRing.mem_maximalIdeal _).mp this hℓA
  haveI : NeZero (ℓ : ResidueField A) := ⟨hℓk⟩
  have hdeg : (cyclotomic ℓ (ResidueField A)).degree ≠ 0 := by
    rw [degree_cyclotomic, Nat.totient_prime hℓ]
    have := hℓ.two_le
    exact_mod_cast (show ℓ - 1 ≠ 0 by omega)
  obtain ⟨u, hu⟩ := IsAlgClosed.exists_root (cyclotomic ℓ (ResidueField A)) hdeg
  have hū : IsPrimitiveRoot u ℓ := isRoot_cyclotomic_iff.mp hu

  obtain ⟨a₀, ha₀⟩ := Ideal.Quotient.mk_surjective u
  have ha₀' : residue A a₀ = u := ha₀
  have hu0 : u ≠ 0 := hū.ne_zero hℓ.ne_zero
  have ha₀unit : IsUnit a₀ := by
    by_contra h
    exact hu0 (by rw [← ha₀', residue_eq_zero_iff]; exact (IsLocalRing.mem_maximalIdeal _).mpr h)
  set f : A[X] := X ^ ℓ - C 1 with hf
  have hfm : f.Monic := monic_X_pow_sub_C 1 hℓ.ne_zero
  have hfev : f.eval a₀ ∈ maximalIdeal A := by
    rw [← residue_eq_zero_iff, hf, eval_sub, eval_pow, eval_X, eval_C, map_sub, map_pow, ha₀', hū.pow_eq_one, map_one,
      sub_self]
  have hfder : IsUnit (f.derivative.eval a₀) := by
    rw [hf, derivative_sub, derivative_X_pow, derivative_C, sub_zero, eval_mul, eval_C, eval_pow, eval_X]
    exact (hℓA).mul (ha₀unit.pow _)
  obtain ⟨a, haroot, hamem⟩ := HenselianLocalRing.is_henselian f hfm a₀ hfev hfder
  have hapow : a ^ ℓ = 1 := by
    have := haroot.eq_zero
    rw [hf, eval_sub, eval_pow, eval_X, eval_C, sub_eq_zero] at this
    exact this
  have hares : residue A a = u := by
    rw [← ha₀', ← sub_eq_zero, ← map_sub, residue_eq_zero_iff]; exact hamem
  refine ⟨a, IsPrimitiveRoot.iff_def _ _ |>.mpr ⟨hapow, fun l hl => ?_⟩⟩
  apply hū.dvd_of_pow_eq_one
  rw [← hares, ← map_pow, hl, map_one]

end XiFromZeta

open XiFromZeta

theorem solution
    (q ℓ : ℕ) [Fact q.Prime] [Fact ℓ.Prime] (hℓq : ℓ ≠ q)
    (L : Type) [Field L] [CharZero L]
    (A : Type) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [Algebra A L] [IsFractionRing A L]
    [HenselianLocalRing A] [IsAlgClosed (IsLocalRing.ResidueField A)]
    (hAq : (q : A) ∈ IsLocalRing.maximalIdeal A)
    (ζ : L) (hζ : IsPrimitiveRoot ζ q) (hζA : ∃ x : A, algebraMap A L x = ζ)
    (hι : ∃ ι : L →+* ℂ, ι ζ = Complex.exp (2 * Real.pi * Complex.I / q)) :
    ∃ ξ : L, IsPrimitiveRoot ξ (q * ℓ) ∧ ξ ^ ℓ = ζ ∧ (∃ x : A, algebraMap A L x = ξ) ∧
      ∃ ι : L →+* ℂ, ι ξ = Complex.exp (2 * Real.pi * Complex.I / (q * ℓ)) := by
  classical
  have hq : q.Prime := Fact.out
  have hℓ : ℓ.Prime := Fact.out
  have hq0 : q ≠ 0 := hq.ne_zero
  have hℓ0 : ℓ ≠ 0 := hℓ.ne_zero
  have hqℓ0 : q * ℓ ≠ 0 := Nat.mul_ne_zero hq0 hℓ0
  have hcop : Nat.Coprime ℓ q := (Nat.coprime_primes hℓ hq).mpr hℓq
  obtain ⟨ι, hιζ⟩ := hι
  obtain ⟨xζ, hxζ⟩ := hζA

  obtain ⟨a, ha⟩ := exists_isPrimitiveRoot_of_henselian (A := A) q ℓ hℓq hAq
  set ζℓ : L := algebraMap A L a with hζℓ
  have hζℓprim : IsPrimitiveRoot ζℓ ℓ := ha.map_of_injective (IsFractionRing.injective A L)

  set ε : ℂ := Complex.exp (2 * Real.pi * Complex.I / (q * ℓ : ℕ)) with hε
  have hεprim : IsPrimitiveRoot ε (q * ℓ) := Complex.isPrimitiveRoot_exp (q * ℓ) hqℓ0
  have hqC : (q : ℂ) ≠ 0 := by exact_mod_cast hq0
  have hℓC : (ℓ : ℂ) ≠ 0 := by exact_mod_cast hℓ0
  have hεℓ : ε ^ ℓ = Complex.exp (2 * Real.pi * Complex.I / q) := by
    rw [hε, ← Complex.exp_nat_mul]; congr 1; push_cast; field_simp
  have hεq : ε ^ q = Complex.exp (2 * Real.pi * Complex.I / ℓ) := by
    rw [hε, ← Complex.exp_nat_mul]; congr 1; push_cast; field_simp
  have hℓprimC : IsPrimitiveRoot (Complex.exp (2 * Real.pi * Complex.I / ℓ)) ℓ := Complex.isPrimitiveRoot_exp ℓ hℓ0

  have hιζℓ : IsPrimitiveRoot (ι ζℓ) ℓ := hζℓprim.map_of_injective ι.injective
  obtain ⟨c, -, hc⟩ := hℓprimC.eq_pow_of_pow_eq_one hιζℓ.pow_eq_one
  have hccop : c.Coprime ℓ := (hℓprimC.pow_iff_coprime (Nat.pos_of_ne_zero hℓ0) c).mp (hc ▸ hιζℓ)

  obtain ⟨a₁, -, ha₁⟩ := Nat.exists_mul_mod_eq_one_of_coprime hcop hq.one_lt
  have hcq : Nat.Coprime (c * q) ℓ := Nat.Coprime.mul_left hccop hcop.symm
  obtain ⟨b, -, hb⟩ := Nat.exists_mul_mod_eq_one_of_coprime hcq hℓ.one_lt
  set N : ℕ := ℓ * a₁ + c * q * b with hN
  have hNq : N ≡ 1 [MOD q] := by
    show N % q = 1 % q
    rw [hN, Nat.add_mod, Nat.mod_eq_of_lt hq.one_lt, show c * q * b = q * (c * b) by ring, Nat.mul_mod_right, add_zero,
      Nat.mod_mod, ha₁]
  have hNℓ : N ≡ 1 [MOD ℓ] := by
    show N % ℓ = 1 % ℓ
    rw [hN, Nat.add_mod, Nat.mod_eq_of_lt hℓ.one_lt, Nat.mul_mod_right, zero_add, Nat.mod_mod, hb]
  have hNqℓ : N ≡ 1 [MOD q * ℓ] := (Nat.modEq_and_modEq_iff_modEq_mul hcop.symm).mp ⟨hNq, hNℓ⟩

  set ξ : L := ζ ^ a₁ * ζℓ ^ b with hξ
  have hιξN : ι ξ = ε ^ N := by
    rw [hξ, map_mul, map_pow, map_pow, hιζ, ← hc, ← hεℓ, ← hεq, ← pow_mul, ← pow_mul, ← pow_mul, ← pow_add]
    congr 1; rw [hN]; ring
  have hιξ : ι ξ = ε := by
    rw [hιξN]
    exact pow_eq_of_modEq_one (by nlinarith [hq.one_lt, hℓ.one_lt]) hεprim.pow_eq_one hNqℓ
  refine ⟨ξ, ?_, ?_, ⟨xζ ^ a₁ * a ^ b, by rw [map_mul, map_pow, map_pow, hxζ]⟩, ι, by rw [hιξ, hε]; push_cast; rfl⟩
  · exact IsPrimitiveRoot.of_map_of_injective (f := ι) (by rw [hιξ]; exact hεprim) ι.injective
  · rw [hξ, mul_pow, ← pow_mul, ← pow_mul, mul_comm b ℓ, pow_mul ζℓ ℓ b, hζℓprim.pow_eq_one, one_pow, mul_one]
    have h1 : a₁ * ℓ ≡ 1 [MOD q] := by show a₁ * ℓ % q = 1 % q; rw [Nat.mod_eq_of_lt hq.one_lt, mul_comm, ha₁]
    exact pow_eq_of_modEq_one hq.one_lt hζ.pow_eq_one h1

end S_IsPrimitiveRoot_exists_isPrimitiveRoot_mul_pow_eq_and_mem_and_ringHom_apply_eq_exp_of_henselian
end P2MW

-- merged from Theorems/Thm_IsPrimitiveRoot_exists_isPrimitiveRoot_mul_pow_eq_and_mem_and_ringHom_apply_eq_exp_of_henselian.lean
section
set_option autoImplicit false

theorem IsPrimitiveRoot.exists_isPrimitiveRoot_mul_pow_eq_and_mem_and_ringHom_apply_eq_exp_of_henselian
    (q ℓ : ℕ) [Fact q.Prime] [Fact ℓ.Prime] (hℓq : ℓ ≠ q)
    (L : Type) [Field L] [CharZero L]
    (A : Type) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [Algebra A L] [IsFractionRing A L]
    [HenselianLocalRing A] [IsAlgClosed (IsLocalRing.ResidueField A)]
    (hAq : (q : A) ∈ IsLocalRing.maximalIdeal A)
    (ζ : L) (hζ : IsPrimitiveRoot ζ q) (hζA : ∃ x : A, algebraMap A L x = ζ)
    (hι : ∃ ι : L →+* ℂ, ι ζ = Complex.exp (2 * Real.pi * Complex.I / q)) :
    ∃ ξ : L, IsPrimitiveRoot ξ (q * ℓ) ∧ ξ ^ ℓ = ζ ∧ (∃ x : A, algebraMap A L x = ξ) ∧
      ∃ ι : L →+* ℂ, ι ξ = Complex.exp (2 * Real.pi * Complex.I / (q * ℓ)) := by p2m_exact_reverting @_root_.P2MW.S_IsPrimitiveRoot_exists_isPrimitiveRoot_mul_pow_eq_and_mem_and_ringHom_apply_eq_exp_of_henselian.solution

end
