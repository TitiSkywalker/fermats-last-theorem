module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_ProjSpace
public import Definitions.Def_AlgebraicGeometry_ProjSpaceCover
public import Definitions.Def_AlgebraicGeometry_ProjTwistDatum
public import Definitions.Def_AlgebraicGeometry_HilbertFunctor
public import Definitions.Def_Nat_MacaulayPow
public import P2M.Sol.S_MvPolynomial_exists_finset_sum_mul_eq_of_isHomogeneous_of_mem_span
public import P2M.Sol.S_AlgebraicGeometry_ProjSpace_awayToSection_mk_mem_span_iff_exists_X_pow_mul_mem
public import Theorems.Thm_AlgebraicGeometry_ProjSpace_exists_idealSheafData_ideal_basicOpen_eq_span
public import Theorems.Thm_AlgebraicGeometry_ProjSpace_eq_ker_of_ideal_basicOpen_eq_span_of_isClosedImmersion
public import Theorems.Thm_MvPolynomial_mem_of_forall_exists_X_pow_mul_mem_of_finrank_piece_succ_eq_macaulayPow
public import Theorems.Thm_MvPolynomial_exists_span_monomial_finrank_piece_eq_and_finrank_piece_succ_eq_macaulayPow
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_ProjSpace_mem_span_sup_linearForm_iff_forall_app_eq_zero_of_maximal_growth

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry MvPolynomial AlgebraicGeometry.HilbertFunctor

attribute [local instance] MvPolynomial.gradedAlgebra

noncomputable section

namespace RM2CSOL

section ChartIdeal

variable {A : Type} [CommRing A] {n : ℕ}

local notation "𝒜" => MvPolynomial.homogeneousSubmodule (Fin (n + 1)) A

def xpow (i : Fin (n + 1)) (d : ℕ) : ↥(homogeneousSubmodule (Fin (n + 1)) A d) :=
  ⟨MvPolynomial.X i ^ d, (MvPolynomial.mem_homogeneousSubmodule d _).mpr (MvPolynomial.isHomogeneous_X_pow i d)⟩

def frac (i : Fin (n + 1)) (d : ℕ) (F : ↥(homogeneousSubmodule (Fin (n + 1)) A d)) :
    HomogeneousLocalization.Away 𝒜 (MvPolynomial.X i) :=
  HomogeneousLocalization.mk
    { deg := d
      num := F
      den := xpow (A := A) i d
      den_mem := ⟨d, rfl⟩ }

theorem frac_add (i : Fin (n + 1)) (d : ℕ) (F G : ↥(homogeneousSubmodule (Fin (n + 1)) A d)) :
    frac i d (F + G) = frac i d F + frac i d G := by
  apply HomogeneousLocalization.val_injective
  simp only [frac, HomogeneousLocalization.val_mk, HomogeneousLocalization.val_add, Submodule.coe_add]
  rw [Localization.add_mk_self]

def comp (d : ℕ) (p : MvPolynomial (Fin (n + 1)) A) : ↥(homogeneousSubmodule (Fin (n + 1)) A d) :=
  ⟨homogeneousComponent d p, homogeneousComponent_mem d p⟩

theorem coe_decompose (φ : MvPolynomial (Fin (n + 1)) A) (i : ℕ) :
    ((DirectSum.decompose 𝒜 φ) i : MvPolynomial (Fin (n + 1)) A) = homogeneousComponent i φ :=
  MvPolynomial.decomposition.decompose'_apply φ i

end ChartIdeal

section Alg

variable {K : Type} [Field K] {n : ℕ}

theorem hcomp_mem_of_homogeneousIdeal {I : Ideal (MvPolynomial (Fin (n + 1)) K)}
    (hI : I.IsHomogeneous (homogeneousSubmodule (Fin (n + 1)) K)) {p : MvPolynomial (Fin (n + 1)) K}
    (hp : p ∈ I) (e : ℕ) : homogeneousComponent e p ∈ I := by
  have h := hI e hp
  rwa [coe_decompose] at h

theorem isHomogeneous_span {s : Set (MvPolynomial (Fin (n + 1)) K)}
    (hs : ∀ p ∈ s, ∃ e : ℕ, p.IsHomogeneous e) :
    (Ideal.span s).IsHomogeneous (homogeneousSubmodule (Fin (n + 1)) K) :=
  Ideal.homogeneous_span _ s fun p hp => by
    obtain ⟨e, he⟩ := hs p hp
    exact ⟨e, (mem_homogeneousSubmodule e p).mpr he⟩

