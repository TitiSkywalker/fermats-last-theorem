module
public import Definitions.Def_AutomorphicForm_CuspidalConstituent
public import Definitions.Def_AutomorphicForm_AdelicMaximalCompact
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_finiteDimensional_span_rightTranslate_of_mem_archCutSubmodule

set_option autoImplicit false

open NumberField NumberField.AdelicLevel IsDedekindDomain AutomorphicForm AutomorphicForm.WindowedSiegel
open AutomorphicForm.CuspidalConstituent
open scoped Pointwise BigOperators

noncomputable section

namespace F4CutWords

theorem isCompact_rowIsometrySubgroup₀ (K : Type*) [Field K] [NumberField K] (w : InfinitePlace K) :
    IsCompact (rowIsometrySubgroup₀ w.Completion : Set (GL (Fin 2) w.Completion)) := by
  set C : Set (Matrix (Fin 2) (Fin 2) w.Completion) := {m | ∀ i j, ‖m i j‖ ≤ 1} with hC_def
  have hC : IsCompact C := by
    have hpi : C = Set.pi Set.univ fun _ : Fin 2 => Set.pi Set.univ fun _ : Fin 2 =>
        {x : w.Completion | ‖x‖ ≤ 1} := by
      ext m
      exact ⟨fun h i _ j _ => h i j, fun h i j => h i (Set.mem_univ _) j (Set.mem_univ _)⟩
    rw [hpi]
    exact isCompact_univ_pi fun _ => isCompact_univ_pi fun _ => isCompact_setOf_norm_le_one_completion K w
  have hK : IsCompact ((Units.embedProduct (Matrix (Fin 2) (Fin 2) w.Completion)) ⁻¹'
      (C ×ˢ (MulOpposite.op '' C))) :=
    Units.isClosedEmbedding_embedProduct.isCompact_preimage (hC.prod (hC.image MulOpposite.continuous_op))
  have hset : (rowIsometrySubgroup₀ w.Completion : Set (GL (Fin 2) w.Completion)) =
      {k : GL (Fin 2) w.Completion | ((k : GL (Fin 2) w.Completion) : Matrix (Fin 2) (Fin 2) w.Completion).det = 1} ∩
        {k : GL (Fin 2) w.Completion | IsRowIsometry k} := by
    ext k
    simp only [Set.mem_inter_iff, Set.mem_setOf_eq]
    show k ∈ (Matrix.GeneralLinearGroup.det : GL (Fin 2) w.Completion →* _).ker ⊓ rowIsometrySubgroup w.Completion ↔ _
    rw [Subgroup.mem_inf, MonoidHom.mem_ker, mem_rowIsometrySubgroup_iff, ← Units.val_eq_one,
      Matrix.GeneralLinearGroup.val_det_apply]
  have hclosed : IsClosed (rowIsometrySubgroup₀ w.Completion : Set (GL (Fin 2) w.Completion)) := by
    rw [hset]
    refine IsClosed.inter ?_ (isClosed_setOf_isRowIsometry w.Completion)
    exact isClosed_eq ((continuous_id.matrix_det).comp Units.continuous_val) continuous_const
  refine hK.of_isClosed_subset hclosed ?_
  intro k hk
  have hk' : IsRowIsometry k := by rw [hset] at hk; exact hk.2
  have hki : IsRowIsometry k⁻¹ := by
    have : k⁻¹ ∈ (rowIsometrySubgroup₀ w.Completion : Set _) := (rowIsometrySubgroup₀ w.Completion).inv_mem hk
    rw [hset] at this; exact this.2
  simp only [Set.mem_preimage, Units.embedProduct_apply, Set.mem_prod]
  exact ⟨fun i j => hk'.norm_apply_le_one i j, ⟨_, fun i j => hki.norm_apply_le_one i j, rfl⟩⟩

scoped instance compactSpace_rowIsometrySubgroup₀ (K : Type*) [Field K] [NumberField K] (w : InfinitePlace K) :
    CompactSpace (rowIsometrySubgroup₀ w.Completion) :=
  isCompact_iff_compactSpace.mp (isCompact_rowIsometrySubgroup₀ K w)

