module
public import Mathlib
public import Definitions.Def_GaloisRep_Flat
public import Theorems.Thm_GaloisRep_isDiscreteValuationRing_ratLocalizedAt
public import Theorems.Thm_GaloisRep_natCard_withConv_algHom_eq_finrank_of_finiteFlatHopf
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_GaloisRep_bijective_lift_pi_algHom_of_finiteFlatHopf

set_option autoImplicit false
set_option linter.unusedSectionVars false

noncomputable section
open scoped TensorProduct Pointwise

namespace P2MMultEv

variable (q : ℕ) [Fact q.Prime]
variable (H : Type) [CommRing H] [HopfAlgebra (GaloisRep.ratLocalizedAt q) H]
  [Module.Finite (GaloisRep.ratLocalizedAt q) H] [Module.Flat (GaloisRep.ratLocalizedAt q) H]
  [Coalgebra.IsCocomm (GaloisRep.ratLocalizedAt q) H]

local notation "ℚ̄" => AlgebraicClosure ℚ

abbrev Pts : Type := WithConv (H →ₐ[GaloisRep.ratLocalizedAt q] ℚ̄)

def evPt (φ : Pts q H) : ℚ̄ ⊗[GaloisRep.ratLocalizedAt q] H →ₐ[ℚ̄] ℚ̄ :=
  Algebra.TensorProduct.lift (AlgHom.id ℚ̄ ℚ̄) (WithConv.ofConv φ) (fun _ _ => Commute.all _ _)

theorem evPt_tmul (φ : Pts q H) (t : ℚ̄) (h : H) : evPt q H φ (t ⊗ₜ[GaloisRep.ratLocalizedAt q] h) = t * (WithConv.ofConv φ) h := by
  rw [evPt, Algebra.TensorProduct.lift_tmul]; rfl

def ev : ℚ̄ ⊗[GaloisRep.ratLocalizedAt q] H →ₐ[ℚ̄] (Pts q H → ℚ̄) := Pi.algHom ℚ̄ _ (fun φ => evPt q H φ)

theorem ev_apply (x : ℚ̄ ⊗[GaloisRep.ratLocalizedAt q] H) (φ : Pts q H) : ev q H x φ = evPt q H φ x := rfl

theorem ev_tmul (t : ℚ̄) (h : H) (φ : Pts q H) : ev q H (t ⊗ₜ[GaloisRep.ratLocalizedAt q] h) φ = t * (WithConv.ofConv φ) h := by
  rw [ev_apply, evPt_tmul]

scoped instance : IsDiscreteValuationRing (GaloisRep.ratLocalizedAt q) := GaloisRep.isDiscreteValuationRing_ratLocalizedAt q Fact.out

scoped instance instFreeH : Module.Free (GaloisRep.ratLocalizedAt q) H := Module.free_of_flat_of_isLocalRing

theorem finite_pts : Finite (Pts q H) := by
  apply Nat.finite_of_card_ne_zero
  rw [GaloisRep.natCard_withConv_algHom_eq_finrank_of_finiteFlatHopf q H]
  haveI : Nontrivial H := by

    have h := Bialgebra.counit_one (R := GaloisRep.ratLocalizedAt q) (A := H)
    refine ⟨⟨1, 0, fun h10 => ?_⟩⟩
    have : (Coalgebra.counit (R := GaloisRep.ratLocalizedAt q) (A := H)) 1 = (Coalgebra.counit (R := GaloisRep.ratLocalizedAt q) (A := H)) 0 := by rw [h10]
    rw [h, map_zero] at this
    exact one_ne_zero this
  exact Module.finrank_pos.ne'

theorem linearIndependent_pts :
    LinearIndependent ℚ̄ (fun φ : Pts q H => ((WithConv.ofConv φ : H →ₐ[GaloisRep.ratLocalizedAt q] ℚ̄) : H → ℚ̄)) := by
  let χ : Pts q H → (H →* ℚ̄) := fun φ => (WithConv.ofConv φ : H →ₐ[GaloisRep.ratLocalizedAt q] ℚ̄).toMonoidHom
  have hχ : Function.Injective χ := by
    intro φ ψ h
    have : WithConv.ofConv φ = WithConv.ofConv ψ := AlgHom.ext fun x => by
      have := congrArg (fun f : H →* ℚ̄ => f x) h
      exact this
    calc φ = WithConv.toConv (WithConv.ofConv φ) := rfl
      _ = WithConv.toConv (WithConv.ofConv ψ) := by rw [this]
      _ = ψ := rfl
  exact (linearIndependent_monoidHom H ℚ̄).comp χ hχ

