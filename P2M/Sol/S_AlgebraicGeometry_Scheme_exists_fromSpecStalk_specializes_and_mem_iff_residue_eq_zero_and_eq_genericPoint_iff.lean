import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.IdealSheaf.IrreducibleComponent
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_exists_fromSpecStalk_specializes_and_mem_iff_residue_eq_zero_and_eq_genericPoint_iff

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem solution
    {X : Scheme.{u}} [IsIntegral X] (x : X) (P : Ideal (X.presheaf.stalk x)) [hP : P.IsPrime] :
    ∃ hη : (X.fromSpecStalk x).base ⟨P, hP⟩ ⤳ x,
      (∀ b : X.presheaf.stalk x,
        b ∈ P ↔ X.residue ((X.fromSpecStalk x).base ⟨P, hP⟩) ((X.presheaf.stalkSpecializes hη).hom b) = 0) ∧
      ((X.fromSpecStalk x).base ⟨P, hP⟩ = genericPoint X ↔ P = ⊥) := by
  classical

  have hη : (X.fromSpecStalk x).base ⟨P, hP⟩ ⤳ x := by
    have : (X.fromSpecStalk x).base ⟨P, hP⟩ ∈ Set.range (X.fromSpecStalk x).base := ⟨_, rfl⟩
    rwa [Scheme.range_fromSpecStalk] at this
  refine ⟨hη, fun b => ?_, ?_⟩
  ·
    have hqc : (⟨P, hP⟩ : Spec (X.presheaf.stalk x)) ⤳ IsLocalRing.closedPoint (X.presheaf.stalk x) :=
      IsLocalRing.specializes_closedPoint _
    have hins : Inseparable ((X.fromSpecStalk x).base (IsLocalRing.closedPoint (X.presheaf.stalk x))) x := by
      rw [Scheme.fromSpecStalk_closedPoint]

    have key : X.presheaf.stalkSpecializes hη ≫ (X.fromSpecStalk x).stalkMap ⟨P, hP⟩ =
        StructureSheaf.toStalk (X.presheaf.stalk x) ⟨P, hP⟩ := by
      have h1 := (X.fromSpecStalk x).stalkSpecializes_stalkMap _ _ hqc
      have h2 : X.presheaf.stalkSpecializes hη = (X.presheaf.stalkCongr hins).inv ≫
          X.presheaf.stalkSpecializes ((X.fromSpecStalk x).base.hom.map_specializes hqc) := by
        rw [TopCat.Presheaf.stalkCongr_inv, TopCat.Presheaf.stalkSpecializes_comp]
      have h3 : (X.fromSpecStalk x).stalkMap (IsLocalRing.closedPoint (X.presheaf.stalk x)) =
          Scheme.stalkClosedPointTo (X.fromSpecStalk x) ≫ (stalkClosedPointIso (X.presheaf.stalk x)).inv := by
        rw [Scheme.stalkClosedPointTo, Category.assoc, Iso.hom_inv_id, Category.comp_id]
      rw [h2, Category.assoc, h1, h3, Scheme.stalkClosedPointTo_fromSpecStalk, stalkClosedPointIso_inv,
        Category.assoc, Iso.inv_hom_id_assoc]
      exact StructureSheaf.toStalk_stalkSpecializes hqc
    have keyb : ((X.fromSpecStalk x).stalkMap ⟨P, hP⟩).hom ((X.presheaf.stalkSpecializes hη).hom b) =
        (StructureSheaf.toStalk (X.presheaf.stalk x) ⟨P, hP⟩).hom b := by
      have := congrArg (fun φ => φ.hom b) key
      simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply] at this
      exact this

    letI : Algebra (X.presheaf.stalk x) ((Spec (X.presheaf.stalk x)).presheaf.stalk ⟨P, hP⟩) :=
      StructureSheaf.stalkAlgebra (R := X.presheaf.stalk x) ⟨P, hP⟩
    haveI : IsLocalization.AtPrime ((Spec (X.presheaf.stalk x)).presheaf.stalk ⟨P, hP⟩)
        (⟨P, hP⟩ : PrimeSpectrum (X.presheaf.stalk x)).asIdeal :=
      StructureSheaf.IsLocalization.to_stalk (X.presheaf.stalk x) ⟨P, hP⟩
    have hloc : b ∈ P ↔ (StructureSheaf.toStalk (X.presheaf.stalk x) ⟨P, hP⟩).hom b ∈
        IsLocalRing.maximalIdeal ((Spec (X.presheaf.stalk x)).presheaf.stalk ⟨P, hP⟩) :=
      (IsLocalization.AtPrime.to_map_mem_maximal_iff ((Spec (X.presheaf.stalk x)).presheaf.stalk ⟨P, hP⟩)
        (⟨P, hP⟩ : PrimeSpectrum (X.presheaf.stalk x)).asIdeal b).symm
    rw [hloc, ← keyb]
    refine (IsLocalRing.mem_maximalIdeal (R := (Spec (X.presheaf.stalk x)).presheaf.stalk ⟨P, hP⟩) _).trans ?_
    refine mem_nonunits_iff.trans ?_
    refine (isUnit_map_iff ((X.fromSpecStalk x).stalkMap ⟨P, hP⟩).hom _).not.trans ?_
    refine mem_nonunits_iff.symm.trans ?_
    refine (IsLocalRing.mem_maximalIdeal _).symm.trans ?_
    exact (IsLocalRing.residue_eq_zero_iff _).symm
  ·
    have hgen : (X.fromSpecStalk x).base (⊥ : PrimeSpectrum (X.presheaf.stalk x)) = genericPoint X := by
      obtain ⟨q₀, hq₀⟩ : genericPoint X ∈ Set.range (X.fromSpecStalk x).base := by
        rw [Scheme.range_fromSpecStalk]; exact genericPoint_specializes x
      have hb : (⊥ : PrimeSpectrum (X.presheaf.stalk x)) ⤳ q₀ := by
        have := genericPoint_specializes q₀
        rwa [genericPoint_eq_bot_of_affine] at this
      have h1 : (X.fromSpecStalk x).base (⊥ : PrimeSpectrum (X.presheaf.stalk x)) ⤳ genericPoint X :=
        hq₀ ▸ hb.map (X.fromSpecStalk x).base.hom.continuous
      exact (h1.antisymm (genericPoint_specializes _)).eq
    constructor
    · intro h
      have := (X.fromSpecStalk x).isEmbedding.injective (h.trans hgen.symm)
      exact congrArg PrimeSpectrum.asIdeal this
    · intro h
      have : (⟨P, hP⟩ : PrimeSpectrum (X.presheaf.stalk x)) = ⊥ := PrimeSpectrum.ext h
      rw [this]
      exact hgen

end S_AlgebraicGeometry_Scheme_exists_fromSpecStalk_specializes_and_mem_iff_residue_eq_zero_and_eq_genericPoint_iff
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_exists_fromSpecStalk_specializes_and_mem_iff_residue_eq_zero_and_eq_genericPoint_iff.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.Scheme.exists_fromSpecStalk_specializes_and_mem_iff_residue_eq_zero_and_eq_genericPoint_iff
    {X : Scheme.{u}} [IsIntegral X] (x : X) (P : Ideal (X.presheaf.stalk x)) [hP : P.IsPrime] :
    ∃ hη : (X.fromSpecStalk x).base ⟨P, hP⟩ ⤳ x,
      (∀ b : X.presheaf.stalk x,
        b ∈ P ↔ X.residue ((X.fromSpecStalk x).base ⟨P, hP⟩) ((X.presheaf.stalkSpecializes hη).hom b) = 0) ∧
      ((X.fromSpecStalk x).base ⟨P, hP⟩ = genericPoint X ↔ P = ⊥) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_exists_fromSpecStalk_specializes_and_mem_iff_residue_eq_zero_and_eq_genericPoint_iff.solution

end
