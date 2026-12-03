import Mathlib.AlgebraicGeometry.Morphisms.Separated
import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverOf
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.ModelTheory.Basic
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import P2M.Util
namespace P2MW.S_AlgebraicGeometry_OModulePresheaf_d_zero_eq_zero_iff_existsUnique_of_isQuasicoherent

set_option maxHeartbeats 6400000
set_option synthInstance.maxHeartbeats 1600000
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option autoImplicit false

p2m_open "AlgebraicGeometry P2MW.S_AlgebraicGeometry_OModulePresheaf_d_zero_eq_zero_iff_existsUnique_of_isQuasicoherent.AlgebraicGeometry CategoryTheory TopologicalSpace Opposite"

noncomputable section

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Scheme.basicOpen_res IsAffine Spec Scheme IsSeparated isAffineOpen_top IsAffineOpen Scheme.OrderedAffineCover OModulePresheaf Scheme.OrderedAffineCoverOf Scheme.OrderedAffineCoverOf.Idx Scheme.OrderedAffineCoverOf.inter Scheme.OrderedAffineCoverOf.face Scheme.OrderedAffineCover.isAffineOpen_inf_of_isSeparated"
namespace OModulePresheaf
p2m_export "AlgebraicGeometry.OModulePresheaf" "res_refl_apply res_res cochain d IsQuasicoherent res res_smul module obj moduleSections"
namespace AffineAcyclicF0
p2m_open "AlgebraicGeometry.OModulePresheaf AlgebraicGeometry"

universe u
section AltImg

variable {V : Scheme.{u}} {W : V.Opens} (K : Scheme.OrderedAffineCoverOf W)

abbrev altImg {i : ℕ} (s : K.Idx i) : Finset K.ι :=
  Finset.univ.image s.1

theorem card_altImg {i : ℕ} (s : K.Idx i) :
    (altImg K s).card = i + 1 := by
  rw [Finset.card_image_of_injective _ s.2.injective, Finset.card_univ, Fintype.card_fin]

theorem altIdx_canonical {i : ℕ} (s : K.Idx i) :
    s.1 = (altImg K s).orderEmbOfFin (card_altImg K s) :=
  Finset.orderEmbOfFin_unique _ (fun k => Finset.mem_image_of_mem _ (Finset.mem_univ k)) s.2

theorem altIdx_eq_of_altImg {i : ℕ} {s t : K.Idx i}
    (h : altImg K s = altImg K t) : s = t := by
  apply Subtype.ext
  rw [altIdx_canonical K s]
  exact (Finset.orderEmbOfFin_unique (card_altImg K s)
    (fun k => h ▸ Finset.mem_image_of_mem _ (Finset.mem_univ k)) t.2).symm

theorem altImg_altFace {i : ℕ} (s : K.Idx (i + 1))
    (j : Fin (i + 2)) :
    altImg K (K.face s j)
      = (altImg K s).erase (s.1 j) := by
  ext x
  simp only [altImg, Scheme.OrderedAffineCoverOf.face, Finset.mem_image, Finset.mem_univ,
    true_and, Finset.mem_erase, Function.comp_apply]
  constructor
  · rintro ⟨k, rfl⟩
    exact ⟨s.2.injective.ne (Fin.succAbove_ne j k), Fin.succAbove j k, rfl⟩
  · rintro ⟨hne, k, rfl⟩
    obtain ⟨k', rfl⟩ := Fin.exists_succAbove_eq (fun h => hne (congrArg s.1 h))
    exact ⟨k', rfl⟩

def altOfFinset {i : ℕ} (T : Finset K.ι) (hT : T.card = i + 1) :
    K.Idx i :=
  ⟨T.orderEmbOfFin hT, (T.orderEmbOfFin hT).strictMono⟩

theorem altImg_altOfFinset {i : ℕ} (T : Finset K.ι) (hT : T.card = i + 1) :
    altImg K (altOfFinset K T hT) = T :=
  Finset.image_orderEmbOfFin_univ T hT

