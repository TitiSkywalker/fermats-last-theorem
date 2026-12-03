import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Artinian
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Finite
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Shift.Basic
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_bijective_algebraMap_appTop_of_isProper_of_isIntegral

set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 6400000

set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry Polynomial AlgebraicGeometry.Polynomial"

theorem solution
    (k : Type u) [Field k] [IsAlgClosed k] {X : Scheme.{u}}
    (fX : X ⟶ Spec (CommRingCat.of k)) [IsProper fX] [IsIntegral X] :
    Function.Bijective ((Scheme.ΓSpecIso (CommRingCat.of k)).inv ≫ fX.appTop).hom := by
  set φ : k →+* Γ(X, ⊤) := ((Scheme.ΓSpecIso (CommRingCat.of k)).inv ≫ fX.appTop).hom with hφ
  haveI : Nonempty (⊤ : X.Opens) := by
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    exact ⟨⟨x, trivial⟩⟩
  haveI : IsDomain Γ(X, ⊤) := IsIntegral.component_integral ⊤
  refine ⟨φ.injective, fun a => ?_⟩

  let ψ : k[X] →+* Γ(X, ⊤) := Polynomial.eval₂RingHom φ a
  let g : X ⟶ Spec (CommRingCat.of k[X]) := X.toSpecΓ ≫ Spec.map (CommRingCat.ofHom ψ)
  let π : Spec (CommRingCat.of k[X]) ⟶ Spec (CommRingCat.of k) :=
    Spec.map (CommRingCat.ofHom (algebraMap k k[X]))
  have hψC : ψ.comp (algebraMap k k[X]) = φ := by
    ext x
    simp [ψ, Polynomial.algebraMap_eq]
  have hfX : fX = X.toSpecΓ ≫ Spec.map (CommRingCat.ofHom φ) := by
    have h1 := Scheme.toSpecΓ_naturality fX
    rw [← SpecMap_ΓSpecIso_hom] at h1
    calc fX = (fX ≫ Spec.map (Scheme.ΓSpecIso (CommRingCat.of k)).hom) ≫
          Spec.map (Scheme.ΓSpecIso (CommRingCat.of k)).inv := by
            rw [Category.assoc, ← Spec.map_comp, Iso.inv_hom_id, Spec.map_id, Category.comp_id]
      _ = X.toSpecΓ ≫ Spec.map fX.appTop ≫ Spec.map (Scheme.ΓSpecIso (CommRingCat.of k)).inv := by
            rw [h1, Category.assoc]
      _ = X.toSpecΓ ≫ Spec.map (CommRingCat.ofHom φ) := by
            rw [← Spec.map_comp, hφ, CommRingCat.ofHom_hom]
  have hgπ : g ≫ π = fX := by
    rw [hfX]
    change (X.toSpecΓ ≫ Spec.map (CommRingCat.ofHom ψ)) ≫ Spec.map (CommRingCat.ofHom (algebraMap k k[X])) = _
    rw [Category.assoc, ← Spec.map_comp, ← CommRingCat.ofHom_comp, hψC]
  haveI : IsProper (g ≫ π) := by rw [hgπ]; infer_instance
  haveI : IsProper g := IsProper.of_comp g π
  by_cases hsurj : Function.Surjective g.base
  ·
    exfalso
    haveI : Surjective g := ⟨hsurj⟩
    have hπ : UniversallyClosed π := UniversallyClosed.of_comp_surjective g π
    have hint : IsIntegralHom π :=
      IsIntegralHom.iff_universallyClosed_and_isAffineHom.mpr ⟨hπ, inferInstance⟩
    have hI : (algebraMap k k[X]).IsIntegral := IsIntegralHom.SpecMap_iff.mp hint
    haveI : Algebra.IsIntegral k k[X] := ⟨hI⟩
    exact Polynomial.not_finite (Algebra.IsIntegral.finite (R := k) (A := k[X]))
  ·
    obtain ⟨P, hP⟩ := not_forall.mp hsurj
    have hclosed : IsClosed (Set.range g.base) := g.isClosedMap.isClosed_range
    have hirr : IsIrreducible (Set.range g.base) := by
      rw [← Set.image_univ]
      exact (IrreducibleSpace.isIrreducible_univ X).image _ g.base.hom.continuous.continuousOn
    set 𝔭 := PrimeSpectrum.vanishingIdeal (Set.range g.base) with h𝔭def
    have h𝔭 : 𝔭.IsPrime := PrimeSpectrum.isIrreducible_iff_vanishingIdeal_isPrime.mp hirr
    have hrange : Set.range g.base = PrimeSpectrum.zeroLocus (𝔭 : Set k[X]) := by
      rw [h𝔭def, PrimeSpectrum.zeroLocus_vanishingIdeal_eq_closure]
      exact hclosed.closure_eq.symm
    have hne : 𝔭 ≠ ⊥ := by
      intro h
      apply hP
      have : P ∈ Set.range g.base := by
        rw [hrange, h, PrimeSpectrum.zeroLocus_bot]
        exact Set.mem_univ _
      exact this
    obtain ⟨p, hp𝔭, hp⟩ := h𝔭.exists_mem_prime_of_ne_bot hne
    have hdeg := IsAlgClosed.degree_eq_one_of_irreducible k hp.irreducible
    obtain ⟨c, hc⟩ : ∃ c, p.IsRoot c := Polynomial.exists_root_of_degree_eq_one hdeg
    have hXc : Polynomial.X - Polynomial.C c ∈ 𝔭 := by
      obtain ⟨q, hq⟩ := (Polynomial.dvd_iff_isRoot.mpr hc)
      have hq0 : q ≠ 0 := by rintro rfl; rw [mul_zero] at hq; exact hp.ne_zero hq
      rcases h𝔭.mem_or_mem (hq ▸ hp𝔭) with h | h
      · exact h
      · exfalso
        have hnd : p.natDegree = 1 := Polynomial.natDegree_eq_of_degree_eq_some hdeg
        have h1 := congrArg Polynomial.natDegree hq
        rw [Polynomial.natDegree_mul (Polynomial.X_sub_C_ne_zero c) hq0, Polynomial.natDegree_X_sub_C, hnd] at h1
        have hq0' : q.natDegree = 0 := by omega
        have hqC : q = Polynomial.C (q.coeff 0) := Polynomial.eq_C_of_natDegree_eq_zero hq0'
        have hcoeff : q.coeff 0 ≠ 0 := by
          intro h0; apply hq0; rw [hqC, h0, map_zero]
        have hunit : IsUnit q := by
          rw [hqC]; exact Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr hcoeff)
        exact h𝔭.ne_top (Ideal.eq_top_of_isUnit_mem _ h hunit)

    have hval : ∀ x : X, x ∉ X.basicOpen (a - φ c) := by
      intro x hx
      have hmem : g.base x ∈ PrimeSpectrum.zeroLocus (𝔭 : Set k[X]) := hrange ▸ ⟨x, rfl⟩
      have h2 : Polynomial.X - Polynomial.C c ∈ (g.base x).asIdeal := hmem hXc
      have h3 : (g.base x).asIdeal = Ideal.comap ψ (X.toSpecΓ.base x).asIdeal := rfl
      rw [h3, Ideal.mem_comap] at h2
      have h4 : ψ (Polynomial.X - Polynomial.C c) = a - φ c := by simp [ψ]
      rw [h4] at h2
      have h5 : x ∈ X.toSpecΓ ⁻¹ᵁ (PrimeSpectrum.basicOpen (a - φ c)) := by
        rw [Scheme.toSpecΓ_preimage_basicOpen]; exact hx
      exact (PrimeSpectrum.mem_basicOpen _ _).mp h5 h2
    have hbot : X.basicOpen (a - φ c) = ⊥ :=
      le_bot_iff.mp fun x hx => (hval x hx).elim
    have h0 := (basicOpen_eq_bot_iff _).mp hbot
    exact ⟨c, (sub_eq_zero.mp h0).symm⟩

end S_AlgebraicGeometry_bijective_algebraMap_appTop_of_isProper_of_isIntegral
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_bijective_algebraMap_appTop_of_isProper_of_isIntegral.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry Polynomial
set_option synthInstance.maxHeartbeats 400000
set_option maxHeartbeats 800000

theorem AlgebraicGeometry.bijective_algebraMap_appTop_of_isProper_of_isIntegral
    (k : Type u) [Field k] [IsAlgClosed k] {X : Scheme.{u}}
    (fX : X ⟶ Spec (CommRingCat.of k)) [IsProper fX] [IsIntegral X] :
    Function.Bijective ((Scheme.ΓSpecIso (CommRingCat.of k)).inv ≫ fX.appTop).hom := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_bijective_algebraMap_appTop_of_isProper_of_isIntegral.solution

end
