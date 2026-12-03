import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Morphisms.ClosedImmersion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.IdealSheaf.Subscheme
import Mathlib.AlgebraicGeometry.Morphisms.AffineAnd
import Mathlib.AlgebraicGeometry.Morphisms.FiniteType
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_IsClosedImmersion_exists_comp_eq_specMap_comp_fromSpecStalk_iff_ker_stalkMap_le

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry TopologicalSpace Opposite

namespace P2Factor

theorem isLocalHom_mk {R : Type*} [CommRing R] [IsLocalRing R] (J : Ideal R) [Nontrivial (R ⧸ J)] :
    IsLocalHom (CommRingCat.ofHom (Ideal.Quotient.mk J)).hom :=
  IsLocalHom.of_surjective (Ideal.Quotient.mk J) Ideal.Quotient.mk_surjective

end P2Factor

theorem solution
    {A K : Scheme.{0}} (κ : K ⟶ A) [IsClosedImmersion κ] (y' : K)
    (J : Ideal (A.presheaf.stalk (κ.base y'))) :
    (∃ t : Spec (CommRingCat.of ((A.presheaf.stalk (κ.base y')) ⧸ J)) ⟶ K,
        t ≫ κ = Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk J)) ≫ A.fromSpecStalk (κ.base y')) ↔
      RingHom.ker (κ.stalkMap y').hom ≤ J := by
  classical
  constructor
  ·
    rintro ⟨t, ht⟩
    by_cases hJ : J = ⊤
    · rw [hJ]; exact le_top
    haveI : Nontrivial ((A.presheaf.stalk (κ.base y')) ⧸ J) := Ideal.Quotient.nontrivial_iff.mpr hJ
    haveI : IsLocalRing ((A.presheaf.stalk (κ.base y')) ⧸ J) :=
      IsLocalRing.of_surjective' (Ideal.Quotient.mk J) Ideal.Quotient.mk_surjective
    haveI : IsLocalHom (CommRingCat.ofHom (Ideal.Quotient.mk J)).hom := P2Factor.isLocalHom_mk J
    set cp := IsLocalRing.closedPoint ((A.presheaf.stalk (κ.base y')) ⧸ J) with hcp

    have h1 : κ.base (t.base cp) = κ.base y' := by
      have := congrArg (fun f : Spec (CommRingCat.of ((A.presheaf.stalk (κ.base y')) ⧸ J)) ⟶ A => f.base cp) ht
      simp only [Scheme.Hom.comp_base, TopCat.coe_comp, Function.comp_apply] at this
      rw [this]
      erw [Spec_closedPoint]
      exact Scheme.fromSpecStalk_closedPoint
    have h2 : t.base cp = y' := κ.isClosedEmbedding.injective h1

    intro r hr
    rw [RingHom.mem_ker] at hr
    obtain ⟨U, hyU, s, rfl⟩ := A.presheaf.exists_germ_eq r

    have key : ∀ (g : Spec (CommRingCat.of ((A.presheaf.stalk (κ.base y')) ⧸ J)) ⟶ A)
        (hg : Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk J)) ≫ A.fromSpecStalk (κ.base y') = g)
        (hU : g.base cp ∈ U),
        Scheme.stalkClosedPointTo g (A.presheaf.germ U (g.base cp) hU s) =
          Ideal.Quotient.mk J (A.presheaf.germ U (κ.base y') hyU s) := by
      intro g hg hU
      subst hg
      have e := Scheme.germ_stalkClosedPointTo_Spec_fromSpecStalk (CommRingCat.ofHom (Ideal.Quotient.mk J)) U hU
      have e' := congrArg (fun φ => φ.hom s) e
      simp at e'
      exact e'
    have hU' : (t ≫ κ).base cp ∈ U := by
      show κ.base (t.base cp) ∈ U
      rw [h1]; exact hyU
    have k1 := key (t ≫ κ) ht.symm hU'
    rw [Scheme.stalkClosedPointTo_comp] at k1

    have hz : ∀ (z : K) (hz' : κ.base z ∈ U), z = y' →
        κ.stalkMap z (A.presheaf.germ U (κ.base z) hz' s) = 0 := by
      rintro z hz' rfl
      exact hr
    have k2 : κ.stalkMap (t.base cp) (A.presheaf.germ U ((t ≫ κ).base cp) hU' s) = 0 := hz _ hU' h2
    have : Ideal.Quotient.mk J (A.presheaf.germ U (κ.base y') hyU s) = 0 := by
      rw [← k1]
      show Scheme.stalkClosedPointTo t (κ.stalkMap (t.base cp) (A.presheaf.germ U ((t ≫ κ).base cp) hU' s)) = 0
      rw [k2, map_zero]
    exact Ideal.Quotient.eq_zero_iff_mem.mp this
  ·
    intro hle
    have hsurj : Function.Surjective (κ.stalkMap y').hom := κ.stalkMap_surjective y'
    let e := RingHom.quotientKerEquivOfSurjective hsurj
    let ψ : K.presheaf.stalk y' →+* (A.presheaf.stalk (κ.base y')) ⧸ J :=
      (Ideal.Quotient.factor hle).comp e.symm.toRingHom
    have hψ : ψ.comp (κ.stalkMap y').hom = Ideal.Quotient.mk J := by
      ext r
      simp only [ψ, e, RingHom.comp_apply, RingEquiv.toRingHom_eq_coe, RingEquiv.coe_toRingHom,
        RingHom.quotientKerEquivOfSurjective_symm_apply, Ideal.Quotient.factor_mk]
    refine ⟨Spec.map (CommRingCat.ofHom ψ) ≫ K.fromSpecStalk y', ?_⟩
    rw [Category.assoc, ← Scheme.SpecMap_stalkMap_fromSpecStalk, ← Spec.map_comp_assoc]
    congr 2
    ext r
    exact congrArg (fun φ : _ →+* _ => φ r) hψ

end S_AlgebraicGeometry_IsClosedImmersion_exists_comp_eq_specMap_comp_fromSpecStalk_iff_ker_stalkMap_le
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_IsClosedImmersion_exists_comp_eq_specMap_comp_fromSpecStalk_iff_ker_stalkMap_le.lean
section
set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.IsClosedImmersion.exists_comp_eq_specMap_comp_fromSpecStalk_iff_ker_stalkMap_le
    {A K : Scheme.{0}} (κ : K ⟶ A) [IsClosedImmersion κ] (y' : K)
    (J : Ideal (A.presheaf.stalk (κ.base y'))) :
    (∃ t : Spec (CommRingCat.of ((A.presheaf.stalk (κ.base y')) ⧸ J)) ⟶ K,
        t ≫ κ = Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk J)) ≫ A.fromSpecStalk (κ.base y')) ↔
      RingHom.ker (κ.stalkMap y').hom ≤ J := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_IsClosedImmersion_exists_comp_eq_specMap_comp_fromSpecStalk_iff_ker_stalkMap_le.solution

end
