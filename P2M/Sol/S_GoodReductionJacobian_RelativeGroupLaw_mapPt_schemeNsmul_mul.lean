module
public import Definitions.Def_AlgebraicGeometry_PolarisationRosati
public import Definitions.Def_CerednikDrinfeld_QMModuli
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_mapPt_schemeNsmul_mul

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

namespace K79HK

variable {R : Type u} [CommRing R] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)} (L : RelativeGroupLaw R f)

theorem schemeHomOverComp_idPoint {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (P : SchemeHomOver t f) :
    schemeHomOverComp P.1 P.2 (RelativeGroupLaw.idPoint (f := f)) = P :=
  Subtype.ext (Category.comp_id _)

theorem mapPt_schemeNsmul (m : ℕ) {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (P : SchemeHomOver t f) :
    CerednikDrinfeld.QM.mapPt (L.schemeNsmul m) (L.schemeNsmul_over m) P = L.nsmul t m P := by
  have h := L.nsmul_natural f t P.1 P.2 m (RelativeGroupLaw.idPoint (f := f))
  rw [schemeHomOverComp_idPoint] at h
  rw [← h]
  rfl

theorem nsmul_mul (hc : L.IsCommutative) (m : ℕ) {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (P Q : SchemeHomOver t f) :
    L.nsmul t m (L.mul t P Q) = L.mul t (L.nsmul t m P) (L.nsmul t m Q) := by
  letI : CommGroup (SchemeHomOver t f) := { L.pointGroup t with mul_comm := fun x y => hc t x y }
  have hpow : ∀ (x : SchemeHomOver t f) (n : ℕ), L.nsmul t n x = x ^ n := by
    intro x n
    induction n with
    | zero => rw [pow_zero]; rfl
    | succ n ih => rw [RelativeGroupLaw.nsmul_succ, ih, pow_succ]; rfl
  rw [hpow, hpow, hpow]
  exact mul_pow P Q m

end K79HK

open K79HK in
theorem solution
    {R : Type u} [CommRing R] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)}
    (L : RelativeGroupLaw R f) (hc : L.IsCommutative) (m : ℕ)
    {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (P Q : SchemeHomOver t f) :
    CerednikDrinfeld.QM.mapPt (L.schemeNsmul m) (L.schemeNsmul_over m) (L.mul t P Q) =
      L.mul t (CerednikDrinfeld.QM.mapPt (L.schemeNsmul m) (L.schemeNsmul_over m) P)
        (CerednikDrinfeld.QM.mapPt (L.schemeNsmul m) (L.schemeNsmul_over m) Q) := by
  rw [mapPt_schemeNsmul, mapPt_schemeNsmul, mapPt_schemeNsmul]
  exact nsmul_mul L hc m t P Q