variable (F : Type) [Field F] [NumberField F]

abbrev ArchIsometryProd : Type := Π w : InfinitePlace F, rowIsometrySubgroup₀ w.Completion

def archProdIncl : ArchIsometryProd F →* AdelicGL2 (𝓞 F) F :=
  MonoidHom.noncommPiCoprod (fun w => rowIsometryInclAt₀ F w) fun v w hvw x y => by
    rw [rowIsometryInclAt₀_apply, rowIsometryInclAt₀_apply]
    exact commute_adelicArchGLInclAt_of_ne F hvw _ _

theorem archProdIncl_range :
    (archProdIncl F).range = ⨆ w : InfinitePlace F, (rowIsometryInclAt₀ F w).range := by
  unfold archProdIncl
  exact MonoidHom.noncommPiCoprod_range _

section PartB

variable (F : Type) [Field F] [NumberField F]

local instance : MeasurableSpace (ArchIsometryProd F) := borel _
local instance : BorelSpace (ArchIsometryProd F) := ⟨rfl⟩

def archRep : Representation ℂ (ArchIsometryProd F) (AdelicGL2 (𝓞 F) F → ℂ) :=
  (rightRegular F).comp (archProdIncl F)

theorem archRep_apply (k : ArchIsometryProd F) (φ : AdelicGL2 (𝓞 F) F → ℂ) :
    archRep F k φ = rightTranslate F (archProdIncl F k) φ := rfl

def orbitSpan (φ : AdelicGL2 (𝓞 F) F → ℂ) : Submodule ℂ (AdelicGL2 (𝓞 F) F → ℂ) :=
  Submodule.span ℂ (Set.range fun k : ArchIsometryProd F => archRep F k φ)

end PartB

section PartB8

variable (F : Type) [Field F] [NumberField F]

theorem rightTranslate_mem_of_mem_iSup_range' (Z : Submodule ℂ (AdelicGL2 (𝓞 F) F → ℂ))
    (hZ : ∀ (w : InfinitePlace F) (k : rowIsometrySubgroup₀ w.Completion),
      ∀ φ ∈ Z, rightTranslate F (rowIsometryInclAt₀ F w k) φ ∈ Z)
    {g : AdelicGL2 (𝓞 F) F} (hg : g ∈ ⨆ w : InfinitePlace F, (rowIsometryInclAt₀ F w).range) :
    ∀ φ ∈ Z, rightTranslate F g φ ∈ Z := by
  refine Subgroup.iSup_induction _ (C := fun g => ∀ φ ∈ Z, rightTranslate F g φ ∈ Z) hg ?_ ?_ ?_
  · rintro w g ⟨k', rfl⟩; exact hZ w k'
  · intro φ hφ
    have : rightTranslate F 1 φ = φ := by funext x; simp [rightTranslate]
    rwa [this]
  · intro a b ha hb φ hφ
    rw [← rightTranslate_rightTranslate]
    exact ha _ (hb _ hφ)

def placeOrbitSpan (w : InfinitePlace F) (φ : AdelicGL2 (𝓞 F) F → ℂ) : Submodule ℂ (AdelicGL2 (𝓞 F) F → ℂ) :=
  Submodule.span ℂ (Set.range fun k : rowIsometrySubgroup₀ w.Completion => rightTranslate F (rowIsometryInclAt₀ F w k) φ)

