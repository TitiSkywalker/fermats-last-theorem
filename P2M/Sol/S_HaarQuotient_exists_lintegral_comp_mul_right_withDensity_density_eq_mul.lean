module
public import Definitions.Def_HaarQuotient
public import Mathlib.MeasureTheory.Measure.Haar.Unique
public import Mathlib.MeasureTheory.Integral.Prod
public import Theorems.Thm_HaarQuotient_map_mk_withDensity_eq_smul_measure
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_HaarQuotient_exists_lintegral_comp_mul_right_withDensity_density_eq_mul

set_option autoImplicit false

open MeasureTheory
open scoped NNReal ENNReal Pointwise

noncomputable section

namespace KcHaarQuotientTools

variable {G : Type*} [Group G]

theorem apply_out_mk {H : Subgroup G} {α : Type*} {Φ : G → α}
    (hinv : ∀ (x : H) (g : G), Φ ((x : G) * g) = Φ g) (g : G) :
    Φ (Quotient.mk'' g : MulAction.orbitRel.Quotient H G).out = Φ g := by
  have h : (MulAction.orbitRel H G) (Quotient.mk'' g : MulAction.orbitRel.Quotient H G).out g :=
    Quotient.exact (Quotient.out_eq _)
  obtain ⟨x, hx⟩ := MulAction.orbitRel_apply.1 h
  rw [← hx]
  exact hinv x g

theorem measurable_comp_out [MeasurableSpace G] {H : Subgroup G} {α : Type*}
    [MeasurableSpace α] {Φ : G → α} (hΦ : Measurable Φ) (hinv : ∀ (x : H) (g : G), Φ ((x : G) * g) = Φ g) :
    Measurable fun q : MulAction.orbitRel.Quotient H G => Φ q.out := by
  refine measurable_from_quotient.2 ?_
  have : (fun q : MulAction.orbitRel.Quotient H G => Φ q.out) ∘ Quotient.mk'' = Φ :=
    funext fun g => apply_out_mk hinv g
  rw [this]
  exact hΦ

theorem measurable_weight [TopologicalSpace G] [MeasurableSpace G] [BorelSpace G]
    (H : Subgroup G) (μH : Measure H) : Measurable (HaarQuotient.weight H μH) := by
  unfold HaarQuotient.weight
  split_ifs with h
  · refine Measurable.ennreal_tsum fun n => ?_
    exact measurable_const.mul ((measurable_const.indicator isOpen_interior.measurableSet))
  · exact measurable_const

theorem measurable_density [TopologicalSpace G] [IsTopologicalGroup G]
    [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G]
    (H : Subgroup G) (μH : Measure H) [SFinite μH] : Measurable (HaarQuotient.density H μH) := by
  have hw := measurable_weight H μH
  have h2 : Measurable fun z : G × H => HaarQuotient.weight H μH ((z.2 : G) * z.1) :=
    hw.comp ((continuous_subtype_val.comp continuous_snd).mul continuous_fst).measurable
  unfold HaarQuotient.density
  exact hw.div h2.lintegral_prod_right'

theorem lintegral_withDensity_eq_of_admissible [TopologicalSpace G] [IsTopologicalGroup G]
    [LocallyCompactSpace G] [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G]
    (μ : Measure G) [μ.IsMulLeftInvariant] [SFinite μ]
    (H : Subgroup G) (hH : IsClosed (H : Set G))
    (μH : Measure H) [μH.IsHaarMeasure] [μH.IsMulRightInvariant]
    (ρ : G → ℝ≥0∞) (hρ : Measurable ρ) (hρc : ∀ g : G, ∫⁻ x : H, ρ ((x : G) * g) ∂μH = 1)
    (Φ : G → ℝ≥0∞) (hΦ : Measurable Φ) (hinv : ∀ (x : H) (g : G), Φ ((x : G) * g) = Φ g) :
    ∫⁻ g, Φ g ∂(μ.withDensity (HaarQuotient.density H μH)) = ∫⁻ g, Φ g ∂(μ.withDensity ρ) := by
  have hmk : Measure.map (Quotient.mk'' : G → MulAction.orbitRel.Quotient H G) (μ.withDensity ρ) =
      Measure.map (Quotient.mk'' : G → MulAction.orbitRel.Quotient H G)
        (μ.withDensity (HaarQuotient.density H μH)) := by
    rw [HaarQuotient.map_mk_withDensity_eq_smul_measure μ H hH μH ρ hρ 1 hρc, one_smul]
    rfl
  set Ψ : MulAction.orbitRel.Quotient H G → ℝ≥0∞ := fun q => Φ q.out with hΨ
  have hΨm : Measurable Ψ := measurable_comp_out hΦ hinv
  have hΦΨ : Φ = fun g => Ψ (Quotient.mk'' g) := funext fun g => (apply_out_mk hinv g).symm
  rw [hΦΨ]
  change ∫⁻ g, Ψ (Quotient.mk'' g) ∂_ = ∫⁻ g, Ψ (Quotient.mk'' g) ∂_
  rw [← lintegral_map hΨm measurable_quotient_mk'', ← lintegral_map hΨm measurable_quotient_mk'', hmk]

section Translate

variable [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G] [SecondCountableTopology G]
  [MeasurableSpace G] [BorelSpace G]

