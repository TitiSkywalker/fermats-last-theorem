import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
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
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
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
import Definitions.Def_AlgebraicCurve_IsCurveOver
import Theorems.Thm_AlgebraicCurve_Pic0_mem_closure_mk_single_sub_single
import Theorems.Thm_AlgebraicCurve_Place_exists_forall_ord_eq
namespace P2MW.S_AlgebraicCurve_Pic0_mem_closure_mk_single_sub_single_of_notMem

set_option autoImplicit false

open AlgebraicCurve

set_option maxHeartbeats 3200000 in
theorem solution
    {K : Type*} [Field K] [IsAlgClosed K] {F : Type*} [Field F] [Algebra K F]
    [Algebra.EssFiniteType K F] [IsCurveOver K F]
    (S : Finset (Place K F)) (V₀ : Place K F) (hV₀ : V₀ ∉ S) (x : Pic0 K F) :
    x ∈ AddSubgroup.closure
      {y : Pic0 K F | ∃ (V : Place K F) (_ : V ∉ S)
        (h : Finsupp.single V (1 : ℤ) - Finsupp.single V₀ 1 ∈ Divisor.degZero (K := K) (F := F)),
        y = Pic0.mk ⟨Finsupp.single V (1 : ℤ) - Finsupp.single V₀ 1, h⟩} := by
  classical
  have hdeg1 : ∀ v : Place K F, v.deg = 1 := IsCurveOver.deg_eq_one_of_isAlgClosed
  haveI : HasPrincipalDivisors K F := IsCurveOver.hasPrincipalDivisors
  set G : Set (Pic0 K F) := {y : Pic0 K F | ∃ (V : Place K F) (_ : V ∉ S)
        (h : Finsupp.single V (1 : ℤ) - Finsupp.single V₀ 1 ∈ Divisor.degZero (K := K) (F := F)),
        y = Pic0.mk ⟨Finsupp.single V (1 : ℤ) - Finsupp.single V₀ 1, h⟩} with hG

  have hgen_mem : ∀ V : Place K F, Finsupp.single V (1 : ℤ) - Finsupp.single V₀ 1 ∈ Divisor.degZero (K := K) (F := F) := by
    intro V
    rw [Divisor.mem_degZero, map_sub, Divisor.degree_single, Divisor.degree_single, hdeg1, hdeg1]
    simp
  have hgen : ∀ V : Place K F, V ∉ S →
      Pic0.mk ⟨Finsupp.single V (1 : ℤ) - Finsupp.single V₀ 1, hgen_mem V⟩ ∈ AddSubgroup.closure G :=
    fun V hV => AddSubgroup.subset_closure ⟨V, hV, hgen_mem V, rfl⟩

  have key : ∀ (D : Divisor K F) (hD : D ∈ Divisor.degZero (K := K) (F := F)),
      (∀ v ∈ S, D v = 0) → Pic0.mk ⟨D, hD⟩ ∈ AddSubgroup.closure G := by
    intro D hD hS

    have hsum : (∑ v ∈ D.support, D v) = 0 := by
      have h := hD
      rw [Divisor.mem_degZero] at h
      have : Divisor.degree D = ∑ v ∈ D.support, D v := by
        conv_lhs => rw [← Finsupp.sum_single D]
        rw [Finsupp.sum, map_sum]
        refine Finset.sum_congr rfl fun v _ => ?_
        rw [Divisor.degree_single, hdeg1]; simp
      rw [← this, h]
    have h1 : ∑ v ∈ D.support, D v • Finsupp.single v (1 : ℤ) = D := by
      conv_rhs => rw [← Finsupp.sum_single D]
      rw [Finsupp.sum]
      exact Finset.sum_congr rfl fun v _ => Finsupp.smul_single_one v (D v)
    have hDiv : ∑ v ∈ D.support, D v • (Finsupp.single v (1 : ℤ) - Finsupp.single V₀ 1) = D := by
      have h2 : ∑ v ∈ D.support, D v • (Finsupp.single v (1 : ℤ) - Finsupp.single V₀ 1) =
          ∑ v ∈ D.support, D v • Finsupp.single v (1 : ℤ) - (∑ v ∈ D.support, D v) • Finsupp.single V₀ 1 := by
        rw [Finset.sum_smul, ← Finset.sum_sub_distrib]
        exact Finset.sum_congr rfl fun v _ => smul_sub _ _ _
      rw [h2, hsum, zero_smul, sub_zero, h1]
    have hDeq : (⟨D, hD⟩ : Divisor.degZero (K := K) (F := F)) =
        ∑ v ∈ D.support, D v • (⟨Finsupp.single v (1 : ℤ) - Finsupp.single V₀ 1, hgen_mem v⟩ : Divisor.degZero (K := K) (F := F)) := by
      apply Subtype.ext
      rw [AddSubgroup.val_finset_sum]
      simp only [AddSubgroupClass.coe_zsmul]
      exact hDiv.symm
    rw [hDeq]
    show QuotientAddGroup.mk _ ∈ _
    rw [QuotientAddGroup.mk_sum]
    refine AddSubgroup.sum_mem _ fun v hv => ?_
    rw [QuotientAddGroup.mk_zsmul]
    have hvS : v ∉ S := fun hvS => (Finsupp.mem_support_iff.mp hv) (hS v hvS)
    exact AddSubgroup.zsmul_mem _ (hgen v hvS) _

  have hall := AlgebraicCurve.Pic0.mem_closure_mk_single_sub_single hdeg1 V₀ x
  refine (AddSubgroup.closure_le (AddSubgroup.closure G)).mpr ?_ hall
  rintro _ ⟨V, hVdeg, rfl⟩
  by_cases hVS : V ∉ S
  · exact hgen V hVS
  push_neg at hVS

  obtain ⟨f, hf0, hford⟩ := AlgebraicCurve.Place.exists_forall_ord_eq S (fun w => if w = V then 1 else 0)
  obtain ⟨Pf, hPf, hPfdeg⟩ := HasPrincipalDivisors.exists_divisor (K := K) f hf0
  have hPfmem : Pf ∈ Divisor.degZero (K := K) (F := F) := hPfdeg
  have hPfpr : Pic0.mk (⟨Pf, hPfmem⟩ : Divisor.degZero (K := K) (F := F)) = 0 := by
    show QuotientAddGroup.mk _ = 0
    rw [QuotientAddGroup.eq_zero_iff]
    exact ⟨f, hf0, hPf⟩

  have hD'mem : Finsupp.single V (1 : ℤ) - Finsupp.single V₀ 1 - Pf ∈ Divisor.degZero (K := K) (F := F) :=
    sub_mem (hgen_mem V) hPfmem
  have hD'S : ∀ w ∈ S, (Finsupp.single V (1 : ℤ) - Finsupp.single V₀ 1 - Pf : Divisor K F) w = 0 := by
    intro w hw
    have hwV₀ : w ≠ V₀ := fun h => hV₀ (h ▸ hw)
    rw [Finsupp.sub_apply, Finsupp.sub_apply, hPf w, hford w hw]
    by_cases hwV : w = V
    · subst hwV
      simp [Finsupp.single_apply, hwV₀, hwV₀.symm]
    · simp [Finsupp.single_apply, hwV, Ne.symm hwV, hwV₀, hwV₀.symm]
  have hsplit : (⟨Finsupp.single V (1 : ℤ) - Finsupp.single V₀ 1, hVdeg⟩ : Divisor.degZero (K := K) (F := F)) =
      ⟨Finsupp.single V (1 : ℤ) - Finsupp.single V₀ 1 - Pf, hD'mem⟩ + ⟨Pf, hPfmem⟩ := by
    apply Subtype.ext
    simp
  rw [hsplit, Pic0.mk_add, hPfpr, add_zero]
  exact key _ hD'mem hD'S

