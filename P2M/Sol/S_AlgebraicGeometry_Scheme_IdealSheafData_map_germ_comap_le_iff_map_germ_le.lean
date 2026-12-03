import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.IdealSheaf.Functorial
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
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
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.ClosedImmersion
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_map_germ_comap_le_iff_map_germ_le

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory

namespace G2Aux

open AlgebraicGeometry.Scheme

variable {X : Scheme.{u}}

noncomputable def G (I : X.IdealSheafData) (U : X.affineOpens) (y : X) (hy : y ∈ (U : X.Opens)) :
    Ideal (X.presheaf.stalk y) :=
  Ideal.map (X.presheaf.germ (U : X.Opens) y hy).hom (I.ideal U)

lemma G_eq_of_le (I : X.IdealSheafData) {U W : X.affineOpens} (h : W ≤ U) (y : X)
    (hyW : y ∈ (W : X.Opens)) (hyU : y ∈ (U : X.Opens)) : G I W y hyW = G I U y hyU := by
  unfold G
  rw [← I.map_ideal h, Ideal.map_map, ← CommRingCat.hom_comp]
  erw [TopCat.Presheaf.germ_res]

lemma G_eq (I : X.IdealSheafData) (U₁ U₂ : X.affineOpens) (y : X)
    (h₁ : y ∈ (U₁ : X.Opens)) (h₂ : y ∈ (U₂ : X.Opens)) : G I U₁ y h₁ = G I U₂ y h₂ := by
  obtain ⟨r, hle, hyr⟩ := U₁.2.exists_basicOpen_le ⟨y, h₂⟩ h₁
  have hW : IsAffineOpen (X.basicOpen r) := U₁.2.basicOpen r
  rw [← G_eq_of_le I (U := U₁) (W := ⟨X.basicOpen r, hW⟩) (X.basicOpen_le r) y hyr h₁,
    ← G_eq_of_le I (U := U₂) (W := ⟨X.basicOpen r, hW⟩) hle y hyr h₂]

lemma G_comap {Y : Scheme.{u}} (f : X ⟶ Y) [IsOpenImmersion f] (I : Y.IdealSheafData)
    (U : X.affineOpens) (y : X) (hy : y ∈ (U : X.Opens)) :
    G (I.comap f) U y hy =
      Ideal.map (f.stalkMap y).hom
        (G I ⟨f ''ᵁ U, U.2.image_of_isOpenImmersion f⟩ (f.base y) ⟨y, hy, rfl⟩) := by
  unfold G
  rw [Scheme.IdealSheafData.ideal_comap_of_isOpenImmersion]

  have hci : Ideal.comap (f.appIso U).inv.hom
      (I.ideal ⟨f ''ᵁ U, U.2.image_of_isOpenImmersion f⟩) =
      Ideal.map (f.appIso U).hom.hom (I.ideal ⟨f ''ᵁ U, U.2.image_of_isOpenImmersion f⟩) := by
    have hhi : (f.appIso (U : X.Opens)).inv.hom.comp (f.appIso (U : X.Opens)).hom.hom = RingHom.id _ := by
      rw [← CommRingCat.hom_comp, Iso.hom_inv_id, CommRingCat.hom_id]
    have hih : ∀ a, (f.appIso (U : X.Opens)).hom.hom ((f.appIso (U : X.Opens)).inv.hom a) = a := by
      intro a
      rw [← RingHom.comp_apply, ← CommRingCat.hom_comp, Iso.inv_hom_id, CommRingCat.hom_id, RingHom.id_apply]
    apply le_antisymm
    · intro a ha
      rw [Ideal.mem_comap] at ha
      rw [← hih a]
      exact Ideal.mem_map_of_mem _ ha
    · rw [Ideal.map_le_iff_le_comap, Ideal.comap_comap, hhi, Ideal.comap_id]
  rw [hci, Ideal.map_map, Ideal.map_map]
  congr 1

  rw [← CommRingCat.hom_comp, ← CommRingCat.hom_comp, Scheme.Hom.appIso_hom, Category.assoc]
  erw [TopCat.Presheaf.germ_res]
  rw [Scheme.Hom.germ_stalkMap]

lemma map_le_map_iff_of_isIso {R S : CommRingCat.{u}} (φ : R ⟶ S) [IsIso φ] (A B : Ideal R) :
    Ideal.map φ.hom A ≤ Ideal.map φ.hom B ↔ A ≤ B := by
  constructor
  · intro h
    have := Ideal.map_mono (f := (inv φ).hom) h
    rwa [Ideal.map_map, Ideal.map_map, ← CommRingCat.hom_comp, IsIso.hom_inv_id, CommRingCat.hom_id,
      Ideal.map_id, Ideal.map_id] at this
  · exact Ideal.map_mono

end G2Aux

open G2Aux in

theorem solution
    {X : Scheme.{u}} (e : X ≅ X) (I J : X.IdealSheafData) (x : X)
    (U : X.affineOpens) (hx : x ∈ (U : X.Opens)) (V : X.affineOpens) (hV : e.hom.base x ∈ (V : X.Opens)) :
    Ideal.map (X.presheaf.germ (U : X.Opens) x hx).hom ((I.comap e.hom).ideal U) ≤
        Ideal.map (X.presheaf.germ (U : X.Opens) x hx).hom ((J.comap e.hom).ideal U) ↔
      Ideal.map (X.presheaf.germ (V : X.Opens) (e.hom.base x) hV).hom (I.ideal V) ≤
        Ideal.map (X.presheaf.germ (V : X.Opens) (e.hom.base x) hV).hom (J.ideal V) := by

  change G (I.comap e.hom) U x hx ≤ G (J.comap e.hom) U x hx ↔ G I V (e.hom.base x) hV ≤ G J V (e.hom.base x) hV
  rw [G_comap e.hom I U x hx, G_comap e.hom J U x hx, map_le_map_iff_of_isIso,
    G_eq I ⟨e.hom ''ᵁ U, U.2.image_of_isOpenImmersion e.hom⟩ V (e.hom.base x) ⟨x, hx, rfl⟩ hV,
    G_eq J ⟨e.hom ''ᵁ U, U.2.image_of_isOpenImmersion e.hom⟩ V (e.hom.base x) ⟨x, hx, rfl⟩ hV]

end S_AlgebraicGeometry_Scheme_IdealSheafData_map_germ_comap_le_iff_map_germ_le
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_IdealSheafData_map_germ_comap_le_iff_map_germ_le.lean
section
set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory

theorem AlgebraicGeometry.Scheme.IdealSheafData.map_germ_comap_le_iff_map_germ_le
    {X : Scheme.{u}} (e : X ≅ X) (I J : X.IdealSheafData) (x : X)
    (U : X.affineOpens) (hx : x ∈ (U : X.Opens)) (V : X.affineOpens) (hV : e.hom.base x ∈ (V : X.Opens)) :
    Ideal.map (X.presheaf.germ (U : X.Opens) x hx).hom ((I.comap e.hom).ideal U) ≤
        Ideal.map (X.presheaf.germ (U : X.Opens) x hx).hom ((J.comap e.hom).ideal U) ↔
      Ideal.map (X.presheaf.germ (V : X.Opens) (e.hom.base x) hV).hom (I.ideal V) ≤
        Ideal.map (X.presheaf.germ (V : X.Opens) (e.hom.base x) hV).hom (J.ideal V) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_map_germ_comap_le_iff_map_germ_le.solution

end
