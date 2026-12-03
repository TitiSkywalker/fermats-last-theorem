import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Pullbacks
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.AffineScheme
import Mathlib.AlgebraicGeometry.Gluing
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Cartesian.Over
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_iso_pullback_residue_of_iso_pullback

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    {A A₁ : Type u} [CommRing A] [IsLocalRing A] [CommRing A₁] [IsLocalRing A₁]
    (ι₁ : A₁ →+* A) [IsLocalHom ι₁] (hres₁ : Function.Surjective ((IsLocalRing.residue A).comp ι₁))
    {X X₁ : Scheme.{u}} (toBase : X ⟶ Spec (CommRingCat.of A)) (f₁ : X₁ ⟶ Spec (CommRingCat.of A₁))
    (e₁ : X ≅ pullback f₁ (Spec.map (CommRingCat.ofHom ι₁)))
    (he₁ : e₁.hom ≫ pullback.snd f₁ (Spec.map (CommRingCat.ofHom ι₁)) = toBase) :
    ∃ ρ : pullback toBase (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A))) ≅
        pullback f₁ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A₁))),
      ρ.hom ≫ pullback.fst f₁ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A₁))) =
        pullback.fst toBase (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A))) ≫
          e₁.hom ≫ pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁)) := by

  have hκcomp : (IsLocalRing.ResidueField.map ι₁).comp (IsLocalRing.residue A₁) = (IsLocalRing.residue A).comp ι₁ :=
    IsLocalRing.ResidueField.map_comp_residue ι₁
  have hbij : Function.Bijective (IsLocalRing.ResidueField.map ι₁) := by
    refine ⟨(IsLocalRing.ResidueField.map ι₁).injective, ?_⟩
    have h : Function.Surjective ((IsLocalRing.ResidueField.map ι₁).comp (IsLocalRing.residue A₁)) := by rw [hκcomp]; exact hres₁
    rw [RingHom.coe_comp] at h
    exact Function.Surjective.of_comp h
  have hε1 : (RingEquiv.ofBijective (IsLocalRing.ResidueField.map ι₁) hbij).symm.toRingHom.comp (IsLocalRing.ResidueField.map ι₁) = RingHom.id _ := by
    ext x; exact (RingEquiv.ofBijective (IsLocalRing.ResidueField.map ι₁) hbij).symm_apply_apply x
  have hε2 : (IsLocalRing.ResidueField.map ι₁).comp (RingEquiv.ofBijective (IsLocalRing.ResidueField.map ι₁) hbij).symm.toRingHom = RingHom.id _ := by
    ext x; exact (RingEquiv.ofBijective (IsLocalRing.ResidueField.map ι₁) hbij).apply_symm_apply x

  have hκ1 : (Spec.map (CommRingCat.ofHom (IsLocalRing.ResidueField.map ι₁))) ≫ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A₁))) = (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A))) ≫ (Spec.map (CommRingCat.ofHom ι₁)) := by
    rw [← Spec.map_comp, ← Spec.map_comp, ← CommRingCat.ofHom_comp, ← CommRingCat.ofHom_comp, hκcomp]
  have hκ2 : (Spec.map (CommRingCat.ofHom (IsLocalRing.ResidueField.map ι₁))) ≫ (Spec.map (CommRingCat.ofHom (RingEquiv.ofBijective (IsLocalRing.ResidueField.map ι₁) hbij).symm.toRingHom)) = 𝟙 _ := by
    rw [← Spec.map_comp, ← CommRingCat.ofHom_comp, hε2, CommRingCat.ofHom_id, Spec.map_id]
  have hκ3 : (Spec.map (CommRingCat.ofHom (RingEquiv.ofBijective (IsLocalRing.ResidueField.map ι₁) hbij).symm.toRingHom)) ≫ (Spec.map (CommRingCat.ofHom (IsLocalRing.ResidueField.map ι₁))) = 𝟙 _ := by
    rw [← Spec.map_comp, ← CommRingCat.ofHom_comp, hε1, CommRingCat.ofHom_id, Spec.map_id]
  have hκ4 : (Spec.map (CommRingCat.ofHom (RingEquiv.ofBijective (IsLocalRing.ResidueField.map ι₁) hbij).symm.toRingHom)) ≫ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A))) ≫ (Spec.map (CommRingCat.ofHom ι₁)) = (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A₁))) := by
    rw [← Spec.map_comp, ← Spec.map_comp, ← CommRingCat.ofHom_comp, ← CommRingCat.ofHom_comp, ← hκcomp,
      ← RingHom.comp_assoc, hε1, RingHom.id_comp]

  have wF : (pullback.fst toBase (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A))) ≫ e₁.hom ≫ pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))) ≫ f₁ =
      (pullback.snd toBase (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A))) ≫ (Spec.map (CommRingCat.ofHom (IsLocalRing.ResidueField.map ι₁)))) ≫ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A₁))) := by
    calc (pullback.fst toBase (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A))) ≫ e₁.hom ≫ pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))) ≫ f₁
        = pullback.fst toBase (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A))) ≫ e₁.hom ≫ (pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁)) ≫ f₁) := by
          simp only [Category.assoc]
      _ = pullback.fst toBase (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A))) ≫ (e₁.hom ≫ pullback.snd f₁ (Spec.map (CommRingCat.ofHom ι₁))) ≫ (Spec.map (CommRingCat.ofHom ι₁)) := by
          rw [pullback.condition]; simp only [Category.assoc]
      _ = (pullback.fst toBase (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A))) ≫ toBase) ≫ (Spec.map (CommRingCat.ofHom ι₁)) := by rw [he₁, Category.assoc]
      _ = pullback.snd toBase (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A))) ≫ ((Spec.map (CommRingCat.ofHom (IsLocalRing.residue A))) ≫ (Spec.map (CommRingCat.ofHom ι₁))) := by rw [pullback.condition, Category.assoc]
      _ = (pullback.snd toBase (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A))) ≫ (Spec.map (CommRingCat.ofHom (IsLocalRing.ResidueField.map ι₁)))) ≫ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A₁))) := by rw [← hκ1, Category.assoc]

  have wG0 : pullback.fst f₁ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A₁))) ≫ f₁ = (pullback.snd f₁ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A₁))) ≫ (Spec.map (CommRingCat.ofHom (RingEquiv.ofBijective (IsLocalRing.ResidueField.map ι₁) hbij).symm.toRingHom)) ≫ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A)))) ≫ (Spec.map (CommRingCat.ofHom ι₁)) := by
    rw [pullback.condition]
    simp only [Category.assoc]
    rw [hκ4]
  have wG : (pullback.lift (pullback.fst f₁ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A₁)))) (pullback.snd f₁ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A₁))) ≫ (Spec.map (CommRingCat.ofHom (RingEquiv.ofBijective (IsLocalRing.ResidueField.map ι₁) hbij).symm.toRingHom)) ≫ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A)))) wG0 ≫ e₁.inv) ≫ toBase =
      (pullback.snd f₁ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A₁))) ≫ (Spec.map (CommRingCat.ofHom (RingEquiv.ofBijective (IsLocalRing.ResidueField.map ι₁) hbij).symm.toRingHom))) ≫ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A))) := by
    rw [Category.assoc, ← he₁, e₁.inv_hom_id_assoc, pullback.lift_snd, Category.assoc]

  refine ⟨⟨pullback.lift (pullback.fst toBase (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A))) ≫ e₁.hom ≫ pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))) (pullback.snd toBase (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A))) ≫ (Spec.map (CommRingCat.ofHom (IsLocalRing.ResidueField.map ι₁)))) wF,
    pullback.lift (pullback.lift (pullback.fst f₁ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A₁)))) (pullback.snd f₁ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A₁))) ≫ (Spec.map (CommRingCat.ofHom (RingEquiv.ofBijective (IsLocalRing.ResidueField.map ι₁) hbij).symm.toRingHom)) ≫ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A)))) wG0 ≫ e₁.inv)
      (pullback.snd f₁ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A₁))) ≫ (Spec.map (CommRingCat.ofHom (RingEquiv.ofBijective (IsLocalRing.ResidueField.map ι₁) hbij).symm.toRingHom))) wG, ?_, ?_⟩, ?_⟩
  ·
    apply pullback.hom_ext
    · rw [Category.id_comp, Category.assoc, pullback.lift_fst]
      have hFG0 : pullback.lift (pullback.fst toBase (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A))) ≫ e₁.hom ≫ pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))) (pullback.snd toBase (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A))) ≫ (Spec.map (CommRingCat.ofHom (IsLocalRing.ResidueField.map ι₁)))) wF ≫
          pullback.lift (pullback.fst f₁ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A₁)))) (pullback.snd f₁ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A₁))) ≫ (Spec.map (CommRingCat.ofHom (RingEquiv.ofBijective (IsLocalRing.ResidueField.map ι₁) hbij).symm.toRingHom)) ≫ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A)))) wG0 =
          pullback.fst toBase (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A))) ≫ e₁.hom := by
        apply pullback.hom_ext
        · rw [Category.assoc, pullback.lift_fst, pullback.lift_fst, Category.assoc]
        · rw [Category.assoc, pullback.lift_snd, ← Category.assoc, pullback.lift_snd, Category.assoc,
            ← Category.assoc (Spec.map (CommRingCat.ofHom (IsLocalRing.ResidueField.map ι₁))), hκ2, Category.id_comp, Category.assoc, he₁, pullback.condition]
      rw [← Category.assoc, hFG0, Category.assoc, e₁.hom_inv_id, Category.comp_id]
    · rw [Category.id_comp, Category.assoc, pullback.lift_snd, ← Category.assoc, pullback.lift_snd,
        Category.assoc, hκ2, Category.comp_id]
  ·
    apply pullback.hom_ext
    · rw [Category.id_comp, Category.assoc, pullback.lift_fst, ← Category.assoc, pullback.lift_fst,
        Category.assoc, e₁.inv_hom_id_assoc, pullback.lift_fst]
    · rw [Category.id_comp, Category.assoc, pullback.lift_snd, ← Category.assoc, pullback.lift_snd,
        Category.assoc, hκ3, Category.comp_id]
  ·
    exact pullback.lift_fst _ _ _

