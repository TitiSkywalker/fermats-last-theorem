import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.Category.Ring.Epi
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Integral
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
import Mathlib.CategoryTheory.FiberedCategory.HomLift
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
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

namespace P2MW.S_AlgebraicGeometry_existsUnique_section_comp_eq_of_isFinite_of_isAlgClosed

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

namespace FinPtsExtAux

theorem ringHom_existsUnique {κ : Type u} [Field κ] [IsAlgClosed κ] {k : Type u} [Field k] (j : κ →+* k)
    {B : Type u} [CommRing B] (φ : κ →+* B) (hφ : φ.Finite) (ψ : B →+* k) (hψ : ψ.comp φ = j) :
    ∃! χ : B →+* κ, χ.comp φ = RingHom.id κ ∧ j.comp χ = ψ := by
  classical
  letI : Algebra κ B := φ.toAlgebra
  haveI : Module.Finite κ B := hφ
  let I : Ideal B := RingHom.ker ψ
  haveI : I.IsPrime := RingHom.ker_isPrime ψ
  haveI : IsDomain (B ⧸ I) := Ideal.Quotient.isDomain I
  haveI : Module.Finite κ (B ⧸ I) := Module.Finite.quotient κ I
  haveI : Algebra.IsIntegral κ (B ⧸ I) := Algebra.IsIntegral.of_finite κ (B ⧸ I)
  have hbij := IsAlgClosed.algebraMap_bijective_of_isIntegral (k := κ) (K := B ⧸ I)
  let ι : (B ⧸ I) ≃+* κ := (RingEquiv.ofBijective (algebraMap κ (B ⧸ I)) hbij).symm
  have hι : ∀ c : κ, ι (algebraMap κ (B ⧸ I) c) = c := fun c =>
    (RingEquiv.ofBijective (algebraMap κ (B ⧸ I)) hbij).symm_apply_apply c
  have hι' : ∀ y : B ⧸ I, algebraMap κ (B ⧸ I) (ι y) = y := fun y =>
    (RingEquiv.ofBijective (algebraMap κ (B ⧸ I)) hbij).apply_symm_apply y
  let χ : B →+* κ := ι.toRingHom.comp (Ideal.Quotient.mk I)
  have hφalg : ∀ c : κ, φ c = algebraMap κ B c := fun c => rfl
  have hχφ : χ.comp φ = RingHom.id κ := by
    ext c
    show ι (Ideal.Quotient.mk I (φ c)) = c
    rw [hφalg, Ideal.Quotient.mk_algebraMap, hι]
  have hjχ : j.comp χ = ψ := by
    ext b
    show j (ι (Ideal.Quotient.mk I b)) = ψ b
    obtain ⟨c, hc⟩ := hbij.2 (Ideal.Quotient.mk I b)
    rw [← hc, hι]

    rw [← Ideal.Quotient.mk_algebraMap, ← hφalg, Ideal.Quotient.eq] at hc
    have h3 : ψ (φ c) - ψ b = 0 := by rw [← map_sub]; exact hc
    rw [← hψ, RingHom.comp_apply]
    exact (sub_eq_zero.mp h3)
  refine ⟨χ, ⟨hχφ, hjχ⟩, fun χ' hχ' => ?_⟩
  apply RingHom.ext
  intro b
  apply j.injective
  have h1 : j (χ' b) = ψ b := by rw [← hχ'.2]; rfl
  have h2 : j (χ b) = ψ b := by rw [← hjχ]; rfl
  rw [h1, h2]

end FinPtsExtAux

