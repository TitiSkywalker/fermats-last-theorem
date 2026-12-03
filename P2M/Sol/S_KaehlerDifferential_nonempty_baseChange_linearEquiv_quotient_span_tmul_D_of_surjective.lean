import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Lie.BaseChange
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.TensorProduct
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Linear.LinearFunctor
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
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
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

namespace P2MW.S_KaehlerDifferential_nonempty_baseChange_linearEquiv_quotient_span_tmul_D_of_surjective

set_option autoImplicit false

open TensorProduct KaehlerDifferential

universe u

namespace Conormal29

section

variable (R C A R' : Type u) [CommRing R] [CommRing C] [CommRing A] [CommRing R']
    [Algebra R C] [Algebra R A] [Algebra C A] [IsScalarTower R C A]
    [Algebra A R'] [Algebra C R'] [IsScalarTower C A R']

noncomputable def ψ : R' ⊗[C] Ω[C⁄R] →ₗ[R'] R' ⊗[A] Ω[A⁄R] :=
  ((KaehlerDifferential.mapBaseChange R C A).baseChange R') ∘ₗ
    (TensorProduct.AlgebraTensorModule.cancelBaseChange C A R' R' Ω[C⁄R]).symm.toLinearMap

noncomputable def N : Submodule R' (R' ⊗[C] Ω[C⁄R]) :=
  Submodule.span R' (Set.range fun f : RingHom.ker (algebraMap C A) => (1 : R') ⊗ₜ[C] D R C (f : C))

