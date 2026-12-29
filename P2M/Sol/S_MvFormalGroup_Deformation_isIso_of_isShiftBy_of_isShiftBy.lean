module
public import Mathlib
public import Definitions.Def_MvFormalGroup_IsShiftBy
public import Definitions.Def_FormalGroup_NSeries
public import Theorems.Thm_MvPowerSeries_subst_add_sum_smul_eq_add_sum_smul_mul_subst_pderiv
public import Theorems.Thm_MvPowerSeries_smul_eq_smul_of_forall_coeff_sub_mem_of_forall_mul_eq_zero
public import Theorems.Thm_MvFormalGroup_mem_firstOrderCoboundaries_iff
public import Theorems.Thm_IsLocalRing_existsUnique_forall_eq_sum_smul_of_forall_coeff_mem_range
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_MvFormalGroup_Deformation_isIso_of_isShiftBy_of_isShiftBy
attribute [-instance] MvFormalGroup.Hom.instNeg MvFormalGroup.End.instAddCommGroup MvFormalGroup.Hom.instAddCommGroup MvFormalGroup.End.instRing
attribute [-simp] MvFormalGroup.Hom.toPowerSeries_sub MvFormalGroup.linearPartHom_intCast MvFormalGroup.constantCoeff_negSeries MvFormalGroup.toPowerSeries_invHom MvFormalGroup.linearPartHom_neg MvFormalGroup.End.toPowerSeries_sub MvFormalGroup.End.toPowerSeries_neg MvFormalGroup.constantCoeff_invSeries MvFormalGroup.negApprox_zero MvFormalGroup.Hom.toPowerSeries_neg MvFormalGroup.Hom.toPowerSeries_neg'

set_option autoImplicit false

noncomputable section

open MvPowerSeries MvFormalGroup IsLocalRing

namespace SWAux

section Push
variable {R S : Type} [CommRing R] [CommRing S] (π : R →+* S) {d : ℕ} (G : MvFormalGroup d R)

theorem pderiv_map {σ : Type} (s : σ) (g : MvPowerSeries σ R) :
    MvPowerSeries.pderivLin s (MvPowerSeries.map π g) = MvPowerSeries.map π (MvPowerSeries.pderivLin s g) := by
  refine MvPowerSeries.ext fun n => ?_
  rw [MvPowerSeries.kw_coeff_pderiv, MvPowerSeries.coeff_map, MvPowerSeries.coeff_map, MvPowerSeries.kw_coeff_pderiv, map_nsmul]

theorem map_subst_rename {σ₁ σ₂ : Type} [Fintype σ₁] (wR : σ₁ → MvPowerSeries σ₂ R) (wS : σ₁ → MvPowerSeries σ₂ S)
    (hw : ∀ s, MvPowerSeries.map π (wR s) = wS s) (hcc : ∀ s, MvPowerSeries.constantCoeff (wR s) = 0) (g : MvPowerSeries σ₁ R) :
    MvPowerSeries.map π (MvPowerSeries.subst wR g) = MvPowerSeries.subst wS (MvPowerSeries.map π g) := by
  rw [MvPowerSeries.map_subst (MvPowerSeries.hasSubst_of_constantCoeff_zero hcc)]
  congr 1
  funext s; exact hw s

theorem isComm_map [G.IsComm] : (G.map π).IsComm := by
  constructor
  intro i
  show MvPowerSeries.subst (Sum.elim (fun q => (MvPowerSeries.X (Sum.inr q) : MvPowerSeries (Fin d ⊕ Fin d) S)) fun q => MvPowerSeries.X (Sum.inl q)) (MvPowerSeries.map π (G.toPowerSeries i)) = MvPowerSeries.map π (G.toPowerSeries i)
  rw [← map_subst_rename π (Sum.elim (fun q => (MvPowerSeries.X (Sum.inr q) : MvPowerSeries (Fin d ⊕ Fin d) R)) fun q => MvPowerSeries.X (Sum.inl q)) (Sum.elim (fun q => (MvPowerSeries.X (Sum.inr q) : MvPowerSeries (Fin d ⊕ Fin d) S)) fun q => MvPowerSeries.X (Sum.inl q)) (by rintro (l | l) <;> exact MvPowerSeries.map_X _ _)
    (by rintro (l | l) <;> exact MvPowerSeries.constantCoeff_X _), MvFormalGroup.IsComm.comm]

