import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Div
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.Unramified.LocalStructure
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.StandardSmooth
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.ZariskisMainTheorem
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Ideal_finrank_residueField_le_finrank_of_height_eq_one

set_option autoImplicit false
set_option maxHeartbeats 1600000

theorem solution
    {O C : Type*} [CommRing O] [IsDomain O] [IsNoetherianRing O] [IsIntegrallyClosed O]
    [CommRing C] [IsDomain C] [IsNoetherianRing C]
    [Algebra O C] [Module.Finite O C] [NoZeroSMulDivisors O C]
    (K₁ K : Type*) [Field K₁] [Field K] [Algebra O K₁] [IsFractionRing O K₁] [Algebra C K] [IsFractionRing C K]
    [Algebra K₁ K] [Algebra O K] [IsScalarTower O K₁ K] [IsScalarTower O C K]
    [FiniteDimensional K₁ K]
    (P : Ideal C) [P.IsPrime] (hP : P.height = 1)
    [Algebra (Localization.AtPrime (P.under O)) (Localization.AtPrime P)]
    [Localization.AtPrime.IsLiesOverAlgebra (P.under O) P] :
    Module.Finite (P.under O).ResidueField P.ResidueField ∧
    Module.finrank (P.under O).ResidueField P.ResidueField ≤ Module.finrank K₁ K := by
  classical

  have hinj : Function.Injective (algebraMap O C) := FaithfulSMul.algebraMap_injective O C
  haveI : Module.IsTorsionFree O C := Module.isTorsionFree_iff_algebraMap_injective.mpr hinj
  haveI : Algebra.IsIntegral O C := Algebra.IsIntegral.of_finite O C
  haveI : Algebra.IsAlgebraic O C := Algebra.IsIntegral.isAlgebraic
  refine ⟨Algebra.QuasiFinite.instFiniteResidueField (P.under O) P, ?_⟩

  have hP0 : P ≠ ⊥ := by
    intro h
    have : P.height = 0 := by rw [h]; exact Ideal.height_bot
    rw [hP] at this
    exact one_ne_zero this
  have hp0 : (P.under O) ≠ ⊥ := fun h => hP0 (Ideal.eq_bot_of_comap_eq_bot (by rw [← Ideal.under_def]; exact h))
  haveI hbp : (⊥ : Ideal O).IsPrime := Ideal.isPrime_bot
  have hp1 : ∀ q : Ideal O, q.IsPrime → q < (P.under O) → q = ⊥ := by
    intro q hq hqp
    haveI := hq
    obtain ⟨Q', hQ'P, hQ'p, hQ'over⟩ := Ideal.exists_ideal_lt_liesOver_of_lt (p := q) (q := P.under O) P hqp
    haveI := hQ'p
    have hQ'0 : Q' = ⊥ := by
      by_contra hne
      have hne' : Q'.height ≠ 0 := by
        rw [Ne, Ideal.height_eq_zero_iff, IsDomain.minimalPrimes_eq_singleton_bot, Set.mem_singleton_iff]
        exact hne
      have h1 : P.height ≤ ((1 : ℕ) : ℕ∞) := by rw [hP]; exact_mod_cast le_rfl
      have hlt := (Ideal.height_le_iff.mp h1) Q' hQ'p hQ'P
      exact hne' (ENat.lt_one_iff_eq_zero.mp (by exact_mod_cast hlt))
    rw [hQ'over.over, hQ'0, Ideal.under_def, Ideal.comap_bot_of_injective _ hinj]
  have hnf : ¬ IsField (Localization.AtPrime (P.under O)) := IsLocalization.AtPrime.not_isField O hp0 (Localization.AtPrime (P.under O))
  haveI : IsIntegrallyClosed (Localization.AtPrime (P.under O)) :=
    isIntegrallyClosed_of_isLocalization (Localization.AtPrime (P.under O)) (P.under O).primeCompl (P.under O).primeCompl_le_nonZeroDivisors
  have huniq : ∃! Q : Ideal (Localization.AtPrime (P.under O)), Q ≠ ⊥ ∧ Q.IsPrime := by
    refine ⟨IsLocalRing.maximalIdeal _, ⟨fun h => hnf (IsLocalRing.isField_iff_maximalIdeal_eq.mpr h), inferInstance⟩, ?_⟩
    rintro Q ⟨hQ0, hQp⟩
    haveI := hQp
    let Q₀ : Ideal O := Q.comap (algebraMap O (Localization.AtPrime (P.under O)))
    have hQ₀p : Q₀ ≤ (P.under O) := by
      intro b hb
      by_contra hbp'
      have hu : IsUnit (algebraMap O (Localization.AtPrime (P.under O)) b) :=
        (IsLocalization.AtPrime.isUnit_to_map_iff (Localization.AtPrime (P.under O)) (P.under O) b).mpr hbp'
      exact hQp.ne_top (Ideal.eq_top_of_isUnit_mem _ hb hu)
    have hQ₀0 : Q₀ ≠ ⊥ := by
      intro h0
      apply hQ0
      have := IsLocalization.map_under (P.under O).primeCompl (Localization.AtPrime (P.under O)) Q
      rw [show Ideal.under O Q = Q₀ from rfl, h0, Ideal.map_bot] at this
      exact this.symm
    have hQ₀eq : Q₀ = (P.under O) := by
      by_contra hne
      exact hQ₀0 (hp1 Q₀ inferInstance (lt_of_le_of_ne hQ₀p hne))
    have := IsLocalization.map_under (P.under O).primeCompl (Localization.AtPrime (P.under O)) Q
    rw [show Ideal.under O Q = Q₀ from rfl, hQ₀eq] at this
    rw [← this, Localization.AtPrime.map_eq_maximalIdeal]
  have h03 := (IsDiscreteValuationRing.TFAE (Localization.AtPrime (P.under O)) hnf).out 0 3
  haveI : IsDiscreteValuationRing (Localization.AtPrime (P.under O)) := h03.mpr ⟨inferInstance, huniq⟩

  let Cp := LocalizedModule (P.under O).primeCompl C
  let f : C →ₗ[O] Cp := LocalizedModule.mkLinearMap (P.under O).primeCompl C
  haveI : Module.Finite (Localization.AtPrime (P.under O)) Cp := Module.Finite.of_isLocalizedModule (P.under O).primeCompl f
  haveI : Module.Free (Localization.AtPrime (P.under O)) Cp := Module.free_of_finite_type_torsion_free'
  have hf : IsBaseChange (Localization.AtPrime (P.under O)) f := IsLocalizedModule.isBaseChange (P.under O).primeCompl _ f

  have hg : IsBaseChange (P.under O).ResidueField ((TensorProduct.mk (Localization.AtPrime (P.under O)) (P.under O).ResidueField Cp) 1) :=
    TensorProduct.isBaseChange (Localization.AtPrime (P.under O)) Cp (P.under O).ResidueField
  have hfib : IsBaseChange (P.under O).ResidueField
      ((((TensorProduct.mk (Localization.AtPrime (P.under O)) (P.under O).ResidueField Cp) 1).restrictScalars O) ∘ₗ f) := hf.comp hg
  have hrank₁ : Module.finrank (P.under O).ResidueField ((P.under O).Fiber C) = Module.finrank (Localization.AtPrime (P.under O)) Cp :=
    hfib.equiv.finrank_eq.trans Module.finrank_baseChange

  have hu : ∀ y : (P.under O).primeCompl, IsUnit (algebraMap O K₁ y) := fun y =>
    isUnit_iff_ne_zero.mpr (by
      rw [Ne, map_eq_zero_iff _ (IsFractionRing.injective O K₁)]
      exact fun h => y.2 (h ▸ (P.under O).zero_mem))
  letI algOpK : Algebra (Localization.AtPrime (P.under O)) K₁ :=
    (IsLocalization.lift (M := (P.under O).primeCompl) (S := Localization.AtPrime (P.under O)) hu).toAlgebra
  haveI : IsScalarTower O (Localization.AtPrime (P.under O)) K₁ :=
    IsScalarTower.of_algebraMap_eq fun b => (IsLocalization.lift_eq (M := (P.under O).primeCompl) (S := Localization.AtPrime (P.under O)) hu b).symm
  have hg₂ : IsBaseChange K₁ ((TensorProduct.mk (Localization.AtPrime (P.under O)) K₁ Cp) 1) :=
    TensorProduct.isBaseChange (Localization.AtPrime (P.under O)) Cp K₁
  have hgen : IsBaseChange K₁ ((((TensorProduct.mk (Localization.AtPrime (P.under O)) K₁ Cp) 1).restrictScalars O) ∘ₗ f) := hf.comp hg₂
  have hK : IsBaseChange K₁ (IsScalarTower.toAlgHom O C K).toLinearMap :=
    Algebra.IsAlgebraic.isBaseChange_of_isFractionRing O C K₁ K
  have hrank₂ : Module.finrank K₁ K = Module.finrank (Localization.AtPrime (P.under O)) Cp :=
    hK.equiv.finrank_eq.symm.trans (hgen.equiv.finrank_eq.trans Module.finrank_baseChange)

  have hs := Ideal.Fiber.lift_residueField_surjective (P.under O) P
  have hle := LinearMap.finrank_le_finrank_of_surjective
    (f := (Algebra.TensorProduct.lift (Algebra.ofId (P.under O).ResidueField P.ResidueField)
      (IsScalarTower.toAlgHom O C P.ResidueField) fun _ _ => Commute.all _ _).toLinearMap) hs
  calc Module.finrank (P.under O).ResidueField P.ResidueField
      ≤ Module.finrank (P.under O).ResidueField ((P.under O).Fiber C) := hle
    _ = Module.finrank (Localization.AtPrime (P.under O)) Cp := hrank₁
    _ = Module.finrank K₁ K := hrank₂.symm

