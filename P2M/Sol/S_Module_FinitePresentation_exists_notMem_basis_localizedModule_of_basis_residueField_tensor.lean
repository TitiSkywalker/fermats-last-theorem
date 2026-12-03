import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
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
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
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
import Mathlib.CategoryTheory.Monoidal.Skeleton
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
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CuspFormSubmodule
import Mathlib.NumberTheory.ModularForms.Discriminant
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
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
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.SetTheory.Ordinal.Rank
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_FinitePresentation_exists_notMem_basis_localizedModule_of_basis_residueField_tensor

set_option autoImplicit false

open TensorProduct

universe u

theorem solution
    {T : Type u} [CommRing T] {M : Type u} [AddCommGroup M] [Module T M] [Module.FinitePresentation T M]
    (p : Ideal T) [hp : p.IsPrime] (hfree : (⟨p, hp⟩ : PrimeSpectrum T) ∈ Module.freeLocus T M)
    {ι : Type} [Finite ι] (m : ι → M)
    (b : Module.Basis ι p.ResidueField (p.ResidueField ⊗[T] M)) (hb : ∀ i, b i = (1 : p.ResidueField) ⊗ₜ[T] m i) :
    ∃ (t : T) (_ : t ∉ p)
      (b' : Module.Basis ι (Localization.Away t) (LocalizedModule (Submonoid.powers t) M)),
      ∀ i, b' i = LocalizedModule.mkLinearMap (Submonoid.powers t) M (m i) := by
  classical
  set R := Localization.AtPrime p with hR
  set Mp := LocalizedModule p.primeCompl M with hMp
  set fM : M →ₗ[T] Mp := LocalizedModule.mkLinearMap p.primeCompl M with hfM

  haveI : Module.Free R Mp := Module.mem_freeLocus.mp hfree
  haveI : Module.FinitePresentation R Mp := inferInstance

  let κ := p.ResidueField
  have hbc : IsBaseChange R fM := IsLocalizedModule.isBaseChange p.primeCompl R fM
  let E : κ ⊗[T] M ≃ₗ[κ] κ ⊗[R] Mp :=
    (AlgebraTensorModule.cancelBaseChange T R κ κ M).symm ≪≫ₗ
      AlgebraTensorModule.congr (LinearEquiv.refl κ κ) hbc.equiv
  have hE : ∀ x : M, E ((1 : κ) ⊗ₜ[T] x) = (1 : κ) ⊗ₜ[R] fM x := by
    intro x
    simp only [E, LinearEquiv.trans_apply, AlgebraTensorModule.cancelBaseChange_symm_tmul, AlgebraTensorModule.congr_tmul,
      LinearEquiv.refl_apply, IsBaseChange.equiv_tmul, one_smul]
  let bp : Module.Basis ι κ (κ ⊗[R] Mp) := b.map E
  have hbp : ∀ i, bp i = (TensorProduct.mk R κ Mp 1 ∘ fun i => fM (m i)) i := by
    intro i
    simp only [bp, Module.Basis.map_apply, hb, hE, Function.comp_apply, TensorProduct.mk_apply]
  have hfun : (⇑bp : ι → κ ⊗[R] Mp) = TensorProduct.mk R κ Mp 1 ∘ fun i => fM (m i) := funext hbp
  obtain ⟨B, hB⟩ := Module.exists_basis_of_basis_baseChange (R := R) (M := Mp) (fun i => fM (m i))
    (by rw [← hfun]; exact bp.linearIndependent) (by rw [← hfun]; exact bp.span_eq)
    (Module.Flat.rTensor_preserves_injective_linearMap _ Subtype.val_injective)

  haveI : Fintype ι := Fintype.ofFinite ι
  haveI : Module.FinitePresentation T (ι →₀ T) := Module.finitePresentation_of_projective _ _
  haveI : Module.Finite T (ι →₀ T) := inferInstance
  set L : (ι →₀ T) →ₗ[T] M := Finsupp.linearCombination T m with hL
  set fF : (ι →₀ T) →ₗ[T] (ι →₀ R) := Finsupp.mapRange.linearMap (α := ι) (Algebra.linearMap T R) with hfF
  let ψ : (ι →₀ R) ≃ₗ[R] Mp := (Finsupp.basisSingleOne : Module.Basis ι R (ι →₀ R)).equiv B (Equiv.refl ι)
  have hψ : ∀ i, ψ (Finsupp.single i 1) = B i := fun i => by
    have h := Module.Basis.equiv_apply (b := (Finsupp.basisSingleOne : Module.Basis ι R (ι →₀ R))) (b' := B)
      (i := i) (e := Equiv.refl ι)
    simp only [Finsupp.coe_basisSingleOne, Equiv.refl_apply] at h
    exact h
  have hmap : IsLocalizedModule.map p.primeCompl fF fM L = ψ.toLinearMap.restrictScalars T := by
    apply IsLocalizedModule.ext p.primeCompl fF (IsLocalizedModule.map_units fM)
    rw [IsLocalizedModule.map_comp]
    apply Finsupp.lhom_ext
    intro i c
    rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.coe_restrictScalars, LinearEquiv.coe_coe, hL,
      Finsupp.linearCombination_single, map_smul, hfF, Finsupp.mapRange.linearMap_apply, Finsupp.mapRange_single,
      Algebra.linearMap_apply, ← Finsupp.smul_single_one, LinearEquiv.map_smul, hψ, hB, algebraMap_smul]
  have hbij : Function.Bijective (IsLocalizedModule.map p.primeCompl fF fM L) := by
    rw [hmap]; exact ψ.bijective
  obtain ⟨t, ht, hLt⟩ := Module.FinitePresentation.exists_notMem_bijective (M := ι →₀ T) (N := M) L p fF fM hbij

  let et := LinearEquiv.ofBijective (LocalizedModule.map (Submonoid.powers t) L) hLt
  let bt₀ : Module.Basis ι (Localization.Away t) (LocalizedModule (Submonoid.powers t) (ι →₀ T)) :=
    Module.Basis.ofIsLocalizedModule (Localization.Away t) (Submonoid.powers t)
      (LocalizedModule.mkLinearMap (Submonoid.powers t) (ι →₀ T)) Finsupp.basisSingleOne
  refine ⟨t, ht, bt₀.map et, fun i => ?_⟩
  rw [Module.Basis.map_apply, Module.Basis.ofIsLocalizedModule_apply, Finsupp.coe_basisSingleOne, LinearEquiv.ofBijective_apply,
    LocalizedModule.mkLinearMap_apply, LocalizedModule.mkLinearMap_apply, LocalizedModule.map_mk, hL,
    Finsupp.linearCombination_single, one_smul]

end S_Module_FinitePresentation_exists_notMem_basis_localizedModule_of_basis_residueField_tensor
end P2MW

-- merged from Theorems/Thm_Module_FinitePresentation_exists_notMem_basis_localizedModule_of_basis_residueField_tensor.lean
section
set_option autoImplicit false

open TensorProduct

universe u

theorem Module.FinitePresentation.exists_notMem_basis_localizedModule_of_basis_residueField_tensor
    {T : Type u} [CommRing T] {M : Type u} [AddCommGroup M] [Module T M] [Module.FinitePresentation T M]
    (p : Ideal T) [hp : p.IsPrime] (hfree : (⟨p, hp⟩ : PrimeSpectrum T) ∈ Module.freeLocus T M)
    {ι : Type} [Finite ι] (m : ι → M)
    (b : Module.Basis ι p.ResidueField (p.ResidueField ⊗[T] M)) (hb : ∀ i, b i = (1 : p.ResidueField) ⊗ₜ[T] m i) :
    ∃ (t : T) (_ : t ∉ p)
      (b' : Module.Basis ι (Localization.Away t) (LocalizedModule (Submonoid.powers t) M)),
      ∀ i, b' i = LocalizedModule.mkLinearMap (Submonoid.powers t) M (m i) := by p2m_exact_reverting @_root_.P2MW.S_Module_FinitePresentation_exists_notMem_basis_localizedModule_of_basis_residueField_tensor.solution

end
