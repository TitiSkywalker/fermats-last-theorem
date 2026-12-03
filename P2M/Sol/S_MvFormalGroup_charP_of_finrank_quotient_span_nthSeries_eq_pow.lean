import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Subobject.Lattice
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Inverse
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Subobject.FactorThru
import Mathlib.CategoryTheory.Subobject.WellPowered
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
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.AdicCompletion.Completeness
import Mathlib.RingTheory.AdicCompletion.Noetherian
import Mathlib.RingTheory.AdicCompletion.RingHom
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.MvPowerSeries.NoZeroDivisors
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Regular.RegularSequence
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_MvFormalGroup_BasicV2
import Definitions.Def_MvFormalGroup_EndRingV2
import Theorems.Thm_MvPowerSeries_span_range_X_eq_ker_constantCoeff
import P2M.Sol.S_MvPowerSeries_mem_pow_span_X_of_coeff_eq_zero
namespace P2MW.S_MvFormalGroup_charP_of_finrank_quotient_span_nthSeries_eq_pow

set_option autoImplicit false

universe u

noncomputable section

namespace R4CharPOfHeight

open MvPowerSeries

variable {k : Type u} [Field k] {d : ℕ}

def mX (k : Type u) [Field k] (d : ℕ) : Ideal (MvPowerSeries (Fin d) k) :=
  Ideal.span (Set.range (X : Fin d → MvPowerSeries (Fin d) k))

theorem mX_eq_ker : mX k d = RingHom.ker (constantCoeff : MvPowerSeries (Fin d) k →+* k) :=
  MvPowerSeries.span_range_X_eq_ker_constantCoeff d

theorem mem_mX_iff (f : MvPowerSeries (Fin d) k) : f ∈ mX k d ↔ constantCoeff f = 0 := by
  rw [mX_eq_ker, RingHom.mem_ker]

theorem constantCoeff_surjective :
    Function.Surjective (constantCoeff : MvPowerSeries (Fin d) k →+* k) :=
  fun a => ⟨C a, constantCoeff_C a⟩

theorem mX_isMaximal : (mX k d).IsMaximal := by
  rw [mX_eq_ker]
  exact RingHom.ker_isMaximal_of_surjective _ constantCoeff_surjective

theorem mX_eq_maximalIdeal : mX k d = IsLocalRing.maximalIdeal (MvPowerSeries (Fin d) k) :=
  IsLocalRing.eq_maximalIdeal mX_isMaximal

theorem span_le_mX {ι : Type*} (g : ι → MvPowerSeries (Fin d) k)
    (hg : ∀ i, constantCoeff (g i) = 0) : Ideal.span (Set.range g) ≤ mX k d := by
  rw [Ideal.span_le]
  rintro _ ⟨i, rfl⟩
  exact (mem_mX_iff _).2 (hg i)

theorem exists_pow_mX_le (J : Ideal (MvPowerSeries (Fin d) k))
    [hfin : Module.Finite k (MvPowerSeries (Fin d) k ⧸ J)] : ∃ N : ℕ, mX k d ^ N ≤ J := by
  classical
  set R := MvPowerSeries (Fin d) k ⧸ J
  haveI : IsArtinianRing R := IsArtinianRing.of_finite k R
  obtain ⟨N, hN⟩ := (IsArtinianRing.isNilpotent_jacobson_bot (R := R))
  refine ⟨N, ?_⟩
  have hle : (mX k d).map (Ideal.Quotient.mk J) ≤ (⊥ : Ideal R).jacobson := by
    refine le_sInf ?_
    rintro M ⟨-, hM⟩
    haveI := hM
    have hc : (Ideal.comap (Ideal.Quotient.mk J) M).IsMaximal :=
      Ideal.comap_isMaximal_of_surjective _ Ideal.Quotient.mk_surjective
    have hEq : Ideal.comap (Ideal.Quotient.mk J) M = mX k d := by
      rw [IsLocalRing.eq_maximalIdeal hc, mX_eq_maximalIdeal]
    rw [Ideal.map_le_iff_le_comap, hEq]
  have hbot : ((mX k d) ^ N).map (Ideal.Quotient.mk J) = ⊥ := by
    rw [Ideal.map_pow]
    have h := Ideal.pow_right_mono hle N
    rw [hN, Ideal.zero_eq_bot] at h
    exact le_bot_iff.1 h
  rwa [Ideal.map_eq_bot_iff_le_ker, Ideal.mk_ker] at hbot

