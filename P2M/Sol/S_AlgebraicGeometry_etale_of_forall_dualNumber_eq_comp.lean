import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.CategoryTheory.FiberedCategory.HomLift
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
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CuspFormSubmodule
import Mathlib.NumberTheory.ModularForms.Discriminant
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_etale_of_forall_dualNumber_eq_comp

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_etale_of_forall_dualNumber_eq_comp.AlgebraicGeometry"

universe u

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Spec.map_comp Spec.map_inj IsZariskiLocalAtSource.iff_of_openCover LocallyOfFiniteType Spec IsIntegral Spec.map Scheme Spec.map_surjective IsZariskiLocalAtSource IsOpenImmersion Flat HasRingHomProperty.Spec_iff Etale.of_formallyUnramified_of_flat Etale FormallyUnramified LocallyOfFinitePresentation HasRingHomProperty"
namespace TanCrit
p2m_open "AlgebraicGeometry"

open scoped TensorProduct

section Algebra

variable {κ : Type u} [Field κ] {B : Type u} [CommRing B] [Algebra κ B]

noncomputable def dualNumberHom (x : B →ₐ[κ] κ)
    (d : letI := x.toRingHom.toAlgebra; Derivation κ B κ) : B →ₐ[κ] DualNumber κ :=
  letI := x.toRingHom.toAlgebra
  { toFun := fun b => TrivSqZeroExt.inl (x b) + TrivSqZeroExt.inr (d b)
    map_one' := by
      apply TrivSqZeroExt.ext <;> simp [d.map_one_eq_zero]
    map_mul' := fun a b => by
      have hl : d (a * b) = x a * d b + x b * d a := by
        rw [d.leibniz]
        rfl
      apply TrivSqZeroExt.ext
      · simp
      · simp only [TrivSqZeroExt.snd_add, TrivSqZeroExt.snd_inl, TrivSqZeroExt.snd_inr, zero_add, TrivSqZeroExt.snd_mul,
          TrivSqZeroExt.fst_add, TrivSqZeroExt.fst_inl, TrivSqZeroExt.fst_inr, add_zero, smul_eq_mul, hl,
          MulOpposite.smul_eq_mul_unop, MulOpposite.unop_op]
        ring
    map_zero' := by
      apply TrivSqZeroExt.ext <;> simp
    map_add' := fun a b => by
      apply TrivSqZeroExt.ext <;> simp
    commutes' := fun c => by
      apply TrivSqZeroExt.ext
      · simp [Algebra.algebraMap_eq_smul_one]
      · simp [Algebra.algebraMap_eq_smul_one] }

theorem snd_dualNumberHom (x : B →ₐ[κ] κ) (d : letI := x.toRingHom.toAlgebra; Derivation κ B κ) (b : B) :
    TrivSqZeroExt.snd (dualNumberHom x d b) = d b := by
  simp [dualNumberHom]

theorem derivation_eq_zero (h : ∀ (φ : B →ₐ[κ] DualNumber κ) (b : B), TrivSqZeroExt.snd (φ b) = 0)
    (x : B →ₐ[κ] κ) (d : letI := x.toRingHom.toAlgebra; Derivation κ B κ) : d = 0 := by
  letI := x.toRingHom.toAlgebra
  ext b
  have := h (dualNumberHom x d) b
  rwa [snd_dualNumberHom] at this

theorem linearMap_eq_zero (h : ∀ (φ : B →ₐ[κ] DualNumber κ) (b : B), TrivSqZeroExt.snd (φ b) = 0)
    (x : B →ₐ[κ] κ) :
    letI := x.toRingHom.toAlgebra
    ∀ L : Ω[B⁄κ] →ₗ[B] κ, L = 0 := by
  letI := x.toRingHom.toAlgebra
  haveI : IsScalarTower κ B κ := IsScalarTower.of_algebraMap_eq fun c => (x.commutes c).symm
  intro L
  have hd : KaehlerDifferential.linearMapEquivDerivation κ B L = 0 := derivation_eq_zero h x _
  exact (LinearEquiv.map_eq_zero_iff _).mp hd

