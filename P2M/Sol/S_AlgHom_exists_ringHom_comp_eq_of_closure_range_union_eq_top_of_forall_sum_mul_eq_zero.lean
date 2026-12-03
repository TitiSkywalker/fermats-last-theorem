import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgHom_exists_ringHom_comp_eq_of_closure_range_union_eq_top_of_forall_sum_mul_eq_zero

set_option autoImplicit false

open scoped TensorProduct

namespace PoleComp

theorem exists_fin_sum {R M N : Type*} [CommSemiring R] [AddCommMonoid M] [AddCommMonoid N]
    [Module R M] [Module R N] (z : M ⊗[R] N) :
    ∃ (n : ℕ) (x : Fin n → M) (y : Fin n → N), z = ∑ i, x i ⊗ₜ[R] y i := by
  classical
  obtain ⟨S, hS⟩ := TensorProduct.exists_finset z
  refine ⟨S.card, fun i => (S.equivFin.symm i).1.1, fun i => (S.equivFin.symm i).1.2, ?_⟩
  rw [hS, ← Finset.sum_coe_sort]
  exact Fintype.sum_equiv S.equivFin _ _ (fun p => by simp)

end PoleComp

theorem solution
    {k L F E : Type*} [Field k] [Field L] [Field F] [Field E] [Algebra k L] [Algebra k F]
    (α₀ α₁ : L →ₐ[k] F)
    (hgen : Subfield.closure (Set.range α₀ ∪ Set.range α₁) = ⊤)
    (h₀ : (α₀ : L →+* F).IsIntegral)
    (β₀ β₁ : L →+* E)
    (hrel : ∀ (n : ℕ) (x y : Fin n → L),
      (∑ i, α₀ (x i) * α₁ (y i)) = 0 → (∑ i, β₀ (x i) * β₁ (y i)) = 0) :
    ∃ ι : F →+* E, ι.comp (α₀ : L →+* F) = β₀ ∧ ι.comp (α₁ : L →+* F) = β₁ := by
  classical

  have hβk : ∀ c : k, β₁ (algebraMap k L c) = β₀ (algebraMap k L c) := by
    intro c
    have h := hrel 2 ![algebraMap k L c, 1] ![1, -(algebraMap k L c)] (by
      simp [Fin.sum_univ_two, AlgHom.commutes])
    simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one,
      map_one, map_neg, mul_one, one_mul] at h
    linear_combination -h

  letI : Algebra k E := (β₀.comp (algebraMap k L)).toAlgebra
  let β₀' : L →ₐ[k] E := AlgHom.mk β₀ (fun c => rfl)
  let β₁' : L →ₐ[k] E := AlgHom.mk β₁ (fun c => (hβk c).trans rfl)
  let Φ : L ⊗[k] L →ₐ[k] F := Algebra.TensorProduct.productMap α₀ α₁
  let Ψ : L ⊗[k] L →ₐ[k] E := Algebra.TensorProduct.productMap β₀' β₁'
  have hΦ : ∀ x y : L, Φ (x ⊗ₜ y) = α₀ x * α₁ y := fun x y => Algebra.TensorProduct.productMap_apply_tmul _ _ x y
  have hΨ : ∀ x y : L, Ψ (x ⊗ₜ y) = β₀ x * β₁ y := fun x y => Algebra.TensorProduct.productMap_apply_tmul _ _ x y

  have hker : ∀ z, Φ z = 0 → Ψ z = 0 := by
    intro z hz
    obtain ⟨n, x, y, rfl⟩ := PoleComp.exists_fin_sum z
    rw [map_sum] at hz ⊢
    simp only [hΦ] at hz
    simp only [hΨ]
    exact hrel n x y hz

  have hsurj : Function.Surjective Φ := by
    letI algLF : Algebra L F := (α₀ : L →+* F).toAlgebra
    haveI : Algebra.IsIntegral L F := ⟨fun x => h₀ x⟩
    haveI : Algebra.IsAlgebraic L F := Algebra.IsIntegral.isAlgebraic
    let R' : Subalgebra L F := Algebra.adjoin L (Set.range α₁)
    have hR'F : IsField R' := Subalgebra.isField_of_algebraic R'
    let K' : IntermediateField L F := R'.toIntermediateField' hR'F
    have hsub : Set.range α₀ ∪ Set.range α₁ ⊆ (K'.toSubfield : Set F) := by
      rintro f (⟨x, rfl⟩ | ⟨y, rfl⟩)
      · show α₀ x ∈ R'
        exact Subalgebra.algebraMap_mem R' x
      · show α₁ y ∈ R'
        exact Algebra.subset_adjoin ⟨y, rfl⟩
    have htop : (⊤ : Subfield F) ≤ K'.toSubfield := by
      rw [← hgen]; exact Subfield.closure_le.mpr hsub
    have hmemR' : ∀ f : F, f ∈ R' := fun f => htop (Subfield.mem_top f)
    let SΦ : Subalgebra L F :=
      { carrier := Set.range Φ
        mul_mem' := by
          rintro _ _ ⟨u, rfl⟩ ⟨v, rfl⟩; exact ⟨u * v, map_mul Φ u v⟩
        add_mem' := by
          rintro _ _ ⟨u, rfl⟩ ⟨v, rfl⟩; exact ⟨u + v, map_add Φ u v⟩
        algebraMap_mem' := fun l => ⟨l ⊗ₜ 1, by rw [hΦ, map_one, mul_one]; rfl⟩ }
    have hle : R' ≤ SΦ := Algebra.adjoin_le (by
      rintro _ ⟨y, rfl⟩; exact ⟨1 ⊗ₜ y, by rw [hΦ, map_one, one_mul]⟩)
    intro f
    obtain ⟨z, hz⟩ := hle (hmemR' f)
    exact ⟨z, hz⟩

  have hsurj' : Function.Surjective (Φ : L ⊗[k] L →+* F) := hsurj
  let ΨR : (L ⊗[k] L) ⧸ RingHom.ker (Φ : L ⊗[k] L →+* F) →+* E :=
    Ideal.Quotient.lift (RingHom.ker (Φ : L ⊗[k] L →+* F)) (Ψ : L ⊗[k] L →+* E)
      (fun z hz => hker z hz)
  let eqv := RingHom.quotientKerEquivOfSurjective hsurj'
  let ι : F →+* E := ΨR.comp eqv.symm.toRingHom
  have hι : ∀ z, ι (Φ z) = Ψ z := by
    intro z
    have h1 : eqv.symm (Φ z) = Ideal.Quotient.mk _ z := by
      rw [RingEquiv.symm_apply_eq]
      exact (RingHom.quotientKerEquivOfSurjective_apply_mk hsurj' z).symm
    show ΨR (eqv.symm (Φ z)) = Ψ z
    rw [h1]
    rfl
  refine ⟨ι, ?_, ?_⟩
  · ext x
    have := hι (x ⊗ₜ 1)
    rw [hΦ, hΨ, map_one, map_one, mul_one, mul_one] at this
    exact this
  · ext y
    have := hι (1 ⊗ₜ y)
    rw [hΦ, hΨ, map_one, map_one, one_mul, one_mul] at this
    exact this

end S_AlgHom_exists_ringHom_comp_eq_of_closure_range_union_eq_top_of_forall_sum_mul_eq_zero
end P2MW

-- merged from Theorems/Thm_AlgHom_exists_ringHom_comp_eq_of_closure_range_union_eq_top_of_forall_sum_mul_eq_zero.lean
section
set_option autoImplicit false

theorem AlgHom.exists_ringHom_comp_eq_of_closure_range_union_eq_top_of_forall_sum_mul_eq_zero
    {k L F E : Type*} [Field k] [Field L] [Field F] [Field E] [Algebra k L] [Algebra k F]
    (α₀ α₁ : L →ₐ[k] F)
    (hgen : Subfield.closure (Set.range α₀ ∪ Set.range α₁) = ⊤)
    (h₀ : (α₀ : L →+* F).IsIntegral)
    (β₀ β₁ : L →+* E)
    (hrel : ∀ (n : ℕ) (x y : Fin n → L),
      (∑ i, α₀ (x i) * α₁ (y i)) = 0 → (∑ i, β₀ (x i) * β₁ (y i)) = 0) :
    ∃ ι : F →+* E, ι.comp (α₀ : L →+* F) = β₀ ∧ ι.comp (α₁ : L →+* F) = β₁ := by p2m_exact_reverting @_root_.P2MW.S_AlgHom_exists_ringHom_comp_eq_of_closure_range_union_eq_top_of_forall_sum_mul_eq_zero.solution

end
