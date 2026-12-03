import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Algebra.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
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
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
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
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.WeakDual
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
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
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicClosure_linearIndependent_of_linearIndependent_rat_of_forall_apply_smul

set_option autoImplicit false

namespace P2mArtinDescent

abbrev Γℚ : Type := AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ

scoped instance isAlgebraicQbar : Algebra.IsAlgebraic ℚ (AlgebraicClosure ℚ) :=
  AlgebraicClosure.isAlgebraic ℚ

scoped instance isAlgClosureQbar : IsAlgClosure ℚ (AlgebraicClosure ℚ) := ⟨inferInstance, inferInstance⟩

scoped instance isGaloisQbar : IsGalois ℚ (AlgebraicClosure ℚ) := IsAlgClosure.isGalois ℚ (AlgebraicClosure ℚ)

end P2mArtinDescent
p2m_reactivate "P2MW.S_AlgebraicClosure_linearIndependent_of_linearIndependent_rat_of_forall_apply_smul.P2mArtinDescent"

open P2mArtinDescent in
theorem solution
    {X : Type} [MulAction (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) X]
    {ι : Type} (F : ι → X → AlgebraicClosure ℚ)
    (hF : ∀ (i : ι) (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (x : X),
      F i (σ • x) = σ (F i x))
    (hind : LinearIndependent ℚ F) :
    LinearIndependent (AlgebraicClosure ℚ) F := by
  classical
  rw [linearIndependent_iff'] at hind ⊢
  intro s g hsum i hi

  set T : Set (AlgebraicClosure ℚ) := (↑(s.image g) : Set (AlgebraicClosure ℚ)) with hT
  haveI : Finite T := (s.image g).finite_toSet
  set E₀ : IntermediateField ℚ (AlgebraicClosure ℚ) := IntermediateField.adjoin ℚ T with hE₀
  haveI : FiniteDimensional ℚ E₀ :=
    IntermediateField.finiteDimensional_adjoin fun x _ => Algebra.IsIntegral.isIntegral x
  set E : IntermediateField ℚ (AlgebraicClosure ℚ) :=
    IntermediateField.normalClosure ℚ E₀ (AlgebraicClosure ℚ) with hE
  haveI : FiniteDimensional ℚ E := normalClosure.is_finiteDimensional ℚ E₀ (AlgebraicClosure ℚ)
  haveI : IsGalois ℚ E := IsGalois.normalClosure ℚ E₀ (AlgebraicClosure ℚ)
  have hgE : ∀ j ∈ s, g j ∈ E := fun j hj =>
    IntermediateField.le_normalClosure E₀ (IntermediateField.subset_adjoin ℚ T
      (by rw [hT, Finset.coe_image]; exact Set.mem_image_of_mem g hj))

  let g' : ι → E := fun j => if h : g j ∈ E then ⟨g j, h⟩ else 0
  have hg' : ∀ j ∈ s, ((g' j : E) : AlgebraicClosure ℚ) = g j := by
    intro j hj
    simp only [g', dif_pos (hgE j hj)]

  have hrel : ∀ (τ : E ≃ₐ[ℚ] E) (x : X),
      ∑ j ∈ s, ((τ (g' j) : E) : AlgebraicClosure ℚ) * F j x = 0 := by
    intro τ x
    obtain ⟨σ, rfl⟩ := AlgEquiv.restrictNormalHom_surjective (AlgebraicClosure ℚ) τ
    have h0 := congrFun hsum (σ⁻¹ • x)
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply, hF] at h0
    have h1 := congrArg σ h0
    rw [map_sum, map_zero] at h1
    rw [← h1]
    have key : ∀ y : E, ((AlgEquiv.restrictNormalHom E σ y : E) : AlgebraicClosure ℚ) = σ y :=
      fun y => AlgEquiv.restrictNormal_commutes σ E y
    refine Finset.sum_congr rfl fun j hj => ?_
    rw [map_mul, key, hg' j hj, show σ (σ⁻¹ (F j x)) = F j x from σ.apply_symm_apply (F j x)]

  have htr : ∀ μ : E, ∑ j ∈ s, (Algebra.trace ℚ E (μ * g' j)) • F j = 0 := by
    intro μ
    funext x
    simp only [Finset.sum_apply, Pi.smul_apply, Pi.zero_apply]
    have h2 : ∀ j ∈ s, (Algebra.trace ℚ E (μ * g' j)) • F j x =
        ∑ τ : E ≃ₐ[ℚ] E, ((τ μ : E) : AlgebraicClosure ℚ) *
          (((τ (g' j) : E) : AlgebraicClosure ℚ) * F j x) := by
      intro j _
      rw [Algebra.smul_def, IsScalarTower.algebraMap_apply ℚ E (AlgebraicClosure ℚ),
        trace_eq_sum_automorphisms, map_sum, Finset.sum_mul]
      refine Finset.sum_congr rfl fun τ _ => ?_
      rw [map_mul, ← mul_assoc]
      rfl
    rw [Finset.sum_congr rfl h2, Finset.sum_comm]
    refine Finset.sum_eq_zero fun τ _ => ?_
    rw [← Finset.mul_sum, hrel τ x, mul_zero]
  have htr0 : ∀ μ : E, ∀ j ∈ s, Algebra.trace ℚ E (μ * g' j) = 0 := fun μ => hind s _ (htr μ)

  have hg'0 : g' i = 0 := by
    refine (traceForm_nondegenerate ℚ E).1 (g' i) fun μ => ?_
    rw [Algebra.traceForm_apply, mul_comm]
    exact htr0 μ i hi
  rw [← hg' i hi, hg'0]
  rfl

end S_AlgebraicClosure_linearIndependent_of_linearIndependent_rat_of_forall_apply_smul
end P2MW

-- merged from Theorems/Thm_AlgebraicClosure_linearIndependent_of_linearIndependent_rat_of_forall_apply_smul.lean
section
set_option autoImplicit false

theorem AlgebraicClosure.linearIndependent_of_linearIndependent_rat_of_forall_apply_smul
    {X : Type} [MulAction (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) X]
    {ι : Type} (F : ι → X → AlgebraicClosure ℚ)
    (hF : ∀ (i : ι) (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (x : X),
      F i (σ • x) = σ (F i x))
    (hind : LinearIndependent ℚ F) :
    LinearIndependent (AlgebraicClosure ℚ) F := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicClosure_linearIndependent_of_linearIndependent_rat_of_forall_apply_smul.solution

end
