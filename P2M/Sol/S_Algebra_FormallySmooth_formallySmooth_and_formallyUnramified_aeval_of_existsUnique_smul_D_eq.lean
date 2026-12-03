import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RingHom.Unramified
import Mathlib.RingTheory.Smooth.Field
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.FieldTheory.SeparablyGenerated
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.WittVector.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_FormallySmooth_formallySmooth_and_formallyUnramified_aeval_of_existsUnique_smul_D_eq

set_option autoImplicit false

open Polynomial

universe u v

namespace EtaleCoordinate

variable {A : Type u} {S : Type v} [CommRing A] [CommRing S] [Algebra A S]

theorem exists_eq_tmul_D_X [Algebra A[X] S] [IsScalarTower A A[X] S]
    (z : TensorProduct A[X] S (Ω[A[X]⁄A])) :
    ∃ s : S, z = s ⊗ₜ[A[X]] KaehlerDifferential.D A A[X] X := by
  induction z using TensorProduct.induction_on with
  | zero => exact ⟨0, by rw [TensorProduct.zero_tmul]⟩
  | tmul s ω =>
    have hω : ω = (KaehlerDifferential.polynomialEquiv A ω) • KaehlerDifferential.D A A[X] X := by
      conv_lhs => rw [← (KaehlerDifferential.polynomialEquiv A).symm_apply_apply ω]
      exact KaehlerDifferential.polynomialEquiv_symm A _
    refine ⟨(KaehlerDifferential.polynomialEquiv A ω) • s, ?_⟩
    conv_lhs => rw [hω]
    rw [TensorProduct.tmul_smul, TensorProduct.smul_tmul']
  | add x y hx hy =>
    obtain ⟨s₁, rfl⟩ := hx
    obtain ⟨s₂, rfl⟩ := hy
    exact ⟨s₁ + s₂, by rw [TensorProduct.add_tmul]⟩

theorem mapBaseChange_tmul_D_X [Algebra A[X] S] [IsScalarTower A A[X] S] (s : S) :
    KaehlerDifferential.mapBaseChange A A[X] S (s ⊗ₜ[A[X]] KaehlerDifferential.D A A[X] X) =
      s • KaehlerDifferential.D A S (algebraMap A[X] S X) := by
  rw [KaehlerDifferential.mapBaseChange_tmul, KaehlerDifferential.map_D]

end EtaleCoordinate

theorem solution
    {A : Type u} {S : Type v} [CommRing A] [CommRing S] [Algebra A S] [Algebra.FormallySmooth A S]
    (t : S) (ht : ∀ ω : Ω[S⁄A], ∃! s : S, ω = s • KaehlerDifferential.D A S t) :
    (Polynomial.aeval t : A[X] →ₐ[A] S).toRingHom.FormallySmooth ∧
      (Polynomial.aeval t : A[X] →ₐ[A] S).toRingHom.FormallyUnramified := by
  letI alg : Algebra A[X] S := (Polynomial.aeval t : A[X] →ₐ[A] S).toRingHom.toAlgebra
  have halg : ∀ p : A[X], algebraMap A[X] S p = aeval t p := fun _ => rfl
  haveI : IsScalarTower A A[X] S := IsScalarTower.of_algebraMap_eq fun a => by
    rw [halg, Polynomial.algebraMap_apply, Algebra.algebraMap_self, RingHom.id_apply, aeval_C]
  have hX : algebraMap A[X] S X = t := by rw [halg, aeval_X]

  have hinj : Function.Injective (KaehlerDifferential.mapBaseChange A A[X] S) := by
    intro z₁ z₂ h
    obtain ⟨s₁, rfl⟩ := EtaleCoordinate.exists_eq_tmul_D_X z₁
    obtain ⟨s₂, rfl⟩ := EtaleCoordinate.exists_eq_tmul_D_X z₂
    rw [EtaleCoordinate.mapBaseChange_tmul_D_X, EtaleCoordinate.mapBaseChange_tmul_D_X, hX] at h
    obtain ⟨s, _, hs⟩ := ht (s₁ • KaehlerDifferential.D A S t)
    have e1 : s₁ = s := hs s₁ rfl
    have e2 : s₂ = s := hs s₂ h
    rw [e1, e2]
  have hsurj : Function.Surjective (KaehlerDifferential.mapBaseChange A A[X] S) := by
    intro ω
    obtain ⟨s, hs, -⟩ := ht ω
    exact ⟨s ⊗ₜ KaehlerDifferential.D A A[X] X, by
      rw [EtaleCoordinate.mapBaseChange_tmul_D_X, hX, hs]⟩

  have hΩ : Subsingleton (Ω[S⁄A[X]]) := by
    refine ⟨fun ω₁ ω₂ => ?_⟩
    have hzero : ∀ ω : Ω[S⁄A[X]], ω = 0 := by
      intro ω
      obtain ⟨ω', rfl⟩ := KaehlerDifferential.map_surjective A A[X] S ω
      obtain ⟨z, rfl⟩ := hsurj ω'
      exact (KaehlerDifferential.exact_mapBaseChange_map A A[X] S).apply_apply_eq_zero z
    rw [hzero ω₁, hzero ω₂]

  have hH1 : Subsingleton (Algebra.H1Cotangent A[X] S) := by
    refine ⟨fun h₁ h₂ => ?_⟩
    have hδ : ∀ h : Algebra.H1Cotangent A[X] S, Algebra.H1Cotangent.δ A A[X] S h = 0 := by
      intro h
      apply hinj
      rw [map_zero]
      exact (Algebra.H1Cotangent.exact_δ_mapBaseChange A A[X] S).apply_apply_eq_zero h
    have hzero : ∀ h : Algebra.H1Cotangent A[X] S, h = 0 := by
      intro h
      obtain ⟨h', rfl⟩ := ((Algebra.H1Cotangent.exact_map_δ A A[X] S) h).mp (hδ h)
      rw [Subsingleton.elim h' 0, map_zero]
    rw [hzero h₁, hzero h₂]
  haveI : Algebra.FormallyEtale A[X] S := ⟨hΩ, hH1⟩
  exact ⟨(inferInstance : Algebra.FormallySmooth A[X] S), (inferInstance : Algebra.FormallyUnramified A[X] S)⟩

end S_Algebra_FormallySmooth_formallySmooth_and_formallyUnramified_aeval_of_existsUnique_smul_D_eq
end P2MW

-- merged from Theorems/Thm_Algebra_FormallySmooth_formallySmooth_and_formallyUnramified_aeval_of_existsUnique_smul_D_eq.lean
section
set_option autoImplicit false

open Polynomial

universe u v

theorem Algebra.FormallySmooth.formallySmooth_and_formallyUnramified_aeval_of_existsUnique_smul_D_eq
    {A : Type u} {S : Type v} [CommRing A] [CommRing S] [Algebra A S] [Algebra.FormallySmooth A S]
    (t : S) (ht : ∀ ω : Ω[S⁄A], ∃! s : S, ω = s • KaehlerDifferential.D A S t) :
    (Polynomial.aeval t : A[X] →ₐ[A] S).toRingHom.FormallySmooth ∧
      (Polynomial.aeval t : A[X] →ₐ[A] S).toRingHom.FormallyUnramified := by p2m_exact_reverting @_root_.P2MW.S_Algebra_FormallySmooth_formallySmooth_and_formallyUnramified_aeval_of_existsUnique_smul_D_eq.solution

end
