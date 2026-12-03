import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.HopfAlgebra.TensorProduct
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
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
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.TensorProduct
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
import P2M.Util
namespace P2MW.S_AlgebraicCurve_TwoChartIntegralModel_forall_mem_range_or_mem_range_comp_and_range_ne_of_minimalPrimes_eq

set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicCurve P2MW.S_AlgebraicCurve_TwoChartIntegralModel_forall_mem_range_or_mem_range_comp_and_range_ne_of_minimalPrimes_eq.AlgebraicCurve AlgebraicCurve.TwoChartIntegralModel P2MW.S_AlgebraicCurve_TwoChartIntegralModel_forall_mem_range_or_mem_range_comp_and_range_ne_of_minimalPrimes_eq.AlgebraicCurve.TwoChartIntegralModel"
open scoped TensorProduct

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "TwoChartIntegralModel"
namespace TwoChartIntegralModel
p2m_export "AlgebraicCurve.TwoChartIntegralModel" "chartAlgFin ιFin toBase ιFin_toBase fibre"
namespace CoverGen
p2m_open "AlgebraicCurve.TwoChartIntegralModel AlgebraicCurve"

section Chart

variable (R : Type u) [CommRing R] (F : Type u) [Field F] [Algebra R F] (j : F) [Fact (j ≠ 0)]
  (κ : Type u) [CommRing κ] [Algebra R κ]

theorem isPullback_chart
    (c : Spec (CommRingCat.of (κ ⊗[R] ↥(chartAlgFin R F j))) ⟶
      pullback (toBase R F j) (Spec.map (CommRingCat.ofHom (algebraMap R κ))))
    (hcfst : c ≫ pullback.fst _ _ =
      Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight
        (R := R) (A := κ) (B := ↥(chartAlgFin R F j))).toRingHom) ≫ ιFin R F j)
    (hcsnd : c ≫ pullback.snd _ _ =
      Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeLeftRingHom
        (R := R) (A := κ) (B := ↥(chartAlgFin R F j))))) :
    IsPullback c (Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight
        (R := R) (A := κ) (B := ↥(chartAlgFin R F j))).toRingHom)) (pullback.fst _ _) (ιFin R F j) := by
  refine IsPullback.of_right (h₁₂ := pullback.snd _ _)
    (v₁₃ := Spec.map (CommRingCat.ofHom (algebraMap R κ))) (h₂₂ := toBase R F j) ?_ hcfst
    (IsPullback.of_hasPullback _ _).flip
  rw [hcsnd, ιFin_toBase]
  exact isPullback_SpecMap_of_isPushout _ _ _ _ (CommRingCat.isPushout_tensorProduct R κ ↥(chartAlgFin R F j))

theorem isOpenImmersion_chart
    (c : Spec (CommRingCat.of (κ ⊗[R] ↥(chartAlgFin R F j))) ⟶
      pullback (toBase R F j) (Spec.map (CommRingCat.ofHom (algebraMap R κ))))
    (hcfst : c ≫ pullback.fst _ _ =
      Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight
        (R := R) (A := κ) (B := ↥(chartAlgFin R F j))).toRingHom) ≫ ιFin R F j)
    (hcsnd : c ≫ pullback.snd _ _ =
      Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeLeftRingHom
        (R := R) (A := κ) (B := ↥(chartAlgFin R F j))))) :
    IsOpenImmersion c := by
  rw [← (isPullback_chart R F j κ c hcfst hcsnd).isoPullback_hom_fst]
  infer_instance

end Chart

theorem spec_map_base_apply {A B : Type u} [CommRing A] [CommRing B] (f : A →+* B) (x : Spec (CommRingCat.of B)) :
    (Spec.map (CommRingCat.ofHom f)).base x = PrimeSpectrum.comap f x := rfl

section Invol
variable (R : Type u) [CommRing R] (F : Type u) [Field F] [Algebra R F] (j : F) [Fact (j ≠ 0)]
  (κ : Type u) [Field κ] [Algebra R κ]

