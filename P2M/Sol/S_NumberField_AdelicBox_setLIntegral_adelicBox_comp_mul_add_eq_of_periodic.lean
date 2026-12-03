import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.CategoryTheory.Bicategory.Product
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Dynamics.Ergodic.Action.Regular
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Definitions.Def_NumberField_AdelicHaar
import Mathlib
import Definitions.Def_AutomorphicForm_HeckeEigensystem
import Definitions.Def_NumberField_AdelicLevel
import Definitions.Def_NumberField_AdelicBox
import Theorems.Thm_NumberField_AdeleRing_distribHaarChar_algebraMap
namespace P2MW.S_NumberField_AdelicBox_setLIntegral_adelicBox_comp_mul_add_eq_of_periodic

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicHaar NumberField.AdelicBox NumberField.AdelicLevel AutomorphicForm
open scoped ENNReal

attribute [local instance] NumberField.AdelicHaar.adeleBorel NumberField.AdelicHaar.borelSpace_adeleBorel

noncomputable section

namespace C7B17

open scoped Pointwise

variable (F : Type) [Field F] [NumberField F]

attribute [local instance] NumberField.AdelicHaar.isAddHaarMeasure_adelicAddHaar

scoped instance instCountableF : Countable F :=
  (Module.finBasis ℚ F).equivFun.toEquiv.injective.countable

scoped instance instCountablePrincipal : Countable ↥(AdeleRing.principalSubgroup (𝓞 F) F) := by
  refine Function.Surjective.countable
    (f := fun k : F => (⟨algebraMap F (AdeleRing (𝓞 F) F) k, k, rfl⟩ : ↥(AdeleRing.principalSubgroup (𝓞 F) F)))
    ?_
  rintro ⟨_, k, rfl⟩
  exact ⟨k, rfl⟩

theorem regular_adelicAddHaar : (adelicAddHaar (𝓞 F) F).Regular := by
  unfold adelicAddHaar Measure.addHaar
  infer_instance

