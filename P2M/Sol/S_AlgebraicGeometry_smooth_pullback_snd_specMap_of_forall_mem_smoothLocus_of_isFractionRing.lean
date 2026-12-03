import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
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
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.LocallyStandardSmooth
import Mathlib.RingTheory.Smooth.Field
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_smooth_pullback_snd_specMap_of_forall_mem_smoothLocus_of_isFractionRing

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem solution
    {A : Type u} [CommRing A] [IsDomain A] (L : Type u) [Field L] [Algebra A L] [IsFractionRing A L]
    {X : Scheme.{u}} (f : X ⟶ Spec (.of A)) [LocallyOfFinitePresentation f]
    (hgen : ∀ x : X, (f.base x).asIdeal = ⊥ → x ∈ f.smoothLocus) :
    Smooth (Limits.pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap A L)))) := by
  classical
  set jL := Spec.map (CommRingCat.ofHom (algebraMap A L)) with hjL
  set fst := pullback.fst f jL with hfst
  set snd := pullback.snd f jL with hsnd
  set V : X.Opens := f.smoothLocus with hV

  haveI hsm : Smooth (V.ι ≫ f) := by
    rw [← Scheme.Hom.smoothLocus_eq_top_iff, ← Scheme.Hom.preimage_smoothLocus_eq]
    exact Scheme.Opens.ι_preimage_self V

  have hsq : IsPullback fst snd f jL := IsPullback.of_hasPullback f jL
  have hsqV : IsPullback (fst ∣_ V) ((fst ⁻¹ᵁ V).ι ≫ snd) (V.ι ≫ f) jL :=
    (isPullback_morphismRestrict fst V).paste_vert hsq
  haveI : Smooth ((fst ⁻¹ᵁ V).ι ≫ snd) := MorphismProperty.of_isPullback (P := @Smooth) hsqV hsm

  have hmem : ∀ z : ↑(pullback f jL), fst.base z ∈ V := by
    intro z
    apply hgen
    have h1 : f.base (fst.base z) = jL.base (snd.base z) := by
      change (fst ≫ f).base z = (snd ≫ jL).base z
      rw [pullback.condition]
    rw [h1]
    change Ideal.comap (algebraMap A L) (snd.base z).asIdeal = ⊥
    have h2 : (snd.base z).asIdeal = ⊥ := by
      ext a; simp only [Ideal.mem_bot]
      constructor
      · intro ha; by_contra hne
        exact (snd.base z).isPrime.ne_top (Ideal.eq_top_of_isUnit_mem _ ha (IsUnit.mk0 a hne))
      · rintro rfl; exact Ideal.zero_mem _
    rw [h2, Ideal.comap_bot_of_injective _ (IsFractionRing.injective A L)]

  have htop : ((fst ⁻¹ᵁ V).ι ≫ snd).smoothLocus = ⊤ := Scheme.Hom.smoothLocus_eq_top _
  rw [← Scheme.Hom.preimage_smoothLocus_eq] at htop
  rw [← Scheme.Hom.smoothLocus_eq_top_iff]
  refine top_le_iff.mp (fun z _ => ?_)
  have hz' : (⟨z, hmem z⟩ : ↥(fst ⁻¹ᵁ V)) ∈ (fst ⁻¹ᵁ V).ι ⁻¹ᵁ snd.smoothLocus := by
    rw [htop]; trivial
  exact hz'

end S_AlgebraicGeometry_smooth_pullback_snd_specMap_of_forall_mem_smoothLocus_of_isFractionRing
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_smooth_pullback_snd_specMap_of_forall_mem_smoothLocus_of_isFractionRing.lean
section
set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

universe u

theorem AlgebraicGeometry.smooth_pullback_snd_specMap_of_forall_mem_smoothLocus_of_isFractionRing
    {A : Type u} [CommRing A] [IsDomain A] (L : Type u) [Field L] [Algebra A L] [IsFractionRing A L]
    {X : Scheme.{u}} (f : X ⟶ Spec (.of A)) [LocallyOfFinitePresentation f]
    (hgen : ∀ x : X, (f.base x).asIdeal = ⊥ → x ∈ f.smoothLocus) :
    Smooth (Limits.pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap A L)))) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_smooth_pullback_snd_specMap_of_forall_mem_smoothLocus_of_isFractionRing.solution

end