noncomputable def thetaκ (theta : ↥(chartAlgFin R F j) ≃ₐ[R] ↥(chartAlgFin R F j)) :
    (κ ⊗[R] ↥(chartAlgFin R F j)) ≃ₐ[κ] (κ ⊗[R] ↥(chartAlgFin R F j)) :=
  Algebra.TensorProduct.congr AlgEquiv.refl theta

theorem thetaκ_toAlgHom (theta : ↥(chartAlgFin R F j) ≃ₐ[R] ↥(chartAlgFin R F j)) :
    (thetaκ R F j κ theta : (κ ⊗[R] ↥(chartAlgFin R F j)) →ₐ[κ] (κ ⊗[R] ↥(chartAlgFin R F j))) = Algebra.TensorProduct.map (AlgHom.id κ κ) (theta : ↥(chartAlgFin R F j) →ₐ[R] ↥(chartAlgFin R F j)) := by
  apply Algebra.TensorProduct.ext'
  intro a b
  simp [thetaκ, Algebra.TensorProduct.congr]

theorem thetaκ_tmul (theta : ↥(chartAlgFin R F j) ≃ₐ[R] ↥(chartAlgFin R F j)) (a : κ) (b) :
    thetaκ R F j κ theta (a ⊗ₜ b) = a ⊗ₜ theta b := by
  simp [thetaκ, Algebra.TensorProduct.congr]

theorem chart_fibreMap
    (w : TwoChartIntegralModel R F j ≅ TwoChartIntegralModel R F j) (hw : w.hom ≫ toBase R F j = toBase R F j)
    (theta : ↥(chartAlgFin R F j) ≃ₐ[R] ↥(chartAlgFin R F j))
    (hwchart : ιFin R F j ≫ w.hom = Spec.map (CommRingCat.ofHom theta.toRingEquiv.toRingHom) ≫ ιFin R F j)
    (c : Spec (CommRingCat.of (κ ⊗[R] ↥(chartAlgFin R F j))) ⟶ pullback (toBase R F j) (Spec.map (CommRingCat.ofHom (algebraMap R κ))))
    (hcfst : c ≫ pullback.fst _ _ =
      Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight
        (R := R) (A := κ) (B := ↥(chartAlgFin R F j))).toRingHom) ≫ ιFin R F j)
    (hcsnd : c ≫ pullback.snd _ _ =
      Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeLeftRingHom
        (R := R) (A := κ) (B := ↥(chartAlgFin R F j)))))
    (wκ : pullback (toBase R F j) (Spec.map (CommRingCat.ofHom (algebraMap R κ))) ⟶
      pullback (toBase R F j) (Spec.map (CommRingCat.ofHom (algebraMap R κ))))
    (hwκfst : wκ ≫ pullback.fst _ _ = pullback.fst _ _ ≫ w.hom)
    (hwκsnd : wκ ≫ pullback.snd _ _ = pullback.snd _ _) :
    c ≫ wκ =
      Spec.map (CommRingCat.ofHom (thetaκ R F j κ theta : (κ ⊗[R] ↥(chartAlgFin R F j)) →ₐ[κ] (κ ⊗[R] ↥(chartAlgFin R F j))).toRingHom) ≫ c := by
  apply pullback.hom_ext
  · rw [Category.assoc, hwκfst, ← Category.assoc, hcfst, Category.assoc, hwchart, Category.assoc, hcfst,
      ← Category.assoc, ← Category.assoc, ← Spec.map_comp, ← Spec.map_comp]
    congr 2
  · rw [Category.assoc, hwκsnd, hcsnd, Category.assoc, hcsnd, ← Spec.map_comp, ← CommRingCat.ofHom_comp]
    congr 2
    exact RingHom.ext fun a => by simp [Algebra.TensorProduct.includeLeftRingHom_apply, thetaκ_tmul]

end Invol

end AlgebraicCurve.TwoChartIntegralModel.CoverGen

open AlgebraicCurve.TwoChartIntegralModel.CoverGen in
set_option maxHeartbeats 3200000 in
set_option synthInstance.maxHeartbeats 1600000 in