theorem altImg_deg0 (σ : K.Idx 0) :
    altImg K σ = {σ.1 0} := by
  refine Finset.eq_singleton_iff_unique_mem.mpr
    ⟨Finset.mem_image_of_mem _ (Finset.mem_univ 0), fun x hx => ?_⟩
  obtain ⟨j, -, hj⟩ := Finset.mem_image.mp hx; rw [← hj, Fin.fin_one_eq_zero j]

def altPos {i : ℕ} (s : K.Idx i) (j : K.ι)
    (hj : j ∈ altImg K s) : Fin (i + 1) :=
  ((altImg K s).orderIsoOfFin (card_altImg K s)).symm ⟨j, hj⟩

theorem altIdx_val_altPos {i : ℕ} (s : K.Idx i)
    (j : K.ι) (hj : j ∈ altImg K s) :
    s.1 (altPos K s j hj) = j := by
  rw [altIdx_canonical K s, ← Finset.coe_orderIsoOfFin_apply,
    altPos, OrderIso.apply_symm_apply]

def altInsert {i : ℕ} (s : K.Idx i) (j : K.ι)
    (hj : j ∉ altImg K s) : K.Idx (i + 1) :=
  altOfFinset K (insert j (altImg K s))
    (by rw [Finset.card_insert_of_notMem hj, card_altImg])

theorem altImg_altInsert {i : ℕ} (s : K.Idx i)
    (j : K.ι) (hj : j ∉ altImg K s) :
    altImg K (altInsert K s j hj)
      = insert j (altImg K s) :=
  altImg_altOfFinset K _ _

def insPos {i : ℕ} (s : K.Idx i) (j : K.ι)
    (hj : j ∉ altImg K s) : Fin (i + 2) :=
  altPos K (altInsert K s j hj) j
    (by rw [altImg_altInsert]; exact Finset.mem_insert_self j _)

theorem altInsert_val_insPos {i : ℕ} (s : K.Idx i)
    (j : K.ι) (hj : j ∉ altImg K s) :
    (altInsert K s j hj).1 (insPos K s j hj) = j :=
  altIdx_val_altPos K _ j _

theorem altFace_altInsert_insPos {i : ℕ} (s : K.Idx i)
    (j : K.ι) (hj : j ∉ altImg K s) :
    K.face (altInsert K s j hj)
      (insPos K s j hj) = s := by
  apply altIdx_eq_of_altImg
  rw [altImg_altFace, altInsert_val_insPos,
    altImg_altInsert, Finset.erase_insert hj]

end AltImg

section FCochain

variable {R : Type u} [CommRing R] {V : Scheme.{u}} {π : V ⟶ Spec (.of R)} (F : OModulePresheaf π)
variable {W : V.Opens} (K : Scheme.OrderedAffineCoverOf W)

abbrev cochainOf (i : ℕ) : Type u := ∀ s : K.Idx i, F.obj (K.inter s)

def dOf (i : ℕ) : cochainOf F K i →ₗ[R] cochainOf F K (i + 1) :=
  LinearMap.pi fun s => ∑ j : Fin (i + 2), ((-1 : ℤ) ^ (j : ℕ)) •
    ((F.res (K.inter_le_inter_face s j)).comp (LinearMap.proj (K.face s j)))

theorem dOf_apply (i : ℕ) (c : cochainOf F K i) (s : K.Idx (i + 1)) :
    dOf F K i c s = ∑ j : Fin (i + 2), ((-1 : ℤ) ^ (j : ℕ)) • F.res (K.inter_le_inter_face s j) (c (K.face s j)) := by
  simp only [dOf, LinearMap.pi_apply, LinearMap.sum_apply, LinearMap.smul_apply, LinearMap.comp_apply,
    LinearMap.proj_apply]

theorem altC_at_eq {n : ℕ} (z : cochainOf F K n) {σ τ : K.Idx n} (h : σ = τ)
    {O : V.Opens} (hσ : O ≤ K.inter σ) (hτ : O ≤ K.inter τ) :
    F.res hσ (z σ) = F.res hτ (z τ) := by
  subst h; rfl

theorem res_self {O : V.Opens} (h : O ≤ O) (x : F.obj O) : F.res h x = x := F.res_refl_apply O x

end FCochain

section WholeSpace