theorem exists_lintegral_comp_mul_right_eq
    (μ : Measure G) [μ.IsHaarMeasure]
    (H : Subgroup G) (hH : IsClosed (H : Set G))
    (μH : Measure H) [μH.IsHaarMeasure] [μH.IsMulRightInvariant] (x : G) :
    ∃ c : ℝ≥0, c ≠ 0 ∧ ∀ (Φ : G → ℝ≥0∞), Measurable Φ → (∀ (h : H) (g : G), Φ ((h : G) * g) = Φ g) →
      ∫⁻ g, Φ (g * x) ∂(μ.withDensity (HaarQuotient.density H μH)) =
        c * ∫⁻ g, Φ g ∂(μ.withDensity (HaarQuotient.density H μH)) := by
  haveI : SigmaCompactSpace G := sigmaCompactSpace_of_locallyCompact_secondCountable
  haveI : LocallyCompactSpace H := hH.isClosedEmbedding_subtypeVal.locallyCompactSpace
  haveI : SecondCountableTopology H := TopologicalSpace.Subtype.secondCountableTopology _
  haveI : SigmaCompactSpace H := sigmaCompactSpace_of_locallyCompact_secondCountable
  haveI : SigmaFinite μH := Measure.IsHaarMeasure.sigmaFinite μH
  haveI : SFinite μH := instSFiniteOfSigmaFinite
  haveI : SigmaFinite μ := Measure.IsHaarMeasure.sigmaFinite μ
  haveI : SFinite μ := instSFiniteOfSigmaFinite
  set D := HaarQuotient.density H μH with hDdef
  have hD : Measurable D := measurable_density H μH

  let μx : Measure G := Measure.map (fun g : G => g * x) μ
  haveI : μx.IsHaarMeasure := Measure.isHaarMeasure_map_mul_right (μ := μ) x
  let c : ℝ≥0 := Measure.haarScalarFactor μx μ
  have hc : μx = c • μ := Measure.isMulLeftInvariant_eq_smul μx μ
  have hcpos : 0 < c := Measure.haarScalarFactor_pos_of_isHaarMeasure μx μ
  refine ⟨c, hcpos.ne', fun Φ hΦ hinv => ?_⟩

  let ρ : G → ℝ≥0∞ := fun g => D (g * x⁻¹)
  have hρ : Measurable ρ := hD.comp (measurable_mul_const _)
  have hρc : ∀ g : G, ∫⁻ h : H, ρ ((h : G) * g) ∂μH = 1 := by
    intro g
    show ∫⁻ h : H, D ((h : G) * g * x⁻¹) ∂μH = 1
    simp_rw [mul_assoc]
    exact HaarQuotient.lintegral_density_mul_eq_one H hH μH (g * x⁻¹)

  have hΦx : Measurable fun g : G => Φ (g * x) := hΦ.comp (measurable_mul_const x)
  have h1 : ∫⁻ g, Φ (g * x) ∂(μ.withDensity D) = ∫⁻ g, (fun g' => ρ g' * Φ g') (g * x) ∂μ := by
    rw [lintegral_withDensity_eq_lintegral_mul μ hD hΦx]
    refine lintegral_congr fun g => ?_
    show D g * Φ (g * x) = D (g * x * x⁻¹) * Φ (g * x)
    rw [mul_inv_cancel_right]
  have h2 : ∫⁻ g, (fun g' => ρ g' * Φ g') (g * x) ∂μ = ∫⁻ g, ρ g * Φ g ∂μx :=
    (lintegral_map (hρ.mul hΦ) (measurable_mul_const x)).symm
  have h3 : ∫⁻ g, ρ g * Φ g ∂μx = c * ∫⁻ g, ρ g * Φ g ∂μ := by
    rw [hc, lintegral_smul_measure]
    rfl
  have h4 : ∫⁻ g, ρ g * Φ g ∂μ = ∫⁻ g, Φ g ∂(μ.withDensity ρ) := by
    rw [lintegral_withDensity_eq_lintegral_mul μ hρ hΦ]
    rfl
  rw [h1, h2, h3, h4, ← lintegral_withDensity_eq_of_admissible μ H hH μH ρ hρ hρc Φ hΦ hinv]

end Translate

section CompactOpen

variable [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G] [SecondCountableTopology G]
  [MeasurableSpace G] [BorelSpace G]

end CompactOpen

end KcHaarQuotientTools

end

open KcHaarQuotientTools MeasureTheory in
open scoped NNReal ENNReal Pointwise in

theorem solution
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G]
    [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G]
    (μ : Measure G) [μ.IsHaarMeasure]
    (H : Subgroup G) (hH : IsClosed (H : Set G))
    (μH : Measure H) [μH.IsHaarMeasure] [μH.IsMulRightInvariant] (x : G) :
    ∃ c : ℝ≥0, c ≠ 0 ∧ ∀ (Φ : G → ℝ≥0∞), Measurable Φ → (∀ (h : H) (g : G), Φ ((h : G) * g) = Φ g) →
      ∫⁻ g, Φ (g * x) ∂(μ.withDensity (HaarQuotient.density H μH)) =
        c * ∫⁻ g, Φ g ∂(μ.withDensity (HaarQuotient.density H μH)) :=
  KcHaarQuotientTools.exists_lintegral_comp_mul_right_eq μ H hH μH x
