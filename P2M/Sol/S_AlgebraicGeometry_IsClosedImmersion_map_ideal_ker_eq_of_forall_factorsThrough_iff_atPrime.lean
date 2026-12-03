import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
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
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Tactic.ENatToNat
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Finite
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
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Satisfiability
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
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_IsClosedImmersion_map_ideal_ker_eq_of_forall_factorsThrough_iff_atPrime

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

namespace ClosedSpread

noncomputable abbrev secMap {S : Type} [CommRing S] {A : Scheme.{0}}
    (f : A ⟶ Spec (CommRingCat.of S)) (U : A.Opens) : S →+* Γ(A, U) :=
  ((Scheme.ΓSpecIso (CommRingCat.of S)).inv ≫ f.appLE ⊤ U le_top).hom

theorem appLE_SpecMap_comp_fromSpec {A : Scheme.{0}} {U : A.Opens} (hU : IsAffineOpen U)
    {C : Type} [CommRing C] (q : Γ(A, U) →+* C)
    (e : (⊤ : (Spec (CommRingCat.of C)).Opens) ≤
      (Spec.map (CommRingCat.ofHom q) ≫ hU.fromSpec) ⁻¹ᵁ U) :
    (Spec.map (CommRingCat.ofHom q) ≫ hU.fromSpec).appLE U ⊤ e =
      CommRingCat.ofHom q ≫ (Scheme.ΓSpecIso (CommRingCat.of C)).inv := by
  have e₁ : (⊤ : (Spec Γ(A, U)).Opens) ≤ hU.fromSpec ⁻¹ᵁ U := by
    rw [hU.fromSpec_preimage_self]
  have e₂ : (⊤ : (Spec (CommRingCat.of C)).Opens) ≤ (Spec.map (CommRingCat.ofHom q)) ⁻¹ᵁ ⊤ :=
    fun _ _ => trivial
  rw [← Scheme.Hom.appLE_comp_appLE _ _ U ⊤ ⊤ e₁ e₂]
  have h1 : hU.fromSpec.appLE U ⊤ e₁ = (Scheme.ΓSpecIso Γ(A, U)).inv := by
    simp only [Scheme.Hom.appLE, IsAffineOpen.fromSpec_app_self, Category.assoc, ← Functor.map_comp]
    have : ((eqToHom hU.fromSpec_preimage_self).op ≫ (homOfLE e₁).op :
        (Opposite.op ⊤ : (Spec Γ(A, U)).Opensᵒᵖ) ⟶ Opposite.op ⊤) = 𝟙 _ := Subsingleton.elim _ _
    rw [this, CategoryTheory.Functor.map_id, Category.comp_id]
  have h2 : (Spec.map (CommRingCat.ofHom q)).appLE ⊤ ⊤ e₂ = (Spec.map (CommRingCat.ofHom q)).appTop := by
    simp only [Scheme.Hom.appLE, Scheme.Hom.appTop]
    have : ((homOfLE e₂).op : (Opposite.op ((Spec.map (CommRingCat.ofHom q)) ⁻¹ᵁ ⊤)) ⟶ Opposite.op ⊤) = 𝟙 _ :=
      Subsingleton.elim _ _
    rw [this]
    erw [CategoryTheory.Functor.map_id]
    erw [Category.comp_id]
  rw [h1, h2, ← Scheme.ΓSpecIso_inv_naturality]