theorem solution
    {κ : Type u} [Field κ] [IsAlgClosed κ] {k : Type u} [Field k] (j : κ →+* k)
    {Z : Scheme.{u}} (g : Z ⟶ Spec (CommRingCat.of κ)) [IsFinite g]
    (x : Spec (CommRingCat.of k) ⟶ Z) (hx : x ≫ g = Spec.map (CommRingCat.ofHom j)) :
    ∃! z : Spec (CommRingCat.of κ) ⟶ Z, z ≫ g = 𝟙 _ ∧ Spec.map (CommRingCat.ofHom j) ≫ z = x := by
  classical

  haveI : IsAffineHom g := inferInstance
  haveI : IsAffine Z := isAffine_of_isAffineHom g
  let eZ : Z ≅ Spec Γ(Z, ⊤) := Z.isoSpec

  let φ' : CommRingCat.of κ ⟶ Γ(Z, ⊤) := Spec.preimage (eZ.inv ≫ g)
  have hφ' : Spec.map φ' = eZ.inv ≫ g := Spec.map_preimage _
  let ψ' : Γ(Z, ⊤) ⟶ CommRingCat.of k := Spec.preimage (x ≫ eZ.hom)
  have hψ' : Spec.map ψ' = x ≫ eZ.hom := Spec.map_preimage _

  have hcomp : φ' ≫ ψ' = CommRingCat.ofHom j := by
    apply Spec.map_injective
    rw [Spec.map_comp, hψ', hφ', Category.assoc, eZ.hom_inv_id_assoc, hx]

  have hfin : (CommRingCat.Hom.hom φ').Finite := by
    rw [← IsFinite.SpecMap_iff, hφ']
    infer_instance

  obtain ⟨χ, ⟨hχφ, hjχ⟩, huniq⟩ := FinPtsExtAux.ringHom_existsUnique j (CommRingCat.Hom.hom φ') hfin
    (CommRingCat.Hom.hom ψ') (by rw [← CommRingCat.hom_comp, hcomp, CommRingCat.hom_ofHom])
  refine ⟨Spec.map (CommRingCat.ofHom χ) ≫ eZ.inv, ⟨?_, ?_⟩, ?_⟩
  ·
    rw [Category.assoc, ← hφ', ← Spec.map_comp]
    have : φ' ≫ CommRingCat.ofHom χ = 𝟙 _ := by
      apply CommRingCat.hom_ext; rw [CommRingCat.hom_comp, CommRingCat.hom_ofHom, hχφ, CommRingCat.hom_id]
    rw [this, Spec.map_id]
  ·
    rw [← Category.assoc, ← Spec.map_comp]
    have : CommRingCat.ofHom χ ≫ CommRingCat.ofHom j = ψ' := by
      apply CommRingCat.hom_ext; rw [CommRingCat.hom_comp, CommRingCat.hom_ofHom, CommRingCat.hom_ofHom, hjχ]
    rw [this, hψ', Category.assoc, eZ.hom_inv_id, Category.comp_id]
  ·
    intro z' ⟨hz1, hz2⟩
    let χ' : Γ(Z, ⊤) ⟶ CommRingCat.of κ := Spec.preimage (z' ≫ eZ.hom)
    have hχ' : Spec.map χ' = z' ≫ eZ.hom := Spec.map_preimage _
    have e1 : (CommRingCat.Hom.hom χ').comp (CommRingCat.Hom.hom φ') = RingHom.id κ := by
      rw [← CommRingCat.hom_comp]
      have : φ' ≫ χ' = 𝟙 _ := by
        apply Spec.map_injective
        rw [Spec.map_comp, hχ', hφ', Category.assoc, eZ.hom_inv_id_assoc, hz1, Spec.map_id]
      rw [this, CommRingCat.hom_id]
    have e2 : j.comp (CommRingCat.Hom.hom χ') = CommRingCat.Hom.hom ψ' := by
      have : χ' ≫ CommRingCat.ofHom j = ψ' := by
        apply Spec.map_injective
        rw [Spec.map_comp, hχ', hψ', ← Category.assoc, hz2]
      rw [← this, CommRingCat.hom_comp, CommRingCat.hom_ofHom]
    have := huniq (CommRingCat.Hom.hom χ') ⟨e1, e2⟩

    symm
    rw [Iso.comp_inv_eq, ← this, CommRingCat.ofHom_hom, hχ']

end S_AlgebraicGeometry_existsUnique_section_comp_eq_of_isFinite_of_isAlgClosed
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_existsUnique_section_comp_eq_of_isFinite_of_isAlgClosed.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.existsUnique_section_comp_eq_of_isFinite_of_isAlgClosed
    {κ : Type u} [Field κ] [IsAlgClosed κ] {k : Type u} [Field k] (j : κ →+* k)
    {Z : Scheme.{u}} (g : Z ⟶ Spec (CommRingCat.of κ)) [IsFinite g]
    (x : Spec (CommRingCat.of k) ⟶ Z) (hx : x ≫ g = Spec.map (CommRingCat.ofHom j)) :
    ∃! z : Spec (CommRingCat.of κ) ⟶ Z, z ≫ g = 𝟙 _ ∧ Spec.map (CommRingCat.ofHom j) ≫ z = x := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_existsUnique_section_comp_eq_of_isFinite_of_isAlgClosed.solution

end
