import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Group.Action.Pointwise.Finset
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Homotopy.Contractible
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_LaurentCoeff
import P2M.Util
namespace P2MW.S_ModularCurve_mem_of_coeffMap_mem_adjoin_image_of_ringHom

set_option autoImplicit false

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "coeffMap coeffMap_coeff"
p2m_open "ModularCurve"
namespace CoeffDescent

variable {K L : Type*} [Field K] [Field L] (ι : K →+* L)

omit [Field K] [Field L] in
theorem coeffMap_injective' {K L : Type*} [Field K] [Field L] (ι : K →+* L) :
    Function.Injective (coeffMap ι) := by
  intro x y h
  ext n
  have := congrArg (fun z => HahnSeries.coeff z n) h
  simpa [coeffMap_coeff] using ι.injective this

theorem coeff_finset_sum {M : Type*} (s : Finset M) (f : M → LaurentSeries L) (n : ℤ) :
    (∑ i ∈ s, f i).coeff n = ∑ i ∈ s, (f i).coeff n := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih => simp [Finset.sum_insert ha, ih]

theorem coeff_finset_sumK {M : Type*} (s : Finset M) (f : M → LaurentSeries K) (n : ℤ) :
    (∑ i ∈ s, f i).coeff n = ∑ i ∈ s, (f i).coeff n := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih => simp [Finset.sum_insert ha, ih]

omit [Field K] in
theorem C_eq_algebraMap'' {L : Type*} [Field L] (c : L) : HahnSeries.C c = algebraMap L (LaurentSeries L) c := by
  first
    | rfl
    | exact (HahnSeries.ofPowerSeries_C (Γ := ℤ) (R := L) c).symm

theorem mul_mem_span (F : IntermediateField K (LaurentSeries K)) {a b : LaurentSeries L}
    (ha : a ∈ Submodule.span L (coeffMap ι '' (F : Set (LaurentSeries K))))
    (hb : b ∈ Submodule.span L (coeffMap ι '' (F : Set (LaurentSeries K)))) :
    a * b ∈ Submodule.span L (coeffMap ι '' (F : Set (LaurentSeries K))) := by
  induction ha using Submodule.span_induction with
  | mem u hu =>
    induction hb using Submodule.span_induction with
    | mem v hv =>
      obtain ⟨f, hf, rfl⟩ := hu
      obtain ⟨g, hg, rfl⟩ := hv
      exact Submodule.subset_span ⟨f * g, F.mul_mem hf hg, map_mul _ f g⟩
    | zero => rw [mul_zero]; exact zero_mem _
    | add v w _ _ hv hw => rw [mul_add]; exact add_mem hv hw
    | smul c v _ hv =>
      rw [← HahnSeries.C_mul_eq_smul, mul_left_comm, HahnSeries.C_mul_eq_smul]
      exact Submodule.smul_mem _ c hv
  | zero => rw [zero_mul]; exact zero_mem _
  | add u w _ _ hu hw => rw [add_mul]; exact add_mem hu hw
  | smul c u _ hu =>
    rw [← HahnSeries.C_mul_eq_smul, mul_assoc, HahnSeries.C_mul_eq_smul]
    exact Submodule.smul_mem _ c hu

theorem adjoin_le_span (F : IntermediateField K (LaurentSeries K)) {z : LaurentSeries L}
    (hz : z ∈ Algebra.adjoin L (coeffMap ι '' (F : Set (LaurentSeries K)))) :
    z ∈ Submodule.span L (coeffMap ι '' (F : Set (LaurentSeries K))) := by
  induction hz using Algebra.adjoin_induction with
  | mem u hu => exact Submodule.subset_span hu
  | algebraMap c =>
    have h1 : (1 : LaurentSeries L) ∈ coeffMap ι '' (F : Set (LaurentSeries K)) := ⟨1, F.one_mem, map_one _⟩
    rw [← C_eq_algebraMap'', ← mul_one (HahnSeries.C c), HahnSeries.C_mul_eq_smul]
    exact Submodule.smul_mem _ c (Submodule.subset_span h1)
  | add u w _ _ hu hw => exact add_mem hu hw
  | mul u w _ _ hu hw => exact mul_mem_span ι F hu hw

