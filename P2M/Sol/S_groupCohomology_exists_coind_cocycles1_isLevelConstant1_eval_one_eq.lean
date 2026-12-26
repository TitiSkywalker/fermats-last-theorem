module
public import Mathlib
public import Definitions.Def_GroupCohomology_ContinuousH2
public import Definitions.Def_GroupCohomology_LevelSubgroup
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_exists_coind_cocycles1_isLevelConstant1_eval_one_eq

set_option autoImplicit false

universe u

open CategoryTheory

namespace P2mS26U5

open IntermediateField groupCohomology

section levels

variable {G : Type u} [Group G] {r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)}

theorem exists_isGalois_ge (F : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ F] :
    ∃ F' : IntermediateField ℚ (AlgebraicClosure ℚ),
      FiniteDimensional ℚ F' ∧ IsGalois ℚ F' ∧ F ≤ F' := by
  haveI : Normal ℚ (AlgebraicClosure ℚ) := by
    convert @IsAlgClosure.normal ℚ (AlgebraicClosure ℚ) _ _ (AlgebraicClosure.instAlgebra ℚ) inferInstance
    rfl
  let L : IntermediateField ℚ (AlgebraicClosure ℚ) := IntermediateField.normalClosure ℚ F (AlgebraicClosure ℚ)
  haveI : FiniteDimensional ℚ L := normalClosure.is_finiteDimensional ℚ F (AlgebraicClosure ℚ)
  haveI : Normal ℚ L := normalClosure.normal ℚ F (AlgebraicClosure ℚ)
  haveI : IsGalois ℚ L := ⟨⟩
  exact ⟨L, inferInstance, inferInstance, IntermediateField.le_normalClosure F⟩

end levels

section smooth

variable {k G : Type u} [CommRing k] [Group G]
  {r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)} {M : Rep k G}
  (hsm : ∀ m : M, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
      ∀ s, r s ∈ F.fixingSubgroup → M.ρ s m = m)
include hsm

end smooth

section qti

variable {k G : Type u} [CommRing k] [Group G] (M : Rep k G) (U : Subgroup G) [U.Normal]

end qti

end P2mS26U5

