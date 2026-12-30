module
import Mathlib.Algebra.Exact.Basic
public import Mathlib.Algebra.Category.Grp.Ulift
import Mathlib.CategoryTheory.Sites.LocallySurjective
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.Flat.Rank
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.AlgebraicGeometry.Morphisms.FinitePresentation
public import Definitions.Def_AlgebraicGeometry_FppfCohomologyLES
import Mathlib.CategoryTheory.Abelian.GrothendieckAxioms.Sheaf
import Mathlib.RingTheory.PicardGroup
public import Definitions.Def_AlgebraicGeometry_FppfGmRepresentable
import Std.Time.DateTime.Timestamp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

namespace ModularCurve

@[ext]
structure AdmissibleInvariants (p : ℕ) : Type where

  δ : ℕ

  α : ℕ

  h0 : ℕ

  h1 : ℕ

namespace AdmissibleInvariants

variable {p : ℕ}

def eulerDefect (I : AdmissibleInvariants p) : ℤ := (I.h1 : ℤ) - I.h0

def genericDefect (I : AdmissibleInvariants p) : ℤ := (I.δ : ℤ) - I.α

instance : Add (AdmissibleInvariants p) :=
  ⟨fun I J => ⟨I.δ + J.δ, I.α + J.α, I.h0 + J.h0, I.h1 + J.h1⟩⟩

instance : Zero (AdmissibleInvariants p) := ⟨⟨0, 0, 0, 0⟩⟩

@[simp] lemma add_δ (I J : AdmissibleInvariants p) : (I + J).δ = I.δ + J.δ := rfl
@[simp] lemma add_α (I J : AdmissibleInvariants p) : (I + J).α = I.α + J.α := rfl
@[simp] lemma add_h0 (I J : AdmissibleInvariants p) : (I + J).h0 = I.h0 + J.h0 := rfl
@[simp] lemma add_h1 (I J : AdmissibleInvariants p) : (I + J).h1 = I.h1 + J.h1 := rfl
@[simp] lemma zero_δ : (0 : AdmissibleInvariants p).δ = 0 := rfl
@[simp] lemma zero_α : (0 : AdmissibleInvariants p).α = 0 := rfl
@[simp] lemma zero_h0 : (0 : AdmissibleInvariants p).h0 = 0 := rfl
@[simp] lemma zero_h1 : (0 : AdmissibleInvariants p).h1 = 0 := rfl

@[simp] lemma eulerDefect_zero : (0 : AdmissibleInvariants p).eulerDefect = 0 := by
  simp [eulerDefect]

@[simp] lemma genericDefect_zero : (0 : AdmissibleInvariants p).genericDefect = 0 := by
  simp [genericDefect]

end AdmissibleInvariants

section SixTerm

variable {A B C D E F : Type*}
  [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]
  [AddCommGroup D] [AddCommGroup E] [AddCommGroup F]

private lemma card_eq_card_range_mul_card_ker (f : A →+ B) :
    Nat.card A = Nat.card f.range * Nat.card f.ker := by
  rw [AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup f.ker]
  congr 1
  exact Nat.card_congr (QuotientAddGroup.quotientKerEquivRange f).toEquiv

theorem sixTerm_card_mul_image
    (f : A →+ B) (g : B →+ C) (d : C →+ D) (u : D →+ E) (v : E →+ F)
    (hf : Function.Injective f)
    (hfg : f.range = g.ker) (hgd : g.range = d.ker)
    (hdu : d.range = u.ker) (huv : u.range = v.ker) :
    Nat.card A * Nat.card C * Nat.card E =
      Nat.card B * Nat.card D * Nat.card v.range := by
  have hA := card_eq_card_range_mul_card_ker f
  have hB := card_eq_card_range_mul_card_ker g
  have hC := card_eq_card_range_mul_card_ker d
  have hD := card_eq_card_range_mul_card_ker u
  have hE := card_eq_card_range_mul_card_ker v
  have hker : f.ker = ⊥ := (AddMonoidHom.ker_eq_bot_iff f).mpr hf
  rw [hker, AddSubgroup.card_bot, mul_one] at hA
  rw [← hfg] at hB
  rw [← hgd] at hC
  rw [← hdu] at hD
  rw [← huv] at hE
  rw [hA, hB, hC, hD, hE]
  ring