variable {R : Type u} [CommRing R] {V : Scheme.{u}} {π : V ⟶ Spec (.of R)} (F : OModulePresheaf π)
variable {W : V.Opens} (K : Scheme.OrderedAffineCoverOf W) (i₀ : K.ι) (hi₀ : K.U i₀ = W)
include hi₀

theorem altOpen_altInsert {i : ℕ} (s : K.Idx i)
    (hj : i₀ ∉ altImg K s) :
    K.inter (altInsert K s i₀ hj)
      = K.inter s := by
  refine le_antisymm ?_ (le_iInf fun k => ?_)
  · have := K.inter_le_inter_face (altInsert K s i₀ hj)
      (insPos K s i₀ hj)
    rwa [altFace_altInsert_insPos] at this
  · by_cases hk : k = insPos K s i₀ hj
    · rw [hk, altInsert_val_insPos, hi₀]
      exact K.inter_le_base s
    · have hmem : (altInsert K s i₀ hj).1 k ∈ altImg K s := by
        have h1 : (altInsert K s i₀ hj).1 k
            ∈ altImg K (altInsert K s i₀ hj) :=
          Finset.mem_image_of_mem _ (Finset.mem_univ k)
        rw [altImg_altInsert] at h1
        refine (Finset.mem_insert.mp h1).resolve_left fun heq => hk ?_
        exact (altInsert K s i₀ hj).2.injective
          (heq.trans (altInsert_val_insPos K s i₀ hj).symm)
      obtain ⟨p, -, hp⟩ := Finset.mem_image.mp hmem
      rw [← hp]; exact iInf_le _ p

def htpy (i : ℕ) : cochainOf F K (i + 1) →ₗ[R] cochainOf F K i :=
  LinearMap.pi fun σ =>
    if hσ : i₀ ∈ altImg K σ then 0
    else ((-1 : ℤ) ^ ((insPos K σ i₀ hσ : ℕ))) •
      ((F.res (ge_of_eq (altOpen_altInsert K i₀ hi₀ σ hσ))).comp
        (LinearMap.proj (R := R) (altInsert K σ i₀ hσ)))

theorem htpy_apply (i : ℕ) (z : cochainOf F K (i + 1)) (σ : K.Idx i) :
    htpy F K i₀ hi₀ i z σ =
      if hσ : i₀ ∈ altImg K σ then 0
      else ((-1 : ℤ) ^ ((insPos K σ i₀ hσ : ℕ))) •
        F.res (ge_of_eq (altOpen_altInsert K i₀ hi₀ σ hσ)) (z (altInsert K σ i₀ hσ)) := by
  simp only [htpy, LinearMap.pi_apply]
  split_ifs with h
  · rfl
  · simp only [LinearMap.smul_apply, LinearMap.comp_apply, LinearMap.proj_apply]

end WholeSpace

section AffineAcyclic

variable {R : Type u} [CommRing R] {V : Scheme.{u}} (π : V ⟶ Spec (.of R))
variable [IsSeparated π] (F : OModulePresheaf π) {W : V.Opens} (K : Scheme.OrderedAffineCoverOf W)
include π

theorem isAffineOpen_altOpen :
    ∀ {i : ℕ} (σ : K.Idx i),
      IsAffineOpen (K.inter σ) := by
  intro i
  induction i with
  | zero =>
    intro σ
    have heq : K.inter σ = K.U (σ.1 0) :=
      le_antisymm (iInf_le _ 0) (le_iInf fun j => by rw [Fin.fin_one_eq_zero j])
    exact heq ▸ K.isAffineOpen _
  | succ n ih =>
    intro σ
    have heq : K.inter σ
        = K.U (σ.1 0) ⊓ K.inter (K.face σ 0) := by
      refine le_antisymm (le_inf (iInf_le _ 0) (K.inter_le_inter_face σ 0))
        (le_iInf fun j => ?_)
      rcases Fin.eq_zero_or_eq_succ j with rfl | ⟨k, rfl⟩
      · exact inf_le_left
      · exact inf_le_right.trans (iInf_le _ k)
    exact heq ▸ Scheme.OrderedAffineCover.isAffineOpen_inf_of_isSeparated π (K.isAffineOpen _) (ih _)