def affineHomeo (c : (AdeleRing (𝓞 F) F)ˣ) (u₀ : AdeleRing (𝓞 F) F) :
    AdeleRing (𝓞 F) F ≃ₜ AdeleRing (𝓞 F) F where
  toEquiv := c.mulLeft.trans (Equiv.addRight u₀)
  continuous_toFun := by
    show Continuous fun u => (c : AdeleRing (𝓞 F) F) * u + u₀
    exact (continuous_const.mul continuous_id).add continuous_const
  continuous_invFun := by
    show Continuous fun v => ((c⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * (v + -u₀)
    exact continuous_const.mul (continuous_id.add continuous_const)

theorem measurePreserving_mul_principal (a : Fˣ) :
    MeasurePreserving (fun u : AdeleRing (𝓞 F) F =>
      ((Units.map (algebraMap F (AdeleRing (𝓞 F) F)).toMonoidHom a : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * u)
      (adelicAddHaar (𝓞 F) F) (adelicAddHaar (𝓞 F) F) := by
  haveI := regular_adelicAddHaar F
  set c : (AdeleRing (𝓞 F) F)ˣ := Units.map (algebraMap F (AdeleRing (𝓞 F) F)).toMonoidHom a with hc
  refine ⟨measurable_const_mul _, Measure.ext fun s hs => ?_⟩
  rw [Measure.map_apply (measurable_const_mul _) hs]
  have hpre : (fun u : AdeleRing (𝓞 F) F => (c : AdeleRing (𝓞 F) F) * u) ⁻¹' s = c⁻¹ • s := by
    ext u
    rw [Set.mem_preimage, Set.mem_smul_set_iff_inv_smul_mem, inv_inv, Units.smul_def, smul_eq_mul]
  rw [hpre, ← distribHaarChar_mul (adelicAddHaar (𝓞 F) F) c⁻¹ s, map_inv, hc,
    NumberField.AdeleRing.distribHaarChar_algebraMap F a, inv_one, ENNReal.coe_one, one_mul]

theorem main (h : AdeleRing (𝓞 F) F → ℝ≥0∞) (hh : Measurable h)
    (hper : ∀ (β : F) (u : AdeleRing (𝓞 F) F), h (algebraMap F (AdeleRing (𝓞 F) F) β + u) = h u)
    (a : Fˣ) (u₀ : AdeleRing (𝓞 F) F) :
    ∫⁻ u in adelicBox F, h (algebraMap F (AdeleRing (𝓞 F) F) a * u + u₀) ∂(adelicAddHaar (𝓞 F) F) =
      ∫⁻ u in adelicBox F, h u ∂(adelicAddHaar (𝓞 F) F) := by
  set μ := adelicAddHaar (𝓞 F) F with hμ
  set c : (AdeleRing (𝓞 F) F)ˣ := Units.map (algebraMap F (AdeleRing (𝓞 F) F)).toMonoidHom a with hc
  set T := affineHomeo F c u₀ with hTdef
  have hTapp : ∀ u, T u = algebraMap F (AdeleRing (𝓞 F) F) a * u + u₀ := fun u => rfl

  have hmp : MeasurePreserving T μ μ := by
    have h1 := measurePreserving_mul_principal F a
    have h2 : MeasurePreserving (fun v : AdeleRing (𝓞 F) F => v + u₀) μ μ := measurePreserving_add_right μ u₀
    exact h2.comp h1
  have hmp' : MeasurePreserving T.toMeasurableEquiv μ μ := hmp
  have hqmp : Measure.QuasiMeasurePreserving T.toEquiv.symm μ μ :=
    (hmp'.symm T.toMeasurableEquiv).quasiMeasurePreserving

  let P := AdeleRing.principalSubgroup (𝓞 F) F
  have hmemc : ∀ g : ↥P, (c : AdeleRing (𝓞 F) F) * (g : AdeleRing (𝓞 F) F) ∈ P := by
    rintro ⟨_, k, rfl⟩
    refine ⟨(a : F) * k, ?_⟩
    rw [map_mul]
    rfl
  have hmemci : ∀ g : ↥P, ((c⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * (g : AdeleRing (𝓞 F) F) ∈ P := by
    rintro ⟨_, k, rfl⟩
    refine ⟨((a⁻¹ : Fˣ) : F) * k, ?_⟩
    rw [map_mul, hc, ← map_inv]
    rfl
  let e : ↥P ≃ ↥P :=
    { toFun := fun g => ⟨((c⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * g, hmemci g⟩
      invFun := fun g => ⟨(c : AdeleRing (𝓞 F) F) * g, hmemc g⟩
      left_inv := fun g => Subtype.ext (by simp)
      right_inv := fun g => Subtype.ext (by simp) }
  have hef : ∀ g : ↥P, Function.Semiconj T.toEquiv (fun u => e g +ᵥ u) (fun u => g +ᵥ u) := by
    intro g u
    show (c : AdeleRing (𝓞 F) F) * (((c⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F) * (g : AdeleRing (𝓞 F) F) + u) + u₀ =
      (g : AdeleRing (𝓞 F) F) + ((c : AdeleRing (𝓞 F) F) * u + u₀)
    rw [mul_add, ← mul_assoc, Units.mul_inv, one_mul, add_assoc]
  have hFD : IsAddFundamentalDomain ↥P (T.toEquiv '' adelicBox F) μ :=
    (isAddFundamentalDomain_adelicBox F μ).image_of_equiv T.toEquiv hqmp e hef
  have hinv : ∀ (g : ↥P) (x : AdeleRing (𝓞 F) F), h (g +ᵥ x) = h x := by
    rintro ⟨_, k, rfl⟩ x
    exact hper k x
  calc ∫⁻ u in adelicBox F, h (algebraMap F (AdeleRing (𝓞 F) F) a * u + u₀) ∂μ
      = ∫⁻ u in adelicBox F, h (T u) ∂μ := by rfl
    _ = ∫⁻ v in T '' adelicBox F, h v ∂μ := hmp.setLIntegral_comp_emb T.measurableEmbedding h (adelicBox F)
    _ = ∫⁻ v in adelicBox F, h v ∂μ := hFD.setLIntegral_eq (isAddFundamentalDomain_adelicBox F μ) h hinv

end C7B17
p2m_reactivate "P2MW.S_NumberField_AdelicBox_setLIntegral_adelicBox_comp_mul_add_eq_of_periodic.C7B17"

end
p2m_reactivate "P2MW.S_NumberField_AdelicBox_setLIntegral_adelicBox_comp_mul_add_eq_of_periodic.C7B17"

theorem solution
    (F : Type) [Field F] [NumberField F]
    (h : AdeleRing (𝓞 F) F → ℝ≥0∞) (hh : Measurable h)
    (hper : ∀ (β : F) (u : AdeleRing (𝓞 F) F), h (algebraMap F (AdeleRing (𝓞 F) F) β + u) = h u)
    (a : Fˣ) (u₀ : AdeleRing (𝓞 F) F) :
    ∫⁻ u in adelicBox F, h (algebraMap F (AdeleRing (𝓞 F) F) a * u + u₀) ∂(adelicAddHaar (𝓞 F) F) =
      ∫⁻ u in adelicBox F, h u ∂(adelicAddHaar (𝓞 F) F) :=
  C7B17.main F h hh hper a u₀
