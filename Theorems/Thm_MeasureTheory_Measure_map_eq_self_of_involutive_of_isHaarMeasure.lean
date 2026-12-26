module
public import Mathlib.MeasureTheory.Measure.Haar.Basic
public import P2M.Util
public import P2M.Sol.S_MeasureTheory_Measure_map_eq_self_of_involutive_of_isHaarMeasure
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open MeasureTheory

theorem MeasureTheory.Measure.map_eq_self_of_involutive_of_isHaarMeasure
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G]
    [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G]
    (μ : Measure G) [μ.IsHaarMeasure]
    (θ : G ≃* G) (hθ : Continuous θ) (hθinv : ∀ g : G, θ (θ g) = g) :
    Measure.map θ μ = μ := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_Measure_map_eq_self_of_involutive_of_isHaarMeasure.solution