theorem exists_eq_single_of_degree_eq_one (n : Fin d →₀ ℕ) (hn : n.degree = 1) :
    ∃ i, n = Finsupp.single i 1 := by
  classical
  have hne : n ≠ 0 := by
    intro h
    rw [h, map_zero] at hn
    exact zero_ne_one hn
  obtain ⟨i, hi⟩ : ∃ i, n i ≠ 0 := by
    by_contra h
    push Not at h
    exact hne (Finsupp.ext h)
  refine ⟨i, ?_⟩
  have hi1 : n i = 1 := by
    have := Finsupp.le_degree i n
    rw [hn] at this
    omega
  ext j
  by_cases hj : j = i
  · subst hj
    rw [hi1, Finsupp.single_eq_same]
  · rw [Finsupp.single_eq_of_ne hj]
    by_contra hj0
    have h2 : n i + n j ≤ n.degree := by
      rw [Finsupp.degree_eq_sum]
      calc n i + n j = ∑ l ∈ ({i, j} : Finset (Fin d)), n l := by
            rw [Finset.sum_pair (Ne.symm hj)]
        _ ≤ ∑ l, n l := by
            apply Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
            intro _ _ _
            exact Nat.zero_le _
    rw [hn, hi1] at h2
    omega

def linForm (g : Fin d → MvPowerSeries (Fin d) k) (j : Fin d) : MvPowerSeries (Fin d) k :=
  ∑ i, MvFormalGroup.linearPart g j i • (X i : MvPowerSeries (Fin d) k)

theorem coeff_linForm (g : Fin d → MvPowerSeries (Fin d) k) (j : Fin d) (n : Fin d →₀ ℕ) :
    coeff n (linForm g j) =
      ∑ i, if n = Finsupp.single i 1 then MvFormalGroup.linearPart g j i else 0 := by
  classical
  simp only [linForm, map_sum, map_smul, coeff_X, smul_eq_mul, mul_ite, mul_one, mul_zero]

theorem sub_linForm_mem (g : Fin d → MvPowerSeries (Fin d) k) (hg : ∀ i, constantCoeff (g i) = 0)
    (j : Fin d) : g j - linForm g j ∈ mX k d ^ 2 := by
  classical
  refine MvPowerSeries.mem_pow_span_X_of_coeff_eq_zero 2 _ fun n hn => ?_
  rw [map_sub, coeff_linForm, sub_eq_zero]
  have hcases : n.degree = 0 ∨ n.degree = 1 := by omega
  rcases hcases with h0 | h1
  · rw [Finsupp.degree_eq_zero_iff] at h0
    subst h0
    rw [coeff_zero_eq_constantCoeff_apply, hg]
    symm
    refine Finset.sum_eq_zero fun i _ => ?_
    rw [if_neg]
    intro h
    have h1 : (0 : Fin d →₀ ℕ) i = (Finsupp.single i 1 : Fin d →₀ ℕ) i := by rw [h]
    rw [Finsupp.zero_apply, Finsupp.single_eq_same] at h1
    exact zero_ne_one h1
  · obtain ⟨i₀, rfl⟩ := exists_eq_single_of_degree_eq_one n h1
    have hs : ∀ i, (Finsupp.single i₀ 1 = Finsupp.single i 1) ↔ i₀ = i := fun i =>
      ⟨fun h => Finsupp.single_left_injective one_ne_zero h, fun h => by rw [h]⟩
    simp only [hs, Finset.sum_ite_eq, Finset.mem_univ, if_true]
    rfl

