import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.EffectiveEpi.Comp
import Mathlib.CategoryTheory.ExtremalEpi
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.SmallComplete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Normal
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
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicGeometry.Modules.Presheaf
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
import Mathlib.CategoryTheory.Monoidal.Cartesian.GrpLimits
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.SingleObj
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_IsAffineOpen_eq_of_appLE_eq_and_exists_appLE_eq_of_ringHom

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry Opposite

namespace KPoints29

theorem Spec_hom_ext {R S : CommRingCat.{u}} {g h : Spec S ⟶ Spec R} (e : g.appTop = h.appTop) : g = h := by
  obtain ⟨φ, rfl⟩ := Spec.map_surjective g
  obtain ⟨ψ, rfl⟩ := Spec.map_surjective h
  have h1 := Scheme.ΓSpecIso_naturality φ
  have h2 := Scheme.ΓSpecIso_naturality ψ
  rw [e, h2] at h1
  rw [(cancel_epi (Scheme.ΓSpecIso R).hom).1 h1]

variable {K : Type u} [Field K] {X : Scheme.{u}} (W : X.Opens)

theorem appLE_of_fac (p : Spec (CommRingCat.of K) ⟶ X) (p' : Spec (CommRingCat.of K) ⟶ W) (hfac : p' ≫ W.ι = p)
    (hp : ⊤ ≤ p ⁻¹ᵁ W) :
    p.appLE W ⊤ hp = W.topIso.inv ≫ p'.appTop := by
  subst hfac
  have e2 : (⊤ : (Spec (CommRingCat.of K)).Opens) ≤ p' ⁻¹ᵁ ⊤ := le_top
  rw [← Scheme.Hom.appLE_comp_appLE p' W.ι W ⊤ ⊤ (by rw [Scheme.Opens.ι_preimage_self]) e2, Scheme.Opens.ι_appLE,
    Scheme.Opens.topIso_inv]
  congr 1

end KPoints29

open KPoints29

