module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_TateSeam
public import Definitions.Def_GroupCohomology_TateShiftMaps
public import Definitions.Def_GroupCohomology_CochainCup
public import Definitions.Def_GroupCohomology_IsGradedCupProduct
public import Definitions.Def_GroupCohomology_IsTateCupProduct
public import Theorems.Thm_Rep_isZero_tateCohomology_of_bijective_card_nsmul
public import Theorems.Thm_Rep_bijective_tateDelta_of_isZero
public import Theorems.Thm_Rep_tateDelta_naturality
public import Theorems.Thm_Rep_IsTateCupProduct_injective_cupEv_characterDual
public import Theorems.Thm_Rep_IsTateCupProduct_cupEv_dual_right_eq_zero
public import Theorems.Thm_Rep_finite_tateCohomology_of_moduleFinite
public import Theorems.Thm_Rep_natCard_tateCohomology_zero_trivial_int
public import Theorems.Thm_CharacterModule_natCard_eq_of_finite
public import Theorems.Thm_Rep_IsTateCupProduct_bijective_cupEv_dual_left
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Rep_IsTateCupProduct_exists_cupEv_dual_right_eq

set_option autoImplicit false
p2m_open "CategoryTheory Rep CategoryTheory.MonoidalCategory"
universe u

namespace P2mS26IntRE

section generic

variable {k G : Type u} [CommRing k] [Group G]

theorem shortExact_of_hom {S : ShortComplex (Rep.{u} k G)} (hf : Function.Injective S.f.hom)
    (hg : Function.Surjective S.g.hom) (hex : ∀ y : S.X₂, S.g.hom y = 0 → ∃ x : S.X₁, S.f.hom x = y) :
    S.ShortExact where
  exact := (forget₂ (Rep k G) (ModuleCat k)).reflects_exact_of_faithful _
    ((ShortComplex.moduleCat_exact_iff _).2 fun y hy => hex y hy)
  mono_f := (Rep.mono_iff_injective _).2 hf
  epi_g := (Rep.epi_iff_surjective _).2 hg

def ofD (M W : Rep.{u} k G) (f : (ihom M).obj W) : (M : Type u) →ₗ[k] W := f

def toD (M W : Rep.{u} k G) (f : (M : Type u) →ₗ[k] W) : (ihom M).obj W := f
@[scoped simp] theorem ofD_toD (M W : Rep.{u} k G) (f : (M : Type u) →ₗ[k] W) : ofD M W (toD M W f) = f := rfl
@[scoped simp] theorem toD_ofD (M W : Rep.{u} k G) (f : (ihom M).obj W) : toD M W (ofD M W f) = f := rfl

variable [Fintype G]

end generic

section integral

variable {G : Type} [Group G]

def zlin {A B : Type} [AddCommGroup A] [AddCommGroup B] [mA : Module ℤ A] [mB : Module ℤ B] (f : A →+ B) :
    A →ₗ[ℤ] B where
  toFun := f
  map_add' := f.map_add
  map_smul' z a := (congrArg f (int_smul_eq_zsmul mA z a)).trans
    ((map_zsmul f z a).trans (int_smul_eq_zsmul mB z (f a)).symm)

@[scoped simp] theorem zlin_apply {A B : Type} [AddCommGroup A] [AddCommGroup B] [Module ℤ A] [Module ℤ B]
    (f : A →+ B) (a : A) : zlin f a = f a := rfl

abbrev QZ : Type := AddCircle (1 : ℚ)

variable (G) in

