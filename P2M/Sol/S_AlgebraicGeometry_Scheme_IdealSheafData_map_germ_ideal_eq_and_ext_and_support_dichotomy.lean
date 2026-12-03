import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.IdealSheaf.Basic
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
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
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.QuasiCompact
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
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
import Mathlib.Order.Category.BddLat
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_map_germ_ideal_eq_and_ext_and_support_dichotomy

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace

namespace GermExt

variable {X : Scheme.{u}}

theorem map_germ_ideal_eq (I : X.IdealSheafData) {x : X} (V W : X.affineOpens)
    (hV : x ∈ (V : X.Opens)) (hW : x ∈ (W : X.Opens)) :
    Ideal.map (X.presheaf.germ (V : X.Opens) x hV).hom (I.ideal V) =
      Ideal.map (X.presheaf.germ (W : X.Opens) x hW).hom (I.ideal W) := by
  obtain ⟨f, g, hfg, hxf⟩ := exists_basicOpen_le_affine_inter V.2 W.2 x ⟨hV, hW⟩
  have key : ∀ (T : X.affineOpens) (hT : x ∈ (T : X.Opens))
      (hle : (X.affineBasicOpen f : X.Opens) ≤ (T : X.Opens)),
      Ideal.map (X.presheaf.germ (T : X.Opens) x hT).hom (I.ideal T) =
        Ideal.map (X.presheaf.germ (X.affineBasicOpen f : X.Opens) x hxf).hom
          (I.ideal (X.affineBasicOpen f)) := by
    intro T hT hle
    rw [← I.map_ideal (U := X.affineBasicOpen f) (V := T) hle, Ideal.map_map]
    congr 1
    rw [← TopCat.Presheaf.germ_res X.presheaf (homOfLE hle) x hxf, CommRingCat.hom_comp]
    rfl
  rw [key V hV (X.basicOpen_le f), key W hW]
  change X.basicOpen f ≤ (W : X.Opens)
  rw [hfg]
  exact X.basicOpen_le g

