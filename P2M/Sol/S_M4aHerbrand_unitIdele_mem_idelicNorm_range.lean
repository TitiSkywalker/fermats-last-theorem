module
public import Mathlib
public import Definitions.Def_NumberField_Completion_HenselianLocalRing
public import Definitions.Def_DedekindDomain_Completion_BaseChange
public import Definitions.Def_M4aLocalCFT_VocabDefs
public import Theorems.Thm_M4aLocalCFT_unitsDecomp_cohTrivial_of_inertia_eq_bot
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import Definitions.Def_M4aHerbrand_AdeleTopologyFacts
public import Theorems.Thm_M4aHerbrand_adeleBaseChange_local_rigidity
public import Definitions.Def_LanglandsTunnell_ArtinFrobenius
public import Definitions.Def_Compat_Mathlib430
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-ext] IsDedekindDomain.HeightOneSpectrum.adicCompletion.ext
attribute [-ext] NumberField.InfinitePlace.Completion.ext
namespace P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range

set_option autoImplicit false

section Fold_HerbrandQuotient

open Finset

namespace M4aLocalCFT
p2m_export "M4aLocalCFT" "unitsAct unitsNorm unitsDerive unitsDecomp_cohTrivial_of_inertia_eq_bot"
p2m_open "M4aLocalCFT"

universe u

variable {A : Type u} [AddCommGroup A]

structure HerbrandPair (A : Type u) [AddCommGroup A] where

  derive : A →+ A

  norm : A →+ A

  derive_norm : ∀ a : A, derive (norm a) = 0

  norm_derive : ∀ a : A, norm (derive a) = 0

namespace HerbrandPair

variable (P : HerbrandPair A)

theorem range_norm_le_ker_derive : P.norm.range ≤ P.derive.ker := by
  rintro b ⟨a, rfl⟩
  exact P.derive_norm a

theorem range_derive_le_ker_norm : P.derive.range ≤ P.norm.ker := by
  rintro b ⟨a, rfl⟩
  exact P.norm_derive a

noncomputable def tateCard₀ : ℕ :=
  Nat.card (P.derive.ker ⧸ P.norm.range.addSubgroupOf P.derive.ker)

noncomputable def tateCard₁ : ℕ :=
  Nat.card (P.norm.ker ⧸ P.derive.range.addSubgroupOf P.norm.ker)

section Lagrange

private theorem card_ker_derive_eq :
    Nat.card P.derive.ker = P.tateCard₀ * Nat.card P.norm.range := by
  have h := AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup
    (P.norm.range.addSubgroupOf P.derive.ker)
  rw [h]
  congr 1
  exact Nat.card_congr
    (AddSubgroup.addSubgroupOfEquivOfLe P.range_norm_le_ker_derive).toEquiv

private theorem card_ker_norm_eq :
    Nat.card P.norm.ker = P.tateCard₁ * Nat.card P.derive.range := by
  have h := AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup
    (P.derive.range.addSubgroupOf P.norm.ker)
  rw [h]
  congr 1
  exact Nat.card_congr
    (AddSubgroup.addSubgroupOfEquivOfLe P.range_derive_le_ker_norm).toEquiv

private theorem card_eq_card_range_mul_card_ker (f : A →+ A) :
    Nat.card A = Nat.card f.range * Nat.card f.ker := by
  rw [AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup f.ker]
  congr 1
  exact Nat.card_congr (QuotientAddGroup.quotientKerEquivRange f).toEquiv

end Lagrange

section Cyclic

variable (σ : AddAut A) (n : ℕ)

private theorem telescope (a : A) :
    ∑ i ∈ range n, ((σ ^ (i + 1)) a - (σ ^ i) a) = (σ ^ n) a - a := by
  induction n with
  | zero => simp
  | succ k ih =>
      rw [Finset.sum_range_succ, ih]
      abel

