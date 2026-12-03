import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicGeometry.Modules.Presheaf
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_forall_gammaSpecIso_appLE_specMap_comp_eq_div_pow

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

universe u

theorem solution
    {K : Type u} [Field K] {S : Type u} [CommRing S] [Algebra K S]
    {Y : Scheme.{u}} (P : Spec (CommRingCat.of S) ⟶ Y) (V : Y.Opens) (φ : Γ(Y, V))
    (σ₁ : S →ₐ[K] K) (h₁ : ⊤ ≤ (Spec.map (CommRingCat.ofHom σ₁.toRingHom) ≫ P) ⁻¹ᵁ V) :
    ∃ (s₀ a : S) (k : ℕ), σ₁ s₀ ≠ 0 ∧
      ∀ σ : S →ₐ[K] K, σ s₀ ≠ 0 →
        ∃ h : ⊤ ≤ (Spec.map (CommRingCat.ofHom σ.toRingHom) ≫ P) ⁻¹ᵁ V,
          (Scheme.ΓSpecIso (CommRingCat.of K)).hom
              (((Spec.map (CommRingCat.ofHom σ.toRingHom) ≫ P).appLE V ⊤ h) φ) = σ a / σ s₀ ^ k := by
  classical

  have hpt : ∀ (σ : S →ₐ[K] K) (x : Spec (CommRingCat.of K)) (s : S),
      (Spec.map (CommRingCat.ofHom σ.toRingHom)).base x ∈ PrimeSpectrum.basicOpen s ↔ σ s ≠ 0 := by
    intro σ x s
    have hx : x.asIdeal = ⊥ := @Ideal.eq_bot_of_prime K _ x.asIdeal x.isPrime
    change x ∈ Spec.map (CommRingCat.ofHom σ.toRingHom) ⁻¹ᵁ (PrimeSpectrum.basicOpen s) ↔ _
    rw [AlgebraicGeometry.SpecMap_preimage_basicOpen]
    change (CommRingCat.ofHom σ.toRingHom).hom s ∉ x.asIdeal ↔ _
    rw [hx, Ideal.mem_bot]
    rfl
  have hx₁ : (Spec.map (CommRingCat.ofHom σ₁.toRingHom)).base default ∈ (P ⁻¹ᵁ V : Set _) := by
    have := h₁ (TopologicalSpace.Opens.mem_top (default : ↥(Spec (CommRingCat.of K))))
    rwa [Scheme.Hom.comp_preimage] at this
  obtain ⟨_, ⟨s₀, rfl⟩, hs₀mem, hs₀le⟩ :=
    (PrimeSpectrum.isTopologicalBasis_basic_opens (R := S)).exists_subset_of_mem_open hx₁ (P ⁻¹ᵁ V).2
  have hσ₁ : σ₁ s₀ ≠ 0 := (hpt σ₁ default s₀).mp hs₀mem
  have hs₀le' : (PrimeSpectrum.basicOpen s₀ : (Spec (CommRingCat.of S)).Opens) ≤ P ⁻¹ᵁ V := hs₀le

  set f : Γ(Spec (CommRingCat.of S), ⊤) := (Scheme.ΓSpecIso (CommRingCat.of S)).inv s₀ with hfdef
  have hB : (Spec (CommRingCat.of S)).basicOpen f = PrimeSpectrum.basicOpen s₀ :=
    AlgebraicGeometry.basicOpen_eq_of_affine (R := CommRingCat.of S) s₀
  have hBle : (Spec (CommRingCat.of S)).basicOpen f ≤ P ⁻¹ᵁ V := by rw [hB]; exact hs₀le'
  haveI := (isAffineOpen_top (Spec (CommRingCat.of S))).isLocalization_basicOpen f
  set ψ : Γ(Spec (CommRingCat.of S), (Spec (CommRingCat.of S)).basicOpen f) :=
    P.appLE V ((Spec (CommRingCat.of S)).basicOpen f) hBle φ with hψdef
  obtain ⟨⟨a', ⟨_, k, rfl⟩⟩, hψ⟩ := IsLocalization.surj (Submonoid.powers f) ψ
  refine ⟨s₀, (Scheme.ΓSpecIso (CommRingCat.of S)).hom a', k, hσ₁, fun σ hσ => ?_⟩

  have hσB : ⊤ ≤ Spec.map (CommRingCat.ofHom σ.toRingHom) ⁻¹ᵁ (Spec (CommRingCat.of S)).basicOpen f := by
    intro x _
    show (Spec.map (CommRingCat.ofHom σ.toRingHom)).base x ∈ (Spec (CommRingCat.of S)).basicOpen f
    rw [hB]; exact (hpt σ x s₀).mpr hσ
  have h : ⊤ ≤ (Spec.map (CommRingCat.ofHom σ.toRingHom) ≫ P) ⁻¹ᵁ V := by
    rw [Scheme.Hom.comp_preimage]
    exact hσB.trans (Scheme.Hom.preimage_mono _ hBle)
  refine ⟨h, ?_⟩

  let χ : Γ(Spec (CommRingCat.of S), (Spec (CommRingCat.of S)).basicOpen f) →+* K :=
    ((Spec.map (CommRingCat.ofHom σ.toRingHom)).appLE ((Spec (CommRingCat.of S)).basicOpen f) ⊤ hσB ≫
      (Scheme.ΓSpecIso (CommRingCat.of K)).hom).hom
  have hχ : ∀ x : Γ(Spec (CommRingCat.of S), ⊤),
      χ (algebraMap Γ(Spec (CommRingCat.of S), ⊤) Γ(Spec (CommRingCat.of S), (Spec (CommRingCat.of S)).basicOpen f) x) =
        σ ((Scheme.ΓSpecIso (CommRingCat.of S)).hom x) := by
    intro x
    show (((Spec (CommRingCat.of S)).presheaf.map (homOfLE ((Spec (CommRingCat.of S)).basicOpen_le f)).op ≫
      (Spec.map (CommRingCat.ofHom σ.toRingHom)).appLE ((Spec (CommRingCat.of S)).basicOpen f) ⊤ hσB) ≫
        (Scheme.ΓSpecIso (CommRingCat.of K)).hom).hom x = _
    rw [Scheme.Hom.map_appLE]
    have e1 : (Spec.map (CommRingCat.ofHom σ.toRingHom)).appLE ⊤ ⊤
        (by rw [Scheme.Hom.preimage_top]) =
        (Spec.map (CommRingCat.ofHom σ.toRingHom)).appTop := by
      simp [Scheme.Hom.appLE, Scheme.Hom.appTop]
    rw [e1, Scheme.ΓSpecIso_naturality]
    rfl
  have hval : (Scheme.ΓSpecIso (CommRingCat.of K)).hom
      (((Spec.map (CommRingCat.ofHom σ.toRingHom) ≫ P).appLE V ⊤ h) φ) = χ ψ := by
    show ((Spec.map (CommRingCat.ofHom σ.toRingHom) ≫ P).appLE V ⊤ h ≫ (Scheme.ΓSpecIso (CommRingCat.of K)).hom).hom φ =
      ((P.appLE V ((Spec (CommRingCat.of S)).basicOpen f) hBle ≫
        (Spec.map (CommRingCat.ofHom σ.toRingHom)).appLE ((Spec (CommRingCat.of S)).basicOpen f) ⊤ hσB) ≫
        (Scheme.ΓSpecIso (CommRingCat.of K)).hom).hom φ
    rw [Scheme.Hom.appLE_comp_appLE]
  rw [hval]
  have key := congrArg χ hψ
  simp only [map_mul, map_pow] at key
  rw [hχ, hχ] at key
  have hf : (Scheme.ΓSpecIso (CommRingCat.of S)).hom f = s₀ := by
    rw [hfdef]; exact Iso.inv_hom_id_apply _ _
  rw [hf] at key
  rw [eq_div_iff (pow_ne_zero _ hσ)]
  exact key