@[reducible] noncomputable def moduleW_altC (i : ℕ) :
    Module Γ(V, W) (cochainOf F K i) :=
  @Pi.module _ _ _ _ _ (fun σ =>
    Module.compHom (F.obj (K.inter σ)) ((V.presheaf.map (homOfLE (K.inter_le_base σ)).op).hom))

theorem smulW_apply {i : ℕ} (a : Γ(V, W)) (x : cochainOf F K i)
    (σ : K.Idx i) :
    letI := moduleW_altC π F K i
    (a • x) σ = (V.presheaf.map (homOfLE (K.inter_le_base σ)).op).hom a • x σ :=
  rfl

omit π [IsSeparated π] in

theorem resΓ_resΓ {O₁ O₂ O₃ : V.Opens} (h12 : O₁ ≤ O₂) (h23 : O₂ ≤ O₃) (x : Γ(V, O₃)) :
    (V.presheaf.map (homOfLE h12).op).hom ((V.presheaf.map (homOfLE h23).op).hom x)
      = (V.presheaf.map (homOfLE (h12.trans h23)).op).hom x := by
  rw [← CommRingCat.comp_apply, ← V.presheaf.map_comp]; rfl

noncomputable def restrictBasic (hW : IsAffineOpen W) (f : Γ(V, W)) :
    Scheme.OrderedAffineCoverOf (V.basicOpen f) :=
  { ι := K.ι
    U := fun i => K.U i ⊓ V.basicOpen f
    isAffineOpen := fun i => Scheme.OrderedAffineCover.isAffineOpen_inf_of_isSeparated π (K.isAffineOpen i) (hW.basicOpen f)
    le := fun _ => inf_le_right
    iSup_eq := by rw [← iSup_inf_eq, K.iSup_eq]; exact inf_of_le_right (V.basicOpen_le f) }

theorem altOpen_restrictBasic (hW : IsAffineOpen W) (f : Γ(V, W))
    {i : ℕ} (σ : Scheme.OrderedAffineCoverOf.Idx (restrictBasic π K hW f) i) :
    Scheme.OrderedAffineCoverOf.inter (restrictBasic π K hW f) σ
      = K.inter σ ⊓ V.basicOpen f := by
  refine le_antisymm (le_inf (le_iInf fun j => (iInf_le _ j).trans inf_le_left)
    ((iInf_le _ 0).trans inf_le_right)) (le_iInf fun j => inf_le_inf_right _ (iInf_le _ j))

theorem altOpen_restrictBasic_le (hW : IsAffineOpen W) (f : Γ(V, W))
    {i : ℕ} (σ : Scheme.OrderedAffineCoverOf.Idx (restrictBasic π K hW f) i) :
    Scheme.OrderedAffineCoverOf.inter (restrictBasic π K hW f) σ
      ≤ K.inter σ :=
  (altOpen_restrictBasic π K hW f σ).le.trans inf_le_left

noncomputable def resBasic (hW : IsAffineOpen W) (f : Γ(V, W)) (q : ℕ) :
    cochainOf F K q →ₗ[R] cochainOf F (restrictBasic π K hW f) q :=
  LinearMap.pi fun σ =>
    (F.res (altOpen_restrictBasic_le π K hW f σ)).comp (LinearMap.proj σ)

theorem resBasic_apply (hW : IsAffineOpen W) (f : Γ(V, W)) (q : ℕ)
    (x : cochainOf F K q)
    (σ : Scheme.OrderedAffineCoverOf.Idx (restrictBasic π K hW f) q) :
    resBasic π F K hW f q x σ = F.res (altOpen_restrictBasic_le π K hW f σ) (x σ) := by
  simp only [resBasic, LinearMap.pi_apply, LinearMap.comp_apply]
  rfl

