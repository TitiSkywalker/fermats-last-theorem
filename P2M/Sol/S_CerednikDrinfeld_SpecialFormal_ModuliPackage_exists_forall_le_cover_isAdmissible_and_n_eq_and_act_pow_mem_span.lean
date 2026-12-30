module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneDatum
public import Definitions.Def_CerednikDrinfeld_BruhatTitsTree
public import Definitions.Def_CerednikDrinfeld_DrinfeldQuadruple
public import Definitions.Def_CerednikDrinfeld_MumfordVertexType
public import Definitions.Def_CerednikDrinfeld_OmegaTubes
public import Definitions.Def_CerednikDrinfeld_GradedCartierModuleData
public import Definitions.Def_CerednikDrinfeld_GradedCartierNModule
public import Definitions.Def_CerednikDrinfeld_CartierModuleModel
public import Definitions.Def_CerednikDrinfeld_CartierQuadruple
public import Definitions.Def_CerednikDrinfeld_PeriodMapSpec
public import Definitions.Def_CerednikDrinfeld_SchemeNilpPoints
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_exists_forall_act_pow_mem_span_of_isNilpotent_of_X_pow_mem
public import Theorems.Thm_MvFormalGroup_algHom_apply_eq_adicEval_of_forall_apply_X_mem_radical
public import Theorems.Thm_MvFormalGroup_nilEval_X_of_mem
public import Theorems.Thm_MvFormalGroup_nilEval_subst_of_mem
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_exists_X_pow_mem_span_of_hasKernelOfDegree
public import Theorems.Thm_MvPowerSeries_span_range_X_eq_ker_constantCoeff
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_HasKernelOfDegree_map_of_bijective
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_HasKernelOfDegree_comp_map_of_field
public import Theorems.Thm_CerednikDrinfeld_SpecialFormal_Rigidified_IsAdmissible_map_ringHom
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_IsSpecial_map
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_hasKernelOfDegree_map_of_X_pow_mem
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_SpecialFormal_ModuliPackage_exists_forall_le_cover_isAdmissible_and_n_eq_and_act_pow_mem_span
attribute [-instance] MvFormalGroup.Points.instNeg MvFormalGroup.Points.instZero MvFormalGroup.Points.instAdd MvFormalGroup.Points.instAddCommGroup MvFormalGroup.Points.instAddGroup instTopologicallyFGOfFiniteType
attribute [-simp] GoodReductionJacobian.schemeHomOverComp_coe NeronModelInfra.schemeHomOverEquivOverHom_apply GoodReductionJacobian.RelativeGroupLaw.mk.sizeOf_spec NeronModelInfra.schemeHomOverEquivOverHom_symm_apply NeronModelInfra.overHomToSchemeHomOver_coe GoodReductionJacobian.RelativeGroupLaw.mk.injEq NeronModelInfra.overHomToSchemeHomOver_schemeHomOverToOverHom NeronModelInfra.schemeHomOverToOverHom_left NeronModelInfra.schemeHomOverToOverHom_overHomToSchemeHomOver NeronModelInfra.specGenericFibreInclusion_eq NeronModelInfra.genericFibreRestrict_coe_comp_snd NeronModelInfra.genericFibreRestrict_coe_comp_fst MvFormalGroup.Points.mk.injEq MvFormalGroup.Points.mk.sizeOf_spec

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.FormalOmega

open scoped PadicInt Padic

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

namespace S3X

open MvPowerSeries

variable {p : ℕ}