theorem solution
    (R : Type u) [CommRing R]
    (F : Type u) [Field F] [Algebra R F] (j : F) [Fact (j ≠ 0)]
    (F₀ : Type u) [Field F₀] [Algebra R F₀] (j₀ : F₀) [Fact (j₀ ≠ 0)]

    (w : TwoChartIntegralModel R F j ≅ TwoChartIntegralModel R F j) (hw : w.hom ≫ toBase R F j = toBase R F j)
    (theta : ↥(chartAlgFin R F j) ≃ₐ[R] ↥(chartAlgFin R F j))
    (hwchart : ιFin R F j ≫ w.hom = Spec.map (CommRingCat.ofHom theta.toRingEquiv.toRingHom) ≫ ιFin R F j)

    (κ : Type u) [Field κ] [Algebra R κ]

    (wκ : pullback (toBase R F j) (Spec.map (CommRingCat.ofHom (algebraMap R κ))) ⟶
      pullback (toBase R F j) (Spec.map (CommRingCat.ofHom (algebraMap R κ))))
    (hwκfst : wκ ≫ pullback.fst _ _ = pullback.fst _ _ ≫ w.hom)
    (hwκsnd : wκ ≫ pullback.snd _ _ = pullback.snd _ _)

    (c₀ : Spec (CommRingCat.of (κ ⊗[R] ↥(chartAlgFin R F₀ j₀))) ⟶
      pullback (toBase R F₀ j₀) (Spec.map (CommRingCat.ofHom (algebraMap R κ))))
    (hc₀fst : c₀ ≫ pullback.fst _ _ =
      Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight
        (R := R) (A := κ) (B := ↥(chartAlgFin R F₀ j₀))).toRingHom) ≫ ιFin R F₀ j₀)
    (hc₀snd : c₀ ≫ pullback.snd _ _ =
      Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeLeftRingHom
        (R := R) (A := κ) (B := ↥(chartAlgFin R F₀ j₀)))))
    (c : Spec (CommRingCat.of (κ ⊗[R] ↥(chartAlgFin R F j))) ⟶
      pullback (toBase R F j) (Spec.map (CommRingCat.ofHom (algebraMap R κ))))
    (hcfst : c ≫ pullback.fst _ _ =
      Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight
        (R := R) (A := κ) (B := ↥(chartAlgFin R F j))).toRingHom) ≫ ιFin R F j)
    (hcsnd : c ≫ pullback.snd _ _ =
      Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeLeftRingHom
        (R := R) (A := κ) (B := ↥(chartAlgFin R F j)))))

    (σ₀ : κ ⊗[R] ↥(chartAlgFin R F j) →ₐ[κ] κ ⊗[R] ↥(chartAlgFin R F₀ j₀))
    (hσ₀ : Function.Surjective σ₀)
    (hmin : minimalPrimes (κ ⊗[R] ↥(chartAlgFin R F j)) =
      {RingHom.ker σ₀.toRingHom,
       Ideal.comap (Algebra.TensorProduct.map (AlgHom.id κ κ) (theta : _ →ₐ[R] _)).toRingHom (RingHom.ker σ₀.toRingHom)})
    (hne : RingHom.ker σ₀.toRingHom ≠
      Ideal.comap (Algebra.TensorProduct.map (AlgHom.id κ κ) (theta : _ →ₐ[R] _)).toRingHom (RingHom.ker σ₀.toRingHom))

    (comp₀ : pullback (toBase R F₀ j₀) (Spec.map (CommRingCat.ofHom (algebraMap R κ))) ⟶
      pullback (toBase R F j) (Spec.map (CommRingCat.ofHom (algebraMap R κ))))
    (hcomp₀_over : comp₀ ≫ pullback.snd _ _ = pullback.snd _ _) (hcomp₀_ci : IsClosedImmersion comp₀)
    (hcomp₀_chart : c₀ ≫ comp₀ = Spec.map (CommRingCat.ofHom σ₀.toRingHom) ≫ c)
    (hcomp₀_match : ∀ x, comp₀.base x ∈ Set.range c.base → x ∈ Set.range c₀.base)

    (hdense : Dense (Set.range c.base)) :
    (∀ y : ↥(pullback (toBase R F j) (Spec.map (CommRingCat.ofHom (algebraMap R κ)))),
        y ∈ Set.range comp₀.base ∨ y ∈ Set.range (comp₀ ≫ wκ).base) ∧
      Set.range comp₀.base ≠ Set.range (comp₀ ≫ wκ).base := by
  classical
  haveI hcOI : IsOpenImmersion c := isOpenImmersion_chart R F j κ c hcfst hcsnd
  have hcw := chart_fibreMap R F j κ w hw theta hwchart c hcfst hcsnd wκ hwκfst hwκsnd
  have hφ := thetaκ_toAlgHom R F j κ theta

  obtain ⟨𝔭₀, h𝔭₀⟩ : ∃ I : Ideal (κ ⊗[R] ↥(chartAlgFin R F j)), I = RingHom.ker σ₀.toRingHom := ⟨_, rfl⟩
  obtain ⟨𝔭₁, h𝔭₁⟩ : ∃ I : Ideal (κ ⊗[R] ↥(chartAlgFin R F j)),
      I = Ideal.comap (thetaκ R F j κ theta : (κ ⊗[R] ↥(chartAlgFin R F j)) →ₐ[κ] (κ ⊗[R] ↥(chartAlgFin R F j))).toRingHom 𝔭₀ := ⟨_, rfl⟩
  rw [← hφ, ← h𝔭₀, ← h𝔭₁] at hmin hne
  have hp0 : 𝔭₀ ∈ minimalPrimes _ := by rw [hmin]; exact Set.mem_insert _ _
  have hp1 : 𝔭₁ ∈ minimalPrimes _ := by rw [hmin]; exact Set.mem_insert_of_mem _ (Set.mem_singleton _)
  haveI hp0' : 𝔭₀.IsPrime := hp0.1.1
  haveI hp1' : 𝔭₁.IsPrime := hp1.1.1

  have hA : ∀ x, comp₀.base x ∈ Set.range c.base →
      ∃ z : Spec (CommRingCat.of (κ ⊗[R] ↥(chartAlgFin R F j))),
        𝔭₀ ≤ z.asIdeal ∧ c.base z = comp₀.base x := by
    intro x hx
    obtain ⟨t, rfl⟩ := hcomp₀_match x hx
    refine ⟨(Spec.map (CommRingCat.ofHom σ₀.toRingHom)).base t, ?_, ?_⟩
    · rw [spec_map_base_apply, h𝔭₀, RingHom.ker_eq_comap_bot]
      exact Ideal.comap_mono bot_le
    · rw [← Scheme.Hom.comp_apply, ← hcomp₀_chart, Scheme.Hom.comp_apply]

  have hB : ∀ z : Spec (CommRingCat.of (κ ⊗[R] ↥(chartAlgFin R F j))),
      𝔭₀ ≤ z.asIdeal → c.base z ∈ Set.range comp₀.base := by
    intro z hz
    have hker : RingHom.ker σ₀.toRingHom ≤ z.asIdeal := by rw [← h𝔭₀]; exact hz
    haveI : (Ideal.map σ₀.toRingHom z.asIdeal).IsPrime := Ideal.map_isPrime_of_surjective hσ₀ hker
    let t : Spec (CommRingCat.of (κ ⊗[R] ↥(chartAlgFin R F₀ j₀))) := ⟨Ideal.map σ₀.toRingHom z.asIdeal, inferInstance⟩
    have ht : PrimeSpectrum.comap σ₀.toRingHom t = z := by
      ext1
      change Ideal.comap σ₀.toRingHom (Ideal.map σ₀.toRingHom z.asIdeal) = z.asIdeal
      rw [Ideal.comap_map_of_surjective σ₀.toRingHom hσ₀, sup_eq_left]
      rwa [← RingHom.ker_eq_comap_bot]
    refine ⟨c₀.base t, ?_⟩
    rw [← Scheme.Hom.comp_apply, hcomp₀_chart, Scheme.Hom.comp_apply, spec_map_base_apply, ht]

  have hC : ∀ z : Spec (CommRingCat.of (κ ⊗[R] ↥(chartAlgFin R F j))),
      𝔭₁ ≤ z.asIdeal → c.base z ∈ Set.range (comp₀ ≫ wκ).base := by
    intro z hz
    have hz' : 𝔭₀ ≤ (PrimeSpectrum.comap ((thetaκ R F j κ theta).symm : (κ ⊗[R] ↥(chartAlgFin R F j)) →ₐ[κ] (κ ⊗[R] ↥(chartAlgFin R F j))).toRingHom z).asIdeal := by
      intro a ha
      rw [PrimeSpectrum.comap_asIdeal, Ideal.mem_comap]
      apply hz
      rw [h𝔭₁, Ideal.mem_comap]
      simpa using ha
    obtain ⟨x, hx⟩ := hB _ hz'
    refine ⟨x, ?_⟩
    rw [Scheme.Hom.comp_apply, hx, ← Scheme.Hom.comp_apply, hcw, Scheme.Hom.comp_apply, spec_map_base_apply]
    congr 1
    apply PrimeSpectrum.ext
    rw [PrimeSpectrum.comap_asIdeal, PrimeSpectrum.comap_asIdeal, Ideal.comap_comap]
    have hid : ((thetaκ R F j κ theta).symm : (κ ⊗[R] ↥(chartAlgFin R F j)) →ₐ[κ] (κ ⊗[R] ↥(chartAlgFin R F j))).toRingHom.comp
        ((thetaκ R F j κ theta : (κ ⊗[R] ↥(chartAlgFin R F j)) →ₐ[κ] (κ ⊗[R] ↥(chartAlgFin R F j)))).toRingHom = RingHom.id _ :=
      RingHom.ext fun a => (thetaκ R F j κ theta).symm_apply_apply a
    rw [hid, Ideal.comap_id]

  have hD : Set.range c.base ⊆ Set.range comp₀.base ∪
      Set.range (comp₀ ≫ wκ).base := by
    rintro _ ⟨z, rfl⟩
    obtain ⟨P, hP, hPz⟩ := Ideal.exists_minimalPrimes_le (show (⊥ : Ideal _) ≤ z.asIdeal from bot_le)
    have hP' : P ∈ minimalPrimes _ := hP
    rw [hmin] at hP'
    rcases hP' with rfl | hP1
    · exact Or.inl (hB z hPz)
    · rw [Set.mem_singleton_iff] at hP1; subst hP1
      exact Or.inr (hC z hPz)

  have hcl₀ : IsClosed (Set.range comp₀.base) := comp₀.isClosedEmbedding.isClosed_range
  haveI : IsClosedImmersion (comp₀ ≫ wκ) := by
    haveI : IsIso wκ := by
      have hwκ : wκ = pullback.map _ _ _ _ w.hom (𝟙 _) (𝟙 _) (by rw [hw, Category.comp_id])
          (by rw [Category.comp_id, Category.id_comp]) := by
        apply pullback.hom_ext
        · rw [hwκfst, pullback.lift_fst]
        · rw [hwκsnd, pullback.lift_snd, Category.comp_id]
      rw [hwκ]; infer_instance
    infer_instance
  have hcl₁ : IsClosed (Set.range (comp₀ ≫ wκ).base) :=
    (comp₀ ≫ wκ).isClosedEmbedding.isClosed_range
  refine ⟨?_, ?_⟩
  ·
    intro y
    have : y ∈ Set.range comp₀.base ∪ Set.range (comp₀ ≫ wκ).base := by
      have hsub := closure_minimal hD (hcl₀.union hcl₁)
      rw [hdense.closure_eq] at hsub
      exact hsub (Set.mem_univ y)
    exact this
  ·
    intro heq
    let z₁ : Spec (CommRingCat.of (κ ⊗[R] ↥(chartAlgFin R F j))) := ⟨𝔭₁, hp1'⟩
    have h1 : c.base z₁ ∈ Set.range comp₀.base := by rw [heq]; exact hC z₁ le_rfl
    obtain ⟨x, hx⟩ := h1
    obtain ⟨z, hz0, hzeq⟩ := hA x ⟨z₁, hx.symm⟩
    have hzz : z = z₁ := hcOI.base_open.injective (hzeq.trans hx)
    subst hzz

    exact hne (le_antisymm hz0 (hp1.2 ⟨hp0', bot_le⟩ hz0))