theorem ev_surjective : Function.Surjective (ev q H) := by
  classical
  haveI := finite_pts q H
  haveI : Fintype (Pts q H) := Fintype.ofFinite _

  suffices h : LinearMap.range (ev q H).toLinearMap = ⊤ from
    LinearMap.range_eq_top.mp h
  by_contra hne
  obtain ⟨f, hf0, hfr⟩ := Submodule.exists_dual_map_eq_bot_of_lt_top (lt_top_iff_ne_top.mpr hne) inferInstance

  have hker : ∀ x, f (ev q H x) = 0 := by
    intro x
    have : f (ev q H x) ∈ Submodule.map f (LinearMap.range (ev q H).toLinearMap) :=
      Submodule.mem_map_of_mem ⟨x, rfl⟩
    rw [hfr] at this
    exact (Submodule.mem_bot ℚ̄).mp this

  set w : Pts q H → ℚ̄ := fun φ => f (Pi.single φ 1) with hw
  have hexp : ∀ c : Pts q H → ℚ̄, f c = ∑ φ, c φ * w φ := by
    intro c
    conv_lhs => rw [← Finset.univ_sum_single c]
    rw [map_sum]
    refine Finset.sum_congr rfl fun φ _ => ?_
    have : (Pi.single φ (c φ) : Pts q H → ℚ̄) = c φ • (Pi.single φ (1 : ℚ̄) : Pts q H → ℚ̄) := by
      ext ψ; simp [Pi.single_apply]
    rw [this, map_smul, smul_eq_mul]

  have hrel : ∑ φ, w φ • ((WithConv.ofConv φ : H →ₐ[GaloisRep.ratLocalizedAt q] ℚ̄) : H → ℚ̄) = 0 := by
    funext h
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply]
    have := hker ((1 : ℚ̄) ⊗ₜ[GaloisRep.ratLocalizedAt q] h)
    rw [hexp] at this
    rw [← this]
    refine Finset.sum_congr rfl fun φ _ => ?_
    rw [ev_tmul, one_mul, mul_comm]
  have hw0 : ∀ φ, w φ = 0 := Fintype.linearIndependent_iff.mp (linearIndependent_pts q H) w hrel
  apply hf0
  apply LinearMap.ext
  intro c
  rw [hexp c, LinearMap.zero_apply]
  exact Finset.sum_eq_zero fun φ _ => by rw [hw0 φ, mul_zero]

theorem finrank_baseChange_eq :
    Module.finrank ℚ̄ (ℚ̄ ⊗[GaloisRep.ratLocalizedAt q] H) = Module.finrank (GaloisRep.ratLocalizedAt q) H :=
  Module.finrank_baseChange

theorem ev_bijective : Function.Bijective (ev q H) := by
  classical
  haveI := finite_pts q H
  haveI : Fintype (Pts q H) := Fintype.ofFinite _
  refine ⟨?_, ev_surjective q H⟩

  have hdim : Module.finrank ℚ̄ (ℚ̄ ⊗[GaloisRep.ratLocalizedAt q] H) = Module.finrank ℚ̄ (Pts q H → ℚ̄) := by
    rw [finrank_baseChange_eq, Module.finrank_fintype_fun_eq_card, ← Nat.card_eq_fintype_card,
      GaloisRep.natCard_withConv_algHom_eq_finrank_of_finiteFlatHopf q H]
  have := (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim (f := (ev q H).toLinearMap)).mpr
    (ev_surjective q H)
  exact this

def resR (σ : ℚ̄ ≃ₐ[ℚ] ℚ̄) : ℚ̄ →ₐ[GaloisRep.ratLocalizedAt q] ℚ̄ := (σ : ℚ̄ →ₐ[ℚ] ℚ̄).restrictScalars _

@[scoped simp] theorem resR_apply (σ : ℚ̄ ≃ₐ[ℚ] ℚ̄) (t : ℚ̄) : resR q σ t = σ t := rfl

def galPt (σ : ℚ̄ ≃ₐ[ℚ] ℚ̄) (φ : Pts q H) : Pts q H := WithConv.toConv ((resR q σ).comp (WithConv.ofConv φ))

@[scoped simp] theorem ofConv_galPt_apply (σ : ℚ̄ ≃ₐ[ℚ] ℚ̄) (φ : Pts q H) (h : H) :
    (WithConv.ofConv (galPt q H σ φ)) h = σ ((WithConv.ofConv φ) h) := rfl