theorem altd_resBasic (hW : IsAffineOpen W) (f : Γ(V, W)) (q : ℕ)
    (x : cochainOf F K q) :
    dOf F (restrictBasic π K hW f) q (resBasic π F K hW f q x)
      = resBasic π F K hW f (q + 1) (dOf F K q x) := by
  funext τ
  rw [dOf_apply, resBasic_apply, dOf_apply, map_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [resBasic_apply, map_zsmul, F.res_res, F.res_res]
  rfl

theorem away_ker (hF : F.IsQuasicoherent) (hW : IsAffineOpen W) (f : Γ(V, W))
    {q : ℕ} (σ : Scheme.OrderedAffineCoverOf.Idx (restrictBasic π K hW f) q)
    (x : F.obj (K.inter σ))
    (hx : F.res (altOpen_restrictBasic_le π K hW f σ) x = 0) :
    ∃ m : ℕ,
      ((V.presheaf.map (homOfLE (K.inter_le_base σ)).op).hom f ^ m) • x = 0 := by
  set g : Γ(V, K.inter σ) :=
    (V.presheaf.map (homOfLE (K.inter_le_base σ)).op).hom f
  have hDg : V.basicOpen g = Scheme.OrderedAffineCoverOf.inter (restrictBasic π K hW f) σ := by
    rw [Scheme.basicOpen_res, altOpen_restrictBasic]
  have hx' : F.res (V.basicOpen_le g) x = 0 := by
    rw [← F.res_res hDg.le (altOpen_restrictBasic_le π K hW f σ), hx, map_zero]
  obtain ⟨m, hm⟩ := (hF ⟨K.inter σ, isAffineOpen_altOpen π K σ⟩ g).2 x hx'
  exact ⟨m, hm⟩

omit π in

theorem exists_refinement (hW : IsAffineOpen W) :
    ∃ (s : Set Γ(V, W)) (ι : s → K.ι),
      Ideal.span s = ⊤ ∧ ∀ r : s, V.basicOpen (r : Γ(V, W)) ≤ K.U (ι r) := by
  have hch : ∀ x : W, ∃ (g : Γ(V, W)) (i : K.ι),
      V.basicOpen g ≤ K.U i ∧ (x : V) ∈ V.basicOpen g := by
    intro x
    obtain ⟨i, hxi⟩ := Opens.mem_iSup.mp (K.iSup_eq.ge x.2)
    obtain ⟨g, hgle, hxg⟩ := hW.exists_basicOpen_le ⟨x, hxi⟩ x.2
    exact ⟨g, i, hgle, hxg⟩
  choose g ιg hgle hxg using hch
  refine ⟨Set.range g, fun r => ιg r.2.choose, ?_, fun r => ?_⟩
  · rw [← hW.iSup_basicOpen_eq_self_iff]
    refine le_antisymm (iSup_le fun r => V.basicOpen_le _) (fun x hxW => ?_)
    exact Opens.mem_iSup.mpr ⟨⟨g ⟨x, hxW⟩, ⟨_, rfl⟩⟩, hxg ⟨x, hxW⟩⟩
  · have : g r.2.choose = r.1 := r.2.choose_spec
    exact this ▸ hgle r.2.choose

end AffineAcyclic

section DegreeZero

variable {R : Type u} [CommRing R] {V : Scheme.{u}} {π : V ⟶ Spec (.of R)} (F : OModulePresheaf π)
variable {W : V.Opens} (K : Scheme.OrderedAffineCoverOf W)

def augOf : F.obj W →ₗ[R] cochainOf F K 0 :=
  LinearMap.pi fun s => F.res (K.inter_le_base s)

theorem augOf_apply (x : F.obj W) (s : K.Idx 0) : augOf F K x s = F.res (K.inter_le_base s) x := rfl

theorem dOf_augOf (x : F.obj W) : dOf F K 0 (augOf F K x) = 0 := by
  funext τ
  rw [dOf_apply, Fin.sum_univ_two]
  simp only [augOf_apply, F.res_res, Fin.val_zero, Fin.val_one, pow_zero, pow_one, one_smul,
    neg_one_smul, Pi.zero_apply, add_neg_cancel]

def idx0 (i₀ : K.ι) : K.Idx 0 :=
  ⟨fun _ => i₀, fun a b h => absurd (Subsingleton.elim (α := Fin 1) a b) (ne_of_lt h)⟩

variable (i₀ : K.ι) (hi₀ : K.U i₀ = W)
include hi₀

theorem altOpen_idx0 : K.inter (idx0 K i₀) = W := by
  refine le_antisymm ((iInf_le _ 0).trans (le_of_eq hi₀)) (le_iInf fun j => ge_of_eq hi₀)

def hAug : cochainOf F K 0 →ₗ[R] F.obj W :=
  (F.res (altOpen_idx0 K i₀ hi₀).ge).comp (LinearMap.proj (idx0 K i₀))

theorem htpy_rel₀ :
    (htpy F K i₀ hi₀ 0 ∘ₗ dOf F K 0 + augOf F K ∘ₗ hAug F K i₀ hi₀ = LinearMap.id)
      ∧ hAug F K i₀ hi₀ ∘ₗ augOf F K = LinearMap.id := by
  have hone : ∀ (a : Fin 2), (a : ℕ) + ((a.succAbove 0 : Fin 2) : ℕ) = 1 := by decide
  have hle_idx0 : ∀ (σ : K.Idx 0), K.inter σ ≤ K.inter (idx0 K i₀) :=
    fun σ => (K.inter_le_base σ).trans (altOpen_idx0 K i₀ hi₀).ge
  refine ⟨LinearMap.ext fun z => funext fun σ => ?_, LinearMap.ext fun w => ?_⟩
  · simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.id_apply, Pi.add_apply,
      augOf_apply, hAug, LinearMap.proj_apply, F.res_res]
    by_cases hσ : i₀ ∈ altImg K σ
    · have hσ0 : σ.1 0 = i₀ := by
        obtain ⟨j, -, hj⟩ := Finset.mem_image.mp hσ; rwa [Fin.fin_one_eq_zero j] at hj
      have hσeq : σ = idx0 K i₀ :=
        Subtype.ext (funext fun j => by rw [Fin.fin_one_eq_zero j]; exact hσ0)
      rw [htpy_apply, dif_pos hσ, zero_add,
        altC_at_eq F K z hσeq.symm (hle_idx0 σ) le_rfl, res_self]
    · rw [htpy_apply, dif_neg hσ, dOf_apply,
        Fin.sum_univ_succAbove _ (insPos K σ i₀ hσ), Fin.sum_univ_one,
        map_add, smul_add, map_zsmul, smul_smul, ← pow_add, Even.neg_one_pow ⟨_, rfl⟩, one_smul,
        F.res_res,
        altC_at_eq F K z (altFace_altInsert_insPos K σ i₀ hσ) _ le_rfl,
        res_self,
        map_zsmul, smul_smul, ← pow_add, hone, pow_one, neg_one_smul,
        F.res_res]
      have hne : i₀ ≠ σ.1 0 := fun h =>
        hσ (altImg_deg0 K σ ▸ Finset.mem_singleton.mpr h)
      have hface0 : K.face (altInsert K σ i₀ hσ)
          ((insPos K σ i₀ hσ).succAbove 0) = idx0 K i₀ := by
        apply altIdx_eq_of_altImg
        have hval0 : (altInsert K σ i₀ hσ).1
            ((insPos K σ i₀ hσ).succAbove 0) = σ.1 0 :=
          congrFun (congrArg Subtype.val
            (altFace_altInsert_insPos K σ i₀ hσ)) 0
        rw [altImg_altFace, altImg_altInsert, hval0,
          altImg_deg0, altImg_deg0,
          Finset.erase_insert_of_ne hne]
        simp only [Finset.erase_singleton, if_pos rfl, Finset.insert_empty]
        rfl
      rw [altC_at_eq F K z hface0 _ (hle_idx0 σ)]
      abel
  · simp only [LinearMap.comp_apply, LinearMap.id_apply, hAug, augOf_apply, LinearMap.proj_apply,
      F.res_res, res_self]

