import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsAlgClosed.Classification
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basis
import Mathlib.LinearAlgebra.TensorAlgebra.Basis
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.RingTheory.AdicCompletion.Noetherian
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.Ideal.Quotient.Index
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Localization.Cardinality
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Cardinal
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.GroupTheory.MonoidLocalization.Cardinality
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.FreeAlgebra
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Algebraic.Cardinality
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
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.OreLocalization.Cardinality
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Complex_exists_ringHom_comp_eq_subtype_of_isDiscreteValuationRing_of_finite_residueField

set_option autoImplicit false

open Cardinal

namespace EMBO

theorem mk_le_continuum (O' : Type) [CommRing O'] [IsDomain O'] [IsDiscreteValuationRing O']
    [IsAdicComplete (IsLocalRing.maximalIdeal O') O'] [Finite (IsLocalRing.ResidueField O')] :
    #O' ≤ 𝔠 := by
  set m := IsLocalRing.maximalIdeal O' with hm
  have hfin : ∀ n : ℕ, Finite (O' ⧸ m ^ n) := by
    intro n
    haveI : Finite (O' ⧸ m) := ‹Finite (IsLocalRing.ResidueField O')›
    exact Ideal.finite_quotient_pow (IsNoetherian.noetherian m) n

  have hinj : Function.Injective (AdicCompletion.of m O') := AdicCompletion.of_injective m O'
  have h1 : #O' ≤ #(AdicCompletion m O') := Cardinal.mk_le_of_injective hinj
  have h2 : #(AdicCompletion m O') ≤ #(∀ n : ℕ, O' ⧸ (m ^ n • ⊤ : Ideal O')) :=
    Cardinal.mk_le_of_injective (f := fun x => x.val) Subtype.val_injective
  refine h1.trans (h2.trans ?_)
  rw [Cardinal.mk_pi]
  calc Cardinal.prod (fun n : ℕ => #(O' ⧸ (m ^ n • ⊤ : Ideal O')))
      ≤ Cardinal.prod (fun _ : ℕ => ℵ₀) := by
        refine Cardinal.prod_le_prod _ _ fun n => ?_
        have : Finite (O' ⧸ (m ^ n • ⊤ : Ideal O')) := by
          rw [smul_eq_mul, Ideal.mul_top]; exact hfin n
        exact (Cardinal.lt_aleph0_of_finite _).le
    _ = 𝔠 := by simp

end EMBO

theorem solution
    (O' : Type) [CommRing O'] [IsDomain O'] [IsDiscreteValuationRing O']
    [IsAdicComplete (IsLocalRing.maximalIdeal O') O'] [Finite (IsLocalRing.ResidueField O')] [CharZero O']
    (R : Subring ℂ) [Countable R] (iota : R →+* O') (hinj : Function.Injective iota) :
    ∃ e' : O' →+* ℂ, ∀ x : R, e' (iota x) = x := by
  classical
  let K := AlgebraicClosure (FractionRing O')
  letI : Algebra R K := ((algebraMap O' K).comp iota).toAlgebra
  have hOK : Function.Injective (algebraMap O' K) := by
    rw [IsScalarTower.algebraMap_eq O' (FractionRing O') K]
    exact (algebraMap (FractionRing O') K).injective.comp (IsFractionRing.injective O' (FractionRing O'))
  have hRK : Function.Injective (algebraMap R K) := hOK.comp hinj
  haveI : FaithfulSMul R K := (faithfulSMul_iff_algebraMap_injective R K).mpr hRK

  letI algRC : Algebra R ℂ := R.subtype.toAlgebra
  haveI : FaithfulSMul R ℂ := (faithfulSMul_iff_algebraMap_injective R ℂ).mpr Subtype.val_injective
  obtain ⟨s, hs⟩ := exists_isTranscendenceBasis R K
  obtain ⟨t, ht⟩ := exists_isTranscendenceBasis R ℂ

  have hK : #K ≤ 𝔠 := by
    calc #K ≤ max #(FractionRing O') ℵ₀ := Algebra.IsAlgebraic.cardinalMk_le_max (FractionRing O') K
      _ ≤ max #O' ℵ₀ := max_le_max (IsLocalization.cardinalMk_le (nonZeroDivisors O')) le_rfl
      _ ≤ 𝔠 := max_le (EMBO.mk_le_continuum O') Cardinal.aleph0_le_continuum
  have hRle : #R ≤ ℵ₀ := Cardinal.mk_le_aleph0
  have ht𝔠 : #t = 𝔠 := by
    have := IsAlgClosed.cardinal_eq_cardinal_transcendence_basis_of_aleph0_lt' _ ht hRle
      (by rw [Cardinal.mk_complex]; exact Cardinal.aleph0_lt_continuum)
    rw [← this, Cardinal.mk_complex]
  have hs𝔠 : #s ≤ #t := by
    rw [ht𝔠]; exact (Cardinal.mk_le_mk_of_subset (Set.subset_univ _) |>.trans (by rw [Cardinal.mk_univ]; exact hK))
  obtain ⟨f, hf⟩ : ∃ f : s → t, Function.Injective f := (Cardinal.le_def _ _).mp hs𝔠 |>.elim fun f => ⟨f, f.injective⟩

  let A := Algebra.adjoin R (Set.range ((↑) : s → K))
  let g : A →ₐ[R] ℂ :=
    ((Algebra.adjoin R (Set.range ((↑) : t → ℂ))).val.comp
      (ht.1.aevalEquiv.toAlgHom.comp (MvPolynomial.rename f))).comp hs.1.aevalEquiv.symm.toAlgHom
  have hg : Function.Injective g := by
    simp only [g, AlgHom.coe_comp, AlgEquiv.coe_algHom]
    exact Subtype.val_injective.comp ((ht.1.aevalEquiv.injective.comp (MvPolynomial.rename_injective _ hf)).comp
      hs.1.aevalEquiv.symm.injective)
  letI : Algebra A ℂ := g.toRingHom.toAlgebra
  haveI : IsScalarTower R A ℂ := IsScalarTower.of_algebraMap_eq fun r => (g.commutes r).symm
  haveI : Algebra.IsAlgebraic A K := hs.isAlgebraic
  haveI : Module.IsTorsionFree A ℂ := (Module.isTorsionFree_iff_algebraMap_injective (R := A) (A := ℂ)).mpr hg
  haveI : Module.IsTorsionFree A K :=
    (Module.isTorsionFree_iff_algebraMap_injective (R := A) (A := K)).mpr Subtype.val_injective
  let φ : K →ₐ[A] ℂ := IsAlgClosed.lift
  refine ⟨(φ.restrictScalars R).toRingHom.comp (algebraMap O' K), fun x => ?_⟩
  change φ.restrictScalars R (algebraMap R K x) = _
  rw [AlgHom.commutes]
  rfl

end S_Complex_exists_ringHom_comp_eq_subtype_of_isDiscreteValuationRing_of_finite_residueField
end P2MW

-- merged from Theorems/Thm_Complex_exists_ringHom_comp_eq_subtype_of_isDiscreteValuationRing_of_finite_residueField.lean
section
set_option autoImplicit false

theorem Complex.exists_ringHom_comp_eq_subtype_of_isDiscreteValuationRing_of_finite_residueField
    (O' : Type) [CommRing O'] [IsDomain O'] [IsDiscreteValuationRing O']
    [IsAdicComplete (IsLocalRing.maximalIdeal O') O'] [Finite (IsLocalRing.ResidueField O')] [CharZero O']
    (R : Subring ℂ) [Countable R] (iota : R →+* O') (hinj : Function.Injective iota) :
    ∃ e' : O' →+* ℂ, ∀ x : R, e' (iota x) = x := by p2m_exact_reverting @_root_.P2MW.S_Complex_exists_ringHom_comp_eq_subtype_of_isDiscreteValuationRing_of_finite_residueField.solution

end