theorem galPt_mul (σ τ : ℚ̄ ≃ₐ[ℚ] ℚ̄) (φ : Pts q H) : galPt q H (σ * τ) φ = galPt q H σ (galPt q H τ φ) := rfl

theorem galPt_one (φ : Pts q H) : galPt q H 1 φ = φ := rfl

scoped instance instMulActionPts : MulAction (ℚ̄ ≃ₐ[ℚ] ℚ̄) (Pts q H) where
  smul := galPt q H
  one_smul := galPt_one q H
  mul_smul := galPt_mul q H

theorem isAlgebraic_qbar : Algebra.IsAlgebraic ℚ (AlgebraicClosure ℚ) := by
  convert AlgebraicClosure.isAlgebraic ℚ
  rfl
  rfl

theorem isAlgClosure_qbar : IsAlgClosure ℚ (AlgebraicClosure ℚ) :=
  (isAlgClosure_iff ℚ (AlgebraicClosure ℚ)).mpr ⟨inferInstance, isAlgebraic_qbar⟩

scoped instance normal_qbar : Normal ℚ ℚ̄ := @IsAlgClosure.normal ℚ ℚ̄ _ _ _ (isAlgClosure_qbar)

end P2MMultEv
p2m_reactivate "P2MW.S_GaloisRep_bijective_lift_pi_algHom_of_finiteFlatHopf.P2MMultEv"
end
p2m_reactivate "P2MW.S_GaloisRep_bijective_lift_pi_algHom_of_finiteFlatHopf.P2MMultEv"

open scoped TensorProduct

set_option maxHeartbeats 3200000 in

theorem solution
    (q : ℕ) [Fact q.Prime]
    (H : Type) [CommRing H] [HopfAlgebra (GaloisRep.ratLocalizedAt q) H]
    [Module.Finite (GaloisRep.ratLocalizedAt q) H] [Module.Flat (GaloisRep.ratLocalizedAt q) H]
    [Coalgebra.IsCocomm (GaloisRep.ratLocalizedAt q) H] :
    Function.Bijective
      (Algebra.TensorProduct.lift
        (Algebra.ofId (AlgebraicClosure ℚ) (WithConv (H →ₐ[GaloisRep.ratLocalizedAt q] AlgebraicClosure ℚ) → AlgebraicClosure ℚ))
        (Pi.algHom (GaloisRep.ratLocalizedAt q) _
          fun ν : WithConv (H →ₐ[GaloisRep.ratLocalizedAt q] AlgebraicClosure ℚ) => (WithConv.ofConv ν : H →ₐ[GaloisRep.ratLocalizedAt q] AlgebraicClosure ℚ))
        (fun _ _ => Commute.all _ _) :
        AlgebraicClosure ℚ ⊗[GaloisRep.ratLocalizedAt q] H →ₐ[AlgebraicClosure ℚ] (WithConv (H →ₐ[GaloisRep.ratLocalizedAt q] AlgebraicClosure ℚ) → AlgebraicClosure ℚ)) := by

  have h : ⇑(Algebra.TensorProduct.lift
        (Algebra.ofId (AlgebraicClosure ℚ) (WithConv (H →ₐ[GaloisRep.ratLocalizedAt q] AlgebraicClosure ℚ) → AlgebraicClosure ℚ))
        (Pi.algHom (GaloisRep.ratLocalizedAt q) _
          fun ν : WithConv (H →ₐ[GaloisRep.ratLocalizedAt q] AlgebraicClosure ℚ) => (WithConv.ofConv ν : H →ₐ[GaloisRep.ratLocalizedAt q] AlgebraicClosure ℚ))
        (fun _ _ => Commute.all _ _) :
        AlgebraicClosure ℚ ⊗[GaloisRep.ratLocalizedAt q] H →ₐ[AlgebraicClosure ℚ] (WithConv (H →ₐ[GaloisRep.ratLocalizedAt q] AlgebraicClosure ℚ) → AlgebraicClosure ℚ)) = ⇑(P2MMultEv.ev q H) := by
    funext x; funext φ
    induction x using TensorProduct.induction_on with
    | zero => simp only [map_zero, Pi.zero_apply]
    | tmul t hh =>
        rw [P2MMultEv.ev_tmul, Algebra.TensorProduct.lift_tmul, Pi.mul_apply, Pi.algHom_apply, Algebra.ofId_apply,
          Pi.algebraMap_apply, Algebra.algebraMap_self, RingHom.id_apply]
    | add x y hx hy => simp only [map_add, Pi.add_apply, hx, hy]
  rw [h]
  exact P2MMultEv.ev_bijective q H
