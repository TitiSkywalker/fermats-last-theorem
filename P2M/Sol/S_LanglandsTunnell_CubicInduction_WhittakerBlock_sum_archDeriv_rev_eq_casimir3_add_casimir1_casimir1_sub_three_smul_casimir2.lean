module
public import Definitions.Def_LanglandsTunnell_CubicInduction_ArchCentre3
public import Definitions.Def_LanglandsTunnell_CubicInduction_AutomorphyDatum31
public import Theorems.Thm_LanglandsTunnell_CubicInduction_WhittakerBlock_isArchSmooth3_archDeriv_and_archDeriv_add_smul_comm_translate
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_CubicInduction_WhittakerBlock_sum_archDeriv_rev_eq_casimir3_add_casimir1_casimir1_sub_three_smul_casimir2

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm
open LanglandsTunnell.CubicInduction.WhittakerBlock (IsCentreFinite archDeriv casimir1 casimir2 casimir3)
p2m_open "LanglandsTunnell.CubicInduction P2MW.S_LanglandsTunnell_CubicInduction_WhittakerBlock_sum_archDeriv_rev_eq_casimir3_add_casimir1_casimir1_sub_three_smul_casimir2.LanglandsTunnell.CubicInduction"

namespace LanglandsTunnell
namespace CubicInduction
p2m_export "LanglandsTunnell.CubicInduction" "AdelicGL WhittakerBlock.isArchSmooth3_archDeriv_and_archDeriv_add_smul_comm_translate"
namespace JointCubicAux
p2m_open "LanglandsTunnell.CubicInduction LanglandsTunnell"

abbrev G3 := AdelicGL 3 (𝓞 ℚ) ℚ

theorem sm_archDeriv {F : G3 → ℂ} (hF : WhittakerBlock.IsArchSmooth3 F) (i j : Fin 3) :
    WhittakerBlock.IsArchSmooth3 (archDeriv i j F) :=
  WhittakerBlock.isArchSmooth3_archDeriv_and_archDeriv_add_smul_comm_translate.1 F hF i j

theorem archDeriv_add {F G : G3 → ℂ} (hF : WhittakerBlock.IsArchSmooth3 F) (hG : WhittakerBlock.IsArchSmooth3 G)
    (i j : Fin 3) : archDeriv i j (F + G) = archDeriv i j F + archDeriv i j G :=
  WhittakerBlock.isArchSmooth3_archDeriv_and_archDeriv_add_smul_comm_translate.2.1 F G hF hG i j

theorem archDeriv_smul (c : ℂ) (F : G3 → ℂ) (i j : Fin 3) : archDeriv i j (c • F) = c • archDeriv i j F :=
  WhittakerBlock.isArchSmooth3_archDeriv_and_archDeriv_add_smul_comm_translate.2.2.1 c F i j

theorem archDeriv_comm {F : G3 → ℂ} (hF : WhittakerBlock.IsArchSmooth3 F) (i j k l : Fin 3) :
    archDeriv i j (archDeriv k l F) - archDeriv k l (archDeriv i j F) =
      (if j = k then archDeriv i l F else 0) - (if l = i then archDeriv k j F else 0) :=
  WhittakerBlock.isArchSmooth3_archDeriv_and_archDeriv_add_smul_comm_translate.2.2.2.1 F hF i j k l

theorem sm_zero : WhittakerBlock.IsArchSmooth3 (0 : G3 → ℂ) := fun _ => contDiffOn_const

theorem sm_add {F G : G3 → ℂ} (hF : WhittakerBlock.IsArchSmooth3 F) (hG : WhittakerBlock.IsArchSmooth3 G) :
    WhittakerBlock.IsArchSmooth3 (F + G) := fun g => (hF g).add (hG g)

theorem sm_smul (c : ℂ) {F : G3 → ℂ} (hF : WhittakerBlock.IsArchSmooth3 F) :
    WhittakerBlock.IsArchSmooth3 (c • F) := fun g => contDiffOn_const.mul (hF g)

theorem sm_neg {F : G3 → ℂ} (hF : WhittakerBlock.IsArchSmooth3 F) : WhittakerBlock.IsArchSmooth3 (-F) := by
  have : -F = (-1 : ℂ) • F := by simp
  rw [this]; exact sm_smul _ hF

theorem sm_sub {F G : G3 → ℂ} (hF : WhittakerBlock.IsArchSmooth3 F) (hG : WhittakerBlock.IsArchSmooth3 G) :
    WhittakerBlock.IsArchSmooth3 (F - G) := by rw [sub_eq_add_neg]; exact sm_add hF (sm_neg hG)

theorem sm_sum {ι' : Type*} (s : Finset ι') (F : ι' → G3 → ℂ) (hF : ∀ i ∈ s, WhittakerBlock.IsArchSmooth3 (F i)) :
    WhittakerBlock.IsArchSmooth3 (fun g => ∑ i ∈ s, F i g) := fun g => ContDiffOn.sum fun i hi => hF i hi g

theorem sm_sum' {ι' : Type*} (s : Finset ι') (F : ι' → G3 → ℂ) (hF : ∀ i ∈ s, WhittakerBlock.IsArchSmooth3 (F i)) :
    WhittakerBlock.IsArchSmooth3 (∑ i ∈ s, F i) := by
  have : (∑ i ∈ s, F i) = fun g => ∑ i ∈ s, F i g := by funext g; simp
  rw [this]; exact sm_sum s F hF

