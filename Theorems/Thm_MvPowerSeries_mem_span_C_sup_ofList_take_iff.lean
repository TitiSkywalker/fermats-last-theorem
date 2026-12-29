module
public import Mathlib.RingTheory.Regular.RegularSequence
public import Mathlib.RingTheory.MvPowerSeries.Basic
public import Mathlib.Data.Finsupp.Order
public import P2M.Util
public import P2M.Sol.S_MvPowerSeries_mem_span_C_sup_ofList_take_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open MvPowerSeries
theorem MvPowerSeries.mem_span_C_sup_ofList_take_iff {R : Type*} [CommRing R] (ϖ : R) (n k : ℕ) (F : MvPowerSeries (Fin n) R) :
    F ∈ Ideal.span {(C ϖ : MvPowerSeries (Fin n) R)} ⊔
        Ideal.ofList ((List.ofFn fun j : Fin n => (X j : MvPowerSeries (Fin n) R)).take k) ↔
      ∀ m : Fin n →₀ ℕ, (∀ j : Fin n, (j : ℕ) < k → m j = 0) → ϖ ∣ coeff m F := by p2m_exact_reverting @_root_.P2MW.S_MvPowerSeries_mem_span_C_sup_ofList_take_iff.solution
