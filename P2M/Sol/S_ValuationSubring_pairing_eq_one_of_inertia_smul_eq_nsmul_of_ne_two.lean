import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.FieldTheory.Galois.Profinite
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Cyclotomic.Gal
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.Invariant.Profinite
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.Tactic.ModCases
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_FLTPrelim_Ramification
import Theorems.Thm_ValuationSubring_exists_mem_inertiaSubgroupIn_apply_eq_pow
namespace P2MW.S_ValuationSubring_pairing_eq_one_of_inertia_smul_eq_nsmul_of_ne_two

set_option autoImplicit false

theorem solution
    {M : Type*} [AddCommGroup M] [DistribMulAction (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) M]
    (q : ℕ) [Fact q.Prime] (hq2 : q ≠ 2)
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime q)
    (k : ℕ) (n : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) → ℕ)
    (hn : ∀ σ, ∀ ζ : AlgebraicClosure ℚ, ζ ^ (q ^ k) = 1 → σ ζ = ζ ^ n σ)
    (B : M → M → AlgebraicClosure ℚ)
    (W : Set M)
    (hWμ : ∀ x ∈ W, ∀ σ ∈ A.inertiaSubgroupIn ℚ, σ • x = n σ • x)
    (hWnsmul : ∀ x ∈ W, ∀ m : ℕ, m • x ∈ W)
    (hBval : ∀ x ∈ W, ∀ y ∈ W, B x y ^ (q ^ k) = 1)
    (hBl : ∀ x ∈ W, ∀ y ∈ W, ∀ m : ℕ, B (m • x) y = B x y ^ m)
    (hBr : ∀ x ∈ W, ∀ y ∈ W, ∀ m : ℕ, B x (m • y) = B x y ^ m)
    (hBgal : ∀ σ ∈ A.inertiaSubgroupIn ℚ, ∀ x ∈ W, ∀ y ∈ W, B (σ • x) (σ • y) = σ (B x y)) :
    ∀ x ∈ W, ∀ y ∈ W, B x y = 1 := by

  intro x hx y hy
  have hq : q.Prime := Fact.out
  have hbqk : B x y ^ (q ^ k) = 1 := hBval x hx y hy

  rcases Nat.eq_zero_or_pos k with hk0 | hkpos
  · rw [hk0, pow_zero, pow_one] at hbqk
    exact hbqk
  have hb0 : B x y ≠ 0 := by
    intro h0
    rw [h0, zero_pow (pow_ne_zero k hq.ne_zero)] at hbqk
    exact zero_ne_one hbqk

  have hcop : Nat.Coprime 2 q := (Nat.coprime_primes Nat.prime_two hq).mpr (Ne.symm hq2)
  obtain ⟨σ, hσI, hσ⟩ := ValuationSubring.exists_mem_inertiaSubgroupIn_apply_eq_pow A hq hA
    (ZMod.unitOfCoprime 2 hcop)
  have ha2 : ((ZMod.unitOfCoprime 2 hcop : (ZMod q)ˣ) : ZMod q).val = 2 := by
    rw [ZMod.coe_unitOfCoprime, ZMod.val_natCast]
    exact Nat.mod_eq_of_lt (lt_of_le_of_ne hq.two_le (Ne.symm hq2))

  haveI : NeZero ((q : ℕ) : AlgebraicClosure ℚ) := ⟨by exact_mod_cast hq.ne_zero⟩
  obtain ⟨ζ, hζ⟩ : ∃ ζ : AlgebraicClosure ℚ, IsPrimitiveRoot ζ q := by
    first
      | exact HasEnoughRootsOfUnity.exists_primitiveRoot (AlgebraicClosure ℚ) q
      | exact HasEnoughRootsOfUnity.prim
      | exact (HasEnoughRootsOfUnity.prim (R := AlgebraicClosure ℚ) (n := q))
  have hζ0 : ζ ≠ 0 := hζ.ne_zero hq.ne_zero
  obtain ⟨v, rfl⟩ : ∃ v : (AlgebraicClosure ℚ)ˣ, (v : AlgebraicClosure ℚ) = ζ := ⟨Units.mk0 ζ hζ0, rfl⟩
  have hζq : (v : AlgebraicClosure ℚ) ^ q = 1 := hζ.pow_eq_one
  have hζqk : (v : AlgebraicClosure ℚ) ^ (q ^ k) = 1 := by
    obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, (Nat.sub_add_cancel hkpos).symm⟩
    rw [pow_succ', pow_mul, hζq, one_pow]

  have hpowζ : (v : AlgebraicClosure ℚ) ^ n σ = (v : AlgebraicClosure ℚ) ^ 2 :=
    (hn σ _ hζqk).symm.trans
      ((hσ _ hζq).trans (congrArg (fun m : ℕ => (v : AlgebraicClosure ℚ) ^ m) ha2))
  have hmod : n σ ≡ 2 [MOD q] := by
    have hv : IsPrimitiveRoot v q := IsPrimitiveRoot.coe_units_iff.mp hζ
    have hpowv : v ^ n σ = v ^ 2 :=
      Units.ext (by rw [Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]; exact hpowζ)
    rw [hv.eq_orderOf]
    exact pow_eq_pow_iff_modEq.mp hpowv

  have hσb : σ (B x y) = B x y ^ n σ := hn σ (B x y) hbqk
  have hny : n σ • y ∈ W := hWnsmul y hy (n σ)
  have hσb' : σ (B x y) = B x y ^ (n σ * n σ) := by

    have e1 := hBgal σ hσI x hx y hy
    rw [hWμ x hx σ hσI, hWμ y hy σ hσI, hBl x hx (n σ • y) hny (n σ), hBr x hx y hy (n σ),
      ← pow_mul] at e1
    exact e1.symm
  have hpow : B x y ^ n σ = B x y ^ (n σ * n σ) := hσb.symm.trans hσb'

  obtain ⟨u, hu⟩ : ∃ u : (AlgebraicClosure ℚ)ˣ, (u : AlgebraicClosure ℚ) = B x y := ⟨Units.mk0 _ hb0, rfl⟩
  have hupow : u ^ n σ = u ^ (n σ * n σ) :=
    Units.ext (by rw [Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val, hu]; exact hpow)
  have huqk : u ^ (q ^ k) = 1 :=
    Units.ext (by rw [Units.val_pow_eq_pow_val, hu, Units.val_one]; exact hbqk)
  have hord : orderOf u ∣ q ^ k := orderOf_dvd_of_pow_eq_one huqk
  obtain ⟨j, -, hjeq⟩ := (Nat.dvd_prime_pow hq).mp hord
  have hmodu : n σ ≡ n σ * n σ [MOD orderOf u] := pow_eq_pow_iff_modEq.mp hupow
  rcases Nat.eq_zero_or_pos j with hj0 | hjpos
  · rw [hj0, pow_zero] at hjeq
    have hu1 : u = 1 := orderOf_eq_one_iff.mp hjeq
    rw [← hu, hu1, Units.val_one]
  · exfalso
    rw [hjeq] at hmodu
    have hmodq : n σ ≡ n σ * n σ [MOD q] := Nat.ModEq.of_dvd (dvd_pow_self q hjpos.ne') hmodu

    have h24 : 2 ≡ 2 * 2 [MOD q] := hmod.symm.trans (hmodq.trans (Nat.ModEq.mul hmod hmod))
    have hqd : q ∣ 2 := by
      have := (Nat.modEq_iff_dvd' (by norm_num : 2 ≤ 2 * 2)).mp h24
      simpa using this
    exact hq2 ((Nat.prime_dvd_prime_iff_eq hq Nat.prime_two).mp hqd)