def ell (a : Fin (n + 1) → K) : MvPolynomial (Fin (n + 1)) K :=
  ∑ j : Fin (n + 1), MvPolynomial.C (a j) * MvPolynomial.X j

theorem ell_isHomogeneous (a : Fin (n + 1) → K) : (ell a).IsHomogeneous 1 := by
  unfold ell
  refine IsHomogeneous.sum _ _ _ fun j _ => ?_
  exact (isHomogeneous_C _ (a j)).mul (isHomogeneous_X K j)

theorem mem_span_monomial_of_isHomogeneous {c : MvPolynomial (Fin (n + 1)) K} {r t : ℕ}
    (hc : c.IsHomogeneous r) (ht : t ≤ r) :
    c ∈ Ideal.span ((fun μ => monomial μ (1 : K)) '' {μ : Fin (n + 1) →₀ ℕ | μ.degree = t}) := by
  rw [mem_ideal_span_monomial_image]
  intro xi hxi
  have hdeg : xi.degree = r := by
    have h := hc (mem_support_iff.mp hxi)
    rw [Finsupp.degree_eq_weight_one]
    exact h
  obtain ⟨g, hg, hgd⟩ := Finsupp.exists_le_degree_eq xi t (hdeg ▸ ht)
  exact ⟨g, hgd, hg⟩

theorem mem_span_homogPart {m : ℕ} (hm : 1 ≤ m) {s : Set (MvPolynomial (Fin (n + 1)) K)}
    (hs : ∀ p ∈ s, p.IsHomogeneous m) (ℓ : MvPolynomial (Fin (n + 1)) K) (hℓ : ℓ.IsHomogeneous 1)
    {G : MvPolynomial (Fin (n + 1)) K} {e : ℕ} (hG : G.IsHomogeneous e) (he : m ≤ e)
    (hGK : G ∈ Ideal.span s ⊔ Ideal.span {ℓ}) :
    G ∈ Ideal.span {f | f ∈ Ideal.span s ⊔ Ideal.span {ℓ} ∧ f.IsHomogeneous m} := by
  classical
  have hK : Ideal.span s ⊔ Ideal.span {ℓ} = Ideal.span (s ∪ {ℓ}) := (Submodule.span_union _ _).symm
  have hgen : ∀ g ∈ s ∪ {ℓ}, ∃ e : ℕ, g.IsHomogeneous e := by
    rintro g (hg | hg)
    · exact ⟨m, hs g hg⟩
    · exact ⟨1, by rw [Set.mem_singleton_iff.mp hg]; exact hℓ⟩
  rw [hK] at hGK
  obtain ⟨t, dg, c, hts, hprop, rfl⟩ :=
    MvPolynomial.exists_finset_sum_mul_eq_of_isHomogeneous_of_mem_span (s ∪ {ℓ}) hgen hG hGK
  refine Submodule.sum_mem _ fun g hg => ?_
  obtain ⟨hdle, hghom, hchom⟩ := hprop g hg
  by_cases hg0 : g = 0
  · rw [hg0, mul_zero]; exact Submodule.zero_mem _

  have hgK : g ∈ Ideal.span s ⊔ Ideal.span {ℓ} := by
    rw [hK]; exact Ideal.subset_span (hts hg)
  have hdgm : dg g ≤ m := by
    rcases hts hg with hgs | hgl
    · exact (hghom.inj_right (hs g hgs) hg0).le
    · rw [Set.mem_singleton_iff] at hgl
      have h1 : dg g = 1 := hghom.inj_right (hgl ▸ hℓ) hg0
      omega

  have hcmem := mem_span_monomial_of_isHomogeneous hchom (Nat.sub_le_sub_right he (dg g))

  refine Submodule.span_induction (p := fun x _ => x * g ∈ Ideal.span
      {f | f ∈ Ideal.span s ⊔ Ideal.span {ℓ} ∧ f.IsHomogeneous m}) ?_ ?_ ?_ ?_ hcmem
  · rintro _ ⟨μ, hμ, rfl⟩
    apply Ideal.subset_span
    refine ⟨Ideal.mul_mem_left _ _ hgK, ?_⟩
    have hmono : (monomial μ (1 : K)).IsHomogeneous (m - dg g) := isHomogeneous_monomial _ hμ
    have := hmono.mul hghom
    rwa [Nat.sub_add_cancel hdgm] at this
  · show (0 : MvPolynomial (Fin (n + 1)) K) * g ∈ _
    rw [zero_mul]; exact Submodule.zero_mem _
  · intro x y _ _ hx hy
    show (x + y) * g ∈ _
    rw [add_mul]; exact Submodule.add_mem _ hx hy
  · intro r x _ hx
    show (r • x) * g ∈ _
    rw [smul_eq_mul, mul_assoc]; exact Ideal.mul_mem_left _ _ hx