theorem sixTerm_card_dvd
    (f : A →+ B) (g : B →+ C) (d : C →+ D) (u : D →+ E) (v : E →+ F)
    (hf : Function.Injective f)
    (hfg : f.range = g.ker) (hgd : g.range = d.ker)
    (hdu : d.range = u.ker) (huv : u.range = v.ker) :
    Nat.card A * Nat.card C * Nat.card E ∣ Nat.card B * Nat.card D * Nat.card F := by
  rw [sixTerm_card_mul_image f g d u v hf hfg hgd hdu huv]
  exact mul_dvd_mul_left _ (AddSubgroup.card_addSubgroup_dvd_card v.range)

theorem sixTerm_eulerDefect_subadditive {p : ℕ} (hp : 1 < p)
    (f : A →+ B) (g : B →+ C) (d : C →+ D) (u : D →+ E) (v : E →+ F)
    (hf : Function.Injective f)
    (hfg : f.range = g.ker) (hgd : g.range = d.ker)
    (hdu : d.range = u.ker) (huv : u.range = v.ker)
    {h01 h02 h03 h11 h12 h13 : ℕ}
    (hcA : Nat.card A = p ^ h01) (hcB : Nat.card B = p ^ h02)
    (hcC : Nat.card C = p ^ h03) (hcD : Nat.card D = p ^ h11)
    (hcE : Nat.card E = p ^ h12) (hcF : Nat.card F = p ^ h13) :
    (h12 : ℤ) - h02 ≤ ((h11 : ℤ) - h01) + ((h13 : ℤ) - h03) := by
  have hdvd := sixTerm_card_dvd f g d u v hf hfg hgd hdu huv
  rw [hcA, hcB, hcC, hcD, hcE, hcF] at hdvd
  simp only [← pow_add] at hdvd
  have hle : h01 + h03 + h12 ≤ h02 + h11 + h13 :=
    (Nat.pow_dvd_pow_iff_le_right hp).mp hdvd
  omega

end SixTerm

end ModularCurve

set_option autoImplicit false

universe w' w v u

open CategoryTheory Abelian Limits

namespace FppfCohomologyLES

section ChainToDevice

variable {A B C D E F : Type*}
  [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]
  [AddCommGroup D] [AddCommGroup E] [AddCommGroup F]

theorem eulerDefect_subadditive_of_sixTermChain {p : ℕ} (hp : 1 < p)
    {f : A →+ B} {g : B →+ C} {d : C →+ D} {u : D →+ E} {v : E →+ F}
    (hchain : Function.Injective f ∧ Function.Exact f g ∧ Function.Exact g d ∧
      Function.Exact d u ∧ Function.Exact u v)
    {h01 h02 h03 h11 h12 h13 : ℕ}
    (hcA : Nat.card A = p ^ h01) (hcB : Nat.card B = p ^ h02)
    (hcC : Nat.card C = p ^ h03) (hcD : Nat.card D = p ^ h11)
    (hcE : Nat.card E = p ^ h12) (hcF : Nat.card F = p ^ h13) :
    (h12 : ℤ) - h02 ≤ ((h11 : ℤ) - h01) + ((h13 : ℤ) - h03) := by
  obtain ⟨hf, hfg, hgd, hdu, huv⟩ := hchain
  exact ModularCurve.sixTerm_eulerDefect_subadditive hp f g d u v hf
    hfg.addMonoidHom_ker_eq.symm hgd.addMonoidHom_ker_eq.symm
    hdu.addMonoidHom_ker_eq.symm huv.addMonoidHom_ker_eq.symm
    hcA hcB hcC hcD hcE hcF

theorem card_mul_image_of_sixTermChain
    {f : A →+ B} {g : B →+ C} {d : C →+ D} {u : D →+ E} {v : E →+ F}
    (hchain : Function.Injective f ∧ Function.Exact f g ∧ Function.Exact g d ∧
      Function.Exact d u ∧ Function.Exact u v) :
    Nat.card A * Nat.card C * Nat.card E =
      Nat.card B * Nat.card D * Nat.card v.range := by
  obtain ⟨hf, hfg, hgd, hdu, huv⟩ := hchain
  exact ModularCurve.sixTerm_card_mul_image f g d u v hf
    hfg.addMonoidHom_ker_eq.symm hgd.addMonoidHom_ker_eq.symm
    hdu.addMonoidHom_ker_eq.symm huv.addMonoidHom_ker_eq.symm

