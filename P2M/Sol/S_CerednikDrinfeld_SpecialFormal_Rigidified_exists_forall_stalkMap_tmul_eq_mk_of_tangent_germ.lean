import Theorems.Thm_CerednikDrinfeld_GradedCartierModuleData_IsCanonicalLMap_map_varpi
import Theorems.Thm_MvFormalGroup_CartierModule_existsUnique_forall_eq_sum_range_verschiebungInt_iterate_add
import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneDatum
import Definitions.Def_CerednikDrinfeld_DrinfeldQuadruple
import Definitions.Def_CerednikDrinfeld_GradedCartierModuleData
import Definitions.Def_CerednikDrinfeld_GradedCartierNModule
import Definitions.Def_CerednikDrinfeld_CartierModuleModel
import Definitions.Def_CerednikDrinfeld_CartierQuadruple
import P2M.Util
namespace P2MW.S_CerednikDrinfeld_SpecialFormal_Rigidified_exists_forall_stalkMap_tmul_eq_mk_of_tangent_germ

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.FormalOmega

open scoped PadicInt Padic

namespace StalkPi

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.GradedCartierModuleData MvFormalGroup MvFormalGroup.CartierModule

section Datum

variable {p : ℕ} [Fact p.Prime] {B : Type} [CommRing B] {j : Zp2 p →+* B}

end Datum

section Tangent

variable {p : ℕ} [Fact p.Prime]