end S_AlgebraicGeometry_exists_forall_gammaSpecIso_appLE_specMap_comp_eq_div_pow
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_forall_gammaSpecIso_appLE_specMap_comp_eq_div_pow.lean
section
set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

universe u

theorem AlgebraicGeometry.exists_forall_gammaSpecIso_appLE_specMap_comp_eq_div_pow
    {K : Type u} [Field K] {S : Type u} [CommRing S] [Algebra K S]
    {Y : Scheme.{u}} (P : Spec (CommRingCat.of S) ⟶ Y) (V : Y.Opens) (φ : Γ(Y, V))
    (σ₁ : S →ₐ[K] K) (h₁ : ⊤ ≤ (Spec.map (CommRingCat.ofHom σ₁.toRingHom) ≫ P) ⁻¹ᵁ V) :
    ∃ (s₀ a : S) (k : ℕ), σ₁ s₀ ≠ 0 ∧
      ∀ σ : S →ₐ[K] K, σ s₀ ≠ 0 →
        ∃ h : ⊤ ≤ (Spec.map (CommRingCat.ofHom σ.toRingHom) ≫ P) ⁻¹ᵁ V,
          (Scheme.ΓSpecIso (CommRingCat.of K)).hom
              (((Spec.map (CommRingCat.ofHom σ.toRingHom) ≫ P).appLE V ⊤ h) φ) = σ a / σ s₀ ^ k := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_forall_gammaSpecIso_appLE_specMap_comp_eq_div_pow.solution

end
