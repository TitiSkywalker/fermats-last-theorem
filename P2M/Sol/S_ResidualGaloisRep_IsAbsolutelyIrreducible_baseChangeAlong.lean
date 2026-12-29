module
public import Theorems.Thm_ResidualGaloisRep_isAbsolutelyIrreducible_iff_span_eq_top
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ResidualGaloisRep_IsAbsolutelyIrreducible_baseChangeAlong

open Module LinearMap

theorem solution
    {k k' : Type} [Field k] [Field k'] {ρ : ResidualGaloisRep k}
    (hρ : ρ.IsAbsolutelyIrreducible) (φ : k →+* k') :
    (ρ.baseChangeAlong φ).IsAbsolutelyIrreducible := by
  letI : Algebra k k' := φ.toAlgebra
  have hspan := (ResidualGaloisRep.isAbsolutelyIrreducible_iff_span_eq_top ρ).mp hρ
  have h2 := (Representation.span_range_baseChange_eq_top_iff (K := k') ρ.ρ).mpr hspan
  exact (ResidualGaloisRep.isAbsolutelyIrreducible_iff_span_eq_top (ρ.baseChangeAlong φ)).mpr h2