end Push

section Pert

variable {B : Type} [CommRing B] [IsLocalRing B] {d n : ℕ} (G : MvFormalGroup d B)
  (j : Fin n → B) (hj2 : ∀ i i', j i * j i' = 0) (hjm : ∀ i, ∀ m ∈ maximalIdeal B, m * j i = 0)
  (Z : Fin n → Fin d → MvPowerSeries (Fin d ⊕ Fin d) B) (z : Fin n → Fin d → MvPowerSeries (Fin d ⊕ Fin d) (IsLocalRing.ResidueField B))
  (hZ : ∀ i l, MvPowerSeries.map (residue B) (Z i l) = z i l)

include hjm in
theorem smul_eq_of_map_eq {σ : Type} (i : Fin n) (T T' : MvPowerSeries σ B)
    (h : MvPowerSeries.map (residue B) T = MvPowerSeries.map (residue B) T') : j i • T = j i • T' :=
  MvPowerSeries.smul_eq_smul_of_forall_coeff_sub_mem_of_forall_mul_eq_zero (maximalIdeal B) (j i) (hjm i) T T' fun m => by
    rw [← Ideal.Quotient.eq, ← MvPowerSeries.coeff_map, ← MvPowerSeries.coeff_map]
    exact congrArg (MvPowerSeries.coeff m) h

end Pert

section PertAssoc

variable {B : Type} [CommRing B] [IsLocalRing B] {d n : ℕ} (G : MvFormalGroup d B)
  (j : Fin n → B) (hj2 : ∀ i i', j i * j i' = 0) (hjm : ∀ i, ∀ m ∈ maximalIdeal B, m * j i = 0)
  (Z : Fin n → Fin d → MvPowerSeries (Fin d ⊕ Fin d) B) (z : Fin n → Fin d → MvPowerSeries (Fin d ⊕ Fin d) (IsLocalRing.ResidueField B))
  (hZ : ∀ i l, MvPowerSeries.map (residue B) (Z i l) = z i l)

end PertAssoc

section Bf
variable {k : Type} [CommRing k] {d : ℕ} (G₀ : MvFormalGroup d k)

def bf (η : Fin d → MvPowerSeries (Fin d) k) (l : Fin d) : MvPowerSeries (Fin d ⊕ Fin d) k :=
  ∑ i, MvPowerSeries.subst (fun m => (MvPowerSeries.X (Sum.inl m) : MvPowerSeries (Fin d ⊕ Fin d) k)) (η i) * MvPowerSeries.pderivLin (Sum.inl i) (G₀.toPowerSeries l)
    + ∑ i, MvPowerSeries.subst (fun m => (MvPowerSeries.X (Sum.inr m) : MvPowerSeries (Fin d ⊕ Fin d) k)) (η i) * MvPowerSeries.pderivLin (Sum.inr i) (G₀.toPowerSeries l)
    - MvPowerSeries.subst G₀.toPowerSeries (η l)

end Bf

end SWAux

namespace SWAux
section Iso

variable {B : Type} [CommRing B] [IsLocalRing B] {B₁ : Type} [CommRing B₁] [Algebra B B₁]
  (hI : RingHom.ker (algebraMap B B₁) ≤ maximalIdeal B)
  (V : Type) [AddCommGroup V] [Module (ResidueField B) V] [Module.Finite (ResidueField B) V]
  [Module B V] [IsScalarTower B (ResidueField B) V]
  (ι : V →ₗ[B] B) (hι : Function.Injective ι)
  (hιI : LinearMap.range ι = Submodule.restrictScalars B (RingHom.ker (algebraMap B B₁)))
  {d : ℕ} (F : MvFormalGroup d B) [F.IsComm]

theorem map_bf {R S : Type} [CommRing R] [CommRing S] (π : R →+* S) (G : MvFormalGroup d R) (η : Fin d → MvPowerSeries (Fin d) R) (l : Fin d) :
    MvPowerSeries.map π (bf G η l) = bf (G.map π) (fun q => MvPowerSeries.map π (η q)) l := by
  have hG : (G.map π).toPowerSeries = fun q => MvPowerSeries.map π (G.toPowerSeries q) := rfl
  rw [bf, bf, map_sub, map_add, map_sum, map_sum, hG, MvPowerSeries.map_subst G.hasSubst_toPowerSeries]
  congr 1
  congr 1
  · refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_mul, pderiv_map, map_subst_rename π (fun m => (MvPowerSeries.X (Sum.inl m) : MvPowerSeries (Fin d ⊕ Fin d) R)) (fun m => (MvPowerSeries.X (Sum.inl m) : MvPowerSeries (Fin d ⊕ Fin d) S)) (fun _ => MvPowerSeries.map_X _ _) (fun _ => MvPowerSeries.constantCoeff_X _)]
  · refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_mul, pderiv_map, map_subst_rename π (fun m => (MvPowerSeries.X (Sum.inr m) : MvPowerSeries (Fin d ⊕ Fin d) R)) (fun m => (MvPowerSeries.X (Sum.inr m) : MvPowerSeries (Fin d ⊕ Fin d) S)) (fun _ => MvPowerSeries.map_X _ _) (fun _ => MvPowerSeries.constantCoeff_X _)]

