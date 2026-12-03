import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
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

namespace P2MW.S_IsCyclotomicExtension_exists_int_dvd_pow_totient_and_algebraMap_eq_discr_powerBasis

set_option autoImplicit false

open Polynomial Algebra IsCyclotomicExtension

universe u v

namespace C2

theorem isIntegral_aeval_int {L : Type v} [CommRing L] {ζ : L} (hζi : IsIntegral ℤ ζ) (g : ℤ[X]) : IsIntegral ℤ (aeval ζ g) := by
  have hmem : aeval ζ g ∈ Algebra.adjoin ℤ ({ζ} : Set L) := Polynomial.aeval_mem_adjoin_singleton ℤ ζ
  haveI : Algebra.IsIntegral ℤ (Algebra.adjoin ℤ ({ζ} : Set L)) :=
    Algebra.IsIntegral.adjoin (fun x hx => by rw [Set.mem_singleton_iff.mp hx]; exact hζi)
  have h : IsIntegral ℤ (⟨aeval ζ g, hmem⟩ : Algebra.adjoin ℤ ({ζ} : Set L)) := Algebra.IsIntegral.isIntegral _
  exact h.map (Algebra.adjoin ℤ ({ζ} : Set L)).val

theorem prod_embeddings_aeval_eq {K : Type u} {L : Type v} [Field K] [Field L] [Algebra K L] {n : ℕ} [NeZero n]
    [IsCyclotomicExtension {n} K L] [FiniteDimensional K L] {ζ : L} (hζ : IsPrimitiveRoot ζ n) (hirr : Irreducible (cyclotomic n K))
    (E : Type*) [Field E] [Algebra K E] (g : ℤ[X]) :
    (∏ σ : L →ₐ[K] E, σ (aeval ζ g)) = ∏ μ ∈ primitiveRoots n E, aeval μ g := by
  classical
  let e := hζ.embeddingsEquivPrimitiveRoots E hirr
  rw [← Finset.prod_coe_sort (primitiveRoots n E)]
  refine Fintype.prod_equiv e _ _ fun σ => ?_
  rw [IsPrimitiveRoot.embeddingsEquivPrimitiveRoots_apply_coe]
  show σ.toRingHom.toIntAlgHom (aeval ζ g) = _
  rw [← Polynomial.aeval_algHom_apply]
  rfl

theorem exists_int_norm_aeval {K : Type u} {L : Type v} [Field K] [CharZero K] [Field L] [Algebra K L] {n : ℕ} [NeZero n]
    [IsCyclotomicExtension {n} K L] {ζ : L} (hζ : IsPrimitiveRoot ζ n) (hirr : Irreducible (cyclotomic n K))
    (L₀ : Type) [Field L₀] [Algebra ℚ L₀] [IsCyclotomicExtension {n} ℚ L₀] {ζ₀ : L₀} (hζ₀ : IsPrimitiveRoot ζ₀ n) (g : ℤ[X]) :
    ∃ D : ℤ, algebraMap ℤ K D = Algebra.norm K (aeval ζ g) ∧
      algebraMap ℤ ℚ D = Algebra.norm ℚ (aeval ζ₀ g) := by
  classical
  haveI : FiniteDimensional K L := IsCyclotomicExtension.finiteDimensional {n} K L
  haveI : Algebra.IsSeparable K L := IsCyclotomicExtension.isSeparable {n} K L
  have hirr₀ : Irreducible (cyclotomic n ℚ) := cyclotomic.irreducible_rat (NeZero.pos n)
  haveI : FiniteDimensional ℚ L₀ := IsCyclotomicExtension.finiteDimensional {n} ℚ L₀
  haveI : Algebra.IsSeparable ℚ L₀ := IsCyclotomicExtension.isSeparable {n} ℚ L₀

  have hint : IsIntegral ℤ (Algebra.norm ℚ (aeval ζ₀ g)) :=
    Algebra.isIntegral_norm ℚ (isIntegral_aeval_int (hζ₀.isIntegral (NeZero.pos n)) g)
  obtain ⟨D, hD⟩ := IsIntegrallyClosed.isIntegral_iff.mp hint
  refine ⟨D, ?_, hD⟩

  let E := AlgebraicClosure L
  haveI : CharZero E := charZero_of_injective_algebraMap (algebraMap K E).injective
  apply (algebraMap K E).injective
  have h1 : algebraMap K E (Algebra.norm K (aeval ζ g)) = ∏ μ ∈ primitiveRoots n E, aeval μ g := by
    rw [Algebra.norm_eq_prod_embeddings K E]
    convert prod_embeddings_aeval_eq hζ hirr E g <;> first | rfl | exact Subsingleton.elim _ _
  have h2 : algebraMap ℚ E (Algebra.norm ℚ (aeval ζ₀ g)) = ∏ μ ∈ primitiveRoots n E, aeval μ g := by
    rw [Algebra.norm_eq_prod_embeddings ℚ E]
    convert prod_embeddings_aeval_eq hζ₀ hirr₀ E g <;> first | rfl | exact Subsingleton.elim _ _
  rw [h1, ← h2, ← hD, eq_intCast, eq_intCast, map_intCast, map_intCast]