theorem wholeSpace_exact₀ : LinearMap.ker (dOf F K 0) ≤ LinearMap.range (augOf F K) := by
  obtain ⟨hrel, -⟩ := htpy_rel₀ F K i₀ hi₀
  intro z hz
  have := LinearMap.congr_fun hrel z
  simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.id_apply,
    LinearMap.mem_ker.mp hz, map_zero, zero_add] at this
  exact ⟨_, this⟩

end DegreeZero

section DegreeZeroAffine

variable {R : Type u} [CommRing R] {V : Scheme.{u}} (π : V ⟶ Spec (.of R))
variable [IsSeparated π] (F : OModulePresheaf π) {W : V.Opens} (K : Scheme.OrderedAffineCoverOf W)
include π

theorem augOf_smulW (a : Γ(V, W)) (x : F.obj W) :
    letI := moduleW_altC π F K 0
    augOf F K (a • x) = a • augOf F K x := by
  funext s
  rw [augOf_apply, smulW_apply, augOf_apply, F.res_smul]

noncomputable def rangeAugW :
    letI := moduleW_altC π F K 0
    Submodule (V.presheaf.obj (Opposite.op W)) (cochainOf F K 0) :=
  letI := moduleW_altC π F K 0
  { carrier := Set.range (augOf F K)
    add_mem' := fun ⟨w₁, h₁⟩ ⟨w₂, h₂⟩ => ⟨w₁ + w₂, by rw [map_add, h₁, h₂]⟩
    zero_mem' := ⟨0, map_zero _⟩
    smul_mem' := fun a _ ⟨w, hw⟩ =>
      ⟨a • w, (augOf_smulW π F K a w).trans (congrArg (a • ·) hw)⟩ }