theorem solution
    {K : Type u} [Field K] {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of K))
    (W : X.Opens) (hW : IsAffineOpen W) :
    (∀ (p q : Spec (CommRingCat.of K) ⟶ X), p ≫ f = 𝟙 _ → q ≫ f = 𝟙 _ →
      ∀ (hp : ⊤ ≤ p ⁻¹ᵁ W) (hq : ⊤ ≤ q ⁻¹ᵁ W),
        p.appLE W ⊤ hp ≫ (Scheme.ΓSpecIso (CommRingCat.of K)).hom =
          q.appLE W ⊤ hq ≫ (Scheme.ΓSpecIso (CommRingCat.of K)).hom → p = q) ∧
    (∀ ν : Γ(X, W) →+* K,
        ν.comp ((Scheme.ΓSpecIso (CommRingCat.of K)).inv ≫ f.appLE ⊤ W le_top).hom = RingHom.id K →
        ∃ (p : Spec (CommRingCat.of K) ⟶ X) (_ : p ≫ f = 𝟙 _) (hp : ⊤ ≤ p ⁻¹ᵁ W),
          (p.appLE W ⊤ hp ≫ (Scheme.ΓSpecIso (CommRingCat.of K)).hom).hom = ν) := by
  refine ⟨?_, ?_⟩
  ·
    intro p q hpf hqf hp hq hev
    have hpr : Set.range p.base ⊆ Set.range W.ι.base := by
      rw [Scheme.Opens.range_ι]; rintro _ ⟨z, rfl⟩; exact hp (Set.mem_univ z)
    have hqr : Set.range q.base ⊆ Set.range W.ι.base := by
      rw [Scheme.Opens.range_ι]; rintro _ ⟨z, rfl⟩; exact hq (Set.mem_univ z)
    have hpfac : IsOpenImmersion.lift W.ι p hpr ≫ W.ι = p := IsOpenImmersion.lift_fac _ _ _
    have hqfac : IsOpenImmersion.lift W.ι q hqr ≫ W.ι = q := IsOpenImmersion.lift_fac _ _ _
    have htop : (IsOpenImmersion.lift W.ι p hpr).appTop = (IsOpenImmersion.lift W.ι q hqr).appTop := by
      have h1 := appLE_of_fac W p _ hpfac hp
      have h2 := appLE_of_fac W q _ hqfac hq
      have h3 : p.appLE W ⊤ hp = q.appLE W ⊤ hq := (cancel_mono (Scheme.ΓSpecIso (CommRingCat.of K)).hom).1 hev
      rw [h1, h2] at h3
      exact (cancel_epi W.topIso.inv).1 h3
    have h4 : IsOpenImmersion.lift W.ι p hpr ≫ hW.isoSpec.hom = IsOpenImmersion.lift W.ι q hqr ≫ hW.isoSpec.hom :=
      Spec_hom_ext (by rw [Scheme.Hom.comp_appTop, Scheme.Hom.comp_appTop, htop])
    rw [← hpfac, ← hqfac, (cancel_mono hW.isoSpec.hom).1 h4]
  ·
    intro ν hν
    have hp : ⊤ ≤ (Spec.map (CommRingCat.ofHom ν) ≫ hW.fromSpec) ⁻¹ᵁ W := by
      rintro z -
      show (Spec.map (CommRingCat.ofHom ν) ≫ hW.fromSpec).base z ∈ (W : Set X)
      rw [← hW.range_fromSpec, Scheme.Hom.comp_base, TopCat.coe_comp]
      exact ⟨_, rfl⟩
    have e1 : (⊤ : (Spec Γ(X, W)).Opens) ≤ hW.fromSpec ⁻¹ᵁ W := by rw [hW.fromSpec_preimage_self]
    have e2 : (⊤ : (Spec (CommRingCat.of K)).Opens) ≤ Spec.map (CommRingCat.ofHom ν) ⁻¹ᵁ ⊤ := le_top
    have h1 : hW.fromSpec.appLE W ⊤ e1 = (Scheme.ΓSpecIso Γ(X, W)).inv := by
      rw [Scheme.Hom.appLE, hW.fromSpec_app_self, Category.assoc, ← Functor.map_comp]
      convert Category.comp_id _
      exact (congrArg ((Spec Γ(X, W)).presheaf.map ·) (Subsingleton.elim _ _)).trans
        (CategoryTheory.Functor.map_id _ _)
    have h2 : (Spec.map (CommRingCat.ofHom ν)).appLE ⊤ ⊤ e2 = (Spec.map (CommRingCat.ofHom ν)).appTop := by
      simp [Scheme.Hom.appLE, Scheme.Hom.appTop]
    have hev : (Spec.map (CommRingCat.ofHom ν) ≫ hW.fromSpec).appLE W ⊤ hp ≫ (Scheme.ΓSpecIso (CommRingCat.of K)).hom =
        CommRingCat.ofHom ν := by
      rw [← Scheme.Hom.appLE_comp_appLE _ _ _ _ _ e1 e2, h1, h2, Category.assoc, Scheme.ΓSpecIso_naturality]
      change (Scheme.ΓSpecIso Γ(X, W)).inv ≫ (Scheme.ΓSpecIso Γ(X, W)).hom ≫ CommRingCat.ofHom ν = _
      rw [Iso.inv_hom_id_assoc]
    refine ⟨Spec.map (CommRingCat.ofHom ν) ≫ hW.fromSpec, ?_, hp, ?_⟩
    ·
      apply Spec_hom_ext
      rw [Scheme.Hom.comp_appTop]

      have h3 : f.appTop ≫ (Spec.map (CommRingCat.ofHom ν) ≫ hW.fromSpec).appTop =
          f.appLE ⊤ W le_top ≫ (Spec.map (CommRingCat.ofHom ν) ≫ hW.fromSpec).appLE W ⊤ hp := by
        rw [Scheme.Hom.appLE_comp_appLE]
        simp [Scheme.Hom.appLE, Scheme.Hom.appTop]
      rw [h3]
      have h4 : (Spec.map (CommRingCat.ofHom ν) ≫ hW.fromSpec).appLE W ⊤ hp =
          CommRingCat.ofHom ν ≫ (Scheme.ΓSpecIso (CommRingCat.of K)).inv := by
        conv_rhs => rw [← hev]
        simp
      rw [h4]

      have h5 : (Scheme.ΓSpecIso (CommRingCat.of K)).inv ≫ f.appLE ⊤ W le_top ≫ CommRingCat.ofHom ν = 𝟙 _ := by
        ext a
        exact congrFun (congrArg DFunLike.coe hν) a
      rw [← Category.assoc (f.appLE ⊤ W le_top), ← cancel_epi (Scheme.ΓSpecIso (CommRingCat.of K)).inv,
        ← Category.assoc, ← Category.assoc, show ((Scheme.ΓSpecIso (CommRingCat.of K)).inv ≫ f.appLE ⊤ W le_top) ≫
          CommRingCat.ofHom ν = 𝟙 _ by rw [Category.assoc]; exact h5]
      simp [Scheme.Hom.appTop]
    · exact congrArg CommRingCat.Hom.hom hev

end S_AlgebraicGeometry_IsAffineOpen_eq_of_appLE_eq_and_exists_appLE_eq_of_ringHom
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_IsAffineOpen_eq_of_appLE_eq_and_exists_appLE_eq_of_ringHom.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry Opposite

theorem AlgebraicGeometry.IsAffineOpen.eq_of_appLE_eq_and_exists_appLE_eq_of_ringHom
    {K : Type u} [Field K] {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of K))
    (W : X.Opens) (hW : IsAffineOpen W) :
    (∀ (p q : Spec (CommRingCat.of K) ⟶ X), p ≫ f = 𝟙 _ → q ≫ f = 𝟙 _ →
      ∀ (hp : ⊤ ≤ p ⁻¹ᵁ W) (hq : ⊤ ≤ q ⁻¹ᵁ W),
        p.appLE W ⊤ hp ≫ (Scheme.ΓSpecIso (CommRingCat.of K)).hom =
          q.appLE W ⊤ hq ≫ (Scheme.ΓSpecIso (CommRingCat.of K)).hom → p = q) ∧
    (∀ ν : Γ(X, W) →+* K,
        ν.comp ((Scheme.ΓSpecIso (CommRingCat.of K)).inv ≫ f.appLE ⊤ W le_top).hom = RingHom.id K →
        ∃ (p : Spec (CommRingCat.of K) ⟶ X) (_ : p ≫ f = 𝟙 _) (hp : ⊤ ≤ p ⁻¹ᵁ W),
          (p.appLE W ⊤ hp ≫ (Scheme.ΓSpecIso (CommRingCat.of K)).hom).hom = ν) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_IsAffineOpen_eq_of_appLE_eq_and_exists_appLE_eq_of_ringHom.solution

end
