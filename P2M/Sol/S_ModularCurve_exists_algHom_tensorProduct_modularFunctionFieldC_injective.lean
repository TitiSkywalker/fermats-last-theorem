import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.FunctionField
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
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
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.FieldTheory.RatFunc.IntermediateField
import Mathlib.FieldTheory.RatFunc.Valuation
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Adjoin.Polynomial.Bivariate
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_JqCoeff
import Definitions.Def_ModularCurve_LaurentCoeff
import Theorems.Thm_ModularCurve_coeffMap_qExpand
namespace P2MW.S_ModularCurve_exists_algHom_tensorProduct_modularFunctionFieldC_injective

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000

open scoped TensorProduct

namespace ModularCurve
p2m_export "ModularCurve" "jqModC jqNModC map_jqModC modularFunctionFieldC jqModC_mem jqNModC_mem coeffMap coeffMap_coeff coeffMap_single algebraMap_laurentSeries_eq_single coeffMap_qExpand"
namespace FFBaseChange
p2m_open "ModularCurve"

variable (κ₀ κ : Type*) [Field κ₀] [Field κ] [Algebra κ₀ κ]

private theorem linearIndependent_coeffMap {ι : Type*} {w : ι → LaurentSeries κ₀}
    (hw : LinearIndependent κ₀ w) : LinearIndependent κ (fun i => coeffMap (algebraMap κ₀ κ) (w i)) := by
  classical
  rw [linearIndependent_iff'] at hw ⊢
  intro s g hg i hi
  let b := Module.Free.chooseBasis κ₀ κ
  refine b.forall_coord_eq_zero_iff.mp fun k => ?_
  have hk : ∑ j ∈ s, (b.coord k (g j)) • w j = 0 := by
    ext n
    have hn := congrArg (fun x : LaurentSeries κ => b.coord k (x.coeff n)) hg
    simp only [HahnSeries.coeff_sum, HahnSeries.coeff_smul, coeffMap_coeff, smul_eq_mul,
      HahnSeries.coeff_zero, map_zero] at hn
    simp only [HahnSeries.coeff_sum, HahnSeries.coeff_smul, smul_eq_mul, HahnSeries.coeff_zero]
    rw [← hn, map_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [mul_comm (g j), ← Algebra.smul_def, map_smul, smul_eq_mul, mul_comm]
  exact hw s (fun j => b.coord k (g j)) hk i hi

omit [Algebra κ₀ κ] in

private theorem algebraMap_mul_eq_smul (c : κ) (y : LaurentSeries κ) :
    algebraMap κ (LaurentSeries κ) c * y = c • y := by
  rw [algebraMap_laurentSeries_eq_single κ, HahnSeries.single_zero_mul_eq_smul]

variable (N : ℕ) [NeZero N]

private noncomputable abbrev algBase : Algebra κ₀ (LaurentSeries κ) :=
  ((algebraMap κ (LaurentSeries κ)).comp (algebraMap κ₀ κ)).toAlgebra

attribute [local instance] algBase in

private noncomputable def coeffAlgHom : ↥(modularFunctionFieldC κ₀ N) →ₐ[κ₀] LaurentSeries κ where
  toRingHom := (coeffMap (algebraMap κ₀ κ)).comp (algebraMap ↥(modularFunctionFieldC κ₀ N) (LaurentSeries κ₀))
  commutes' a := by
    change coeffMap (algebraMap κ₀ κ) (algebraMap ↥(modularFunctionFieldC κ₀ N) (LaurentSeries κ₀)
      (algebraMap κ₀ ↥(modularFunctionFieldC κ₀ N) a)) = algebraMap κ (LaurentSeries κ) (algebraMap κ₀ κ a)
    rw [← IsScalarTower.algebraMap_apply, algebraMap_laurentSeries_eq_single κ₀, coeffMap_single,
      algebraMap_laurentSeries_eq_single κ]

attribute [local instance] algBase in
private theorem coeffAlgHom_apply (g : ↥(modularFunctionFieldC κ₀ N)) :
    coeffAlgHom κ₀ κ N g = coeffMap (algebraMap κ₀ κ) (g : LaurentSeries κ₀) := rfl

attribute [local instance] algBase in

private theorem tower :
    @IsScalarTower κ₀ κ (LaurentSeries κ) Algebra.toSMul Algebra.toSMul Algebra.toSMul :=
  IsScalarTower.of_algebraMap_eq (fun _ => rfl)

attribute [local instance] algBase in

private noncomputable def bc : κ ⊗[κ₀] ↥(modularFunctionFieldC κ₀ N) →ₐ[κ] LaurentSeries κ :=
  haveI := tower κ₀ κ
  Algebra.TensorProduct.lift (Algebra.ofId κ (LaurentSeries κ)) (coeffAlgHom κ₀ κ N) (fun _ _ => Commute.all _ _)

attribute [local instance] algBase in
private theorem bc_tmul (x : κ) (g : ↥(modularFunctionFieldC κ₀ N)) :
    bc κ₀ κ N (x ⊗ₜ[κ₀] g) = x • coeffMap (algebraMap κ₀ κ) (g : LaurentSeries κ₀) := by
  haveI := tower κ₀ κ
  rw [bc, Algebra.TensorProduct.lift_tmul, Algebra.ofId_apply, coeffAlgHom_apply, algebraMap_mul_eq_smul]

private noncomputable def bcLinear : κ ⊗[κ₀] ↥(modularFunctionFieldC κ₀ N) →ₗ[κ] LaurentSeries κ where
  toFun := bc κ₀ κ N
  map_add' := map_add _
  map_smul' c x := by
    rw [RingHom.id_apply, ← algebraMap_mul_eq_smul, ← (bc κ₀ κ N).commutes c, ← map_mul, ← Algebra.smul_def]

private theorem bcLinear_apply (z : κ ⊗[κ₀] ↥(modularFunctionFieldC κ₀ N)) : bcLinear κ₀ κ N z = bc κ₀ κ N z := rfl

omit [Algebra κ₀ κ] in
private theorem algebraMap_mul_eq_smul₀ (c : κ₀) (y : LaurentSeries κ₀) :
    algebraMap κ₀ (LaurentSeries κ₀) c * y = c • y := by
  rw [algebraMap_laurentSeries_eq_single κ₀, HahnSeries.single_zero_mul_eq_smul]

private noncomputable def valLinear : ↥(modularFunctionFieldC κ₀ N) →ₗ[κ₀] LaurentSeries κ₀ where
  toFun g := (g : LaurentSeries κ₀)
  map_add' _ _ := rfl
  map_smul' c g := by
    rw [RingHom.id_apply, ← algebraMap_mul_eq_smul₀, Algebra.smul_def]
    rfl

omit [Algebra κ₀ κ] in
private theorem valLinear_apply (g : ↥(modularFunctionFieldC κ₀ N)) : valLinear κ₀ N g = (g : LaurentSeries κ₀) := rfl

private theorem bcLinear_injective : Function.Injective (bcLinear κ₀ κ N) := by
  classical
  let bF := Module.Free.chooseBasis κ₀ ↥(modularFunctionFieldC κ₀ N)
  let B := Algebra.TensorProduct.basis κ bF
  have hli : LinearIndependent κ (bcLinear κ₀ κ N ∘ B) := by
    have h : (bcLinear κ₀ κ N ∘ B : _ → LaurentSeries κ) =
        fun i => coeffMap (algebraMap κ₀ κ) (valLinear κ₀ N (bF i)) := by
      funext i
      rw [Function.comp_apply, bcLinear_apply, Algebra.TensorProduct.basis_apply, bc_tmul, one_smul, valLinear_apply]
    rw [h]
    refine linearIndependent_coeffMap κ₀ κ ?_
    refine bF.linearIndependent.map' (valLinear κ₀ N) (LinearMap.ker_eq_bot.mpr ?_)
    exact Subtype.val_injective
  rw [injective_iff_map_eq_zero]
  intro x hx
  have hrepr : Finsupp.linearCombination κ (bcLinear κ₀ κ N ∘ B) (B.repr x) = 0 := by
    rw [← Finsupp.apply_linearCombination, B.linearCombination_repr]
    exact hx
  have h0 : B.repr x = 0 := linearIndependent_iff.mp hli (B.repr x) hrepr
  rw [← B.linearCombination_repr x, h0, map_zero]

private theorem bc_injective : Function.Injective (bc κ₀ κ N) :=
  bcLinear_injective κ₀ κ N

private theorem coeffMap_jq : coeffMap (algebraMap κ₀ κ) (jqModC κ₀) = jqModC κ := map_jqModC _

private theorem coeffMap_jqN : coeffMap (algebraMap κ₀ κ) (jqNModC κ₀ N) = jqNModC κ N := by
  rw [jqNModC, jqNModC, coeffMap_qExpand, coeffMap_jq]

private theorem coeffMap_mem (g : ↥(modularFunctionFieldC κ₀ N)) :
    coeffMap (algebraMap κ₀ κ) (g : LaurentSeries κ₀) ∈ modularFunctionFieldC κ N := by
  have hle : (modularFunctionFieldC κ₀ N).toSubfield ≤
      (modularFunctionFieldC κ N).toSubfield.comap (coeffMap (algebraMap κ₀ κ)) := by
    rw [modularFunctionFieldC, IntermediateField.adjoin_toSubfield, Subfield.closure_le]
    rintro t (⟨c, rfl⟩ | ht)
    · show coeffMap (algebraMap κ₀ κ) (algebraMap κ₀ (LaurentSeries κ₀) c) ∈ modularFunctionFieldC κ N
      rw [algebraMap_laurentSeries_eq_single κ₀, coeffMap_single, ← algebraMap_laurentSeries_eq_single κ]
      exact (modularFunctionFieldC κ N).algebraMap_mem _
    · rcases ht with rfl | rfl
      · show coeffMap (algebraMap κ₀ κ) (jqModC κ₀) ∈ modularFunctionFieldC κ N
        rw [coeffMap_jq]; exact jqModC_mem κ N
      · show coeffMap (algebraMap κ₀ κ) (jqNModC κ₀ N) ∈ modularFunctionFieldC κ N
        rw [coeffMap_jqN]; exact jqNModC_mem κ N
  exact hle g.2

private theorem bc_mem (z : κ ⊗[κ₀] ↥(modularFunctionFieldC κ₀ N)) : bc κ₀ κ N z ∈ modularFunctionFieldC κ N := by
  induction z using TensorProduct.induction_on with
  | zero => rw [map_zero]; exact zero_mem _
  | tmul x g =>
      rw [bc_tmul, ← algebraMap_mul_eq_smul]
      exact mul_mem ((modularFunctionFieldC κ N).algebraMap_mem x) (coeffMap_mem κ₀ κ N g)
  | add x y hx hy => rw [map_add]; exact add_mem hx hy

private theorem exists_mul_eq (y : LaurentSeries κ) (hy : y ∈ modularFunctionFieldC κ N) :
    ∃ a b, bc κ₀ κ N b ≠ 0 ∧ y * bc κ₀ κ N b = bc κ₀ κ N a := by
  classical

  have hsub : Subring.closure (Set.range (algebraMap κ (LaurentSeries κ)) ∪ {jqModC κ, jqNModC κ N}) ≤
      (bc κ₀ κ N).range.toSubring := by
    rw [Subring.closure_le]
    rintro t (⟨c, rfl⟩ | ht)
    · exact ⟨algebraMap κ _ c, (bc κ₀ κ N).commutes c⟩
    · rcases ht with rfl | rfl
      · refine ⟨(1 : κ) ⊗ₜ ⟨jqModC κ₀, jqModC_mem κ₀ N⟩, ?_⟩
        show bc κ₀ κ N _ = _
        rw [bc_tmul, one_smul]; exact coeffMap_jq κ₀ κ
      · refine ⟨(1 : κ) ⊗ₜ ⟨jqNModC κ₀ N, jqNModC_mem κ₀ N⟩, ?_⟩
        show bc κ₀ κ N _ = _
        rw [bc_tmul, one_smul]; exact coeffMap_jqN κ₀ κ N
  have hy' : y ∈ (modularFunctionFieldC κ N).toSubfield := hy
  rw [modularFunctionFieldC, IntermediateField.adjoin_toSubfield, Subfield.mem_closure_iff] at hy'
  obtain ⟨p, hp, r, hr, rfl⟩ := hy'
  obtain ⟨a, ha⟩ := hsub hp
  by_cases hr0 : r = 0
  · refine ⟨0, 1, ?_, ?_⟩
    · rw [map_one]; exact one_ne_zero
    · rw [hr0, div_zero, zero_mul, map_zero]
  · obtain ⟨b, hb⟩ := hsub hr
    have ha' : bc κ₀ κ N a = p := ha
    have hb' : bc κ₀ κ N b = r := hb
    refine ⟨a, b, ?_, ?_⟩
    · rw [hb']; exact hr0
    · rw [hb', ha', div_mul_cancel₀ p hr0]

end ModularCurve.FFBaseChange

open _root_.ModularCurve _root_.P2MW.S_ModularCurve_exists_algHom_tensorProduct_modularFunctionFieldC_injective.ModularCurve ModularCurve.FFBaseChange in
theorem solution
    (κ₀ κ : Type*) [Field κ₀] [Field κ] [Algebra κ₀ κ] (N : ℕ) [NeZero N] :
    ∃ f : κ ⊗[κ₀] ↥(modularFunctionFieldC κ₀ N) →ₐ[κ] LaurentSeries κ,
      (∀ (x : κ) (g : ↥(modularFunctionFieldC κ₀ N)),
          f (x ⊗ₜ[κ₀] g) = x • ModularCurve.coeffMap (algebraMap κ₀ κ) (g : LaurentSeries κ₀)) ∧
      Function.Injective f ∧
      (∀ z, f z ∈ modularFunctionFieldC κ N) ∧
      (∀ y ∈ modularFunctionFieldC κ N, ∃ a b, f b ≠ 0 ∧ y * f b = f a) := by
  exact ⟨bc κ₀ κ N, bc_tmul κ₀ κ N, bc_injective κ₀ κ N, bc_mem κ₀ κ N, exists_mul_eq κ₀ κ N⟩