noncomputable def Zsc : ShortComplex (Rep ℤ G) where
  X₁ := Rep.trivial ℤ G ℤ
  X₂ := Rep.trivial ℤ G ℚ
  X₃ := Rep.trivial ℤ G QZ
  f := Rep.ofHom ⟨zlin (Int.castAddHom ℚ), fun _ => rfl⟩
  g := Rep.ofHom ⟨zlin (QuotientAddGroup.mk' (AddSubgroup.zmultiples (1 : ℚ))), fun _ => rfl⟩
  zero := Rep.hom_ext (Representation.IntertwiningMap.ext (LinearMap.ext fun n => by
    change ((n : ℚ) : QZ) = 0
    exact (AddCircle.coe_eq_zero_iff (1 : ℚ)).2 ⟨n, by simp⟩))

theorem Zsc_f_apply (n : ℤ) : (Zsc G).f.hom n = (n : ℚ) := rfl
theorem Zsc_shortExact : (Zsc G).ShortExact := by
  refine shortExact_of_hom ?_ ?_ ?_
  · intro a b hab
    exact Int.cast_injective (α := ℚ) hab
  · intro y
    obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective y
    exact ⟨x, rfl⟩
  · intro y hy
    obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff (1 : ℚ)).1 hy
    exact ⟨n, by rw [Zsc_f_apply, ← hn, zsmul_eq_mul, mul_one]⟩

variable [Fintype G]