theorem mX_le_sup_sq (g : Fin d → MvPowerSeries (Fin d) k) (hg : ∀ i, constantCoeff (g i) = 0)
    (hu : IsUnit (MvFormalGroup.linearPart g)) :
    mX k d ≤ Ideal.span (Set.range g) ⊔ mX k d ^ 2 := by
  classical
  set L := MvFormalGroup.linearPart g with hL
  set J := Ideal.span (Set.range g)
  have hlin : ∀ j, linForm g j ∈ J ⊔ mX k d ^ 2 := by
    intro j
    have h1 : g j ∈ J ⊔ mX k d ^ 2 := Ideal.mem_sup_left (Ideal.subset_span ⟨j, rfl⟩)
    have h2 : g j - linForm g j ∈ J ⊔ mX k d ^ 2 := Ideal.mem_sup_right (sub_linForm_mem g hg j)
    have := Submodule.sub_mem _ h1 h2
    rwa [sub_sub_cancel] at this
  obtain ⟨Lu, hLu⟩ := hu
  have hinv : (↑Lu⁻¹ : Matrix (Fin d) (Fin d) k) * L = 1 := by rw [← hLu, Units.inv_mul]
  have hX : ∀ l, (X l : MvPowerSeries (Fin d) k) =
      ∑ j, (↑Lu⁻¹ : Matrix (Fin d) (Fin d) k) l j • linForm g j := by
    intro l
    calc (X l : MvPowerSeries (Fin d) k)
        = ∑ i, ((↑Lu⁻¹ : Matrix (Fin d) (Fin d) k) * L) l i • (X i : MvPowerSeries (Fin d) k) := by
          rw [hinv, Finset.sum_eq_single l]
          · rw [Matrix.one_apply_eq, one_smul]
          · intro i _ hi
            rw [Matrix.one_apply_ne (Ne.symm hi), zero_smul]
          · intro h
            exact absurd (Finset.mem_univ l) h
      _ = ∑ i, ∑ j, ((↑Lu⁻¹ : Matrix (Fin d) (Fin d) k) l j * L j i) •
            (X i : MvPowerSeries (Fin d) k) := by
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [Matrix.mul_apply, Finset.sum_smul]
      _ = ∑ j, ∑ i, ((↑Lu⁻¹ : Matrix (Fin d) (Fin d) k) l j * L j i) •
            (X i : MvPowerSeries (Fin d) k) := Finset.sum_comm
      _ = ∑ j, (↑Lu⁻¹ : Matrix (Fin d) (Fin d) k) l j • linForm g j := by
          refine Finset.sum_congr rfl fun j _ => ?_
          rw [linForm, Finset.smul_sum]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [smul_smul]
  rw [mX, Ideal.span_le]
  rintro _ ⟨l, rfl⟩
  rw [SetLike.mem_coe, hX l]
  exact Submodule.sum_mem _ fun j _ => Submodule.smul_of_tower_mem _ _ (hlin j)

