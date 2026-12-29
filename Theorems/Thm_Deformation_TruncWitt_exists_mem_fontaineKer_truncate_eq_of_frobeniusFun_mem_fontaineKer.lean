module
public import Mathlib
public import Definitions.Def_Dieudonne_DatumAndHonda
public import Definitions.Def_Dieudonne_WittVectorHom
public import Definitions.Def_Dieudonne_WittHomColimit
public import Definitions.Def_Dieudonne_FontaineHodge
public import P2M.Util
public import P2M.Sol.S_Deformation_TruncWitt_exists_mem_fontaineKer_truncate_eq_of_frobeniusFun_mem_fontaineKer
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v w

theorem Deformation.TruncWitt.exists_mem_fontaineKer_truncate_eq_of_frobeniusFun_mem_fontaineKer
    {ℛ : Type u} [CommRing ℛ] (p : ℕ) [Fact p.Prime]
    {A : Type v} [CommRing A] (π : ℛ →+* A) (hπ : Function.Surjective π)
    (hker : RingHom.ker π ≤ Ideal.span {(p : ℛ)})
    {n : ℕ} {u : TruncatedWittVector p n A}
    (hu : Deformation.TruncWitt.frobeniusFun u ∈ Deformation.TruncWitt.fontaineKer p n π) :
    ∃ b : TruncatedWittVector p (n + 1) A,
      b ∈ Deformation.TruncWitt.fontaineKer p (n + 1) π ∧
      TruncatedWittVector.truncate (Nat.le_succ n) b = u := by p2m_exact_reverting @_root_.P2MW.S_Deformation_TruncWitt_exists_mem_fontaineKer_truncate_eq_of_frobeniusFun_mem_fontaineKer.solution