theorem bijective_card_nsmul_rat : Function.Bijective (fun a : (Rep.trivial ℤ G ℚ) => Fintype.card G • a) := by
  have hG : (Fintype.card G : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  constructor
  · intro a b hab
    have : (Fintype.card G : ℚ) * a = (Fintype.card G : ℚ) * b := by
      simpa only [nsmul_eq_mul] using hab
    exact mul_left_cancel₀ hG this
  · intro b
    refine ⟨(show ℚ from b) / Fintype.card G, ?_⟩
    change Fintype.card G • ((show ℚ from b) / Fintype.card G) = b
    rw [nsmul_eq_mul, mul_div_cancel₀ _ hG]

theorem isZero_tateCohomology_rat (n : ℤ) :
    CategoryTheory.Limits.IsZero ((Rep.trivial ℤ G ℚ).tateCohomology n) :=
  Rep.isZero_tateCohomology_of_bijective_card_nsmul _ bijective_card_nsmul_rat n

theorem bijective_tateDelta_Z (n : ℤ) : Function.Bijective (Rep.tateδ (Zsc_shortExact (G := G)) n).hom :=
  Rep.bijective_tateDelta_of_isZero _ n (isZero_tateCohomology_rat n) (isZero_tateCohomology_rat (n + 1))

end integral

end P2mS26IntRE
p2m_reactivate "P2MW.S_Rep_IsTateCupProduct_exists_cupEv_dual_right_eq.P2mS26IntRE"

namespace P2mS26IntRE

section pairingMaps
variable {k G : Type u} [CommRing k] [Group G] [Fintype G]

noncomputable def cupEvRight (cup : Rep.TateCupFamily k G) (M W : Rep.{u} k G) (p q r : ℤ) (h : p + q = r)
    (b : ((ihom M).obj W).tateCohomology q) : M.tateCohomology p →ₗ[k] W.tateCohomology r where
  toFun x := (Rep.tateMap ((ihom.ev M).app W) r).hom (cup M ((ihom M).obj W) p q r h x b)
  map_add' x y := by rw [map_add, LinearMap.add_apply]; exact map_add _ _ _
  map_smul' c x := by rw [map_smul, LinearMap.smul_apply]; exact map_smul _ _ _

theorem cupEvRight_apply (cup : Rep.TateCupFamily k G) (M W : Rep.{u} k G) (p q r : ℤ) (h : p + q = r)
    (b : ((ihom M).obj W).tateCohomology q) (x : M.tateCohomology p) :
    cupEvRight cup M W p q r h b x = (Rep.tateMap ((ihom.ev M).app W) r).hom (cup M ((ihom M).obj W) p q r h x b) := rfl

end pairingMaps
p2m_reactivate "P2MW.S_Rep_IsTateCupProduct_exists_cupEv_dual_right_eq.P2mS26IntRE"

section counting

variable {G : Type} [Group G] [Fintype G]

noncomputable def liftQZ : (Rep.trivial ℤ G QZ).ρ.Coinvariants →ₗ[ℤ] QZ :=
  Representation.Coinvariants.lift (Rep.trivial ℤ G QZ).ρ LinearMap.id (fun _ => LinearMap.ext fun _ => rfl)

theorem liftQZ_mk (z : QZ) : liftQZ (G := G) (Representation.Coinvariants.mk (Rep.trivial ℤ G QZ).ρ z) = z := rfl

noncomputable def jQZ : (Rep.trivial ℤ G QZ).tateHneg1 →+ QZ :=
  (liftQZ (G := G)).toAddMonoidHom.comp (LinearMap.ker (Rep.trivial ℤ G QZ).ρ.normBar).subtype.toAddMonoidHom

theorem jQZ_apply (c : (Rep.trivial ℤ G QZ).tateHneg1) :
    jQZ c = liftQZ (G := G) (c : (Rep.trivial ℤ G QZ).ρ.Coinvariants) := rfl

theorem jQZ_injective : Function.Injective (jQZ (G := G)) := by
  intro a b hab
  apply Subtype.ext
  obtain ⟨x, hx⟩ := Representation.Coinvariants.mk_surjective _ (a : (Rep.trivial ℤ G QZ).ρ.Coinvariants)
  obtain ⟨y, hy⟩ := Representation.Coinvariants.mk_surjective _ (b : (Rep.trivial ℤ G QZ).ρ.Coinvariants)
  rw [jQZ_apply, jQZ_apply, ← hx, ← hy, liftQZ_mk, liftQZ_mk] at hab
  rw [← hx, ← hy, hab]

theorem exists_embedding_T :
    ∃ ι : (Rep.trivial ℤ G ℤ).tateCohomology 0 →+ QZ, Function.Injective ι := by
  let δ := (Rep.tateδ (Zsc_shortExact (G := G)) (-1)).hom
  let e := AddEquiv.ofBijective δ.toAddMonoidHom (bijective_tateDelta_Z (G := G) (-1))
  refine ⟨(jQZ (G := G)).comp
    (show (Rep.trivial ℤ G ℤ).tateCohomology 0 →+ (Rep.trivial ℤ G QZ).tateHneg1 from e.symm.toAddMonoidHom), ?_⟩
  exact jQZ_injective.comp e.symm.injective

theorem squeeze {P Q T : Type} [AddCommGroup P] [AddCommGroup Q] [AddCommGroup T]
    [Module ℤ P] [Module ℤ Q] [Module ℤ T] [Finite P] [Finite Q] [Finite T]
    (ι : T →+ QZ) (hι : Function.Injective ι)
    (L : P → (Q →ₗ[ℤ] T)) (hL : Function.Injective L) (R : Q → (P →ₗ[ℤ] T)) (hR : Function.Injective R) :
    Function.Bijective L ∧ Function.Bijective R := by
  have hcard : ∀ (X : Type) [AddCommGroup X] [Module ℤ X] [Finite X],
      Finite (X →ₗ[ℤ] T) ∧ Nat.card (X →ₗ[ℤ] T) ≤ Nat.card X := by
    intro X _ _ _
    haveI : Finite (X →ₗ[ℤ] T) :=
      Finite.of_injective (fun f : X →ₗ[ℤ] T => (f : X → T)) DFunLike.coe_injective
    have hX : Nat.card (CharacterModule X) = Nat.card X := CharacterModule.natCard_eq_of_finite X
    haveI : Finite (CharacterModule X) := Nat.finite_of_card_ne_zero (by rw [hX]; exact Nat.card_pos.ne')
    refine ⟨inferInstance, ?_⟩
    calc Nat.card (X →ₗ[ℤ] T) ≤ Nat.card (CharacterModule X) :=
          Nat.card_le_card_of_injective (fun f => (ι.comp f.toAddMonoidHom : CharacterModule X))
            (fun f g hfg => LinearMap.ext fun x => hι (DFunLike.congr_fun hfg x))
      _ = Nat.card X := hX
  obtain ⟨hfQ, hQ⟩ := hcard Q
  obtain ⟨hfP, hP⟩ := hcard P
  have h1 : Nat.card P ≤ Nat.card (Q →ₗ[ℤ] T) := Nat.card_le_card_of_injective L hL
  have h2 : Nat.card Q ≤ Nat.card (P →ₗ[ℤ] T) := Nat.card_le_card_of_injective R hR
  exact ⟨hL.bijective_of_nat_card_le (by omega), hR.bijective_of_nat_card_le (by omega)⟩

theorem finite_T : Finite ((Rep.trivial ℤ G ℤ).tateCohomology 0) :=
  Nat.finite_of_card_ne_zero (by rw [Rep.natCard_tateCohomology_zero_trivial_int]; exact Fintype.card_ne_zero)

theorem finite_dual (V : Type) [AddCommGroup V] [Module.Free ℤ V] [Module.Finite ℤ V] (ρ : Representation ℤ G V)
    (q : ℤ) : Finite (((ihom (Rep.of ρ)).obj (Rep.trivial ℤ G ℤ)).tateCohomology q) := by
  haveI : Module.Finite ℤ ((ihom (Rep.of ρ)).obj (Rep.trivial ℤ G ℤ)) := by
    have h0 : Module.Finite ℤ (V →ₗ[ℤ] ℤ) := inferInstance
    convert h0 using 2
    rfl
    rfl
    rfl
  exact Rep.finite_tateCohomology_of_moduleFinite _ q

theorem cupEvRight_injective {cup : Rep.TateCupFamily ℤ G} (hcup : Rep.IsTateCupProduct cup)
    (V : Type) [AddCommGroup V] [Module.Free ℤ V] (ρ : Representation ℤ G V) (p q : ℤ) (h : p + q = 0) :
    Function.Injective (cupEvRight cup (Rep.of ρ) (Rep.trivial ℤ G ℤ) p q 0 h) := by
  intro b₁ b₂ hb
  rw [← sub_eq_zero]
  refine hcup.cupEv_dual_right_eq_zero V ρ p q h (b₁ - b₂) fun x => ?_
  have := LinearMap.congr_fun hb x
  rw [cupEvRight_apply, cupEvRight_apply] at this
  rw [map_sub]
  refine (map_sub (Rep.tateMap ((ihom.ev (Rep.of ρ)).app (Rep.trivial ℤ G ℤ)) 0).hom _ _).trans ?_
  rw [this, sub_self]

end counting
p2m_reactivate "P2MW.S_Rep_IsTateCupProduct_exists_cupEv_dual_right_eq.P2mS26IntRE"
end P2mS26IntRE
p2m_reactivate "P2MW.S_Rep_IsTateCupProduct_exists_cupEv_dual_right_eq.P2mS26IntRE"

open P2mS26IntRE in
theorem solution {G : Type} [Group G] [Fintype G]
    {cup : Rep.TateCupFamily ℤ G} (hcup : Rep.IsTateCupProduct cup)
    (V : Type) [AddCommGroup V] [Module.Free ℤ V] [Module.Finite ℤ V] (ρ : Representation ℤ G V)
    (p q : ℤ) (h : p + q = 0) (φ : (Rep.of ρ).tateCohomology p →ₗ[ℤ] (Rep.trivial ℤ G ℤ).tateCohomology 0) :
    ∃ b : ((ihom (Rep.of ρ)).obj (Rep.trivial ℤ G ℤ)).tateCohomology q,
      ∀ x : (Rep.of ρ).tateCohomology p,
        (Rep.tateMap ((ihom.ev (Rep.of ρ)).app (Rep.trivial ℤ G ℤ)) 0).hom
          (cup (Rep.of ρ) ((ihom (Rep.of ρ)).obj (Rep.trivial ℤ G ℤ)) p q 0 h x b) = φ x := by
  obtain ⟨ι, hι⟩ := exists_embedding_T (G := G)
  haveI : Finite ((Rep.of ρ).tateCohomology p) := Rep.finite_tateCohomology_of_moduleFinite (Rep.of ρ) p
  haveI := finite_dual (G := G) V ρ q
  haveI := finite_T (G := G)
  have hL := (hcup.bijective_cupEv_dual_left V ρ p q h).1
  obtain ⟨b, hb⟩ := (squeeze ι hι _ hL _ (cupEvRight_injective hcup V ρ p q h)).2.2 φ
  exact ⟨b, fun x => LinearMap.congr_fun hb x⟩
