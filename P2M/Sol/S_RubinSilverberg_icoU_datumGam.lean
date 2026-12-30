module

public import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Definitions.Def_EllipticCurve_RubinSilverbergFamily
public import P2M.Sol.S_RubinSilverberg_icoU_Gam15_slots_p1
public import P2M.Sol.S_RubinSilverberg_icoU_Gam15_slots_p2
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_RubinSilverberg_icoU_datumGam

open RubinSilverberg

set_option maxRecDepth 20000

theorem solution {K : Type*} [Field K] [CharZero K] (α β s u : K)
    (h1 : α * β = -s) (h2 : 2 * α ^ 2 = -5 - s) (h3 : 2 * β ^ 2 = s - 5) (h4 : s ^ 2 = 5) :
    ((-α * u + β) ^ 15 - 171 * (-α * u + β) ^ 10 * (β * u + α) ^ 5 + 247 * (-α * u + β) ^ 5 * (β * u + α) ^ 10 + 57 * (β * u + α) ^ 15) * (-α * u + β) ^ 4
      = s ^ 18 * (β * (57 * u ^ 15 - 247 * u ^ 10 - 171 * u ^ 5 - 1) + α * (u ^ 4 * (u ^ 15 - 171 * u ^ 10 + 247 * u ^ 5 + 57))) := by
  obtain ⟨c0, c1, c2, c3, c4, c5, c6, c7, c8, c9⟩ :=
    RubinSilverberg.icoU_Gam15_slots_p1 α β s h1 h2 h3 h4
  obtain ⟨c10, c11, c12, c13, c14, c15, c16, c17, c18, c19⟩ :=
    RubinSilverberg.icoU_Gam15_slots_p2 α β s h1 h2 h3 h4
  linear_combination (1) * c0 + (u) * c1 + (u^(2:ℕ)) * c2 + (u^(3:ℕ)) * c3 + (u^(4:ℕ)) * c4 + (u^(5:ℕ)) * c5 + (u^(6:ℕ)) * c6 + (u^(7:ℕ)) * c7 + (u^(8:ℕ)) * c8 + (u^(9:ℕ)) * c9 + (u^(10:ℕ)) * c10 + (u^(11:ℕ)) * c11 + (u^(12:ℕ)) * c12 + (u^(13:ℕ)) * c13 + (u^(14:ℕ)) * c14 + (u^(15:ℕ)) * c15 + (u^(16:ℕ)) * c16 + (u^(17:ℕ)) * c17 + (u^(18:ℕ)) * c18 + (u^(19:ℕ)) * c19 + (-((1 : K)*s^(16:ℕ) + (5 : K)*s^(14:ℕ) + (25 : K)*s^(12:ℕ) + (125 : K)*s^(10:ℕ) + (625 : K)*s^(8:ℕ) + (3125 : K)*s^(6:ℕ) + (15625 : K)*s^(4:ℕ) + (78125 : K)*s^(2:ℕ) + (390625 : K)) * (β * (57 * u ^ 15 - 247 * u ^ 10 - 171 * u ^ 5 - 1) + α * (u ^ 4 * (u ^ 15 - 171 * u ^ 10 + 247 * u ^ 5 + 57)))) * h4

end S_RubinSilverberg_icoU_datumGam
end P2MW
end

-- merged from Theorems/Thm_RubinSilverberg_icoU_datumGam.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open RubinSilverberg
theorem RubinSilverberg.icoU_datumGam {K : Type*} [Field K] [CharZero K] (α β s u : K) (h1 : α * β = -s) (h2 : 2 * α ^ 2 = -5 - s) (h3 : 2 * β ^ 2 = s - 5) (h4 : s ^ 2 = 5) : ((-α * u + β) ^ 15 - 171 * (-α * u + β) ^ 10 * (β * u + α) ^ 5 + 247 * (-α * u + β) ^ 5 * (β * u + α) ^ 10 + 57 * (β * u + α) ^ 15) * (-α * u + β) ^ 4 = s ^ 18 * (β * (57 * u ^ 15 - 247 * u ^ 10 - 171 * u ^ 5 - 1) + α * (u ^ 4 * (u ^ 15 - 171 * u ^ 10 + 247 * u ^ 5 + 57))) := by p2m_exact_reverting @_root_.P2MW.S_RubinSilverberg_icoU_datumGam.solution

end
