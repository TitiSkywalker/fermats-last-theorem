import Mathlib.Algebra.Lie.BaseChange
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.HopfAlgebra.Quotient
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib
import Definitions.Def_ModularCurve_UVCrossingModel
import P2M.Sol.S_Algebra_norm_eq_finprod_norm_quotient_pow_length
namespace P2MW.S_ModularCurve_UVCrossingModel_norm_quotient_span_eq_finprod_norm_quotient_pow_length

set_option autoImplicit false
set_option maxHeartbeats 800000

universe u v w

namespace BranchNorm

end BranchNorm

namespace BranchNorm

open IsLocalRing

end BranchNorm

open IsLocalRing
open scoped TensorProduct

namespace BranchNorm

theorem length_eq_of_orderIso {R : Type*} {R' : Type*} [Ring R] [Ring R'] {M : Type*} {M' : Type*}
    [AddCommGroup M] [Module R M] [AddCommGroup M'] [Module R' M'] (e : Submodule R M ≃o Submodule R' M') :
    Module.length R M = Module.length R' M' := by
  apply WithBot.coe_injective
  rw [Module.coe_length, Module.coe_length]
  exact Order.krullDim_eq_of_orderIso e

theorem length_self_eq_of_ringEquiv {R : Type*} {R' : Type*} [CommRing R] [CommRing R'] (e : R ≃+* R') :
    Module.length R R = Module.length R' R' :=
  (length_eq_of_orderIso (Ideal.relIsoOfBijective e e.bijective)).symm

noncomputable def restrictScalarsOrderIsoOfSurjective (S T : Type*) [CommRing S] [CommRing T] [Algebra S T]
    (N : Type*) [AddCommGroup N] [Module T N] [Module S N] [IsScalarTower S T N]
    (h : Function.Surjective (algebraMap S T)) : Submodule T N ≃o Submodule S N where
  toFun p := p.restrictScalars S
  invFun p :=
    { carrier := p
      add_mem' := p.add_mem
      zero_mem' := p.zero_mem
      smul_mem' := fun t n hn => by
        obtain ⟨s, rfl⟩ := h t
        rw [algebraMap_smul]
        exact p.smul_mem s hn }
  left_inv p := by ext; rfl
  right_inv p := by ext; rfl
  map_rel_iff' := Iff.rfl

theorem length_eq_of_surjective_algebraMap (S T : Type*) [CommRing S] [CommRing T] [Algebra S T]
    (N : Type*) [AddCommGroup N] [Module T N] [Module S N] [IsScalarTower S T N]
    (h : Function.Surjective (algebraMap S T)) : Module.length S N = Module.length T N :=
  (length_eq_of_orderIso (restrictScalarsOrderIsoOfSurjective S T N h)).symm

theorem length_localization_atPrime_eq_of_isLocalization
    (B : Type u) [CommRing B] (S : Submonoid B) (A : Type v) [CommRing A] [Algebra B A] [IsLocalization S A]
    (𝔪 : Ideal A) [𝔪.IsPrime] :
    Module.length (Localization.AtPrime 𝔪) (Localization.AtPrime 𝔪) =
      Module.length (Localization.AtPrime (𝔪.comap (algebraMap B A))) (Localization.AtPrime (𝔪.comap (algebraMap B A))) := by
  haveI : IsLocalization.AtPrime (Localization.AtPrime 𝔪) (𝔪.comap (algebraMap B A)) :=
    IsLocalization.isLocalization_isLocalization_atPrime_isLocalization S (Localization.AtPrime 𝔪) 𝔪
  exact length_self_eq_of_ringEquiv
    (IsLocalization.algEquiv (𝔪.comap (algebraMap B A)).primeCompl (Localization.AtPrime 𝔪)
      (Localization.AtPrime (𝔪.comap (algebraMap B A)))).toRingEquiv

theorem length_localizedModule_quotient_eq_length_localization
    (R : Type u) [CommRing R] (I : Ideal R) (Q : Ideal (R ⧸ I)) [Q.IsPrime] :
    Module.length (Localization.AtPrime (Q.comap (Ideal.Quotient.mk I)))
        (LocalizedModule (Q.comap (Ideal.Quotient.mk I)).primeCompl (R ⧸ I)) =
      Module.length (Localization.AtPrime Q) (Localization.AtPrime Q) := by
  set P : Ideal R := Q.comap (Ideal.Quotient.mk I) with hP

  have hS : Algebra.algebraMapSubmonoid (R ⧸ I) P.primeCompl = Q.primeCompl := by
    ext z
    constructor
    · rintro ⟨s, hs, rfl⟩
      exact hs
    · intro hz
      obtain ⟨s, rfl⟩ := Ideal.Quotient.mk_surjective z
      exact ⟨s, hz, rfl⟩

  haveI : IsLocalization (Algebra.algebraMapSubmonoid (R ⧸ I) P.primeCompl) (Localization.AtPrime Q) := by
    rw [hS]; infer_instance
  haveI hloc : IsLocalizedModule P.primeCompl
      (IsScalarTower.toAlgHom R (R ⧸ I) (Localization.AtPrime Q)).toLinearMap :=
    isLocalizedModule_iff_isLocalization.mpr inferInstance
  let e₀ : LocalizedModule P.primeCompl (R ⧸ I) ≃ₗ[R] Localization.AtPrime Q :=
    IsLocalizedModule.iso P.primeCompl (IsScalarTower.toAlgHom R (R ⧸ I) (Localization.AtPrime Q)).toLinearMap

  let φ : Localization.AtPrime P →+* Localization.AtPrime Q :=
    Localization.localRingHom P Q (Ideal.Quotient.mk I) hP
  letI : Algebra (Localization.AtPrime P) (Localization.AtPrime Q) := φ.toAlgebra
  haveI : IsScalarTower R (Localization.AtPrime P) (Localization.AtPrime Q) :=
    IsScalarTower.of_algebraMap_eq (fun r => by
      rw [RingHom.algebraMap_toAlgebra]
      change algebraMap (R ⧸ I) (Localization.AtPrime Q) (Ideal.Quotient.mk I r) = φ (algebraMap R _ r)
      rw [Localization.localRingHom_to_map])
  have hφ : Function.Surjective (algebraMap (Localization.AtPrime P) (Localization.AtPrime Q)) := by
    intro z
    obtain ⟨⟨a, s⟩, rfl⟩ := IsLocalization.mk'_surjective Q.primeCompl z
    obtain ⟨a', ha'⟩ := Ideal.Quotient.mk_surjective a
    obtain ⟨s', hs'⟩ := Ideal.Quotient.mk_surjective (s : R ⧸ I)
    have hs'P : s' ∈ P.primeCompl := by
      change Ideal.Quotient.mk I s' ∉ Q
      rw [hs']; exact s.2
    refine ⟨IsLocalization.mk' _ a' ⟨s', hs'P⟩, ?_⟩
    rw [RingHom.algebraMap_toAlgebra, Localization.localRingHom_mk']
    congr 1
    · exact Subtype.ext hs'
  let e : LocalizedModule P.primeCompl (R ⧸ I) ≃ₗ[Localization.AtPrime P] Localization.AtPrime Q :=
    LinearEquiv.extendScalarsOfIsLocalization P.primeCompl (Localization.AtPrime P) e₀
  rw [e.length_eq]
  exact length_eq_of_surjective_algebraMap _ _ _ hφ

end BranchNorm

open IsLocalRing
open scoped TensorProduct

namespace BranchNorm

attribute [local instance] Algebra.TensorProduct.rightAlgebra

end BranchNorm

namespace BranchNorm
open IsLocalRing
open scoped TensorProduct
attribute [local instance] Algebra.TensorProduct.rightAlgebra

section GenericH1
variable {W : Type u} [CommRing W] [IsDomain W]
variable (R : Type u) [CommRing R] [Algebra W R] (I : Ideal R)

end GenericH1
end BranchNorm

open IsLocalRing Polynomial

open Polynomial

namespace BranchNorm

end BranchNorm

open Polynomial

namespace BranchNorm

scoped instance moduleFinite_localization_atPrime_inst
    {K : Type u} {A : Type v} [Field K] [CommRing A] [Algebra K A] [Module.Finite K A] (m : MaximalSpectrum A) :
    Module.Finite K (Localization.AtPrime m.asIdeal) := by
  haveI : IsArtinianRing A := IsArtinianRing.of_finite K A
  exact Module.Finite.of_surjective
    (IsScalarTower.toAlgHom K A (Localization.AtPrime m.asIdeal)).toLinearMap
    (IsArtinianRing.localization_surjective m.asIdeal.primeCompl _)

end BranchNorm
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_norm_quotient_span_eq_finprod_norm_quotient_pow_length.BranchNorm"

open Polynomial
open scoped TensorProduct

namespace BranchNorm

end BranchNorm
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_norm_quotient_span_eq_finprod_norm_quotient_pow_length.BranchNorm"

open Polynomial IsLocalRing

namespace BranchNorm

end BranchNorm
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_norm_quotient_span_eq_finprod_norm_quotient_pow_length.BranchNorm"

namespace BranchNorm
open IsLocalRing Polynomial
open scoped TensorProduct
attribute [local instance] Algebra.TensorProduct.rightAlgebra

theorem finrank_quotient_tensor_eq_finrank_quotientK
    (K : Type u) [Field K] (W : Type u) [CommRing W] [IsDomain W] [Algebra W K] [IsFractionRing W K] (B : Type u) [CommRing B] [Algebra W B]
    (𝔪 : Ideal (K ⊗[W] B)) [𝔪.IsMaximal]
    [Module.Free W (B ⧸ 𝔪.comap (algebraMap B (K ⊗[W] B)))] :
    Module.finrank K ((K ⊗[W] B) ⧸ 𝔪) =
      Module.finrank W (B ⧸ 𝔪.comap (algebraMap B (K ⊗[W] B))) := by
  set Q : Ideal B := 𝔪.comap (algebraMap B (K ⊗[W] B)) with hQ
  have halg : ∀ b : B, algebraMap B (K ⊗[W] B) b = (1 : K) ⊗ₜ[W] b := fun b => rfl
  haveI : IsLocalization (Algebra.algebraMapSubmonoid B (nonZeroDivisors W)) (K ⊗[W] B) :=
    IsLocalization.tensorRight K (nonZeroDivisors W)
  have h𝔪 : 𝔪 = Q.map (algebraMap B (K ⊗[W] B)) :=
    (IsLocalization.map_comap (Algebra.algebraMapSubmonoid B (nonZeroDivisors W)) (K ⊗[W] B) 𝔪).symm
  let Q' : Submodule W B := Q.restrictScalars W
  let f : K ⊗[W] Q' →ₗ[K] (K ⊗[W] B) := (Q'.subtype).baseChange K
  let g : (K ⊗[W] B) →ₗ[K] K ⊗[W] (B ⧸ Q') := (Q'.mkQ).baseChange K
  have hftmul : ∀ (k : K) (q : Q'), f (k ⊗ₜ q) = k ⊗ₜ (q : B) := fun k q => by
    simp only [f, LinearMap.baseChange_tmul, Submodule.subtype_apply]
  have hgsurj : Function.Surjective g := by
    change Function.Surjective ((Q'.mkQ).baseChange K)
    rw [LinearMap.baseChange_eq_ltensor]
    exact LinearMap.lTensor_surjective _ (Submodule.mkQ_surjective Q')
  have hexact : Function.Exact f g := by
    change Function.Exact ((Q'.subtype).baseChange K) ((Q'.mkQ).baseChange K)
    rw [LinearMap.baseChange_eq_ltensor, LinearMap.baseChange_eq_ltensor]
    exact lTensor_exact K (LinearMap.exact_subtype_mkQ Q') (Submodule.mkQ_surjective Q')
  have hrange : LinearMap.range f = 𝔪.restrictScalars K := by
    apply le_antisymm
    · rintro _ ⟨z, rfl⟩
      induction z using TensorProduct.induction_on with
      | zero => rw [map_zero]; exact Submodule.zero_mem _
      | tmul k q =>
        rw [hftmul, Submodule.restrictScalars_mem]
        have : (k ⊗ₜ[W] (q : B) : K ⊗[W] B) =
            (k ⊗ₜ[W] (1 : B)) * algebraMap B (K ⊗[W] B) q := by
          rw [halg, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
        rw [this]
        exact 𝔪.mul_mem_left _ (Ideal.mem_comap.mp q.2)
      | add x y hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
    · intro x hx
      rw [Submodule.restrictScalars_mem, h𝔪] at hx
      refine Submodule.span_induction ?_ ?_ ?_ ?_ hx
      · rintro _ ⟨q, hq, rfl⟩
        exact ⟨1 ⊗ₜ ⟨q, hq⟩, by rw [hftmul, halg]⟩
      · exact Submodule.zero_mem _
      · intro y z _ _ hy hz; exact Submodule.add_mem _ hy hz
      · intro a y hymem hy
        obtain ⟨z, rfl⟩ := hy
        clear hymem
        rw [smul_eq_mul]
        induction a using TensorProduct.induction_on with
        | zero => rw [zero_mul]; exact Submodule.zero_mem _
        | tmul k b =>
          induction z using TensorProduct.induction_on with
          | zero => rw [map_zero, mul_zero]; exact Submodule.zero_mem _
          | tmul k' q =>
            refine ⟨(k * k') ⊗ₜ ⟨b * q, Q.mul_mem_left b q.2⟩, ?_⟩
            rw [hftmul, hftmul, Algebra.TensorProduct.tmul_mul_tmul]
          | add z₁ z₂ h₁ h₂ => rw [map_add, mul_add]; exact Submodule.add_mem _ h₁ h₂
        | add a₁ a₂ h₁ h₂ => rw [add_mul]; exact Submodule.add_mem _ h₁ h₂
  let e₁ : ((K ⊗[W] B) ⧸ 𝔪) ≃ₗ[K] ((K ⊗[W] B) ⧸ 𝔪.restrictScalars K) :=
    (Submodule.Quotient.restrictScalarsEquiv K 𝔪).symm
  let e₂ : ((K ⊗[W] B) ⧸ 𝔪.restrictScalars K) ≃ₗ[K]
      ((K ⊗[W] B) ⧸ LinearMap.ker g) :=
    Submodule.quotEquivOfEq _ _ (by rw [← hrange, hexact.linearMap_ker_eq])
  let e₃ : ((K ⊗[W] B) ⧸ LinearMap.ker g) ≃ₗ[K] K ⊗[W] (B ⧸ Q') :=
    g.quotKerEquivOfSurjective hgsurj
  let e₄ : (B ⧸ Q') ≃ₗ[W] (B ⧸ Q) := Submodule.Quotient.restrictScalarsEquiv W Q
  haveI : Module.Free W (B ⧸ Q') := Module.Free.of_equiv e₄.symm
  rw [(e₁.trans (e₂.trans e₃)).finrank_eq, Module.finrank_baseChange, e₄.finrank_eq]

attribute [local instance] Algebra.TensorProduct.rightAlgebra

section GenericH1K
variable {W : Type u} [CommRing W] [IsDomain W]
variable (K : Type u) [Field K] [Algebra W K] [IsFractionRing W K]
variable (R : Type u) [CommRing R] [Algebra W R] (I : Ideal R)

noncomputable def primeOfMaxK (𝔪 : MaximalSpectrum (K ⊗[W] (R ⧸ I))) : PrimeSpectrum R :=
  ⟨(𝔪.asIdeal.comap (algebraMap (R ⧸ I) (K ⊗[W] (R ⧸ I)))).comap (Ideal.Quotient.mk I), by
    haveI := 𝔪.isMaximal.isPrime
    exact inferInstance⟩

theorem primeOfMaxK_asIdeal (𝔪 : MaximalSpectrum (K ⊗[W] (R ⧸ I))) :
    (primeOfMaxK K R I 𝔪).asIdeal =
      (𝔪.asIdeal.comap (algebraMap (R ⧸ I) (K ⊗[W] (R ⧸ I)))).comap (Ideal.Quotient.mk I) := rfl

theorem primeOfMaxK_injective : Function.Injective (primeOfMaxK (W := W) K R I) := by
  haveI : IsLocalization (Algebra.algebraMapSubmonoid (R ⧸ I) (nonZeroDivisors W)) (K ⊗[W] (R ⧸ I)) :=
    IsLocalization.tensorRight K (nonZeroDivisors W)
  intro 𝔪₁ 𝔪₂ h
  have h1 := congrArg (fun P : PrimeSpectrum R => (P.asIdeal.map (Ideal.Quotient.mk I)).map
    (algebraMap (R ⧸ I) (K ⊗[W] (R ⧸ I)))) h
  simp only [primeOfMaxK_asIdeal, Ideal.map_comap_of_surjective _ Ideal.Quotient.mk_surjective,
    IsLocalization.map_under (Algebra.algebraMapSubmonoid (R ⧸ I) (nonZeroDivisors W))] at h1
  cases 𝔪₁; cases 𝔪₂; simp only at h1; subst h1; rfl

theorem le_primeOfMaxK (𝔪 : MaximalSpectrum (K ⊗[W] (R ⧸ I))) : I ≤ (primeOfMaxK K R I 𝔪).asIdeal := by
  intro y hy
  rw [primeOfMaxK_asIdeal, Ideal.mem_comap, Ideal.Quotient.eq_zero_iff_mem.mpr hy]
  exact Ideal.zero_mem _

theorem disjoint_primeOfMaxK (𝔪 : MaximalSpectrum (K ⊗[W] (R ⧸ I))) :
    Disjoint (↑(Algebra.algebraMapSubmonoid R (nonZeroDivisors W)) : Set R) ↑(primeOfMaxK K R I 𝔪).asIdeal := by
  haveI : IsLocalization (Algebra.algebraMapSubmonoid (R ⧸ I) (nonZeroDivisors W)) (K ⊗[W] (R ⧸ I)) :=
    IsLocalization.tensorRight K (nonZeroDivisors W)
  rw [Set.disjoint_left]
  intro r hr hrP
  obtain ⟨w, hw, rfl⟩ := Submonoid.mem_map.mp hr
  rw [SetLike.mem_coe, primeOfMaxK_asIdeal, Ideal.mem_comap, Ideal.mem_comap, Ideal.Quotient.mk_algebraMap] at hrP
  have hu : IsUnit (algebraMap (R ⧸ I) (K ⊗[W] (R ⧸ I)) (algebraMap W (R ⧸ I) w)) :=
    IsLocalization.map_units (K ⊗[W] (R ⧸ I))
      ⟨algebraMap W (R ⧸ I) w, Algebra.mem_algebraMapSubmonoid_of_mem ⟨w, hw⟩⟩
  exact 𝔪.isMaximal.ne_top (Ideal.eq_top_of_isUnit_mem _ hrP hu)

theorem mem_range_primeOfMaxK [Module.Finite K (K ⊗[W] (R ⧸ I))]
    (P : PrimeSpectrum R) (hIP : I ≤ P.asIdeal)
    (hdisj : Disjoint (↑(Algebra.algebraMapSubmonoid R (nonZeroDivisors W)) : Set R) ↑P.asIdeal) :
    P ∈ Set.range (primeOfMaxK (W := W) K R I) := by
  classical
  haveI : IsLocalization (Algebra.algebraMapSubmonoid (R ⧸ I) (nonZeroDivisors W)) (K ⊗[W] (R ⧸ I)) :=
    IsLocalization.tensorRight K (nonZeroDivisors W)
  haveI : IsArtinianRing (K ⊗[W] (R ⧸ I)) := IsArtinianRing.of_finite K _
  have hker : RingHom.ker (Ideal.Quotient.mk I) ≤ P.asIdeal := by rw [Ideal.mk_ker]; exact hIP
  haveI hPbar : (P.asIdeal.map (Ideal.Quotient.mk I)).IsPrime :=
    Ideal.map_isPrime_of_surjective Ideal.Quotient.mk_surjective hker
  have hback : (P.asIdeal.map (Ideal.Quotient.mk I)).comap (Ideal.Quotient.mk I) = P.asIdeal := by
    rw [Ideal.comap_map_of_surjective _ Ideal.Quotient.mk_surjective, ← RingHom.ker_eq_comap_bot, Ideal.mk_ker]
    exact sup_eq_left.mpr hIP
  have hdisj' : Disjoint (↑(Algebra.algebraMapSubmonoid (R ⧸ I) (nonZeroDivisors W)) : Set (R ⧸ I))
      ↑(P.asIdeal.map (Ideal.Quotient.mk I)) := by
    rw [Set.disjoint_left]
    intro b hb hbP
    obtain ⟨w, hw, rfl⟩ := Submonoid.mem_map.mp hb
    rw [SetLike.mem_coe, ← Ideal.Quotient.mk_algebraMap, ← Ideal.mem_comap, hback] at hbP
    exact Set.disjoint_left.mp hdisj (Algebra.mem_algebraMapSubmonoid_of_mem ⟨w, hw⟩) hbP
  set 𝔪 : Ideal (K ⊗[W] (R ⧸ I)) :=
    (P.asIdeal.map (Ideal.Quotient.mk I)).map (algebraMap (R ⧸ I) (K ⊗[W] (R ⧸ I))) with h𝔪
  haveI h𝔪p : 𝔪.IsPrime := IsLocalization.isPrime_of_isPrime_disjoint _ _ _ hPbar hdisj'
  haveI h𝔪m : 𝔪.IsMaximal := IsArtinianRing.isMaximal_of_isPrime 𝔪
  refine ⟨⟨𝔪, h𝔪m⟩, ?_⟩
  ext1
  rw [primeOfMaxK_asIdeal]
  change (Ideal.comap (algebraMap (R ⧸ I) _) 𝔪).comap _ = _
  have hunder : Ideal.comap (algebraMap (R ⧸ I) (K ⊗[W] (R ⧸ I))) 𝔪 = P.asIdeal.map (Ideal.Quotient.mk I) :=
    IsLocalization.under_map_of_isPrime_disjoint (Algebra.algebraMapSubmonoid (R ⧸ I) (nonZeroDivisors W)) _ hPbar hdisj'
  rw [hunder, hback]

end GenericH1K
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_norm_quotient_span_eq_finprod_norm_quotient_pow_length.BranchNorm"
section ResidueAlgEquiv

end ResidueAlgEquiv
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_norm_quotient_span_eq_finprod_norm_quotient_pow_length.BranchNorm"
section QuotTensorK
attribute [local instance] Algebra.TensorProduct.rightAlgebra

variable (K : Type u) [Field K] (W : Type u) [CommRing W] [IsDomain W] [Algebra W K] [IsFractionRing W K] (B : Type u) [CommRing B] [Algebra W B]

noncomputable def quotMaxAlgEquivTensorQuotK
    [Module.Finite K (K ⊗[W] B)]
    (𝔪 : Ideal (K ⊗[W] B)) [𝔪.IsMaximal]
    [Module.Free W (B ⧸ 𝔪.comap (algebraMap B (K ⊗[W] B)))]
    [Module.Finite W (B ⧸ 𝔪.comap (algebraMap B (K ⊗[W] B)))] :
    ((K ⊗[W] B) ⧸ 𝔪) ≃ₐ[K]
      K ⊗[W] (B ⧸ 𝔪.comap (algebraMap B (K ⊗[W] B))) := by
  set Q : Ideal B := 𝔪.comap (algebraMap B (K ⊗[W] B)) with hQ
  let g : (K ⊗[W] B) →ₐ[K] K ⊗[W] (B ⧸ Q) :=
    Algebra.TensorProduct.map (AlgHom.id K K) (Ideal.Quotient.mkₐ W Q)
  have hg : ∀ z ∈ 𝔪, g z = 0 := by
    haveI : IsLocalization (Algebra.algebraMapSubmonoid B (nonZeroDivisors W)) (K ⊗[W] B) :=
      IsLocalization.tensorRight K (nonZeroDivisors W)
    have h𝔪 : 𝔪 = Q.map (algebraMap B (K ⊗[W] B)) :=
      (IsLocalization.map_comap (Algebra.algebraMapSubmonoid B (nonZeroDivisors W)) (K ⊗[W] B) 𝔪).symm
    intro z hz
    rw [h𝔪] at hz
    refine Submodule.span_induction ?_ ?_ ?_ ?_ hz
    · rintro _ ⟨q, hq, rfl⟩
      change g ((1 : K) ⊗ₜ[W] q) = 0
      rw [Algebra.TensorProduct.map_tmul, AlgHom.id_apply, Ideal.Quotient.mkₐ_eq_mk,
        Ideal.Quotient.eq_zero_iff_mem.mpr hq, TensorProduct.tmul_zero]
    · exact map_zero g
    · intro y z _ _ hy hz; rw [map_add, hy, hz, add_zero]
    · intro a y _ hy; rw [smul_eq_mul, map_mul, hy, mul_zero]
  let Φ : ((K ⊗[W] B) ⧸ 𝔪) →ₐ[K] K ⊗[W] (B ⧸ Q) :=
    Ideal.Quotient.liftₐ 𝔪 g hg
  have hsurj : Function.Surjective Φ := by
    intro z
    obtain ⟨y, rfl⟩ := Algebra.TensorProduct.map_surjective (AlgHom.id K K)
      (Ideal.Quotient.mkₐ W Q) Function.surjective_id Ideal.Quotient.mk_surjective z
    exact ⟨Ideal.Quotient.mk _ y, rfl⟩
  haveI : Module.Finite K ((K ⊗[W] B) ⧸ 𝔪) :=
    Module.Finite.of_surjective (Ideal.Quotient.mkₐ K 𝔪).toLinearMap Ideal.Quotient.mk_surjective
  have hdim : Module.finrank K ((K ⊗[W] B) ⧸ 𝔪) =
      Module.finrank K (K ⊗[W] (B ⧸ Q)) := by
    rw [finrank_quotient_tensor_eq_finrank_quotientK K W B 𝔪, Module.finrank_baseChange]
  have hinj : Function.Injective Φ :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim (f := Φ.toLinearMap)).mpr hsurj
  exact AlgEquiv.ofBijective Φ ⟨hinj, hsurj⟩

theorem quotMaxAlgEquivTensorQuotK_mk_tmul
    [Module.Finite K (K ⊗[W] B)]
    (𝔪 : Ideal (K ⊗[W] B)) [𝔪.IsMaximal]
    [Module.Free W (B ⧸ 𝔪.comap (algebraMap B (K ⊗[W] B)))]
    [Module.Finite W (B ⧸ 𝔪.comap (algebraMap B (K ⊗[W] B)))] (k : K) (b : B) :
    quotMaxAlgEquivTensorQuotK K W B 𝔪 (Ideal.Quotient.mk 𝔪 (k ⊗ₜ[W] b)) = k ⊗ₜ[W] Ideal.Quotient.mk _ b := by
  change Algebra.TensorProduct.map (AlgHom.id K K) (Ideal.Quotient.mkₐ W _) (k ⊗ₜ b) = _
  rw [Algebra.TensorProduct.map_tmul]
  rfl

end QuotTensorK
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_norm_quotient_span_eq_finprod_norm_quotient_pow_length.BranchNorm"
section ConjLemmas

end ConjLemmas
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_norm_quotient_span_eq_finprod_norm_quotient_pow_length.BranchNorm"
section QuotQuotK
variable {W : Type u} [CommRing W] [IsDomain W]
variable (K : Type u) [Field K] [Algebra W K] [IsFractionRing W K]
variable (R : Type u) [CommRing R] [Algebra W R] (I : Ideal R)
attribute [local instance] Algebra.TensorProduct.rightAlgebra

noncomputable def quotQuotAlgEquivK (𝔪 : MaximalSpectrum (K ⊗[W] (R ⧸ I))) :
    ((R ⧸ I) ⧸ 𝔪.asIdeal.comap (algebraMap (R ⧸ I) (K ⊗[W] (R ⧸ I)))) ≃ₐ[W]
      R ⧸ (primeOfMaxK K R I 𝔪).asIdeal := by
  refine (Ideal.quotientEquivAlgOfEq W ?_).trans (DoubleQuot.quotQuotEquivQuotOfLEₐ W (le_primeOfMaxK K R I 𝔪))
  rw [primeOfMaxK_asIdeal]
  have h1 : Ideal.map (Ideal.Quotient.mkₐ W I)
      ((𝔪.asIdeal.comap (algebraMap (R ⧸ I) (K ⊗[W] (R ⧸ I)))).comap (Ideal.Quotient.mk I)) =
      Ideal.map (Ideal.Quotient.mk I)
      ((𝔪.asIdeal.comap (algebraMap (R ⧸ I) (K ⊗[W] (R ⧸ I)))).comap (Ideal.Quotient.mk I)) := by
    simp only [Ideal.map, Ideal.Quotient.mkₐ_eq_mk]
  rw [h1, Ideal.map_comap_of_surjective _ Ideal.Quotient.mk_surjective]

theorem quotQuotAlgEquivK_mk_mk (𝔪 : MaximalSpectrum (K ⊗[W] (R ⧸ I))) (r : R) :
    quotQuotAlgEquivK K R I 𝔪 (Ideal.Quotient.mk _ (Ideal.Quotient.mk I r)) =
      Ideal.Quotient.mk (primeOfMaxK K R I 𝔪).asIdeal r := by
  unfold quotQuotAlgEquivK
  rw [AlgEquiv.trans_apply, Ideal.quotientEquivAlgOfEq_mk]
  exact DoubleQuot.quotQuotEquivQuotOfLE_quotQuotMk r (le_primeOfMaxK K R I 𝔪)

end QuotQuotK
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_norm_quotient_span_eq_finprod_norm_quotient_pow_length.BranchNorm"
end BranchNorm
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_norm_quotient_span_eq_finprod_norm_quotient_pow_length.BranchNorm"

namespace BranchNorm
open IsLocalRing Polynomial
open scoped TensorProduct

section LocalFactorK
variable {W : Type u} [CommRing W] [IsDomain W]
variable (K : Type u) [Field K] [Algebra W K] [IsFractionRing W K]
variable (R : Type u) [CommRing R] [Algebra W R] (I : Ideal R) (u : R)

end LocalFactorK
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_norm_quotient_span_eq_finprod_norm_quotient_pow_length.BranchNorm"
end BranchNorm
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_norm_quotient_span_eq_finprod_norm_quotient_pow_length.BranchNorm"

namespace BranchNorm
open IsLocalRing Polynomial
open scoped TensorProduct

section HeadsDefs
variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]

variable (W)
variable (R : Type u) [CommRing R] [Algebra W R] (x u : R)

variable {W}
noncomputable def lenAt (P : PrimeSpectrum R) : ℕ :=
  (Module.length (Localization.AtPrime P.asIdeal) (LocalizedModule P.asIdeal.primeCompl (R ⧸ Ideal.span {x}))).toNat

end HeadsDefs
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_norm_quotient_span_eq_finprod_norm_quotient_pow_length.BranchNorm"

section Assembly
variable {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]
variable (R : Type u) [CommRing R] [Algebra W R] (x u : R)

theorem lenAt_primeOfMaxK_eq (K : Type u) [Field K] [Algebra W K] [IsFractionRing W K]
    [Module.Finite K (K ⊗[W] (R ⧸ Ideal.span {x}))]
    (𝔪 : MaximalSpectrum (K ⊗[W] (R ⧸ Ideal.span {x}))) :
    (lenAt R x (primeOfMaxK K R (Ideal.span {x}) 𝔪) : ℕ∞) =
      Module.length (Localization.AtPrime 𝔪.asIdeal) (Localization.AtPrime 𝔪.asIdeal) := by
  letI : Algebra (R ⧸ Ideal.span {x}) (K ⊗[W] (R ⧸ Ideal.span {x})) := Algebra.TensorProduct.rightAlgebra
  haveI : IsLocalization (Algebra.algebraMapSubmonoid (R ⧸ Ideal.span {x}) (nonZeroDivisors W))
      (K ⊗[W] (R ⧸ Ideal.span {x})) := IsLocalization.tensorRight K (nonZeroDivisors W)
  haveI := 𝔪.isMaximal.isPrime
  haveI : IsArtinianRing (K ⊗[W] (R ⧸ Ideal.span {x})) := IsArtinianRing.of_finite K _
  have hlen : Module.length (Localization.AtPrime (primeOfMaxK K R (Ideal.span {x}) 𝔪).asIdeal)
      (LocalizedModule (primeOfMaxK K R (Ideal.span {x}) 𝔪).asIdeal.primeCompl (R ⧸ Ideal.span {x})) =
      Module.length (Localization.AtPrime 𝔪.asIdeal) (Localization.AtPrime 𝔪.asIdeal) := by
    rw [length_localization_atPrime_eq_of_isLocalization (R ⧸ Ideal.span {x})
      (Algebra.algebraMapSubmonoid (R ⧸ Ideal.span {x}) (nonZeroDivisors W)) (K ⊗[W] (R ⧸ Ideal.span {x})) 𝔪.asIdeal]
    exact length_localizedModule_quotient_eq_length_localization R (Ideal.span {x}) _
  have hfin : Module.length (Localization.AtPrime 𝔪.asIdeal) (Localization.AtPrime 𝔪.asIdeal) ≠ ⊤ :=
    Module.length_ne_top
  unfold lenAt
  rw [hlen]
  exact ENat.coe_toNat hfin

end Assembly
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_norm_quotient_span_eq_finprod_norm_quotient_pow_length.BranchNorm"
end BranchNorm
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_norm_quotient_span_eq_finprod_norm_quotient_pow_length.BranchNorm"

namespace BranchNorm

open scoped TensorProduct

theorem algebraMap_norm_eq_norm_one_tmul (W : Type u) [CommRing W] (K : Type v) [CommRing K] [Algebra W K]
    (O : Type w) [CommRing O] [Algebra W O] [Module.Free W O] [Module.Finite W O] (a : O) :
    algebraMap W K (Algebra.norm W a) = Algebra.norm K ((1 : K) ⊗ₜ[W] a : K ⊗[W] O) := by
  rw [Algebra.norm_apply, Algebra.norm_apply, ← LinearMap.det_baseChange (A := K)]
  congr 1
  refine LinearMap.ext fun z => ?_
  induction z using TensorProduct.induction_on with
  | zero => simp
  | tmul l t =>
      rw [LinearMap.baseChange_tmul]
      simp [Algebra.TensorProduct.tmul_mul_tmul]
  | add x y hx hy => rw [map_add, map_add, hx, hy]

private theorem _root_.ModularCurve.UVCrossingModel.algebraMap_eq_const {W : Type u} [CommRing W] (θ w : W) :
    algebraMap W (ModularCurve.UVCrossingModel W θ) w = ModularCurve.UVCrossingModel.const θ w := by
  show Ideal.Quotient.mk _ (algebraMap W (MvPowerSeries (Fin 2) W) w) = _
  rw [MvPowerSeries.algebraMap_apply, Algebra.algebraMap_self, RingHom.id_apply]
  rfl

p2m_alias "P2MW.S_ModularCurve_UVCrossingModel_norm_quotient_span_eq_finprod_norm_quotient_pow_length.ModularCurve.UVCrossingModel.algebraMap_eq_const" "ModularCurve.UVCrossingModel.algebraMap_eq_const"
end BranchNorm
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_norm_quotient_span_eq_finprod_norm_quotient_pow_length.BranchNorm"

open ModularCurve ModularCurve.UVCrossingModel IsLocalRing
open scoped TensorProduct

set_option maxHeartbeats 3200000 in
set_option synthInstance.maxHeartbeats 800000 in
theorem BranchNorm.norm_quotient_span_eq_finprod_norm_quotient_pow_length_of_algebraMap_eq
    {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W]
    (ϖ : W) (hϖ : Irreducible ϖ) (Rg : Type u) [CommRing Rg] [Algebra W Rg] (c : Rg) (hconst : algebraMap W Rg ϖ = c)
    (x : Rg) (hx : x ≠ 0)
    [Module.Free W (Rg ⧸ Ideal.span {x})]
    [Module.Finite W (Rg ⧸ Ideal.span {x})]
    (r : Rg) :
    Algebra.norm W (Ideal.Quotient.mk (Ideal.span {x}) r) =
      ∏ᶠ (Q : PrimeSpectrum Rg)
        (_ : Q.asIdeal ≠ ⊥ ∧ c ∉ Q.asIdeal ∧ x ∈ Q.asIdeal),
        Algebra.norm W (Ideal.Quotient.mk Q.asIdeal r) ^
          (Module.length (Localization.AtPrime Q.asIdeal)
            (LocalizedModule Q.asIdeal.primeCompl (Rg ⧸ Ideal.span {x}))).toNat := by
  classical

  set I : Ideal (Rg) := Ideal.span {x} with hI
  letI : Algebra (Rg ⧸ I) ((FractionRing W) ⊗[W] (Rg ⧸ I)) :=
    Algebra.TensorProduct.rightAlgebra
  haveI : Module.Finite (FractionRing W) ((FractionRing W) ⊗[W] (Rg ⧸ I)) := Module.Finite.base_change W (FractionRing W) _
  haveI : IsArtinianRing ((FractionRing W) ⊗[W] (Rg ⧸ I)) := IsArtinianRing.of_finite (FractionRing W) _
  haveI : Finite (MaximalSpectrum ((FractionRing W) ⊗[W] (Rg ⧸ I))) :=
    IsArtinianRing.instFiniteMaximalSpectrum _
  letI : Fintype (MaximalSpectrum ((FractionRing W) ⊗[W] (Rg ⧸ I))) := Fintype.ofFinite _

  have hrange : Set.range (BranchNorm.primeOfMaxK (W := W) (FractionRing W) (Rg) I) =
      {Q : PrimeSpectrum (Rg) | Q.asIdeal ≠ ⊥ ∧ c ∉ Q.asIdeal ∧ x ∈ Q.asIdeal} := by
    ext Q
    constructor
    · rintro ⟨𝔪, rfl⟩
      have hle := BranchNorm.le_primeOfMaxK (FractionRing W) (Rg) I 𝔪
      have hdisj := BranchNorm.disjoint_primeOfMaxK (FractionRing W) (Rg) I 𝔪
      have hxQ : x ∈ (BranchNorm.primeOfMaxK (FractionRing W) (Rg) I 𝔪).asIdeal :=
        hle (Ideal.subset_span rfl)
      refine ⟨fun h => hx ?_, ?_, hxQ⟩
      · rw [h] at hxQ; exact (Ideal.mem_bot).1 hxQ
      · intro hmem
        refine Set.disjoint_left.1 hdisj ?_ hmem
        rw [← hconst]
        exact Algebra.mem_algebraMapSubmonoid_of_mem ⟨ϖ, mem_nonZeroDivisors_of_ne_zero hϖ.ne_zero⟩
    · rintro ⟨-, hϖQ, hxQ⟩
      refine BranchNorm.mem_range_primeOfMaxK (FractionRing W) (Rg) I Q ((Ideal.span_singleton_le_iff_mem _).2 hxQ) ?_
      rw [Set.disjoint_left]
      rintro z hz hzQ
      obtain ⟨w, hw, rfl⟩ := Submonoid.mem_map.mp hz
      have hw0 : (w : W) ≠ 0 := nonZeroDivisors.ne_zero hw
      obtain ⟨n, u, hwu⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible hw0 hϖ
      haveI := Q.isPrime
      have hmem : algebraMap W (Rg) (u : W) * c ^ n ∈ Q.asIdeal := by
        rw [← hconst, ← map_pow, ← map_mul, ← hwu]; exact hzQ
      rcases Q.isPrime.mem_or_mem hmem with h | h
      · exact Q.isPrime.ne_top (Ideal.eq_top_of_isUnit_mem _ h ((Units.isUnit u).map _))
      · exact hϖQ (Q.isPrime.mem_of_pow_mem n h)

  have hff : ∀ 𝔪 : MaximalSpectrum ((FractionRing W) ⊗[W] (Rg ⧸ I)),
      Module.Finite W (Rg ⧸ (BranchNorm.primeOfMaxK (FractionRing W) _ I 𝔪).asIdeal) ∧
        Module.Free W (Rg ⧸ (BranchNorm.primeOfMaxK (FractionRing W) _ I 𝔪).asIdeal) := by
    intro 𝔪
    set P := BranchNorm.primeOfMaxK (FractionRing W) (Rg) I 𝔪 with hP
    have hle := BranchNorm.le_primeOfMaxK (FractionRing W) (Rg) I 𝔪
    have hdisj := BranchNorm.disjoint_primeOfMaxK (FractionRing W) (Rg) I 𝔪
    haveI := P.isPrime
    haveI hfin : Module.Finite W (Rg ⧸ P.asIdeal) :=
      Module.Finite.of_surjective (Ideal.Quotient.factorₐ W hle).toLinearMap (Ideal.Quotient.factor_surjective hle)
    have hinj : Function.Injective (algebraMap W (Rg ⧸ P.asIdeal)) := by
      rw [injective_iff_map_eq_zero]
      intro w hw
      by_contra hw0
      rw [IsScalarTower.algebraMap_apply W (Rg) (Rg ⧸ P.asIdeal),
        Ideal.Quotient.algebraMap_eq, Ideal.Quotient.eq_zero_iff_mem] at hw
      exact Set.disjoint_left.1 hdisj
        (Algebra.mem_algebraMapSubmonoid_of_mem ⟨w, mem_nonZeroDivisors_of_ne_zero hw0⟩) hw
    haveI : Module.IsTorsionFree W (Rg ⧸ P.asIdeal) :=
      (Module.isTorsionFree_iff_algebraMap_injective).mpr hinj
    exact ⟨hfin, Module.free_of_finite_type_torsion_free'⟩

  apply IsFractionRing.injective W (FractionRing W)
  change algebraMap W (FractionRing W) _ = algebraMap W (FractionRing W) (∏ᶠ Q ∈ {Q : PrimeSpectrum (Rg) |
      Q.asIdeal ≠ ⊥ ∧ c ∉ Q.asIdeal ∧ x ∈ Q.asIdeal}, _)
  rw [← hrange, finprod_mem_range (BranchNorm.primeOfMaxK_injective (FractionRing W) _ I), finprod_eq_prod_of_fintype, map_prod,
    BranchNorm.algebraMap_norm_eq_norm_one_tmul W (FractionRing W) _ (Ideal.Quotient.mk I r),
    Algebra.norm_eq_finprod_norm_quotient_pow_length (FractionRing W) ((FractionRing W) ⊗[W] (Rg ⧸ I)),
    finprod_eq_prod_of_fintype]
  refine Finset.prod_congr rfl fun 𝔪 _ => ?_
  haveI := (hff 𝔪).1
  haveI := (hff 𝔪).2
  haveI h𝔪max : 𝔪.asIdeal.IsMaximal := 𝔪.isMaximal

  have hlen : (Module.length (Localization.AtPrime (BranchNorm.primeOfMaxK (FractionRing W) _ I 𝔪).asIdeal)
      (LocalizedModule (BranchNorm.primeOfMaxK (FractionRing W) _ I 𝔪).asIdeal.primeCompl (Rg ⧸ I))).toNat =
      (Module.length (Localization.AtPrime 𝔪.asIdeal) (Localization.AtPrime 𝔪.asIdeal)).toNat := by
    have h := BranchNorm.lenAt_primeOfMaxK_eq (Rg) x (FractionRing W) 𝔪
    unfold BranchNorm.lenAt at h
    rw [← h, ENat.toNat_coe]
  rw [map_pow, hlen]
  congr 1

  haveI : Module.Finite W ((Rg ⧸ I) ⧸ 𝔪.asIdeal.comap (algebraMap _ ((FractionRing W) ⊗[W] (Rg ⧸ I)))) :=
    Module.Finite.equiv (BranchNorm.quotQuotAlgEquivK (FractionRing W) _ I 𝔪).toLinearEquiv.symm
  haveI : Module.Free W ((Rg ⧸ I) ⧸ 𝔪.asIdeal.comap (algebraMap _ ((FractionRing W) ⊗[W] (Rg ⧸ I)))) :=
    Module.Free.of_equiv (BranchNorm.quotQuotAlgEquivK (FractionRing W) _ I 𝔪).toLinearEquiv.symm
  let Ψ : (((FractionRing W) ⊗[W] (Rg ⧸ I)) ⧸ 𝔪.asIdeal) ≃ₐ[(FractionRing W)]
      (FractionRing W) ⊗[W] (Rg ⧸ (BranchNorm.primeOfMaxK (FractionRing W) _ I 𝔪).asIdeal) :=
    (BranchNorm.quotMaxAlgEquivTensorQuotK (FractionRing W) W (Rg ⧸ I) 𝔪.asIdeal).trans
      (Algebra.TensorProduct.congr AlgEquiv.refl (BranchNorm.quotQuotAlgEquivK (FractionRing W) _ I 𝔪))
  have hΨ : Ψ (Ideal.Quotient.mk 𝔪.asIdeal ((1 : (FractionRing W)) ⊗ₜ[W] Ideal.Quotient.mk I r)) =
      (1 : (FractionRing W)) ⊗ₜ[W] Ideal.Quotient.mk (BranchNorm.primeOfMaxK (FractionRing W) _ I 𝔪).asIdeal r := by
    change (Algebra.TensorProduct.congr AlgEquiv.refl (BranchNorm.quotQuotAlgEquivK (FractionRing W) _ I 𝔪))
      (BranchNorm.quotMaxAlgEquivTensorQuotK (FractionRing W) W (Rg ⧸ I) 𝔪.asIdeal
        (Ideal.Quotient.mk 𝔪.asIdeal ((1 : (FractionRing W)) ⊗ₜ[W] Ideal.Quotient.mk I r))) = _
    rw [BranchNorm.quotMaxAlgEquivTensorQuotK_mk_tmul, Algebra.TensorProduct.congr_apply, Algebra.TensorProduct.map_tmul]
    change (1 : (FractionRing W)) ⊗ₜ[W] BranchNorm.quotQuotAlgEquivK (FractionRing W) _ I 𝔪 (Ideal.Quotient.mk _ (Ideal.Quotient.mk I r)) = _
    rw [BranchNorm.quotQuotAlgEquivK_mk_mk]
  rw [BranchNorm.algebraMap_norm_eq_norm_one_tmul W (FractionRing W) _ (Ideal.Quotient.mk _ r), ← hΨ, Algebra.norm_eq_of_algEquiv]

theorem solution
    {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (maximalIdeal W) W]
    (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0)
    [Module.Free W (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x})]
    [Module.Finite W (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x})]
    (r : UVCrossingModel W (ϖ ^ e)) :
    Algebra.norm W (Ideal.Quotient.mk (Ideal.span {x}) r) =
      ∏ᶠ (Q : PrimeSpectrum (UVCrossingModel W (ϖ ^ e)))
        (_ : Q.asIdeal ≠ ⊥ ∧ const (ϖ ^ e) ϖ ∉ Q.asIdeal ∧ x ∈ Q.asIdeal),
        Algebra.norm W (Ideal.Quotient.mk Q.asIdeal r) ^
          (Module.length (Localization.AtPrime Q.asIdeal)
            (LocalizedModule Q.asIdeal.primeCompl (UVCrossingModel W (ϖ ^ e) ⧸ Ideal.span {x}))).toNat :=
  BranchNorm.norm_quotient_span_eq_finprod_norm_quotient_pow_length_of_algebraMap_eq ϖ hϖ (UVCrossingModel W (ϖ ^ e))
    (const (ϖ ^ e) ϖ) (algebraMap_eq_const _ _) x hx r
