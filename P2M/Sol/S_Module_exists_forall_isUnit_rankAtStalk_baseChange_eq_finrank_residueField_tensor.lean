import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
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
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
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
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
import Mathlib.NumberTheory.NumberField.Ideal.KummerDedekind
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_exists_forall_isUnit_rankAtStalk_baseChange_eq_finrank_residueField_tensor

set_option autoImplicit false

universe u

open TensorProduct

theorem solution
    {R : Type u} [CommRing R] [IsNoetherianRing R]
    (M : Type u) [AddCommGroup M] [Module R M] [Module.Finite R M]
    (𝔭 : PrimeSpectrum R) (g : R) (hg : g ∉ 𝔭.asIdeal)
    (hproj : ∀ (A : Type u) [CommRing A] [Algebra R A], IsUnit (algebraMap R A g) → Module.Projective A (A ⊗[R] M)) :
    ∃ g' : R, g' ∉ 𝔭.asIdeal ∧
      (∀ (A : Type u) [CommRing A] [Algebra R A], IsUnit (algebraMap R A g') → IsUnit (algebraMap R A g)) ∧
      ∀ (A : Type u) [CommRing A] [Algebra R A], IsUnit (algebraMap R A g') →
        ∀ 𝔮 : PrimeSpectrum A,
          Module.rankAtStalk (A ⊗[R] M) 𝔮 =
            Module.finrank 𝔭.asIdeal.ResidueField (𝔭.asIdeal.ResidueField ⊗[R] M) := by
  classical

  let S := Localization.Away g
  haveI : IsNoetherianRing S := IsLocalization.isNoetherianRing (Submonoid.powers g) S inferInstance
  haveI : Module.Projective S (S ⊗[R] M) := hproj S (IsLocalization.Away.algebraMap_isUnit g)
  haveI : Module.Finite S (S ⊗[R] M) := inferInstance
  haveI : Module.FinitePresentation S (S ⊗[R] M) := Module.finitePresentation_of_finite S _
  haveI : Module.Flat S (S ⊗[R] M) := inferInstance
  have hlc : IsLocallyConstant (Module.rankAtStalk (R := S) (S ⊗[R] M)) := Module.isLocallyConstant_rankAtStalk

  have hdisj : Disjoint (Submonoid.powers g : Set R) ↑𝔭.asIdeal :=
    (Ideal.disjoint_powers_iff_notMem_of_isPrime (I := 𝔭.asIdeal) g).mpr hg
  let 𝔭S : PrimeSpectrum S := ⟨Ideal.map (algebraMap R S) 𝔭.asIdeal,
    IsLocalization.isPrime_of_isPrime_disjoint (Submonoid.powers g) S 𝔭.asIdeal 𝔭.isPrime hdisj⟩
  have h𝔭S : PrimeSpectrum.comap (algebraMap R S) 𝔭S = 𝔭 :=
    PrimeSpectrum.ext (IsLocalization.under_map_of_isPrime_disjoint (Submonoid.powers g) S 𝔭.isPrime hdisj)

  set c : ℕ := Module.rankAtStalk (S ⊗[R] M) 𝔭S with hc
  have hUopen : IsOpen {q : PrimeSpectrum S | Module.rankAtStalk (S ⊗[R] M) q = c} := hlc.isOpen_fiber c
  have hemb : Topology.IsOpenEmbedding (PrimeSpectrum.comap (algebraMap R S)) :=
    PrimeSpectrum.localization_away_isOpenEmbedding S g
  have hVopen : IsOpen (PrimeSpectrum.comap (algebraMap R S) '' {q : PrimeSpectrum S | Module.rankAtStalk (S ⊗[R] M) q = c}) :=
    hemb.isOpenMap _ hUopen
  have h𝔭V : 𝔭 ∈ PrimeSpectrum.comap (algebraMap R S) '' {q : PrimeSpectrum S | Module.rankAtStalk (S ⊗[R] M) q = c} :=
    ⟨𝔭S, rfl, h𝔭S⟩
  obtain ⟨_, ⟨g₁, rfl⟩, hg₁𝔭, hD⟩ :=
    PrimeSpectrum.isTopologicalBasis_basic_opens.exists_subset_of_mem_open h𝔭V hVopen
  have hg₁ : g₁ ∉ 𝔭.asIdeal := (PrimeSpectrum.mem_basicOpen g₁ 𝔭).mp hg₁𝔭
  have hnotin : g * g₁ ∉ 𝔭.asIdeal := by
    intro hmem
    rcases 𝔭.isPrime.mem_or_mem hmem with h1 | h1
    · exact hg h1
    · exact hg₁ h1

  have main : ∀ (A : Type u) [CommRing A] [Algebra R A], IsUnit (algebraMap R A (g * g₁)) →
      ∀ 𝔮 : PrimeSpectrum A, Module.rankAtStalk (A ⊗[R] M) 𝔮 = c := by
    intro A _ _ hu 𝔮
    rw [map_mul] at hu
    have hug : IsUnit (algebraMap R A g) := isUnit_of_mul_isUnit_left hu
    have hu₁ : IsUnit (algebraMap R A g₁) := isUnit_of_mul_isUnit_right hu
    letI : Algebra S A := (IsLocalization.Away.lift g (g := algebraMap R A) hug).toAlgebra
    haveI : IsScalarTower R S A :=
      IsScalarTower.of_algebraMap_eq fun r => (IsLocalization.Away.lift_eq g hug r).symm
    have e : A ⊗[S] (S ⊗[R] M) ≃ₗ[A] A ⊗[R] M := TensorProduct.AlgebraTensorModule.cancelBaseChange R S A A M
    rw [← congrFun (Module.rankAtStalk_eq_of_equiv e) 𝔮, Module.rankAtStalk_baseChange]

    have hq : PrimeSpectrum.comap (algebraMap R A) 𝔮 ∈ (PrimeSpectrum.basicOpen g₁ : Set (PrimeSpectrum R)) := by
      refine (PrimeSpectrum.mem_basicOpen g₁ _).mpr ?_
      intro hmem
      exact 𝔮.isPrime.ne_top (Ideal.eq_top_of_isUnit_mem _ hmem hu₁)
    obtain ⟨q, hqc, hqeq⟩ := hD hq
    have hcomap : PrimeSpectrum.comap (algebraMap R S) (PrimeSpectrum.comap (algebraMap S A) 𝔮) =
        PrimeSpectrum.comap (algebraMap R A) 𝔮 := by
      apply PrimeSpectrum.ext
      simp only [PrimeSpectrum.comap_asIdeal]
      rw [Ideal.comap_comap, ← IsScalarTower.algebraMap_eq R S A]
    have hqq : q = PrimeSpectrum.comap (algebraMap S A) 𝔮 := hemb.injective (hqeq.trans hcomap.symm)
    rw [← hqq]
    exact hqc
  refine ⟨g * g₁, hnotin, ?_, ?_⟩
  · intro A _ _ hu
    rw [map_mul] at hu
    exact isUnit_of_mul_isUnit_left hu
  · intro A _ _ hu 𝔮
    rw [main A hu 𝔮]

    have hκu : IsUnit (algebraMap R 𝔭.asIdeal.ResidueField (g * g₁)) := by
      rw [isUnit_iff_ne_zero, Ne, Ideal.algebraMap_residueField_eq_zero]
      exact hnotin
    have h1 := main 𝔭.asIdeal.ResidueField hκu ⟨⊥, Ideal.isPrime_bot⟩
    rw [congrFun (Module.rankAtStalk_eq_finrank_of_free (R := 𝔭.asIdeal.ResidueField)
      (M := 𝔭.asIdeal.ResidueField ⊗[R] M)) _] at h1
    simpa only [Pi.natCast_apply, Nat.cast_id] using h1.symm

end S_Module_exists_forall_isUnit_rankAtStalk_baseChange_eq_finrank_residueField_tensor
end P2MW

-- merged from Theorems/Thm_Module_exists_forall_isUnit_rankAtStalk_baseChange_eq_finrank_residueField_tensor.lean
section
set_option autoImplicit false

universe u

open TensorProduct

theorem Module.exists_forall_isUnit_rankAtStalk_baseChange_eq_finrank_residueField_tensor
    {R : Type u} [CommRing R] [IsNoetherianRing R]
    (M : Type u) [AddCommGroup M] [Module R M] [Module.Finite R M]
    (𝔭 : PrimeSpectrum R) (g : R) (hg : g ∉ 𝔭.asIdeal)
    (hproj : ∀ (A : Type u) [CommRing A] [Algebra R A], IsUnit (algebraMap R A g) → Module.Projective A (A ⊗[R] M)) :
    ∃ g' : R, g' ∉ 𝔭.asIdeal ∧
      (∀ (A : Type u) [CommRing A] [Algebra R A], IsUnit (algebraMap R A g') → IsUnit (algebraMap R A g)) ∧
      ∀ (A : Type u) [CommRing A] [Algebra R A], IsUnit (algebraMap R A g') →
        ∀ 𝔮 : PrimeSpectrum A,
          Module.rankAtStalk (A ⊗[R] M) 𝔮 =
            Module.finrank 𝔭.asIdeal.ResidueField (𝔭.asIdeal.ResidueField ⊗[R] M) := by p2m_exact_reverting @_root_.P2MW.S_Module_exists_forall_isUnit_rankAtStalk_baseChange_eq_finrank_residueField_tensor.solution

end