theorem finiteDimensional_placeOrbitSpan_of_mem_archTypeSubmoduleAt (w : InfinitePlace F) (τ : ArchRepAt F w)
    {φ : AdelicGL2 (𝓞 F) F → ℂ} (hφ : φ ∈ archTypeSubmoduleAt F w τ) :
    FiniteDimensional ℂ (placeOrbitSpan F w φ) := by
  refine Submodule.span_induction (p := fun φ _ => FiniteDimensional ℂ (placeOrbitSpan F w φ)) ?_ ?_ ?_ ?_ hφ
  · rintro f ⟨T, hT, v, rfl⟩

    have : placeOrbitSpan F w (T v) ≤ LinearMap.range T := by
      refine Submodule.span_le.mpr ?_
      rintro _ ⟨k, rfl⟩
      refine ⟨τ.ρ k v, ?_⟩
      funext x; exact hT k v x
    exact Submodule.finiteDimensional_of_le this
  · have : placeOrbitSpan F w (0 : AdelicGL2 (𝓞 F) F → ℂ) ≤ ⊥ :=
      Submodule.span_le.mpr (by rintro _ ⟨k, rfl⟩; simp [rightTranslate_zero])
    exact Submodule.finiteDimensional_of_le this
  · intro a b _ _ ha hb
    have : placeOrbitSpan F w (a + b) ≤ placeOrbitSpan F w a ⊔ placeOrbitSpan F w b := by
      refine Submodule.span_le.mpr ?_
      rintro _ ⟨k, rfl⟩
      show rightTranslate F _ (a + b) ∈ _
      rw [rightTranslate_add]
      exact Submodule.add_mem_sup (Submodule.subset_span ⟨k, rfl⟩) (Submodule.subset_span ⟨k, rfl⟩)
    exact Submodule.finiteDimensional_of_le this
  · intro c a _ ha
    have : placeOrbitSpan F w (c • a) ≤ placeOrbitSpan F w a := by
      refine Submodule.span_le.mpr ?_
      rintro _ ⟨k, rfl⟩
      show rightTranslate F _ (c • a) ∈ _
      rw [rightTranslate_smul]
      exact Submodule.smul_mem _ c (Submodule.subset_span ⟨k, rfl⟩)
    exact Submodule.finiteDimensional_of_le this

theorem finiteDimensional_placeOrbitSpan_of_mem_archCutSubmodule (tys : ArchTypeFamily F) (w : InfinitePlace F)
    {φ : AdelicGL2 (𝓞 F) F → ℂ} (hφ : φ ∈ archCutSubmodule F tys) :
    FiniteDimensional ℂ (placeOrbitSpan F w φ) := by
  rw [mem_archCutSubmodule_iff] at hφ
  refine Submodule.iSup_induction _ (motive := fun φ => FiniteDimensional ℂ (placeOrbitSpan F w φ)) (hφ w)
    (fun i f hf => finiteDimensional_placeOrbitSpan_of_mem_archTypeSubmoduleAt F w _ hf) ?_ ?_
  · have : placeOrbitSpan F w (0 : AdelicGL2 (𝓞 F) F → ℂ) ≤ ⊥ :=
      Submodule.span_le.mpr (by rintro _ ⟨k, rfl⟩; simp [rightTranslate_zero])
    exact Submodule.finiteDimensional_of_le this
  · intro a b ha hb
    have : placeOrbitSpan F w (a + b) ≤ placeOrbitSpan F w a ⊔ placeOrbitSpan F w b := by
      refine Submodule.span_le.mpr ?_
      rintro _ ⟨k, rfl⟩
      show rightTranslate F _ (a + b) ∈ _
      rw [rightTranslate_add]
      exact Submodule.add_mem_sup (Submodule.subset_span ⟨k, rfl⟩) (Submodule.subset_span ⟨k, rfl⟩)
    exact Submodule.finiteDimensional_of_le this