omit [Algebra R A] [IsScalarTower R C A] in
theorem cancelBaseChange_symm_tmul (r : R') (ω : Ω[C⁄R]) :
    (TensorProduct.AlgebraTensorModule.cancelBaseChange C A R' R' Ω[C⁄R]).symm (r ⊗ₜ[C] ω) =
      r ⊗ₜ[A] ((1 : A) ⊗ₜ[C] ω) := rfl

theorem ψ_tmul (r : R') (ω : Ω[C⁄R]) :
    ψ R C A R' (r ⊗ₜ[C] ω) = r ⊗ₜ[A] KaehlerDifferential.map R R C A ω := by
  simp only [ψ, LinearMap.comp_apply, LinearEquiv.coe_coe, cancelBaseChange_symm_tmul,
    LinearMap.baseChange_tmul, mapBaseChange_tmul, one_smul]

variable {R C A R'}

theorem ψ_surjective (hsurj : Function.Surjective (algebraMap C A)) :
    Function.Surjective (ψ R C A R') := by
  have h1 : Function.Surjective ((KaehlerDifferential.mapBaseChange R C A).baseChange R') := by
    rw [LinearMap.baseChange_eq_ltensor]
    exact LinearMap.lTensor_surjective R' (mapBaseChange_surjective R C A hsurj)
  exact h1.comp (TensorProduct.AlgebraTensorModule.cancelBaseChange C A R' R' Ω[C⁄R]).symm.surjective

variable (R C A R') in
theorem N_le_ker : N R C A R' ≤ LinearMap.ker (ψ R C A R') := by
  rw [N, Submodule.span_le]
  rintro _ ⟨f, rfl⟩
  rw [SetLike.mem_coe, LinearMap.mem_ker, ψ_tmul, map_D, RingHom.mem_ker.mp f.2, map_zero,
    TensorProduct.tmul_zero]

theorem ker_le_N (hsurj : Function.Surjective (algebraMap C A)) :
    LinearMap.ker (ψ R C A R') ≤ N R C A R' := by
  intro x hx
  have hgs : Function.Surjective (KaehlerDifferential.mapBaseChange R C A) :=
    mapBaseChange_surjective R C A hsurj

  have hy : LinearMap.lTensor R' (KaehlerDifferential.mapBaseChange R C A)
      ((TensorProduct.AlgebraTensorModule.cancelBaseChange C A R' R' Ω[C⁄R]).symm x) = 0 := by
    rw [← LinearMap.baseChange_eq_ltensor]
    exact hx

  have hex : Function.Exact
      (LinearMap.lTensor R' (LinearMap.ker (KaehlerDifferential.mapBaseChange R C A)).subtype)
      (LinearMap.lTensor R' (KaehlerDifferential.mapBaseChange R C A)) :=
    lTensor_exact R' (LinearMap.exact_subtype_ker_map _) hgs
  obtain ⟨t, ht⟩ := (hex _).1 hy
  have hxE : x = TensorProduct.AlgebraTensorModule.cancelBaseChange C A R' R' Ω[C⁄R]
      (LinearMap.lTensor R' (LinearMap.ker (KaehlerDifferential.mapBaseChange R C A)).subtype t) := by
    rw [ht, LinearEquiv.apply_symm_apply]
  rw [hxE]
  clear hxE ht hy hx

  induction t using TensorProduct.induction_on with
  | zero => rw [map_zero, map_zero]; exact (N R C A R').zero_mem
  | tmul r k =>
    obtain ⟨κ, hκ⟩ := ((exact_kerCotangentToTensor_mapBaseChange R C A hsurj) k.1).1 k.2
    obtain ⟨f, rfl⟩ := Ideal.toCotangent_surjective _ κ
    rw [kerCotangentToTensor_toCotangent] at hκ
    rw [LinearMap.lTensor_tmul, Submodule.subtype_apply, ← hκ]
    change TensorProduct.AlgebraTensorModule.cancelBaseChange C A R' R' Ω[C⁄R]
      (r ⊗ₜ[A] ((1 : A) ⊗ₜ[C] D R C (f : C))) ∈ N R C A R'
    rw [TensorProduct.AlgebraTensorModule.cancelBaseChange_tmul, one_smul]
    have : r ⊗ₜ[C] D R C (f : C) = r • ((1 : R') ⊗ₜ[C] D R C (f : C)) := by
      rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one]
    rw [this]
    exact Submodule.smul_mem _ r (Submodule.subset_span ⟨f, rfl⟩)
  | add a b ha hb => rw [map_add, map_add]; exact Submodule.add_mem _ ha hb

theorem ker_eq_N (hsurj : Function.Surjective (algebraMap C A)) :
    LinearMap.ker (ψ R C A R') = N R C A R' :=
  le_antisymm (ker_le_N hsurj) (N_le_ker R C A R')

end

end Conormal29

open Conormal29

theorem solution
    {R C A R' : Type u} [CommRing R] [CommRing C] [CommRing A] [CommRing R']
    [Algebra R C] [Algebra R A] [Algebra C A] [IsScalarTower R C A]
    (hsurj : Function.Surjective (algebraMap C A))
    [Algebra A R'] [Algebra C R'] [IsScalarTower C A R'] :
    Nonempty ((R' ⊗[A] Ω[A⁄R]) ≃ₗ[R']
      ((R' ⊗[C] Ω[C⁄R]) ⧸ Submodule.span R'
        (Set.range fun f : RingHom.ker (algebraMap C A) => (1 : R') ⊗ₜ[C] D R C (f : C)))) := by
  have e0 := Submodule.quotEquivOfEq _ _ (ker_eq_N (R := R) (C := C) (A := A) (R' := R') hsurj).symm
  have e1 := LinearMap.quotKerEquivOfSurjective _ (ψ_surjective (R := R) (C := C) (A := A) (R' := R') hsurj)
  exact ⟨(e0.trans e1).symm⟩

end S_KaehlerDifferential_nonempty_baseChange_linearEquiv_quotient_span_tmul_D_of_surjective
end P2MW

-- merged from Theorems/Thm_KaehlerDifferential_nonempty_baseChange_linearEquiv_quotient_span_tmul_D_of_surjective.lean
section
set_option autoImplicit false

open TensorProduct KaehlerDifferential

universe u

theorem KaehlerDifferential.nonempty_baseChange_linearEquiv_quotient_span_tmul_D_of_surjective
    {R C A R' : Type u} [CommRing R] [CommRing C] [CommRing A] [CommRing R']
    [Algebra R C] [Algebra R A] [Algebra C A] [IsScalarTower R C A]
    (hsurj : Function.Surjective (algebraMap C A))
    [Algebra A R'] [Algebra C R'] [IsScalarTower C A R'] :
    Nonempty ((R' ⊗[A] Ω[A⁄R]) ≃ₗ[R']
      ((R' ⊗[C] Ω[C⁄R]) ⧸ Submodule.span R'
        (Set.range fun f : RingHom.ker (algebraMap C A) => (1 : R') ⊗ₜ[C] D R C (f : C)))) := by p2m_exact_reverting @_root_.P2MW.S_KaehlerDifferential_nonempty_baseChange_linearEquiv_quotient_span_tmul_D_of_surjective.solution

end