theorem ideal_le_primeIdealOf_of_mem_support (U : X.affineOpens) (a : (U : X.Opens)) (K : X.IdealSheafData)
    (ha : (a : X) ∈ (K.support : Set X)) : K.ideal U ≤ (U.2.primeIdealOf a).asIdeal := by
  have hU : IsAffineOpen (U : X.Opens) := U.2
  haveI := hU.isLocalization_stalk a
  intro f hf
  have hz : (a : X) ∈ X.zeroLocus (K.ideal U : Set Γ(X, U)) :=
    (Scheme.IdealSheafData.mem_support_iff_of_mem (U := U) a.2).mp ha
  have hnb : (a : X) ∉ X.basicOpen f := (X.mem_zeroLocus_iff _ _).mp hz f hf
  rw [← IsLocalization.AtPrime.to_map_mem_maximal_iff (X.presheaf.stalk (a : X)) (hU.primeIdealOf a).asIdeal f,
    IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
  intro hu
  exact hnb ((X.mem_basicOpen (U := U) f a a.2).mpr hu)

theorem map_germ_ideal_eq_top_of_not_mem_support (U : X.affineOpens) (a : (U : X.Opens)) (K : X.IdealSheafData)
    (ha : (a : X) ∉ (K.support : Set X)) :
    Ideal.map (algebraMap Γ(X, U) (X.presheaf.stalk (a : X))) (K.ideal U) = ⊤ := by
  have hU : IsAffineOpen (U : X.Opens) := U.2
  have ha' : ¬ ∀ f ∈ (K.ideal U : Set Γ(X, U)), (a : X) ∉ X.basicOpen f := fun h =>
    ha ((Scheme.IdealSheafData.mem_support_iff_of_mem (U := U) a.2).mpr ((X.mem_zeroLocus_iff _ _).mpr h))
  push_neg at ha'
  obtain ⟨f, hf, hfa⟩ := ha'
  have hu : IsUnit ((X.presheaf.germ (U : X.Opens) (a : X) a.2).hom f) := (X.mem_basicOpen (U := U) f a a.2).mp hfa
  have hmem : (X.presheaf.germ (U : X.Opens) (a : X) a.2).hom f ∈
      Ideal.map (algebraMap Γ(X, U) (X.presheaf.stalk (a : X))) (K.ideal U) := Ideal.mem_map_of_mem _ hf
  exact Ideal.eq_top_of_isUnit_mem _ hmem hu

theorem ideal_le_of_forall_map_germ_le {V : X.Opens} (hV : IsAffineOpen V) {I' J' : Ideal Γ(X, V)}
    (h : ∀ (x : X) (hx : x ∈ V),
      I'.map (X.presheaf.germ V x hx).hom ≤ J'.map (X.presheaf.germ V x hx).hom) :
    I' ≤ J' := by
  intro a ha
  let K : Ideal Γ(X, V) :=
    { carrier := {c | c * a ∈ J'}
      add_mem' := fun {c d} hc hd => by
        simp only [Set.mem_setOf_eq, add_mul]; exact J'.add_mem hc hd
      zero_mem' := by simp only [Set.mem_setOf_eq, zero_mul]; exact J'.zero_mem
      smul_mem' := fun c d hd => by
        simp only [Set.mem_setOf_eq, smul_eq_mul, mul_assoc]; exact J'.mul_mem_left c hd }
  suffices hK : K = ⊤ by
    have h1 : (1 : Γ(X, V)) ∈ K := hK ▸ Submodule.mem_top
    have h1' : 1 * a ∈ J' := h1
    rwa [one_mul] at h1'
  rw [← Ideal.span_eq K, ← hV.iSup_basicOpen_eq_self_iff]
  refine le_antisymm (iSup_le fun f => X.basicOpen_le (f : Γ(X, V))) fun x hx => ?_
  letI := X.presheaf.algebra_section_stalk (⟨x, hx⟩ : V)
  haveI := hV.isLocalization_stalk ⟨x, hx⟩
  have hmem : algebraMap Γ(X, V) (X.presheaf.stalk x) a ∈
      J'.map (algebraMap Γ(X, V) (X.presheaf.stalk x)) :=
    h x hx (Ideal.mem_map_of_mem _ ha)
  obtain ⟨⟨⟨j, hj⟩, ⟨s, hs⟩⟩, hjs⟩ :=
    (IsLocalization.mem_map_algebraMap_iff (hV.primeIdealOf ⟨x, hx⟩).asIdeal.primeCompl _).mp hmem
  simp only at hjs
  rw [← map_mul] at hjs
  obtain ⟨⟨c, hc⟩, hcas⟩ :=
    (IsLocalization.eq_iff_exists (hV.primeIdealOf ⟨x, hx⟩).asIdeal.primeCompl _).mp hjs
  simp only at hcas
  have hf : c * s ∈ K := by
    show c * s * a ∈ J'
    rw [mul_assoc, mul_comm s a, hcas]
    exact J'.mul_mem_left c hj
  refine TopologicalSpace.Opens.mem_iSup.mpr ⟨⟨c * s, hf⟩, ?_⟩
  rw [X.mem_basicOpen _ x hx]
  exact IsLocalization.map_units (M := (hV.primeIdealOf ⟨x, hx⟩).asIdeal.primeCompl)
    (X.presheaf.stalk x) ⟨c * s, mul_mem hc hs⟩

theorem map_germ_ideal_le_maximalIdeal_of_mem_support (U : X.affineOpens) (a : (U : X.Opens)) (K : X.IdealSheafData)
    (ha : (a : X) ∈ (K.support : Set X)) :
    Ideal.map (X.presheaf.germ (U : X.Opens) (a : X) a.2).hom (K.ideal U) ≤ IsLocalRing.maximalIdeal (X.presheaf.stalk (a : X)) := by
  have hU : IsAffineOpen (U : X.Opens) := U.2
  letI := X.presheaf.algebra_section_stalk a
  haveI := hU.isLocalization_stalk a
  have hle := ideal_le_primeIdealOf_of_mem_support U a K ha

  rw [Ideal.map_le_iff_le_comap]
  intro f hf
  have hf' : f ∈ (hU.primeIdealOf a).asIdeal := hle hf
  rw [Ideal.mem_comap]
  exact (IsLocalization.AtPrime.to_map_mem_maximal_iff (X.presheaf.stalk (a : X)) (hU.primeIdealOf a).asIdeal f).mpr hf'

theorem ext_of_forall_exists_map_germ_ideal_eq {I J : X.IdealSheafData}
    (h : ∀ x : X, ∃ (U : X.affineOpens) (hx : x ∈ (U : X.Opens)),
      Ideal.map (X.presheaf.germ (U : X.Opens) x hx).hom (I.ideal U) =
        Ideal.map (X.presheaf.germ (U : X.Opens) x hx).hom (J.ideal U)) :
    I = J := by
  have key : ∀ (V : X.affineOpens) (x : X) (hx : x ∈ (V : X.Opens)),
      Ideal.map (X.presheaf.germ (V : X.Opens) x hx).hom (I.ideal V) =
        Ideal.map (X.presheaf.germ (V : X.Opens) x hx).hom (J.ideal V) := by
    intro V x hx
    obtain ⟨U, hxU, hU⟩ := h x
    rw [map_germ_ideal_eq I V U hx hxU, map_germ_ideal_eq J V U hx hxU, hU]
  apply Scheme.IdealSheafData.ext
  funext V
  apply le_antisymm
  · exact ideal_le_of_forall_map_germ_le V.2 (fun x hx => (key V x hx).le)
  · exact ideal_le_of_forall_map_germ_le V.2 (fun x hx => (key V x hx).ge)

end GermExt

open GermExt in
theorem solution {X : Scheme.{u}} :

    (∀ (I : X.IdealSheafData) (x : X) (V W : X.affineOpens) (hV : x ∈ (V : X.Opens)) (hW : x ∈ (W : X.Opens)),
      Ideal.map (X.presheaf.germ (V : X.Opens) x hV).hom (I.ideal V) =
        Ideal.map (X.presheaf.germ (W : X.Opens) x hW).hom (I.ideal W)) ∧
    (∀ (I J : X.IdealSheafData),
      (∀ x : X, ∃ (U : X.affineOpens) (hx : x ∈ (U : X.Opens)),
        Ideal.map (X.presheaf.germ (U : X.Opens) x hx).hom (I.ideal U) =
          Ideal.map (X.presheaf.germ (U : X.Opens) x hx).hom (J.ideal U)) → I = J) ∧
    (∀ (I : X.IdealSheafData) (U : X.affineOpens) (x : X) (hx : x ∈ (U : X.Opens)),
      (x ∉ (I.support : Set X) → Ideal.map (X.presheaf.germ (U : X.Opens) x hx).hom (I.ideal U) = ⊤) ∧
      (x ∈ (I.support : Set X) →
        Ideal.map (X.presheaf.germ (U : X.Opens) x hx).hom (I.ideal U) ≤ IsLocalRing.maximalIdeal (X.presheaf.stalk x))) := by
  refine ⟨fun I x V W hV hW => map_germ_ideal_eq I V W hV hW, fun I J h => ext_of_forall_exists_map_germ_ideal_eq h, ?_⟩
  intro I U x hx
  refine ⟨fun hns => ?_, fun hs => ?_⟩
  · exact map_germ_ideal_eq_top_of_not_mem_support U ⟨x, hx⟩ I hns
  · exact map_germ_ideal_le_maximalIdeal_of_mem_support U ⟨x, hx⟩ I hs

end S_AlgebraicGeometry_Scheme_IdealSheafData_map_germ_ideal_eq_and_ext_and_support_dichotomy
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_IdealSheafData_map_germ_ideal_eq_and_ext_and_support_dichotomy.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace

theorem AlgebraicGeometry.Scheme.IdealSheafData.map_germ_ideal_eq_and_ext_and_support_dichotomy {X : Scheme.{u}} :
    (∀ (I : X.IdealSheafData) (x : X) (V W : X.affineOpens) (hV : x ∈ (V : X.Opens)) (hW : x ∈ (W : X.Opens)),
      Ideal.map (X.presheaf.germ (V : X.Opens) x hV).hom (I.ideal V) =
        Ideal.map (X.presheaf.germ (W : X.Opens) x hW).hom (I.ideal W)) ∧
    (∀ (I J : X.IdealSheafData),
      (∀ x : X, ∃ (U : X.affineOpens) (hx : x ∈ (U : X.Opens)),
        Ideal.map (X.presheaf.germ (U : X.Opens) x hx).hom (I.ideal U) =
          Ideal.map (X.presheaf.germ (U : X.Opens) x hx).hom (J.ideal U)) → I = J) ∧
    (∀ (I : X.IdealSheafData) (U : X.affineOpens) (x : X) (hx : x ∈ (U : X.Opens)),
      (x ∉ (I.support : Set X) → Ideal.map (X.presheaf.germ (U : X.Opens) x hx).hom (I.ideal U) = ⊤) ∧
      (x ∈ (I.support : Set X) →
        Ideal.map (X.presheaf.germ (U : X.Opens) x hx).hom (I.ideal U) ≤ IsLocalRing.maximalIdeal (X.presheaf.stalk x))) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_map_germ_ideal_eq_and_ext_and_support_dichotomy.solution

end
