import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.GradedAlgebra.Noetherian
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Ring.SumsOfSquares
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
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
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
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

namespace P2MW.S_Algebra_linearIndepOn_pow_localization_atPrime_of_mem_minimalPrimes_of_dense

set_option autoImplicit false

universe u

namespace B14TR

def PR (k : Type u) [Field k] (p : ℕ) (C : Type u) [CommRing C] [Algebra k C] : Prop :=
  ∀ (n : ℕ) (a : Fin n → k) (y : Fin n → C),
    (∀ d : Fin n → k, ∑ j, d j ^ p * a j = 0 → d = 0) → ∑ j, a j • y j ^ p = 0 → y = 0

variable {k : Type u} [Field k] {p : ℕ}

theorem PR.of_injective {C D : Type u} [CommRing C] [Algebra k C] [CommRing D] [Algebra k D]
    (f : C →ₐ[k] D) (hf : Function.Injective f) (h : PR k p D) : PR k p C := by
  intro n a y hind hsum
  have : (fun j => f (y j)) = 0 := by
    apply h n a _ hind
    have := congrArg f hsum
    rw [map_sum, map_zero] at this
    simpa only [map_smul, map_pow] using this
  funext j
  apply hf
  have hj := congrFun this j
  simp only [Pi.zero_apply] at hj
  rw [hj, Pi.zero_apply, map_zero]