end ChainToDevice

section FppfPropOneSeven

open AlgebraicGeometry

section WithLocalInstances

variable [HasSheafify Scheme.fppfTopology.{u} Ab.{u + 1}]
  [HasExt.{u + 1} (Sheaf Scheme.fppfTopology.{u} Ab.{u + 1})]

theorem fppf_card_mul_image
    {S : ShortComplex (Sheaf Scheme.fppfTopology.{u} Ab.{u + 1})} (hS : S.ShortExact) :
    Nat.card (FppfH S.X₁ 0) * Nat.card (FppfH S.X₃ 0) * Nat.card (FppfH S.X₂ 1) =
      Nat.card (FppfH S.X₂ 0) * Nat.card (FppfH S.X₁ 1) *
        Nat.card (cohomologyMap S.g 1).range :=
  card_mul_image_of_sixTermChain (fppf_sixTermLES hS)

end WithLocalInstances

end FppfPropOneSeven

end FppfCohomologyLES

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 400000

noncomputable section

namespace FppfKummerSES

open CategoryTheory AlgebraicGeometry Limits Opposite Polynomial
open FppfRepresentableGroupSchemeSheaf

def sheafULift :
    Sheaf Scheme.fppfTopology.{u} AddCommGrpCat.{u} ⥤
      Sheaf Scheme.fppfTopology.{u} AddCommGrpCat.{u + 1} :=
  sheafCompose _ AddCommGrpCat.uliftFunctor.{u + 1, u}

def GmAbelianSheafLifted : Sheaf Scheme.fppfTopology.{u} AddCommGrpCat.{u + 1} :=
  sheafULift.{u}.obj GmAbelianSheaf.{u}

def gmLiftedSectionsAddEquiv (T : Scheme.{u}) :
    (GmAbelianSheafLifted.{u}.obj.obj (op T) : Type (u + 1)) ≃+
      ULift.{u + 1} (Additive ((Γ(T, ⊤) : Type u)ˣ)) :=
  AddEquiv.refl _

def gmLiftedSectionUnit {T : Scheme.{u}}
    (s : ToType (GmAbelianSheafLifted.{u}.obj.obj (op T))) : ((Γ(T, ⊤) : Type u))ˣ :=
  (s : ULift.{u + 1} (Additive ((Γ(T, ⊤) : Type u)ˣ))).down.toMul

def gmPowMul (p : ℕ) : Gm.{u} ⟶ Gm.{u} where
  app T := CommGrpCat.ofHom (powMonoidHom p)
  naturality T T' f := by
    ext u
    simp only [CommGrpCat.hom_comp, MonoidHom.comp_apply]
    exact (map_pow (Gm.{u}.map f).hom u p).symm

def gmPowAb (p : ℕ) : GmAbelianSheaf.{u} ⟶ GmAbelianSheaf.{u} :=
  ObjectProperty.homMk
    (Functor.whiskerRight (gmPowMul p) commGroupAddCommGroupEquivalence.functor)

def gmPowSelf (p : ℕ) : GmAbelianSheafLifted.{u} ⟶ GmAbelianSheafLifted.{u} :=
  sheafULift.{u}.map (gmPowAb p)

theorem gmPowSelf_app_apply (p : ℕ) (T : Scheme.{u})
    (t : ULift.{u + 1} (Additive ((Γ(T, ⊤) : Type u)ˣ))) :
    (gmPowSelf.{u} p).hom.app (op T) t =
      ULift.up (Additive.ofMul ((t.down.toMul) ^ p)) :=
  rfl

theorem gmLifted_map_apply {T V : Scheme.{u}} (h : V ⟶ T)
    (s : ULift.{u + 1} (Additive ((Γ(T, ⊤) : Type u)ˣ))) :
    GmAbelianSheafLifted.{u}.obj.map h.op s =
      ULift.up (Additive.ofMul
        (Units.map (h.appTop).hom.toMonoidHom s.down.toMul)) :=
  rfl

