import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneFunctor
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.ModelTheory.Basic
import Mathlib.Order.Category.PartOrdEmb
import P2M.Util
namespace P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq

set_option autoImplicit false

noncomputable section

open scoped TensorProduct
p2m_open "LT.LatticeTree CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega"
open Matrix

namespace CerednikDrinfeld
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "transportEquiv transportEquiv_tmul coe_ofEq_apply DeligneDatum.line_transport coe_latticeMapEquiv_apply actBaseChange_tmul latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum DeligneDatum.ext' DeligneDatum.IsPullback lineBaseChange DeligneDatum.IsBaseChange OmegaNrObj frobTwist OmegaNr.IsTwistedAct"
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

section T0

variable {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]

theorem smul_coe_mem_of_dvd {π π₂ : 𝒪} (hd : π ∣ π₂) {M' M : FullLattice 𝒪 K}
    (hπ : ∀ v : ↥M.1, (algebraMap 𝒪 K π) • (v : Fin 2 → K) ∈ M'.1) (v : ↥M.1) :
    (algebraMap 𝒪 K π₂) • (v : Fin 2 → K) ∈ M'.1 := by
  obtain ⟨a, rfl⟩ := hd
  have := hπ (a • v)
  rwa [Submodule.coe_smul, ← algebraMap_smul K a (v : Fin 2 → K), ← mul_smul, ← map_mul] at this

theorem exists_eq_smul_coe_of_dvd {π π₂ : 𝒪} (hd : π₂ ∣ π) {M' M : FullLattice 𝒪 K} (v' : ↥M'.1)
    (h : ∃ w : ↥M.1, (v' : Fin 2 → K) = (algebraMap 𝒪 K π) • (w : Fin 2 → K)) :
    ∃ w : ↥M.1, (v' : Fin 2 → K) = (algebraMap 𝒪 K π₂) • (w : Fin 2 → K) := by
  obtain ⟨a, rfl⟩ := hd
  obtain ⟨w, hw⟩ := h
  refine ⟨a • w, ?_⟩
  rw [hw, Submodule.coe_smul, ← algebraMap_smul K a (w : Fin 2 → K), ← mul_smul, ← map_mul]

namespace DeligneDatum p2m_export "CerednikDrinfeld.FormalOmega.DeligneDatum" "line_transport map ext' IsPullback IsBaseChange homothety mono invertible line nondeg" end DeligneDatum
namespace DeligneDatum
p2m_open_scoped "CerednikDrinfeld.FormalOmega.DeligneDatum" in

private theorem _root_.CerednikDrinfeld.FormalOmega.DeligneDatum.nondeg_of_dvd_of_dvd {π π₂ : 𝒪} (h₁ : π ∣ π₂) (h₂ : π₂ ∣ π)
    {B : Type} [CommRing B] [Algebra 𝒪 B] (d : DeligneDatum (K := K) π B) (𝔭 : Ideal B) (h𝔭 : 𝔭.IsPrime) :
    ∃ (M' M : FullLattice 𝒪 K) (_ : M'.1 ≤ M.1),
      (∀ v : ↥M.1, (algebraMap 𝒪 K π₂) • (v : Fin 2 → K) ∈ M'.1) ∧
      (∀ v : ↥M.1, (v : Fin 2 → K) ∉ M'.1 →
        (1 : B) ⊗ₜ[𝒪] v ∉ d.line M ⊔ (𝔭 • ⊤ : Submodule B (latticeBaseChange 𝒪 K B M))) ∧
      (∀ v' : ↥M'.1, (¬ ∃ w : ↥M.1, (v' : Fin 2 → K) = (algebraMap 𝒪 K π₂) • (w : Fin 2 → K)) →
        (1 : B) ⊗ₜ[𝒪] v' ∉ d.line M' ⊔ (𝔭 • ⊤ : Submodule B (latticeBaseChange 𝒪 K B M'))) := by
  obtain ⟨M', M, hle, hπM, hout, hprim⟩ := d.nondeg 𝔭 h𝔭
  refine ⟨M', M, hle, smul_coe_mem_of_dvd h₁ hπM, hout, fun v' hv' => hprim v' fun hex => hv' ?_⟩
  exact exists_eq_smul_coe_of_dvd h₂ v' hex

end DeligneDatum
p2m_export "CerednikDrinfeld.FormalOmega" "DeligneDatum.nondeg_of_dvd_of_dvd"
p2m_open_scoped "CerednikDrinfeld.FormalOmega.DeligneDatum" in

def DeligneDatum.changeUniformiser {π π₂ : 𝒪} (h₁ : π ∣ π₂) (h₂ : π₂ ∣ π)
    {B : Type} [CommRing B] [Algebra 𝒪 B] (d : DeligneDatum (K := K) π B) : DeligneDatum (K := K) π₂ B where
  line := d.line
  invertible := d.invertible
  mono := d.mono
  homothety := d.homothety
  nondeg := d.nondeg_of_dvd_of_dvd h₁ h₂

theorem dvd_of_span_singleton_eq {π π₂ : 𝒪} (h : Ideal.span {π} = Ideal.span {π₂}) : π ∣ π₂ := by
  rw [← Ideal.mem_span_singleton, h]; exact Ideal.mem_span_singleton_self π₂

p2m_open_scoped "CerednikDrinfeld.FormalOmega.DeligneDatum" in

def DeligneDatum.congrOfSpanEq {π π₂ : 𝒪} (h : Ideal.span {π} = Ideal.span {π₂})
    (B : Type) [CommRing B] [Algebra 𝒪 B] :
    DeligneDatum (K := K) π B ≃ DeligneDatum (K := K) π₂ B where
  toFun := DeligneDatum.changeUniformiser (dvd_of_span_singleton_eq h) (dvd_of_span_singleton_eq h.symm)
  invFun := DeligneDatum.changeUniformiser (dvd_of_span_singleton_eq h.symm) (dvd_of_span_singleton_eq h)
  left_inv d := DeligneDatum.ext' rfl
  right_inv d := DeligneDatum.ext' rfl

p2m_open_scoped "CerednikDrinfeld.FormalOmega.DeligneDatum" in
@[scoped simp] theorem DeligneDatum.congrOfSpanEq_line {π π₂ : 𝒪}
    (h : Ideal.span {π} = Ideal.span {π₂}) (B : Type) [CommRing B] [Algebra 𝒪 B] (d : DeligneDatum (K := K) π B) :
    (DeligneDatum.congrOfSpanEq (K := K) h B d).line = d.line := rfl

p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.DeligneDatum"
end T0
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.DeligneDatum"

structure FrameIso (𝒪 : Type) [CommRing 𝒪] (K : Type) [Field K] [Algebra 𝒪 K]
    (𝒪' : Type) [CommRing 𝒪'] (K' : Type) [Field K'] [Algebra 𝒪' K'] : Type where
  base : 𝒪 ≃+* 𝒪'
  field : K ≃+* K'
  commutes : ∀ x : 𝒪, field (algebraMap 𝒪 K x) = algebraMap 𝒪' K' (base x)

namespace FrameIso

variable {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
variable {𝒪' : Type} [CommRing 𝒪'] {K' : Type} [Field K'] [Algebra 𝒪' K']

def symm (E : FrameIso 𝒪 K 𝒪' K') : FrameIso 𝒪' K' 𝒪 K where
  base := E.base.symm
  field := E.field.symm
  commutes x := by
    apply E.field.injective
    rw [RingEquiv.apply_symm_apply, E.commutes, RingEquiv.apply_symm_apply]

@[scoped simp] theorem symm_base (E : FrameIso 𝒪 K 𝒪' K') : E.symm.base = E.base.symm := rfl
@[scoped simp] theorem symm_field (E : FrameIso 𝒪 K 𝒪' K') : E.symm.field = E.field.symm := rfl

def vec (E : FrameIso 𝒪 K 𝒪' K') (v : Fin 2 → K) : Fin 2 → K' := fun i => E.field (v i)

@[scoped simp] theorem vec_apply (E : FrameIso 𝒪 K 𝒪' K') (v : Fin 2 → K) (i : Fin 2) : E.vec v i = E.field (v i) := rfl

theorem vec_add (E : FrameIso 𝒪 K 𝒪' K') (v w : Fin 2 → K) : E.vec (v + w) = E.vec v + E.vec w := by
  ext i; simp

@[scoped simp] theorem vec_zero (E : FrameIso 𝒪 K 𝒪' K') : E.vec 0 = 0 := by ext i; simp

theorem vec_smul (E : FrameIso 𝒪 K 𝒪' K') (r : 𝒪) (v : Fin 2 → K) : E.vec (r • v) = E.base r • E.vec v := by
  ext i; simp [Algebra.smul_def, E.commutes]

theorem vec_smulK (E : FrameIso 𝒪 K 𝒪' K') (c : K) (v : Fin 2 → K) : E.vec (c • v) = E.field c • E.vec v := by
  ext i; simp

@[scoped simp] theorem symm_vec_vec (E : FrameIso 𝒪 K 𝒪' K') (v : Fin 2 → K) : E.symm.vec (E.vec v) = v := by
  ext i; simp [vec, symm]

@[scoped simp] theorem vec_symm_vec (E : FrameIso 𝒪 K 𝒪' K') (w : Fin 2 → K') : E.vec (E.symm.vec w) = w := by
  ext i; simp [vec, symm]

def latticeSub (E : FrameIso 𝒪 K 𝒪' K') (L : Submodule 𝒪 (Fin 2 → K)) : Submodule 𝒪' (Fin 2 → K') where
  carrier := E.vec '' (L : Set (Fin 2 → K))
  zero_mem' := ⟨0, L.zero_mem, E.vec_zero⟩
  add_mem' := by
    rintro _ _ ⟨v, hv, rfl⟩ ⟨w, hw, rfl⟩
    exact ⟨v + w, L.add_mem hv hw, E.vec_add v w⟩
  smul_mem' := by
    rintro c _ ⟨v, hv, rfl⟩
    refine ⟨E.base.symm c • v, L.smul_mem _ hv, ?_⟩
    rw [E.vec_smul, RingEquiv.apply_symm_apply]

theorem vec_mem_latticeSub (E : FrameIso 𝒪 K 𝒪' K') {L : Submodule 𝒪 (Fin 2 → K)} {v : Fin 2 → K} (hv : v ∈ L) :
    E.vec v ∈ E.latticeSub L := ⟨v, hv, rfl⟩

theorem vec_mem_latticeSub_iff (E : FrameIso 𝒪 K 𝒪' K') {L : Submodule 𝒪 (Fin 2 → K)} {v : Fin 2 → K} :
    E.vec v ∈ E.latticeSub L ↔ v ∈ L := by
  refine ⟨?_, E.vec_mem_latticeSub⟩
  rintro ⟨w, hw, hwv⟩
  have : w = v := by simpa using congrArg E.symm.vec hwv
  exact this ▸ hw

@[scoped simp] theorem latticeSub_symm_latticeSub (E : FrameIso 𝒪 K 𝒪' K') (L : Submodule 𝒪 (Fin 2 → K)) :
    E.symm.latticeSub (E.latticeSub L) = L := by
  ext v
  constructor
  · rintro ⟨w, ⟨u, hu, rfl⟩, rfl⟩
    simpa using hu
  · intro hv
    exact ⟨E.vec v, ⟨v, hv, rfl⟩, E.symm_vec_vec v⟩

@[scoped simp] theorem symm_latticeSub_latticeSub (E : FrameIso 𝒪 K 𝒪' K') (L : Submodule 𝒪' (Fin 2 → K')) :
    E.latticeSub (E.symm.latticeSub L) = L := by
  ext w
  constructor
  · rintro ⟨v, ⟨u, hu, rfl⟩, rfl⟩
    simpa using hu
  · intro hw
    exact ⟨E.symm.vec w, ⟨w, hw, rfl⟩, E.vec_symm_vec w⟩

theorem isFullLattice_latticeSub (E : FrameIso 𝒪 K 𝒪' K') {L : Submodule 𝒪 (Fin 2 → K)} (hL : IsFullLattice L) :
    IsFullLattice (E.latticeSub L) := by
  classical
  constructor
  · obtain ⟨s, hs⟩ := hL.1
    refine ⟨s.image E.vec, le_antisymm ?_ ?_⟩
    · rw [Submodule.span_le]
      rintro _ hw
      obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hw)
      exact E.vec_mem_latticeSub (hs ▸ Submodule.subset_span hv)
    · rintro _ ⟨v, hv, rfl⟩
      rw [← hs] at hv
      induction hv using Submodule.span_induction with
      | mem u hu => exact Submodule.subset_span (Finset.mem_coe.mpr (Finset.mem_image.mpr ⟨u, hu, rfl⟩))
      | zero => simp
      | add u w _ _ hu hw => rw [E.vec_add]; exact Submodule.add_mem _ hu hw
      | smul r u _ hu => rw [E.vec_smul]; exact Submodule.smul_mem _ _ hu
  · rw [eq_top_iff]
    intro w _
    have hv : E.symm.vec w ∈ Submodule.span K (L : Set (Fin 2 → K)) := hL.2 ▸ Submodule.mem_top
    rw [← E.vec_symm_vec w]
    suffices h : ∀ v, v ∈ Submodule.span K (L : Set (Fin 2 → K)) →
        E.vec v ∈ Submodule.span K' (E.latticeSub L : Set (Fin 2 → K')) from h _ hv
    intro v hv
    induction hv using Submodule.span_induction with
    | mem u hu => exact Submodule.subset_span ⟨u, hu, rfl⟩
    | zero => simp
    | add u u' _ _ hu hu' => rw [E.vec_add]; exact Submodule.add_mem _ hu hu'
    | smul c u _ hu => rw [E.vec_smulK]; exact Submodule.smul_mem _ _ hu

def lattice (E : FrameIso 𝒪 K 𝒪' K') : FullLattice 𝒪 K ≃ FullLattice 𝒪' K' where
  toFun M := ⟨E.latticeSub M.1, E.isFullLattice_latticeSub M.2⟩
  invFun N := ⟨E.symm.latticeSub N.1, E.symm.isFullLattice_latticeSub N.2⟩
  left_inv M := Subtype.ext (E.latticeSub_symm_latticeSub M.1)
  right_inv N := Subtype.ext (E.symm_latticeSub_latticeSub N.1)

@[scoped simp] theorem lattice_val (E : FrameIso 𝒪 K 𝒪' K') (M : FullLattice 𝒪 K) : (E.lattice M).1 = E.latticeSub M.1 := rfl
@[scoped simp] theorem lattice_symm_val (E : FrameIso 𝒪 K 𝒪' K') (N : FullLattice 𝒪' K') :
    ((E.lattice).symm N).1 = E.symm.latticeSub N.1 := rfl

theorem vec_mem_lattice (E : FrameIso 𝒪 K 𝒪' K') (M : FullLattice 𝒪 K) (v : ↥M.1) : E.vec v ∈ (E.lattice M).1 :=
  ⟨v, v.2, rfl⟩

def coeff (E : FrameIso 𝒪 K 𝒪' K')
    (Onr : Type) [CommRing Onr] [Algebra 𝒪 Onr] (Onr' : Type) [CommRing Onr'] [Algebra 𝒪' Onr']
    (eO : Onr ≃+* Onr') (heO : ∀ x : 𝒪, eO (algebraMap 𝒪 Onr x) = algebraMap 𝒪' Onr' (E.base x))
    (B : Type) [CommRing B] [Algebra 𝒪 B] [Algebra 𝒪' B]
    (hB : ∀ x : 𝒪, algebraMap 𝒪 B x = algebraMap 𝒪' B (E.base x)) :
    (Onr →ₐ[𝒪] B) ≃ (Onr' →ₐ[𝒪'] B) where
  toFun ψ :=
    { toRingHom := ψ.toRingHom.comp eO.symm.toRingHom
      commutes' := fun r' => by
        obtain ⟨r, rfl⟩ := E.base.surjective r'
        show ψ (eO.symm (algebraMap 𝒪' Onr' (E.base r))) = algebraMap 𝒪' B (E.base r)
        rw [← heO, RingEquiv.symm_apply_apply, ψ.commutes, hB] }
  invFun ψ' :=
    { toRingHom := ψ'.toRingHom.comp eO.toRingHom
      commutes' := fun r => by
        show ψ' (eO (algebraMap 𝒪 Onr r)) = algebraMap 𝒪 B r
        rw [heO, ψ'.commutes, hB] }
  left_inv ψ := AlgHom.ext fun y => by
    show ψ (eO.symm (eO y)) = ψ y
    rw [RingEquiv.symm_apply_apply]
  right_inv ψ' := AlgHom.ext fun y => by
    show ψ' (eO (eO.symm y)) = ψ' y
    rw [RingEquiv.apply_symm_apply]

end FrameIso
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.DeligneDatum P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.FrameIso"

namespace FrameIso

variable {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
variable {𝒪' : Type} [CommRing 𝒪'] {K' : Type} [Field K'] [Algebra 𝒪' K']

def Twist (E : FrameIso 𝒪 K 𝒪' K') (P : Type) : Type := P

namespace Twist

variable (E : FrameIso 𝒪 K 𝒪' K') (P : Type)

scoped instance [i : AddCommGroup P] : AddCommGroup (Twist E P) := i
scoped instance instModule' [AddCommGroup P] [i : Module 𝒪' P] : Module 𝒪' (Twist E P) := i

scoped instance instModule [AddCommGroup P] [Module 𝒪' P] : Module 𝒪 (Twist E P) :=
  Module.compHom P (E.base : 𝒪 →+* 𝒪')

def out [AddCommGroup P] [Module 𝒪' P] : Twist E P ≃ₗ[𝒪'] P := LinearEquiv.refl 𝒪' P

def into [AddCommGroup P] [Module 𝒪' P] : P → Twist E P := fun p => p

theorem base_smul [AddCommGroup P] [Module 𝒪' P] (r : 𝒪) (p : Twist E P) :
    (E.base r) • p = r • p := rfl

end Twist
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.DeligneDatum P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.FrameIso P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.FrameIso.Twist"

def latticeEquiv (E : FrameIso 𝒪 K 𝒪' K') (M : FullLattice 𝒪 K) : ↥M.1 ≃ₗ[𝒪] Twist E ↥(E.lattice M).1 where
  toFun v := Twist.into E _ ⟨E.vec v, E.vec_mem_lattice M v⟩
  map_add' v w := by
    apply (Twist.out E _).injective
    exact Subtype.ext (E.vec_add v w)
  map_smul' r v := by
    apply (Twist.out E _).injective
    exact Subtype.ext (E.vec_smul r v)
  invFun w := ⟨E.symm.vec (Twist.out E _ w : ↥(E.lattice M).1),
    (E.vec_mem_latticeSub_iff).mp (by rw [E.vec_symm_vec]; exact (Twist.out E _ w).2)⟩
  left_inv v := Subtype.ext (E.symm_vec_vec v)
  right_inv w := by
    apply (Twist.out E _).injective
    exact Subtype.ext (E.vec_symm_vec _)

theorem smulCommClass_base (B : Type) [CommRing B] [Algebra 𝒪 B] [Algebra 𝒪' B] : SMulCommClass 𝒪 𝒪' B :=
  ⟨fun r r' b => by simp only [Algebra.smul_def]; ring⟩

theorem compatibleSMul₁ (E : FrameIso 𝒪 K 𝒪' K') (B : Type) [CommRing B] [Algebra 𝒪 B] [Algebra 𝒪' B]
    (hB : ∀ x : 𝒪, algebraMap 𝒪 B x = algebraMap 𝒪' B (E.base x)) (P : Type) [AddCommGroup P] [Module 𝒪' P] :
    TensorProduct.CompatibleSMul 𝒪 𝒪' B (Twist E P) :=
  ⟨fun r' b p => by
    obtain ⟨r, rfl⟩ := E.base.surjective r'
    have : E.base r • b = r • b := by rw [Algebra.smul_def, Algebra.smul_def, hB]
    rw [this, Twist.base_smul, TensorProduct.smul_tmul, TensorProduct.tmul_smul]⟩

theorem compatibleSMul₂ (E : FrameIso 𝒪 K 𝒪' K') (B : Type) [CommRing B] [Algebra 𝒪 B] [Algebra 𝒪' B]
    (hB : ∀ x : 𝒪, algebraMap 𝒪 B x = algebraMap 𝒪' B (E.base x)) (P : Type) [AddCommGroup P] [Module 𝒪' P] :
    TensorProduct.CompatibleSMul 𝒪' 𝒪 B (Twist E P) :=
  ⟨fun r b p => by
    have : r • b = E.base r • b := by rw [Algebra.smul_def, Algebra.smul_def, hB]
    rw [this, ← Twist.base_smul, TensorProduct.smul_tmul, TensorProduct.tmul_smul]⟩

def untwist (E : FrameIso 𝒪 K 𝒪' K') (B : Type) [CommRing B] [Algebra 𝒪 B] [Algebra 𝒪' B]
    (hB : ∀ x : 𝒪, algebraMap 𝒪 B x = algebraMap 𝒪' B (E.base x)) (P : Type) [AddCommGroup P] [Module 𝒪' P] :
    B ⊗[𝒪'] Twist E P ≃ₗ[B] B ⊗[𝒪] Twist E P :=
  haveI := smulCommClass_base (𝒪 := 𝒪) (𝒪' := 𝒪') B
  haveI := E.compatibleSMul₁ B hB P
  haveI := E.compatibleSMul₂ B hB P
  TensorProduct.equivOfCompatibleSMul 𝒪 𝒪' B B (Twist E P)

def tensor (E : FrameIso 𝒪 K 𝒪' K') (B : Type) [CommRing B] [Algebra 𝒪 B] [Algebra 𝒪' B]
    (hB : ∀ x : 𝒪, algebraMap 𝒪 B x = algebraMap 𝒪' B (E.base x)) (M : FullLattice 𝒪 K) :
    latticeBaseChange 𝒪 K B M ≃ₗ[B] latticeBaseChange 𝒪' K' B (E.lattice M) :=
  (E.latticeEquiv M).baseChange 𝒪 B _ _ ≪≫ₗ (E.untwist B hB _).symm ≪≫ₗ
    (Twist.out E ↥(E.lattice M).1).baseChange 𝒪' B _ _

end FrameIso
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.DeligneDatum P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.FrameIso P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.FrameIso.Twist"

namespace FrameIso

variable {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
variable {𝒪' : Type} [CommRing 𝒪'] {K' : Type} [Field K'] [Algebra 𝒪' K']

theorem symm_compat (E : FrameIso 𝒪 K 𝒪' K') (B : Type) [CommRing B] [Algebra 𝒪 B] [Algebra 𝒪' B]
    (hB : ∀ x : 𝒪, algebraMap 𝒪 B x = algebraMap 𝒪' B (E.base x)) :
    ∀ x' : 𝒪', algebraMap 𝒪' B x' = algebraMap 𝒪 B (E.symm.base x') := fun x' => by
  rw [symm_base, hB, RingEquiv.apply_symm_apply]

section Transport

variable (E : FrameIso 𝒪 K 𝒪' K') (B : Type) [CommRing B] [Algebra 𝒪 B] [Algebra 𝒪' B]
  (hB : ∀ x : 𝒪, algebraMap 𝒪 B x = algebraMap 𝒪' B (E.base x))

def τ (N : FullLattice 𝒪' K') : latticeBaseChange 𝒪' K' B N ≃ₗ[B] latticeBaseChange 𝒪 K B (E.symm.lattice N) :=
  E.symm.tensor B (E.symm_compat B hB) N

end Transport
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.DeligneDatum P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.FrameIso P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.FrameIso.Twist"

end FrameIso
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.DeligneDatum P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.FrameIso P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.FrameIso.Twist"

namespace FrameIso

variable {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
variable {𝒪' : Type} [CommRing 𝒪'] {K' : Type} [Field K'] [Algebra 𝒪' K']

end FrameIso
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.DeligneDatum P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.FrameIso P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.FrameIso.Twist"

namespace FrameIso

variable {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
variable {𝒪' : Type} [CommRing 𝒪'] {K' : Type} [Field K'] [Algebra 𝒪' K']

end FrameIso
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.DeligneDatum P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.FrameIso P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.FrameIso.Twist"

end CerednikDrinfeld.FormalOmega
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.DeligneDatum P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.FrameIso P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.FrameIso.Twist P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.DeligneDatum P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.FrameIso P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.FrameIso.Twist P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld"

open _root_.CerednikDrinfeld _root_.P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld _root_.CerednikDrinfeld.FormalOmega _root_.P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega in
theorem solution
    {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] {π π₂ : 𝒪}
    (h : Ideal.span {π} = Ideal.span {π₂}) :
    ∃ Φ : ∀ (B : Type) [CommRing B] [Algebra 𝒪 B], DeligneDatum (K := K) π B ≃ DeligneDatum (K := K) π₂ B,
      (∀ (B : Type) [CommRing B] [Algebra 𝒪 B] (d : DeligneDatum (K := K) π B), (Φ B d).line = d.line) ∧
      (∀ (B : Type) [CommRing B] [Algebra 𝒪 B] (g : Matrix.GeneralLinearGroup (Fin 2) K)
          (d d' : DeligneDatum (K := K) π B),
        DeligneDatum.IsPullback (K := K) (π := π₂) B g (Φ B d) (Φ B d') ↔
          DeligneDatum.IsPullback (K := K) (π := π) B g d d') ∧
      (∀ (B : Type) [CommRing B] [Algebra 𝒪 B] (B' : Type) [CommRing B'] [Algebra 𝒪 B'] (f : B →ₐ[𝒪] B')
          (d : DeligneDatum (K := K) π B) (d' : DeligneDatum (K := K) π B'),
        DeligneDatum.IsBaseChange (K := K) (π := π₂) f (Φ B d) (Φ B' d') ↔
          DeligneDatum.IsBaseChange (K := K) (π := π) f d d') := by
  exact ⟨fun B _ _ => DeligneDatum.congrOfSpanEq (K := K) h B, fun B _ _ d => rfl, fun B _ _ g d d' => Iff.rfl,
    fun B _ _ B' _ _ f d d' => Iff.rfl⟩

end
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.DeligneDatum P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.FrameIso P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega.FrameIso.Twist P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_equiv_of_span_singleton_eq.CerednikDrinfeld.FormalOmega"