theorem exists_int_dvd_pow_totient_and_algebraMap_eq_discr
    {K : Type u} {L : Type v} [Field K] [CharZero K] [Field L] [Algebra K L] {n : ℕ} [NeZero n]
    [IsCyclotomicExtension {n} K L] {ζ : L} (hζ : IsPrimitiveRoot ζ n) (hirr : Irreducible (cyclotomic n K)) :
    ∃ D : ℤ, D ∣ (n : ℤ) ^ n.totient ∧
      algebraMap ℤ K D = Algebra.discr K (fun i : Fin (hζ.powerBasis K).dim => (hζ.powerBasis K).gen ^ (i : ℕ)) := by
  classical
  haveI : FiniteDimensional K L := IsCyclotomicExtension.finiteDimensional {n} K L
  haveI : Algebra.IsSeparable K L := IsCyclotomicExtension.isSeparable {n} K L
  have hn : 0 < n := NeZero.pos n

  let L₀ := CyclotomicField n ℚ
  haveI hcyc : IsCyclotomicExtension {n} ℚ L₀ := CyclotomicField.isCyclotomicExtension n ℚ
  let ζ₀ : L₀ := zeta n ℚ L₀
  have hζ₀ : IsPrimitiveRoot ζ₀ n := zeta_spec n ℚ L₀
  have hirr₀ : Irreducible (cyclotomic n ℚ) := cyclotomic.irreducible_rat hn
  haveI : FiniteDimensional ℚ L₀ := IsCyclotomicExtension.finiteDimensional {n} ℚ L₀
  haveI : Algebra.IsSeparable ℚ L₀ := IsCyclotomicExtension.isSeparable {n} ℚ L₀

  set Φ := cyclotomic n ℤ with hΦ
  set g₁ := derivative Φ with hg₁
  set g₂ := ∏ d ∈ n.properDivisors, cyclotomic d ℤ with hg₂
  have hprod : g₂ * Φ = X ^ n - 1 := by
    rw [hg₂, hΦ, mul_comm, ← prod_cyclotomic_eq_X_pow_sub_one hn ℤ, ← Nat.cons_self_properDivisors hn.ne', Finset.prod_cons]
  have hder : derivative g₂ * Φ + g₂ * g₁ = C (n : ℤ) * X ^ (n - 1) := by
    rw [hg₁, ← derivative_mul, hprod, derivative_sub, derivative_X_pow, derivative_one, sub_zero]

  have hΦζ₀ : aeval ζ₀ Φ = 0 := by
    have h := hζ₀.isRoot_cyclotomic hn
    rw [IsRoot.def, ← map_cyclotomic_int n L₀, eval_map, ← algebraMap_int_eq, ← aeval_def] at h
    exact h
  have key₀ : aeval ζ₀ g₂ * aeval ζ₀ g₁ = (n : L₀) * ζ₀ ^ (n - 1) := by
    have h := congrArg (aeval ζ₀) hder
    rw [map_add, map_mul, map_mul, hΦζ₀, mul_zero, zero_add, map_mul, aeval_C, aeval_X_pow, map_natCast] at h
    exact h

  obtain ⟨D₁, hD₁K, hD₁ℚ⟩ := exists_int_norm_aeval hζ hirr L₀ hζ₀ g₁
  obtain ⟨D₂, -, hD₂ℚ⟩ := exists_int_norm_aeval hζ hirr L₀ hζ₀ g₂
  obtain ⟨D₀, -, hD₀ℚ⟩ := exists_int_norm_aeval hζ hirr L₀ hζ₀ X
  rw [aeval_X] at hD₀ℚ
  have hfin₀ : Module.finrank ℚ L₀ = n.totient := IsCyclotomicExtension.finrank L₀ hirr₀
  have hcast : ∀ D : ℤ, (D : ℚ) = algebraMap ℤ ℚ D := fun D => (eq_intCast _ _).symm
  have hnormrel : Algebra.norm ℚ (aeval ζ₀ g₂) * Algebra.norm ℚ (aeval ζ₀ g₁) = (n : ℚ) ^ n.totient * Algebra.norm ℚ ζ₀ ^ (n - 1) := by
    have h := congrArg (Algebra.norm ℚ) key₀
    rw [map_mul, map_mul, map_pow] at h
    rw [h, ← hfin₀]
    congr 1
    have : (n : L₀) = algebraMap ℚ L₀ (n : ℚ) := by rw [map_natCast]
    rw [this, Algebra.norm_algebraMap]
  have hrel : D₂ * D₁ = (n : ℤ) ^ n.totient * D₀ ^ (n - 1) := by
    apply Int.cast_injective (α := ℚ)
    rw [Int.cast_mul, Int.cast_mul, Int.cast_pow, Int.cast_pow, Int.cast_natCast, hcast, hcast, hcast, hD₂ℚ, hD₁ℚ, hD₀ℚ]
    exact hnormrel

  have hD₀u : IsUnit D₀ := by
    have h1 : (D₀ : ℚ) ^ n = 1 := by
      rw [hcast, hD₀ℚ, ← map_pow, hζ₀.pow_eq_one, map_one]
    have h2 : D₀ ^ n = 1 := by exact_mod_cast h1
    exact IsUnit.of_pow_eq_one h2 hn.ne'
  have hdvd : D₁ ∣ (n : ℤ) ^ n.totient := by
    have : D₁ ∣ (n : ℤ) ^ n.totient * D₀ ^ (n - 1) := ⟨D₂, by rw [← hrel, mul_comm]⟩
    exact (IsUnit.dvd_mul_right (hD₀u.pow _)).mp this

  have hdisc : Algebra.discr K (fun i : Fin (hζ.powerBasis K).dim => (hζ.powerBasis K).gen ^ (i : ℕ)) =
      (-1) ^ (n.totient * (n.totient - 1) / 2) * algebraMap ℤ K D₁ := by
    rw [← PowerBasis.coe_basis, Algebra.discr_powerBasis_eq_norm, IsCyclotomicExtension.finrank L hirr, hD₁K]
    congr 2
    rw [IsPrimitiveRoot.powerBasis_gen, ← hζ.minpoly_eq_cyclotomic_of_irreducible hirr, ← map_cyclotomic_int,
      derivative_map, ← algebraMap_int_eq, aeval_map_algebraMap]
  refine ⟨(-1) ^ (n.totient * (n.totient - 1) / 2) * D₁, ?_, ?_⟩
  · exact (IsUnit.mul_left_dvd (isUnit_one.neg.pow _)).mpr hdvd
  · rw [hdisc, map_mul, map_pow, map_neg, map_one]

end C2

theorem solution
    {K : Type u} {L : Type v} [Field K] [CharZero K] [Field L] [Algebra K L] {n : ℕ} [NeZero n]
    [IsCyclotomicExtension {n} K L] {ζ : L} (hζ : IsPrimitiveRoot ζ n) (hirr : Irreducible (cyclotomic n K)) :
    ∃ D : ℤ, D ∣ (n : ℤ) ^ n.totient ∧
      algebraMap ℤ K D = Algebra.discr K (fun i : Fin (hζ.powerBasis K).dim => (hζ.powerBasis K).gen ^ (i : ℕ)) := by
  exact C2.exists_int_dvd_pow_totient_and_algebraMap_eq_discr hζ hirr

end S_IsCyclotomicExtension_exists_int_dvd_pow_totient_and_algebraMap_eq_discr_powerBasis
end P2MW

-- merged from Theorems/Thm_IsCyclotomicExtension_exists_int_dvd_pow_totient_and_algebraMap_eq_discr_powerBasis.lean
section
set_option autoImplicit false

open Polynomial

universe u v

theorem IsCyclotomicExtension.exists_int_dvd_pow_totient_and_algebraMap_eq_discr_powerBasis
    {K : Type u} {L : Type v} [Field K] [CharZero K] [Field L] [Algebra K L] {n : ℕ} [NeZero n]
    [IsCyclotomicExtension {n} K L] {ζ : L} (hζ : IsPrimitiveRoot ζ n) (hirr : Irreducible (cyclotomic n K)) :
    ∃ D : ℤ, D ∣ (n : ℤ) ^ n.totient ∧
      algebraMap ℤ K D = Algebra.discr K (fun i : Fin (hζ.powerBasis K).dim => (hζ.powerBasis K).gen ^ (i : ℕ)) := by p2m_exact_reverting @_root_.P2MW.S_IsCyclotomicExtension_exists_int_dvd_pow_totient_and_algebraMap_eq_discr_powerBasis.solution

end