section AffineKummerCover

variable (R : CommRingCat.{u}) (u₀ : (R : Type u)ˣ) (p : ℕ)

abbrev kummerPoly : Polynomial (R : Type u) := X ^ p - C (u₀ : (R : Type u))

theorem kummerPoly_monic (hp : p ≠ 0) : (kummerPoly R u₀ p).Monic :=
  monic_X_pow_sub_C _ hp

abbrev KummerAlgebra : Type u := AdjoinRoot (kummerPoly R u₀ p)

theorem kummerAlgebra_free (hp : p ≠ 0) :
    Module.Free (R : Type u) (KummerAlgebra R u₀ p) :=
  (kummerPoly_monic R u₀ p hp).free_adjoinRoot

theorem kummerAlgebra_finite (hp : p ≠ 0) :
    Module.Finite (R : Type u) (KummerAlgebra R u₀ p) :=
  (kummerPoly_monic R u₀ p hp).finite_adjoinRoot

theorem kummer_root_pow :
    (AdjoinRoot.root (kummerPoly R u₀ p)) ^ p =
      algebraMap (R : Type u) (KummerAlgebra R u₀ p) (u₀ : (R : Type u)) := by
  have h : AdjoinRoot.mk (kummerPoly R u₀ p) (kummerPoly R u₀ p) = 0 := AdjoinRoot.mk_self
  rw [_root_.map_sub, _root_.map_pow, AdjoinRoot.mk_X, AdjoinRoot.mk_C, sub_eq_zero] at h
  exact h

theorem kummer_root_isUnit (hp : p ≠ 0) :
    IsUnit (AdjoinRoot.root (kummerPoly R u₀ p)) := by
  rw [← isUnit_pow_iff hp, kummer_root_pow]
  exact (u₀.map (algebraMap (R : Type u) (KummerAlgebra R u₀ p)).toMonoidHom).isUnit

def kummerRootUnit (hp : p ≠ 0) : (KummerAlgebra R u₀ p)ˣ :=
  (kummer_root_isUnit R u₀ p hp).unit

theorem kummerRootUnit_val (hp : p ≠ 0) :
    (kummerRootUnit R u₀ p hp : KummerAlgebra R u₀ p) =
      AdjoinRoot.root (kummerPoly R u₀ p) :=
  IsUnit.unit_spec _

theorem kummerRootUnit_pow (hp : p ≠ 0) :
    (kummerRootUnit R u₀ p hp) ^ p =
      Units.map (algebraMap (R : Type u) (KummerAlgebra R u₀ p)).toMonoidHom u₀ := by
  apply Units.ext
  rw [Units.val_pow_eq_pow_val, kummerRootUnit_val, kummer_root_pow]
  rfl

theorem kummer_algebraMap_injective (hp : p ≠ 0) :
    Function.Injective (algebraMap (R : Type u) (KummerAlgebra R u₀ p)) := by
  intro a b hab
  by_contra hne
  have hRnt : Nontrivial (R : Type u) := ⟨a, b, hne⟩
  have hsub : a - b ≠ 0 := sub_ne_zero.mpr hne

  have h0 : AdjoinRoot.mk (kummerPoly R u₀ p) (C (a - b)) = 0 := by
    rw [C_sub, _root_.map_sub, AdjoinRoot.mk_C, AdjoinRoot.mk_C]
    exact sub_eq_zero.mpr hab

  refine AdjoinRoot.mk_ne_zero_of_natDegree_lt (kummerPoly_monic R u₀ p hp)
    (Polynomial.C_ne_zero.mpr hsub) ?_ h0
  rw [natDegree_C, natDegree_X_pow_sub_C]
  omega

def kummerCover : Spec (CommRingCat.of (KummerAlgebra R u₀ p)) ⟶ Spec R :=
  Spec.map (CommRingCat.ofHom (algebraMap (R : Type u) (KummerAlgebra R u₀ p)))