theorem resBasic_augOf (hW : IsAffineOpen W) (f : Γ(V, W)) (x : F.obj W) :
    resBasic π F K hW f 0 (augOf F K x)
      = augOf F (restrictBasic π K hW f) (F.res (V.basicOpen_le f) x) := by
  funext s
  rw [resBasic_apply, augOf_apply, augOf_apply, F.res_res, F.res_res]

theorem smul_pow_mem_rangeAug (hF : F.IsQuasicoherent) (hW : IsAffineOpen W)
    (f : Γ(V, W)) (i₀ : K.ι) (hfi : V.basicOpen f ≤ K.U i₀)
    (z : cochainOf F K 0) (hz : dOf F K 0 z = 0) :
    letI := moduleW_altC π F K 0
    ∃ N : ℕ, f ^ N • z ∈ rangeAugW π F K := by
  letI := moduleW_altC π F K 0
  set Kf := restrictBasic π K hW f with hKf
  have hi₀f : Kf.U i₀ = V.basicOpen f := inf_eq_right.mpr hfi
  have hzf : dOf F Kf 0 (resBasic π F K hW f 0 z) = 0 := by
    rw [altd_resBasic, hz, map_zero]
  obtain ⟨w, hw⟩ := wholeSpace_exact₀ F Kf i₀ hi₀f (LinearMap.mem_ker.mpr hzf)

  obtain ⟨n, a, ha⟩ := (hF ⟨W, hW⟩ f).1 w

  have hstep : resBasic π F K hW f 0 (augOf F K a) = resBasic π F K hW f 0 (f ^ n • z) := by
    letI := moduleW_altC π F Kf 0
    rw [resBasic_augOf, ha, augOf_smulW, hw]
    funext s
    simp only [smulW_apply, resBasic_apply, F.res_smul, map_pow, resΓ_resΓ]
  have hker : ∀ s : K.Idx 0, ∃ m : ℕ,
      ((V.presheaf.map (homOfLE (K.inter_le_base s)).op).hom f ^ m) • (augOf F K a s - (f ^ n • z) s) = 0 := by
    intro s
    refine away_ker π F K hF hW f s _ ?_
    have := congrFun hstep s
    rw [resBasic_apply, resBasic_apply] at this
    rw [map_sub, this, sub_self]
  choose ms hms using hker
  set N₂ : ℕ := Finset.univ.sup ms
  refine ⟨n + N₂, ⟨f ^ N₂ • a, ?_⟩⟩
  rw [augOf_smulW]
  funext s
  rw [smulW_apply, smulW_apply, map_pow, map_pow]
  have hN₂le : ms s ≤ N₂ := Finset.le_sup (f := ms) (Finset.mem_univ s)
  have key := hms s
  rw [smulW_apply, map_pow] at key
  have key2 : ((V.presheaf.map (homOfLE (K.inter_le_base s)).op).hom f ^ N₂)
      • (augOf F K a s - ((V.presheaf.map (homOfLE (K.inter_le_base s)).op).hom f ^ n) • z s) = 0 := by
    conv_lhs => rw [← Nat.sub_add_cancel hN₂le, pow_add, mul_smul, key]
    exact smul_zero _
  rw [smul_sub, smul_smul, ← pow_add, sub_eq_zero, add_comm N₂ n] at key2
  exact key2

