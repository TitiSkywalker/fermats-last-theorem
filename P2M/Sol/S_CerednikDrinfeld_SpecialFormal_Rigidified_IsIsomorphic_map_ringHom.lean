module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_SpecialFormal_Rigidified_IsIsomorphic_map_ringHom

set_option autoImplicit false

universe u v

open MvPowerSeries CerednikDrinfeld CerednikDrinfeld.SpecialFormal

noncomputable section

open scoped Classical

namespace DescGlue

p2m_open "MvPowerSeries CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.FormalODModule"

variable {p : ℕ} [Fact p.Prime]

section inj
variable {B : Type u} [CommRing B] {ι' : Type*} {C : ι' → Type u} [∀ a, CommRing (C a)]
  (g : ∀ a, B →+* C a)

variable {g}

end inj

section lawmap
variable {B B' : Type u} [CommRing B] [CommRing B']

end lawmap

section descend
variable {B : Type u} [CommRing B] {ι' : Type*} {C : ι' → Type u} [∀ a, CommRing (C a)]
  {g : ∀ a, B →+* C a}

end descend

end DescGlue

namespace DescGlue

p2m_open "MvPowerSeries CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.FormalODModule"

variable {p : ℕ} [Fact p.Prime]

section witness
variable {O : Type v} [CommRing O] {Φ : FormalODModule p (O ⧸ pIdeal p O)}
variable {B B' : Type u} [CommRing B] [CommRing B']

def IsIsoWitness (t t' : Rigidified p Φ B) (u v : Series B) (m : ℕ) : Prop :=
  FormalODModule.IsODHom t.X t'.X u ∧ FormalODModule.IsODHom t'.X t.X v ∧
    v.comp u = Series.id B ∧ u.comp v = Series.id B ∧
    (t'.Xbar.act ((p : Zp2 p) ^ (m + t'.n))).comp ((u.map (Ideal.Quotient.mk (pIdeal p B))).comp t.ρ)
      = (t'.Xbar.act ((p : Zp2 p) ^ (m + t.n))).comp t'.ρ

theorem isIsomorphic_iff (t t' : Rigidified p Φ B) :
    t.IsIsomorphic t' ↔ ∃ u v m, IsIsoWitness t t' u v m := Iff.rfl

omit [Fact p.Prime] in
theorem reduceMap_comp_mk (f : B →+* B') :
    (reduceMap (p := p) f).comp (Ideal.Quotient.mk (pIdeal p B)) = (Ideal.Quotient.mk (pIdeal p B')).comp f :=
  RingHom.ext fun x => rfl

theorem Xbar_map (f : B →+* B') (t : Rigidified p Φ B) :
    (t.map f).Xbar = t.Xbar.map (reduceMap f) := by
  show (t.X.map f).map (Ideal.Quotient.mk (pIdeal p B')) = (t.X.map _).map _
  rw [FormalODModule.map_map, FormalODModule.map_map, reduceMap_comp_mk]

theorem IsIsoWitness.map {t t' : Rigidified p Φ B} (hρ : ∀ i, constantCoeff (t.ρ i) = 0)
    (hρ' : ∀ i, constantCoeff (t'.ρ i) = 0)
    {u v : Series B} {m : ℕ} (h : IsIsoWitness t t' u v m) (f : B →+* B') :
    IsIsoWitness (t.map f) (t'.map f) (u.map f) (v.map f) m := by
  obtain ⟨hu, hv, hvu, huv, hc⟩ := h
  refine ⟨hu.map f, hv.map f, ?_, ?_, ?_⟩
  · rw [← Series.map_comp f _ _ hu.constantCoeff, hvu, Series.map_id]
  · rw [← Series.map_comp f _ _ hv.constantCoeff, huv, Series.map_id]
  ·
    set mk := Ideal.Quotient.mk (pIdeal p B)
    set mk' := Ideal.Quotient.mk (pIdeal p B')
    set rf := reduceMap (p := p) f
    have hūρ : ∀ i, constantCoeff (((u.map mk).comp t.ρ) i) = 0 :=
      Series.constantCoeff_comp (hu.map _).constantCoeff hρ
    have key := congrArg (Series.map rf) hc
    rw [Series.map_comp rf _ _ hūρ, Series.map_comp rf _ _ hρ, Series.map_comp rf _ _ hρ',
      Series.map_map, reduceMap_comp_mk, ← Series.map_map] at key
    rw [Rigidified.map_n, Rigidified.map_n, Rigidified.map_ρ, Rigidified.map_ρ, Xbar_map]
    exact key

namespace IsIsomorphic
private theorem _root_.DescGlue.IsIsomorphic.map {t t' : Rigidified p Φ B} (hρ : ∀ i, constantCoeff (t.ρ i) = 0)
    (hρ' : ∀ i, constantCoeff (t'.ρ i) = 0)
    (h : t.IsIsomorphic t') (f : B →+* B') : (t.map f).IsIsomorphic (t'.map f) := by
  rw [isIsomorphic_iff] at h ⊢
  obtain ⟨u, v, m, h⟩ := h
  exact ⟨_, _, _, h.map hρ hρ' f⟩

end IsIsomorphic
p2m_export "DescGlue" "IsIsomorphic.map"
end witness

end DescGlue

end

theorem solution
    {p : ℕ} [Fact p.Prime] {O : Type v} [CommRing O] {Φ : FormalODModule p (O ⧸ pIdeal p O)}
    {B B' : Type u} [CommRing B] [CommRing B'] (g : B →+* B') (t t' : Rigidified p Φ B)
    (hρ : ∀ i, MvPowerSeries.constantCoeff (t.ρ i) = 0) (hρ' : ∀ i, MvPowerSeries.constantCoeff (t'.ρ i) = 0)
    (h : t.IsIsomorphic t') : (t.map g).IsIsomorphic (t'.map g) :=
  DescGlue.IsIsomorphic.map hρ hρ' h g
