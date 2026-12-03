import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Kernels
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.EffectiveEpi.Comp
import Mathlib.CategoryTheory.ExtremalEpi
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.AffineScheme
import Mathlib.AlgebraicGeometry.Gluing
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Scheme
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
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Proj_fromOfGlobalSections_appLE_awayToSection_mk_mul_pow

universe u v

open CategoryTheory AlgebraicGeometry HomogeneousLocalization

namespace K10E1

theorem eq_of_toSpecΓ_comp_eq {X : Scheme.{u}} (U : X.Opens) {B : CommRingCat.{u}}
    (φ₁ φ₂ : B ⟶ Γ(X, U)) (h : U.toSpecΓ ≫ Spec.map φ₁ = U.toSpecΓ ≫ Spec.map φ₂) : φ₁ = φ₂ := by
  have h1 := congrArg Scheme.Hom.appTop h
  simp only [Scheme.Hom.comp_appTop, Scheme.Opens.toSpecΓ_appTop] at h1
  have h2 : (Spec.map φ₁).appTop ≫ (Scheme.ΓSpecIso Γ(X, U)).hom =
      (Spec.map φ₂).appTop ≫ (Scheme.ΓSpecIso Γ(X, U)).hom := by
    have := congrArg (fun q => q ≫ U.topIso.hom) h1
    simpa only [Category.assoc, Iso.inv_hom_id, Category.comp_id] using this
  rw [Scheme.ΓSpecIso_naturality, Scheme.ΓSpecIso_naturality] at h2
  exact (cancel_epi _).1 h2

end K10E1