theorem map_ker_le_of_localTest {S : Type} [CommRing S] {A : Scheme.{0}}
    (f : A ⟶ Spec (CommRingCat.of S))
    {Z₁ Z₂ : Scheme.{0}} (ι₁ : Z₁ ⟶ A) (ι₂ : Z₂ ⟶ A) [IsClosedImmersion ι₁] [IsClosedImmersion ι₂]
    (𝔭 : PrimeSpectrum S)
    (h : ∀ (R : Type) [CommRing R] (ψ : Spec (CommRingCat.of R) ⟶ A),
      (∃ t : Spec (CommRingCat.of R) ⟶ Spec (CommRingCat.of (Localization.AtPrime 𝔭.asIdeal)),
          t ≫ Spec.map (CommRingCat.ofHom (algebraMap S (Localization.AtPrime 𝔭.asIdeal))) = ψ ≫ f) →
      (∃ ψ₁ : Spec (CommRingCat.of R) ⟶ Z₁, ψ₁ ≫ ι₁ = ψ) →
      (∃ ψ₂ : Spec (CommRingCat.of R) ⟶ Z₂, ψ₂ ≫ ι₂ = ψ))
    (U : A.affineOpens) (BM : Type) [CommRing BM] [Algebra Γ(A, U) BM]
    [IsLocalization ((𝔭.asIdeal.primeCompl).map (secMap f U).toMonoidHom) BM] :
    (ι₂.ker.ideal U).map (algebraMap Γ(A, U) BM) ≤ (ι₁.ker.ideal U).map (algebraMap Γ(A, U) BM) := by
  classical
  have hU : IsAffineOpen U.1 := U.2
  haveI : IsAffine U.1 := hU
  let J₁ : Ideal Γ(A, U) := ι₁.ker.ideal U
  let C : Type := BM ⧸ J₁.map (algebraMap Γ(A, U) BM)
  let q : Γ(A, U) →+* C := (Ideal.Quotient.mk _).comp (algebraMap Γ(A, U) BM)
  have hqJ : ∀ b ∈ J₁, q b = 0 := fun b hb =>
    (Ideal.Quotient.eq_zero_iff_mem).mpr (Ideal.mem_map_of_mem _ hb)
  let ψ : Spec (CommRingCat.of C) ⟶ A := Spec.map (CommRingCat.ofHom q) ≫ hU.fromSpec
  let ψU : Spec (CommRingCat.of C) ⟶ U.1 := Spec.map (CommRingCat.ofHom q) ≫ hU.isoSpec.inv
  have hψU : ψU ≫ U.1.ι = ψ := by
    simp only [ψ, ψU, Category.assoc, IsAffineOpen.isoSpec_inv_ι]

  have hover : ∃ t : Spec (CommRingCat.of C) ⟶ Spec (CommRingCat.of (Localization.AtPrime 𝔭.asIdeal)),
      t ≫ Spec.map (CommRingCat.ofHom (algebraMap S (Localization.AtPrime 𝔭.asIdeal))) = ψ ≫ f := by
    let ℓ : Localization.AtPrime 𝔭.asIdeal →+* BM :=
      IsLocalization.map (M := 𝔭.asIdeal.primeCompl) (T := (𝔭.asIdeal.primeCompl).map (secMap f U).toMonoidHom)
        BM (secMap f U) (fun x hx => Submonoid.mem_comap.mpr (Submonoid.mem_map_of_mem (secMap f U).toMonoidHom hx))
    refine ⟨Spec.map (CommRingCat.ofHom ((Ideal.Quotient.mk _).comp ℓ)), ?_⟩
    have e0 : U.1 ≤ f ⁻¹ᵁ ⊤ := le_top
    rw [← Spec.map_comp]
    change _ = (Spec.map (CommRingCat.ofHom q) ≫ hU.fromSpec) ≫ f
    rw [Category.assoc, ← IsAffineOpen.SpecMap_appLE_fromSpec f (isAffineOpen_top _) hU e0,
      IsAffineOpen.fromSpec_top, Scheme.isoSpec_Spec_inv, ← Spec.map_comp, ← Spec.map_comp]
    congr 1
    ext x
    change (Ideal.Quotient.mk _) (ℓ (algebraMap S _ x)) =
      q ((f.appLE ⊤ U.1 e0).hom ((Scheme.ΓSpecIso (CommRingCat.of S)).inv.hom x))
    rw [IsLocalization.map_eq]
    rfl

  have hfac₁ : ∃ ψ₁ : Spec (CommRingCat.of C) ⟶ Z₁, ψ₁ ≫ ι₁ = ψ := by
    have H : (ι₁ ∣_ U.1).ker ≤ ψU.ker := by
      apply Scheme.IdealSheafData.le_of_isAffine
      rw [Scheme.ker_morphismRestrict_ideal]
      intro b hb
      rw [Scheme.Hom.ker_apply ψU, RingHom.mem_ker]
      have hb' : U.1.topIso.hom b ∈ J₁ := by
        have hm := Scheme.IdealSheafData.map_ideal' ι₁.ker (U := U)
          (V := ⟨U.1.ι ''ᵁ ⊤, (isAffineOpen_top _).image_of_isOpenImmersion _⟩)
          (eqToHom U.1.ι_image_top.symm).op
        change (U.1.topIso.hom b) ∈ ι₁.ker.ideal U
        rw [← hm]
        exact Ideal.mem_map_of_mem _ hb
      have happ : ψU.appTop = U.1.topIso.hom ≫ CommRingCat.ofHom q ≫
          (Scheme.ΓSpecIso (CommRingCat.of C)).inv := by
        simp only [ψU, Scheme.Hom.comp_appTop, IsAffineOpen.isoSpec_inv_appTop, Category.assoc]
        rw [← Scheme.ΓSpecIso_inv_naturality]
      change ψU.appTop b = 0
      rw [happ]
      show (Scheme.ΓSpecIso (CommRingCat.of C)).inv (q (U.1.topIso.hom b)) = 0
      rw [hqJ _ hb', map_zero]
    refine ⟨IsClosedImmersion.lift (ι₁ ∣_ U.1) ψU H ≫ (ι₁ ⁻¹ᵁ U.1).ι, ?_⟩
    rw [Category.assoc, ← morphismRestrict_ι, ← Category.assoc, IsClosedImmersion.lift_fac, hψU]

  obtain ⟨ψ₂, hψ₂⟩ := h C ψ hover hfac₁
  have hker : ι₂.ker ≤ ψ.ker := hψ₂ ▸ Scheme.Hom.le_ker_comp ψ₂ ι₂
  rw [Ideal.map_le_iff_le_comap]
  intro b hb
  rw [Ideal.mem_comap, ← Ideal.Quotient.eq_zero_iff_mem]
  change q b = 0
  have h1 : (ψ.app U.1).hom b = 0 :=
    Scheme.Hom.ideal_ker_le ψ U (Scheme.IdealSheafData.le_def.mp hker U hb)
  have e : (⊤ : (Spec (CommRingCat.of C)).Opens) ≤ ψ ⁻¹ᵁ U.1 := by
    change ⊤ ≤ Spec.map (CommRingCat.ofHom q) ⁻¹ᵁ (hU.fromSpec ⁻¹ᵁ U.1)
    rw [hU.fromSpec_preimage_self]
    exact fun _ _ => trivial
  have h2 : (ψ.appLE U.1 ⊤ e).hom b = 0 := by
    simp only [Scheme.Hom.appLE, CommRingCat.hom_comp, RingHom.comp_apply, h1, map_zero]
  have h3 := appLE_SpecMap_comp_fromSpec hU q e
  change (Spec.map (CommRingCat.ofHom q) ≫ hU.fromSpec).appLE U.1 ⊤ e = _ at h3
  have h4 : (Scheme.ΓSpecIso (CommRingCat.of C)).inv (q b) = 0 := by
    have := congrArg (fun φ => φ.hom b) h3
    simp only [CommRingCat.hom_comp, RingHom.comp_apply, CommRingCat.hom_ofHom] at this
    rw [← this]
    exact h2
  exact (map_eq_zero_iff _ (ConcreteCategory.bijective_of_isIso
    (Scheme.ΓSpecIso (CommRingCat.of C)).inv).1).mp h4

theorem map_ker_eq_of_localTest {S : Type} [CommRing S] {A : Scheme.{0}}
    (f : A ⟶ Spec (CommRingCat.of S))
    {Z₁ Z₂ : Scheme.{0}} (ι₁ : Z₁ ⟶ A) (ι₂ : Z₂ ⟶ A) [IsClosedImmersion ι₁] [IsClosedImmersion ι₂]
    (𝔭 : PrimeSpectrum S)
    (h : ∀ (R : Type) [CommRing R] (ψ : Spec (CommRingCat.of R) ⟶ A),
      (∃ t : Spec (CommRingCat.of R) ⟶ Spec (CommRingCat.of (Localization.AtPrime 𝔭.asIdeal)),
          t ≫ Spec.map (CommRingCat.ofHom (algebraMap S (Localization.AtPrime 𝔭.asIdeal))) = ψ ≫ f) →
      ((∃ ψ₁ : Spec (CommRingCat.of R) ⟶ Z₁, ψ₁ ≫ ι₁ = ψ) ↔
        (∃ ψ₂ : Spec (CommRingCat.of R) ⟶ Z₂, ψ₂ ≫ ι₂ = ψ)))
    (U : A.affineOpens) (BM : Type) [CommRing BM] [Algebra Γ(A, U) BM]
    [IsLocalization ((𝔭.asIdeal.primeCompl).map (secMap f U).toMonoidHom) BM] :
    (ι₁.ker.ideal U).map (algebraMap Γ(A, U) BM) = (ι₂.ker.ideal U).map (algebraMap Γ(A, U) BM) :=
  le_antisymm
    (map_ker_le_of_localTest f ι₂ ι₁ 𝔭 (fun R _ ψ hψ => (h R ψ hψ).mpr) U BM)
    (map_ker_le_of_localTest f ι₁ ι₂ 𝔭 (fun R _ ψ hψ => (h R ψ hψ).mp) U BM)

end ClosedSpread

theorem solution
    {S : Type} [CommRing S] {A : Scheme.{0}} (f : A ⟶ Spec (CommRingCat.of S))
    {Z₁ Z₂ : Scheme.{0}} (ι₁ : Z₁ ⟶ A) (ι₂ : Z₂ ⟶ A) [IsClosedImmersion ι₁] [IsClosedImmersion ι₂]
    (𝔭 : PrimeSpectrum S)
    (h : ∀ (R : Type) [CommRing R] (ψ : Spec (CommRingCat.of R) ⟶ A),
      (∃ t : Spec (CommRingCat.of R) ⟶ Spec (CommRingCat.of (Localization.AtPrime 𝔭.asIdeal)),
          t ≫ Spec.map (CommRingCat.ofHom (algebraMap S (Localization.AtPrime 𝔭.asIdeal))) = ψ ≫ f) →
      ((∃ ψ₁ : Spec (CommRingCat.of R) ⟶ Z₁, ψ₁ ≫ ι₁ = ψ) ↔ (∃ ψ₂ : Spec (CommRingCat.of R) ⟶ Z₂, ψ₂ ≫ ι₂ = ψ)))
    (V : A.affineOpens) (Bₚ : Type) [CommRing Bₚ] [Algebra Γ(A, V.1) Bₚ]
    [IsLocalization (𝔭.asIdeal.primeCompl.map
      ((Scheme.ΓSpecIso (CommRingCat.of S)).inv ≫ f.appLE ⊤ V.1 le_top).hom.toMonoidHom) Bₚ] :
    (ι₁.ker.ideal V).map (algebraMap Γ(A, V.1) Bₚ) = (ι₂.ker.ideal V).map (algebraMap Γ(A, V.1) Bₚ) := by
  exact ClosedSpread.map_ker_eq_of_localTest f ι₁ ι₂ 𝔭 h V Bₚ

end S_AlgebraicGeometry_IsClosedImmersion_map_ideal_ker_eq_of_forall_factorsThrough_iff_atPrime
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_IsClosedImmersion_map_ideal_ker_eq_of_forall_factorsThrough_iff_atPrime.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.IsClosedImmersion.map_ideal_ker_eq_of_forall_factorsThrough_iff_atPrime
    {S : Type} [CommRing S] {A : Scheme.{0}} (f : A ⟶ Spec (CommRingCat.of S))
    {Z₁ Z₂ : Scheme.{0}} (ι₁ : Z₁ ⟶ A) (ι₂ : Z₂ ⟶ A) [IsClosedImmersion ι₁] [IsClosedImmersion ι₂]
    (𝔭 : PrimeSpectrum S)
    (h : ∀ (R : Type) [CommRing R] (ψ : Spec (CommRingCat.of R) ⟶ A),
      (∃ t : Spec (CommRingCat.of R) ⟶ Spec (CommRingCat.of (Localization.AtPrime 𝔭.asIdeal)),
          t ≫ Spec.map (CommRingCat.ofHom (algebraMap S (Localization.AtPrime 𝔭.asIdeal))) = ψ ≫ f) →
      ((∃ ψ₁ : Spec (CommRingCat.of R) ⟶ Z₁, ψ₁ ≫ ι₁ = ψ) ↔ (∃ ψ₂ : Spec (CommRingCat.of R) ⟶ Z₂, ψ₂ ≫ ι₂ = ψ)))
    (V : A.affineOpens) (Bₚ : Type) [CommRing Bₚ] [Algebra Γ(A, V.1) Bₚ]
    [IsLocalization (𝔭.asIdeal.primeCompl.map
      ((Scheme.ΓSpecIso (CommRingCat.of S)).inv ≫ f.appLE ⊤ V.1 le_top).hom.toMonoidHom) Bₚ] :
    (ι₁.ker.ideal V).map (algebraMap Γ(A, V.1) Bₚ) = (ι₂.ker.ideal V).map (algebraMap Γ(A, V.1) Bₚ) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_IsClosedImmersion_map_ideal_ker_eq_of_forall_factorsThrough_iff_atPrime.solution

end