theorem ker_smul_top_eq_top (h : ∀ (φ : B →ₐ[κ] DualNumber κ) (b : B), TrivSqZeroExt.snd (φ b) = 0)
    (x : B →ₐ[κ] κ) :
    ((RingHom.ker x.toRingHom) • ⊤ : Submodule B Ω[B⁄κ]) = ⊤ := by
  letI := x.toRingHom.toAlgebra
  set N : Submodule B Ω[B⁄κ] := (RingHom.ker x.toRingHom) • ⊤ with hN
  suffices hv : ∀ v : Ω[B⁄κ] ⧸ N, v = 0 from
    eq_top_iff.mpr fun ω _ => (Submodule.Quotient.mk_eq_zero N).mp (hv _)
  intro v
  refine (Module.forall_dual_apply_eq_zero_iff κ v).mp fun ℓ => ?_

  let L : Ω[B⁄κ] →ₗ[B] κ :=
    { toFun := fun ω => ℓ (N.mkQ ω)
      map_add' := fun a b => by simp
      map_smul' := fun b ω => by
        have hmem : b • ω - algebraMap κ B (x b) • ω ∈ N := by
          rw [← sub_smul]
          refine Submodule.smul_mem_smul ?_ Submodule.mem_top
          rw [RingHom.mem_ker]
          simp
        have hq : N.mkQ (b • ω) = (x b) • N.mkQ ω := by
          rw [← algebraMap_smul B (x b) (N.mkQ ω), ← map_smul]
          exact (Submodule.Quotient.eq N).mpr hmem
        show ℓ (N.mkQ (b • ω)) = x b * ℓ (N.mkQ ω)
        rw [hq, map_smul, smul_eq_mul] }
  have hL : L = 0 := linearMap_eq_zero h x L
  obtain ⟨ω, rfl⟩ := N.mkQ_surjective v
  exact congrArg (fun f : Ω[B⁄κ] →ₗ[B] κ => f ω) hL

theorem exists_algHom_ker_eq [IsAlgClosed κ] [Algebra.FiniteType κ B] (𝔪 : Ideal B) [𝔪.IsMaximal] :
    ∃ x : B →ₐ[κ] κ, RingHom.ker x.toRingHom = 𝔪 := by
  letI : Field (B ⧸ 𝔪) := Ideal.Quotient.field 𝔪
  haveI : Algebra.FiniteType κ (B ⧸ 𝔪) := inferInstance
  haveI : Module.Finite κ (B ⧸ 𝔪) := finite_of_finite_type_of_isJacobsonRing κ (B ⧸ 𝔪)
  haveI : Algebra.IsIntegral κ (B ⧸ 𝔪) := inferInstance
  have hbij : Function.Bijective (algebraMap κ (B ⧸ 𝔪)) := IsAlgClosed.algebraMap_bijective_of_isIntegral
  let e : κ ≃ₐ[κ] B ⧸ 𝔪 := AlgEquiv.ofBijective (Algebra.ofId κ (B ⧸ 𝔪)) hbij
  refine ⟨e.symm.toAlgHom.comp (Ideal.Quotient.mkₐ κ 𝔪), ?_⟩
  ext b
  rw [RingHom.mem_ker]
  change e.symm (Ideal.Quotient.mk 𝔪 b) = 0 ↔ b ∈ 𝔪
  rw [map_eq_zero_iff _ e.symm.injective, Ideal.Quotient.eq_zero_iff_mem]