theorem kummerCover_flat (hp : p ≠ 0) : Flat (kummerCover R u₀ p) := by
  have := kummerAlgebra_free R u₀ p hp
  show Flat (Spec.map (CommRingCat.ofHom (algebraMap (R : Type u) (KummerAlgebra R u₀ p))))
  rw [HasRingHomProperty.Spec_iff (P := @Flat), CommRingCat.hom_ofHom,
    RingHom.flat_algebraMap_iff]
  infer_instance

theorem kummerCover_lfp : LocallyOfFinitePresentation (kummerCover R u₀ p) := by
  show LocallyOfFinitePresentation
    (Spec.map (CommRingCat.ofHom (algebraMap (R : Type u) (KummerAlgebra R u₀ p))))
  rw [HasRingHomProperty.Spec_iff (P := @LocallyOfFinitePresentation),
    CommRingCat.hom_ofHom, RingHom.finitePresentation_algebraMap]
  infer_instance

theorem kummerCover_surjective (hp : p ≠ 0) : Surjective (kummerCover R u₀ p) := by
  have hfree := kummerAlgebra_free R u₀ p hp
  have hfin := kummerAlgebra_finite R u₀ p hp
  rw [surjective_iff]
  show Function.Surjective
    (PrimeSpectrum.comap (algebraMap (R : Type u) (KummerAlgebra R u₀ p)))
  exact PrimeSpectrum.comap_surjective_iff_injective_of_finite.mpr
    (kummer_algebraMap_injective R u₀ p hp)

theorem kummerCover_singleton_mem_fppfPrecoverage (hp : p ≠ 0) :
    Presieve.singleton (kummerCover R u₀ p) ∈ Scheme.fppfPrecoverage (Spec R) := by
  have h1 : Flat (kummerCover R u₀ p) := kummerCover_flat R u₀ p hp
  have h2 : Surjective (kummerCover R u₀ p) := kummerCover_surjective R u₀ p hp
  have h3 : LocallyOfFinitePresentation (kummerCover R u₀ p) := kummerCover_lfp R u₀ p
  exact Scheme.Hom.singleton_mem_fppfPrecoverage _

theorem kummerCover_appTop :
    (kummerCover R u₀ p).appTop =
      (Scheme.ΓSpecIso R).hom ≫
        CommRingCat.ofHom (algebraMap (R : Type u) (KummerAlgebra R u₀ p)) ≫
          (Scheme.ΓSpecIso (CommRingCat.of (KummerAlgebra R u₀ p))).inv := by
  show (Spec.map
      (CommRingCat.ofHom (algebraMap (R : Type u) (KummerAlgebra R u₀ p)))).appTop = _
  rw [← Category.assoc, ← Scheme.ΓSpecIso_naturality, Category.assoc, Iso.hom_inv_id,
    Category.comp_id]

end AffineKummerCover

section Epimorphism

variable (p : ℕ)

theorem imageSieve_gmPowSelf_mem_affine (hp : p ≠ 0) (R : CommRingCat.{u})
    (s : ToType (GmAbelianSheafLifted.{u}.obj.obj (op (Spec R)))) :
    Presheaf.imageSieve (gmPowSelf.{u} p).hom s ∈ Scheme.fppfTopology (Spec R) := by

  refine Scheme.fppfTopology.superset_covering ?_
    (Precoverage.generate_mem_toGrothendieck
      (kummerCover_singleton_mem_fppfPrecoverage R
        (Units.map (Scheme.ΓSpecIso R).hom.hom.toMonoidHom (gmLiftedSectionUnit s)) p hp))

  rw [Sieve.generate_le_iff]
  rintro V f hf
  cases hf

  set u₀ : (R : Type u)ˣ :=
    Units.map (Scheme.ΓSpecIso R).hom.hom.toMonoidHom (gmLiftedSectionUnit s) with hu₀

  refine ⟨ULift.up (Additive.ofMul
    (Units.map ((Scheme.ΓSpecIso
        (CommRingCat.of (KummerAlgebra R u₀ p))).inv).hom.toMonoidHom
      (kummerRootUnit R u₀ p hp))), ?_⟩

  have key : (Units.map ((Scheme.ΓSpecIso
        (CommRingCat.of (KummerAlgebra R u₀ p))).inv).hom.toMonoidHom
        (kummerRootUnit R u₀ p hp)) ^ p =
      Units.map ((kummerCover R u₀ p).appTop).hom.toMonoidHom (gmLiftedSectionUnit s) := by
    rw [← _root_.map_pow, kummerRootUnit_pow]
    apply Units.ext
    show ((Scheme.ΓSpecIso (CommRingCat.of (KummerAlgebra R u₀ p))).inv).hom
        ((algebraMap (R : Type u) (KummerAlgebra R u₀ p)) (u₀ : (R : Type u))) =
      ((kummerCover R u₀ p).appTop).hom ((gmLiftedSectionUnit s : (Γ(Spec R, ⊤) : Type u)ˣ) :
        (Γ(Spec R, ⊤) : Type u))
    rw [kummerCover_appTop]
    simp only [CommRingCat.hom_comp]
    rfl
  exact congrArg (fun w => ULift.up (Additive.ofMul w)) key

