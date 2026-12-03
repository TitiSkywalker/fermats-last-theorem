import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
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
import Mathlib.Order.Category.PartOrdEmb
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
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
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FintypeCat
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
import Mathlib.Order.Category.PartOrd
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
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
import Mathlib.SetTheory.Ordinal.Rank
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_free_and_finrank_eq_of_finrank_eq_mul_of_finrank_residueField_tensor_le

set_option autoImplicit false

open IsLocalRing TensorProduct

theorem C1Sol.free_and_finrank_eq_of_span_eq_top
    {𝒪 A M : Type*} [CommRing 𝒪] [IsDomain 𝒪] [CommRing A] [Nontrivial A] [Algebra 𝒪 A]
    [Module.Finite 𝒪 A] [Module.Free 𝒪 A]
    [AddCommGroup M] [Module 𝒪 M] [Module A M] [IsScalarTower 𝒪 A M]
    [Module.Finite 𝒪 M] [Module.Free 𝒪 M]
    (d : ℕ) (f : Fin d → M) (hf : Submodule.span A (Set.range f) = ⊤)
    (hM : Module.finrank 𝒪 M = d * Module.finrank 𝒪 A) :
    Module.Free A M ∧ Module.finrank A M = d := by
  classical
  let φ : (Fin d → A) →ₗ[A] M := Fintype.linearCombination A f
  have hφ : Function.Surjective φ := by
    rw [← LinearMap.range_eq_top]
    change LinearMap.range (Fintype.linearCombination A f) = ⊤
    rw [Fintype.range_linearCombination, hf]

  let ψ : (Fin d → A) →ₗ[𝒪] M := φ.restrictScalars 𝒪
  have hψ : Function.Surjective ψ := hφ
  have hrn := Submodule.rank_quotient_add_rank (LinearMap.ker ψ)
  rw [← Module.finrank_eq_rank 𝒪 ((Fin d → A) ⧸ LinearMap.ker ψ),
    (ψ.quotKerEquivOfSurjective hψ).finrank_eq, ← Module.finrank_eq_rank 𝒪 (Fin d → A),
    Module.finrank_pi_fintype, Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul,
    hM] at hrn

  have hker0 : Module.rank 𝒪 (LinearMap.ker ψ) = 0 := by
    have hlt : Module.rank 𝒪 (LinearMap.ker ψ) < Cardinal.aleph0 := by
      refine lt_of_le_of_lt ?_ (Cardinal.natCast_lt_aleph0 (n := d * Module.finrank 𝒪 A))
      calc Module.rank 𝒪 (LinearMap.ker ψ)
          ≤ ↑(d * Module.finrank 𝒪 A) + Module.rank 𝒪 (LinearMap.ker ψ) := self_le_add_left _ _
        _ = _ := hrn
    obtain ⟨m, hm⟩ := Cardinal.lt_aleph0.1 hlt
    rw [hm] at hrn ⊢
    norm_cast at hrn ⊢
    omega
  have hker : LinearMap.ker ψ = ⊥ := Submodule.rank_eq_zero.mp hker0
  have hinj : Function.Injective φ := by
    have : Function.Injective ψ := LinearMap.ker_eq_bot.mp hker
    exact this
  let e : (Fin d → A) ≃ₗ[A] M := LinearEquiv.ofBijective φ ⟨hinj, hφ⟩
  exact ⟨Module.Free.of_equiv e, by rw [← e.finrank_eq, Module.finrank_fin_fun]⟩

theorem solution
    {𝒪 A M : Type*} [CommRing 𝒪] [IsDomain 𝒪] [CommRing A] [IsLocalRing A] [Algebra 𝒪 A]
    [Module.Finite 𝒪 A] [Module.Free 𝒪 A]
    [AddCommGroup M] [Module 𝒪 M] [Module A M] [IsScalarTower 𝒪 A M]
    [Module.Finite 𝒪 M] [Module.Free 𝒪 M]
    (d : ℕ) (hd : Module.finrank (ResidueField A) (ResidueField A ⊗[A] M) ≤ d)
    (hM : Module.finrank 𝒪 M = d * Module.finrank 𝒪 A) :
    Module.Free A M ∧ Module.finrank A M = d := by
  classical
  haveI : Module.Finite A M := Module.Finite.of_restrictScalars_finite 𝒪 A M

  set n := Module.finrank (ResidueField A) (ResidueField A ⊗[A] M) with hn
  let b := Module.finBasis (ResidueField A) (ResidueField A ⊗[A] M)
  have hsurj1 : Function.Surjective (TensorProduct.mk A (ResidueField A) M 1) :=
    TensorProduct.mk_surjective A M (ResidueField A) IsLocalRing.residue_surjective
  choose f hf using fun i => hsurj1 (b i)
  have hspan : Submodule.span A (Set.range f) = ⊤ :=
    IsLocalRing.span_eq_top_of_tmul_eq_basis f b hf

  let g : Fin d → M := fun j => if h : (j : ℕ) < n then f ⟨j, h⟩ else 0
  have hsub : Set.range f ⊆ Set.range g := by
    rintro _ ⟨i, rfl⟩
    refine ⟨Fin.castLE hd i, ?_⟩
    simp [g]
  have hg : Submodule.span A (Set.range g) = ⊤ :=
    eq_top_iff.mpr (hspan ▸ Submodule.span_mono hsub)
  exact C1Sol.free_and_finrank_eq_of_span_eq_top d g hg hM

end S_Module_free_and_finrank_eq_of_finrank_eq_mul_of_finrank_residueField_tensor_le
end P2MW

-- merged from Theorems/Thm_Module_free_and_finrank_eq_of_finrank_eq_mul_of_finrank_residueField_tensor_le.lean
section
set_option autoImplicit false

open IsLocalRing TensorProduct

theorem Module.free_and_finrank_eq_of_finrank_eq_mul_of_finrank_residueField_tensor_le
    {𝒪 A M : Type*} [CommRing 𝒪] [IsDomain 𝒪] [CommRing A] [IsLocalRing A] [Algebra 𝒪 A]
    [Module.Finite 𝒪 A] [Module.Free 𝒪 A]
    [AddCommGroup M] [Module 𝒪 M] [Module A M] [IsScalarTower 𝒪 A M]
    [Module.Finite 𝒪 M] [Module.Free 𝒪 M]
    (d : ℕ) (hd : Module.finrank (ResidueField A) (ResidueField A ⊗[A] M) ≤ d)
    (hM : Module.finrank 𝒪 M = d * Module.finrank 𝒪 A) :
    Module.Free A M ∧ Module.finrank A M = d := by p2m_exact_reverting @_root_.P2MW.S_Module_free_and_finrank_eq_of_finrank_eq_mul_of_finrank_residueField_tensor_le.solution

end