open groupCohomology in
theorem solution {k G : Type u} [CommRing k] [Group G]
    (r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) (S : Subgroup G)
    (hS : ∃ F₀ : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F₀ ∧ F₀.fixingSubgroup.comap r ≤ S)
    (N : Rep.{u} k S) (b : groupCohomology.cocycles₁ N)
    (hb : groupCohomology.IsLevelConstant₁ (r.comp S.subtype) b) :
    ∃ c : groupCohomology.cocycles₁ (Rep.coind S.subtype N), groupCohomology.IsLevelConstant₁ r c ∧
      ∀ s : S, ((c (s : G) : Rep.coind S.subtype N) : G → N) 1 = b s := by
  classical

  let rep₀ : G → G := fun g => (Quotient.mk (QuotientGroup.rightRel S) g).out
  have rep₀_spec : ∀ g : G, g * (rep₀ g)⁻¹ ∈ S := fun g =>
    QuotientGroup.rightRel_apply.1 (Quotient.mk_out (s := QuotientGroup.rightRel S) g)
  have rep₀_mul : ∀ (s : G) (_ : s ∈ S) (g : G), rep₀ (s * g) = rep₀ g := fun s hs g => by
    show (Quotient.mk _ (s * g)).out = (Quotient.mk _ g).out
    congr 1
    apply Quotient.sound
    show @Setoid.r _ (QuotientGroup.rightRel S) (s * g) g
    rw [QuotientGroup.rightRel_apply]; simpa using hs
  have h1S : rep₀ 1 ∈ S := by simpa using rep₀_spec 1
  let rep : G → G := fun g => (rep₀ 1)⁻¹ * rep₀ g
  have rep_spec : ∀ g : G, g * (rep g)⁻¹ ∈ S := fun g => by
    show g * ((rep₀ 1)⁻¹ * rep₀ g)⁻¹ ∈ S
    rw [mul_inv_rev, inv_inv, ← mul_assoc]
    exact S.mul_mem (rep₀_spec g) h1S
  have rep_mul : ∀ (s : G) (_ : s ∈ S) (g : G), rep (s * g) = rep g := fun s hs g => by
    show (rep₀ 1)⁻¹ * rep₀ (s * g) = (rep₀ 1)⁻¹ * rep₀ g
    rw [rep₀_mul s hs g]
  have rep_one : rep 1 = 1 := by show (rep₀ 1)⁻¹ * rep₀ 1 = 1; exact inv_mul_cancel _

  let σ : G → S := fun x => ⟨x * (rep x)⁻¹, rep_spec x⟩
  have σ_mul : ∀ (s : S) (x : G), σ ((s : G) * x) = s * σ x := fun s x => by
    apply Subtype.ext
    show (s : G) * x * (rep ((s : G) * x))⁻¹ = s * (x * (rep x)⁻¹)
    rw [rep_mul _ s.2, mul_assoc]
  have σ_one : σ 1 = 1 := by apply Subtype.ext; show 1 * (rep 1)⁻¹ = 1; rw [rep_one]; simp
  have σ_S : ∀ s : S, σ s = s := fun s => by rw [← mul_one (s : G), σ_mul, σ_one, mul_one]

  let cfun : G → G → N := fun g x => N.ρ (σ x) (b ((σ x)⁻¹ * σ (x * g)))
  have cmem : ∀ g, cfun g ∈ Representation.coindV S.subtype N.ρ := fun g s x => by
    show N.ρ (σ ((s : G) * x)) (b ((σ ((s : G) * x))⁻¹ * σ ((s : G) * x * g)))
      = N.ρ s (N.ρ (σ x) (b ((σ x)⁻¹ * σ (x * g))))
    rw [mul_assoc (s : G) x g, σ_mul, σ_mul, mul_inv_rev, mul_assoc, inv_mul_cancel_left, map_mul,
      Module.End.mul_apply]
  let c : G → Rep.coind S.subtype N := fun g => ⟨cfun g, cmem g⟩
  have c_apply : ∀ g x, ((c g : Rep.coind S.subtype N) : G → N) x = N.ρ (σ x) (b ((σ x)⁻¹ * σ (x * g))) :=
    fun _ _ => rfl

  have hcoc : c ∈ cocycles₁ (Rep.coind S.subtype N) := by
    rw [mem_cocycles₁_iff]
    intro g h
    apply Subtype.ext
    funext x
    show ((c (g * h) : Rep.coind S.subtype N) : G → N) x
      = ((c h : Rep.coind S.subtype N) : G → N) (x * g) + ((c g : Rep.coind S.subtype N) : G → N) x
    rw [c_apply, c_apply, c_apply, ← mul_assoc x g h]
    have e : (σ x)⁻¹ * σ (x * g * h) = ((σ x)⁻¹ * σ (x * g)) * ((σ (x * g))⁻¹ * σ (x * g * h)) := by group
    rw [e, (mem_cocycles₁_iff (b : S → N)).1 b.2, map_add, ← Module.End.mul_apply, ← map_mul,
      mul_inv_cancel_left]

  have hev : ∀ s : S, ((c (s : G) : Rep.coind S.subtype N) : G → N) 1 = b s := fun s => by
    rw [c_apply, one_mul, σ_one, σ_S, inv_one, one_mul, map_one, Module.End.one_apply]

  obtain ⟨F₀, hF₀, hle₀⟩ := hS
  obtain ⟨Fb, hFb, hlc⟩ := hb
  haveI := hF₀; haveI := hFb
  obtain ⟨F, hF, hG, hle⟩ := P2mS26U5.exists_isGalois_ge (F₀ ⊔ Fb)
  haveI := hF; haveI := hG
  have hN : (F.fixingSubgroup.comap r).Normal := inferInstance
  have hUS : F.fixingSubgroup.comap r ≤ S :=
    (Subgroup.comap_mono (IntermediateField.fixingSubgroup_antitone (le_sup_left.trans hle))).trans hle₀
  have hzero : ∀ (v : G) (hv : v ∈ F.fixingSubgroup.comap r), b ⟨v, hUS hv⟩ = 0 := fun v hv => by
    have := hlc 1 ⟨v, hUS hv⟩ (IntermediateField.fixingSubgroup_antitone (le_sup_right.trans hle) hv)
    rwa [one_mul, cocycles₁_map_one] at this
  refine ⟨⟨c, hcoc⟩, ⟨F, hF, fun g u hu => ?_⟩, hev⟩
  show c (g * u) = c g
  apply Subtype.ext
  funext x
  rw [c_apply, c_apply, ← mul_assoc]

  have htu : rep (x * g) * u * (rep (x * g))⁻¹ ∈ F.fixingSubgroup.comap r := hN.conj_mem u hu _
  have hxgu : x * g * u = (x * g * u * (x * g)⁻¹) * (x * g) := by group
  have hrep : rep (x * g * u) = rep (x * g) := by
    rw [hxgu, rep_mul _ (hUS (hN.conj_mem u hu (x * g)))]
  have e : σ (x * g * u) = σ (x * g) * ⟨rep (x * g) * u * (rep (x * g))⁻¹, hUS htu⟩ := by
    apply Subtype.ext
    show x * g * u * (rep (x * g * u))⁻¹ = x * g * (rep (x * g))⁻¹ * (rep (x * g) * u * (rep (x * g))⁻¹)
    rw [hrep]; group
  rw [e, ← mul_assoc, (mem_cocycles₁_iff (b : S → N)).1 b.2, hzero _ htu, map_zero, zero_add]