theorem gmPowSelf_isLocallySurjective (hp : p ≠ 0) :
    Presheaf.IsLocallySurjective Scheme.fppfTopology (gmPowSelf.{u} p).hom where
  imageSieve_mem {T} s := by

    have hZarMem : Presieve.ofArrows (fun j => Spec (T.affineOpenCover.X j))
        T.affineOpenCover.f ∈
          Scheme.precoverage (@Flat ⊓ @LocallyOfFinitePresentation) T := by
      refine (Scheme.ofArrows_mem_precoverage_iff
        (P := @Flat ⊓ @LocallyOfFinitePresentation)).mpr
        ⟨fun x => ⟨T.affineOpenCover.idx x, T.affineOpenCover.covers x⟩, fun j => ?_⟩
      haveI : IsOpenImmersion (T.affineOpenCover.f j) := T.affineOpenCover.map_prop j
      exact ⟨inferInstance, inferInstance⟩

    refine Scheme.fppfTopology.transitive
      (Precoverage.generate_mem_toGrothendieck hZarMem) _ (fun {V} f hf => ?_)
    obtain ⟨W, g, h, hh, rfl⟩ := hf
    cases hh with
    | mk j =>

      rw [Sieve.pullback_comp, Presheaf.pullback_imageSieve]

      exact Scheme.fppfTopology.pullback_stable g
        (imageSieve_gmPowSelf_mem_affine p hp (T.affineOpenCover.X j)
          (GmAbelianSheafLifted.{u}.obj.map (T.affineOpenCover.f j).op s))

theorem gmPowSelf_epi (hp : p ≠ 0) : Epi (gmPowSelf.{u} p) := by
  haveI : Sheaf.IsLocallySurjective (gmPowSelf.{u} p) := gmPowSelf_isLocallySurjective p hp
  exact Sheaf.epi_of_isLocallySurjective _

end Epimorphism

section KummerSES

variable (p : ℕ)

def muPAbelianSheafLifted : Sheaf Scheme.fppfTopology.{u} AddCommGrpCat.{u + 1} :=
  kernel (gmPowSelf.{u} p)

def kummerSES : ShortComplex (Sheaf Scheme.fppfTopology.{u} Ab.{u + 1}) :=
  ShortComplex.mk (kernel.ι (gmPowSelf.{u} p)) (gmPowSelf.{u} p) (kernel.condition _)

@[simp] theorem kummerSES_X₁ : (kummerSES.{u} p).X₁ = muPAbelianSheafLifted.{u} p := rfl

@[simp] theorem kummerSES_X₂ : (kummerSES.{u} p).X₂ = GmAbelianSheafLifted.{u} := rfl

@[simp] theorem kummerSES_X₃ : (kummerSES.{u} p).X₃ = GmAbelianSheafLifted.{u} := rfl

@[simp] theorem kummerSES_g : (kummerSES.{u} p).g = gmPowSelf.{u} p := rfl

theorem kummerSES_shortExact (hp : p ≠ 0) : (kummerSES.{u} p).ShortExact where
  exact := ShortComplex.exact_of_f_is_kernel _ (kernelIsKernel _)
  mono_f := (inferInstance : Mono (kernel.ι (gmPowSelf.{u} p)))
  epi_g := gmPowSelf_epi p hp

end KummerSES

section ConsumerGates

open FppfCohomologyLES