noncomputable def ofAddAut (hσ : σ ^ n = 1) : HerbrandPair A where
  derive := σ.toAddMonoidHom - AddMonoidHom.id A
  norm := ∑ i ∈ range n, (σ ^ i).toAddMonoidHom
  derive_norm a := by
    simp only [AddMonoidHom.sub_apply, AddMonoidHom.id_apply,
      AddMonoidHom.finsetSum_apply, AddEquiv.coe_toAddMonoidHom]
    rw [map_sum, ← Finset.sum_sub_distrib]
    have hstep : ∀ i ∈ range n, σ ((σ ^ i) a) - (σ ^ i) a
        = (σ ^ (i + 1)) a - (σ ^ i) a := by
      intro i _
      rw [pow_succ', AddAut.mul_apply']
    rw [Finset.sum_congr rfl hstep, telescope σ n a, hσ]
    simp
  norm_derive a := by
    simp only [AddMonoidHom.sub_apply, AddMonoidHom.id_apply,
      AddMonoidHom.finsetSum_apply, AddEquiv.coe_toAddMonoidHom]
    have hstep : ∀ i ∈ range n, (σ ^ i) (σ a - a) = (σ ^ (i + 1)) a - (σ ^ i) a := by
      intro i _
      rw [map_sub, pow_succ, AddAut.mul_apply']
    rw [Finset.sum_congr rfl hstep, telescope σ n a, hσ]
    simp

@[scoped simp] theorem ofAddAut_derive_apply (hσ : σ ^ n = 1) (a : A) :
    (ofAddAut σ n hσ).derive a = σ a - a := rfl

theorem ofAddAut_norm_apply (hσ : σ ^ n = 1) (a : A) :
    (ofAddAut σ n hσ).norm a = ∑ i ∈ range n, (σ ^ i) a := by
  show (∑ i ∈ range n, (σ ^ i).toAddMonoidHom) a = _
  simp only [AddMonoidHom.finsetSum_apply, AddEquiv.coe_toAddMonoidHom]

end Cyclic

end HerbrandPair
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair"

section Gates

open HerbrandPair

end Gates
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair"

end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT"

end Fold_HerbrandQuotient
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT"

section Fold_HerbrandQuotientMultiplicative

open Finset

namespace M4aLocalCFT
p2m_export "M4aLocalCFT" "unitsAct unitsNorm unitsDerive unitsDecomp_cohTrivial_of_inertia_eq_bot"
p2m_open "M4aLocalCFT"

section ExactCycle

variable {G₀ G₁ G₂ G₃ G₄ G₅ : Type*}
  [AddCommGroup G₀] [AddCommGroup G₁] [AddCommGroup G₂]
  [AddCommGroup G₃] [AddCommGroup G₄] [AddCommGroup G₅]

end ExactCycle
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT"

namespace HerbrandPair

variable {A : Type*} {B : Type*} [AddCommGroup A] [AddCommGroup B]

@[simps derive norm]
noncomputable def prod (P : HerbrandPair A) (Q : HerbrandPair B) : HerbrandPair (A × B) where
  derive := P.derive.prodMap Q.derive
  norm := P.norm.prodMap Q.norm
  derive_norm a := by
    show (P.derive (P.norm a.1), Q.derive (Q.norm a.2)) = 0
    rw [P.derive_norm a.1, Q.derive_norm a.2]
    rfl
  norm_derive a := by
    show (P.norm (P.derive a.1), Q.norm (Q.derive a.2)) = 0
    rw [P.norm_derive a.1, Q.norm_derive a.2]
    rfl

variable (P : HerbrandPair A) (Q : HerbrandPair B)

private theorem fst_mem_ker_of_mem_ker_prod {x : A × B}
    (hx : x ∈ (P.prod Q).derive.ker) : x.1 ∈ P.derive.ker := by
  rw [AddMonoidHom.mem_ker] at hx ⊢
  exact (Prod.ext_iff.mp hx).1

private theorem snd_mem_ker_of_mem_ker_prod {x : A × B}
    (hx : x ∈ (P.prod Q).derive.ker) : x.2 ∈ Q.derive.ker := by
  rw [AddMonoidHom.mem_ker] at hx ⊢
  exact (Prod.ext_iff.mp hx).2

private noncomputable def prodTateCompare :
    ((P.prod Q).derive.ker) →+
      ((P.derive.ker ⧸ P.norm.range.addSubgroupOf P.derive.ker) ×
       (Q.derive.ker ⧸ Q.norm.range.addSubgroupOf Q.derive.ker)) where
  toFun x :=
    (QuotientAddGroup.mk ⟨x.1.1, fst_mem_ker_of_mem_ker_prod P Q x.2⟩,
     QuotientAddGroup.mk ⟨x.1.2, snd_mem_ker_of_mem_ker_prod P Q x.2⟩)
  map_zero' := rfl
  map_add' _ _ := rfl

private theorem prodTateCompare_surjective :
    Function.Surjective (prodTateCompare P Q) := by
  rintro ⟨c₁, c₂⟩
  refine QuotientAddGroup.induction_on c₁ fun a => ?_
  refine QuotientAddGroup.induction_on c₂ fun b => ?_
  refine ⟨⟨(a.1, b.1), ?_⟩, rfl⟩
  rw [AddMonoidHom.mem_ker]
  show (P.derive a.1, Q.derive b.1) = 0
  rw [AddMonoidHom.mem_ker.mp a.2, AddMonoidHom.mem_ker.mp b.2]
  rfl

private theorem ker_prodTateCompare :
    (prodTateCompare P Q).ker =
      (P.prod Q).norm.range.addSubgroupOf (P.prod Q).derive.ker := by
  ext x
  simp only [AddSubgroup.mem_addSubgroupOf]
  constructor
  · intro h
    have h1 : (QuotientAddGroup.mk ⟨x.1.1, fst_mem_ker_of_mem_ker_prod P Q x.2⟩ :
        P.derive.ker ⧸ P.norm.range.addSubgroupOf P.derive.ker) = 0 := congrArg Prod.fst h
    have h2 : (QuotientAddGroup.mk ⟨x.1.2, snd_mem_ker_of_mem_ker_prod P Q x.2⟩ :
        Q.derive.ker ⧸ Q.norm.range.addSubgroupOf Q.derive.ker) = 0 := congrArg Prod.snd h
    rw [QuotientAddGroup.eq_zero_iff, AddSubgroup.mem_addSubgroupOf] at h1 h2
    obtain ⟨a, ha⟩ := h1
    obtain ⟨b, hb⟩ := h2
    exact ⟨(a, b), Prod.ext ha hb⟩
  · rintro ⟨⟨a, b⟩, hab⟩
    have ha : P.norm a = x.1.1 := congrArg Prod.fst hab
    have hb : Q.norm b = x.1.2 := congrArg Prod.snd hab
    refine Prod.ext ?_ ?_ <;>
      simp only [prodTateCompare, AddMonoidHom.coe_mk, ZeroHom.coe_mk, Prod.fst_zero,
        Prod.snd_zero] <;>
      rw [QuotientAddGroup.eq_zero_iff, AddSubgroup.mem_addSubgroupOf]
    · exact ⟨a, ha⟩
    · exact ⟨b, hb⟩

@[simps derive norm]
noncomputable def swap (P : HerbrandPair A) : HerbrandPair A where
  derive := P.norm
  norm := P.derive
  derive_norm := P.norm_derive
  norm_derive := P.derive_norm

@[scoped simp] theorem tateCard₀_swap : P.swap.tateCard₀ = P.tateCard₁ := rfl

@[scoped simp] theorem tateCard₁_swap : P.swap.tateCard₁ = P.tateCard₀ := rfl

@[scoped simp] theorem swap_swap : P.swap.swap = P := rfl

end HerbrandPair
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT"

open HerbrandPair

structure HerbrandTriple (A B C : Type*)
    [AddCommGroup A] [AddCommGroup B] [AddCommGroup C] where

  P : HerbrandPair A

  Q : HerbrandPair B

  R : HerbrandPair C

  ι : A →+ B

  π : B →+ C

  ι_injective : Function.Injective ι

  π_surjective : Function.Surjective π

  exact : ι.range = π.ker

  derive_ι : ∀ a, Q.derive (ι a) = ι (P.derive a)

  norm_ι : ∀ a, Q.norm (ι a) = ι (P.norm a)

  derive_π : ∀ b, R.derive (π b) = π (Q.derive b)

  norm_π : ∀ b, R.norm (π b) = π (Q.norm b)

namespace HerbrandTriple

variable {A B C : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]
variable (T : HerbrandTriple A B C)

noncomputable def swap : HerbrandTriple A B C where
  P := T.P.swap
  Q := T.Q.swap
  R := T.R.swap
  ι := T.ι
  π := T.π
  ι_injective := T.ι_injective
  π_surjective := T.π_surjective
  exact := T.exact
  derive_ι := T.norm_ι
  norm_ι := T.derive_ι
  derive_π := T.norm_π
  norm_π := T.derive_π

@[scoped simp] theorem swap_swap : T.swap.swap = T := rfl

theorem exists_of_π_eq_zero {b : B} (hb : T.π b = 0) : ∃ a, T.ι a = b := by
  have : b ∈ T.π.ker := hb
  rw [← T.exact] at this
  exact this

private def ιKer : (T.P.derive.ker : AddSubgroup A) →+ (T.Q.derive.ker : AddSubgroup B) where
  toFun a := ⟨T.ι a.1, by
    rw [AddMonoidHom.mem_ker, T.derive_ι, AddMonoidHom.mem_ker.mp a.2, map_zero]⟩
  map_zero' := Subtype.ext (map_zero T.ι)
  map_add' a b := Subtype.ext (map_add T.ι a.1 b.1)

@[scoped simp] private theorem ιKer_coe (a : T.P.derive.ker) : (T.ιKer a : B) = T.ι a.1 := rfl

private def πKer : (T.Q.derive.ker : AddSubgroup B) →+ (T.R.derive.ker : AddSubgroup C) where
  toFun b := ⟨T.π b.1, by
    rw [AddMonoidHom.mem_ker, T.derive_π, AddMonoidHom.mem_ker.mp b.2, map_zero]⟩
  map_zero' := Subtype.ext (map_zero T.π)
  map_add' a b := Subtype.ext (map_add T.π a.1 b.1)

@[scoped simp] private theorem πKer_coe (b : T.Q.derive.ker) : (T.πKer b : C) = T.π b.1 := rfl

noncomputable def inducedι :
    (T.P.derive.ker ⧸ T.P.norm.range.addSubgroupOf T.P.derive.ker) →+
      (T.Q.derive.ker ⧸ T.Q.norm.range.addSubgroupOf T.Q.derive.ker) :=
  QuotientAddGroup.map _ _ T.ιKer (by
    intro x hx
    rw [AddSubgroup.mem_addSubgroupOf] at hx
    rw [AddSubgroup.mem_comap, AddSubgroup.mem_addSubgroupOf]
    obtain ⟨a, ha⟩ := hx
    exact ⟨T.ι a, by rw [T.norm_ι, ha]; rfl⟩)

noncomputable def inducedπ :
    (T.Q.derive.ker ⧸ T.Q.norm.range.addSubgroupOf T.Q.derive.ker) →+
      (T.R.derive.ker ⧸ T.R.norm.range.addSubgroupOf T.R.derive.ker) :=
  QuotientAddGroup.map _ _ T.πKer (by
    intro x hx
    rw [AddSubgroup.mem_addSubgroupOf] at hx
    rw [AddSubgroup.mem_comap, AddSubgroup.mem_addSubgroupOf]
    obtain ⟨b, hb⟩ := hx
    exact ⟨T.π b, by rw [T.norm_π, hb]; rfl⟩)

@[scoped simp] theorem inducedι_mk (a : T.P.derive.ker) :
    T.inducedι (QuotientAddGroup.mk a) = QuotientAddGroup.mk (T.ιKer a) :=
  rfl

@[scoped simp] theorem inducedπ_mk (b : T.Q.derive.ker) :
    T.inducedπ (QuotientAddGroup.mk b) = QuotientAddGroup.mk (T.πKer b) :=
  rfl

def ConnectingRel (c : C) (a : A) : Prop :=
  ∃ b : B, T.π b = c ∧ T.ι a = T.Q.derive b

theorem connectingRel_exists {c : C} (hc : c ∈ T.R.derive.ker) :
    ∃ a, a ∈ T.P.norm.ker ∧ T.ConnectingRel c a := by
  obtain ⟨b, rfl⟩ := T.π_surjective c
  have hdb : T.π (T.Q.derive b) = 0 := by
    rw [← T.derive_π]
    exact AddMonoidHom.mem_ker.mp hc
  obtain ⟨a, ha⟩ := T.exists_of_π_eq_zero hdb
  refine ⟨a, ?_, b, rfl, ha⟩
  rw [AddMonoidHom.mem_ker]
  apply T.ι_injective
  rw [← T.norm_ι, ha, T.Q.norm_derive, map_zero]

theorem connectingRel_sub_mem {c : C} {a a' : A} (h : T.ConnectingRel c a)
    (h' : T.ConnectingRel c a') : a - a' ∈ T.P.derive.range := by
  obtain ⟨b, hb, hab⟩ := h
  obtain ⟨b', hb', hab'⟩ := h'
  have hbb' : T.π (b - b') = 0 := by rw [map_sub, hb, hb', sub_self]
  obtain ⟨x, hx⟩ := T.exists_of_π_eq_zero hbb'
  refine ⟨x, T.ι_injective ?_⟩
  rw [← T.derive_ι, hx, map_sub, map_sub, hab, hab']

theorem connectingRel_add {c c' : C} {a a' : A} (h : T.ConnectingRel c a)
    (h' : T.ConnectingRel c' a') : T.ConnectingRel (c + c') (a + a') := by
  obtain ⟨b, hb, hab⟩ := h
  obtain ⟨b', hb', hab'⟩ := h'
  exact ⟨b + b', by rw [map_add, hb, hb'], by rw [map_add, map_add, hab, hab']⟩

theorem connectingRel_zero_of_mem_range_norm {c : C} (hc : c ∈ T.R.norm.range) :
    T.ConnectingRel c 0 := by
  obtain ⟨c', rfl⟩ := hc
  obtain ⟨b', rfl⟩ := T.π_surjective c'
  exact ⟨T.Q.norm b', by rw [T.norm_π], by rw [map_zero, T.Q.derive_norm]⟩

theorem connectingRel_zero : T.ConnectingRel 0 0 :=
  ⟨0, map_zero _, by rw [map_zero, map_zero]⟩

private noncomputable def connectingAux (c : T.R.derive.ker) : A :=
  (T.connectingRel_exists c.2).choose

private theorem connectingAux_mem (c : T.R.derive.ker) :
    T.connectingAux c ∈ T.P.norm.ker :=
  (T.connectingRel_exists c.2).choose_spec.1

private theorem connectingAux_rel (c : T.R.derive.ker) :
    T.ConnectingRel c.1 (T.connectingAux c) :=
  (T.connectingRel_exists c.2).choose_spec.2

private theorem tate₁_mk_eq_mk {a a' : A} (ha : a ∈ T.P.norm.ker) (ha' : a' ∈ T.P.norm.ker) :
    (QuotientAddGroup.mk ⟨a, ha⟩ :
        T.P.norm.ker ⧸ T.P.derive.range.addSubgroupOf T.P.norm.ker) =
      QuotientAddGroup.mk ⟨a', ha'⟩ ↔ a - a' ∈ T.P.derive.range := by
  rw [QuotientAddGroup.eq, AddSubgroup.mem_addSubgroupOf]
  constructor
  · intro h
    have := T.P.derive.range.neg_mem h
    simpa [sub_eq_add_neg, add_comm] using this
  · intro h
    have := T.P.derive.range.neg_mem h
    simpa [neg_sub, sub_eq_neg_add] using this

private noncomputable def connectingHom :
    (T.R.derive.ker : AddSubgroup C) →+
      (T.P.norm.ker ⧸ T.P.derive.range.addSubgroupOf T.P.norm.ker) where
  toFun c := QuotientAddGroup.mk ⟨T.connectingAux c, T.connectingAux_mem c⟩
  map_zero' := by
    rw [show (0 : (T.P.norm.ker ⧸ T.P.derive.range.addSubgroupOf T.P.norm.ker)) =
      QuotientAddGroup.mk ⟨0, T.P.norm.ker.zero_mem⟩ from rfl]
    rw [tate₁_mk_eq_mk]
    exact T.connectingRel_sub_mem (T.connectingAux_rel 0) T.connectingRel_zero
  map_add' c c' := by
    rw [show (QuotientAddGroup.mk ⟨T.connectingAux c, T.connectingAux_mem c⟩ +
        QuotientAddGroup.mk ⟨T.connectingAux c', T.connectingAux_mem c'⟩ :
        T.P.norm.ker ⧸ T.P.derive.range.addSubgroupOf T.P.norm.ker) =
      QuotientAddGroup.mk ⟨T.connectingAux c + T.connectingAux c',
        T.P.norm.ker.add_mem (T.connectingAux_mem c) (T.connectingAux_mem c')⟩ from rfl]
    rw [tate₁_mk_eq_mk]
    exact T.connectingRel_sub_mem (T.connectingAux_rel (c + c'))
      (T.connectingRel_add (T.connectingAux_rel c) (T.connectingAux_rel c'))

noncomputable def connecting :
    (T.R.derive.ker ⧸ T.R.norm.range.addSubgroupOf T.R.derive.ker) →+
      (T.P.norm.ker ⧸ T.P.derive.range.addSubgroupOf T.P.norm.ker) :=
  QuotientAddGroup.lift _ T.connectingHom (by
    intro c hc
    rw [AddSubgroup.mem_addSubgroupOf] at hc
    show (QuotientAddGroup.mk ⟨T.connectingAux c, T.connectingAux_mem c⟩ :
      T.P.norm.ker ⧸ T.P.derive.range.addSubgroupOf T.P.norm.ker) = 0
    rw [show (0 : (T.P.norm.ker ⧸ T.P.derive.range.addSubgroupOf T.P.norm.ker)) =
      QuotientAddGroup.mk ⟨0, T.P.norm.ker.zero_mem⟩ from rfl]
    rw [tate₁_mk_eq_mk]
    exact T.connectingRel_sub_mem (T.connectingAux_rel c) (T.connectingRel_zero_of_mem_range_norm hc))

@[scoped simp] theorem connecting_mk (c : T.R.derive.ker) :
    T.connecting (QuotientAddGroup.mk c) =
      QuotientAddGroup.mk ⟨T.connectingAux c, T.connectingAux_mem c⟩ :=
  rfl

private theorem tateQuot_mk_eq_mk {α : Type*} [AddCommGroup α] {K S : AddSubgroup α}
    (x y : K) :
    (QuotientAddGroup.mk x : K ⧸ S.addSubgroupOf K) = QuotientAddGroup.mk y ↔
      (x : α) - y ∈ S := by
  rw [QuotientAddGroup.eq, AddSubgroup.mem_addSubgroupOf]
  constructor
  · intro h
    have := S.neg_mem h
    simpa [sub_eq_add_neg, add_comm] using this
  · intro h
    have := S.neg_mem h
    simpa [neg_sub, sub_eq_neg_add] using this

private theorem tateQuot_mk_eq_zero {α : Type*} [AddCommGroup α] {K S : AddSubgroup α}
    (x : K) :
    (QuotientAddGroup.mk x : K ⧸ S.addSubgroupOf K) = 0 ↔ (x : α) ∈ S := by
  rw [QuotientAddGroup.eq_zero_iff, AddSubgroup.mem_addSubgroupOf]

end HerbrandTriple
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple"

section Gates

end Gates
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple"

end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple"

end Fold_HerbrandQuotientMultiplicative
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple"

section Fold_LocalUnitsCohomology

open Finset

namespace M4aLocalCFT
p2m_export "M4aLocalCFT" "unitsAct unitsNorm unitsDerive unitsDecomp_cohTrivial_of_inertia_eq_bot"
p2m_open "M4aLocalCFT"
namespace LocalUnitsCohomology

noncomputable def intCyclicPair (n : ℕ) : HerbrandPair ℤ :=
  HerbrandPair.ofAddAut (1 : AddAut ℤ) n (one_pow n)

@[scoped simp] theorem intCyclicPair_derive_apply (n : ℕ) (a : ℤ) :
    (intCyclicPair n).derive a = 0 := by
  show (HerbrandPair.ofAddAut (1 : AddAut ℤ) n (one_pow n)).derive a = 0
  rw [HerbrandPair.ofAddAut_derive_apply]
  simp

theorem intCyclicPair_norm_apply (n : ℕ) (a : ℤ) :
    (intCyclicPair n).norm a = (n : ℤ) * a := by
  show (HerbrandPair.ofAddAut (1 : AddAut ℤ) n (one_pow n)).norm a = (n : ℤ) * a
  rw [HerbrandPair.ofAddAut_norm_apply]
  simp [Finset.sum_const, Finset.card_range]

private noncomputable def reduceModN (n : ℕ) :
    (intCyclicPair n).derive.ker →+ ZMod n :=
  (Int.castAddHom (ZMod n)).comp (intCyclicPair n).derive.ker.subtype

private theorem reduceModN_surjective (n : ℕ) : Function.Surjective (reduceModN n) := by
  intro z
  obtain ⟨a, ha⟩ := ZMod.intCast_surjective z
  refine ⟨⟨a, ?_⟩, ha⟩
  rw [AddMonoidHom.mem_ker, intCyclicPair_derive_apply]

private theorem reduceModN_ker (n : ℕ) (_hn : n ≠ 0) :
    (reduceModN n).ker
      = (intCyclicPair n).norm.range.addSubgroupOf (intCyclicPair n).derive.ker := by
  haveI : NeZero n := ⟨_hn⟩
  ext ⟨x, hx⟩
  simp only [AddMonoidHom.mem_ker, reduceModN, AddMonoidHom.coe_comp,
    Function.comp_apply, AddSubgroup.coe_subtype, Int.coe_castAddHom,
    AddSubgroup.mem_addSubgroupOf]
  rw [ZMod.intCast_zmod_eq_zero_iff_dvd]
  constructor
  · rintro ⟨a, ha⟩
    exact ⟨a, by rw [intCyclicPair_norm_apply]; exact ha.symm⟩
  · rintro ⟨a, ha⟩
    rw [intCyclicPair_norm_apply] at ha
    exact ⟨a, ha.symm⟩

section Gates

open HerbrandPair HerbrandTriple

end Gates
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple"

end LocalUnitsCohomology
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology"
end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology"

end Fold_LocalUnitsCohomology
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology"

section Fold_LocalUnitsCarrier

open Finset

namespace M4aLocalCFT
p2m_export "M4aLocalCFT" "unitsAct unitsNorm unitsDerive unitsDecomp_cohTrivial_of_inertia_eq_bot"
p2m_open "M4aLocalCFT"
namespace LocalUnitsCarrier

open HerbrandPair HerbrandTriple LocalUnitsCohomology

variable {B : Type*} [AddCommGroup B] (σ : AddAut B) (n : ℕ) (ord : B →+ ℤ)

theorem ord_pow_apply (hord : ∀ b, ord (σ b) = ord b) (i : ℕ) (b : B) :
    ord ((σ ^ i) b) = ord b := by
  induction i with
  | zero => rfl
  | succ k ih => rw [pow_succ', AddAut.mul_apply', hord, ih]

variable (hσ : σ ^ n = 1)

theorem derive_mem_ker (hord : ∀ b, ord (σ b) = ord b) (b : B) :
    (ofAddAut σ n hσ).derive b ∈ ord.ker := by
  rw [AddMonoidHom.mem_ker, ofAddAut_derive_apply, map_sub, hord, sub_self]

theorem ord_norm_apply (hord : ∀ b, ord (σ b) = ord b) (b : B) :
    ord ((ofAddAut σ n hσ).norm b) = n * ord b := by
  rw [ofAddAut_norm_apply, map_sum]
  rw [Finset.sum_congr rfl fun i _ => ord_pow_apply σ ord hord i b]
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]

noncomputable def unitsPair (hord : ∀ b, ord (σ b) = ord b) : HerbrandPair ↥ord.ker where
  derive :=
    { toFun := fun a => ⟨(ofAddAut σ n hσ).derive a.1, derive_mem_ker σ n ord hσ hord a.1⟩
      map_zero' := Subtype.ext (map_zero _)
      map_add' := fun a b => Subtype.ext (map_add _ a.1 b.1) }
  norm :=
    { toFun := fun a => ⟨(ofAddAut σ n hσ).norm a.1, by
        rw [AddMonoidHom.mem_ker, ord_norm_apply σ n ord hσ hord,
          AddMonoidHom.mem_ker.mp a.2, mul_zero]⟩
      map_zero' := Subtype.ext (map_zero _)
      map_add' := fun a b => Subtype.ext (map_add _ a.1 b.1) }
  derive_norm a := Subtype.ext ((ofAddAut σ n hσ).derive_norm a.1)
  norm_derive a := Subtype.ext ((ofAddAut σ n hσ).norm_derive a.1)

@[scoped simp] theorem unitsPair_derive_coe (hord : ∀ b, ord (σ b) = ord b) (a : ↥ord.ker) :
    ((unitsPair σ n ord hσ hord).derive a : B) = σ a.1 - a.1 := rfl

@[scoped simp] theorem unitsPair_norm_coe (hord : ∀ b, ord (σ b) = ord b) (a : ↥ord.ker) :
    ((unitsPair σ n ord hσ hord).norm a : B) = (ofAddAut σ n hσ).norm a.1 := rfl

noncomputable def valuationTriple (hord : ∀ b, ord (σ b) = ord b)
    (hsurj : Function.Surjective ord) : HerbrandTriple ↥ord.ker B ℤ where
  P := unitsPair σ n ord hσ hord
  Q := ofAddAut σ n hσ
  R := intCyclicPair n
  ι := ord.ker.subtype
  π := ord
  ι_injective := Subtype.coe_injective
  π_surjective := hsurj
  exact := by
    ext b
    constructor
    · rintro ⟨a, rfl⟩
      exact a.2
    · intro hb
      exact ⟨⟨b, hb⟩, rfl⟩
  derive_ι a := rfl
  norm_ι a := rfl
  derive_π b := by
    rw [intCyclicPair_derive_apply]
    exact (AddMonoidHom.mem_ker.mp (derive_mem_ker σ n ord hσ hord b)).symm
  norm_π b := by
    rw [intCyclicPair_norm_apply]
    exact (ord_norm_apply σ n ord hσ hord b).symm

@[scoped simp] theorem valuationTriple_R (hord : ∀ b, ord (σ b) = ord b)
    (hsurj : Function.Surjective ord) :
    (valuationTriple σ n ord hσ hord hsurj).R = intCyclicPair n := rfl

@[scoped simp] theorem valuationTriple_Q (hord : ∀ b, ord (σ b) = ord b)
    (hsurj : Function.Surjective ord) :
    (valuationTriple σ n ord hσ hord hsurj).Q = ofAddAut σ n hσ := rfl

@[scoped simp] theorem valuationTriple_P (hord : ∀ b, ord (σ b) = ord b)
    (hsurj : Function.Surjective ord) :
    (valuationTriple σ n ord hσ hord hsurj).P = unitsPair σ n ord hσ hord := rfl

section Gates

def gateOrd : ZMod 4 × ℤ →+ ℤ := AddMonoidHom.snd (ZMod 4) ℤ

scoped instance : Finite ↥gateOrd.ker := by
  refine Finite.of_injective (fun a : ↥gateOrd.ker => a.1.1) ?_
  rintro ⟨⟨a₁, a₂⟩, ha⟩ ⟨⟨b₁, b₂⟩, hb⟩ h
  refine Subtype.ext (Prod.ext h ?_)
  rw [AddMonoidHom.mem_ker] at ha hb
  exact ha.trans hb.symm

end Gates
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology"

end LocalUnitsCarrier
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier"
end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier"

end Fold_LocalUnitsCarrier
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier"

section Fold_LocalUnitsNormIndex

namespace M4aLocalCFT
p2m_export "M4aLocalCFT" "unitsAct unitsNorm unitsDerive unitsDecomp_cohTrivial_of_inertia_eq_bot"
p2m_open "M4aLocalCFT"
namespace LocalUnitsNormIndex

open HerbrandPair LocalUnitsCohomology LocalUnitsCarrier

variable {B : Type*} [AddCommGroup B] (σ : AddAut B) (n : ℕ) (ord : B →+ ℤ)
variable (hσ : σ ^ n = 1)

private def FixedValuationSurjective : Prop :=
  ∀ k : ℤ, ∃ b ∈ (ofAddAut σ n hσ).derive.ker, ord b = k

private def UnitNormSurjective : Prop :=
  ∀ b ∈ (ofAddAut σ n hσ).derive.ker, ord b = 0 → b ∈ (ofAddAut σ n hσ).norm.range

variable {σ n ord}

private noncomputable def ordModN (hσ : σ ^ n = 1) :
    (ofAddAut σ n hσ).derive.ker →+ ZMod n :=
  (Int.castAddHom (ZMod n)).comp (ord.comp (ofAddAut σ n hσ).derive.ker.subtype)

@[scoped simp] private theorem ordModN_apply (hσ : σ ^ n = 1)
    (b : (ofAddAut σ n hσ).derive.ker) :
    ordModN (ord := ord) hσ b = ((ord b.1 : ℤ) : ZMod n) := rfl

private theorem ordModN_surjective (hσ : σ ^ n = 1)
    (hK : FixedValuationSurjective σ n ord hσ) :
    Function.Surjective (ordModN (ord := ord) hσ) := by
  intro z
  obtain ⟨a, ha⟩ := ZMod.intCast_surjective z
  obtain ⟨b, hb, hordb⟩ := hK a
  exact ⟨⟨b, hb⟩, by rw [ordModN_apply, hordb, ha]⟩

private theorem ordModN_ker (hσ : σ ^ n = 1) (hord : ∀ b, ord (σ b) = ord b)
    (hK : FixedValuationSurjective σ n ord hσ)
    (hU : UnitNormSurjective σ n ord hσ) :
    (ordModN (ord := ord) hσ).ker
      = (ofAddAut σ n hσ).norm.range.addSubgroupOf (ofAddAut σ n hσ).derive.ker := by
  ext ⟨b, hb⟩
  simp only [AddMonoidHom.mem_ker, ordModN_apply, AddSubgroup.mem_addSubgroupOf,
    ZMod.intCast_zmod_eq_zero_iff_dvd]
  constructor
  ·
    rintro ⟨k, hk⟩

    obtain ⟨c, hc, hordc⟩ := hK k

    have hnormc : ord ((ofAddAut σ n hσ).norm c) = ord b := by
      rw [ord_norm_apply σ n ord hσ hord, hordc, hk]

    have hmem : b - (ofAddAut σ n hσ).norm c ∈ (ofAddAut σ n hσ).derive.ker := by
      refine AddSubgroup.sub_mem _ hb ?_
      exact AddMonoidHom.mem_ker.mpr ((ofAddAut σ n hσ).derive_norm c)
    have hval : ord (b - (ofAddAut σ n hσ).norm c) = 0 := by
      rw [map_sub, hnormc, sub_self]
    obtain ⟨u, hu⟩ := hU _ hmem hval
    exact ⟨u + c, by rw [map_add, hu]; abel⟩
  ·
    rintro ⟨c, rfl⟩
    exact ⟨ord c, by rw [ord_norm_apply σ n ord hσ hord]⟩

private scoped instance fact_prime_five_locidx : Fact (Nat.Prime 5) := ⟨by decide⟩

section Gates

private theorem gateAut_sq : (1 : AddAut (ℤ × ZMod 3)) ^ 2 = 1 := one_pow 2

private abbrev gateOrd : ℤ × ZMod 3 →+ ℤ := AddMonoidHom.fst ℤ (ZMod 3)

private theorem gateOrd_equivariant (b : ℤ × ZMod 3) :
    gateOrd ((1 : AddAut (ℤ × ZMod 3)) b) = gateOrd b := rfl

private theorem gate_fixedValuationSurjective :
    FixedValuationSurjective (1 : AddAut (ℤ × ZMod 3)) 2 gateOrd gateAut_sq := by
  intro k
  refine ⟨(k, 0), ?_, rfl⟩
  rw [AddMonoidHom.mem_ker, ofAddAut_derive_apply]
  simp

private theorem gate_unitNormSurjective :
    UnitNormSurjective (1 : AddAut (ℤ × ZMod 3)) 2 gateOrd gateAut_sq := by
  rintro ⟨k, x⟩ - hval

  have hk : k = 0 := hval
  subst hk
  refine ⟨(0, 2 * x), ?_⟩
  rw [ofAddAut_norm_apply]

  rw [Finset.sum_congr rfl fun i _ => by rw [one_pow]]
  rw [Finset.sum_const, Finset.card_range]
  refine Prod.ext (by simp) ?_
  show (2 : ℕ) • (2 * x) = x
  revert x
  decide +kernel

private theorem gateAut4_sq : (1 : AddAut (ℤ × ZMod 4)) ^ 2 = 1 := one_pow 2

private abbrev gateOrd4 : ℤ × ZMod 4 →+ ℤ := AddMonoidHom.fst ℤ (ZMod 4)

private theorem trivAut_pow (n : ℕ) : (1 : AddAut ℤ) ^ n = 1 := one_pow n

end Gates
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier"

end LocalUnitsNormIndex
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex"
end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex"

end Fold_LocalUnitsNormIndex
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex"

section Fold_LocalUnitsNormApproximation

open Finset

namespace M4aLocalCFT
p2m_export "M4aLocalCFT" "unitsAct unitsNorm unitsDerive unitsDecomp_cohTrivial_of_inertia_eq_bot"
p2m_open "M4aLocalCFT"
namespace LocalUnitsNormApproximation

variable {B : Type*} [AddCommGroup B]

def FiltrationComplete (filt : ℕ → AddSubgroup B) : Prop :=
  ∀ a : ℕ → B, (∀ k, a (k + 1) - a k ∈ filt k) → ∃ L : B, ∀ k, L - a k ∈ filt k

def FiltrationSeparated (filt : ℕ → AddSubgroup B) : Prop :=
  ∀ b : B, (∀ k, b ∈ filt k) → b = 0

theorem telescope_sub_mem {filt : ℕ → AddSubgroup B} (hanti : Antitone filt) {a : ℕ → B}
    (ha : ∀ j, a (j + 1) - a j ∈ filt j) {k m : ℕ} (hkm : k ≤ m) : a m - a k ∈ filt k := by
  induction m, hkm using Nat.le_induction with
  | base => rw [sub_self]; exact (filt k).zero_mem
  | succ m hkm ih =>
    have h1 : a (m + 1) - a m ∈ filt k := hanti hkm (ha m)
    have h2 := (filt k).add_mem h1 ih
    rwa [sub_add_sub_cancel] at h2

variable {N : B →+ B}

structure NormApproximationData (N : B →+ B) where

  src : ℕ → AddSubgroup B

  tgt : ℕ → AddSubgroup B

  src_antitone' : ∀ k, src (k + 1) ≤ src k

  tgt_antitone' : ∀ k, tgt (k + 1) ≤ tgt k

  map_mem : ∀ k, ∀ x ∈ src k, N x ∈ tgt k

  approx : ∀ k, ∀ u ∈ tgt k, ∃ v ∈ src k, u - N v ∈ tgt (k + 1)

namespace NormApproximationData

variable (D : NormApproximationData N)

theorem src_antitone : Antitone D.src := antitone_nat_of_succ_le D.src_antitone'

theorem src_le_zero (k : ℕ) : D.src k ≤ D.src 0 := D.src_antitone (Nat.zero_le k)

noncomputable def partialApprox {u : B} (hu : u ∈ D.tgt 0) :
    (k : ℕ) → {s : B // s ∈ D.src 0 ∧ u - N s ∈ D.tgt k}
  | 0 => ⟨0, (D.src 0).zero_mem, by simpa using hu⟩
  | k + 1 =>
    ⟨(partialApprox hu k).1 + (D.approx k _ (partialApprox hu k).2.2).choose,
      (D.src 0).add_mem (partialApprox hu k).2.1
        (D.src_le_zero k (D.approx k _ (partialApprox hu k).2.2).choose_spec.1),
      by
        rw [map_add, ← sub_sub]
        exact (D.approx k _ (partialApprox hu k).2.2).choose_spec.2⟩

theorem partialApprox_succ {u : B} (hu : u ∈ D.tgt 0) (k : ℕ) :
    (D.partialApprox hu (k + 1)).1
      = (D.partialApprox hu k).1 + (D.approx k _ (D.partialApprox hu k).2.2).choose := by
  simp only [partialApprox]

theorem partialApprox_succ_sub_mem {u : B} (hu : u ∈ D.tgt 0) (k : ℕ) :
    (D.partialApprox hu (k + 1)).1 - (D.partialApprox hu k).1 ∈ D.src k := by
  rw [D.partialApprox_succ hu k, add_sub_cancel_left]
  exact (D.approx k _ (D.partialApprox hu k).2.2).choose_spec.1

theorem normApproximation_surjective (hcomp : FiltrationComplete D.src)
    (hsep : FiltrationSeparated D.tgt) {u : B} (hu : u ∈ D.tgt 0) :
    ∃ v ∈ D.src 0, N v = u := by

  obtain ⟨L, hL⟩ := hcomp (fun k => (D.partialApprox hu k).1)
    (fun k => D.partialApprox_succ_sub_mem hu k)
  refine ⟨L, ?_, ?_⟩
  ·

    have h0 : L - (D.partialApprox hu 0).1 ∈ D.src 0 := hL 0
    have h1 := (D.src 0).add_mem h0 (D.partialApprox hu 0).2.1
    rwa [sub_add_cancel] at h1
  ·
    refine (sub_eq_zero.mp (hsep _ fun k => ?_)).symm

    have h1 : u - N (D.partialApprox hu k).1 ∈ D.tgt k := (D.partialApprox hu k).2.2
    have h2 : N (L - (D.partialApprox hu k).1) ∈ D.tgt k := D.map_mem k _ (hL k)
    have h3 := (D.tgt k).sub_mem h1 h2
    have harith : u - N (D.partialApprox hu k).1 - N (L - (D.partialApprox hu k).1)
        = u - N L := by
      rw [map_sub]; abel
    rwa [harith] at h3

def ofSingle (filt : ℕ → AddSubgroup B) (hanti : ∀ k, filt (k + 1) ≤ filt k)
    (hstable : ∀ k, ∀ x ∈ filt k, N x ∈ filt k)
    (happrox : ∀ k, ∀ u ∈ filt k, ∃ v ∈ filt k, u - N v ∈ filt (k + 1)) :
    NormApproximationData N where
  src := filt
  tgt := filt
  src_antitone' := hanti
  tgt_antitone' := hanti
  map_mem := hstable
  approx := happrox

@[scoped simp] theorem ofSingle_src (filt : ℕ → AddSubgroup B)
    (hanti : ∀ k, filt (k + 1) ≤ filt k) (hstable : ∀ k, ∀ x ∈ filt k, N x ∈ filt k)
    (happrox : ∀ k, ∀ u ∈ filt k, ∃ v ∈ filt k, u - N v ∈ filt (k + 1)) :
    (ofSingle filt hanti hstable happrox).src = filt := rfl

@[scoped simp] theorem ofSingle_tgt (filt : ℕ → AddSubgroup B)
    (hanti : ∀ k, filt (k + 1) ≤ filt k) (hstable : ∀ k, ∀ x ∈ filt k, N x ∈ filt k)
    (happrox : ∀ k, ∀ u ∈ filt k, ∃ v ∈ filt k, u - N v ∈ filt (k + 1)) :
    (ofSingle filt hanti hstable happrox).tgt = filt := rfl

end NormApproximationData
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData"

scoped instance fact_prime_five_normApprox : Fact (Nat.Prime 5) := ⟨by decide⟩

section Gates

end Gates
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData"

end LocalUnitsNormApproximation
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"
end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

end Fold_LocalUnitsNormApproximation
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

section Fold_LocalUnitsAdic

open Finset WithZero Multiplicative

namespace M4aLocalCFT
p2m_export "M4aLocalCFT" "unitsAct unitsNorm unitsDerive unitsDecomp_cohTrivial_of_inertia_eq_bot"
p2m_open "M4aLocalCFT"
namespace LocalUnitsAdic

open HerbrandPair HerbrandTriple LocalUnitsCohomology LocalUnitsCarrier

variable (L : Type*) [Field L] [Valued L ℤᵐ⁰]

variable {L}

variable (L)

open IsDedekindDomain IsDedekindDomain.HeightOneSpectrum

variable {R : Type*} [CommRing R] [IsDedekindDomain R] (K : Type*) [Field K]
  [Algebra R K] [IsFractionRing R K] (v : HeightOneSpectrum R)

section Gates

end Gates
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

end LocalUnitsAdic
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"
end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

end Fold_LocalUnitsAdic
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

section Fold_LocalUnitsExponentialCut

open Finset WithZero Multiplicative
p2m_open_scoped "Nat Finset.Nat"

namespace M4aLocalCFT
p2m_export "M4aLocalCFT" "unitsAct unitsNorm unitsDerive unitsDecomp_cohTrivial_of_inertia_eq_bot"
p2m_open "M4aLocalCFT"

section ExpI

def expI (k : ℤ) : ℤᵐ⁰ := ((Multiplicative.ofAdd k : Multiplicative ℤ) : ℤᵐ⁰)

@[scoped simp] theorem expI_zero : expI 0 = 1 := rfl

theorem expI_ne_zero (k : ℤ) : expI k ≠ 0 := WithZero.coe_ne_zero

@[scoped simp] theorem expI_le_expI {a b : ℤ} : expI a ≤ expI b ↔ a ≤ b := by
  rw [expI, expI, WithZero.coe_le_coe, Multiplicative.ofAdd_le]

@[scoped simp] private theorem _root_.M4aLocalCFT.expI_lt_expI {a b : ℤ} : expI a < expI b ↔ a < b := by
  rw [expI, expI, WithZero.coe_lt_coe, Multiplicative.ofAdd_lt]

p2m_export "M4aLocalCFT" "expI_lt_expI"
@[scoped simp] theorem expI_mul (a b : ℤ) : expI a * expI b = expI (a + b) := by
  rw [expI, expI, expI, ← WithZero.coe_mul, ← ofAdd_add]

@[scoped simp] theorem expI_inv (a : ℤ) : (expI a)⁻¹ = expI (-a) := by
  rw [expI, expI, ← WithZero.coe_inv, ← ofAdd_neg]

@[scoped simp] theorem expI_pow (a : ℤ) (n : ℕ) : (expI a) ^ n = expI (n * a) := by
  rw [expI, expI, ← WithZero.coe_pow]
  congr 1

theorem le_expI_of_le_expI_of_le {a b : ℤ} {x : ℤᵐ⁰} (hx : x ≤ expI a) (hab : a ≤ b) :
    x ≤ expI b := hx.trans (expI_le_expI.mpr hab)

end ExpI
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"
section Integrality

variable {L : Type*} [Field L] [Valued L ℤᵐ⁰]
variable {p e m : ℕ}

def IsInIdeal (m : ℕ) (x : L) : Prop := Valued.v x ≤ expI (-(m : ℤ))

theorem isInIdeal_def {m : ℕ} {x : L} :
    IsInIdeal m x ↔ Valued.v x ≤ expI (-(m : ℤ)) := Iff.rfl

theorem isInIdeal_zero (m : ℕ) : IsInIdeal m (0 : L) := by
  rw [isInIdeal_def, Valuation.map_zero]
  exact zero_le

theorem IsInIdeal.add {m : ℕ} {x y : L} (hx : IsInIdeal m x) (hy : IsInIdeal m y) :
    IsInIdeal m (x + y) :=
  Valuation.map_add_le _ hx hy

theorem IsInIdeal.neg {m : ℕ} {x : L} (hx : IsInIdeal m x) : IsInIdeal m (-x) := by
  rwa [isInIdeal_def, Valuation.map_neg]

theorem val_mul_le_expI {a b : ℤ} {x y : L} (hx : Valued.v x ≤ expI a)
    (hy : Valued.v y ≤ expI b) : Valued.v (x * y) ≤ expI (a + b) := by
  rw [Valuation.map_mul, ← expI_mul]
  exact mul_le_mul' hx hy

theorem val_pow_le_expI {a : ℤ} {x : L} (hx : Valued.v x ≤ expI a) (n : ℕ) :
    Valued.v (x ^ n) ≤ expI (n * a) := by
  rw [Valuation.map_pow, ← expI_pow]
  exact pow_le_pow_left' hx n

theorem IsInIdeal.mono {a b : ℕ} {x : L} (hx : IsInIdeal a x) (hba : b ≤ a) :
    IsInIdeal b x :=
  le_expI_of_le_expI_of_le hx (by omega)

end Integrality
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

end Fold_LocalUnitsExponentialCut
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

section Fold_LocalUnitsNormHensel

open Finset WithZero Multiplicative

namespace M4aLocalCFT
p2m_export "M4aLocalCFT" "unitsAct unitsNorm unitsDerive unitsDecomp_cohTrivial_of_inertia_eq_bot"
p2m_open "M4aLocalCFT"
namespace LocalUnitsNormHensel

open HerbrandPair LocalUnitsCohomology LocalUnitsCarrier LocalUnitsAdic
open LocalUnitsNormApproximation LocalUnitsNormIndex

variable (L : Type*) [Field L] [Valued L ℤᵐ⁰]

theorem val_one_mul {a b : L} (ha : (Valued.v a : ℤᵐ⁰) = 1) :
    (Valued.v (a * b) : ℤᵐ⁰) = Valued.v b := by
  rw [Valuation.map_mul, ha, one_mul]

theorem isInIdeal_one_mul {k : ℕ} {a b : L} (ha : (Valued.v a : ℤᵐ⁰) = 1)
    (hb : IsInIdeal k b) : IsInIdeal k (a * b) := by
  rwa [isInIdeal_def, val_one_mul L ha]

variable {L}

variable (L)

def higherUnits (k : ℕ) : AddSubgroup (Additive Lˣ) where
  carrier := {x | (Valued.v ((x.toMul : Lˣ) : L) : ℤᵐ⁰) = 1
    ∧ IsInIdeal k (((x.toMul : Lˣ) : L) - 1)}
  zero_mem' := by
    refine ⟨?_, ?_⟩
    · show (Valued.v (((1 : Lˣ) : L)) : ℤᵐ⁰) = 1
      rw [Units.val_one, Valuation.map_one]
    · show IsInIdeal k (((1 : Lˣ) : L) - 1)
      rw [Units.val_one, sub_self]
      exact isInIdeal_zero k
  add_mem' := by
    rintro x y ⟨hx1, hx2⟩ ⟨hy1, hy2⟩
    have hcoe : (((x + y).toMul : Lˣ) : L)
        = ((x.toMul : Lˣ) : L) * ((y.toMul : Lˣ) : L) := by
      rw [toMul_add, Units.val_mul]
    refine ⟨?_, ?_⟩
    · rw [hcoe, val_one_mul L hx1, hy1]
    · rw [hcoe]
      have hsplit : ((x.toMul : Lˣ) : L) * ((y.toMul : Lˣ) : L) - 1
          = ((x.toMul : Lˣ) : L) * (((y.toMul : Lˣ) : L) - 1)
            + (((x.toMul : Lˣ) : L) - 1) := by ring
      rw [hsplit]
      exact (isInIdeal_one_mul L hx1 hy2).add hx2
  neg_mem' := by
    rintro x ⟨hx1, hx2⟩
    have hcoe : (((-x).toMul : Lˣ) : L) = ((x.toMul⁻¹ : Lˣ) : L) := by
      rw [toMul_neg]

    have hprod : ((x.toMul⁻¹ : Lˣ) : L) * ((x.toMul : Lˣ) : L) = 1 := by
      rw [← Units.val_mul, inv_mul_cancel, Units.val_one]
    have hinv1 : (Valued.v ((x.toMul⁻¹ : Lˣ) : L) : ℤᵐ⁰) = 1 := by
      have h := congrArg (Valued.v : L → ℤᵐ⁰) hprod
      rw [Valuation.map_mul, hx1, mul_one, Valuation.map_one] at h
      exact h
    refine ⟨by rw [hcoe]; exact hinv1, ?_⟩
    rw [hcoe]
    have hsplit : ((x.toMul⁻¹ : Lˣ) : L) - 1
        = -(((x.toMul⁻¹ : Lˣ) : L) * (((x.toMul : Lˣ) : L) - 1)) := by
      rw [mul_sub, hprod, mul_one, neg_sub]
    rw [hsplit]
    exact (isInIdeal_one_mul L hinv1 hx2).neg

theorem mem_higherUnits_iff {k : ℕ} {x : Additive Lˣ} :
    x ∈ higherUnits L k
      ↔ (Valued.v ((x.toMul : Lˣ) : L) : ℤᵐ⁰) = 1
        ∧ IsInIdeal k (((x.toMul : Lˣ) : L) - 1) := Iff.rfl

theorem higherUnits_antitone' (k : ℕ) : higherUnits L (k + 1) ≤ higherUnits L k := by
  rintro x ⟨hx1, hx2⟩
  exact ⟨hx1, hx2.mono (Nat.le_succ k)⟩

theorem higherUnits_antitone : Antitone (higherUnits L) :=
  antitone_nat_of_succ_le (higherUnits_antitone' L)

namespace FiltrationSeparated
private theorem _root_.M4aLocalCFT.LocalUnitsNormHensel.FiltrationSeparated.mono {B : Type*} [AddCommGroup B]
    {filt filt' : ℕ → AddSubgroup B} (hle : ∀ k, filt' k ≤ filt k)
    (hsep : FiltrationSeparated filt) : FiltrationSeparated filt' :=
  fun b hb => hsep b fun k => hle k (hb k)

end FiltrationSeparated
p2m_export "M4aLocalCFT.LocalUnitsNormHensel" "FiltrationSeparated.mono"
theorem higherUnits_separated : FiltrationSeparated (higherUnits L) := by
  intro x hx
  by_contra hx0

  have hne : ((x.toMul : Lˣ) : L) - 1 ≠ 0 := by
    intro h
    apply hx0
    have hcoe : ((x.toMul : Lˣ) : L) = ((1 : Lˣ) : L) := by
      rw [Units.val_one]
      exact sub_eq_zero.mp h
    have hunit : (x.toMul : Lˣ) = (1 : Lˣ) := Units.ext hcoe
    exact Additive.toMul.injective (hunit.trans toMul_zero.symm)

  have hv0 : (Valued.v (((x.toMul : Lˣ) : L) - 1) : ℤᵐ⁰) ≠ 0 :=
    (Valued.v.ne_zero_iff).mpr hne
  set a : ℤ := (WithZero.unzero hv0).toAdd with ha
  have hva : (Valued.v (((x.toMul : Lˣ) : L) - 1) : ℤᵐ⁰) = expI a := by
    rw [expI, ha, ofAdd_toAdd, WithZero.coe_unzero]

  have hk := (hx (a.natAbs + 1)).2
  rw [isInIdeal_def, hva, expI_le_expI] at hk
  omega

variable {L}

variable (L)

section Gates

end Gates
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

end LocalUnitsNormHensel
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"
end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

end Fold_LocalUnitsNormHensel
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

section Fold_HcompBrick

set_option autoImplicit false

open Finset WithZero Multiplicative IsLocalRing

namespace M4aLocalCFT
p2m_export "M4aLocalCFT" "unitsAct unitsNorm unitsDerive unitsDecomp_cohTrivial_of_inertia_eq_bot"
p2m_open "M4aLocalCFT"
namespace HcompBrick

open LocalUnitsNormApproximation LocalUnitsNormHensel

variable {L : Type*} [Field L] [Valued L ℤᵐ⁰]

theorem expI_lt_expI {a b : ℤ} (h : a < b) : expI a < expI b := by
  refine lt_of_le_of_ne (expI_le_expI.mpr h.le) fun hc => ?_
  rw [expI, expI, WithZero.coe_inj] at hc
  have : a = b := congrArg Multiplicative.toAdd hc
  omega

theorem expI_neg (a : ℤ) : expI (-a) = (expI a)⁻¹ := by
  rw [expI, expI, ← WithZero.coe_inv, ofAdd_neg]

section Bridges

variable (O : ValuationSubring L) (hO : ∀ x : L, x ∈ O ↔ (Valued.v x : ℤᵐ⁰) ≤ 1)

include hO in
theorem isUnit_of_val_eq_one {x : ↥O} (hx : (Valued.v (x : L) : ℤᵐ⁰) = 1) : IsUnit x := by
  have hne : (x : L) ≠ 0 := Valued.v.ne_zero_iff.mp (by rw [hx]; exact one_ne_zero)
  have hinv : ((x : L)⁻¹) ∈ O := (hO _).mpr (by rw [Valued.v.map_inv, hx, inv_one])
  refine isUnit_iff_exists_inv.mpr ⟨⟨(x : L)⁻¹, hinv⟩, ?_⟩
  exact Subtype.ext (by push_cast; exact mul_inv_cancel₀ hne)

include hO in
theorem pi_mem_maximalIdeal {π : ↥O} (hπ : (Valued.v (π : L) : ℤᵐ⁰) = expI (-1)) :
    π ∈ maximalIdeal ↥O := by
  rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
  intro hu
  obtain ⟨z, hz⟩ := isUnit_iff_exists_inv.mp hu
  have h1 : (Valued.v (((π * z : ↥O) : L)) : ℤᵐ⁰) = 1 := by
    rw [hz]; push_cast; exact Valued.v.map_one
  have hle : (Valued.v ((z : L)) : ℤᵐ⁰) ≤ 1 := (hO _).mp z.2
  have hcontra : (1 : ℤᵐ⁰) ≤ expI (-1) := by
    calc (1 : ℤᵐ⁰) = Valued.v (((π * z : ↥O) : L)) := h1.symm
      _ = Valued.v ((π : L)) * Valued.v ((z : L)) := by push_cast; exact Valued.v.map_mul _ _
      _ ≤ Valued.v ((π : L)) * 1 := by gcongr
      _ = expI (-1) := by rw [mul_one, hπ]
  rw [show (1 : ℤᵐ⁰) = expI 0 from rfl, expI_le_expI] at hcontra
  omega

include hO in
theorem val_le_of_mem_maximalIdeal {x : ↥O} (hx : x ∈ maximalIdeal ↥O) :
    (Valued.v (x : L) : ℤᵐ⁰) ≤ expI (-1) := by
  rcases eq_or_ne (x : L) 0 with h0 | hne
  · rw [h0, Valued.v.map_zero]; exact zero_le'
  · have hlt : (Valued.v (x : L) : ℤᵐ⁰) < 1 := by
      rcases lt_or_eq_of_le ((hO _).mp x.2) with h | h
      · exact h
      · exact absurd (isUnit_of_val_eq_one O hO h)
          (mem_nonunits_iff.mp ((IsLocalRing.mem_maximalIdeal _).mp hx))
    have hv0 : (Valued.v (x : L) : ℤᵐ⁰) ≠ 0 := Valued.v.ne_zero_iff.mpr hne
    rw [← WithZero.coe_unzero hv0] at hlt ⊢
    rw [show (1 : ℤᵐ⁰) = ((ofAdd (0 : ℤ) : Multiplicative ℤ) : ℤᵐ⁰) from rfl,
      WithZero.coe_lt_coe] at hlt
    rw [show expI (-1) = ((ofAdd (-1 : ℤ) : Multiplicative ℤ) : ℤᵐ⁰) from rfl,
      WithZero.coe_le_coe]
    rw [← ofAdd_toAdd (WithZero.unzero hv0)] at hlt ⊢
    rw [ofAdd_lt] at hlt
    rw [ofAdd_le]
    omega

include hO in
theorem isInIdeal_of_mem_pow {k : ℕ} {x : ↥O} (hx : x ∈ maximalIdeal ↥O ^ k) :
    IsInIdeal k ((x : L)) := by
  induction k generalizing x with
  | zero =>
    rw [isInIdeal_def, show (-((0 : ℕ) : ℤ)) = 0 by norm_num, show expI 0 = 1 from rfl]
    exact (hO _).mp x.2
  | succ k ih =>
    rw [pow_succ] at hx
    refine Submodule.mul_induction_on hx (fun r hr s hs => ?_) (fun u v hu hv => ?_)
    · have h1 : Valued.v ((r : L)) ≤ expI (-(k : ℤ)) := by
        have := ih hr; rwa [isInIdeal_def] at this
      have h2 : Valued.v ((s : L)) ≤ expI (-1) := val_le_of_mem_maximalIdeal O hO hs
      have hmul := val_mul_le_expI h1 h2
      rw [isInIdeal_def]
      have : ((r * s : ↥O) : L) = (r : L) * (s : L) := by push_cast; ring
      rw [this]
      exact le_expI_of_le_expI_of_le hmul (by omega)
    · rw [isInIdeal_def] at hu hv ⊢
      have : ((u + v : ↥O) : L) = (u : L) + (v : L) := by push_cast; ring
      rw [this]
      exact (IsInIdeal.add (x := (u : L)) (y := (v : L)) hu hv)

include hO in
theorem mem_pow_of_isInIdeal {π : ↥O} (hπ : (Valued.v (π : L) : ℤᵐ⁰) = expI (-1))
    {k : ℕ} {x : ↥O} (hx : IsInIdeal k ((x : L))) : x ∈ maximalIdeal ↥O ^ k := by
  have hπne : (π : L) ≠ 0 := Valued.v.ne_zero_iff.mp (by rw [hπ]; exact expI_ne_zero _)
  have hπinv : Valued.v ((π : L)⁻¹) = expI 1 := by
    rw [Valued.v.map_inv, hπ, expI_neg, inv_inv]
  have h2 : Valued.v (((π : L)⁻¹) ^ k) ≤ expI ((k : ℤ) * 1) := val_pow_le_expI hπinv.le k
  have h2' : Valued.v (((π : L)⁻¹) ^ k) ≤ expI ((k : ℤ)) := le_expI_of_le_expI_of_le h2 (by omega)
  have hxv : Valued.v ((x : L)) ≤ expI (-(k : ℤ)) := by rwa [isInIdeal_def] at hx
  have hyval : Valued.v ((x : L) * ((π : L)⁻¹) ^ k) ≤ 1 := by
    have := val_mul_le_expI hxv h2'
    have h0 := le_expI_of_le_expI_of_le this (by omega : (-(k : ℤ)) + k ≤ 0)
    rwa [show expI 0 = 1 from rfl] at h0
  have hymem : (x : L) * ((π : L)⁻¹) ^ k ∈ O := (hO _).mpr hyval
  have hx_eq : x = π ^ k * (⟨_, hymem⟩ : ↥O) := by
    apply Subtype.ext
    push_cast
    field_simp
    rw [one_div, inv_pow, mul_assoc, mul_inv_cancel₀ (pow_ne_zero _ hπne), mul_one]
  rw [hx_eq]
  exact Ideal.mul_mem_right _ _ (Ideal.pow_mem_pow (pi_mem_maximalIdeal O hO hπ) k)

omit [Valued L ℤᵐ⁰] in
theorem smulTop_pow_eq (k : ℕ) :
    ((maximalIdeal ↥O ^ k • ⊤ : Ideal ↥O)) = maximalIdeal ↥O ^ k := by
  refine le_antisymm (Submodule.smul_le.mpr fun r hr n _ => ?_) fun x hx => ?_
  · simpa using Ideal.mul_mem_right n _ hr
  · simpa using Submodule.smul_mem_smul hx (Submodule.mem_top (x := (1 : ↥O)))

end Bridges
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

theorem higherUnits_complete_of_isAdicComplete
    (O : ValuationSubring L) (hO : ∀ x : L, x ∈ O ↔ (Valued.v x : ℤᵐ⁰) ≤ 1)
    (π : ↥O) (hπ : (Valued.v (π : L) : ℤᵐ⁰) = expI (-1))
    [IsAdicComplete (maximalIdeal ↥O) ↥O] :
    FiltrationComplete (higherUnits L) := by
  intro a ha
  have htel : ∀ {k m : ℕ}, k ≤ m → a m - a k ∈ higherUnits L k := fun {k m} hkm =>
    telescope_sub_mem (higherUnits_antitone L) ha hkm
  have hy0 : ∀ m : ℕ, (Valued.v ((((a m - a 0).toMul : Lˣ) : L)) : ℤᵐ⁰) = 1 := fun m =>
    ((mem_higherUnits_iff _).mp (htel (Nat.zero_le m))).1
  set y : ℕ → ↥O := fun m => ⟨(((a m - a 0).toMul : Lˣ) : L), (hO _).mpr (hy0 m).le⟩ with hydef
  have hycoe : ∀ m : ℕ, ((y m : ↥O) : L) = (((a m - a 0).toMul : Lˣ) : L) := fun m => rfl

  have hsmod : ∀ {m n : ℕ}, m ≤ n →
      y m ≡ y n [SMOD ((maximalIdeal ↥O ^ m • ⊤ : Ideal ↥O))] := by
    intro m n hmn
    rw [SModEq.sub_mem, smulTop_pow_eq O]
    refine mem_pow_of_isInIdeal O hO hπ ?_
    have hw := (mem_higherUnits_iff _).mp (htel hmn)
    have hfac : ((y m - y n : ↥O) : L)
        = (((a m - a 0).toMul : Lˣ) : L) * (1 - (((a n - a m).toMul : Lˣ) : L)) := by
      have hsplit : a n - a 0 = (a n - a m) + (a m - a 0) := by abel
      have : ((y m - y n : ↥O) : L) = ((y m : ↥O) : L) - ((y n : ↥O) : L) := by push_cast; ring
      rw [this, hycoe, hycoe, hsplit, toMul_add]
      push_cast
      ring
    rw [isInIdeal_def, hfac]
    have h1 : Valued.v ((((a m - a 0).toMul : Lˣ) : L)) ≤ expI 0 := by
      rw [show expI 0 = 1 from rfl]; exact (hy0 m).le
    have h2 : Valued.v ((1 - (((a n - a m).toMul : Lˣ) : L))) ≤ expI (-(m : ℤ)) := by
      have := hw.2.neg
      rw [isInIdeal_def] at this
      rwa [show -((((a n - a m).toMul : Lˣ) : L) - 1) = 1 - (((a n - a m).toMul : Lˣ) : L)
        by ring] at this
    exact le_expI_of_le_expI_of_le (val_mul_le_expI h1 h2) (by omega)
  obtain ⟨Q, hQ⟩ := IsPrecomplete.prec inferInstance fun {m n} hmn => hsmod hmn

  have hQk : ∀ k : ℕ, IsInIdeal k (((Q - y k : ↥O) : L)) := by
    intro k
    have h1 : (y k - Q : ↥O) ∈ maximalIdeal ↥O ^ k := by
      have := hQ k; rwa [SModEq.sub_mem, smulTop_pow_eq O] at this
    have h2 : (Q - y k : ↥O) ∈ maximalIdeal ↥O ^ k := by
      have := (maximalIdeal ↥O ^ k).neg_mem h1; rwa [neg_sub] at this
    exact isInIdeal_of_mem_pow O hO h2

  have hQv : (Valued.v ((Q : L)) : ℤᵐ⁰) = 1 := by
    have hsmall : Valued.v (((Q - y 1 : ↥O) : L)) ≤ expI (-1) := by
      have := hQk 1
      rw [isInIdeal_def] at this
      exact le_expI_of_le_expI_of_le this (by omega)
    have hy1 : Valued.v (((y 1 : ↥O) : L)) = 1 := by rw [hycoe]; exact hy0 1
    have hlt : Valued.v (((Q - y 1 : ↥O) : L)) < Valued.v (((y 1 : ↥O) : L)) := by
      rw [hy1]
      exact lt_of_le_of_lt hsmall (by
        rw [show (1 : ℤᵐ⁰) = expI 0 from rfl]; exact expI_lt_expI (by omega))
    have hexp : (Q : L) = (((Q - y 1 : ↥O) : L)) + (((y 1 : ↥O) : L)) := by push_cast; ring
    rw [hexp, Valued.v.map_add_eq_of_lt_right hlt, hy1]
  have hQne : (Q : L) ≠ 0 := Valued.v.ne_zero_iff.mp (by rw [hQv]; exact one_ne_zero)

  refine ⟨Additive.ofMul (Units.mk0 ((Q : L)) hQne * (a 0).toMul), fun k => ?_⟩
  have hwk : ((((Additive.ofMul (Units.mk0 ((Q : L)) hQne * (a 0).toMul) - a k).toMul : Lˣ)) : L)
      = (Q : L) / (((a k - a 0).toMul : Lˣ) : L) := by
    rw [toMul_sub, toMul_ofMul]
    have hak0 : ((a k - a 0).toMul : Lˣ) = (a k).toMul / (a 0).toMul := by rw [toMul_sub]
    push_cast [hak0, Units.val_mk0]
    have hu0 : (((a 0).toMul : Lˣ) : L) ≠ 0 := Units.ne_zero _
    have huk : (((a k).toMul : Lˣ) : L) ≠ 0 := Units.ne_zero _
    field_simp
  have hykne : (((a k - a 0).toMul : Lˣ) : L) ≠ 0 := Units.ne_zero _
  rw [mem_higherUnits_iff _, hwk]
  constructor
  · rw [Valued.v.map_div, hQv, hy0 k, div_one]
  · have hdiff : (Q : L) / (((a k - a 0).toMul : Lˣ) : L) - 1
        = (((Q - y k : ↥O) : L)) / (((a k - a 0).toMul : Lˣ) : L) := by
      rw [show (((Q - y k : ↥O) : L)) = (Q : L) - (((a k - a 0).toMul : Lˣ) : L) by
        push_cast [hycoe]; ring]
      field_simp
    rw [isInIdeal_def, hdiff, Valued.v.map_div, hy0 k, div_one]
    have := hQk k
    rwa [isInIdeal_def] at this

end HcompBrick
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"
end M4aLocalCFT
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

end Fold_HcompBrick
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

section PartL1

set_option autoImplicit false

open Finset WithZero Multiplicative
p2m_open "M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormHensel"

namespace M4aHerbrand
p2m_export "M4aHerbrand" "GenuineDescent.genuineBaseChange GenuineDescent.genuineBaseChange_β AdeleBaseChange Bridge.genuineβ_fst ArchSemilocal.extLiesOver adeleBaseChange_local_rigidity"
namespace A3L1
p2m_open "M4aHerbrand"

section Generic

variable {L : Type*} [Field L] [Valued L ℤᵐ⁰]

theorem filtrationComplete_shift {B : Type*} [AddCommGroup B] {filt : ℕ → AddSubgroup B}
    (hanti : Antitone filt) (hcomp : FiltrationComplete filt) (m : ℕ) :
    FiltrationComplete (fun k => filt (m + k)) := by
  intro a ha
  obtain ⟨x, hx⟩ := hcomp (fun j => a (j - m)) (fun j => by
    by_cases hj : m ≤ j
    · have h1 : j + 1 - m = (j - m) + 1 := by omega
      show a (j + 1 - m) - a (j - m) ∈ filt j
      rw [h1]
      exact hanti (show j ≤ m + (j - m) by omega) (ha (j - m))
    · have h1 : j + 1 - m = 0 := by omega
      have h2 : j - m = 0 := by omega
      show a (j + 1 - m) - a (j - m) ∈ filt j
      rw [h1, h2, sub_self]
      exact (filt j).zero_mem)
  refine ⟨x, fun k => ?_⟩
  have h := hx (m + k)
  simp only [Nat.add_sub_cancel_left] at h
  exact h

theorem filtrationSeparated_shift {B : Type*} [AddCommGroup B] {filt : ℕ → AddSubgroup B}
    (hanti : Antitone filt) (hsep : FiltrationSeparated filt) (m : ℕ) :
    FiltrationSeparated (fun k => filt (m + k)) :=
  FiltrationSeparated.mono (fun k => hanti (Nat.le_add_left k m)) hsep

theorem v_natCast_le_one (n : ℕ) : Valued.v (n : L) ≤ (1 : ℤᵐ⁰) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.cast_succ]
    exact (Valued.v.map_add _ _).trans (max_le ih (le_of_eq Valued.v.map_one))

theorem isInIdeal_mul {a b : ℕ} {x y : L} (hx : IsInIdeal a x) (hy : IsInIdeal b y) :
    IsInIdeal (a + b) (x * y) := by
  have h := val_mul_le_expI hx hy
  rwa [show (-(a : ℤ)) + (-(b : ℤ)) = -((a + b : ℕ) : ℤ) by push_cast; ring] at h

theorem isInIdeal_pow {a : ℕ} {x : L} (hx : IsInIdeal a x) (n : ℕ) :
    IsInIdeal (n * a) (x ^ n) := by
  have h := val_pow_le_expI hx n
  rwa [show ((n : ℕ) : ℤ) * (-(a : ℤ)) = -((n * a : ℕ) : ℤ) by push_cast; ring] at h

theorem v_eq_one_of_isInIdeal {x : L} {j : ℕ} (hx : IsInIdeal j (x - 1)) (hj : 1 ≤ j) :
    Valued.v x = 1 := by
  have hlt : Valued.v (x - 1) < Valued.v (1 : L) := by
    rw [Valuation.map_one]
    refine lt_of_le_of_lt hx ?_
    rw [← expI_zero, expI_lt_expI]
    omega
  have h := Valued.v.map_add_eq_of_lt_left hlt
  rwa [add_sub_cancel, Valuation.map_one] at h

variable {q e : ℕ}

theorem isInIdeal_natCast_of_v (hv : Valued.v (q : L) = expI (-(e : ℤ))) : IsInIdeal e (q : L) :=
  le_of_eq hv

theorem natCast_ne_zero_of_v (hv : Valued.v (q : L) = expI (-(e : ℤ))) : (q : L) ≠ 0 := by
  intro h
  rw [h, Valuation.map_zero] at hv
  exact expI_ne_zero _ hv.symm

theorem isInIdeal_choose (hq : q.Prime) (hv : Valued.v (q : L) = expI (-(e : ℤ)))
    {i : ℕ} (hi0 : i ≠ 0) (hiq : i < q) : IsInIdeal e ((q.choose i : ℕ) : L) := by
  obtain ⟨c, hc⟩ := hq.dvd_choose_self hi0 hiq
  rw [hc, Nat.cast_mul]
  have h0 : IsInIdeal 0 (c : L) := by
    rw [isInIdeal_def]
    exact v_natCast_le_one (L := L) c
  simpa using isInIdeal_mul (isInIdeal_natCast_of_v hv) h0

omit [Valued L ℤᵐ⁰] in

theorem one_add_pow_eq (y : L) (r : ℕ) :
    (1 + y) ^ (r + 1 + 1)
      = (∑ i ∈ range (r + 1), y ^ (i + 1 + 1) * (((r + 1 + 1).choose (i + 1 + 1) : ℕ) : L))
        + y * ((r + 1 + 1 : ℕ) : L) + 1 := by
  rw [add_comm (1 : L) y, add_pow, sum_range_succ', sum_range_succ']
  simp only [one_pow, mul_one, pow_zero, zero_add, pow_one, Nat.choose_zero_right, Nat.cast_one,
    Nat.choose_one_right]

theorem tail_estimate (hq : q.Prime) (hv : Valued.v (q : L) = expI (-(e : ℤ)))
    {y : L} {j : ℕ} (hy : IsInIdeal j y) (hj : 1 ≤ j) (hqj : j + e + 1 ≤ q * j) :
    IsInIdeal (j + e + 1) ((1 + y) ^ q - 1 - (q : L) * y) := by
  obtain ⟨r, rfl⟩ : ∃ r, q = r + 1 + 1 := ⟨q - 2, by have := hq.two_le; omega⟩
  rw [one_add_pow_eq y r,
    show (∑ i ∈ range (r + 1), y ^ (i + 1 + 1) * (((r + 1 + 1).choose (i + 1 + 1) : ℕ) : L))
        + y * ((r + 1 + 1 : ℕ) : L) + 1 - 1 - ((r + 1 + 1 : ℕ) : L) * y
        = ∑ i ∈ range (r + 1), y ^ (i + 1 + 1) * (((r + 1 + 1).choose (i + 1 + 1) : ℕ) : L) by ring]
  rw [isInIdeal_def]
  refine Valued.v.map_sum_le fun i hi => ?_
  rw [mem_range] at hi
  rw [← isInIdeal_def]
  rcases Nat.lt_or_ge (i + 1 + 1) (r + 1 + 1) with hlt | hge
  ·
    have hC := isInIdeal_choose hq hv (by omega : i + 1 + 1 ≠ 0) hlt
    have hY := isInIdeal_pow hy (i + 1 + 1)
    refine (isInIdeal_mul hY hC).mono ?_
    have h2 : 2 * j ≤ (i + 1 + 1) * j := Nat.mul_le_mul_right j (by omega)
    omega
  ·
    have heq : i + 1 + 1 = r + 1 + 1 := by omega
    rw [heq, Nat.choose_self, Nat.cast_one, mul_one]
    exact (isInIdeal_pow hy (r + 1 + 1)).mono hqj

theorem pow_sub_one_estimate (hq : q.Prime) (hv : Valued.v (q : L) = expI (-(e : ℤ)))
    {y : L} {j : ℕ} (hy : IsInIdeal j y) (hj : 1 ≤ j) (hqj : j + e + 1 ≤ q * j) :
    IsInIdeal (j + e) ((1 + y) ^ q - 1) := by
  have h1 := tail_estimate hq hv hy hj hqj
  have h2 : IsInIdeal (e + j) ((q : L) * y) := isInIdeal_mul (isInIdeal_natCast_of_v hv) hy
  have h3 := (h1.mono (Nat.le_succ _)).add (h2.mono (le_of_eq (Nat.add_comm j e)))
  rwa [sub_add_cancel] at h3

variable (L) in

def powN (q : ℕ) : Additive Lˣ →+ Additive Lˣ := MonoidHom.toAdditive (powMonoidHom q)

omit [Valued L ℤᵐ⁰] in
theorem toMul_powN (q : ℕ) (x : Additive Lˣ) : (powN L q x).toMul = x.toMul ^ q := rfl

theorem level_bound (hq : q.Prime) {m : ℕ} (hqm : m + e + 1 ≤ q * m) (k : ℕ) :
    (m + k) + e + 1 ≤ q * (m + k) := by
  have h1 := Nat.mul_add q m k
  have h2 : k ≤ q * k := Nat.le_mul_of_pos_left k hq.pos
  omega

noncomputable def powData (hq : q.Prime) (hv : Valued.v (q : L) = expI (-(e : ℤ)))
    (m : ℕ) (hm : 1 ≤ m) (hqm : m + e + 1 ≤ q * m) : NormApproximationData (powN L q) where
  src k := higherUnits L (m + k)
  tgt k := higherUnits L (m + e + k)
  src_antitone' k := higherUnits_antitone' L (m + k)
  tgt_antitone' k := higherUnits_antitone' L (m + e + k)
  map_mem k x hx := by
    obtain ⟨hx1, hx2⟩ := (mem_higherUnits_iff L).mp hx
    have hj : 1 ≤ m + k := by omega
    refine (mem_higherUnits_iff L).mpr ⟨?_, ?_⟩
    · rw [toMul_powN, Units.val_pow_eq_pow_val, Valuation.map_pow, hx1, one_pow]
    · rw [toMul_powN, Units.val_pow_eq_pow_val]
      have h := pow_sub_one_estimate hq hv hx2 hj (level_bound hq hqm k)
      rw [add_sub_cancel] at h
      exact h.mono (by omega)
  approx k u hu := by
    obtain ⟨hu1, hu2⟩ := (mem_higherUnits_iff L).mp hu
    have hq0 : (q : L) ≠ 0 := natCast_ne_zero_of_v hv
    set U : L := ((u.toMul : Lˣ) : L) with hU
    set y : L := (U - 1) / (q : L) with hy
    have hvy : IsInIdeal (m + k) y := by
      rw [isInIdeal_def, hy, map_div₀, hv, div_eq_mul_inv, expI_inv, neg_neg]
      have h := mul_le_mul' hu2 (le_refl (expI (e : ℤ)))
      rw [expI_mul] at h
      refine h.trans (le_of_eq ?_)
      congr 1
      push_cast
      ring
    have hjk : 1 ≤ m + k := by omega
    have hqj : (m + k) + e + 1 ≤ q * (m + k) := level_bound hq hqm k
    have hX1 : Valued.v (1 + y) = 1 :=
      v_eq_one_of_isInIdeal (by rwa [add_sub_cancel_left]) hjk
    have hX0 : (1 + y) ≠ 0 := by
      intro h
      rw [h, Valuation.map_zero] at hX1
      exact zero_ne_one hX1
    refine ⟨Additive.ofMul (Units.mk0 (1 + y) hX0), (mem_higherUnits_iff L).mpr ⟨?_, ?_⟩, ?_⟩
    · simpa using hX1
    · simpa [add_sub_cancel_left] using hvy
    · have hXq0 : (1 + y) ^ q ≠ 0 := pow_ne_zero _ hX0
      have hval : (((u - powN L q (Additive.ofMul (Units.mk0 (1 + y) hX0))).toMul : Lˣ) : L)
          = U / (1 + y) ^ q := by
        rw [toMul_sub, Units.val_div_eq_div_val, toMul_powN, toMul_ofMul, Units.val_pow_eq_pow_val,
          Units.val_mk0]
      refine (mem_higherUnits_iff L).mpr ⟨?_, ?_⟩
      · rw [hval, map_div₀, hu1, Valuation.map_pow, hX1, one_pow, div_one]
      · rw [hval, div_sub_one hXq0, isInIdeal_def, map_div₀, Valuation.map_pow, hX1, one_pow,
          div_one, ← isInIdeal_def]
        have ht := tail_estimate hq hv hvy hjk hqj
        have hqy : (q : L) * y = U - 1 := by
          rw [hy]
          field_simp
        have hUq : U - (1 + y) ^ q = -((1 + y) ^ q - 1 - (q : L) * y) := by
          rw [hqy]
          ring
        rw [hUq]
        exact (ht.neg).mono (by omega)

theorem exists_pow_prime_eq (hq : q.Prime) (hv : Valued.v (q : L) = expI (-(e : ℤ)))
    (hcomp : FiltrationComplete (higherUnits L))
    (m : ℕ) (hm : 1 ≤ m) (hqm : m + e + 1 ≤ q * m)
    {u : Additive Lˣ} (hu : u ∈ higherUnits L (m + e)) :
    ∃ x ∈ higherUnits L m, powN L q x = u := by
  obtain ⟨x, hx, hxu⟩ := (powData hq hv m hm hqm).normApproximation_surjective
    (filtrationComplete_shift (higherUnits_antitone L) hcomp m)
    (filtrationSeparated_shift (higherUnits_antitone L) (higherUnits_separated L) (m + e))
    (u := u) (by first | exact hu | simpa using hu)
  exact ⟨x, by first | exact hx | simpa using hx, hxu⟩

theorem exists_pow_prime_pow_eq (hq : q.Prime) (hv : Valued.v (q : L) = expI (-(e : ℤ)))
    (hcomp : FiltrationComplete (higherUnits L)) (k : ℕ) :
    ∀ (m : ℕ), 1 ≤ m → m + e + 1 ≤ q * m →
      ∀ u ∈ higherUnits L (m + k * e), ∃ x ∈ higherUnits L m, powN L (q ^ k) x = u := by
  induction k with
  | zero =>
    intro m _ _ u hu
    refine ⟨u, by simpa using hu, ?_⟩
    apply Additive.toMul.injective
    rw [toMul_powN, pow_zero, pow_one]
  | succ k ih =>
    intro m hm hqm u hu
    have hqm' : (m + e) + e + 1 ≤ q * (m + e) := level_bound hq hqm e
    obtain ⟨x', hx', hx'u⟩ := ih (m + e) (by omega) hqm' u (by
      have h : m + e + k * e = m + (k + 1) * e := by ring
      rwa [h])
    obtain ⟨x, hx, hxx'⟩ := exists_pow_prime_eq hq hv hcomp m hm hqm hx'
    refine ⟨x, hx, ?_⟩
    apply Additive.toMul.injective
    have e1 : x.toMul ^ q = x'.toMul := by rw [← toMul_powN, hxx']
    have e2 : x'.toMul ^ (q ^ k) = u.toMul := by rw [← toMul_powN, hx'u]
    rw [toMul_powN, pow_succ', pow_mul, e1, e2]

def D (E : ℕ → ℕ) (n : ℕ) : ℕ := ∑ p ∈ n.primeFactors, (n.factorization p + 1) * E p

theorem D_one (E : ℕ → ℕ) : D E 1 = 0 := by simp [D]

theorem D_prime_pow (E : ℕ → ℕ) {p k : ℕ} (hp : p.Prime) (hk : k ≠ 0) :
    D E (p ^ k) = (k + 1) * E p := by
  rw [D, Nat.primeFactors_prime_pow hk hp, Finset.sum_singleton, Nat.factorization_pow,
    Finsupp.smul_apply, hp.factorization_self, smul_eq_mul, mul_one]

theorem D_mul_coprime (E : ℕ → ℕ) {a b : ℕ} (ha : a ≠ 0) (hb : b ≠ 0) (hab : a.Coprime b) :
    D E (a * b) = D E a + D E b := by
  unfold D
  rw [hab.primeFactors_mul, Finset.sum_union hab.disjoint_primeFactors, Nat.factorization_mul ha hb]
  congr 1
  · refine Finset.sum_congr rfl fun p hp => ?_
    have hpa := Nat.dvd_of_mem_primeFactors hp
    have hpp := Nat.prime_of_mem_primeFactors hp
    have hpb : ¬p ∣ b := fun h => hpp.ne_one ((Nat.Coprime.coprime_dvd_left hpa hab).eq_one_of_dvd h)
    rw [Finsupp.add_apply, Nat.factorization_eq_zero_of_not_dvd hpb, add_zero]
  · refine Finset.sum_congr rfl fun p hp => ?_
    have hpb := Nat.dvd_of_mem_primeFactors hp
    have hpp := Nat.prime_of_mem_primeFactors hp
    have hpa : ¬p ∣ a := fun h => hpp.ne_one ((Nat.Coprime.coprime_dvd_left h hab).eq_one_of_dvd hpb)
    rw [Finsupp.add_apply, Nat.factorization_eq_zero_of_not_dvd hpa, zero_add]

theorem exists_powN_eq (E : ℕ → ℕ) (hcomp : FiltrationComplete (higherUnits L)) (n : ℕ) :
    n ≠ 0 → (∀ p ∈ n.primeFactors, Valued.v (p : L) = expI (-(E p : ℤ))) →
      ∀ t : ℕ, ∀ u ∈ higherUnits L (1 + D E n + t),
        ∃ c ∈ higherUnits L (1 + t), powN L n c = u := by
  induction n using Nat.recOnPosPrimePosCoprime with
  | zero => intro h; exact absurd rfl h
  | one =>
    intro _ _ t u hu
    refine ⟨u, by simpa [D_one] using hu, ?_⟩
    apply Additive.toMul.injective
    rw [toMul_powN, pow_one]
  | prime_pow p k hp hk =>
    intro _ hv t u hu
    have hvp : Valued.v (p : L) = expI (-(E p : ℤ)) :=
      hv p (by rw [Nat.primeFactors_prime_pow hk.ne' hp]; exact Finset.mem_singleton_self p)
    have hm : 1 ≤ E p + 1 + t := by omega
    have hqm : (E p + 1 + t) + E p + 1 ≤ p * (E p + 1 + t) := by
      have h3 : 2 * (E p + 1 + t) ≤ p * (E p + 1 + t) := Nat.mul_le_mul_right _ hp.two_le
      omega
    obtain ⟨x, hx, hxu⟩ := exists_pow_prime_pow_eq hp hvp hcomp k (E p + 1 + t) hm hqm u (by
      have h : E p + 1 + t + k * E p = 1 + D E (p ^ k) + t := by
        rw [D_prime_pow E hp hk.ne']
        ring
      rwa [h])
    exact ⟨x, higherUnits_antitone L (by omega : 1 + t ≤ E p + 1 + t) hx, hxu⟩
  | coprime a b ha hb hab iha ihb =>
    intro _ hv t u hu
    have ha0 : a ≠ 0 := by omega
    have hb0 : b ≠ 0 := by omega
    have hva : ∀ p ∈ a.primeFactors, Valued.v (p : L) = expI (-(E p : ℤ)) := fun p hp =>
      hv p (by rw [hab.primeFactors_mul]; exact Finset.mem_union_left _ hp)
    have hvb : ∀ p ∈ b.primeFactors, Valued.v (p : L) = expI (-(E p : ℤ)) := fun p hp =>
      hv p (by rw [hab.primeFactors_mul]; exact Finset.mem_union_right _ hp)
    obtain ⟨x, hx, hxu⟩ := iha ha0 hva (D E b + t) u (by
      have h : 1 + D E a + (D E b + t) = 1 + D E (a * b) + t := by
        rw [D_mul_coprime E ha0 hb0 hab]
        ring
      rwa [h])
    obtain ⟨c, hc, hcx⟩ := ihb hb0 hvb t x (by
      have h : 1 + D E b + t = 1 + (D E b + t) := by ring
      rwa [h])
    refine ⟨c, hc, ?_⟩
    apply Additive.toMul.injective
    have e1 : c.toMul ^ b = x.toMul := by rw [← toMul_powN, hcx]
    have e2 : x.toMul ^ a = u.toMul := by rw [← toMul_powN, hxu]
    rw [toMul_powN, mul_comm a b, pow_mul, e1, e2]

theorem exists_pow_eq_of_depth (E : ℕ → ℕ) (hcomp : FiltrationComplete (higherUnits L))
    {n : ℕ} (hn : n ≠ 0) (hv : ∀ p ∈ n.primeFactors, Valued.v (p : L) = expI (-(E p : ℤ)))
    {u : L} (hu : IsInIdeal (1 + D E n) (u - 1)) :
    ∃ c : L, Valued.v (c - 1) < 1 ∧ c ^ n = u := by
  have hu1 : Valued.v u = 1 := v_eq_one_of_isInIdeal hu (by omega)
  have hu0 : u ≠ 0 := by
    intro h
    rw [h, Valuation.map_zero] at hu1
    exact zero_ne_one hu1
  obtain ⟨c, hc, hcu⟩ := exists_powN_eq E hcomp n hn hv 0 (Additive.ofMul (Units.mk0 u hu0))
    ((mem_higherUnits_iff L).mpr ⟨hu1, by simpa using hu⟩)
  obtain ⟨_, hc2⟩ := (mem_higherUnits_iff L).mp hc
  refine ⟨((c.toMul : Lˣ) : L), ?_, ?_⟩
  · refine lt_of_le_of_lt hc2 ?_
    rw [← expI_zero, expI_lt_expI]
    norm_num
  · have h := congrArg (fun z : Additive Lˣ => ((z.toMul : Lˣ) : L)) hcu
    simpa [toMul_powN] using h

end Generic
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

section NumberField

open NumberField IsDedekindDomain IsDedekindDomain.HeightOneSpectrum

variable (K : Type*) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

theorem higherUnits_complete_adicCompletion :
    FiltrationComplete (higherUnits (v.adicCompletion K)) := by
  obtain ⟨π, hπ⟩ := v.valuation_exists_uniformizer K
  have hπv : Valued.v ((π : K) : v.adicCompletion K) = expI (-1) := by
    rw [valuedAdicCompletion_eq_valuation', hπ]
    rfl
  have hπO : ((π : K) : v.adicCompletion K) ∈ v.adicCompletionIntegers K := by
    rw [mem_adicCompletionIntegers, hπv, ← expI_zero, expI_le_expI]
    norm_num
  exact M4aLocalCFT.HcompBrick.higherUnits_complete_of_isAdicComplete (L := v.adicCompletion K)
    (v.adicCompletionIntegers K) (fun _ => mem_adicCompletionIntegers (𝓞 K) K v) ⟨_, hπO⟩ hπv

theorem v_natCast_eq_expI_ramificationIdx (p : ℕ) (hp : p.Prime) :
    Valued.v ((p : ℕ) : v.adicCompletion K)
      = expI (-((Ideal.ramificationIdx' (Ideal.span {(p : ℤ)}) v.asIdeal : ℕ) : ℤ)) := by
  have hp0 : (p : 𝓞 K) ≠ 0 := by exact_mod_cast hp.ne_zero
  have hmap : Ideal.map (algebraMap ℤ (𝓞 K)) (Ideal.span {(p : ℤ)}) = Ideal.span {(p : 𝓞 K)} := by
    rw [Ideal.map_span, Set.image_singleton, map_natCast]
  have hbot : Ideal.map (algebraMap ℤ (𝓞 K)) (Ideal.span {(p : ℤ)}) ≠ ⊥ := by
    rw [hmap, Ne, Ideal.span_singleton_eq_bot]
    exact hp0
  rw [← map_natCast (algebraMap K (v.adicCompletion K)) p,
    show algebraMap K (v.adicCompletion K) (p : K) = ((p : K) : v.adicCompletion K) from rfl,
    valuedAdicCompletion_eq_valuation', ← map_natCast (algebraMap (𝓞 K) K) p,
    valuation_of_algebraMap, intValuation_eq_exp_neg_multiplicity v hp0,
    Ideal.IsDedekindDomain.ramificationIdx'_eq_multiplicity hbot v.isPrime, hmap]
  rfl

end NumberField
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

end M4aHerbrand.A3L1
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

namespace M4aHerbrand p2m_export "M4aHerbrand" "GenuineDescent.genuineBaseChange GenuineDescent.genuineBaseChange_β AdeleBaseChange Bridge.genuineβ_fst ArchSemilocal.extLiesOver adeleBaseChange_local_rigidity" end M4aHerbrand
p2m_open_scoped "M4aHerbrand" in
open NumberField IsDedekindDomain WithZero in

theorem M4aHerbrand.adicCompletion_exists_pow_eq_of_sub_one_depth
    (K : Type*) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K)) (n : ℕ) (hn : n ≠ 0)
    (u : v.adicCompletion K)
    (hu : Valued.v (u - 1) ≤ exp (-((1 + ∑ p ∈ n.primeFactors,
      (n.factorization p + 1) * Ideal.ramificationIdx' (Ideal.span {(p : ℤ)}) v.asIdeal : ℕ) : ℤ))) :
    ∃ c : v.adicCompletion K, Valued.v (c - 1) < 1 ∧ c ^ n = u :=
  M4aHerbrand.A3L1.exists_pow_eq_of_depth (fun p => Ideal.ramificationIdx' (Ideal.span {(p : ℤ)}) v.asIdeal)
    (M4aHerbrand.A3L1.higherUnits_complete_adicCompletion K v) hn
    (fun p hp => M4aHerbrand.A3L1.v_natCast_eq_expI_ramificationIdx K v p (Nat.prime_of_mem_primeFactors hp)) hu

end PartL1
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

section PartL2

set_option autoImplicit false

p2m_open "IsDedekindDomain IsDedekindDomain.HeightOneSpectrum NumberField M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT"
open scoped Pointwise

namespace M4aHerbrand
p2m_export "M4aHerbrand" "GenuineDescent.genuineBaseChange GenuineDescent.genuineBaseChange_β AdeleBaseChange Bridge.genuineβ_fst ArchSemilocal.extLiesOver adeleBaseChange_local_rigidity"
namespace A3L2
p2m_open "M4aHerbrand"

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
variable (v : HeightOneSpectrum (𝓞 K)) (w : v.Extension (𝓞 L))

abbrev Dec : Subgroup (L ≃ₐ[K] L) := MulAction.stabilizer (L ≃ₐ[K] L) w.1.asIdeal

section Stab

variable {K L v w}

omit [NumberField K] [NumberField L] in
theorem algebraMap_smul (τ : L ≃ₐ[K] L) (x : 𝓞 L) :
    algebraMap (𝓞 L) L (τ • x) = τ (algebraMap (𝓞 L) L x) := rfl

theorem smul_mem_pow_iff {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) (x : 𝓞 L) (n : ℕ) :
    τ • x ∈ w.1.asIdeal ^ n ↔ x ∈ w.1.asIdeal ^ n := by
  have h : τ • w.1.asIdeal ^ n = w.1.asIdeal ^ n := by
    rw [smul_pow', MulAction.mem_stabilizer_iff.mp hτ]
  conv_lhs => rw [← h]
  exact Ideal.smul_mem_pointwise_smul_iff

theorem intValuation_smul {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) (x : 𝓞 L) :
    w.1.intValuation (τ • x) = w.1.intValuation x := by
  by_cases hx : x = 0
  · subst hx
    rw [smul_zero]
  have hτx : τ • x ≠ 0 := (smul_ne_zero_iff_ne τ).mpr hx
  have key : ∀ n : ℕ, w.1.intValuation (τ • x) ≤ WithZero.exp (-(n : ℤ)) ↔
      w.1.intValuation x ≤ WithZero.exp (-(n : ℤ)) := fun n => by
    rw [intValuation_le_pow_iff_mem, intValuation_le_pow_iff_mem, smul_mem_pow_iff hτ]
  rw [intValuation_if_neg _ hτx, intValuation_if_neg _ hx] at key ⊢
  exact le_antisymm ((key _).mpr le_rfl) ((key _).mp le_rfl)

theorem valuation_smul {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) (l : L) :
    w.1.valuation L (τ l) = w.1.valuation L l := by
  obtain ⟨a, b, _, rfl⟩ := IsFractionRing.div_surjective (A := 𝓞 L) l
  rw [map_div₀ τ, ← algebraMap_smul τ a, ← algebraMap_smul τ b, map_div₀, map_div₀,
    valuation_of_algebraMap, valuation_of_algebraMap, valuation_of_algebraMap, valuation_of_algebraMap,
    intValuation_smul hτ, intValuation_smul hτ]

end Stab
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

section Ext

variable {K L v w}

noncomputable def galW (τ : L ≃ₐ[K] L) : WithVal (w.1.valuation L) ≃+* WithVal (w.1.valuation L) :=
  (WithVal.equiv (w.1.valuation L)).trans (τ.toRingEquiv.trans (WithVal.equiv (w.1.valuation L)).symm)

theorem galW_apply (τ : L ≃ₐ[K] L) (x : WithVal (w.1.valuation L)) :
    galW (w := w) τ x = WithVal.toVal (w.1.valuation L) (τ x.ofVal) := rfl

theorem v_galW {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) (x : WithVal (w.1.valuation L)) :
    Valued.v (galW (w := w) τ x) = Valued.v x := by
  rw [galW_apply, WithVal.valued_toVal, ← WithVal.apply_ofVal]
  exact valuation_smul hτ _

theorem v_galW_symm {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) (x : WithVal (w.1.valuation L)) :
    Valued.v ((galW (w := w) τ).symm x) = Valued.v x := by
  conv_rhs => rw [← (galW (w := w) τ).apply_symm_apply x]
  rw [v_galW hτ]

theorem uniformContinuous_galW {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) :
    UniformContinuous (galW (w := w) τ) := by
  refine uniformContinuous_of_continuousAt_zero (galW (w := w) τ) ?_
  simp_rw [ContinuousAt, map_zero, (Valued.hasBasis_nhds_zero _ _).tendsto_iff (Valued.hasBasis_nhds_zero _ _),
    true_and, forall_const]
  intro γ
  refine ⟨γ, fun x hx => ?_⟩
  simp only [Set.mem_setOf_eq] at hx ⊢
  rw [Valuation.restrict_lt_iff_lt_embedding] at hx ⊢
  rwa [v_galW hτ]

theorem uniformContinuous_galW_symm {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) :
    UniformContinuous (galW (w := w) τ).symm := by
  refine uniformContinuous_of_continuousAt_zero (galW (w := w) τ).symm ?_
  simp_rw [ContinuousAt, map_zero, (Valued.hasBasis_nhds_zero _ _).tendsto_iff (Valued.hasBasis_nhds_zero _ _),
    true_and, forall_const]
  intro γ
  refine ⟨γ, fun x hx => ?_⟩
  simp only [Set.mem_setOf_eq] at hx ⊢
  rw [Valuation.restrict_lt_iff_lt_embedding] at hx ⊢
  rwa [v_galW_symm hτ]

noncomputable def extAut {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) :
    w.1.adicCompletion L ≃+* w.1.adicCompletion L :=
  ((HeightOneSpectrum.adicCompletion.equiv L (v := w.1)).trans
    (UniformSpace.Completion.mapRingEquiv (galW (w := w) τ) (uniformContinuous_galW hτ).continuous
      (uniformContinuous_galW_symm hτ).continuous)).trans
    (HeightOneSpectrum.adicCompletion.equiv L (v := w.1)).symm

theorem extAut_apply {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) (x : w.1.adicCompletion L) :
    (extAut hτ x).toCompletion = UniformSpace.Completion.map (galW (w := w) τ) x.toCompletion := rfl

theorem continuous_extAut {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) : Continuous (extAut hτ) := by
  show Continuous fun x : w.1.adicCompletion L =>
    HeightOneSpectrum.adicCompletion.ofCompletion (UniformSpace.Completion.map (galW (w := w) τ) x.toCompletion)
  exact (HeightOneSpectrum.adicCompletion.continuous_ofCompletion (K := L) (v := w.1)).comp
    (UniformSpace.Completion.continuous_map.comp (HeightOneSpectrum.adicCompletion.continuous_toCompletion (K := L) (v := w.1)))

theorem extAut_coe {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) (x : WithVal (w.1.valuation L)) :
    extAut hτ (HeightOneSpectrum.adicCompletion.ofCompletion (x : (w.1.valuation L).Completion)) =
      HeightOneSpectrum.adicCompletion.ofCompletion ((galW (w := w) τ x : WithVal (w.1.valuation L)) : (w.1.valuation L).Completion) := by
  apply HeightOneSpectrum.adicCompletion.ext
  rw [extAut_apply, HeightOneSpectrum.adicCompletion.toCompletion_ofCompletion, HeightOneSpectrum.adicCompletion.toCompletion_ofCompletion,
    UniformSpace.Completion.map_coe (uniformContinuous_galW hτ)]

theorem extAut_coe_field {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) (l : L) :
    extAut hτ (l : w.1.adicCompletion L) = ((τ l : L) : w.1.adicCompletion L) :=
  extAut_coe hτ _

open WithZeroTopology in
theorem v_extAut {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) (x : w.1.adicCompletion L) :
    Valued.v (extAut hτ x) = Valued.v x := by
  obtain ⟨x, rfl⟩ := HeightOneSpectrum.adicCompletion.ofCompletion_surjective (K := L) (v := w.1) x
  refine UniformSpace.Completion.induction_on x ?_ ?_
  · exact isClosed_eq
      ((Valued.continuous_valuation_of_surjective (w.1.valuedAdicCompletion_surjective L)).comp
        ((continuous_extAut hτ).comp (HeightOneSpectrum.adicCompletion.continuous_ofCompletion (K := L) (v := w.1))))
      ((Valued.continuous_valuation_of_surjective (w.1.valuedAdicCompletion_surjective L)).comp
        (HeightOneSpectrum.adicCompletion.continuous_ofCompletion (K := L) (v := w.1)))
  · intro k
    rw [extAut_coe hτ, HeightOneSpectrum.adicCompletion.valued_ofCompletion, HeightOneSpectrum.adicCompletion.valued_ofCompletion,
      Valued.valuedCompletion_apply, Valued.valuedCompletion_apply, v_galW hτ]

theorem extAut_algebraMap {τ : L ≃ₐ[K] L} (hτ : τ ∈ Dec K L v w) (c : v.adicCompletion K) :
    extAut hτ (algebraMap (v.adicCompletion K) (w.1.adicCompletion L) c) =
      algebraMap (v.adicCompletion K) (w.1.adicCompletion L) c := by
  obtain ⟨c, rfl⟩ := HeightOneSpectrum.adicCompletion.ofCompletion_surjective (K := K) (v := v) c
  refine UniformSpace.Completion.induction_on c ?_ ?_
  · exact isClosed_eq
      ((continuous_extAut hτ).comp ((w.adicCompletionSemialgHom_continuous K L).comp
        (HeightOneSpectrum.adicCompletion.continuous_ofCompletion (K := K) (v := v))))
      ((w.adicCompletionSemialgHom_continuous K L).comp (HeightOneSpectrum.adicCompletion.continuous_ofCompletion (K := K) (v := v)))
  · intro k
    obtain ⟨k, rfl⟩ := (WithVal.equiv (v.valuation K)).symm.surjective k
    show extAut hτ (w.adicCompletionSemialgHom K L (k : v.adicCompletion K)) =
      w.adicCompletionSemialgHom K L (k : v.adicCompletion K)
    rw [w.adicCompletionSemialgHom_coe K L, extAut_coe_field hτ, AlgEquiv.commutes]

theorem extAut_one_apply (x : w.1.adicCompletion L) :
    extAut (one_mem (Dec K L v w)) x = x := by
  obtain ⟨x, rfl⟩ := HeightOneSpectrum.adicCompletion.ofCompletion_surjective (K := L) (v := w.1) x
  refine UniformSpace.Completion.induction_on x ?_ ?_
  · exact isClosed_eq ((continuous_extAut _).comp (HeightOneSpectrum.adicCompletion.continuous_ofCompletion (K := L) (v := w.1)))
      (HeightOneSpectrum.adicCompletion.continuous_ofCompletion (K := L) (v := w.1))
  · intro k
    rw [extAut_coe]
    rfl

theorem extAut_mul_apply {σ τ : L ≃ₐ[K] L} (hσ : σ ∈ Dec K L v w) (hτ : τ ∈ Dec K L v w)
    (x : w.1.adicCompletion L) :
    extAut (mul_mem hσ hτ) x = extAut hσ (extAut hτ x) := by
  obtain ⟨x, rfl⟩ := HeightOneSpectrum.adicCompletion.ofCompletion_surjective (K := L) (v := w.1) x
  refine UniformSpace.Completion.induction_on x ?_ ?_
  · exact isClosed_eq ((continuous_extAut _).comp (HeightOneSpectrum.adicCompletion.continuous_ofCompletion (K := L) (v := w.1)))
      ((continuous_extAut hσ).comp ((continuous_extAut hτ).comp
        (HeightOneSpectrum.adicCompletion.continuous_ofCompletion (K := L) (v := w.1))))
  · intro k
    rw [extAut_coe, extAut_coe hτ, extAut_coe hσ]
    rfl

theorem coe_sub_adicCompletion (a b : L) :
    ((a - b : L) : w.1.adicCompletion L) = (a : w.1.adicCompletion L) - (b : w.1.adicCompletion L) :=
  map_sub (algebraMap L (w.1.adicCompletion L)) a b

theorem v_lt_one_of_mem_maximalIdeal {a : w.1.adicCompletionIntegers L}
    (ha : a ∈ IsLocalRing.maximalIdeal (w.1.adicCompletionIntegers L)) :
    Valued.v (a : w.1.adicCompletion L) < 1 := by
  rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff] at ha
  refine lt_of_le_of_ne ((mem_adicCompletionIntegers (𝓞 L) L w.1).mp a.2) fun h => ha ?_
  have ha0 : (a : w.1.adicCompletion L) ≠ 0 := fun h0 => by
    rw [h0, Valuation.map_zero] at h
    exact zero_ne_one h
  have hinv : (a : w.1.adicCompletion L)⁻¹ ∈ w.1.adicCompletionIntegers L := by
    rw [mem_adicCompletionIntegers, map_inv₀, h, inv_one]
  exact ⟨⟨a, ⟨_, hinv⟩, Subtype.ext (mul_inv_cancel₀ ha0), Subtype.ext (inv_mul_cancel₀ ha0)⟩, rfl⟩

variable (K L v w)

noncomputable def extHom :
    Dec K L v w →* ((w.1.adicCompletion L) ≃ₐ[v.adicCompletion K] (w.1.adicCompletion L)) where
  toFun τ := { extAut τ.2 with commutes' := extAut_algebraMap τ.2 }
  map_one' := by
    ext x
    exact extAut_one_apply x
  map_mul' σ τ := by
    ext x
    exact extAut_mul_apply σ.2 τ.2 x

variable {K L v w}

theorem extHom_apply (τ : Dec K L v w) (x : w.1.adicCompletion L) : extHom K L v w τ x = extAut τ.2 x := rfl

theorem extHom_injective : Function.Injective (extHom K L v w) := by
  intro σ τ h
  apply Subtype.ext
  apply AlgEquiv.ext
  intro l
  have h1 := AlgEquiv.congr_fun h (l : w.1.adicCompletion L)
  rw [extHom_apply, extHom_apply, extAut_coe_field σ.2, extAut_coe_field τ.2] at h1
  have h2 := UniformSpace.Completion.coe_injective (WithVal (w.1.valuation L))
    (congrArg HeightOneSpectrum.adicCompletion.toCompletion h1)
  exact (WithVal.equiv (w.1.valuation L)).symm.injective h2

theorem v_extHom (τ : Dec K L v w) (x : w.1.adicCompletion L) : Valued.v (extHom K L v w τ x) = Valued.v x :=
  v_extAut τ.2 x

theorem extHom_mem_decompositionSubgroup (τ : Dec K L v w) :
    extHom K L v w τ ∈ (w.1.adicCompletionIntegers L).decompositionSubgroup (v.adicCompletion K) := by
  rw [MulAction.mem_stabilizer_iff]
  ext x
  rw [ValuationSubring.mem_pointwise_smul_iff_inv_smul_mem, ← map_inv, mem_adicCompletionIntegers,
    mem_adicCompletionIntegers, AlgEquiv.smul_def, v_extHom]

end Ext
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

section Count

variable {K L v w}
variable [IsGalois K L]

scoped instance liesOver_ext : w.1.asIdeal.LiesOver v.asIdeal := by
  constructor
  have h := congrArg HeightOneSpectrum.asIdeal w.2
  rw [HeightOneSpectrum.under_asIdeal] at h
  exact h.symm

attribute [local instance] Ideal.Quotient.field in
theorem card_Dec :
    Nat.card (Dec K L v w) = v.asIdeal.ramificationIdx' w.1.asIdeal * v.asIdeal.inertiaDeg' w.1.asIdeal := by
  haveI := IsGaloisGroup.of_isFractionRing (L ≃ₐ[K] L) (𝓞 K) (𝓞 L) K L
  haveI : w.1.asIdeal.IsMaximal := w.1.isMaximal
  haveI : Finite ((𝓞 K) ⧸ v.asIdeal) := Ideal.finiteQuotientOfFreeOfNeBot _ v.ne_bot
  rw [Ideal.card_stabilizer_eq (G := L ≃ₐ[K] L) v.asIdeal w.1.asIdeal,
    Ideal.ramificationIdxIn_eq_ramificationIdx v.asIdeal w.1.asIdeal (L ≃ₐ[K] L),
    ← Ideal.ramificationIdx'_eq_ramificationIdx v.asIdeal w.1.asIdeal v.ne_bot,
    Ideal.inertiaDegIn_eq_inertiaDeg v.asIdeal w.1.asIdeal (L ≃ₐ[K] L),
    ← Ideal.inertiaDeg'_eq_inertiaDeg v.asIdeal w.1.asIdeal]

theorem finrank_eq_card_Dec :
    Module.finrank (v.adicCompletion K) (w.1.adicCompletion L) = Nat.card (Dec K L v w) := by
  rw [card_Dec, adicCompletion.ramificationIdx_mul_inertiaDeg_eq_finrank K L w]

private theorem _root_.M4aHerbrand.A3L2.card_aut_eq_finrank :
    Nat.card ((w.1.adicCompletion L) ≃ₐ[v.adicCompletion K] (w.1.adicCompletion L)) =
      Module.finrank (v.adicCompletion K) (w.1.adicCompletion L) := by
  apply le_antisymm
  · rw [Nat.card_eq_fintype_card]
    exact AlgEquiv.card_le
  · rw [finrank_eq_card_Dec]
    exact Nat.card_le_card_of_injective _ extHom_injective

p2m_export "M4aHerbrand.A3L2" "card_aut_eq_finrank"

theorem isGalois_completion : IsGalois (v.adicCompletion K) (w.1.adicCompletion L) :=
  IsGalois.of_card_aut_eq_finrank _ _ card_aut_eq_finrank

theorem extHom_bijective : Function.Bijective (extHom K L v w) := by
  haveI : Fintype (Dec K L v w) := Fintype.ofFinite _
  refine (Fintype.bijective_iff_injective_and_card _).mpr ⟨extHom_injective, ?_⟩
  rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card, card_aut_eq_finrank, finrank_eq_card_Dec]

theorem decompositionSubgroup_eq_top :
    (w.1.adicCompletionIntegers L).decompositionSubgroup (v.adicCompletion K) = ⊤ := by
  rw [eq_top_iff]
  intro s _
  obtain ⟨τ, rfl⟩ := extHom_bijective.2 s
  exact extHom_mem_decompositionSubgroup τ

theorem coe_unitsNorm (Y : (w.1.adicCompletionIntegers L)ˣ) :
    (((unitsNorm (K := v.adicCompletion K) (w.1.adicCompletionIntegers L) Y :
        (w.1.adicCompletionIntegers L)ˣ) : w.1.adicCompletionIntegers L) : w.1.adicCompletion L) =
      algebraMap (v.adicCompletion K) (w.1.adicCompletion L)
        (Algebra.norm (v.adicCompletion K) (((Y : w.1.adicCompletionIntegers L)) : w.1.adicCompletion L)) := by
  haveI := isGalois_completion (K := K) (L := L) (v := v) (w := w)
  letI : Fintype ((w.1.adicCompletionIntegers L).decompositionSubgroup (v.adicCompletion K)) := Fintype.ofFinite _
  rw [Algebra.norm_eq_prod_automorphisms,
    ← Fintype.prod_equiv
      ((MulEquiv.subgroupCongr (decompositionSubgroup_eq_top (K := K) (L := L) (v := v) (w := w))).toEquiv.trans
        Subgroup.topEquiv.toEquiv)
      (fun s => (s : (w.1.adicCompletion L) ≃ₐ[v.adicCompletion K] (w.1.adicCompletion L))
        (((Y : w.1.adicCompletionIntegers L)) : w.1.adicCompletion L))
      (fun σ => σ (((Y : w.1.adicCompletionIntegers L)) : w.1.adicCompletion L)) (fun _ => rfl)]
  show (((((∏ s : (w.1.adicCompletionIntegers L).decompositionSubgroup (v.adicCompletion K),
      unitsAct (w.1.adicCompletionIntegers L) s) Y : (w.1.adicCompletionIntegers L)ˣ) :
        w.1.adicCompletionIntegers L) : w.1.adicCompletion L)) = _
  rw [MonoidHom.finsetProd_apply, Units.coe_prod, SubmonoidClass.coe_finsetProd]
  rfl

omit [IsGalois K L] in
theorem v_coe_unit (Y : (w.1.adicCompletionIntegers L)ˣ) :
    Valued.v (((Y : w.1.adicCompletionIntegers L)) : w.1.adicCompletion L) = 1 := by
  apply le_antisymm ((mem_adicCompletionIntegers (𝓞 L) L w.1).mp (Y : w.1.adicCompletionIntegers L).2)
  have h2 : Valued.v (((Y⁻¹ : (w.1.adicCompletionIntegers L)ˣ) : w.1.adicCompletionIntegers L) :
      w.1.adicCompletion L) ≤ 1 :=
    (mem_adicCompletionIntegers (𝓞 L) L w.1).mp ((Y⁻¹ : (w.1.adicCompletionIntegers L)ˣ) : w.1.adicCompletionIntegers L).2
  have h3 : (((Y : w.1.adicCompletionIntegers L)) : w.1.adicCompletion L) *
      (((Y⁻¹ : (w.1.adicCompletionIntegers L)ˣ) : w.1.adicCompletionIntegers L) : w.1.adicCompletion L) = 1 := by
    rw [← Subring.coe_mul, ← Units.val_mul, mul_inv_cancel, Units.val_one, Subring.coe_one]
  have h4 := congrArg Valued.v h3
  rw [Valuation.map_mul, Valuation.map_one] at h4
  calc (1 : WithZero (Multiplicative ℤ)) = Valued.v (((Y : w.1.adicCompletionIntegers L)) : w.1.adicCompletion L) *
      Valued.v (((Y⁻¹ : (w.1.adicCompletionIntegers L)ˣ) : w.1.adicCompletionIntegers L) : w.1.adicCompletion L) :=
        h4.symm
    _ ≤ Valued.v (((Y : w.1.adicCompletionIntegers L)) : w.1.adicCompletion L) * 1 := by
        gcongr
    _ = _ := mul_one _

end Count
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

section Unram

variable {K L v w}
variable [IsGalois K L]

attribute [local instance] Ideal.Quotient.field in

theorem isCyclic_Dec (hI : w.1.asIdeal.inertia (L ≃ₐ[K] L) = ⊥) : IsCyclic (Dec K L v w) := by
  haveI : w.1.asIdeal.IsMaximal := w.1.isMaximal
  haveI : v.asIdeal.IsMaximal := v.isMaximal
  haveI : Finite ((𝓞 L) ⧸ w.1.asIdeal) := Ideal.finiteQuotientOfFreeOfNeBot _ w.1.ne_bot
  apply isCyclic_of_injective (Ideal.Quotient.stabilizerHom w.1.asIdeal v.asIdeal (L ≃ₐ[K] L))
  rw [← MonoidHom.ker_eq_bot_iff, ← Subgroup.map_eq_bot_iff_of_injective _ (Subgroup.subtype_injective _),
    Ideal.Quotient.map_ker_stabilizer_subtype, hI]

theorem inertiaSubgroup_loc_eq_bot (hI : w.1.asIdeal.inertia (L ≃ₐ[K] L) = ⊥) :
    (w.1.adicCompletionIntegers L).inertiaSubgroup (v.adicCompletion K) = ⊥ := by
  rw [eq_bot_iff]
  intro s hs
  rw [Subgroup.mem_bot]
  obtain ⟨τ, hτs⟩ : ∃ τ : Dec K L v w, extHom K L v w τ = s.1 := extHom_bijective.2 s.1
  have hs1 : ∀ r : IsLocalRing.ResidueField (w.1.adicCompletionIntegers L), s • r = r := fun r => RingEquiv.congr_fun (MonoidHom.mem_ker.mp hs) r

  have hτI : (τ : L ≃ₐ[K] L) ∈ w.1.asIdeal.inertia (L ≃ₐ[K] L) := by
    intro x
    have hxA : ((algebraMap (𝓞 L) L x : L) : w.1.adicCompletion L) ∈ w.1.adicCompletionIntegers L :=
      coe_algebraMap_mem (𝓞 L) L w.1 x
    have h1 := hs1 (IsLocalRing.residue _ ⟨_, hxA⟩)
    rw [← IsLocalRing.ResidueField.residue_smul] at h1
    have h2 := Ideal.Quotient.eq.mp h1
    have h3 : ((s • (⟨_, hxA⟩ : w.1.adicCompletionIntegers L) : w.1.adicCompletionIntegers L) :
        w.1.adicCompletion L) = ((algebraMap (𝓞 L) L (τ • x) : L) : w.1.adicCompletion L) := by
      show (s : (w.1.adicCompletion L) ≃ₐ[v.adicCompletion K] (w.1.adicCompletion L))
        ((algebraMap (𝓞 L) L x : L) : w.1.adicCompletion L) = _
      rw [← hτs, extHom_apply, extAut_coe_field, ← algebraMap_smul]
      rfl
    have h4 := v_lt_one_of_mem_maximalIdeal h2
    rw [AddSubgroupClass.coe_sub, h3] at h4
    change Valued.v (((algebraMap (𝓞 L) L (τ • x) : L) : w.1.adicCompletion L) -
      ((algebraMap (𝓞 L) L x : L) : w.1.adicCompletion L)) < 1 at h4
    rw [← coe_sub_adicCompletion, ← map_sub, valuedAdicCompletion_eq_valuation', valuation_lt_one_iff_mem] at h4
    exact h4
  have hτ1 : (τ : L ≃ₐ[K] L) = 1 := by
    rw [hI] at hτI
    exact Subgroup.mem_bot.mp hτI
  apply Subtype.ext
  rw [← hτs, show τ = 1 from Subtype.ext hτ1, map_one, Subgroup.coe_one]

theorem exists_generator_loc (hI : w.1.asIdeal.inertia (L ≃ₐ[K] L) = ⊥) :
    ∃ g : (w.1.adicCompletionIntegers L).decompositionSubgroup (v.adicCompletion K),
      ∀ x, x ∈ Subgroup.zpowers g := by
  haveI := isCyclic_Dec hI
  let f : Dec K L v w →* (w.1.adicCompletionIntegers L).decompositionSubgroup (v.adicCompletion K) :=
    (extHom K L v w).codRestrict _ extHom_mem_decompositionSubgroup
  have hf : Function.Surjective f := by
    rintro ⟨s, hs⟩
    obtain ⟨τ, rfl⟩ := extHom_bijective.2 s
    exact ⟨τ, rfl⟩
  haveI := isCyclic_of_surjective f hf
  exact IsCyclic.exists_generator

end Unram
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

section Conclusion

variable {K L v w}
variable [IsGalois K L]

theorem exists_unit_norm_eq_of_inertia_eq_bot (hI : w.1.asIdeal.inertia (L ≃ₐ[K] L) = ⊥)
    (u : v.adicCompletion K) (hu : Valued.v u = 1) :
    ∃ y : w.1.adicCompletion L, Valued.v y = 1 ∧ Algebra.norm (v.adicCompletion K) y = u := by
  obtain ⟨g, hg⟩ := exists_generator_loc (K := K) (L := L) (v := v) (w := w) hI
  haveI : IsCyclic ((w.1.adicCompletionIntegers L).decompositionSubgroup (v.adicCompletion K)) :=
    ⟨⟨g, hg⟩⟩
  have hur := inertiaSubgroup_loc_eq_bot (K := K) (L := L) (v := v) (w := w) hI

  have hxv : Valued.v (algebraMap (v.adicCompletion K) (w.1.adicCompletion L) u) = 1 := by
    rw [show algebraMap (v.adicCompletion K) (w.1.adicCompletion L) u = w.adicCompletionSemialgHom K L u from rfl,
      w.valued_adicCompletionSemialgHom K L u, hu, one_pow]
  have hx0 : algebraMap (v.adicCompletion K) (w.1.adicCompletion L) u ≠ 0 := fun h => by
    rw [h, Valuation.map_zero] at hxv
    exact zero_ne_one hxv
  have hxA : algebraMap (v.adicCompletion K) (w.1.adicCompletion L) u ∈ w.1.adicCompletionIntegers L := by
    rw [mem_adicCompletionIntegers, hxv]
  have hxA' : (algebraMap (v.adicCompletion K) (w.1.adicCompletion L) u)⁻¹ ∈ w.1.adicCompletionIntegers L := by
    rw [mem_adicCompletionIntegers, map_inv₀, hxv, inv_one]
  let X : (w.1.adicCompletionIntegers L)ˣ :=
    ⟨⟨_, hxA⟩, ⟨_, hxA'⟩, Subtype.ext (mul_inv_cancel₀ hx0), Subtype.ext (inv_mul_cancel₀ hx0)⟩

  have hfix : unitsAct (w.1.adicCompletionIntegers L) g X = X := by
    apply Units.ext
    apply Subtype.ext
    exact (g : (w.1.adicCompletion L) ≃ₐ[v.adicCompletion K] (w.1.adicCompletion L)).commutes u
  have hker : X ∈ (unitsDerive (w.1.adicCompletionIntegers L) g).ker := by
    rw [MonoidHom.mem_ker, unitsDerive, MonoidHom.div_apply, MonoidHom.id_apply, hfix, div_self']
  have hXr : X ∈ (unitsNorm (K := v.adicCompletion K) (w.1.adicCompletionIntegers L)).range :=
    (M4aLocalCFT.unitsDecomp_cohTrivial_of_inertia_eq_bot (v.adicCompletion K) (w.1.adicCompletionIntegers L)
      g hg hur).1 hker
  obtain ⟨Y, hY⟩ := hXr
  refine ⟨((Y : w.1.adicCompletionIntegers L) : w.1.adicCompletion L), v_coe_unit Y, ?_⟩
  apply (algebraMap (v.adicCompletion K) (w.1.adicCompletion L)).injective
  rw [← coe_unitsNorm Y, hY]

end Conclusion
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation"

end M4aHerbrand.A3L2
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand.A3L2"
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand"

end PartL2
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand.A3L2"

section PartN

set_option autoImplicit false

p2m_open "NumberField IsDedekindDomain M4aHerbrand P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand"
open scoped TensorProduct

noncomputable section

namespace M4aHerbrandA2Sol

open Module

theorem norm_transport {ι R S R' S' : Type*} [Fintype ι] [DecidableEq ι]
    [CommRing R] [CommRing S] [Algebra R S] [CommRing R'] [CommRing S'] [Algebra R' S']
    (bS : Module.Basis ι R S) (c : Module.Basis ι R' S') (π : R →+* R') (P : S →+* S')
    (hP : ∀ (r : R) (s : S), P (r • s) = π r • P s) (hb : ∀ i, P (bS i) = c i) (x : S) :
    π (Algebra.norm R x) = Algebra.norm R' (P x) := by
  rw [Algebra.norm_eq_matrix_det bS, Algebra.norm_eq_matrix_det c, RingHom.map_det]
  congr 1
  ext i j
  rw [RingHom.mapMatrix_apply, Matrix.map_apply, Algebra.leftMulMatrix_eq_repr_mul,
    Algebra.leftMulMatrix_eq_repr_mul]
  have hx : P x * c j = ∑ k, π (bS.repr (x * bS j) k) • c k := by
    rw [← hb j, ← map_mul]
    conv_lhs => rw [← bS.sum_repr (x * bS j)]
    rw [map_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [hP, hb]
  rw [hx, c.repr_sum_self]

universe u v

section DetPi

variable {R : Type*} [CommRing R] {ι : Type*}
variable {M : ι → Type*} [∀ i, AddCommGroup (M i)] [∀ i, Module R (M i)]

def piMap (f : ∀ i, M i →ₗ[R] M i) : (∀ i, M i) →ₗ[R] (∀ i, M i) :=
  LinearMap.pi fun i => (f i).comp (LinearMap.proj i)

@[scoped simp] theorem piMap_apply (f : ∀ i, M i →ₗ[R] M i) (x : ∀ i, M i) (i : ι) :
    piMap f x i = f i (x i) :=
  rfl

end DetPi
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand.A3L2"

section DetPiInduction

variable {R : Type*} [CommRing R]

theorem det_pi' (ι₀ : Type u) [Fintype ι₀] :
    ∀ {M : ι₀ → Type v} [∀ i, AddCommGroup (M i)] [∀ i, Module R (M i)]
      [∀ i, Module.Free R (M i)] [∀ i, Module.Finite R (M i)]
      (f : ∀ i, M i →ₗ[R] M i), (piMap f).det = ∏ i, (f i).det := by
  refine Fintype.induction_empty_option
    (P := fun γ instγ =>
      ∀ {M : γ → Type v} [∀ i, AddCommGroup (M i)] [∀ i, Module R (M i)]
        [∀ i, Module.Free R (M i)] [∀ i, Module.Finite R (M i)]
        (f : ∀ i, M i →ₗ[R] M i),
        (piMap f).det = (@Finset.univ γ instγ).prod fun i => (f i).det)
    ?of_equiv ?h_empty ?h_option ι₀
  case of_equiv =>
    intro α β _ e ih M _ _ _ _ f
    letI : Fintype α := Fintype.ofEquiv β e.symm
    let E := LinearEquiv.piCongrLeft R M e
    have hE : ∀ (y : ∀ a, M (e a)) (a), E y (e a) = y a := fun y a =>
      show Equiv.piCongrLeft M e y (e a) = y a from Equiv.piCongrLeft_apply_apply M e y a
    have hEs : ∀ (x : ∀ b, M b) (a), E.symm x a = x (e a) := fun x a =>
      show Equiv.piCongrLeft' M e.symm x a = x (e a) from rfl
    have hconj : piMap f
        = (E : (∀ a, M (e a)) →ₗ[R] ∀ b, M b) ∘ₗ (piMap fun a => f (e a))
            ∘ₗ (E.symm : (∀ b, M b) →ₗ[R] ∀ a, M (e a)) := by
      apply LinearMap.ext
      intro x
      funext b
      obtain ⟨a, rfl⟩ := e.surjective b
      show f (e a) (x (e a)) = E ((piMap fun a => f (e a)) (E.symm x)) (e a)
      rw [hE]
      show f (e a) (x (e a)) = f (e a) (E.symm x a)
      rw [hEs]
    rw [hconj, LinearMap.det_conj, ih]
    exact Fintype.prod_equiv e (fun a => (f (e a)).det) (fun b => (f b).det) fun a => rfl
  case h_empty =>
    intro M _ _ _ _ f
    haveI : Subsingleton (∀ i : PEmpty, M i) := ⟨fun a b => funext fun i => i.elim⟩
    rw [LinearMap.det_eq_one_of_subsingleton, Finset.prod_of_isEmpty]
  case h_option =>
    intro α _ ih M _ _ _ _ f
    let E : (M none × ∀ a, M (some a)) ≃ₗ[R] ∀ i, M i :=
      (LinearEquiv.piOptionEquivProd R).symm
    have hconj : piMap f
        = (E : _ →ₗ[R] ∀ i, M i) ∘ₗ ((f none).prodMap (piMap fun a => f (some a)))
            ∘ₗ (E.symm : (∀ i, M i) →ₗ[R] _) := by
      apply LinearMap.ext
      intro x
      funext i
      cases i <;> rfl
    rw [hconj, LinearMap.det_conj, LinearMap.det_prodMap, ih, Fintype.prod_option]

end DetPiInduction
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand.A3L2"

section NormPi

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι]
variable {S : ι → Type*} [∀ i, CommRing (S i)] [∀ i, Algebra R (S i)]

omit [Fintype ι] in
theorem lmul_pi (x : ∀ i, S i) :
    Algebra.lmul R (∀ i, S i) x = piMap fun i => Algebra.lmul R (S i) (x i) := by
  apply LinearMap.ext
  intro y
  rfl

theorem norm_pi [∀ i, Module.Free R (S i)] [∀ i, Module.Finite R (S i)] (x : ∀ i, S i) :
    Algebra.norm R x = ∏ i, Algebra.norm R (x i) := by
  rw [Algebra.norm_apply, show Algebra.lmul R (∀ i, S i) x
      = piMap fun i => Algebra.lmul R (S i) (x i) from lmul_pi x, det_pi']
  rfl

end NormPi
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand.A3L2"

section A

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]

def evalAt (w : HeightOneSpectrum (𝓞 L)) : FiniteAdeleRing (𝓞 L) L →+* w.adicCompletion L where
  toFun x := x w
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl

def projPi (v : HeightOneSpectrum (𝓞 K)) :
    AdeleRing (𝓞 L) L →+* (∀ w : v.Extension (𝓞 L), w.1.adicCompletion L) :=
  RingHom.pi fun w => (evalAt L w.1).comp (RingHom.snd (InfiniteAdeleRing L) (FiniteAdeleRing (𝓞 L) L))

theorem projPi_apply (v : HeightOneSpectrum (𝓞 K)) (x : AdeleRing (𝓞 L) L) (w : v.Extension (𝓞 L)) :
    projPi K L v x w = (x.2 : FiniteAdeleRing (𝓞 L) L) w.1 := rfl

def adeleBasis (B : AdeleBaseChange (𝓞 K) K (𝓞 L) L) :
    letI := B.β.toAlgebra
    Module.Basis (Fin (Module.finrank K L)) (AdeleRing (𝓞 K) K) (AdeleRing (𝓞 L) L) :=
  letI := B.β.toAlgebra
  (Algebra.TensorProduct.basis (AdeleRing (𝓞 K) K) (Module.finBasis K L)).map B.tensorEquiv.toLinearEquiv

theorem adeleBasis_apply (B : AdeleBaseChange (𝓞 K) K (𝓞 L) L) (i : Fin (Module.finrank K L)) :
    (letI := B.β.toAlgebra; adeleBasis K L B i) = algebraMap L (AdeleRing (𝓞 L) L) (Module.finBasis K L i) := by
  letI := B.β.toAlgebra
  show ((Algebra.TensorProduct.basis (AdeleRing (𝓞 K) K) (Module.finBasis K L)).map
    B.tensorEquiv.toLinearEquiv) i = _
  rw [Module.Basis.map_apply, AlgEquiv.toLinearEquiv_apply, Algebra.TensorProduct.basis_apply]
  exact B.tensorEquiv_one_tmul _

open scoped TensorProduct.RightActions in

def piBasis (v : HeightOneSpectrum (𝓞 K)) :
    Module.Basis (Fin (Module.finrank K L)) (v.adicCompletion K) (∀ w : v.Extension (𝓞 L), w.1.adicCompletion L) :=
  ((Module.finBasis K L).rightBaseChange L).map
    (LinearEquiv.ofBijective (HeightOneSpectrum.adicCompletion.baseChangeRight K L (𝓞 L) v).toLinearMap
      (HeightOneSpectrum.adicCompletion.baseChange_bijective K L (𝓞 L) v))

open scoped TensorProduct.RightActions in
theorem piBasis_apply (v : HeightOneSpectrum (𝓞 K)) (i : Fin (Module.finrank K L)) :
    piBasis K L v i =
      algebraMap L (∀ w : v.Extension (𝓞 L), w.1.adicCompletion L) (Module.finBasis K L i) := by
  show (((Module.finBasis K L).rightBaseChange L).map _) i = _
  rw [Module.Basis.map_apply, Module.Basis.rightBaseChange_apply, LinearEquiv.ofBijective_apply]
  exact SemialgHom.baseChange_of_algebraMap_tmul_left
    (HeightOneSpectrum.adicCompletion.semialgHomPi K L (𝓞 L) v) _

theorem projPi_algebraMap (v : HeightOneSpectrum (𝓞 K)) (l : L) :
    projPi K L v (algebraMap L (AdeleRing (𝓞 L) L) l) =
      algebraMap L (∀ w : v.Extension (𝓞 L), w.1.adicCompletion L) l := by
  funext w
  rw [projPi_apply, Pi.algebraMap_apply]
  exact NumberField.AdeleRing.algebraMap_snd_apply (𝓞 L) L l w.1

theorem projPi_smul (B : AdeleBaseChange (𝓞 K) K (𝓞 L) L) (v : HeightOneSpectrum (𝓞 K))
    (r : AdeleRing (𝓞 K) K) (s : AdeleRing (𝓞 L) L) :
    projPi K L v (B.β r * s) =
      algebraMap (v.adicCompletion K) (∀ w : v.Extension (𝓞 L), w.1.adicCompletion L)
        ((r.2 : FiniteAdeleRing (𝓞 K) K) v) * projPi K L v s := by
  rw [map_mul]
  congr 1
  funext w
  rw [projPi_apply, Pi.algebraMap_apply, (M4aHerbrand.adeleBaseChange_local_rigidity K L B).1 r w.1]

  obtain ⟨w, hw⟩ := w
  subst hw
  rfl

theorem adelicNorm_snd_apply (B : AdeleBaseChange (𝓞 K) K (𝓞 L) L) (x : AdeleRing (𝓞 L) L)
    (v : HeightOneSpectrum (𝓞 K)) :
    letI := HeightOneSpectrum.Extension.fintype (𝓞 K) K L (𝓞 L) v
    ((B.adelicNorm x).2 : FiniteAdeleRing (𝓞 K) K) v =
      ∏ w : v.Extension (𝓞 L), Algebra.norm (v.adicCompletion K) ((x.2 : FiniteAdeleRing (𝓞 L) L) w.1) := by
  letI : Algebra (AdeleRing (𝓞 K) K) (AdeleRing (𝓞 L) L) := B.β.toAlgebra
  letI hft : Fintype (v.Extension (𝓞 L)) := HeightOneSpectrum.Extension.fintype (𝓞 K) K L (𝓞 L) v
  have h1 : ((B.adelicNorm x).2 : FiniteAdeleRing (𝓞 K) K) v =
      Algebra.norm (v.adicCompletion K) (projPi K L v x) :=
    norm_transport (adeleBasis K L B) (piBasis K L v)
      ((evalAt K v).comp (RingHom.snd (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K))) (projPi K L v)
      (fun r s => by
        rw [Algebra.smul_def, Algebra.smul_def]
        exact projPi_smul K L B v r s)
      (fun i => by rw [adeleBasis_apply, piBasis_apply, projPi_algebraMap]) x
  haveI : ∀ w : v.Extension (𝓞 L), Module.Free (v.adicCompletion K) (w.1.adicCompletion L) :=
    fun w => Module.Free.of_divisionRing _ _
  rw [h1, norm_pi]
  rfl

section Arch

open NumberField.InfinitePlace M4aHerbrand.ArchSemilocal
open scoped NumberField.LiesOver

attribute [local instance] M4aHerbrand.ArchSemilocal.extLiesOver

def projInf (v : InfinitePlace K) : AdeleRing (𝓞 L) L →+* (∀ w : v.Extension L, w.1.Completion) :=
  RingHom.pi fun w => (Pi.evalRingHom (fun w' : InfinitePlace L => w'.Completion) w.1).comp
    (RingHom.fst (InfiniteAdeleRing L) (FiniteAdeleRing (𝓞 L) L))

omit [NumberField K] in
theorem projInf_apply (v : InfinitePlace K) (x : AdeleRing (𝓞 L) L) (w : v.Extension L) :
    projInf K L v x w = (x.1 : InfiniteAdeleRing L) w.1 := rfl

def piBasisInf (v : InfinitePlace K) :
    Module.Basis (Fin (Module.finrank K L)) v.Completion (∀ w : v.Extension L, w.1.Completion) :=
  (Algebra.TensorProduct.basis v.Completion (Module.finBasis K L)).map
    (placeEquivAlg (K := K) (L := L) v).toLinearEquiv

theorem piBasisInf_apply (v : InfinitePlace K) (i : Fin (Module.finrank K L)) :
    piBasisInf K L v i = algebraMap L (∀ w : v.Extension L, w.1.Completion) (Module.finBasis K L i) := by
  show ((Algebra.TensorProduct.basis v.Completion (Module.finBasis K L)).map
    (placeEquivAlg (K := K) (L := L) v).toLinearEquiv) i = _
  rw [Module.Basis.map_apply, AlgEquiv.toLinearEquiv_apply, Algebra.TensorProduct.basis_apply]
  funext w
  show psi (K := K) (L := L) v ((1 : v.Completion) ⊗ₜ[K] Module.finBasis K L i) w = _
  rw [psi_apply, psiFactor_one_tmul]
  rfl

omit [NumberField K] in
theorem projInf_algebraMap (v : InfinitePlace K) (l : L) :
    projInf K L v (algebraMap L (AdeleRing (𝓞 L) L) l) =
      algebraMap L (∀ w : v.Extension L, w.1.Completion) l := by
  funext w
  rw [projInf_apply, Pi.algebraMap_apply]
  exact NumberField.AdeleRing.algebraMap_fst_apply (𝓞 L) L l w.1

theorem conorm_apply_ext (x : InfiniteAdeleRing K) (v : InfinitePlace K) (w : v.Extension L) :
    (genuineInfinitePlaceData (K := K) (L := L)).conorm x w.1 = algebraMap v.Completion w.1.Completion (x v) := by
  obtain ⟨w, rfl⟩ := w
  haveI : w.1.LiesOver (w.comap (algebraMap K L)).1 := liesOver_of_comap_eq rfl
  show psiFactor (w.comap (algebraMap K L)) w ((x (w.comap (algebraMap K L))) ⊗ₜ[K] (1 : L)) = _
  rw [psiFactor_tmul, map_one, mul_one]

theorem projInf_smul (v : InfinitePlace K) (r : AdeleRing (𝓞 K) K) (s : AdeleRing (𝓞 L) L) :
    projInf K L v ((M4aHerbrand.GenuineDescent.genuineBaseChange K L).β r * s) =
      algebraMap v.Completion (∀ w : v.Extension L, w.1.Completion) ((r.1 : InfiniteAdeleRing K) v)
        * projInf K L v s := by
  rw [map_mul]
  congr 1
  funext w
  rw [projInf_apply, Pi.algebraMap_apply, M4aHerbrand.GenuineDescent.genuineBaseChange_β,
    M4aHerbrand.Bridge.genuineβ_fst]
  exact conorm_apply_ext K L r.1 v w

open scoped Classical in

theorem adelicNorm_fst_apply (x : AdeleRing (𝓞 L) L) (v : InfinitePlace K) :
    (((M4aHerbrand.GenuineDescent.genuineBaseChange K L).adelicNorm x).1 : InfiniteAdeleRing K) v =
      ∏ w : v.Extension L, Algebra.norm v.Completion ((x.1 : InfiniteAdeleRing L) w.1) := by
  letI : Algebra (AdeleRing (𝓞 K) K) (AdeleRing (𝓞 L) L) :=
    (M4aHerbrand.GenuineDescent.genuineBaseChange K L).β.toAlgebra
  have h1 : (((M4aHerbrand.GenuineDescent.genuineBaseChange K L).adelicNorm x).1 : InfiniteAdeleRing K) v =
      Algebra.norm v.Completion (projInf K L v x) :=
    norm_transport (adeleBasis K L (M4aHerbrand.GenuineDescent.genuineBaseChange K L)) (piBasisInf K L v)
      ((Pi.evalRingHom (fun v' : InfinitePlace K => v'.Completion) v).comp
        (RingHom.fst (InfiniteAdeleRing K) (FiniteAdeleRing (𝓞 K) K))) (projInf K L v)
      (fun r s => by
        rw [Algebra.smul_def, Algebra.smul_def]
        exact projInf_smul K L v r s)
      (fun i => by rw [adeleBasis_apply, piBasisInf_apply, projInf_algebraMap]) x
  haveI : ∀ w : v.Extension L, FiniteDimensional v.Completion w.1.Completion :=
    fun w => finiteDimensional_completion v w.1
  haveI : ∀ w : v.Extension L, Module.Free v.Completion w.1.Completion :=
    fun w => Module.Free.of_divisionRing _ _
  rw [h1, norm_pi]
  rfl

omit [NumberField K] [NumberField L] in

theorem finrank_completion_eq (v : InfinitePlace K) (w : v.Extension L) :
    Module.finrank v.Completion w.1.Completion = 1 ∨
      (Module.finrank v.Completion w.1.Completion = 2 ∧ v.IsReal ∧ ¬ w.1.IsUnramified K) := by
  by_cases h : w.1.IsUnramified K
  · exact Or.inl (Completion.finrank_eq_one_of_isUnramified v h)
  · refine Or.inr ⟨Completion.finrank_eq_two_of_isRamified v h, ?_, h⟩
    have hr := (InfinitePlace.isRamified_iff.mp h).2
    rwa [w.2] at hr

omit [NumberField K] [NumberField L] in

theorem exists_sq_eq_of_pos (v : InfinitePlace K) (hv : v.IsReal) (t : v.Completion)
    (ht : 0 < Completion.extensionEmbeddingOfIsReal hv t) : ∃ c : v.Completion, c ^ 2 = t := by
  obtain ⟨c, hc⟩ := Completion.surjective_extensionEmbeddingOfIsReal hv
    (Real.sqrt (Completion.extensionEmbeddingOfIsReal hv t))
  refine ⟨c, (Completion.bijective_extensionEmbeddingOfIsReal hv).1 ?_⟩
  rw [map_pow, hc, Real.sq_sqrt ht.le]

set_option synthInstance.maxHeartbeats 1600000 in
omit [NumberField K] in
open scoped Classical in

theorem exists_arch_local [IsGalois K L] (v : InfinitePlace K) (t : v.Completion) (ht0 : t ≠ 0)
    (hpos : ∀ hv : v.IsReal, ¬ v.IsUnramifiedIn L → 0 < Completion.extensionEmbeddingOfIsReal hv t) :
    ∃ z : ∀ w : v.Extension L, w.1.Completion,
      (∀ w, z w ≠ 0) ∧ ∏ w : v.Extension L, Algebra.norm v.Completion (z w) = t := by
  obtain ⟨w₀', hw₀'⟩ := InfinitePlace.comap_surjective (k := K) (K := L) v
  obtain ⟨w₀⟩ : Nonempty (v.Extension L) := ⟨⟨w₀', hw₀'⟩⟩
  haveI : FiniteDimensional v.Completion w₀.1.Completion := finiteDimensional_completion v w₀.1

  obtain ⟨c, hc⟩ : ∃ c : v.Completion, c ^ Module.finrank v.Completion w₀.1.Completion = t := by
    rcases finrank_completion_eq K L v w₀ with h1 | ⟨h2, hv, hram⟩
    · exact ⟨t, by rw [h1, pow_one]⟩
    · have hIn : ¬ v.IsUnramifiedIn L := by
        rw [← w₀.2, InfinitePlace.isUnramifiedIn_comap]
        exact hram
      obtain ⟨c, hc⟩ := exists_sq_eq_of_pos K v hv t (hpos hv hIn)
      exact ⟨c, by rw [h2, hc]⟩
  have hc0 : c ≠ 0 := by
    rintro rfl
    rw [zero_pow Module.finrank_pos.ne'] at hc
    exact ht0 hc.symm
  refine ⟨Pi.mulSingle w₀ (algebraMap v.Completion w₀.1.Completion c), fun w => ?_, ?_⟩
  · by_cases hw : w = w₀
    · subst hw
      rw [Pi.mulSingle_eq_same]
      exact (map_ne_zero _).mpr hc0
    · rw [Pi.mulSingle_eq_of_ne hw]
      exact one_ne_zero
  · rw [Finset.prod_eq_single w₀ (fun w _ hw => by rw [Pi.mulSingle_eq_of_ne hw, map_one])
      (fun h => absurd (Finset.mem_univ w₀) h), Pi.mulSingle_eq_same, Algebra.norm_algebraMap, hc]

end Arch
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand.A3L2"

section R0

variable {K L}

theorem adelicNorm_eq_norm_symm (B : AdeleBaseChange (𝓞 K) K (𝓞 L) L) (y : AdeleRing (𝓞 L) L) :
    letI := B.β.toAlgebra
    B.adelicNorm y = Algebra.norm (AdeleRing (𝓞 K) K) (B.tensorEquiv.symm y) := by
  letI := B.β.toAlgebra
  show Algebra.norm (AdeleRing (𝓞 K) K) y = _
  conv_lhs => rw [← B.tensorEquiv.apply_symm_apply y]
  exact Algebra.norm_eq_of_algEquiv B.tensorEquiv _

theorem idelicNorm_range_eq_std (B : AdeleBaseChange (𝓞 K) K (𝓞 L) L) :
    B.idelicNorm.range =
      (Units.map (Algebra.norm (AdeleRing (𝓞 K) K) :
        ((AdeleRing (𝓞 K) K) ⊗[K] L) →* AdeleRing (𝓞 K) K)).range := by
  letI := B.β.toAlgebra
  ext x
  constructor
  · rintro ⟨u, rfl⟩
    let e : AdeleRing (𝓞 L) L ≃* ((AdeleRing (𝓞 K) K) ⊗[K] L) :=
      (B.tensorEquiv.symm : AdeleRing (𝓞 L) L ≃ₐ[AdeleRing (𝓞 K) K] _).toRingEquiv.toMulEquiv
    refine ⟨Units.mapEquiv e u, Units.ext ?_⟩
    show Algebra.norm (AdeleRing (𝓞 K) K) (B.tensorEquiv.symm (u : AdeleRing (𝓞 L) L)) =
      B.adelicNorm (u : AdeleRing (𝓞 L) L)
    exact (adelicNorm_eq_norm_symm B _).symm
  · rintro ⟨w, rfl⟩
    let e' : ((AdeleRing (𝓞 K) K) ⊗[K] L) ≃* AdeleRing (𝓞 L) L :=
      (B.tensorEquiv : _ ≃ₐ[AdeleRing (𝓞 K) K] AdeleRing (𝓞 L) L).toRingEquiv.toMulEquiv
    refine ⟨Units.mapEquiv e' w, Units.ext ?_⟩
    show B.adelicNorm (B.tensorEquiv (w : (AdeleRing (𝓞 K) K) ⊗[K] L)) =
      Algebra.norm (AdeleRing (𝓞 K) K) (w : (AdeleRing (𝓞 K) K) ⊗[K] L)
    rw [adelicNorm_eq_norm_symm B]
    exact congrArg _ (B.tensorEquiv.symm_apply_apply _)

theorem idelicNorm_range_eq (B B' : AdeleBaseChange (𝓞 K) K (𝓞 L) L) :
    B.idelicNorm.range = B'.idelicNorm.range :=
  (idelicNorm_range_eq_std B).trans (idelicNorm_range_eq_std B').symm

end R0
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand.A3L2"

end A
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand.A3L2"

end M4aHerbrandA2Sol
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand.A3L2 P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrandA2Sol"

end
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand.A3L2 P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrandA2Sol"

end PartN
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand.A3L2 P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrandA2Sol"

section PartZ

section Assembly

p2m_open "NumberField IsDedekindDomain IsDedekindDomain.HeightOneSpectrum WithZero M4aHerbrand P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand"
open scoped Classical NumberField.LiesOver

attribute [local instance] M4aHerbrand.ArchSemilocal.extLiesOver

namespace M4aHerbrand
p2m_export "M4aHerbrand" "GenuineDescent.genuineBaseChange GenuineDescent.genuineBaseChange_β AdeleBaseChange Bridge.genuineβ_fst ArchSemilocal.extLiesOver adeleBaseChange_local_rigidity"
namespace A3Asm
p2m_open "M4aHerbrand"

variable (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L] [IsGalois K L]

noncomputable def wAbove (v : HeightOneSpectrum (𝓞 K)) : v.Extension (𝓞 L) :=
  ⟨⟨LanglandsTunnell.P2.Artin.primeAbove K L v, Ideal.IsMaximal.isPrime inferInstance,
      LanglandsTunnell.P2.Artin.primeAbove_ne_bot K L v⟩,
    HeightOneSpectrum.ext (by
      rw [HeightOneSpectrum.under_asIdeal]
      exact LanglandsTunnell.P2.Artin.under_primeAbove K L v)⟩

variable {K L}

theorem finrank_completion_dvd (v : HeightOneSpectrum (𝓞 K)) (w : v.Extension (𝓞 L)) :
    Module.finrank (v.adicCompletion K) (w.1.adicCompletion L) ∣ Module.finrank K L := by
  rw [M4aHerbrand.A3L2.finrank_eq_card_Dec (K := K) (L := L) (v := v) (w := w), ← IsGalois.card_aut_eq_finrank]
  exact Subgroup.card_subgroup_dvd_card _

theorem fin_local (u : (AdeleRing (𝓞 K) K)ˣ)
    (hunit : ∀ v : HeightOneSpectrum (𝓞 K),
      Valued.v (((u : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) v) = 1)
    (hcong : ∀ v : HeightOneSpectrum (𝓞 K),
      (LanglandsTunnell.P2.Artin.primeAbove K L v).inertia (L ≃ₐ[K] L) ≠ ⊥ →
        Valued.v (((u : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) v - 1) ≤
          exp (-((1 + ∑ p ∈ (Module.finrank K L).primeFactors,
            ((Module.finrank K L).factorization p + 1) *
              Ideal.ramificationIdx' (Ideal.span {(p : ℤ)}) v.asIdeal : ℕ) : ℤ)))
    (v : HeightOneSpectrum (𝓞 K)) :
    ∃ Y : ∀ w : v.Extension (𝓞 L), w.1.adicCompletion L, (∀ w, Valued.v (Y w) = 1) ∧
      (letI := HeightOneSpectrum.Extension.fintype (𝓞 K) K L (𝓞 L) v
       ∏ w, Algebra.norm (v.adicCompletion K) (Y w)) = ((u : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) v := by
  letI := HeightOneSpectrum.Extension.fintype (𝓞 K) K L (𝓞 L) v
  obtain ⟨y, hy1, hyN⟩ : ∃ y : (wAbove K L v).1.adicCompletion L, Valued.v y = 1 ∧
      Algebra.norm (v.adicCompletion K) y = ((u : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) v := by
    by_cases hI : (LanglandsTunnell.P2.Artin.primeAbove K L v).inertia (L ≃ₐ[K] L) = ⊥
    · exact M4aHerbrand.A3L2.exists_unit_norm_eq_of_inertia_eq_bot (K := K) (L := L) (v := v) (w := wAbove K L v)
        hI _ (hunit v)
    · have hn : Module.finrank K L ≠ 0 := Module.finrank_pos.ne'
      obtain ⟨c, hc1, hcn⟩ := M4aHerbrand.adicCompletion_exists_pow_eq_of_sub_one_depth K v (Module.finrank K L)
        hn _ (hcong v hI)
      obtain ⟨m, hm⟩ := finrank_completion_dvd (K := K) (L := L) v (wAbove K L v)
      have hvc : Valued.v c = 1 := by
        have h := Valuation.map_one_add_of_lt Valued.v hc1
        rwa [add_sub_cancel] at h
      refine ⟨algebraMap (v.adicCompletion K) _ (c ^ m), ?_, ?_⟩
      · rw [show algebraMap (v.adicCompletion K) ((wAbove K L v).1.adicCompletion L) (c ^ m) =
            (wAbove K L v).adicCompletionSemialgHom K L (c ^ m) from rfl,
          (wAbove K L v).valued_adicCompletionSemialgHom K L, map_pow, hvc, one_pow, one_pow]
      · rw [Algebra.norm_algebraMap, ← pow_mul, mul_comm, ← hm, hcn]
  refine ⟨Pi.mulSingle (wAbove K L v) y, fun w => ?_, ?_⟩
  · by_cases hw : w = wAbove K L v
    · subst hw
      rw [Pi.mulSingle_eq_same]
      exact hy1
    · rw [Pi.mulSingle_eq_of_ne hw, Valuation.map_one]
  · rw [Fintype.prod_eq_single (wAbove K L v) (fun w hw => by rw [Pi.mulSingle_eq_of_ne hw, map_one]),
      Pi.mulSingle_eq_same, hyN]

theorem unit_fst_ne_zero (u : (AdeleRing (𝓞 K) K)ˣ) (v : InfinitePlace K) :
    ((u : AdeleRing (𝓞 K) K).1 : InfiniteAdeleRing K) v ≠ 0 := by
  intro h
  have h1 : ((↑u⁻¹ : AdeleRing (𝓞 K) K).1 : InfiniteAdeleRing K) v * ((u : AdeleRing (𝓞 K) K).1 : InfiniteAdeleRing K) v =
      (1 : v.Completion) :=
    congrArg (fun a : AdeleRing (𝓞 K) K => (a.1 : InfiniteAdeleRing K) v) u.inv_mul
  rw [h, mul_zero] at h1
  exact zero_ne_one h1

theorem arch_local (u : (AdeleRing (𝓞 K) K)ˣ)
    (harch : ∀ (w : InfinitePlace K) (hw : w.IsReal), ¬ w.IsUnramifiedIn L →
      0 < InfinitePlace.Completion.extensionEmbeddingOfIsReal hw
        (((u : AdeleRing (𝓞 K) K).1 : InfiniteAdeleRing K) w))
    (v : InfinitePlace K) :
    ∃ z : ∀ w : v.Extension L, w.1.Completion, (∀ w, z w ≠ 0) ∧
      ∏ w, Algebra.norm v.Completion (z w) = ((u : AdeleRing (𝓞 K) K).1 : InfiniteAdeleRing K) v :=
  M4aHerbrandA2Sol.exists_arch_local (K := K) (L := L) v _ (unit_fst_ne_zero u v) (fun hv hur => harch v hv hur)

theorem a3_genuine (u : (AdeleRing (𝓞 K) K)ˣ)
    (hunit : ∀ v : HeightOneSpectrum (𝓞 K),
      Valued.v (((u : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) v) = 1)
    (hcong : ∀ v : HeightOneSpectrum (𝓞 K),
      (LanglandsTunnell.P2.Artin.primeAbove K L v).inertia (L ≃ₐ[K] L) ≠ ⊥ →
        Valued.v (((u : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) v - 1) ≤
          exp (-((1 + ∑ p ∈ (Module.finrank K L).primeFactors,
            ((Module.finrank K L).factorization p + 1) *
              Ideal.ramificationIdx' (Ideal.span {(p : ℤ)}) v.asIdeal : ℕ) : ℤ)))
    (harch : ∀ (w : InfinitePlace K) (hw : w.IsReal), ¬ w.IsUnramifiedIn L →
      0 < InfinitePlace.Completion.extensionEmbeddingOfIsReal hw
        (((u : AdeleRing (𝓞 K) K).1 : InfiniteAdeleRing K) w)) :
    u ∈ (M4aHerbrand.GenuineDescent.genuineBaseChange K L).idelicNorm.range := by
  choose z hz0 hzN using fun v : InfinitePlace K => arch_local (K := K) (L := L) u harch v
  choose Y hY1 hYN using fun v : HeightOneSpectrum (𝓞 K) => fin_local (K := K) (L := L) u hunit hcong v

  let yinf : InfiniteAdeleRing L := fun w' => z (w'.comap (algebraMap K L)) ⟨w', rfl⟩
  let yfinf : ∀ w' : HeightOneSpectrum (𝓞 L), w'.adicCompletion L := fun w' => Y (w'.under (𝓞 K)) ⟨w', rfl⟩
  have hyfinf : ∀ w', Valued.v (yfinf w') = 1 := fun w' => hY1 (w'.under (𝓞 K)) ⟨w', rfl⟩
  have hyfin_int : ∀ w', yfinf w' ∈ w'.adicCompletionIntegers L := fun w' => by
    rw [mem_adicCompletionIntegers, hyfinf]
  let yfin : FiniteAdeleRing (𝓞 L) L := ⟨yfinf, Filter.Eventually.of_forall hyfin_int⟩
  let yinf' : InfiniteAdeleRing L := fun w' => (yinf w')⁻¹
  let yfinf' : ∀ w' : HeightOneSpectrum (𝓞 L), w'.adicCompletion L := fun w' => (yfinf w')⁻¹
  have hyfin_int' : ∀ w', yfinf' w' ∈ w'.adicCompletionIntegers L := fun w' => by
    rw [mem_adicCompletionIntegers, show yfinf' w' = (yfinf w')⁻¹ from rfl, map_inv₀, hyfinf, inv_one]
  let yfin' : FiniteAdeleRing (𝓞 L) L := ⟨yfinf', Filter.Eventually.of_forall hyfin_int'⟩
  have hz0' : ∀ w' : InfinitePlace L, yinf w' ≠ 0 := fun w' => hz0 _ _
  have hY0 : ∀ w' : HeightOneSpectrum (𝓞 L), yfinf w' ≠ 0 := fun w' h => by
    have h1 := hyfinf w'
    rw [h, Valuation.map_zero] at h1
    exact zero_ne_one h1
  let yU : (AdeleRing (𝓞 L) L)ˣ :=
    ⟨(yinf, yfin), (yinf', yfin'),
      Prod.ext (funext fun w' => mul_inv_cancel₀ (hz0' w'))
        (by apply RestrictedProduct.ext; intro w'; exact mul_inv_cancel₀ (hY0 w')),
      Prod.ext (funext fun w' => inv_mul_cancel₀ (hz0' w'))
        (by apply RestrictedProduct.ext; intro w'; exact inv_mul_cancel₀ (hY0 w'))⟩
  refine ⟨yU, Units.ext ?_⟩
  show (M4aHerbrand.GenuineDescent.genuineBaseChange K L).adelicNorm (yinf, yfin) = (u : AdeleRing (𝓞 K) K)
  refine Prod.ext (funext fun v => ?_) ?_
  swap
  ·
    apply RestrictedProduct.ext
    intro v

    refine (M4aHerbrandA2Sol.adelicNorm_snd_apply (K := K) (L := L) _ (yinf, yfin) v).trans
      (Eq.trans (Finset.prod_congr rfl fun w _ => ?_) (hYN v))
    obtain ⟨w', hw'⟩ := w
    subst hw'
    rfl
  ·
    rw [M4aHerbrandA2Sol.adelicNorm_fst_apply (K := K) (L := L), ← hzN v]
    refine Finset.prod_congr rfl fun w _ => ?_
    obtain ⟨w', hw'⟩ := w
    subst hw'
    rfl

theorem a3 (B : AdeleBaseChange (𝓞 K) K (𝓞 L) L) (u : (AdeleRing (𝓞 K) K)ˣ)
    (hunit : ∀ v : HeightOneSpectrum (𝓞 K),
      Valued.v (((u : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) v) = 1)
    (hcong : ∀ v : HeightOneSpectrum (𝓞 K),
      (LanglandsTunnell.P2.Artin.primeAbove K L v).inertia (L ≃ₐ[K] L) ≠ ⊥ →
        Valued.v (((u : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) v - 1) ≤
          exp (-((1 + ∑ p ∈ (Module.finrank K L).primeFactors,
            ((Module.finrank K L).factorization p + 1) *
              Ideal.ramificationIdx' (Ideal.span {(p : ℤ)}) v.asIdeal : ℕ) : ℤ)))
    (harch : ∀ (w : InfinitePlace K) (hw : w.IsReal), ¬ w.IsUnramifiedIn L →
      0 < InfinitePlace.Completion.extensionEmbeddingOfIsReal hw
        (((u : AdeleRing (𝓞 K) K).1 : InfiniteAdeleRing K) w)) :
    u ∈ B.idelicNorm.range := by
  rw [M4aHerbrandA2Sol.idelicNorm_range_eq (K := K) (L := L) B (M4aHerbrand.GenuineDescent.genuineBaseChange K L)]
  exact a3_genuine u hunit hcong harch

end M4aHerbrand.A3Asm
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand.A3L2 P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrandA2Sol"
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand.A3L2 P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrandA2Sol"

end Assembly
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand.A3L2 P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrandA2Sol"

end PartZ
p2m_reactivate "P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandPair P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.HerbrandTriple P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCohomology P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsCarrier P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormIndex P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation.NormApproximationData P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aLocalCFT.LocalUnitsNormApproximation P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand.A3L2 P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrandA2Sol"

p2m_open "NumberField IsDedekindDomain WithZero M4aHerbrand P2MW.S_M4aHerbrand_unitIdele_mem_idelicNorm_range.M4aHerbrand"

theorem solution
    (K L : Type*) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    [IsGalois K L] (B : AdeleBaseChange (𝓞 K) K (𝓞 L) L) (u : (AdeleRing (𝓞 K) K)ˣ)
    (hunit : ∀ v : HeightOneSpectrum (𝓞 K),
      Valued.v (((u : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) v) = 1)
    (hcong : ∀ v : HeightOneSpectrum (𝓞 K),
      (LanglandsTunnell.P2.Artin.primeAbove K L v).inertia (L ≃ₐ[K] L) ≠ ⊥ →
        Valued.v (((u : AdeleRing (𝓞 K) K).2 : FiniteAdeleRing (𝓞 K) K) v - 1) ≤
          exp (-((1 + ∑ p ∈ (Module.finrank K L).primeFactors,
            ((Module.finrank K L).factorization p + 1) *
              Ideal.ramificationIdx' (Ideal.span {(p : ℤ)}) v.asIdeal : ℕ) : ℤ)))
    (harch : ∀ (w : InfinitePlace K) (hw : w.IsReal), ¬ w.IsUnramifiedIn L →
      0 < InfinitePlace.Completion.extensionEmbeddingOfIsReal hw
        (((u : AdeleRing (𝓞 K) K).1 : InfiniteAdeleRing K) w)) :
    u ∈ B.idelicNorm.range := M4aHerbrand.A3Asm.a3 B u hunit hcong harch