theorem PR.of_dense {B : Type u} [CommRing B] [Algebra k B] (S : Set (PrimeSpectrum B))
    (hdense : ∀ g : B, (∀ 𝔰 ∈ S, g ∈ 𝔰.asIdeal) → g = 0)
    (hS : ∀ 𝔰 ∈ S, PR k p 𝔰.asIdeal.ResidueField) : PR k p B := by
  intro n a y hind hsum
  funext j
  apply hdense
  intro 𝔰 h𝔰
  have h := hS 𝔰 h𝔰 n a (fun j => algebraMap B 𝔰.asIdeal.ResidueField (y j)) hind (by
    have := congrArg (IsScalarTower.toAlgHom k B 𝔰.asIdeal.ResidueField) hsum
    rw [map_sum, map_zero] at this
    simpa only [map_smul, map_pow, IsScalarTower.coe_toAlgHom'] using this)
  have hj := congrFun h j
  simp only [Pi.zero_apply] at hj
  exact Ideal.algebraMap_residueField_eq_zero.mp hj

theorem PR.localization {B : Type u} [CommRing B] [Algebra k B] (hp : 0 < p) (M : Submonoid B)
    (L : Type u) [CommRing L] [Algebra B L] [Algebra k L] [IsScalarTower k B L] [IsLocalization M L]
    (h : PR k p B) : PR k p L := by
  intro n a y hind hsum
  classical
  obtain ⟨u, hu⟩ := IsLocalization.exist_integer_multiples_of_finite M y
  choose b hb using hu

  have h1 : algebraMap B L (∑ j, a j • b j ^ p) = 0 := by
    have e1 : (IsScalarTower.toAlgHom k B L) (∑ j, a j • b j ^ p) =
        ∑ j, algebraMap B L u ^ p * (a j • y j ^ p) := by
      rw [map_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [map_smul, map_pow, IsScalarTower.coe_toAlgHom', hb j, Algebra.smul_def (↑u : B), mul_pow, ← mul_smul_comm]
    rw [IsScalarTower.coe_toAlgHom'] at e1
    rw [e1, ← Finset.mul_sum, hsum, mul_zero]
  obtain ⟨v, hv⟩ := (IsLocalization.map_eq_zero_iff M L _).mp h1
  have h2 : ∑ j, a j • ((v : B) * b j) ^ p = 0 := by
    have e2 : ∀ j, a j • ((v : B) * b j) ^ p = (v : B) ^ p * (a j • b j ^ p) := by
      intro j; rw [mul_pow, ← mul_smul_comm]
    simp only [e2]
    rw [← Finset.mul_sum]
    calc (v : B) ^ p * ∑ j, a j • b j ^ p = (v : B) ^ (p - 1) * ((v : B) * ∑ j, a j • b j ^ p) := by
          rw [← mul_assoc, ← pow_succ, Nat.sub_add_cancel hp]
      _ = 0 := by rw [hv, mul_zero]
  have h3 := h n a (fun j => (v : B) * b j) hind h2
  funext j
  have hj : (v : B) * b j = 0 := congrFun h3 j
  have : algebraMap B L v * algebraMap B L (b j) = 0 := by rw [← map_mul, hj, map_zero]
  rw [hb j, Algebra.smul_def (↑u : B), (IsLocalization.map_units L v).mul_right_eq_zero,
    (IsLocalization.map_units L u).mul_right_eq_zero] at this
  exact this

theorem PR.of_field (K : Type u) [Field K] [Algebra k K] (hp : p.Prime) [CharP K p]
    (HK : ∀ t : Finset K, LinearIndepOn k _root_.id (t : Set K) → LinearIndepOn k (· ^ p) (t : Set K)) :
    PR k p K := by
  intro n a y hind hsum
  classical
  haveI : Fact p.Prime := ⟨hp⟩

  let V : Submodule k K := Submodule.span k (Set.range y)
  haveI : Module.Finite k V := Module.Finite.span_of_finite k (Set.finite_range y)
  let bV := Module.finBasis k V
  let w : Fin (Module.finrank k V) → K := fun i => (bV i : K)
  have hw : LinearIndependent k w := bV.linearIndependent.map' V.subtype (Submodule.ker_subtype V)
  have hwinj : Function.Injective w := hw.injective

  have hwp : LinearIndependent k (fun i => w i ^ p) := by
    have h1 : LinearIndepOn k _root_.id ((Finset.univ.image w : Finset K) : Set K) := by
      rw [Finset.coe_image, Finset.coe_univ, Set.image_univ]
      exact hw.linearIndepOn_id
    have h2 := HK _ h1
    rw [Finset.coe_image, Finset.coe_univ, Set.image_univ, linearIndepOn_range_iff hwinj] at h2
    exact h2

  have hyV : ∀ j, y j ∈ V := fun j => Submodule.subset_span ⟨j, rfl⟩
  let μ : Fin n → Fin (Module.finrank k V) → k := fun j i => bV.repr ⟨y j, hyV j⟩ i
  have hy : ∀ j, y j = ∑ i, μ j i • w i := by
    intro j
    have := bV.sum_repr ⟨y j, hyV j⟩
    have := congrArg (fun v : V => (v : K)) this
    simp only [Submodule.coe_sum, Submodule.coe_smul] at this
    exact this.symm

  have hyp : ∀ j, y j ^ p = ∑ i, μ j i ^ p • w i ^ p := by
    intro j
    rw [hy j, sum_pow_char]
    simp only [smul_pow]
  have hsum' : ∑ i, (∑ j, a j * μ j i ^ p) • w i ^ p = 0 := by
    rw [← hsum]
    simp only [hyp, Finset.smul_sum, smul_smul, Finset.sum_smul]
    rw [Finset.sum_comm]
  have hcoef : ∀ i, ∑ j, a j * μ j i ^ p = 0 := Fintype.linearIndependent_iff.mp hwp _ hsum'
  have hμ : ∀ j i, μ j i = 0 := by
    intro j i
    have := hind (fun j => μ j i) (by simpa only [mul_comm] using hcoef i)
    exact congrFun this j
  funext j
  rw [Pi.zero_apply, hy j]
  simp only [hμ, zero_smul, Finset.sum_const_zero]

theorem linearIndepOn_pow_of_PR (L : Type u) [Field L] [Algebra k L] (hp : p.Prime) [ExpChar k p] [CharP L p]
    (h : PR k p L) (t : Finset L) (ht : LinearIndepOn k _root_.id (t : Set L)) :
    LinearIndepOn k (· ^ p) (t : Set L) := by
  classical
  haveI : Fact p.Prime := ⟨hp⟩
  unfold LinearIndepOn at ht ⊢
  rw [Fintype.linearIndependent_iff] at ht ⊢
  intro g hg

  let K₀ : Subfield k := (frobenius k p).fieldRange
  let W : Submodule K₀ k := Submodule.span K₀ (Set.range g)
  haveI : Module.Finite K₀ W := Module.Finite.span_of_finite K₀ (Set.finite_range g)
  let bW := Module.finBasis K₀ W
  let aW : Fin (Module.finrank K₀ W) → k := fun m => (bW m : k)
  have hind : ∀ d : Fin (Module.finrank K₀ W) → k, ∑ m, d m ^ p * aW m = 0 → d = 0 := by
    intro d hd
    have hd' : ∑ m, (⟨d m ^ p, RingHom.mem_fieldRange_self (f := frobenius k p) (d m)⟩ : K₀) • bW m = 0 := by
      apply Subtype.ext
      rw [Submodule.coe_sum, Submodule.coe_zero]
      simp only [Submodule.coe_smul] at hd ⊢
      exact hd
    have := Fintype.linearIndependent_iff.mp bW.linearIndependent _ hd'
    funext m
    have hm := congrArg Subtype.val (this m)
    exact pow_eq_zero_iff hp.ne_zero |>.mp hm
  have hgW : ∀ x, g x ∈ W := fun x => Submodule.subset_span ⟨x, rfl⟩
  let κ : ↥(t : Set L) → Fin (Module.finrank K₀ W) → K₀ := fun x m => bW.repr ⟨g x, hgW x⟩ m
  have hgexp : ∀ x, g x = ∑ m, (κ x m : k) * aW m := by
    intro x
    have := bW.sum_repr ⟨g x, hgW x⟩
    have := congrArg (fun v : W => (v : k)) this
    simp only [Submodule.coe_sum, Submodule.coe_smul] at this
    exact this.symm

  have hκ : ∀ x m, ∃ e : k, e ^ p = (κ x m : k) := by
    intro x m
    obtain ⟨e, he⟩ := RingHom.mem_fieldRange.mp (κ x m).2
    exact ⟨e, by rw [← he, frobenius_def]⟩
  choose e he using hκ

  have hY : ∑ m, aW m • (∑ x, e x m • (x : L)) ^ p = 0 := by
    rw [← hg]
    simp only [sum_pow_char, smul_pow, Finset.smul_sum, smul_smul, hgexp, Finset.sum_smul, he]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun m _ => ?_
    rw [mul_comm]
  have hzero := h _ aW (fun m => ∑ x, e x m • (x : L)) hind hY
  have he0 : ∀ x m, e x m = 0 := by
    intro x m
    have hm : ∑ x, e x m • (x : L) = 0 := congrFun hzero m
    exact ht (fun x => e x m) hm x
  intro x
  rw [hgexp x]
  refine Finset.sum_eq_zero fun m _ => ?_
  rw [← he x m, he0 x m, zero_pow hp.ne_zero, zero_mul]

end B14TR

open B14TR

theorem solution
    {k : Type u} [Field k] {B : Type u} [CommRing B] [Algebra k B] [Algebra.FiniteType k B] [IsReduced B]
    (p : ℕ) (hp : p.Prime) [ExpChar k p]
    (S : Set (PrimeSpectrum B))
    (hdense : ∀ g : B, (∀ 𝔰 ∈ S, g ∈ 𝔰.asIdeal) → g = 0)
    (hsep : ∀ 𝔰 ∈ S, ∃ (K : Type u) (_ : Field K) (_ : Algebra k K),
      (∀ t : Finset K, LinearIndepOn k _root_.id (t : Set K) → LinearIndepOn k (· ^ p) (t : Set K)) ∧
      Nonempty (𝔰.asIdeal.ResidueField →ₐ[k] K))
    (𝔮 : Ideal B) [𝔮.IsPrime] (h𝔮 : 𝔮 ∈ minimalPrimes B)
    (s : Finset (Localization.AtPrime 𝔮)) (hs : LinearIndepOn k _root_.id (s : Set (Localization.AtPrime 𝔮))) :
    LinearIndepOn k (· ^ p) (s : Set (Localization.AtPrime 𝔮)) := by
  classical

  haveI : CharP k p := by
    obtain h0 | ⟨p', hp', hc⟩ := CharP.exists' k
    · have h1 : 1 = p := ExpChar.eq (@ExpChar.zero k _ h0) ‹ExpChar k p›
      exact absurd h1 hp.one_lt.ne
    · have h1 : p' = p := ExpChar.eq (@ExpChar.prime k _ p' hp'.out hc) ‹ExpChar k p›
      exact h1 ▸ hc

  have hRS : ∀ 𝔰 ∈ S, PR k p 𝔰.asIdeal.ResidueField := by
    intro 𝔰 h𝔰
    obtain ⟨K, iF, iA, hK, ⟨φ⟩⟩ := hsep 𝔰 h𝔰
    letI := iF; letI := iA
    haveI : CharP K p := charP_of_injective_algebraMap (algebraMap k K).injective p
    exact PR.of_injective φ φ.toRingHom.injective (PR.of_field K hp hK)
  have hRB : PR k p B := PR.of_dense S hdense hRS
  have hRL : PR k p (Localization.AtPrime 𝔮) := PR.localization hp.pos 𝔮.primeCompl _ hRB

  have hrad : ((⊥ : Ideal B).map (algebraMap B (Localization.AtPrime 𝔮))).radical =
      𝔮.map (algebraMap B (Localization.AtPrime 𝔮)) :=
    IsLocalization.AtPrime.radical_map_of_mem_minimalPrimes (A := Localization.AtPrime 𝔮) 𝔮 ⊥ h𝔮
  have hmax : IsLocalRing.maximalIdeal (Localization.AtPrime 𝔮) = ⊥ := by
    rw [← Localization.AtPrime.map_eq_maximalIdeal, ← hrad, Ideal.map_bot]
    exact nilradical_eq_zero (Localization.AtPrime 𝔮)
  have hfield : IsField (Localization.AtPrime 𝔮) := IsLocalRing.isField_iff_maximalIdeal_eq.mpr hmax
  letI : Field (Localization.AtPrime 𝔮) := hfield.toField
  haveI : CharP (Localization.AtPrime 𝔮) p :=
    charP_of_injective_algebraMap (algebraMap k (Localization.AtPrime 𝔮)).injective p
  exact linearIndepOn_pow_of_PR (Localization.AtPrime 𝔮) hp hRL s hs

end S_Algebra_linearIndepOn_pow_localization_atPrime_of_mem_minimalPrimes_of_dense
end P2MW

-- merged from Theorems/Thm_Algebra_linearIndepOn_pow_localization_atPrime_of_mem_minimalPrimes_of_dense.lean
section
set_option autoImplicit false

universe u

theorem Algebra.linearIndepOn_pow_localization_atPrime_of_mem_minimalPrimes_of_dense
    {k : Type u} [Field k] {B : Type u} [CommRing B] [Algebra k B] [Algebra.FiniteType k B] [IsReduced B]
    (p : ℕ) (hp : p.Prime) [ExpChar k p]
    (S : Set (PrimeSpectrum B))
    (hdense : ∀ g : B, (∀ 𝔰 ∈ S, g ∈ 𝔰.asIdeal) → g = 0)
    (hsep : ∀ 𝔰 ∈ S, ∃ (K : Type u) (_ : Field K) (_ : Algebra k K),
      (∀ t : Finset K, LinearIndepOn k _root_.id (t : Set K) → LinearIndepOn k (· ^ p) (t : Set K)) ∧
      Nonempty (𝔰.asIdeal.ResidueField →ₐ[k] K))
    (𝔮 : Ideal B) [𝔮.IsPrime] (h𝔮 : 𝔮 ∈ minimalPrimes B)
    (s : Finset (Localization.AtPrime 𝔮)) (hs : LinearIndepOn k _root_.id (s : Set (Localization.AtPrime 𝔮))) :
    LinearIndepOn k (· ^ p) (s : Set (Localization.AtPrime 𝔮)) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_linearIndepOn_pow_localization_atPrime_of_mem_minimalPrimes_of_dense.solution

end