theorem isNilpotent_map {B B' : Type} [CommRing B] [CommRing B'] (f : B →+* B')
    (h : IsNilpotent (p : B)) : IsNilpotent (p : B') := by
  obtain ⟨k, hk⟩ := h
  exact ⟨k, by rw [← map_natCast f p, ← map_pow, hk, map_zero]⟩

theorem isNilpotent_quot (B : Type) [CommRing B] : IsNilpotent (p : B ⧸ pIdeal p B) := by
  refine ⟨1, ?_⟩
  rw [pow_one, ← map_natCast (Ideal.Quotient.mk (pIdeal p B)) p, Ideal.Quotient.eq_zero_iff_mem]
  exact Ideal.subset_span rfl

variable [Fact p.Prime]

section rig

variable {O : Type} [CommRing O] {Φ : FormalODModule p (O ⧸ pIdeal p O)}
variable {B B' : Type} [CommRing B] [CommRing B']

noncomputable def pad (t : Rigidified p Φ B) (d : ℕ) : Rigidified p Φ B :=
  ⟨t.X, t.n + d, (t.Xbar.act ((p : Zp2 p) ^ d)).comp t.ρ⟩

@[scoped simp] theorem pad_X (t : Rigidified p Φ B) (d : ℕ) : (pad t d).X = t.X := rfl
@[scoped simp] theorem pad_n (t : Rigidified p Φ B) (d : ℕ) : (pad t d).n = t.n + d := rfl
@[scoped simp] theorem pad_ρ (t : Rigidified p Φ B) (d : ℕ) : (pad t d).ρ = (t.Xbar.act ((p : Zp2 p) ^ d)).comp t.ρ := rfl
theorem isIsomorphic_pad (ι : Zp2 p →+* O) (ψ : O →+* B) (t : Rigidified p Φ B) (ht : t.IsAdmissible ι ψ) (d : ℕ) :
    t.IsIsomorphic (pad t d) := by
  have hρ : ∀ i, constantCoeff (t.ρ i) = 0 := ht.constantCoeff_ρ
  have hA : ∀ (k : ℕ) i, constantCoeff (t.Xbar.act ((p : Zp2 p) ^ k) i) = 0 := fun k => (t.Xbar.isLawHom_act _).1
  refine ⟨Series.id B, Series.id B, 0, FormalODModule.IsODHom.id t.X, FormalODModule.IsODHom.id t.X,
    Series.comp_id _, Series.comp_id _, ?_⟩
  show (t.Xbar.act ((p : Zp2 p) ^ (0 + (t.n + d)))).comp (((Series.id B).map (Ideal.Quotient.mk (pIdeal p B))).comp t.ρ) =
    (t.Xbar.act ((p : Zp2 p) ^ (0 + t.n))).comp ((t.Xbar.act ((p : Zp2 p) ^ d)).comp t.ρ)
  rw [Series.map_id, Series.id_comp _ hρ, zero_add, zero_add, ← Series.comp_assoc _ _ _ (hA d) hρ,
    ← FormalODModule.act_pow_add]

end rig

theorem map_congr {O : Type} [CommRing O] (M : ModuliPackage.{0, 0} p O) {B B' : Type} [CommRing B] [CommRing B']
    {ψ : O →+* B} {ψ' : O →+* B'} (hB : IsNilpotent (p : B)) (hB' : IsNilpotent (p : B'))
    (f f' : B →+* B') (hf : f.comp ψ = ψ') (hf' : f'.comp ψ = ψ') (hff : f = f') (x : M.obj B ψ hB) :
    M.map hB hB' f hf x = M.map hB hB' f' hf' x := by
  subst hff; rfl

end S3X
p2m_reactivate "P2MW.S_CerednikDrinfeld_SpecialFormal_ModuliPackage_exists_forall_le_cover_isAdmissible_and_n_eq_and_act_pow_mem_span.S3X"

namespace S3X

variable {p : ℕ} [Fact p.Prime]

theorem hasKernelOfDegree_act_pow_of_field {κ : Type} [Field κ] (Φk : FormalODModule p κ) (h : ℕ)
    (hΦ : Φk.HasHeight h) : ∀ d : ℕ, d ≠ 0 →
    FormalODModule.HasKernelOfDegree (Φk.act ((p : Zp2 p) ^ d)) (p ^ (h * d)) := by
  intro d
  induction d with
  | zero => intro h0; exact absurd rfl h0
  | succ d ih =>
    intro _
    rcases Nat.eq_zero_or_pos d with hd0 | hdpos
    · subst hd0
      first | exact hΦ | simpa only [zero_add, pow_one, mul_one, FormalODModule.HasHeight] using hΦ
    · have ih' := ih (Nat.pos_iff_ne_zero.mp hdpos)
      have hc := CerednikDrinfeld.FormalODModule.HasKernelOfDegree.comp_map_of_field (RingHom.id κ) ih'
        (φ := Φk.act (p : Zp2 p)) (Φk.isLawHom_act _).1 hΦ
      rw [Series.map_ringHom_id, ← FormalODModule.act_mul, ← pow_succ, ← pow_add, ← Nat.mul_succ] at hc
      exact hc

variable {k : Type} [Field k] [CharP k p] [PerfectRing k p]
variable {Φ : FormalODModule p (WittVector p k ⧸ pIdeal p (WittVector p k))}
variable {B : Type} [CommRing B]

theorem hasKernelOfDegree_pad (hΦ4 : Φ.HasHeight 4) (ι : Zp2 p →+* WittVector p k) (ψ : WittVector p k →+* B)
    (t : Rigidified p Φ B) (ht : t.IsAdmissible ι ψ) (d : ℕ) :
    FormalODModule.HasKernelOfDegree ((t.Xbar.act ((p : Zp2 p) ^ d)).comp t.ρ) (p ^ (4 * (t.n + d))) := by
  rcases Nat.eq_zero_or_pos d with hd0 | hd
  · subst hd0
    rw [pow_zero, t.Xbar.act_one, Series.id_comp _ ht.constantCoeff_ρ, add_zero]
    exact ht.2.2.2
  · have hρ := ht.2.2.1
    rw [← hρ.2.1 ((p : Zp2 p) ^ d)]
    let g : (WittVector p k ⧸ pIdeal p (WittVector p k)) ≃+* k := WittVector.quotientPEquiv
    have hΦk : (Φ.map g.toRingHom).HasHeight 4 := by
      show FormalODModule.HasKernelOfDegree ((Φ.map g.toRingHom).act (p : Zp2 p)) (p ^ 4)
      rw [FormalODModule.map_act]
      exact CerednikDrinfeld.FormalODModule.HasKernelOfDegree.map_of_bijective g.toRingHom g.bijective hΦ4
    have hk := hasKernelOfDegree_act_pow_of_field (Φ.map g.toRingHom) 4 hΦk d hd.ne'
    have e1 : (t.Φbar ψ).act ((p : Zp2 p) ^ d) =
        ((Φ.map g.toRingHom).act ((p : Zp2 p) ^ d)).map ((residueMap ψ).comp g.symm.toRingHom) := by
      show (Φ.map (residueMap ψ)).act ((p : Zp2 p) ^ d) = _
      rw [FormalODModule.map_act, FormalODModule.map_act, Series.map_map, RingHom.comp_assoc,
        RingEquiv.symm_toRingHom_comp_toRingHom, RingHom.comp_id]
    rw [e1]
    have hc := CerednikDrinfeld.FormalODModule.HasKernelOfDegree.comp_map_of_field ((residueMap ψ).comp g.symm.toRingHom)
      ht.2.2.2 (φ := (Φ.map g.toRingHom).act ((p : Zp2 p) ^ d)) ((Φ.map g.toRingHom).isLawHom_act _).1 hk
    rw [← pow_add, ← Nat.mul_add] at hc
    exact hc

theorem isAdmissible_pad (hΦ4 : Φ.HasHeight 4) (ι : Zp2 p →+* WittVector p k) (ψ : WittVector p k →+* B)
    (t : Rigidified p Φ B) (ht : t.IsAdmissible ι ψ) (d : ℕ) : (pad t d).IsAdmissible ι ψ := by
  refine ⟨ht.1, ht.2.1, ?_, ?_⟩
  · exact (FormalODModule.IsODHom.act_natCast_pow t.Xbar d).comp ht.2.2.1
  · exact hasKernelOfDegree_pad hΦ4 ι ψ t ht d

end S3X
p2m_reactivate "P2MW.S_CerednikDrinfeld_SpecialFormal_ModuliPackage_exists_forall_le_cover_isAdmissible_and_n_eq_and_act_pow_mem_span.S3X"

namespace S3X

open MvPowerSeries

theorem ideal_map_span_range {R' S' ι : Type} [CommRing R'] [CommRing S'] (φ : R' →+* S') (ρ : ι → R') :
    Ideal.map φ (Ideal.span (Set.range ρ)) = Ideal.span (Set.range (fun i => φ (ρ i))) := by
  rw [Ideal.map_span, ← Set.range_comp]; rfl

variable {R' : Type} [CommRing R']

theorem subst_mem_span_comp (ρ h : Series R') (hh : ∀ i, constantCoeff (h i) = 0)
    {G : MvPowerSeries (Fin 2) R'} (hG : G ∈ Ideal.span (Set.range ρ)) :
    subst h G ∈ Ideal.span (Set.range (ρ.comp h)) := by
  have ha := hasSubst_of_constantCoeff_zero hh
  have := Ideal.mem_map_of_mem (substAlgHom ha).toRingHom hG
  rw [ideal_map_span_range] at this
  simp only [AlgHom.toRingHom_eq_coe, RingHom.coe_coe, coe_substAlgHom] at this
  exact this

theorem subst_mem_of_constantCoeff_eq_zero (I : Ideal (MvPowerSeries (Fin 2) R')) (h : Series R')
    (hh : ∀ i, constantCoeff (h i) = 0) (hI : ∀ i, h i ∈ I)
    {G : MvPowerSeries (Fin 2) R'} (hG : constantCoeff G = 0) : subst h G ∈ I := by
  have ha := hasSubst_of_constantCoeff_zero hh
  have hGX : G ∈ Ideal.span (Set.range (X : Fin 2 → MvPowerSeries (Fin 2) R')) := by
    rw [MvPowerSeries.span_range_X_eq_ker_constantCoeff]; exact hG
  have := Ideal.mem_map_of_mem (substAlgHom ha).toRingHom hGX
  rw [ideal_map_span_range] at this
  have h2 : (fun i => (substAlgHom (R := R') ha).toRingHom (X i : MvPowerSeries (Fin 2) R')) = h := by
    funext i
    simp only [AlgHom.toRingHom_eq_coe, RingHom.coe_coe, coe_substAlgHom]
    exact subst_X ha i
  rw [h2] at this
  have this' : subst h G ∈ Ideal.span (Set.range h) := by
    simp only [AlgHom.toRingHom_eq_coe, RingHom.coe_coe, coe_substAlgHom] at this
    exact this
  exact (Ideal.span_le.mpr (Set.range_subset_iff.mpr hI)) this'

theorem map_mem_span_map {S' : Type} [CommRing S'] (f : R' →+* S') (ρ : Series R') {G : MvPowerSeries (Fin 2) R'}
    (hG : G ∈ Ideal.span (Set.range ρ)) : MvPowerSeries.map f G ∈ Ideal.span (Set.range (ρ.map f)) := by
  have := Ideal.mem_map_of_mem (MvPowerSeries.map (σ := Fin 2) f) hG
  rw [ideal_map_span_range] at this
  exact this

variable {p : ℕ} [Fact p.Prime]

theorem act_pow_mem_span_pad (Xb Φb : FormalODModule p R') (ρ : Series R') (hρ : FormalODModule.IsODHom Φb Xb ρ)
    (N : ℕ) (hN : ∀ j, Φb.act ((p : Zp2 p) ^ N) j ∈ Ideal.span (Set.range ρ)) (c d : ℕ) :
    ∀ j, Φb.act ((p : Zp2 p) ^ (c + (N + d))) j ∈ Ideal.span (Set.range ((Xb.act ((p : Zp2 p) ^ d)).comp ρ)) := by
  have hA : ∀ (k : ℕ) i, constantCoeff (Φb.act ((p : Zp2 p) ^ k) i) = 0 := fun k => (Φb.isLawHom_act _).1
  rw [← hρ.2.1 ((p : Zp2 p) ^ d)]

  have hNd : ∀ j, Φb.act ((p : Zp2 p) ^ (N + d)) j ∈ Ideal.span (Set.range (ρ.comp (Φb.act ((p : Zp2 p) ^ d)))) := by
    intro j
    rw [FormalODModule.act_pow_add]
    exact subst_mem_span_comp ρ _ (hA d) (hN j)

  intro j
  rw [FormalODModule.act_pow_add]
  exact subst_mem_of_constantCoeff_eq_zero _ _ (hA (N + d)) hNd (hA c j)

end S3X
p2m_reactivate "P2MW.S_CerednikDrinfeld_SpecialFormal_ModuliPackage_exists_forall_le_cover_isAdmissible_and_n_eq_and_act_pow_mem_span.S3X"

open S3X in
theorem solution
(p : ℕ) [Fact p.Prime] (k : Type) [Field k] [CharP k p] [IsAlgClosed k]
(ι : Zp2 p →+* WittVector p k)
(Φ : FormalODModule p (WittVector p k ⧸ pIdeal p (WittVector p k)))
(hΦ : Φ.IsSpecial ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι))
(hΦ4 : Φ.HasHeight 4)
(h0Φ : Φ.lieZero ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) ≤ LinearMap.ker Φ.lieVarpi)
(M : ModuliPackage.{0, 0} p (WittVector p k)) (hM : M.IsZariskiSheaf)
(η : ∀ (B : Type) [CommRing B] (ψ : WittVector p k →+* B) (hB : IsNilpotent (p : B)),
Rigidified p Φ B → M.obj B ψ hB)
(hη : (∀ (B : Type) [CommRing B] [IsNoetherianRing B] (ψ : WittVector p k →+* B) (hB : IsNilpotent (p : B))
(t t' : Rigidified p Φ B), t.IsAdmissible ι ψ → t'.IsAdmissible ι ψ →
(η B ψ hB t = η B ψ hB t' ↔ t.IsIsomorphic t')) ∧
(∀ (B B' : Type) [CommRing B] [CommRing B'] [IsNoetherianRing B] [IsNoetherianRing B'] (ψ : WittVector p k →+* B) (ψ' : WittVector p k →+* B')
(hB : IsNilpotent (p : B)) (hB' : IsNilpotent (p : B')) (f : B →+* B')
(hf : f.comp ψ = ψ') (t : Rigidified p Φ B), t.IsAdmissible ι ψ →
η B' ψ' hB' (t.map f) = M.map hB hB' f hf (η B ψ hB t)) ∧
(∀ (B : Type) [CommRing B] [IsNoetherianRing B] (ψ : WittVector p k →+* B) (hB : IsNilpotent (p : B)) (m : M.obj B ψ hB),
∃ (n : ℕ) (f : Fin n → B), Ideal.span (Set.range f) = ⊤ ∧
∀ (i : Fin n) (L : Type) [CommRing L] [IsNoetherianRing L] [Algebra B L] [IsLocalization.Away (f i) L]
(hL : IsNilpotent (p : L)),
∃ t : Rigidified p Φ L, t.IsAdmissible ι ((algebraMap B L).comp ψ) ∧
η L ((algebraMap B L).comp ψ) hL t =
M.map (ψ' := (algebraMap B L).comp ψ) hB hL (algebraMap B L) rfl m))
    :
    ∀ (S : Type) [CommRing S] [IsNoetherianRing S] [Algebra (WittVector p k ⧸ pIdeal p (WittVector p k)) S] (hS : IsNilpotent (p : S))
      (x : M.obj S ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) S).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) hS),
      ∃ n₀ m₀ : ℕ, ∀ (n m : ℕ), n₀ ≤ n → m₀ ≤ m →
        ∃ (r : ℕ) (f : Fin r → S), Ideal.span (Set.range f) = ⊤ ∧
            ∀ (i : Fin r) (L : Type) [CommRing L] [IsNoetherianRing L] [Algebra S L] [IsLocalization.Away (f i) L]
              (hL : IsNilpotent (p : L)),
              ∃ t : Rigidified p Φ L, t.IsAdmissible ι ((algebraMap S L).comp ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) S).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k))))) ∧ t.n = n ∧
                (∀ j : Fin 2, (t.Φbar ((algebraMap S L).comp ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) S).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))))).act ((p : Zp2 p) ^ (n + m)) j ∈ Ideal.span (Set.range t.ρ)) ∧
                η L ((algebraMap S L).comp ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) S).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k))))) hL t =
                  M.map (ψ' := (algebraMap S L).comp ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) S).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k))))) hS hL (algebraMap S L) rfl x := by
  intro S _ _ _ hS x
  classical

  obtain ⟨r, f, hspan, hloc⟩ := hη.2.2 S ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) S).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) hS x

  let L₀ : Fin r → Type := fun i => Localization.Away (f i)
  haveI hNoeth : ∀ i, IsNoetherianRing (L₀ i) := fun i =>
    IsLocalization.isNoetherianRing (Submonoid.powers (f i)) (L₀ i) inferInstance
  have hL₀ : ∀ i, IsNilpotent (p : L₀ i) := fun i => isNilpotent_map (algebraMap S (L₀ i)) hS
  have hloc₀ := fun i => hloc i (L₀ i) (hL₀ i)
  choose t0 ht0 using hloc₀

  have hkill : ∀ i, ∃ N : ℕ, ∀ j : Fin 2,
      ((t0 i).Φbar ((algebraMap S (L₀ i)).comp ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) S).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))))).act ((p : Zp2 p) ^ N) j ∈ Ideal.span (Set.range (t0 i).ρ) := fun i =>
    CerednikDrinfeld.FormalODModule.exists_forall_act_pow_mem_span_of_isNilpotent_of_X_pow_mem p
      (isNilpotent_quot (L₀ i)) ((t0 i).Φbar ((algebraMap S (L₀ i)).comp ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) S).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))))) (t0 i).ρ
      (CerednikDrinfeld.FormalODModule.exists_X_pow_mem_span_of_hasKernelOfDegree (t0 i).ρ
        (ht0 i).1.constantCoeff_ρ (ht0 i).1.2.2.2)
  choose N hN using hkill
  refine ⟨Finset.univ.sup (fun i => (t0 i).n), Finset.univ.sup N, ?_⟩
  intro n m hn hm
  refine ⟨r, f, hspan, ?_⟩
  intro i L _ _ _ _ hL
  have hni : (t0 i).n ≤ n := le_trans (Finset.le_sup (f := fun i => (t0 i).n) (Finset.mem_univ i)) hn
  have hmi : N i ≤ m := le_trans (Finset.le_sup (f := N) (Finset.mem_univ i)) hm

  let e : L₀ i ≃ₐ[S] L := IsLocalization.algEquiv (Submonoid.powers (f i)) (L₀ i) L
  let eR : L₀ i →+* L := (e : L₀ i →ₐ[S] L).toRingHom
  have he : eR.comp (algebraMap S (L₀ i)) = algebraMap S L := (e : L₀ i →ₐ[S] L).comp_algebraMap
  have heψ : eR.comp ((algebraMap S (L₀ i)).comp ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) S).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k))))) = ((algebraMap S L).comp ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) S).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k))))) := by
    rw [← RingHom.comp_assoc, he]

  set d : ℕ := n - (t0 i).n with hd
  have ht1 : (pad (t0 i) d).IsAdmissible ι ((algebraMap S (L₀ i)).comp ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) S).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k))))) := isAdmissible_pad hΦ4 ι _ (t0 i) (ht0 i).1 d
  have hn1 : (pad (t0 i) d).n = n := by show (t0 i).n + d = n; omega
  refine ⟨(pad (t0 i) d).map eR, ?_, ?_, ?_, ?_⟩
  ·
    have hadm := Rigidified.IsAdmissible.map_ringHom ι ((algebraMap S (L₀ i)).comp ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) S).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k))))) eR (pad (t0 i) d) ht1
    rwa [heψ] at hadm
  ·
    exact hn1
  ·
    set c : ℕ := (t0 i).n + m - N i with hc
    have hcd : c + (N i + d) = n + m := by omega
    have hpad := act_pow_mem_span_pad (t0 i).Xbar ((t0 i).Φbar ((algebraMap S (L₀ i)).comp ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) S).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))))) (t0 i).ρ (ht0 i).1.2.2.1 (N i) (hN i) c d
    rw [hcd] at hpad
    have hΦm : ((pad (t0 i) d).map eR).Φbar ((algebraMap S L).comp ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) S).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k))))) = ((pad (t0 i) d).Φbar ((algebraMap S (L₀ i)).comp ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) S).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))))).map (reduceMap eR) := by
      rw [← heψ, Rigidified.Φbar_map]
    have hρm : ((pad (t0 i) d).map eR).ρ = (pad (t0 i) d).ρ.map (reduceMap eR) := Rigidified.map_ρ _ _
    intro j
    rw [hΦm, hρm, FormalODModule.map_act]
    exact map_mem_span_map (reduceMap eR) _ (hpad j)
  ·
    have nat := hη.2.1 (L₀ i) L ((algebraMap S (L₀ i)).comp ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) S).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k))))) ((algebraMap S L).comp ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) S).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k))))) (hL₀ i) hL eR heψ (pad (t0 i) d) ht1
    have iso : η (L₀ i) ((algebraMap S (L₀ i)).comp ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) S).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k))))) (hL₀ i) (pad (t0 i) d) = η (L₀ i) ((algebraMap S (L₀ i)).comp ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) S).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k))))) (hL₀ i) (t0 i) :=
      ((hη.1 (L₀ i) ((algebraMap S (L₀ i)).comp ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) S).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k))))) (hL₀ i) (t0 i) (pad (t0 i) d) (ht0 i).1 ht1).mpr
        (isIsomorphic_pad ι _ (t0 i) (ht0 i).1 d)).symm
    rw [nat, iso, (ht0 i).2, ← M.map_comp]
    exact map_congr M hS hL _ _ _ _ he x