theorem tangent_eq_of_mkQ_eq {S : Type} [CommRing S] (X : FormalODModule p S) (jS : Zp2 p →+* S)
    (hc : IsCompl (X.gradedPiece jS 0) (X.gradedPiece jS 1)) (m m' : CartierModule p X.F)
    (h : (X.toGradedCartierModuleData jS hc).vRange.mkQ m = (X.toGradedCartierModuleData jS hc).vRange.mkQ m') :
    tangent m = tangent m' := by
  rw [Submodule.mkQ_apply, Submodule.mkQ_apply, Submodule.Quotient.eq] at h
  obtain ⟨y, hy⟩ := ((X.toGradedCartierModuleData jS hc).mem_vRange_iff _).mp h
  have hy' : verschiebungInt y = m - m' := hy
  have : tangent (m - m') = 0 := by
    rw [← hy']
    exact tangent_verschiebungInt y
  rwa [map_sub, sub_eq_zero] at this

end Tangent

section Loc

end Loc

end StalkPi

namespace StalkCont

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.GradedCartierModuleData MvFormalGroup MvFormalGroup.CartierModule

theorem awayToLoc_algebraMap {B : Type} [CommRing B] (y : PrimeSpectrum B) (f₀ : B) (hf₀ : f₀ ∉ y.asIdeal) (b : B) :
    Rigidified.awayToLoc y f₀ hf₀ (algebraMap B (Rigidified.Baway f₀) b) = Rigidified.locHom y b := by
  unfold Rigidified.awayToLoc
  exact IsLocalization.Away.lift_eq f₀ _ b

theorem not_mem_of_mul_not_mem_left {B : Type} [CommRing B] {y : PrimeSpectrum B} {a b : B}
    (h : a * b ∉ y.asIdeal) : a ∉ y.asIdeal := fun ha => h (y.asIdeal.mul_mem_right b ha)

theorem not_mem_of_mul_not_mem_right {B : Type} [CommRing B] {y : PrimeSpectrum B} {a b : B}
    (h : a * b ∉ y.asIdeal) : b ∉ y.asIdeal := fun hb => h (y.asIdeal.mul_mem_left a hb)

theorem cont_core {B : Type} [CommRing B] (x : PrimeSpectrum B) (P : Submodule B (Fin 2 → B))
    (f₀ : B) (hf₀ : f₀ ∉ x.asIdeal) (τ : Fin 2 → Rigidified.Baway f₀)
    (sx : ↥P) (bx : x.asIdeal.primeCompl)
    (hsx : ∀ i, Rigidified.locHom x ((sx : Fin 2 → B) i) =
      Rigidified.locHom x (bx : B) * Rigidified.awayToLoc x f₀ hf₀ (τ i)) :
    ∃ (f : B) (s : ↥P), f ∉ x.asIdeal ∧ (∀ y : PrimeSpectrum B, f ∉ y.asIdeal → f₀ ∉ y.asIdeal) ∧
      ∀ (y : PrimeSpectrum B) (hy : f ∉ y.asIdeal) (hf₀y : f₀ ∉ y.asIdeal) (sy : ↥P)
        (by_ : y.asIdeal.primeCompl),
        (∀ i, Rigidified.locHom y ((sy : Fin 2 → B) i) =
          Rigidified.locHom y (by_ : B) * Rigidified.awayToLoc y f₀ hf₀y (τ i)) →
        LocalizedModule.mk sy by_ = LocalizedModule.mk s ⟨f, hy⟩ := by

  obtain ⟨⟨a₀, d₀⟩, h₀⟩ := IsLocalization.surj (Submonoid.powers f₀) (τ 0)
  obtain ⟨⟨a₁, d₁⟩, h₁⟩ := IsLocalization.surj (Submonoid.powers f₀) (τ 1)
  obtain ⟨n₀, hn₀⟩ := (Submonoid.mem_powers_iff _ _).mp d₀.2
  obtain ⟨n₁, hn₁⟩ := (Submonoid.mem_powers_iff _ _).mp d₁.2
  have hd : ∀ y : PrimeSpectrum B, f₀ ∉ y.asIdeal → (d₀ : B) * (d₁ : B) ∉ y.asIdeal := by
    intro y hy hdy
    rw [← hn₀, ← hn₁, ← pow_add] at hdy
    exact hy (y.isPrime.mem_of_pow_mem _ hdy)

  have hτ0 : ∀ (y : PrimeSpectrum B) (hf₀y : f₀ ∉ y.asIdeal),
      Rigidified.awayToLoc y f₀ hf₀y (τ 0) * Rigidified.locHom y ((d₀ : B) * (d₁ : B)) =
        Rigidified.locHom y (a₀ * (d₁ : B)) := by
    intro y hf₀y
    have := congrArg (Rigidified.awayToLoc y f₀ hf₀y) h₀
    rw [map_mul, awayToLoc_algebraMap, awayToLoc_algebraMap] at this
    rw [map_mul, map_mul, ← mul_assoc, this]
  have hτ1 : ∀ (y : PrimeSpectrum B) (hf₀y : f₀ ∉ y.asIdeal),
      Rigidified.awayToLoc y f₀ hf₀y (τ 1) * Rigidified.locHom y ((d₀ : B) * (d₁ : B)) =
        Rigidified.locHom y (a₁ * (d₀ : B)) := by
    intro y hf₀y
    have := congrArg (Rigidified.awayToLoc y f₀ hf₀y) h₁
    rw [map_mul, awayToLoc_algebraMap, awayToLoc_algebraMap] at this
    rw [map_mul, map_mul, mul_comm (Rigidified.locHom y (d₀ : B)), ← mul_assoc, this]

  have germ : ∀ (y : PrimeSpectrum B) (hf₀y : f₀ ∉ y.asIdeal) (sy : ↥P) (by_ : y.asIdeal.primeCompl),
      (∀ i, Rigidified.locHom y ((sy : Fin 2 → B) i) =
        Rigidified.locHom y (by_ : B) * Rigidified.awayToLoc y f₀ hf₀y (τ i)) →
      ∃ e : y.asIdeal.primeCompl,
        (e : B) * ((sy : Fin 2 → B) 0 * ((d₀ : B) * (d₁ : B))) = (e : B) * ((by_ : B) * (a₀ * (d₁ : B))) ∧
        (e : B) * ((sy : Fin 2 → B) 1 * ((d₀ : B) * (d₁ : B))) = (e : B) * ((by_ : B) * (a₁ * (d₀ : B))) := by
    intro y hf₀y sy by_ hsy
    have k0 : Rigidified.locHom y ((sy : Fin 2 → B) 0 * ((d₀ : B) * (d₁ : B))) =
        Rigidified.locHom y ((by_ : B) * (a₀ * (d₁ : B))) := by
      rw [map_mul, hsy 0, mul_assoc, hτ0 y hf₀y, ← map_mul]
    have k1 : Rigidified.locHom y ((sy : Fin 2 → B) 1 * ((d₀ : B) * (d₁ : B))) =
        Rigidified.locHom y ((by_ : B) * (a₁ * (d₀ : B))) := by
      rw [map_mul, hsy 1, mul_assoc, hτ1 y hf₀y, ← map_mul]
    obtain ⟨e₀, he₀⟩ := (IsLocalization.eq_iff_exists y.asIdeal.primeCompl (Localization.AtPrime y.asIdeal)).mp k0
    obtain ⟨e₁, he₁⟩ := (IsLocalization.eq_iff_exists y.asIdeal.primeCompl (Localization.AtPrime y.asIdeal)).mp k1
    refine ⟨e₀ * e₁, ?_, ?_⟩
    · simp only [Submonoid.coe_mul]; linear_combination (e₁ : B) * he₀
    · simp only [Submonoid.coe_mul]; linear_combination (e₀ : B) * he₁

  obtain ⟨c, hc0, hc1⟩ := germ x hf₀ sx bx hsx
  refine ⟨f₀ * ((bx : B) * (c : B)), (f₀ * (c : B)) • sx, ?_, fun y hy => not_mem_of_mul_not_mem_left hy, ?_⟩
  · intro hmem
    rcases x.isPrime.mem_or_mem hmem with h | h
    · exact hf₀ h
    rcases x.isPrime.mem_or_mem h with h | h
    · exact bx.2 h
    · exact c.2 h
  intro y hy hf₀y sy by_ hsy
  have hbx : (bx : B) ∉ y.asIdeal := not_mem_of_mul_not_mem_left (not_mem_of_mul_not_mem_right hy)
  have hcy : (c : B) ∉ y.asIdeal := not_mem_of_mul_not_mem_right (not_mem_of_mul_not_mem_right hy)
  obtain ⟨e, he0, he1⟩ := germ y hf₀y sy by_ hsy
  rw [LocalizedModule.mk_eq]
  refine ⟨e * ⟨(d₀ : B) * (d₁ : B), hd y hf₀y⟩ * ⟨(c : B), hcy⟩, ?_⟩
  apply Subtype.ext
  funext i
  change ((e : B) * ((d₀ : B) * (d₁ : B)) * (c : B)) * ((f₀ * ((bx : B) * (c : B))) * (sy : Fin 2 → B) i) =
    ((e : B) * ((d₀ : B) * (d₁ : B)) * (c : B)) * ((by_ : B) * ((f₀ * (c : B)) * (sx : Fin 2 → B) i))
  fin_cases i
  · simp only [Fin.zero_eta]
    linear_combination (f₀ * (bx : B) * (c : B) * (c : B)) * he0 - (f₀ * (by_ : B) * (e : B) * (c : B)) * hc0
  · simp only [Fin.mk_one]
    linear_combination (f₀ * (bx : B) * (c : B) * (c : B)) * he1 - (f₀ * (by_ : B) * (e : B) * (c : B)) * hc1

end StalkCont

theorem solution
    (p : ℕ) [Fact p.Prime] {O : Type} [CommRing O] (ι : Zp2 p →+* O)
    (Φ : FormalODModule p (O ⧸ pIdeal p O))
    (hΦ : Φ.IsSpecial (Rigidified.jbar ι)) (hΦ4 : Φ.HasHeight 4)
    (hcΦ : IsCompl (Φ.gradedPiece (Rigidified.jbar ι) 0) (Φ.gradedPiece (Rigidified.jbar ι) 1))
    (rΦ : (Fin 2 → ℤ_[p]) →+ (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).NMod)
    (hLΦ : ∃ L : (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).M →+
        (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).NMod,
      (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).IsCanonicalLMap L)
    (hrΦ : ∀ (L : (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).M →+
        (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).NMod)
      (hL : (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).IsCanonicalLMap L),
      Set.BijOn rΦ Set.univ
        ((Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).etaPiece L
          hL.isCartierLMap.map_verschiebung 0 : Set _))
    {B : Type} [CommRing B] [IsNoetherianRing B] [Algebra ℤ_[p] B] (ψ : O →+* B)
    (hB : IsNilpotent (p : B))
    (t : Rigidified p Φ B) (ht : t.IsAdmissible ι ψ)
    (N₀ N₁ : PrimeSpectrum B → Submodule ℤ_[p] (Fin 2 → ℚ_[p]))
    (hN₀ : ∀ (x : PrimeSpectrum B) (v : Fin 2 → ℚ_[p]), v ∈ N₀ x ↔
          ∃ (f : B) (_ : f ∉ x.asIdeal) (hc : t.IsGradedS ι ψ (Rigidified.awayHom f))
            (hcb : t.IsGradedSbar ι ψ (Rigidified.awayHom f)) (hcΦf : Rigidified.IsGradedPhiS (Φ := Φ) ι ψ (Rigidified.awayHom f))
            (L : _) (hL : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData _ hc).IsCanonicalLMap L),
            ∃ z, t.IsEtaSection ι hcΦ rΦ ψ ht.2.2.1 (Rigidified.awayHom f) hc hcb hcΦf L hL 0 z v)
    (hN₁ : ∀ (x : PrimeSpectrum B) (v : Fin 2 → ℚ_[p]), v ∈ N₁ x ↔
          ∃ (f : B) (_ : f ∉ x.asIdeal) (hc : t.IsGradedS ι ψ (Rigidified.awayHom f))
            (hcb : t.IsGradedSbar ι ψ (Rigidified.awayHom f)) (hcΦf : Rigidified.IsGradedPhiS (Φ := Φ) ι ψ (Rigidified.awayHom f))
            (L : _) (hL : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData _ hc).IsCanonicalLMap L),
            ∃ z, t.IsEtaSection ι hcΦ rΦ ψ ht.2.2.1 (Rigidified.awayHom f) hc hcb hcΦf L hL 1 z v)
    (hfull₀ : ∀ x, LT.LatticeTree.IsFullLattice (N₀ x)) (hfull₁ : ∀ x, LT.LatticeTree.IsFullLattice (N₁ x))
    (hle : ∀ x, N₀ x ≤ N₁ x) (hsmul : ∀ x, ∀ v ∈ N₁ x, algebraMap ℤ_[p] ℚ_[p] (p : ℤ_[p]) • v ∈ N₀ x)
    (Pi₀ : ↥(t.X.lieZero (structureMap ι ψ)) →ₗ[B] ↥(t.X.lieOne (structureMap ι ψ))) (Pi₁ : ↥(t.X.lieOne (structureMap ι ψ)) →ₗ[B] ↥(t.X.lieZero (structureMap ι ψ)))
    (hPi₀ : ∀ s : ↥(t.X.lieZero (structureMap ι ψ)), ((Pi₀ s : ↥(t.X.lieOne (structureMap ι ψ))) : t.X.Lie) = t.X.lieVarpi (s : t.X.Lie))
    (hPi₁ : ∀ s : ↥(t.X.lieOne (structureMap ι ψ)), ((Pi₁ s : ↥(t.X.lieZero (structureMap ι ψ))) : t.X.Lie) = t.X.lieVarpi (s : t.X.Lie))
    (u₀ : ∀ x : PrimeSpectrum B,
          FormalOmega.latticeBaseChange ℤ_[p] ℚ_[p] (FormalOmega.locRing B x) ⟨N₀ x, hfull₀ x⟩ →ₗ[FormalOmega.locRing B x]
            FormalOmega.stalk B x ↥(t.X.lieZero (structureMap ι ψ)))
    (u₁ : ∀ x : PrimeSpectrum B,
          FormalOmega.latticeBaseChange ℤ_[p] ℚ_[p] (FormalOmega.locRing B x) ⟨N₁ x, hfull₁ x⟩ →ₗ[FormalOmega.locRing B x]
            FormalOmega.stalk B x ↥(t.X.lieOne (structureMap ι ψ)))
    (hg₀ :
      (∀ (x : PrimeSpectrum B) (v : Fin 2 → ℚ_[p]) (hv : v ∈ N₀ x) (f : B) (hf : f ∉ x.asIdeal)
          (hc : t.IsGradedS ι ψ (Rigidified.awayHom f)) (hcb : t.IsGradedSbar ι ψ (Rigidified.awayHom f))
          (hcΦf : Rigidified.IsGradedPhiS (Φ := Φ) ι ψ (Rigidified.awayHom f))
          (L : _) (hL : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData _ hc).IsCanonicalLMap L)
          (z : _) (hz : t.IsEtaSection ι hcΦ rΦ ψ ht.2.2.1 (Rigidified.awayHom f) hc hcb hcΦf L hL 0 z v),
        ∃ (m : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData _ hc).M) (s : ↥(t.X.lieZero (structureMap ι ψ)))
          (b : x.asIdeal.primeCompl),
          ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData _ hc).vRange.mkQ m =
            ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData _ hc).u L
              hL.isCartierLMap.map_verschiebung ⟨z, (AddSubgroup.mem_inf.mp hz.1).1⟩ ∧
          u₀ x ((1 : FormalOmega.locRing B x) ⊗ₜ[ℤ_[p]] (⟨v, hv⟩ : ↥(N₀ x))) = LocalizedModule.mk s b ∧
          ∀ i, Rigidified.locHom x ((s : t.X.Lie) i) =
            Rigidified.locHom x (b : B) * Rigidified.awayToLoc x f hf (MvFormalGroup.CartierModule.tangent m i)))
    (hg₁ :
      (∀ (x : PrimeSpectrum B) (v : Fin 2 → ℚ_[p]) (hv : v ∈ N₁ x) (f : B) (hf : f ∉ x.asIdeal)
          (hc : t.IsGradedS ι ψ (Rigidified.awayHom f)) (hcb : t.IsGradedSbar ι ψ (Rigidified.awayHom f))
          (hcΦf : Rigidified.IsGradedPhiS (Φ := Φ) ι ψ (Rigidified.awayHom f))
          (L : _) (hL : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData _ hc).IsCanonicalLMap L)
          (z : _) (hz : t.IsEtaSection ι hcΦ rΦ ψ ht.2.2.1 (Rigidified.awayHom f) hc hcb hcΦf L hL 1 z v),
        ∃ (m : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData _ hc).M) (s : ↥(t.X.lieOne (structureMap ι ψ)))
          (b : x.asIdeal.primeCompl),
          ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData _ hc).vRange.mkQ m =
            ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData _ hc).u L
              hL.isCartierLMap.map_verschiebung ⟨z, (AddSubgroup.mem_inf.mp hz.1).1⟩ ∧
          u₁ x ((1 : FormalOmega.locRing B x) ⊗ₜ[ℤ_[p]] (⟨v, hv⟩ : ↥(N₁ x))) = LocalizedModule.mk s b ∧
          ∀ i, Rigidified.locHom x ((s : t.X.Lie) i) =
            Rigidified.locHom x (b : B) * Rigidified.awayToLoc x f hf (MvFormalGroup.CartierModule.tangent m i))) :
    (∀ (x : PrimeSpectrum B) (v : Fin 2 → ℚ_[p]), v ∈ N₀ x →
          ∃ (f : B) (s : ↥(t.X.lieZero (structureMap ι ψ))), f ∉ x.asIdeal ∧ ∀ (y : PrimeSpectrum B) (hy : f ∉ y.asIdeal),
            ∃ hv : v ∈ N₀ y, u₀ y ((1 : FormalOmega.locRing B y) ⊗ₜ[ℤ_[p]] (⟨v, hv⟩ : ↥(N₀ y))) = LocalizedModule.mk s ⟨f, hy⟩) ∧
      (∀ (x : PrimeSpectrum B) (v : Fin 2 → ℚ_[p]), v ∈ N₁ x →
          ∃ (f : B) (s : ↥(t.X.lieOne (structureMap ι ψ))), f ∉ x.asIdeal ∧ ∀ (y : PrimeSpectrum B) (hy : f ∉ y.asIdeal),
            ∃ hv : v ∈ N₁ y, u₁ y ((1 : FormalOmega.locRing B y) ⊗ₜ[ℤ_[p]] (⟨v, hv⟩ : ↥(N₁ y))) = LocalizedModule.mk s ⟨f, hy⟩) := by
  refine ⟨fun x v hv => ?_, fun x v hv => ?_⟩
  · obtain ⟨f₀, hf₀, hc, hcb, hcΦf, L, hL, z, hz⟩ := (hN₀ x v).mp hv
    obtain ⟨mx, sx, bx, hmx, hux, hsx⟩ := hg₀ x v hv f₀ hf₀ hc hcb hcΦf L hL z hz
    obtain ⟨f, s, hfx, hf₀_of, H⟩ :=
      StalkCont.cont_core x _ f₀ hf₀ (MvFormalGroup.CartierModule.tangent mx) sx bx hsx
    refine ⟨f, s, hfx, fun y hy => ?_⟩
    have hf₀y := hf₀_of y hy
    have hvy : v ∈ N₀ y := (hN₀ y v).mpr ⟨f₀, hf₀y, hc, hcb, hcΦf, L, hL, z, hz⟩
    refine ⟨hvy, ?_⟩
    obtain ⟨my, sy, by_, hmy, huy, hsy⟩ := hg₀ y v hvy f₀ hf₀y hc hcb hcΦf L hL z hz
    rw [huy]
    have htan : MvFormalGroup.CartierModule.tangent my = MvFormalGroup.CartierModule.tangent mx :=
      StalkPi.tangent_eq_of_mkQ_eq (t.XS (Rigidified.awayHom f₀)) (Rigidified.jS ι ψ (Rigidified.awayHom f₀)) hc
        my mx (hmy.trans hmx.symm)
    exact H y hy hf₀y sy by_ (fun i => by rw [← htan]; exact hsy i)
  · obtain ⟨f₀, hf₀, hc, hcb, hcΦf, L, hL, z, hz⟩ := (hN₁ x v).mp hv
    obtain ⟨mx, sx, bx, hmx, hux, hsx⟩ := hg₁ x v hv f₀ hf₀ hc hcb hcΦf L hL z hz
    obtain ⟨f, s, hfx, hf₀_of, H⟩ :=
      StalkCont.cont_core x _ f₀ hf₀ (MvFormalGroup.CartierModule.tangent mx) sx bx hsx
    refine ⟨f, s, hfx, fun y hy => ?_⟩
    have hf₀y := hf₀_of y hy
    have hvy : v ∈ N₁ y := (hN₁ y v).mpr ⟨f₀, hf₀y, hc, hcb, hcΦf, L, hL, z, hz⟩
    refine ⟨hvy, ?_⟩
    obtain ⟨my, sy, by_, hmy, huy, hsy⟩ := hg₁ y v hvy f₀ hf₀y hc hcb hcΦf L hL z hz
    rw [huy]
    have htan : MvFormalGroup.CartierModule.tangent my = MvFormalGroup.CartierModule.tangent mx :=
      StalkPi.tangent_eq_of_mkQ_eq (t.XS (Rigidified.awayHom f₀)) (Rigidified.jS ι ψ (Rigidified.awayHom f₀)) hc
        my mx (hmy.trans hmx.symm)
    exact H y hy hf₀y sy by_ (fun i => by rw [← htan]; exact hsy i)