theorem affine_acyclic₀ (hF : F.IsQuasicoherent) (hW : IsAffineOpen W) :
    LinearMap.ker (dOf F K 0) ≤ LinearMap.range (augOf F K) := by
  letI := moduleW_altC π F K 0
  intro z hz
  obtain ⟨s, ιs, hspan, hle⟩ := exists_refinement K hW
  have : z ∈ rangeAugW π F K :=
    Submodule.mem_of_span_eq_top_of_smul_pow_mem _ s hspan z fun r =>
      smul_pow_mem_rangeAug π F K hF hW r (ιs r) (hle r) z hz
  exact this

theorem augOf_injective (hF : F.IsQuasicoherent) (hW : IsAffineOpen W) :
    Function.Injective (augOf F K) := by
  letI : Module (V.presheaf.obj (Opposite.op W)) (F.obj W) := F.moduleSections W
  rw [← LinearMap.ker_eq_bot, eq_bot_iff]
  intro x hx
  obtain ⟨s, ιs, hspan, hle⟩ := exists_refinement K hW
  have hmem : x ∈ (⊥ : Submodule (V.presheaf.obj (Opposite.op W)) (F.obj W)) := by
    refine Submodule.mem_of_span_eq_top_of_smul_pow_mem _ s hspan x fun r => ?_

    have h0 : F.res (K.inter_le_base (idx0 K (ιs r))) x = 0 := by
      have := congrFun (LinearMap.mem_ker.mp hx) (idx0 K (ιs r))
      rwa [augOf_apply] at this
    have hDle : V.basicOpen (r : Γ(V, W)) ≤ K.inter (idx0 K (ιs r)) :=
      le_iInf fun _ => hle r
    have hres : F.res (V.basicOpen_le (r : Γ(V, W))) x = 0 := by
      rw [← F.res_res hDle (K.inter_le_base (idx0 K (ιs r))), h0, map_zero]
    obtain ⟨n, hn⟩ := (hF ⟨W, hW⟩ (r : Γ(V, W))).2 x hres
    exact ⟨n, by rw [Submodule.mem_bot]; exact hn⟩
  rw [Submodule.mem_bot] at hmem
  rw [hmem]
  exact Submodule.zero_mem _

end DegreeZeroAffine

end AlgebraicGeometry.OModulePresheaf.AffineAcyclicF0

end

universe u

open _root_.AlgebraicGeometry _root_.P2MW.S_AlgebraicGeometry_OModulePresheaf_d_zero_eq_zero_iff_existsUnique_of_isQuasicoherent.AlgebraicGeometry in
theorem solution
    {R : Type u} [CommRing R] {V : Scheme.{u}} {π : V ⟶ Spec (.of R)} [IsAffine V] [IsSeparated π]
    (F : OModulePresheaf π) (hF : F.IsQuasicoherent) (K : V.OrderedAffineCover) (c : F.cochain K 0) :
    F.d K 0 c = 0 ↔ ∃! x : F.obj ⊤, ∀ s : K.Idx 0, c s = F.res le_top x := by
  have hsurj := OModulePresheaf.AffineAcyclicF0.affine_acyclic₀ π F K.toCoverOf hF (isAffineOpen_top V)
  have hinj := OModulePresheaf.AffineAcyclicF0.augOf_injective π F K.toCoverOf hF (isAffineOpen_top V)
  constructor
  · intro hc
    obtain ⟨x, hx⟩ := hsurj (LinearMap.mem_ker.mpr hc)
    refine ⟨x, fun s => (congrFun hx s).symm, fun x' hx' => hinj ?_⟩
    rw [hx]
    funext s
    exact (hx' s).symm
  · rintro ⟨x, hx, -⟩
    have hc : c = OModulePresheaf.AffineAcyclicF0.augOf F K.toCoverOf x := funext fun s => hx s
    rw [hc]
    exact OModulePresheaf.AffineAcyclicF0.dOf_augOf F K.toCoverOf x
