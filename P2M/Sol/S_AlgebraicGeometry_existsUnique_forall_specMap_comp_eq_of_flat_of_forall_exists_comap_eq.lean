import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Sites.Fpqc
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.EffectiveEpi
import Mathlib.AlgebraicGeometry.Morphisms.Finite
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyOpen
import Mathlib.AlgebraicGeometry.Sites.SheafQuasiCompact
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Shift.Basic
import Mathlib.CategoryTheory.Sites.EffectiveEpimorphic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_existsUnique_forall_specMap_comp_eq_of_flat_of_forall_exists_comap_eq

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry
open scoped TensorProduct

theorem solution
    {B : Type u} [CommRing B] {ι : Type u} [Finite ι]
    (B' : ι → Type u) [∀ i, CommRing (B' i)] [∀ i, Algebra B (B' i)] [∀ i, Module.Flat B (B' i)]
    (hcov : ∀ 𝔭 : PrimeSpectrum B, ∃ (i : ι) (𝔮 : PrimeSpectrum (B' i)), PrimeSpectrum.comap (algebraMap B (B' i)) 𝔮 = 𝔭)
    {T : Scheme.{u}} (φ' : ∀ i, Spec (CommRingCat.of (B' i)) ⟶ T)
    (h : ∀ i j, Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeLeftRingHom : B' i →+* B' i ⊗[B] B' j)) ≫ φ' i =
      Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight : B' j →ₐ[B] B' i ⊗[B] B' j).toRingHom) ≫ φ' j) :
    ∃! φ : Spec (CommRingCat.of B) ⟶ T, ∀ i, Spec.map (CommRingCat.ofHom (algebraMap B (B' i))) ≫ φ = φ' i := by

  let π : ∀ i, Spec (CommRingCat.of (B' i)) ⟶ Spec (CommRingCat.of B) :=
    fun i => Spec.map (CommRingCat.ofHom (algebraMap B (B' i)))
  have hflat : ∀ i, Flat (π i) := fun i => by
    rw [HasRingHomProperty.Spec_iff (P := @Flat), CommRingCat.hom_ofHom, RingHom.flat_algebraMap_iff]
    infer_instance
  let 𝒰 : (Spec (CommRingCat.of B)).Cover (Scheme.precoverage @Flat) :=
    Scheme.Cover.mkOfCovers ι (fun i => Spec (CommRingCat.of (B' i))) π
      (fun x => by
        obtain ⟨i, 𝔮, h𝔮⟩ := hcov x
        exact ⟨i, 𝔮, h𝔮⟩)
      hflat
  haveI : Finite 𝒰.I₀ := ‹Finite ι›
  haveI : ∀ i : 𝒰.I₀, QuasiCompact (𝒰.f i) := fun i => (inferInstance : QuasiCompact (π i))
  haveI : QuasiCompactCover 𝒰.toPreZeroHypercover := QuasiCompactCover.of_finite
  have hmem := Scheme.Cover.mem_propQCTopology 𝒰
  have hsheaf : Presieve.IsSheafFor (yoneda.obj T) (Presieve.ofArrows 𝒰.X 𝒰.f) :=
    (GrothendieckTopology.Subcanonical.isSheaf_of_isRepresentable (J := Scheme.fpqcTopology) (yoneda.obj T)).isSheafFor _ hmem
  rw [Presieve.isSheafFor_arrows_iff] at hsheaf
  have hcompat : Presieve.Arrows.Compatible (yoneda.obj T) 𝒰.f φ' := by
    intro i j Z gi gj hg
    simp only [yoneda_obj_map, Quiver.Hom.unop_op]
    show gi ≫ φ' i = gj ≫ φ' j
    have e1 : gi = pullback.lift gi gj hg ≫ pullback.fst _ _ := (pullback.lift_fst _ _ _).symm
    have e2 : gj = pullback.lift gi gj hg ≫ pullback.snd _ _ := (pullback.lift_snd _ _ _).symm
    have key : pullback.fst (𝒰.f i) (𝒰.f j) ≫ φ' i = pullback.snd (𝒰.f i) (𝒰.f j) ≫ φ' j := by
      show pullback.fst (π i) (π j) ≫ φ' i = pullback.snd (π i) (π j) ≫ φ' j
      rw [← pullbackSpecIso_hom_fst B (B' i) (B' j), ← pullbackSpecIso_hom_snd B (B' i) (B' j),
        Category.assoc, Category.assoc, h i j]
      rfl
    calc gi ≫ φ' i = (pullback.lift gi gj hg ≫ pullback.fst _ _) ≫ φ' i := by rw [← e1]
      _ = pullback.lift gi gj hg ≫ (pullback.snd _ _ ≫ φ' j) := by rw [Category.assoc, key]
      _ = gj ≫ φ' j := by rw [← Category.assoc, ← e2]
  obtain ⟨φ, hφ, huniq⟩ := hsheaf φ' hcompat
  refine ⟨φ, fun i => ?_, fun ψ hψ => huniq ψ fun i => ?_⟩
  · have h__af := hφ i
    simp only [yoneda_obj_map, Quiver.Hom.unop_op] at h__af
    exact h__af
  · simp only [yoneda_obj_map, Quiver.Hom.unop_op]
    exact hψ i

end S_AlgebraicGeometry_existsUnique_forall_specMap_comp_eq_of_flat_of_forall_exists_comap_eq
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_existsUnique_forall_specMap_comp_eq_of_flat_of_forall_exists_comap_eq.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry
open scoped TensorProduct

theorem AlgebraicGeometry.existsUnique_forall_specMap_comp_eq_of_flat_of_forall_exists_comap_eq
    {B : Type u} [CommRing B] {ι : Type u} [Finite ι]
    (B' : ι → Type u) [∀ i, CommRing (B' i)] [∀ i, Algebra B (B' i)] [∀ i, Module.Flat B (B' i)]
    (hcov : ∀ 𝔭 : PrimeSpectrum B, ∃ (i : ι) (𝔮 : PrimeSpectrum (B' i)), PrimeSpectrum.comap (algebraMap B (B' i)) 𝔮 = 𝔭)
    {T : Scheme.{u}} (φ' : ∀ i, Spec (CommRingCat.of (B' i)) ⟶ T)
    (h : ∀ i j, Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeLeftRingHom : B' i →+* B' i ⊗[B] B' j)) ≫ φ' i =
      Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight : B' j →ₐ[B] B' i ⊗[B] B' j).toRingHom) ≫ φ' j) :
    ∃! φ : Spec (CommRingCat.of B) ⟶ T, ∀ i, Spec.map (CommRingCat.ofHom (algebraMap B (B' i))) ≫ φ = φ' i := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_existsUnique_forall_specMap_comp_eq_of_flat_of_forall_exists_comap_eq.solution

end