theorem subsingleton_kaehlerDifferential [IsAlgClosed κ] [Algebra.FiniteType κ B]
    (h : ∀ (φ : B →ₐ[κ] DualNumber κ) (b : B), TrivSqZeroExt.snd (φ b) = 0) :
    Subsingleton Ω[B⁄κ] := by
  refine ⟨fun ω ω' => ?_⟩
  suffices hz : ∀ ω : Ω[B⁄κ], ω = 0 by rw [hz ω, hz ω']
  intro ω

  by_contra hω
  have htop : Ideal.torsionOf B Ω[B⁄κ] ω ≠ ⊤ := by
    intro ht
    apply hω
    have h1 : (1 : B) ∈ Ideal.torsionOf B Ω[B⁄κ] ω := by rw [ht]; trivial
    rw [Ideal.mem_torsionOf_iff, one_smul] at h1
    exact h1
  obtain ⟨𝔪, h𝔪, hle⟩ := Ideal.exists_le_maximal _ htop
  obtain ⟨x, hx⟩ := exists_algHom_ker_eq (κ := κ) 𝔪
  have hsmul := ker_smul_top_eq_top h x
  rw [hx] at hsmul
  obtain ⟨r, hr1, hr⟩ := Submodule.exists_sub_one_mem_and_smul_eq_zero_of_fg_of_le_smul 𝔪 (⊤ : Submodule B Ω[B⁄κ])
    Module.Finite.fg_top (by rw [hsmul])
  have hrmem : r ∈ Ideal.torsionOf B Ω[B⁄κ] ω := (Ideal.mem_torsionOf_iff _ _).mpr (hr ω Submodule.mem_top)
  have hr𝔪 : r ∈ 𝔪 := hle hrmem
  have h1 : (1 : B) ∈ 𝔪 := by
    have := 𝔪.sub_mem hr𝔪 hr1
    rwa [sub_sub_cancel] at this
  exact h𝔪.ne_top ((Ideal.eq_top_iff_one _).mpr h1)

end Algebra

theorem main {κ : Type u} [Field κ] [IsAlgClosed κ] {K : Scheme.{u}} (fK : K ⟶ Spec (CommRingCat.of κ))
    [LocallyOfFiniteType fK]
    (h : ∀ v : Spec (CommRingCat.of (DualNumber κ)) ⟶ K,
      v ≫ fK = Spec.map (CommRingCat.ofHom (algebraMap κ (DualNumber κ))) →
      v = Spec.map (CommRingCat.ofHom (algebraMap κ (DualNumber κ))) ≫
            Spec.map (CommRingCat.ofHom (TrivSqZeroExt.fstHom κ κ κ).toRingHom) ≫ v) :
    Etale fK := by
  haveI : Flat fK := inferInstance
  haveI : LocallyOfFinitePresentation fK := inferInstance
  haveI : FormallyUnramified fK := by
    refine (IsZariskiLocalAtSource.iff_of_openCover (P := @FormallyUnramified) K.affineCover).mpr fun i => ?_
    obtain ⟨φ, hφ⟩ := Spec.map_surjective (K.affineCover.f i ≫ fK)
    haveI : IsOpenImmersion (K.affineCover.f i) := K.affineCover.map_prop i
    have hloft : LocallyOfFiniteType (K.affineCover.f i ≫ fK) :=
      MorphismProperty.comp_mem _ _ _ (inferInstance : LocallyOfFiniteType (K.affineCover.f i)) inferInstance
    have hφ' : K.affineCover.f i ≫ fK = Spec.map φ := hφ.symm
    rw [hφ'] at hloft ⊢
    have hft : φ.hom.FiniteType := (HasRingHomProperty.Spec_iff (P := @LocallyOfFiniteType) (φ := φ)).mp hloft
    refine (HasRingHomProperty.Spec_iff (P := @FormallyUnramified) (φ := φ)).mpr ?_
    algebraize [φ.hom]
    refine ⟨subsingleton_kaehlerDifferential fun ψ b => ?_⟩

    let v : Spec (CommRingCat.of (DualNumber κ)) ⟶ K := Spec.map (CommRingCat.ofHom ψ.toRingHom) ≫ K.affineCover.f i
    have hv : v ≫ fK = Spec.map (CommRingCat.ofHom (algebraMap κ (DualNumber κ))) := by
      simp only [v, Category.assoc, ← hφ, ← Spec.map_comp]
      congr 1
      exact CommRingCat.hom_ext (RingHom.ext fun c => ψ.commutes c)
    have hh := h v hv
    have hmono : Spec.map (CommRingCat.ofHom ψ.toRingHom) =
        Spec.map (CommRingCat.ofHom (algebraMap κ (DualNumber κ))) ≫
          Spec.map (CommRingCat.ofHom (TrivSqZeroExt.fstHom κ κ κ).toRingHom) ≫ Spec.map (CommRingCat.ofHom ψ.toRingHom) := by
      exact (cancel_mono (K.affineCover.f i)).mp (by simp only [v, Category.assoc] at hh; exact hh)
    rw [← Spec.map_comp, ← Spec.map_comp, Spec.map_inj] at hmono
    have hb := congrArg (fun g : CommRingCat.of _ ⟶ CommRingCat.of (DualNumber κ) => g.hom b) hmono

    have := congrArg TrivSqZeroExt.snd hb
    simp at this
    exact this
  exact Etale.of_formallyUnramified_of_flat fK

end AlgebraicGeometry.TanCrit

theorem solution
    {κ : Type u} [Field κ] [IsAlgClosed κ] {K : Scheme.{u}} (fK : K ⟶ Spec (CommRingCat.of κ)) [LocallyOfFiniteType fK]
    (h : ∀ v : Spec (CommRingCat.of (DualNumber κ)) ⟶ K,
      v ≫ fK = Spec.map (CommRingCat.ofHom (algebraMap κ (DualNumber κ))) →
      v = Spec.map (CommRingCat.ofHom (algebraMap κ (DualNumber κ))) ≫
            Spec.map (CommRingCat.ofHom (TrivSqZeroExt.fstHom κ κ κ).toRingHom) ≫ v) :
    Etale fK :=
  AlgebraicGeometry.TanCrit.main fK h

end S_AlgebraicGeometry_etale_of_forall_dualNumber_eq_comp
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_etale_of_forall_dualNumber_eq_comp.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.etale_of_forall_dualNumber_eq_comp
    {κ : Type u} [Field κ] [IsAlgClosed κ] {K : Scheme.{u}} (fK : K ⟶ Spec (CommRingCat.of κ)) [LocallyOfFiniteType fK]
    (h : ∀ v : Spec (CommRingCat.of (DualNumber κ)) ⟶ K,
      v ≫ fK = Spec.map (CommRingCat.ofHom (algebraMap κ (DualNumber κ))) →
      v = Spec.map (CommRingCat.ofHom (algebraMap κ (DualNumber κ))) ≫
            Spec.map (CommRingCat.ofHom (TrivSqZeroExt.fstHom κ κ κ).toRingHom) ≫ v) :
    Etale fK := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_etale_of_forall_dualNumber_eq_comp.solution

end