end Iso
end SWAux

open MvFormalGroup IsLocalRing

theorem solution
    {B : Type} [CommRing B] [IsLocalRing B] {B₁ : Type} [CommRing B₁] [Algebra B B₁]
    (hI : RingHom.ker (algebraMap B B₁) ≤ maximalIdeal B)
    (V : Type) [AddCommGroup V] [Module (ResidueField B) V] [Module.Finite (ResidueField B) V]
    [Module B V] [IsScalarTower B (ResidueField B) V]
    (ι : V →ₗ[B] B) (hι : Function.Injective ι)
    (hιI : LinearMap.range ι = Submodule.restrictScalars B (RingHom.ker (algebraMap B B₁)))
    {d : ℕ} (F : MvFormalGroup d B) [F.IsComm]
    (w : Module.Dual (ResidueField B) V →ₗ[ResidueField B] firstOrderDeformationSpace (F.map (residue B)))
    (G G' G'' : Deformation (F.map (algebraMap B B₁)) B) [G.F.IsComm] [G'.F.IsComm] [G''.F.IsComm]
    (h' : Deformation.IsShiftBy V ι F w G G') (h'' : Deformation.IsShiftBy V ι F w G G'') :
    G'.IsIso G'' := by
  classical
  obtain ⟨n', v', z', zl', hz', hw', hG'⟩ := h'
  obtain ⟨n'', v'', z'', zl'', hz'', hw'', hG''⟩ := h''
  haveI hFk : (F.map (residue B)).IsComm := SWAux.isComm_map (residue B) F

  have hres : ∀ (E : Deformation (F.map (algebraMap B B₁)) B) (l : Fin d),
      MvPowerSeries.map (residue B) (E.F.toPowerSeries l) = (F.map (residue B)).toPowerSeries l := by
    intro E l
    refine MvPowerSeries.ext fun m => ?_
    show MvPowerSeries.coeff m (MvPowerSeries.map (residue B) (E.F.toPowerSeries l)) =
      MvPowerSeries.coeff m (MvPowerSeries.map (residue B) (F.toPowerSeries l))
    rw [MvPowerSeries.coeff_map, MvPowerSeries.coeff_map, ← sub_eq_zero, ← map_sub, IsLocalRing.residue_eq_zero_iff]
    apply hI
    rw [RingHom.mem_ker, map_sub, sub_eq_zero, ← MvPowerSeries.coeff_map, ← MvPowerSeries.coeff_map]
    exact congrArg (fun H : MvFormalGroup d B₁ => MvPowerSeries.coeff m (H.toPowerSeries l)) E.map_eq
  have hG'F : G'.F.map (residue B) = F.map (residue B) := MvFormalGroup.ext (funext fun l => hres G' l)

  let b := Module.finBasis (ResidueField B) V
  have hjm : ∀ i, ∀ m ∈ maximalIdeal B, m * ι (b i) = 0 := by
    intro i m hm
    rw [← smul_eq_mul, ← LinearMap.map_smul, ← algebraMap_smul (ResidueField B) m (b i),
      show algebraMap B (ResidueField B) m = 0 from Ideal.Quotient.eq_zero_iff_mem.mpr hm, zero_smul, map_zero]
  have hjker : ∀ i, (algebraMap B B₁) (ι (b i)) = 0 := fun i => by
    have h := LinearMap.mem_range_self ι (b i); rw [hιI] at h; exact h
  have hjI : ∀ i, ι (b i) ∈ maximalIdeal B := fun i => hI (hjker i)
  have hj2 : ∀ i i', ι (b i) * ι (b i') = 0 := fun i i' => by rw [mul_comm]; exact hjm i _ (hjI i')
  have hsurj : Function.Surjective (residue B) := Ideal.Quotient.mk_surjective

  let cl : V → Fin (Module.finrank (ResidueField B) V) → B := fun v i => Function.surjInv hsurj (b.repr v i)
  have hcl : ∀ v i, residue B (cl v i) = b.repr v i := fun v i => Function.surjInv_eq hsurj _
  have hιv : ∀ v, ι v = ∑ i, cl v i * ι (b i) := by
    intro v
    conv_lhs => rw [← b.sum_repr v]
    rw [map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← hcl v i, show (residue B (cl v i)) • b i = cl v i • b i from algebraMap_smul (ResidueField B) (cl v i) (b i),
      LinearMap.map_smul, smul_eq_mul]

  let dl : Fin (Module.finrank (ResidueField B) V) → Fin d → MvPowerSeries (Fin d ⊕ Fin d) B :=
    fun i l => ∑ j, cl (v'' j) i • zl'' j l - ∑ j, cl (v' j) i • zl' j l
  have hsumι : ∀ {n : ℕ} (v : Fin n → V) (zl : Fin n → Fin d → MvPowerSeries (Fin d ⊕ Fin d) B) (l : Fin d),
      ∑ j, ι (v j) • zl j l = ∑ i, ι (b i) • ∑ j, cl (v j) i • zl j l := by
    intro n v zl l
    have step : ∀ j, ι (v j) • zl j l = ∑ i, ι (b i) • (cl (v j) i • zl j l) := fun j => by
      rw [hιv (v j), Finset.sum_smul]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [mul_comm, mul_smul]
    rw [Finset.sum_congr rfl (fun j _ => step j), Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.smul_sum]
  have hGG : ∀ l, G''.F.toPowerSeries l = G'.F.toPowerSeries l + ∑ i, ι (b i) • dl i l := by
    intro l
    rw [hG'' l, hG' l, hsumι v'' zl'' l, hsumι v' zl' l, add_assoc, ← Finset.sum_add_distrib]
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← smul_add]
    congr 1
    show _ = ∑ j, cl (v' j) i • zl' j l + (∑ j, cl (v'' j) i • zl'' j l - ∑ j, cl (v' j) i • zl' j l)
    abel

  let dZ : Fin (Module.finrank (ResidueField B) V) → ↥(firstOrderCocycles (F.map (residue B))) :=
    fun i => ∑ j, b.repr (v'' j) i • z'' j - ∑ j, b.repr (v' j) i • z' j
  have hdres : ∀ i l, MvPowerSeries.map (residue B) (dl i l) = (dZ i : Fin d → MvPowerSeries (Fin d ⊕ Fin d) (ResidueField B)) l := by
    intro i l
    show MvPowerSeries.map (residue B) (∑ j, cl (v'' j) i • zl'' j l - ∑ j, cl (v' j) i • zl' j l) = _
    simp only [dZ, Submodule.coe_sub, Submodule.coe_sum, Submodule.coe_smul, Pi.sub_apply, Finset.sum_apply, Pi.smul_apply,
      map_sub, map_sum, MvPowerSeries.smul_eq_C_mul, map_mul, MvPowerSeries.map_C, hcl, hz', hz'']
  have hclass : ∀ i, Submodule.Quotient.mk (p := (firstOrderCoboundaries (F.map (residue B))).comap (firstOrderCocycles (F.map (residue B))).subtype) (dZ i) = 0 := by
    intro i
    have e1 := hw' (b.coord i)
    have e2 := hw'' (b.coord i)
    simp only [Module.Basis.coord_apply] at e1 e2
    show ((firstOrderCoboundaries (F.map (residue B))).comap (firstOrderCocycles (F.map (residue B))).subtype).mkQ (dZ i) = 0
    simp only [dZ, map_sub, map_sum, map_smul, Submodule.mkQ_apply]
    rw [← e1, ← e2, sub_self]
  have hdB : ∀ i, (dZ i : Fin d → MvPowerSeries (Fin d ⊕ Fin d) (ResidueField B)) ∈ firstOrderCoboundaries (F.map (residue B)) := fun i =>
    Submodule.mem_comap.mp ((Submodule.Quotient.mk_eq_zero _).mp (hclass i))

  have hK4 := fun i => (MvFormalGroup.mem_firstOrderCoboundaries_iff (F.map (residue B)) _).mp (hdB i)
  choose η hη0 hηd using hK4

  let ηl0 : Fin (Module.finrank (ResidueField B) V) → Fin d → MvPowerSeries (Fin d) B := fun i q m => Function.surjInv hsurj (η i q m)
  let ηl : Fin (Module.finrank (ResidueField B) V) → Fin d → MvPowerSeries (Fin d) B :=
    fun i q => ηl0 i q - MvPowerSeries.C (MvPowerSeries.constantCoeff (ηl0 i q))
  have hηl0 : ∀ i q, MvPowerSeries.map (residue B) (ηl0 i q) = η i q := fun i q =>
    MvPowerSeries.ext fun m => by rw [MvPowerSeries.coeff_map]; exact Function.surjInv_eq hsurj _
  have hηlcc : ∀ i q, MvPowerSeries.constantCoeff (ηl i q) = 0 := fun i q => by
    show MvPowerSeries.constantCoeff (ηl0 i q - MvPowerSeries.C (MvPowerSeries.constantCoeff (ηl0 i q))) = 0
    rw [map_sub, MvPowerSeries.constantCoeff_C, sub_self]
  have hηl : ∀ i q, MvPowerSeries.map (residue B) (ηl i q) = η i q := fun i q => by
    show MvPowerSeries.map (residue B) (ηl0 i q - MvPowerSeries.C (MvPowerSeries.constantCoeff (ηl0 i q))) = η i q
    rw [map_sub, hηl0, MvPowerSeries.map_C, ← MvPowerSeries.coeff_zero_eq_constantCoeff_apply, ← MvPowerSeries.coeff_map, hηl0,
      MvPowerSeries.coeff_zero_eq_constantCoeff_apply, hη0, map_zero, sub_zero]

  obtain ⟨F', Φ, Ψ, hΦ, hΨ, h1, h2, -, hform⟩ :=
    MvFormalGroup.exists_hom_toPowerSeries_eq_add_sum_smul_of_mul_eq_zero (fun i => ι (b i)) hj2 ηl hηlcc G'.F
  have hF' : F' = G''.F := by
    apply MvFormalGroup.ext
    funext l
    rw [hform l, hGG l]
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    apply SWAux.smul_eq_of_map_eq (fun i => ι (b i)) hjm i
    rw [show (∑ q, MvPowerSeries.subst (fun m => (MvPowerSeries.X (Sum.inl m) : MvPowerSeries (Fin d ⊕ Fin d) B)) (ηl i q) * MvPowerSeries.pderivLin (Sum.inl q) (G'.F.toPowerSeries l)
          + ∑ q, MvPowerSeries.subst (fun m => (MvPowerSeries.X (Sum.inr m) : MvPowerSeries (Fin d ⊕ Fin d) B)) (ηl i q) * MvPowerSeries.pderivLin (Sum.inr q) (G'.F.toPowerSeries l)
          - MvPowerSeries.subst G'.F.toPowerSeries (ηl i l)) = SWAux.bf G'.F (ηl i) l from rfl,
      SWAux.map_bf, hG'F, hdres]
    have : (fun q => MvPowerSeries.map (residue B) (ηl i q)) = η i := funext (hηl i)
    rw [this]
    exact (hηd i l).symm
  subst hF'
  refine ⟨Φ, ⟨Ψ, h1, h2⟩, fun i => ?_⟩
  rw [hΦ i, map_sub, MvPowerSeries.map_X, map_sum, sub_eq_self]
  refine Finset.sum_eq_zero fun k _ => ?_
  rw [MvPowerSeries.smul_eq_C_mul, map_mul, MvPowerSeries.map_C, hjker, map_zero, zero_mul]

end