theorem main (F : IntermediateField K (LaurentSeries K)) (x : LaurentSeries K)
    (hx : coeffMap ι x ∈ IntermediateField.adjoin L (coeffMap ι '' (F : Set (LaurentSeries K)))) :
    x ∈ F := by
  classical

  letI : Algebra K L := ι.toAlgebra
  have hsmul : ∀ (k : K) (l : L), k • l = ι k * l := fun k l => rfl

  obtain ⟨r, hr, t, ht, hy⟩ := IntermediateField.mem_adjoin_iff_div.mp hx
  have hr' := (Submodule.mem_span_set').mp (adjoin_le_span ι F hr)
  have ht' := (Submodule.mem_span_set').mp (adjoin_le_span ι F ht)
  obtain ⟨n, c, e, hre⟩ := hr'
  obtain ⟨m, d, e', hte⟩ := ht'

  have hef : ∀ i, ∃ f : LaurentSeries K, f ∈ F ∧ coeffMap ι f = (e i : LaurentSeries L) := fun i => by
    obtain ⟨f, hf, hfe⟩ := (e i).2
    exact ⟨f, hf, hfe⟩
  have heg : ∀ j, ∃ g : LaurentSeries K, g ∈ F ∧ coeffMap ι g = (e' j : LaurentSeries L) := fun j => by
    obtain ⟨g, hg, hge⟩ := (e' j).2
    exact ⟨g, hg, hge⟩
  choose f hfF hfe using hef
  choose g hgF hge using heg

  by_cases ht0 : t = 0
  · rw [ht0, div_zero] at hy
    have hx0 : x = 0 := coeffMap_injective' ι (by rw [hy, map_zero])
    rw [hx0]
    exact zero_mem F

  have hrel : coeffMap ι x * (∑ j, d j • coeffMap ι (g j)) = ∑ i, c i • coeffMap ι (f i) := by
    have h1 : (∑ j, d j • coeffMap ι (g j)) = t := by rw [← hte]; simp_rw [hge]
    have h2 : (∑ i, c i • coeffMap ι (f i)) = r := by rw [← hre]; simp_rw [hfe]
    rw [h1, h2, hy, div_mul_cancel₀ _ ht0]
  let b := Module.Basis.ofVectorSpace K L

  let Gk : Module.Basis.ofVectorSpaceIndex K L → LaurentSeries K := fun k => ∑ j, (b.repr (d j) k) • g j
  let Fk : Module.Basis.ofVectorSpaceIndex K L → LaurentSeries K := fun k => ∑ i, (b.repr (c i) k) • f i
  have hCmem : ∀ r : K, HahnSeries.C r ∈ F := fun r => by
    rw [C_eq_algebraMap'']; exact F.algebraMap_mem r
  have hGk : ∀ k, Gk k ∈ F := fun k => sum_mem fun j _ => by
    rw [← HahnSeries.C_mul_eq_smul]; exact F.mul_mem (hCmem _) (hgF j)
  have hFk : ∀ k, Fk k ∈ F := fun k => sum_mem fun i _ => by
    rw [← HahnSeries.C_mul_eq_smul]; exact F.mul_mem (hCmem _) (hfF i)

  have hxG : ∀ k, x * Gk k = Fk k := by
    intro k
    ext N

    have hN := congrArg (fun z : LaurentSeries L => z.coeff N) hrel
    simp only [Finset.mul_sum, coeff_finset_sum, HahnSeries.coeff_smul, smul_eq_mul] at hN

    have hL : ∀ j, (coeffMap ι x * (d j • coeffMap ι (g j))).coeff N = d j * ι ((x * g j).coeff N) := by
      intro j
      rw [← HahnSeries.C_mul_eq_smul, mul_left_comm, HahnSeries.C_mul_eq_smul, HahnSeries.coeff_smul,
        smul_eq_mul, ← map_mul, coeffMap_coeff]
    simp only [hL, coeffMap_coeff] at hN

    have hN' : ∑ j, ((x * g j).coeff N) • d j = ∑ i, ((f i).coeff N) • c i := by
      simp only [hsmul]
      simpa [mul_comm] using hN
    have hk := congrArg (fun l : L => b.repr l k) hN'
    simp only [map_sum, map_smul, Finsupp.coe_finsetSum, Finset.sum_apply, Finsupp.coe_smul,
      Pi.smul_apply, smul_eq_mul] at hk

    simp only [Gk, Fk, Finset.mul_sum, coeff_finset_sumK]
    have e1 : ∀ j, (x * ((b.repr (d j)) k • g j)).coeff N = (x * g j).coeff N * (b.repr (d j)) k := by
      intro j
      rw [← HahnSeries.C_mul_eq_smul, mul_left_comm, HahnSeries.C_mul_eq_smul, HahnSeries.coeff_smul,
        smul_eq_mul, mul_comm]
    have e2 : ∀ i, (((b.repr (c i)) k) • f i).coeff N = (f i).coeff N * (b.repr (c i)) k := by
      intro i
      rw [HahnSeries.coeff_smul, smul_eq_mul, mul_comm]
    simp only [e1, e2]
    exact hk

  have hex : ∃ k, Gk k ≠ 0 := by
    by_contra hall
    push Not at hall
    apply ht0
    rw [← hte]
    simp_rw [← hge]

    let S := (Finset.univ : Finset (Fin m)).biUnion fun j => (b.repr (d j)).support
    have hd : ∀ j, d j = ∑ k ∈ S, (b.repr (d j) k) • b k := by
      intro j
      conv_lhs => rw [← b.linearCombination_repr (d j)]
      rw [Finsupp.linearCombination_apply,
        Finsupp.sum_of_support_subset _ (Finset.subset_biUnion_of_mem (fun j => (b.repr (d j)).support)
          (Finset.mem_univ j)) _ (by simp)]
    calc ∑ j, d j • coeffMap ι (g j)
        = ∑ j, ∑ k ∈ S, (b k) • ((b.repr (d j) k) • coeffMap ι (g j)) := by
          refine Finset.sum_congr rfl fun j _ => ?_
          nth_rewrite 1 [hd j]
          rw [Finset.sum_smul]
          refine Finset.sum_congr rfl fun k _ => ?_
          rw [hsmul, mul_comm, mul_smul]
          rfl
      _ = ∑ k ∈ S, (b k) • coeffMap ι (Gk k) := by
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun k _ => ?_
          rw [← Finset.smul_sum]
          congr 1
          simp only [Gk, map_sum]
          refine Finset.sum_congr rfl fun j _ => ?_

          ext N
          simp [coeffMap_coeff, HahnSeries.coeff_smul, hsmul]
      _ = 0 := by simp [hall]
  obtain ⟨k, hk⟩ := hex
  have hxeq : x = Fk k / Gk k := by rw [← hxG k, mul_div_cancel_right₀ _ hk]
  rw [hxeq]
  exact div_mem (hFk k) (hGk k)

end CoeffDescent
end ModularCurve

end

theorem solution
    {K L : Type*} [Field K] [Field L] (ι : K →+* L) (F : IntermediateField K (LaurentSeries K))
    (x : LaurentSeries K)
    (hx : ModularCurve.coeffMap ι x ∈
      IntermediateField.adjoin L (ModularCurve.coeffMap ι '' (F : Set (LaurentSeries K)))) :
    x ∈ F :=
  ModularCurve.CoeffDescent.main ι F x hx