end Alg

end RM2CSOL

open RM2CSOL in

theorem solution
    (n m : ℕ) (hm : 1 ≤ m) (k : Type) [Field k]
    (J : Ideal (MvPolynomial (Fin (n + 1)) k))
    (hJ : ∃ s : Set (MvPolynomial (Fin (n + 1)) k), (∀ p ∈ s, p.IsHomogeneous m) ∧ J = Ideal.span s)
    (Zk : Scheme.{0}) (ιk : Zk ⟶ Proj (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k)) [IsClosedImmersion ιk]
    (hZ : (∀ (d : ℕ), m ≤ d → ∀ (F : MvPolynomial (Fin (n + 1)) k) (hF : F.IsHomogeneous d),
        (F ∈ J ↔ ∀ i : Fin (n + 1), (ιk.app (Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k) (MvPolynomial.X i))
              (Proj.awayToSection (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k) (MvPolynomial.X i)
                (HomogeneousLocalization.mk
                  { deg := d
                    num := ⟨F, (MvPolynomial.mem_homogeneousSubmodule d F).mpr hF⟩
                    den := ⟨MvPolynomial.X i ^ d, (MvPolynomial.mem_homogeneousSubmodule d _).mpr
                      (MvPolynomial.isHomogeneous_X_pow i d)⟩
                    den_mem := ⟨d, rfl⟩ }))) = 0)))
    (a : Fin (n + 1) → k)
    (hgrowth' :
      let J' : Ideal (MvPolynomial (Fin (n + 1)) k) :=
        Ideal.span {f | f ∈ J ⊔ Ideal.span {(∑ j : Fin (n + 1), MvPolynomial.C (a j) * MvPolynomial.X j)} ∧ f.IsHomogeneous m}
      Module.finrank k (piece J' (m + 1)) = Nat.macaulayPow m (Module.finrank k (piece J' m))) :
    ∀ (𝓘ℓ : (Proj (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k)).IdealSheafData),
        (∀ i : Fin (n + 1),
        𝓘ℓ.ideal ⟨Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k) (MvPolynomial.X i),
          Proj.isAffineOpen_basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k) (MvPolynomial.X i) (ProjSpace.X_mem_one k n i) one_pos⟩ =
        Ideal.span { s | ∃ (d : ℕ) (G : MvPolynomial (Fin (n + 1)) k) (hG : G.IsHomogeneous d),
          G ∈ Ideal.span {(∑ j : Fin (n + 1), MvPolynomial.C (a j) * MvPolynomial.X j)} ∧
          s = Proj.awayToSection (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k) (MvPolynomial.X i)
              (HomogeneousLocalization.mk
                { deg := d
                  num := ⟨G, (MvPolynomial.mem_homogeneousSubmodule d G).mpr hG⟩
                  den := ⟨MvPolynomial.X i ^ d, (MvPolynomial.mem_homogeneousSubmodule d _).mpr (MvPolynomial.isHomogeneous_X_pow i d)⟩
                  den_mem := ⟨d, rfl⟩ }) }) →
        ∀ (Z' : Scheme.{0}) (ι' : Z' ⟶ Proj (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k)) [IsClosedImmersion ι'],
          ι'.ker = ιk.ker ⊔ 𝓘ℓ →
          let J' : Ideal (MvPolynomial (Fin (n + 1)) k) :=
            Ideal.span {f | f ∈ J ⊔ Ideal.span {(∑ j : Fin (n + 1), MvPolynomial.C (a j) * MvPolynomial.X j)} ∧ f.IsHomogeneous m}
          (∀ (d : ℕ), m ≤ d → ∀ (F : MvPolynomial (Fin (n + 1)) k) (hF : F.IsHomogeneous d),
        (F ∈ J' ↔ ∀ i : Fin (n + 1), (ι'.app (Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k) (MvPolynomial.X i))
              (Proj.awayToSection (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k) (MvPolynomial.X i)
                (HomogeneousLocalization.mk
                  { deg := d
                    num := ⟨F, (MvPolynomial.mem_homogeneousSubmodule d F).mpr hF⟩
                    den := ⟨MvPolynomial.X i ^ d, (MvPolynomial.mem_homogeneousSubmodule d _).mpr
                      (MvPolynomial.isHomogeneous_X_pow i d)⟩
                    den_mem := ⟨d, rfl⟩ }))) = 0)) := by
  classical
  intro 𝓘ℓ h𝓘ℓ Z' ι' _ hker
  dsimp only
  dsimp only at hgrowth'
  obtain ⟨s, hs, rfl⟩ := hJ
  intro d hd F hF

  set ℓ : MvPolynomial (Fin (n + 1)) k := ∑ j : Fin (n + 1), MvPolynomial.C (a j) * MvPolynomial.X j with hℓ
  have hℓ1 : ℓ.IsHomogeneous 1 := ell_isHomogeneous a
  let U : Fin (n + 1) → (Proj (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k)).affineOpens := fun i =>
    ⟨Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k) (MvPolynomial.X i),
      Proj.isAffineOpen_basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k) (MvPolynomial.X i)
        (ProjSpace.X_mem_one k n i) one_pos⟩
  have hJhom : (Ideal.span s).IsHomogeneous (homogeneousSubmodule (Fin (n + 1)) k) :=
    isHomogeneous_span fun p hp => ⟨m, hs p hp⟩
  have hLhom : (Ideal.span {ℓ}).IsHomogeneous (homogeneousSubmodule (Fin (n + 1)) k) :=
    isHomogeneous_span fun p hp => ⟨1, by rw [Set.mem_singleton_iff.mp hp]; exact hℓ1⟩

  have memker : ∀ (i : Fin (n + 1)) (x : Γ(Proj (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k),
      Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k) (MvPolynomial.X i))),
      ι'.app (Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k) (MvPolynomial.X i)) x = 0 ↔
        x ∈ ιk.ker.ideal (U i) ⊔ 𝓘ℓ.ideal (U i) := by
    intro i x
    have h1 : ι'.ker.ideal (U i) = RingHom.ker (ι'.app (U i)).hom := Scheme.Hom.ker_apply ι' (U i)
    rw [hker] at h1
    constructor
    · intro hx
      have hx' : x ∈ RingHom.ker (ι'.app (U i)).hom := hx
      rw [← h1] at hx'
      exact hx'
    · intro hx
      have hx' : x ∈ (ιk.ker ⊔ 𝓘ℓ).ideal (U i) := hx
      rw [h1] at hx'
      exact hx'
  have memkerZ : ∀ (i : Fin (n + 1)) (x : Γ(Proj (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k),
      Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k) (MvPolynomial.X i))),
      ιk.app (Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k) (MvPolynomial.X i)) x = 0 ↔
        x ∈ ιk.ker.ideal (U i) := by
    intro i x
    rw [Scheme.Hom.ker_apply ιk (U i)]
    exact Iff.rfl
  constructor
  ·
    intro hFJ' i
    have hFK : F ∈ Ideal.span s ⊔ Ideal.span {ℓ} := Ideal.span_le.mpr (fun f hf => hf.1) hFJ'
    obtain ⟨p, hp, q, hq, hpq⟩ := Submodule.mem_sup.mp hFK
    have hFeq : F = homogeneousComponent d p + homogeneousComponent d q := by
      rw [← map_add, hpq, homogeneousComponent_of_mem ((mem_homogeneousSubmodule d F).mpr hF), if_pos rfl]
    have hp' : homogeneousComponent d p ∈ Ideal.span s := hcomp_mem_of_homogeneousIdeal hJhom hp d
    have hq' : homogeneousComponent d q ∈ Ideal.span {ℓ} := hcomp_mem_of_homogeneousIdeal hLhom hq d
    have hsplit : (⟨F, (MvPolynomial.mem_homogeneousSubmodule d F).mpr hF⟩ :
        ↥(homogeneousSubmodule (Fin (n + 1)) k d)) =
        ⟨homogeneousComponent d p, homogeneousComponent_mem d p⟩ +
          ⟨homogeneousComponent d q, homogeneousComponent_mem d q⟩ := Subtype.ext hFeq
    show (ι'.app (Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k) (MvPolynomial.X i)))
      ((Proj.awayToSection (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k) (MvPolynomial.X i))
        (frac i d ⟨F, (MvPolynomial.mem_homogeneousSubmodule d F).mpr hF⟩)) = 0
    rw [hsplit, frac_add, map_add, map_add]
    have hpmem : (Proj.awayToSection (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k) (MvPolynomial.X i))
        (frac i d ⟨homogeneousComponent d p, homogeneousComponent_mem d p⟩) ∈
          ιk.ker.ideal (U i) ⊔ 𝓘ℓ.ideal (U i) := by
      apply Submodule.mem_sup_left
      exact (memkerZ i _).mp ((hZ d hd (homogeneousComponent d p) (homogeneousComponent_isHomogeneous d p)).mp hp' i)
    have hqmem : (Proj.awayToSection (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k) (MvPolynomial.X i))
        (frac i d ⟨homogeneousComponent d q, homogeneousComponent_mem d q⟩) ∈
          ιk.ker.ideal (U i) ⊔ 𝓘ℓ.ideal (U i) := by
      apply Submodule.mem_sup_right
      rw [h𝓘ℓ i]
      exact Ideal.subset_span ⟨d, homogeneousComponent d q, homogeneousComponent_isHomogeneous d q, hq', rfl⟩
    rw [(memker i _).mpr hpmem, (memker i _).mpr hqmem, add_zero]
  ·
    intro hvan

    obtain ⟨𝓘V, h𝓘V⟩ := AlgebraicGeometry.ProjSpace.exists_idealSheafData_ideal_basicOpen_eq_span n k
      (Ideal.span { F : MvPolynomial (Fin (n + 1)) k | ∃ (d : ℕ) (hF : F.IsHomogeneous d), m ≤ d ∧
            ∀ i : Fin (n + 1),
            ιk.app (Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k) (X i))
              ((Proj.awayToSection (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k) (X i))
                (HomogeneousLocalization.mk
                  { deg := d
                    num := ⟨F, (MvPolynomial.mem_homogeneousSubmodule d F).mpr hF⟩
                    den := ⟨X i ^ d, (MvPolynomial.mem_homogeneousSubmodule d _).mpr (MvPolynomial.isHomogeneous_X_pow i d)⟩
                    den_mem := ⟨d, rfl⟩ })) = 0 })
    have hVker : 𝓘V = ιk.ker :=
      AlgebraicGeometry.ProjSpace.eq_ker_of_ideal_basicOpen_eq_span_of_isClosedImmersion n k Zk ιk inferInstance m 𝓘V h𝓘V
    have hIV_le : Ideal.span { F : MvPolynomial (Fin (n + 1)) k | ∃ (d : ℕ) (hF : F.IsHomogeneous d), m ≤ d ∧
            ∀ i : Fin (n + 1),
            ιk.app (Proj.basicOpen (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k) (X i))
              ((Proj.awayToSection (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k) (X i))
                (HomogeneousLocalization.mk
                  { deg := d
                    num := ⟨F, (MvPolynomial.mem_homogeneousSubmodule d F).mpr hF⟩
                    den := ⟨X i ^ d, (MvPolynomial.mem_homogeneousSubmodule d _).mpr (MvPolynomial.isHomogeneous_X_pow i d)⟩
                    den_mem := ⟨d, rfl⟩ })) = 0 } ≤ Ideal.span s ⊔ Ideal.span {ℓ} :=
      Ideal.span_le.mpr fun G ⟨e, hG, hme, hv⟩ => Submodule.mem_sup_left ((hZ e hme G hG).mpr hv)
    have hchart : ∀ i : Fin (n + 1), ∃ N : ℕ, MvPolynomial.X i ^ N * F ∈ Ideal.span s ⊔ Ideal.span {ℓ} := by
      intro i
      apply (AlgebraicGeometry.ProjSpace.awayToSection_mk_mem_span_iff_exists_X_pow_mul_mem n k
        (Ideal.span s ⊔ Ideal.span {ℓ}) i d F hF).mp
      have hx := (memker i _).mp (hvan i)
      refine (show ιk.ker.ideal (U i) ⊔ 𝓘ℓ.ideal (U i) ≤ _ from sup_le ?_ ?_) hx
      · rw [← hVker, h𝓘V i]
        apply Ideal.span_mono
        rintro _ ⟨e, G, hG, hGV, rfl⟩
        exact ⟨e, G, hG, hIV_le hGV, rfl⟩
      · rw [h𝓘ℓ i]
        apply Ideal.span_mono
        rintro _ ⟨e, G, hG, hGL, rfl⟩
        exact ⟨e, G, hG, Submodule.mem_sup_right hGL, rfl⟩
    choose N hN using hchart
    exact MvPolynomial.mem_of_forall_exists_X_pow_mul_mem_of_finrank_piece_succ_eq_macaulayPow n m hm k _
      ⟨{f | f ∈ Ideal.span s ⊔ Ideal.span {ℓ} ∧ f.IsHomogeneous m}, fun p hp => hp.2, rfl⟩ hgrowth' d hd F hF
      (fun i => ⟨N i, mem_span_homogPart hm hs ℓ hℓ1 ((MvPolynomial.isHomogeneous_X_pow i (N i)).mul hF)
        (le_trans hd (Nat.le_add_left d (N i))) (hN i)⟩)

end