end S_Ideal_finrank_residueField_le_finrank_of_height_eq_one
end P2MW

-- merged from Theorems/Thm_Ideal_finrank_residueField_le_finrank_of_height_eq_one.lean
section
set_option autoImplicit false

theorem Ideal.finrank_residueField_le_finrank_of_height_eq_one
    {O C : Type*} [CommRing O] [IsDomain O] [IsNoetherianRing O] [IsIntegrallyClosed O]
    [CommRing C] [IsDomain C] [IsNoetherianRing C]
    [Algebra O C] [Module.Finite O C] [NoZeroSMulDivisors O C]
    (K₁ K : Type*) [Field K₁] [Field K] [Algebra O K₁] [IsFractionRing O K₁] [Algebra C K] [IsFractionRing C K]
    [Algebra K₁ K] [Algebra O K] [IsScalarTower O K₁ K] [IsScalarTower O C K]
    [FiniteDimensional K₁ K]
    (P : Ideal C) [P.IsPrime] (hP : P.height = 1)
    [Algebra (Localization.AtPrime (P.under O)) (Localization.AtPrime P)]
    [Localization.AtPrime.IsLiesOverAlgebra (P.under O) P] :
    Module.Finite (P.under O).ResidueField P.ResidueField ∧
    Module.finrank (P.under O).ResidueField P.ResidueField ≤ Module.finrank K₁ K := by p2m_exact_reverting @_root_.P2MW.S_Ideal_finrank_residueField_le_finrank_of_height_eq_one.solution

end