theorem finiteDimensional_orbitSpan_of_mem_archCutSubmodule (tys : ArchTypeFamily F) {φ : AdelicGL2 (𝓞 F) F → ℂ}
    (hφ : φ ∈ archCutSubmodule F tys) : FiniteDimensional ℂ (orbitSpan F φ) := by
  classical

  have key : ∀ s : Finset (InfinitePlace F), ∃ Z : Submodule ℂ (AdelicGL2 (𝓞 F) F → ℂ),
      FiniteDimensional ℂ Z ∧ φ ∈ Z ∧ Z ≤ archCutSubmodule F tys ∧
      ∀ w ∈ s, ∀ (k : rowIsometrySubgroup₀ w.Completion), ∀ z ∈ Z, rightTranslate F (rowIsometryInclAt₀ F w k) z ∈ Z := by
    intro s
    induction s using Finset.induction_on with
    | empty =>
      refine ⟨Submodule.span ℂ {φ}, inferInstance, Submodule.subset_span rfl,
        Submodule.span_le.mpr (by simpa using hφ), by simp⟩
    | @insert w s hw ih =>
      obtain ⟨Z, hZfd, hφZ, hZA, hZst⟩ := ih
      let Z' : Submodule ℂ (AdelicGL2 (𝓞 F) F → ℂ) :=
        ⨆ k : rowIsometrySubgroup₀ w.Completion, Z.map (rightRegular F (rowIsometryInclAt₀ F w k))
      have hgen : ∀ (k : rowIsometrySubgroup₀ w.Completion) (z), z ∈ Z →
          rightTranslate F (rowIsometryInclAt₀ F w k) z ∈ Z' := fun k z hz =>
        Submodule.mem_iSup_of_mem k ⟨z, hz, rfl⟩
      refine ⟨Z', ?_, ?_, ?_, ?_⟩
      ·
        let b := Module.finBasis ℂ Z
        have hle : Z' ≤ ⨆ i, placeOrbitSpan F w (b i : AdelicGL2 (𝓞 F) F → ℂ) := by
          refine iSup_le fun k => Submodule.map_le_iff_le_comap.mpr fun z hz => ?_
          rw [Submodule.mem_comap]
          have hz' : (⟨z, hz⟩ : Z) ∈ Submodule.span ℂ (Set.range b) := by rw [b.span_eq]; trivial
          have : z ∈ Submodule.span ℂ (Set.range fun i => (b i : AdelicGL2 (𝓞 F) F → ℂ)) := by
            have := Submodule.mem_map_of_mem (f := Z.subtype) hz'
            rw [Submodule.map_span, ← Set.range_comp] at this
            exact this
          refine Submodule.span_induction ?_ ?_ ?_ ?_ this
          · rintro _ ⟨i, rfl⟩
            exact Submodule.mem_iSup_of_mem i (Submodule.subset_span ⟨k, rfl⟩)
          · show rightTranslate F (rowIsometryInclAt₀ F w k) 0 ∈ _
            rw [rightTranslate_zero]; exact Submodule.zero_mem _
          · intro a c _ _ ha hc
            show rightTranslate F _ (a + c) ∈ _
            rw [rightTranslate_add]; exact Submodule.add_mem _ ha hc
          · intro c a _ ha
            show rightTranslate F _ (c • a) ∈ _
            rw [rightTranslate_smul]; exact Submodule.smul_mem _ c ha
        haveI : ∀ i, FiniteDimensional ℂ (placeOrbitSpan F w (b i : AdelicGL2 (𝓞 F) F → ℂ)) := fun i =>
          finiteDimensional_placeOrbitSpan_of_mem_archCutSubmodule F tys w (hZA (b i).2)
        exact Submodule.finiteDimensional_of_le hle
      · have := hgen 1 φ hφZ
        rwa [map_one, show rightTranslate F (1 : AdelicGL2 (𝓞 F) F) φ = φ from funext fun x => by simp [rightTranslate]]
          at this
      · refine iSup_le fun k => Submodule.map_le_iff_le_comap.mpr fun z hz => ?_
        rw [Submodule.mem_comap]
        exact comp_mul_rowIsometryInclAt₀_mem_archCutSubmodule F (hZA hz) w k
      · intro w' hw' k'
        refine fun z hz => Submodule.iSup_induction _
          (motive := fun z => rightTranslate F (rowIsometryInclAt₀ F w' k') z ∈ Z') hz ?_ ?_ ?_
        · rintro k _ ⟨z₀, hz₀, rfl⟩
          show rightTranslate F (rowIsometryInclAt₀ F w' k') (rightTranslate F (rowIsometryInclAt₀ F w k) z₀) ∈ Z'
          rcases Finset.mem_insert.mp hw' with rfl | hw's
          · rw [rightTranslate_rightTranslate, ← map_mul]
            exact hgen _ z₀ hz₀
          · have hne : w' ≠ w := fun h => hw (h ▸ hw's)
            rw [rightTranslate_rightTranslate, rowIsometryInclAt₀_apply, rowIsometryInclAt₀_apply,
              (commute_adelicArchGLInclAt_of_ne F hne _ _).eq, ← rightTranslate_rightTranslate]
            exact hgen k _ (hZst w' hw's k' z₀ hz₀)
        · show rightTranslate F _ 0 ∈ Z'
          rw [rightTranslate_zero]; exact Submodule.zero_mem _
        · intro a c ha hc; rw [rightTranslate_add]; exact Submodule.add_mem _ ha hc
  obtain ⟨Z, hZfd, hφZ, -, hZst⟩ := key Finset.univ
  have hsub : orbitSpan F φ ≤ Z := by
    refine Submodule.span_le.mpr ?_
    rintro _ ⟨k, rfl⟩
    show archRep F k φ ∈ Z
    rw [archRep_apply]
    refine rightTranslate_mem_of_mem_iSup_range' F Z (fun w k z hz => hZst w (Finset.mem_univ w) k z hz) ?_ φ hφZ
    rw [← archProdIncl_range]; exact ⟨k, rfl⟩
  exact Submodule.finiteDimensional_of_le hsub

end PartB8

section PartKFC
variable (F : Type) [Field F] [NumberField F]

theorem archProdIncl_mem_iSup (k : ArchIsometryProd F) :
    archProdIncl F k ∈ ⨆ w : InfinitePlace F, (rowIsometryInclAt₀ F w).range := by
  rw [← archProdIncl_range]; exact ⟨k, rfl⟩

theorem range_archRep_eq (φ : AdelicGL2 (𝓞 F) F → ℂ) :
    Set.range (fun k : ArchIsometryProd F => archRep F k φ) =
      {ψ : AdelicGL2 (𝓞 F) F → ℂ | ∃ k ∈ (⨆ w : InfinitePlace F, (rowIsometryInclAt₀ F w).range),
        ψ = rightTranslate F k φ} := by
  ext ψ
  constructor
  · rintro ⟨k, rfl⟩
    exact ⟨archProdIncl F k, archProdIncl_mem_iSup F k, archRep_apply F k φ⟩
  · rintro ⟨k, hk, rfl⟩
    rw [← archProdIncl_range] at hk
    obtain ⟨k', rfl⟩ := hk
    exact ⟨k', archRep_apply F k' φ⟩

theorem orbitSpan_eq_span (φ : AdelicGL2 (𝓞 F) F → ℂ) :
    orbitSpan F φ = Submodule.span ℂ
      {ψ : AdelicGL2 (𝓞 F) F → ℂ | ∃ k ∈ (⨆ w : InfinitePlace F, (rowIsometryInclAt₀ F w).range),
        ψ = rightTranslate F k φ} := by
  rw [orbitSpan, range_archRep_eq]

end PartKFC

end F4CutWords
p2m_reactivate "P2MW.S_AutomorphicForm_finiteDimensional_span_rightTranslate_of_mem_archCutSubmodule.F4CutWords"

end
p2m_reactivate "P2MW.S_AutomorphicForm_finiteDimensional_span_rightTranslate_of_mem_archCutSubmodule.F4CutWords"

open F4CutWords in

theorem solution
    (F : Type) [Field F] [NumberField F] (tys : ArchTypeFamily F)
    {f : AdelicGL2 (𝓞 F) F → ℂ} (hf : f ∈ archCutSubmodule F tys) :
    FiniteDimensional ℂ (Submodule.span ℂ
          {ψ : AdelicGL2 (𝓞 F) F → ℂ | ∃ k ∈ (⨆ w : InfinitePlace F, (rowIsometryInclAt₀ F w).range), ψ = rightTranslate F k f}) := by
  rw [← F4CutWords.orbitSpan_eq_span]
  exact F4CutWords.finiteDimensional_orbitSpan_of_mem_archCutSubmodule F tys hf
