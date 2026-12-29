module
public import Definitions.Def_HeckeGalois_EichlerShimura
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_exists_sub_C_mem_eisensteinIdeal

set_option autoImplicit false

open ModularCurve

namespace S09A1C

open ModularCurve

theorem exists_sub_C_mem_eisensteinIdeal (N : ℕ) (t : HeckeAlg) :
    ∃ n : ℤ, t - MvPolynomial.C n ∈ eisensteinIdeal N := by
  refine ⟨MvPolynomial.aeval (eisensteinSystem N) t, ?_⟩
  rw [eisensteinIdeal, mem_eigenIdeal_iff, map_sub, MvPolynomial.aeval_C]
  simp

end S09A1C

theorem solution (N : ℕ) (t : HeckeAlg) : ∃ n : ℤ, t - MvPolynomial.C n ∈ eisensteinIdeal N := S09A1C.exists_sub_C_mem_eisensteinIdeal N t