theorem mX_le_sup_pow (g : Fin d → MvPowerSeries (Fin d) k) (hg : ∀ i, constantCoeff (g i) = 0)
    (hu : IsUnit (MvFormalGroup.linearPart g)) (n : ℕ) :
    mX k d ≤ Ideal.span (Set.range g) ⊔ mX k d ^ (n + 2) := by
  set J := Ideal.span (Set.range g)
  induction n with
  | zero => exact mX_le_sup_sq g hg hu
  | succ n ih =>
    have hsq : mX k d ^ 2 ≤ J ⊔ mX k d ^ (n + 3) := by
      calc mX k d ^ 2 = mX k d * mX k d := pow_two _
        _ ≤ mX k d * (J ⊔ mX k d ^ (n + 2)) := Ideal.mul_mono_right ih
        _ = mX k d * J ⊔ mX k d ^ (n + 3) := by rw [Ideal.mul_sup, ← pow_succ']
        _ ≤ J ⊔ mX k d ^ (n + 3) := sup_le_sup_right Ideal.mul_le_right _
    calc mX k d ≤ J ⊔ mX k d ^ 2 := mX_le_sup_sq g hg hu
      _ ≤ J ⊔ (J ⊔ mX k d ^ (n + 3)) := sup_le_sup_left hsq _
      _ = J ⊔ mX k d ^ (n + 1 + 2) := by rw [← sup_assoc, sup_idem]

theorem span_eq_mX (g : Fin d → MvPowerSeries (Fin d) k) (hg : ∀ i, constantCoeff (g i) = 0)
    (hu : IsUnit (MvFormalGroup.linearPart g))
    [Module.Finite k (MvPowerSeries (Fin d) k ⧸ Ideal.span (Set.range g))] :
    Ideal.span (Set.range g) = mX k d := by
  refine le_antisymm (span_le_mX g hg) ?_
  obtain ⟨N, hN⟩ := exists_pow_mX_le (Ideal.span (Set.range g))
  calc mX k d ≤ Ideal.span (Set.range g) ⊔ mX k d ^ (N + 2) := mX_le_sup_pow g hg hu N
    _ ≤ Ideal.span (Set.range g) ⊔ mX k d ^ N :=
        sup_le_sup_left (Ideal.pow_le_pow_right (by omega)) _
    _ = Ideal.span (Set.range g) := sup_eq_left.2 hN

def ccAlgHom (k : Type u) [Field k] (d : ℕ) : MvPowerSeries (Fin d) k →ₐ[k] k :=
  { (constantCoeff : MvPowerSeries (Fin d) k →+* k) with
    commutes' := fun a => by
      show constantCoeff (algebraMap k (MvPowerSeries (Fin d) k) a) = a
      rw [MvPowerSeries.algebraMap_apply, Algebra.algebraMap_self, RingHom.id_apply,
        constantCoeff_C] }

theorem finrank_quotient_mX : Module.finrank k (MvPowerSeries (Fin d) k ⧸ mX k d) = 1 := by
  have hker : mX k d = RingHom.ker (ccAlgHom k d) := by
    rw [mX_eq_ker]
    ext f
    simp only [RingHom.mem_ker]
    rfl
  have hsurj : Function.Surjective (ccAlgHom k d) := fun a => ⟨C a, constantCoeff_C a⟩
  let e₁ := Ideal.quotientEquivAlgOfEq k hker
  let e₂ := Ideal.quotientKerAlgEquivOfSurjective hsurj
  rw [(e₁.trans e₂).toLinearEquiv.finrank_eq, Module.finrank_self]

theorem finrank_eq_one_of_isUnit (g : Fin d → MvPowerSeries (Fin d) k)
    (hg : ∀ i, constantCoeff (g i) = 0) (hu : IsUnit (MvFormalGroup.linearPart g))
    [Module.Finite k (MvPowerSeries (Fin d) k ⧸ Ideal.span (Set.range g))] :
    Module.finrank k (MvPowerSeries (Fin d) k ⧸ Ideal.span (Set.range g)) = 1 := by
  rw [(Ideal.quotientEquivAlgOfEq k (span_eq_mX g hg hu)).toLinearEquiv.finrank_eq,
    finrank_quotient_mX]

theorem isUnit_linearPart_nthSeries (F : MvFormalGroup d k) (p : ℕ) (hp : (p : k) ≠ 0) :
    IsUnit (MvFormalGroup.linearPart (F.nthSeries p)) := by
  rw [MvFormalGroup.linearPart_nthSeries, ← Nat.cast_smul_eq_nsmul k,
    ← Algebra.algebraMap_eq_smul_one]
  exact (isUnit_iff_ne_zero.mpr hp).map _

end R4CharPOfHeight

end

open R4CharPOfHeight in
theorem solution
    {k : Type u} [Field k] (p : ℕ) [Fact p.Prime] {d : ℕ} (F : MvFormalGroup d k) (h : ℕ)
    (hh : Module.finrank k
      (MvPowerSeries (Fin d) k ⧸ Ideal.span (Set.range (F.nthSeries p))) = p ^ h)
    (h0 : h ≠ 0) : CharP k p := by
  have hprime : p.Prime := Fact.out
  by_contra hchar
  have hp : (p : k) ≠ 0 := by
    intro h0'
    exact hchar ((CharP.charP_iff_prime_eq_zero hprime).mpr h0')
  haveI : Module.Finite k (MvPowerSeries (Fin d) k ⧸ Ideal.span (Set.range (F.nthSeries p))) := by
    apply Module.finite_of_finrank_pos
    rw [hh]
    exact pow_pos hprime.pos h
  have h1 := finrank_eq_one_of_isUnit (F.nthSeries p) (MvFormalGroup.constantCoeff_nthSeries F p)
    (isUnit_linearPart_nthSeries F p hp)
  rw [hh] at h1
  rcases (Nat.pow_eq_one).mp h1 with h2 | h2
  · exact hprime.one_lt.ne' h2
  · exact h0 h2