variable (p : ℕ)

theorem kummer_sixTermLES (hp : p ≠ 0) :
    Function.Injective (cohomologyMap (kummerSES.{u} p).f 0) ∧
    Function.Exact (cohomologyMap (kummerSES.{u} p).f 0)
      (cohomologyMap (kummerSES.{u} p).g 0) ∧
    Function.Exact (cohomologyMap (kummerSES.{u} p).g 0)
      (cohomologyδ (kummerSES_shortExact.{u} p hp) 0 1 rfl) ∧
    Function.Exact (cohomologyδ (kummerSES_shortExact.{u} p hp) 0 1 rfl)
      (cohomologyMap (kummerSES.{u} p).f 1) ∧
    Function.Exact (cohomologyMap (kummerSES.{u} p).f 1)
      (cohomologyMap (kummerSES.{u} p).g 1) :=
  fppf_sixTermLES (kummerSES_shortExact.{u} p hp)

theorem kummer_card_mul_image (hp : p ≠ 0) :
    Nat.card (FppfH (kummerSES.{u} p).X₁ 0) * Nat.card (FppfH (kummerSES.{u} p).X₃ 0) *
        Nat.card (FppfH (kummerSES.{u} p).X₂ 1) =
      Nat.card (FppfH (kummerSES.{u} p).X₂ 0) * Nat.card (FppfH (kummerSES.{u} p).X₁ 1) *
        Nat.card (cohomologyMap (kummerSES.{u} p).g 1).range :=
  fppf_card_mul_image (kummerSES_shortExact.{u} p hp)

theorem kummer_h1_card_eq_h0_card_of_pic_trivial (hp : p ≠ 0)
    (hH1Gm : Nat.card (FppfH GmAbelianSheafLifted.{u} 1) = 1)
    (hH0Gm : Nat.card (FppfH GmAbelianSheafLifted.{u} 0) ≠ 0) :
    Nat.card (FppfH (muPAbelianSheafLifted.{u} p) 1) =
      Nat.card (FppfH (muPAbelianSheafLifted.{u} p) 0) := by

  show Nat.card (FppfH (kummerSES.{u} p).X₁ 1) = Nat.card (FppfH (kummerSES.{u} p).X₁ 0)

  have hkey : Nat.card (FppfH (kummerSES.{u} p).X₁ 0) *
        Nat.card (FppfH GmAbelianSheafLifted.{u} 0) *
        Nat.card (FppfH GmAbelianSheafLifted.{u} 1) =
      Nat.card (FppfH GmAbelianSheafLifted.{u} 0) *
        Nat.card (FppfH (kummerSES.{u} p).X₁ 1) *
        Nat.card (cohomologyMap (kummerSES.{u} p).g 1).range :=
    kummer_card_mul_image p hp

  haveI hsub : Subsingleton ((kummerSES.{u} p).X₃.H 1) :=
    (Nat.card_eq_one_iff_unique.mp hH1Gm).1
  have himg : Nat.card (cohomologyMap (kummerSES.{u} p).g 1).range = 1 :=
    Nat.card_eq_one_iff_unique.mpr
      ⟨⟨fun a b => Subtype.ext (Subsingleton.elim _ _)⟩, ⟨0⟩⟩
  rw [himg, mul_one, hH1Gm, mul_one] at hkey

  refine (Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero hH0Gm) ?_).symm
  rw [Nat.mul_comm (Nat.card (FppfH GmAbelianSheafLifted.{u} 0))
    (Nat.card (FppfH (kummerSES.{u} p).X₁ 0))]
  exact hkey

end ConsumerGates

section KernelH0

open FppfCohomologyLES

variable (p : ℕ)

def kummerKernelH0AddEquiv (hp : p ≠ 0) :
    FppfH (muPAbelianSheafLifted.{u} p) 0 ≃+
      (cohomologyMap (gmPowSelf.{u} p) 0).ker :=
  (AddMonoidHom.ofInjective (kummer_sixTermLES.{u} p hp).1).trans
    (AddEquiv.addSubgroupCongr
      ((kummer_sixTermLES.{u} p hp).2.1.addMonoidHom_ker_eq.symm))

end KernelH0

end FppfKummerSES