end S_AlgebraicGeometry_exists_iso_pullback_residue_of_iso_pullback
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_iso_pullback_residue_of_iso_pullback.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.exists_iso_pullback_residue_of_iso_pullback
    {A A₁ : Type u} [CommRing A] [IsLocalRing A] [CommRing A₁] [IsLocalRing A₁]
    (ι₁ : A₁ →+* A) [IsLocalHom ι₁] (hres₁ : Function.Surjective ((IsLocalRing.residue A).comp ι₁))
    {X X₁ : Scheme.{u}} (toBase : X ⟶ Spec (CommRingCat.of A)) (f₁ : X₁ ⟶ Spec (CommRingCat.of A₁))
    (e₁ : X ≅ pullback f₁ (Spec.map (CommRingCat.ofHom ι₁)))
    (he₁ : e₁.hom ≫ pullback.snd f₁ (Spec.map (CommRingCat.ofHom ι₁)) = toBase) :
    ∃ ρ : pullback toBase (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A))) ≅
        pullback f₁ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A₁))),
      ρ.hom ≫ pullback.fst f₁ (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A₁))) =
        pullback.fst toBase (Spec.map (CommRingCat.ofHom (IsLocalRing.residue A))) ≫
          e₁.hom ≫ pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁)) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_iso_pullback_residue_of_iso_pullback.solution

end