open K10E1 in
theorem solution
    {A : Type u} {σ : Type v} [CommRing A] [SetLike σ A] [AddSubgroupClass σ A] (𝒜 : ℕ → σ) [GradedRing 𝒜]
    {X : Scheme.{u}} (g : A →+* Γ(X, ⊤)) (hg : (HomogeneousIdeal.irrelevant 𝒜).toIdeal.map g = ⊤)
    {n : ℕ} (hn : 0 < n) {r : A} (hr : r ∈ 𝒜 n) (k : ℕ) (s : A) (hs : s ∈ 𝒜 (k • n)) :
    (Proj.fromOfGlobalSections 𝒜 g hg).appLE (Proj.basicOpen 𝒜 r) (X.basicOpen (g r))
        (Proj.fromOfGlobalSections_preimage_basicOpen 𝒜 g hg hn hr).ge
        (Proj.awayToSection 𝒜 r (Away.mk 𝒜 hr k s hs)) *
      X.presheaf.map (homOfLE (X.basicOpen_le (g r))).op (g r) ^ k =
    X.presheaf.map (homOfLE (X.basicOpen_le (g r))).op (g s) := by
  classical
  set D : X.Opens := X.basicOpen (g r) with hD

  set ρ : Γ(X, ⊤) →+* Γ(X, D) := (X.presheaf.map (homOfLE (X.basicOpen_le (g r))).op).hom with hρ
  have hu : IsUnit (ρ (g r)) := by
    rw [hρ]
    exact RingedSpace.isUnit_res_basicOpen _ (g r)

  set β : Localization.Away (g r) →+* Γ(X, D) := IsLocalization.Away.lift (g r) hu with hβ
  have hgr : Submonoid.powers r ≤ (Submonoid.powers (g r)).comap g := by
    rw [← Submonoid.map_le_iff_le_comap, Submonoid.map_powers]
  set ψ : Away 𝒜 r →+* Localization.Away (g r) :=
    (IsLocalization.map (M := Submonoid.powers r) (T := Submonoid.powers (g r))
      (Localization.Away (g r)) g hgr).comp (algebraMap (Away 𝒜 r) (Localization.Away r)) with hψ

  have key : Proj.awayToSection 𝒜 r ≫ (Proj.fromOfGlobalSections 𝒜 g hg).appLE (Proj.basicOpen 𝒜 r) D
        (Proj.fromOfGlobalSections_preimage_basicOpen 𝒜 g hg hn hr).ge =
      CommRingCat.ofHom (β.comp ψ) := by
    apply eq_of_toSpecΓ_comp_eq

    rw [Spec.map_comp, ← Category.assoc, Scheme.Opens.toSpecΓ_SpecMap_appLE,
      Proj.fromOfGlobalSections_resLE 𝒜 g hg hn hr, Category.assoc]
    change Proj.toBasicOpenOfGlobalSections 𝒜 g rfl hn hr ≫ Proj.basicOpenToSpec 𝒜 r = _
    rw [← Proj.basicOpenIsoSpec_hom 𝒜 r hr hn]
    simp only [Proj.toBasicOpenOfGlobalSections, Category.assoc, Iso.inv_hom_id, Category.comp_id]

    have Q : D.toSpecΓ ≫ Spec.map (CommRingCat.ofHom β) =
        (X.isoOfEq (X.toSpecΓ_preimage_basicOpen (g r))).inv ≫
          X.toSpecΓ ∣_ PrimeSpectrum.basicOpen (g r) ≫ (basicOpenIsoSpecAway (g r)).hom := by
      rw [← cancel_mono (Spec.map (CommRingCat.ofHom (algebraMap Γ(X, ⊤) (Localization.Away (g r)))))]
      simp only [Category.assoc, basicOpenIsoSpecAway, IsOpenImmersion.isoOfRangeEq_hom_fac,
        morphismRestrict_ι, Scheme.isoOfEq_inv_ι_assoc]
      rw [← Spec.map_comp, ← CommRingCat.ofHom_comp, hβ, IsLocalization.Away.lift_comp]
      exact Scheme.Opens.toSpecΓ_SpecMap_presheaf_map_top D
    conv_rhs => rw [hψ, CommRingCat.ofHom_comp, Spec.map_comp]
    rw [reassoc_of% Q]

  have hmem : g (r ^ k) ∈ Submonoid.powers (g r) := by
    rw [map_pow]; exact pow_mem (Submonoid.mem_powers _) k
  have key' := congrArg (fun φ : CommRingCat.of (Away 𝒜 r) ⟶ Γ(X, D) => φ (Away.mk 𝒜 hr k s hs)) key
  simp only [CommRingCat.hom_comp, CommRingCat.hom_ofHom, RingHom.coe_comp, Function.comp_apply] at key'
  have hψv : ψ (Away.mk 𝒜 hr k s hs) =
      IsLocalization.mk' (Localization.Away (g r)) (g s) ⟨g (r ^ k), hmem⟩ := by
    rw [hψ, RingHom.comp_apply, HomogeneousLocalization.algebraMap_apply, Away.val_mk,
      Localization.mk_eq_mk', IsLocalization.map_mk']
  rw [key', hψv]
  change β _ * ρ (g r) ^ k = ρ (g s)
  have e2 : β (IsLocalization.mk' (Localization.Away (g r)) (g s) ⟨g (r ^ k), hmem⟩) * ρ (g (r ^ k)) =
      ρ (g s) := by
    have e1 := IsLocalization.mk'_spec (Localization.Away (g r)) (g s) ⟨g (r ^ k), hmem⟩
    have := congrArg β e1
    rwa [map_mul, hβ, IsLocalization.Away.lift_eq, IsLocalization.Away.lift_eq] at this
  have e3 : ρ (g (r ^ k)) = ρ (g r) ^ k := by rw [map_pow, map_pow]
  rw [e3] at e2
  exact e2

end S_AlgebraicGeometry_Proj_fromOfGlobalSections_appLE_awayToSection_mk_mul_pow
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Proj_fromOfGlobalSections_appLE_awayToSection_mk_mul_pow.lean
section
universe u v

open CategoryTheory AlgebraicGeometry HomogeneousLocalization

theorem AlgebraicGeometry.Proj.fromOfGlobalSections_appLE_awayToSection_mk_mul_pow
    {A : Type u} {σ : Type v} [CommRing A] [SetLike σ A] [AddSubgroupClass σ A] (𝒜 : ℕ → σ) [GradedRing 𝒜]
    {X : Scheme.{u}} (g : A →+* Γ(X, ⊤)) (hg : (HomogeneousIdeal.irrelevant 𝒜).toIdeal.map g = ⊤)
    {n : ℕ} (hn : 0 < n) {r : A} (hr : r ∈ 𝒜 n) (k : ℕ) (s : A) (hs : s ∈ 𝒜 (k • n)) :
    (Proj.fromOfGlobalSections 𝒜 g hg).appLE (Proj.basicOpen 𝒜 r) (X.basicOpen (g r))
        (Proj.fromOfGlobalSections_preimage_basicOpen 𝒜 g hg hn hr).ge
        (Proj.awayToSection 𝒜 r (Away.mk 𝒜 hr k s hs)) *
      X.presheaf.map (homOfLE (X.basicOpen_le (g r))).op (g r) ^ k =
    X.presheaf.map (homOfLE (X.basicOpen_le (g r))).op (g s) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Proj_fromOfGlobalSections_appLE_awayToSection_mk_mul_pow.solution

end
