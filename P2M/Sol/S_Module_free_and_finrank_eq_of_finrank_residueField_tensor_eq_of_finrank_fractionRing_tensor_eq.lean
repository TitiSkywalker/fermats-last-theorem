import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.Isocrystal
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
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
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_free_and_finrank_eq_of_finrank_residueField_tensor_eq_of_finrank_fractionRing_tensor_eq

set_option autoImplicit false

open scoped TensorProduct

namespace FlatCrit

theorem piScalarRight_one_tmul {A K : Type*} [CommRing A] [Field K] [Algebra A K] {n : ℕ} (x : Fin n → A) (i : Fin n) :
    TensorProduct.piScalarRight A K K (Fin n) ((1 : K) ⊗ₜ[A] x) i = algebraMap A K (x i) := by
  classical
  simp [TensorProduct.piScalarRight_apply, TensorProduct.piScalarRightHom_tmul, Algebra.algebraMap_eq_smul_one]

theorem free_of_surjective_of_lTensor_injective
    {A : Type*} [CommRing A] [IsDomain A]
    {C : Type*} [AddCommGroup C] [Module A C] {n : ℕ} (f : (Fin n → A) →ₗ[A] C) (hf : Function.Surjective f)
    (K : Type*) [Field K] [Algebra A K] [FaithfulSMul A K]
    (hinj : Function.Injective (LinearMap.lTensor K f)) :
    Module.Free A C ∧ Module.finrank A C = n := by
  classical
  have hfi : Function.Injective f := by
    intro x y hxy
    have h1 : LinearMap.lTensor K f ((1 : K) ⊗ₜ[A] x) = LinearMap.lTensor K f ((1 : K) ⊗ₜ[A] y) := by
      simp only [LinearMap.lTensor_tmul, hxy]
    have h2 := hinj h1
    funext i
    have h4 := congrArg (fun z => TensorProduct.piScalarRight A K K (Fin n) z i) h2
    simp only [piScalarRight_one_tmul] at h4
    exact FaithfulSMul.algebraMap_injective A K h4
  let e : (Fin n → A) ≃ₗ[A] C := LinearEquiv.ofBijective f ⟨hfi, hf⟩
  exact ⟨Module.Free.of_equiv e, by rw [← e.finrank_eq, Module.finrank_fin_fun]⟩

end FlatCrit

open FlatCrit in

theorem solution
    {A : Type*} [CommRing A] [IsDomain A] [IsLocalRing A]
    {C : Type*} [AddCommGroup C] [Module A C] [Module.Finite A C] (n : ℕ)
    (hκ : Module.finrank (IsLocalRing.ResidueField A) (IsLocalRing.ResidueField A ⊗[A] C) = n)
    (hK : Module.finrank (FractionRing A) (FractionRing A ⊗[A] C) = n) :
    Module.Free A C ∧ Module.finrank A C = n := by
  classical
  set κ := IsLocalRing.ResidueField A with hκdef
  set K := FractionRing A with hKdef

  let b : Module.Basis (Fin n) κ (κ ⊗[A] C) := Module.finBasisOfFinrankEq κ (κ ⊗[A] C) hκ
  have hsurj1 : Function.Surjective (TensorProduct.mk A κ C 1) :=
    TensorProduct.mk_surjective A C κ Ideal.Quotient.mk_surjective
  choose g hg using fun i => hsurj1 (b i)
  have hspan : Submodule.span A (Set.range g) = ⊤ :=
    IsLocalRing.span_eq_top_of_tmul_eq_basis g b (fun i => hg i)
  let f : (Fin n → A) →ₗ[A] C := Fintype.linearCombination A g
  have hf : Function.Surjective f := by
    rw [← LinearMap.range_eq_top, Fintype.range_linearCombination, hspan]

  haveI : Module.Finite K (K ⊗[A] C) := inferInstance
  have hsurjK : Function.Surjective (LinearMap.lTensor K f) := LinearMap.lTensor_surjective K hf
  let fK : (K ⊗[A] (Fin n → A)) →ₗ[K] (K ⊗[A] C) := f.baseChange K
  have hfK : (fK : (K ⊗[A] (Fin n → A)) → (K ⊗[A] C)) = LinearMap.lTensor K f := rfl
  have hsurjK' : Function.Surjective fK := by rw [hfK]; exact hsurjK
  have hdim : Module.finrank K (K ⊗[A] (Fin n → A)) = Module.finrank K (K ⊗[A] C) := by
    rw [Module.finrank_baseChange, Module.finrank_fin_fun, hK]
  haveI : FiniteDimensional K (K ⊗[A] (Fin n → A)) := inferInstance
  have hinjK : Function.Injective fK :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim).2 hsurjK'
  exact free_of_surjective_of_lTensor_injective f hf K (by rw [← hfK]; exact hinjK)

end S_Module_free_and_finrank_eq_of_finrank_residueField_tensor_eq_of_finrank_fractionRing_tensor_eq
end P2MW

-- merged from Theorems/Thm_Module_free_and_finrank_eq_of_finrank_residueField_tensor_eq_of_finrank_fractionRing_tensor_eq.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem Module.free_and_finrank_eq_of_finrank_residueField_tensor_eq_of_finrank_fractionRing_tensor_eq
    {A : Type*} [CommRing A] [IsDomain A] [IsLocalRing A]
    {C : Type*} [AddCommGroup C] [Module A C] [Module.Finite A C] (n : ℕ)
    (hκ : Module.finrank (IsLocalRing.ResidueField A) (IsLocalRing.ResidueField A ⊗[A] C) = n)
    (hK : Module.finrank (FractionRing A) (FractionRing A ⊗[A] C) = n) :
    Module.Free A C ∧ Module.finrank A C = n := by p2m_exact_reverting @_root_.P2MW.S_Module_free_and_finrank_eq_of_finrank_residueField_tensor_eq_of_finrank_fractionRing_tensor_eq.solution

end