theorem archDeriv_neg {F : G3 → ℂ} (i j : Fin 3) : archDeriv i j (-F) = -archDeriv i j F := by
  have h1 : -F = (-1 : ℂ) • F := by simp
  rw [h1, archDeriv_smul]; simp

theorem archDeriv_sub {F G : G3 → ℂ} (hF : WhittakerBlock.IsArchSmooth3 F) (hG : WhittakerBlock.IsArchSmooth3 G)
    (i j : Fin 3) : archDeriv i j (F - G) = archDeriv i j F - archDeriv i j G := by
  rw [sub_eq_add_neg, archDeriv_add hF (sm_neg hG), archDeriv_neg, ← sub_eq_add_neg]

theorem archDeriv_sum {ι' : Type*} (s : Finset ι') (F : ι' → G3 → ℂ)
    (hF : ∀ i ∈ s, WhittakerBlock.IsArchSmooth3 (F i)) (p q : Fin 3) :
    archDeriv p q (∑ i ∈ s, F i) = ∑ i ∈ s, archDeriv p q (F i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp only [Finset.sum_empty]; funext g; simp [archDeriv]
  | insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.sum_insert ha,
      archDeriv_add (hF a (Finset.mem_insert_self a s)) (sm_sum' s F fun i hi => hF i (Finset.mem_insert_of_mem hi)),
      ih fun i hi => hF i (Finset.mem_insert_of_mem hi)]

theorem casimir1_eq (F : G3 → ℂ) : casimir1 F = ∑ i : Fin 3, archDeriv i i F := by
  funext g; simp [casimir1]

theorem casimir2_eq (F : G3 → ℂ) : casimir2 F = ∑ i : Fin 3, ∑ j : Fin 3, archDeriv i j (archDeriv j i F) := by
  funext g; simp [casimir2]

theorem casimir3_eq (F : G3 → ℂ) :
    casimir3 F = ∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, archDeriv i j (archDeriv j k (archDeriv k i F)) := by
  funext g; simp [casimir3]

noncomputable def cubicRev (ψ : G3 → ℂ) : G3 → ℂ :=
  fun g => ∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, archDeriv i j (archDeriv k i (archDeriv j k ψ)) g

theorem cubicRev_eq (F : G3 → ℂ) :
    cubicRev F = ∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, archDeriv i j (archDeriv k i (archDeriv j k F)) := by
  funext g; simp [cubicRev]

end LanglandsTunnell.CubicInduction.JointCubicAux

namespace LanglandsTunnell
namespace CubicInduction
p2m_export "LanglandsTunnell.CubicInduction" "AdelicGL WhittakerBlock.isArchSmooth3_archDeriv_and_archDeriv_add_smul_comm_translate"
namespace JointCubicAux
p2m_open "LanglandsTunnell.CubicInduction LanglandsTunnell"

theorem archDeriv_zero (i j : Fin 3) : archDeriv i j (0 : G3 → ℂ) = 0 := by
  funext g; simp [archDeriv]

theorem cubicRev_eq_comb {F : G3 → ℂ} (hF : WhittakerBlock.IsArchSmooth3 F) :
    cubicRev F = casimir3 F + casimir1 (casimir1 F) - (3 : ℂ) • casimir2 F := by
  have key : ∀ i j k : Fin 3, archDeriv i j (archDeriv k i (archDeriv j k F)) =
      archDeriv i j (archDeriv j k (archDeriv k i F)) + (if i = j then archDeriv i j (archDeriv k k F) else 0)
        - archDeriv i j (archDeriv j i F) := by
    intro i j k
    have hc := archDeriv_comm hF k i j k
    rw [if_pos rfl] at hc
    have e1 : archDeriv k i (archDeriv j k F) =
        archDeriv j k (archDeriv k i F) + ((if i = j then archDeriv k k F else 0) - archDeriv j i F) := by
      rw [← hc]; abel
    have s1 : WhittakerBlock.IsArchSmooth3 (archDeriv j k (archDeriv k i F)) := sm_archDeriv (sm_archDeriv hF k i) j k
    have s2 : WhittakerBlock.IsArchSmooth3 (if i = j then archDeriv k k F else 0) := by
      split_ifs
      · exact sm_archDeriv hF k k
      · exact sm_zero
    have s3 : WhittakerBlock.IsArchSmooth3 (archDeriv j i F) := sm_archDeriv hF j i
    rw [e1, archDeriv_add s1 (sm_sub s2 s3), archDeriv_sub s2 s3]
    by_cases hij : i = j
    · simp only [hij, if_true]; abel
    · simp only [hij, if_false, archDeriv_zero]; abel
  rw [cubicRev_eq, casimir3_eq, casimir2_eq]
  simp_rw [key, Finset.sum_sub_distrib, Finset.sum_add_distrib]
  congr 1
  · congr 1

    rw [casimir1_eq (casimir1 F)]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.sum_comm, casimir1_eq, archDeriv_sum _ _ (fun k _ => sm_archDeriv hF k k)]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [Finset.sum_ite_eq]
    simp
  · rw [Finset.smul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.smul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, ← Nat.cast_smul_eq_nsmul ℂ, Nat.cast_ofNat]

end LanglandsTunnell.CubicInduction.JointCubicAux

open LanglandsTunnell.CubicInduction.JointCubicAux in
theorem solution (F : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (hF : WhittakerBlock.IsArchSmooth3 F) :
    (fun g : AdelicGL 3 (𝓞 ℚ) ℚ =>
        ∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, archDeriv i j (archDeriv k i (archDeriv j k F)) g) =
      casimir3 F + casimir1 (casimir1 F) - (3 : ℂ) • casimir2 F :=
  cubicRev_eq_comb hF
