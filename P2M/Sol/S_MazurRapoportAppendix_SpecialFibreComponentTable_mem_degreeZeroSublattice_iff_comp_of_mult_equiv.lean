module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_MazurRapoportAppendixPicNeronCarriers
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_MazurRapoportAppendix_SpecialFibreComponentTable_mem_degreeZeroSublattice_iff_comp_of_mult_equiv

set_option autoImplicit false

open MazurRapoportAppendix
open scoped BigOperators

theorem solution
    {ι ι' : Type*} [Fintype ι] [Fintype ι']
    (t : SpecialFibreComponentTable ι) (t' : SpecialFibreComponentTable ι') (Φ : ι ≃ ι')
    (hm : ∀ a, t'.mult (Φ a) = t.mult a) (f : ι' → ℤ) :
    f ∈ degreeZeroSublattice t' ↔ (f ∘ Φ) ∈ degreeZeroSublattice t := by
  simp only [mem_degreeZeroSublattice, Function.comp_apply]
  rw [← Φ.sum_comp (fun i' => f i' * (t'.mult i' : ℤ))]
  simp only [hm]
