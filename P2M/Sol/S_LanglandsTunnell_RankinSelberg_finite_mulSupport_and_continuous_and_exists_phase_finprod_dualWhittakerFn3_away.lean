import Definitions.Def_AutomorphicForm_ProductionPinsGeneral
import Definitions.Def_AutomorphicForm_FormalBaseChange
import Definitions.Def_AutomorphicForm_IsotypicCuspSpace
import Definitions.Def_AutomorphicForm_ArchWeightCharTransport
import Definitions.Def_AutomorphicForm_FactorizableTestFn
import Definitions.Def_AutomorphicForm_WhittakerCoefficient
import Definitions.Def_NumberField_StandardGlobalAddCharRat
import Definitions.Def_LanglandsTunnell_ConverseData
import Definitions.Def_LanglandsTunnell_RankinSelbergEuler
import Definitions.Def_LanglandsTunnell_ArchBaseChange
import Definitions.Def_LanglandsTunnell_RSGlobalIntegral
import Definitions.Def_LanglandsTunnell_CubicInduction_MirabolicMajorant
import Definitions.Def_LanglandsTunnell_StandardLocalConstantsAt
import Definitions.Def_LanglandsTunnell_HonestLDatum
import Definitions.Def_AutomorphicForm_SmoothingKernel
import Definitions.Def_LanglandsTunnell_CubicInduction_Structure
import Definitions.Def_LanglandsTunnell_CubicInduction_AutomorphyDatum31
import Definitions.Def_LanglandsTunnell_CubicInduction_ArchZeta31
import Definitions.Def_LanglandsTunnell_CubicLambda
import Definitions.Def_LanglandsTunnell_HeckeTate
import Definitions.Def_M4aHerbrand_SIdeleClassGroup
import Definitions.Def_RatIdele_Normalizer
import Definitions.Def_AutomorphicForm_CuspidalConstituent
import Definitions.Def_NumberField_TateGlobalZeta
import Definitions.Def_AutomorphicForm_SiegelCoordinates
import Definitions.Def_UnramifiedWhittaker_HeckeRecursion
import Definitions.Def_LanglandsTunnell_RSCarrierSplit
import Definitions.Def_AutomorphicForm_UnipotentQuotient
import Definitions.Def_AutomorphicForm_LocalOrbitalBase
import Definitions.Def_AdelicDock_LocalEmbedding
import Definitions.Def_LanglandsTunnell_CubicInduction_GlobalZeta31
import Definitions.Def_LanglandsTunnell_RSCarrier
import Definitions.Def_LanglandsTunnell_DeltaLift
import Definitions.Def_AutomorphicForm_WhittakerModelLocal
import Definitions.Def_LanglandsTunnell_CubicInduction_CellBumps
import Definitions.Def_LanglandsTunnell_CubicInduction_LocalZeta31
import Definitions.Def_M4aHerbrand_GenuineDescent
import Definitions.Def_DedekindDomain_Completion_BaseChange
import Definitions.Def_LanglandsTunnell_LambdaSquared
import Theorems.Thm_NumberField_StandardAddChar_psiLocal_rat_eq_psiV
import Lean
import P2M.Util
namespace P2MW.S_LanglandsTunnell_RankinSelberg_finite_mulSupport_and_continuous_and_exists_phase_finprod_dualWhittakerFn3_away

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

open IsDedekindDomain NumberField AutomorphicForm LanglandsTunnell LanglandsTunnell.Converse
open NumberField.TateGlobal NumberField.AdelicLevel NumberField.AdelicBox NumberField.InfinitePlace.Completion
open LanglandsTunnell.RankinSelberg LanglandsTunnell.CubicInduction MeasureTheory UnramifiedWhittaker AdelicDock
open LanglandsTunnell.TateLocal NumberField.StandardAddChar Topology
open scoped nonZeroDivisors NNReal ENNReal Matrix Pointwise

attribute [local instance] NumberField.AdelicHaar.glBorel NumberField.AdelicHaar.borelSpace_glBorel

noncomputable section

namespace KcRsCellEuler

section MatrixFurniture

variable {A : Type*} [CommRing A]

theorem transposeInv3_mul (g h : GL (Fin 3) A) : transposeInv3 (g * h) = transposeInv3 g * transposeInv3 h :=
  Units.ext (by
    show (((g * h)⁻¹ : GL (Fin 3) A) : Matrix (Fin 3) (Fin 3) A)ᵀ =
      ((g⁻¹ : GL (Fin 3) A) : Matrix (Fin 3) (Fin 3) A)ᵀ * ((h⁻¹ : GL (Fin 3) A) : Matrix (Fin 3) (Fin 3) A)ᵀ
    rw [mul_inv_rev, Units.val_mul, Matrix.transpose_mul])

theorem transposeInv3_one : transposeInv3 (1 : GL (Fin 3) A) = 1 :=
  Units.ext (by
    show (((1 : GL (Fin 3) A)⁻¹ : GL (Fin 3) A) : Matrix (Fin 3) (Fin 3) A)ᵀ = 1
    rw [inv_one, Units.val_one, Matrix.transpose_one])

def transposeInv3Hom : GL (Fin 3) A →* GL (Fin 3) A where
  toFun := transposeInv3
  map_one' := transposeInv3_one
  map_mul' := transposeInv3_mul

@[scoped simp] theorem transposeInv3Hom_apply (g : GL (Fin 3) A) : transposeInv3Hom g = transposeInv3 g := rfl

theorem longWeyl3_mul_transposeInv3_iotaGL_unipotent {F : Type*} [Field F] (x : F) :
    (longWeyl3 : GL (Fin 3) F) * transposeInv3 (iotaGL (unipotent x)) = upperUnipotent3 0 (-x) 0 * longWeyl3 := by
  refine Units.ext ?_
  have hinv : ((iotaGL (unipotent x))⁻¹ : GL (Fin 3) F) = iotaGL (unipotent (-x)) := by
    rw [← map_inv]
    congr 1
    refine Units.ext ?_
    rw [Matrix.GeneralLinearGroup.coe_inv]
    refine Matrix.inv_eq_left_inv ?_
    simp [unipotent, Matrix.one_fin_two]
  show ((longWeyl3 : GL (Fin 3) F) : Matrix (Fin 3) (Fin 3) F) * (((iotaGL (unipotent x))⁻¹ : GL (Fin 3) F) : Matrix (Fin 3) (Fin 3) F)ᵀ =
    ((upperUnipotent3 0 (-x) 0 : GL (Fin 3) F) : Matrix (Fin 3) (Fin 3) F) * ((longWeyl3 : GL (Fin 3) F) : Matrix (Fin 3) (Fin 3) F)
  rw [hinv]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [embedMat2, unipotent, Matrix.mul_apply, Fin.sum_univ_three]

theorem unipotent_eq_unipotentGL2 {F : Type*} [Field F] (x : F) : unipotent x = unipotentGL2 x :=
  Units.ext rfl

end MatrixFurniture

section AddChars

theorem norm_psiPadicFun {p : ℕ} [Fact p.Prime] (x : ℚ_[p]) : ‖psiPadicFun x‖ = 1 := by
  unfold psiPadicFun
  set a : ℤ := (exists_pPow_approx x).choose
  set k : ℕ := (exists_pPow_approx x).choose_spec.choose
  have h : -(2 * (Real.pi : ℂ) * Complex.I) * ((a : ℂ) / (p : ℂ) ^ k) =
      ((-(2 * Real.pi * ((a : ℝ) / (p : ℝ) ^ k)) : ℝ) : ℂ) * Complex.I := by
    push_cast
    ring
  rw [h, Complex.norm_exp_ofReal_mul_I]

local instance (q : Nat.Primes) : Fact q.1.Prime := ⟨q.2⟩ in
theorem norm_psiV (v : HeightOneSpectrum (𝓞 ℚ)) (x : v.adicCompletion ℚ) : ‖psiV v x‖ = 1 := by
  rw [psiV_apply, psiPadic_apply, norm_psiPadicFun]

theorem psiQ_adeleSingleAt (v : HeightOneSpectrum (𝓞 ℚ)) (x : v.adicCompletion ℚ) :
    psiQ (adeleSingleAt ℚ v x) = psiV v x := by
  rw [adeleSingleAt_apply, psiQ_apply, AddChar.map_zero_eq_one, one_mul, psiFin_apply]
  rw [finprod_eq_single _ v]
  · rw [finAdeleSingleAt_apply_self]
  · intro w hw
    rw [finAdeleSingleAt_apply_of_ne ℚ v x hw, AddChar.map_zero_eq_one]

theorem psiLoc_eq_of_inv_eq_psiQ {ψ : AddChar (AdeleRing (𝓞 ℚ) ℚ) ℂ} (hψQ : ψ⁻¹ = psiQ)
    (v : HeightOneSpectrum (𝓞 ℚ)) (x : v.adicCompletion ℚ) : psiLoc ψ v x = psiV v (-x) := by
  have hψ : ψ = psiQ⁻¹ := by rw [← hψQ, inv_inv]
  show ψ (adeleSingleAt ℚ v x) = _
  rw [hψ, AddChar.inv_apply, ← map_neg, psiQ_adeleSingleAt]

end AddChars

section AdelicGL2

variable (p : HeightOneSpectrum (𝓞 ℚ))

def projAt : ↥(finiteAdelicGL2Subgroup ℚ) →* GL (Fin 2) (p.adicCompletion ℚ) :=
  (localAt ℚ p).comp (finiteAdelicGL2Subgroup ℚ).subtype

theorem placeEmbed_mem (x : GL (Fin 2) (p.adicCompletion ℚ)) : placeEmbed ℚ p x ∈ finiteAdelicGL2Subgroup ℚ :=
  (mem_finiteAdelicGL2Subgroup_iff ℚ _).2 (glArch_finEmbed (𝓞 ℚ) ℚ _)

def embAt : GL (Fin 2) (p.adicCompletion ℚ) →* ↥(finiteAdelicGL2Subgroup ℚ) :=
  (placeEmbed ℚ p).codRestrict _ (placeEmbed_mem p)

@[scoped simp] theorem coe_embAt (x : GL (Fin 2) (p.adicCompletion ℚ)) :
    (embAt p x : AdelicGL2 (𝓞 ℚ) ℚ) = placeEmbed ℚ p x := rfl

theorem localAt_apply (g : AdelicGL2 (𝓞 ℚ) ℚ) (i j : Fin 2) :
    (localAt ℚ p g : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) i j =
      ((g : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 ℚ) ℚ)) i j).2 p := rfl

theorem localAt_placeEmbed (x : GL (Fin 2) (p.adicCompletion ℚ)) : localAt ℚ p (placeEmbed ℚ p x) = x := by
  show finComponent (𝓞 ℚ) ℚ p (glFin (𝓞 ℚ) ℚ (finEmbed (𝓞 ℚ) ℚ (localEmbed (𝓞 ℚ) ℚ p x))) = x
  rw [glFin_finEmbed, finComponent_localEmbed_self]

@[scoped simp] theorem projAt_embAt (x : GL (Fin 2) (p.adicCompletion ℚ)) : projAt p (embAt p x) = x :=
  localAt_placeEmbed p x

theorem localAt_unipotentGL2 (t : AdeleRing (𝓞 ℚ) ℚ) (v : HeightOneSpectrum (𝓞 ℚ)) :
    localAt ℚ v (unipotentGL2 t) = unipotentGL2 (t.2 v) := by
  refine Units.ext (Matrix.ext fun i j => ?_)
  rw [localAt_apply]
  fin_cases i <;> fin_cases j <;> rfl

end AdelicGL2

section FinFactor

end FinFactor

section LocallyConstant

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] {Y : Type*}

theorem isLocallyConstant_of_rightInvariant (U : Subgroup G) (hU : IsOpen (U : Set G)) (W : G → Y)
    (h : ∀ k ∈ U, ∀ g, W (g * k) = W g) : IsLocallyConstant W := by
  refine (IsLocallyConstant.iff_exists_open W).2 fun g => ⟨(fun k => g * k) '' (U : Set G), ?_, ⟨1, U.one_mem, mul_one g⟩, ?_⟩
  · exact (Homeomorph.mulLeft g).isOpenMap _ hU
  · rintro _ ⟨k, hk, rfl⟩
    exact h k hk g

end LocallyConstant

section Cyclic

variable {F : Type*} [Field F] [TopologicalSpace F] [IsTopologicalRing F]

theorem continuous_iotaGL : Continuous (iotaGL : GL (Fin 2) F →* GL (Fin 3) F) := by
  have hE : Continuous (embedMat2 : Matrix (Fin 2) (Fin 2) F → Matrix (Fin 3) (Fin 3) F) := by
    refine continuous_matrix fun i j => ?_
    fin_cases i <;> fin_cases j
    all_goals first
      | exact continuous_const
      | exact continuous_id.matrix_elem _ _
  refine Units.continuous_iff.2 ⟨hE.comp Units.continuous_val, hE.comp Units.continuous_coe_inv⟩

theorem continuous_transposeInv3 : Continuous (transposeInv3 : GL (Fin 3) F → GL (Fin 3) F) := by
  refine Units.continuous_iff.2 ⟨?_, ?_⟩
  · exact (Units.continuous_coe_inv.matrix_transpose :
      Continuous fun g : GL (Fin 3) F => (((g⁻¹ : GL (Fin 3) F)) : Matrix (Fin 3) (Fin 3) F)ᵀ)
  · exact (Units.continuous_val.matrix_transpose :
      Continuous fun g : GL (Fin 3) F => ((g : GL (Fin 3) F) : Matrix (Fin 3) (Fin 3) F)ᵀ)

end Cyclic

section LocalCompact3

variable (v : HeightOneSpectrum (𝓞 ℚ))

theorem isOpen_localMaximalCompact3 : IsOpen (localMaximalCompact3 (𝓞 ℚ) ℚ v : Set (LocalGL3 v)) := by
  have hO : IsOpen {y : v.adicCompletion ℚ | Valued.v y ≤ 1} := by
    have : {y : v.adicCompletion ℚ | Valued.v y ≤ 1} = (v.adicCompletionIntegers ℚ : Set (v.adicCompletion ℚ)) := by
      ext y; simp [HeightOneSpectrum.mem_adicCompletionIntegers]
    rw [this]; exact Valued.isOpen_valuationSubring _
  have h1 : ∀ i j : Fin 3, IsOpen {k : LocalGL3 v | Valued.v ((k : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)) i j) ≤ 1} :=
    fun i j => hO.preimage (Units.continuous_val.matrix_elem i j)
  have h2 : ∀ i j : Fin 3, IsOpen {k : LocalGL3 v |
      Valued.v (((k⁻¹ : LocalGL3 v) : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)) i j) ≤ 1} :=
    fun i j => hO.preimage (Units.continuous_coe_inv.matrix_elem i j)
  have heq : (localMaximalCompact3 (𝓞 ℚ) ℚ v : Set (LocalGL3 v)) =
      (⋂ i, ⋂ j, {k : LocalGL3 v | Valued.v ((k : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)) i j) ≤ 1}) ∩
        ⋂ i, ⋂ j, {k : LocalGL3 v | Valued.v (((k⁻¹ : LocalGL3 v) : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)) i j) ≤ 1} := by
    ext k
    simp only [SetLike.mem_coe, mem_localMaximalCompact3_iff, Set.mem_inter_iff, Set.mem_iInter, Set.mem_setOf_eq]
  rw [heq]
  exact (isOpen_iInter_of_finite fun i => isOpen_iInter_of_finite fun j => h1 i j).inter
    (isOpen_iInter_of_finite fun i => isOpen_iInter_of_finite fun j => h2 i j)

theorem iotaGL_mem_localMaximalCompact3 {g : GL (Fin 2) (v.adicCompletion ℚ)} (hg : g ∈ localIntegralSet ℚ v) :
    iotaGL g ∈ localMaximalCompact3 (𝓞 ℚ) ℚ v := by
  rw [mem_localIntegralSet] at hg
  have aux : ∀ (M : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)), (∀ i j, M i j ∈ v.adicCompletionIntegers ℚ) →
      ∀ i j, Valued.v (embedMat2 M i j) ≤ 1 := by
    intro M hM i j
    have hM' : ∀ i j, Valued.v (M i j) ≤ 1 := fun i j => (HeightOneSpectrum.mem_adicCompletionIntegers _ _ _).1 (hM i j)
    fin_cases i <;> fin_cases j <;> simp [embedMat2, hM']
  refine ⟨fun i j => aux _ hg.1 i j, fun i j => ?_⟩
  rw [← map_inv]
  exact aux _ hg.2 i j

theorem transposeInv3_mem_localMaximalCompact3 {k : LocalGL3 v} (hk : k ∈ localMaximalCompact3 (𝓞 ℚ) ℚ v) :
    transposeInv3 k ∈ localMaximalCompact3 (𝓞 ℚ) ℚ v := by
  refine ⟨fun i j => ?_, fun i j => ?_⟩
  · show Valued.v ((((k⁻¹ : LocalGL3 v)) : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ))ᵀ i j) ≤ 1
    rw [Matrix.transpose_apply]; exact hk.2 j i
  · show Valued.v (((k : LocalGL3 v) : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ))ᵀ i j) ≤ 1
    rw [Matrix.transpose_apply]; exact hk.1 j i

theorem longWeyl3_mem_localMaximalCompact3 : (longWeyl3 : LocalGL3 v) ∈ localMaximalCompact3 (𝓞 ℚ) ℚ v := by
  have h : ∀ i j : Fin 3, Valued.v ((!![0, 0, 1; 0, 1, 0; 1, 0, 0] : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)) i j) ≤ 1 := by
    intro i j; fin_cases i <;> fin_cases j <;> simp
  refine ⟨fun i j => ?_, fun i j => ?_⟩
  · exact h i j
  · have : ((longWeyl3 : LocalGL3 v)⁻¹ : LocalGL3 v) = longWeyl3 := inv_eq_of_mul_eq_one_right (Units.ext (by
      show (!![0, 0, 1; 0, 1, 0; 1, 0, 0] : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)) * !![0, 0, 1; 0, 1, 0; 1, 0, 0] = 1
      ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_three]))
    rw [this]; exact h i j

end LocalCompact3

section BadPlaces

variable (K : Type) [Field K] [NumberField K] [Algebra (𝓞 ℚ) (𝓞 K)] [Algebra.IsIntegral (𝓞 ℚ) (𝓞 K)]

variable {K}

variable {pins : CarrierPins ℚ} {ψ : AddChar (AdeleRing (𝓞 ℚ) ℚ) ℂ} {μ : (AdeleRing (𝓞 K) K)ˣ →* ℂˣ}
  (F : CubicInductionForm K pins ψ μ)

theorem exists_open_stabiliser
    (hBad : ∀ T : Finset (HeightOneSpectrum (𝓞 ℚ)),
      (∀ v ∈ T, IsBadPlace K μ v → ∃ Uv : Subgroup (LocalGL3 v), IsOpen (Uv : Set (LocalGL3 v)) ∧
        ∀ k ∈ Uv, ∀ g : LocalGL3 v, F.whittakerLoc v (g * k) = F.whittakerLoc v g) ∧
      (∀ v ∈ T, IsBadPlace K μ v → ∀ W ∈ gl3CyclicSubspace (F.whittakerLoc v), W ≠ 0 →
        F.whittakerLoc v ∈ gl3CyclicSubspace W))
    (v : HeightOneSpectrum (𝓞 ℚ)) :
    ∃ Uv : Subgroup (LocalGL3 v), IsOpen (Uv : Set (LocalGL3 v)) ∧
      ∀ k ∈ Uv, ∀ g : LocalGL3 v, F.whittakerLoc v (g * k) = F.whittakerLoc v g := by
  by_cases hb : IsBadPlace K μ v
  · exact (hBad {v}).1 v (Finset.mem_singleton_self v) hb
  · exact ⟨localMaximalCompact3 (𝓞 ℚ) ℚ v, isOpen_localMaximalCompact3 v, fun k hk g => (F.spherical v hb).1 g k hk⟩

theorem isLocallyConstant_whittakerLoc
    (hBad : ∀ T : Finset (HeightOneSpectrum (𝓞 ℚ)),
      (∀ v ∈ T, IsBadPlace K μ v → ∃ Uv : Subgroup (LocalGL3 v), IsOpen (Uv : Set (LocalGL3 v)) ∧
        ∀ k ∈ Uv, ∀ g : LocalGL3 v, F.whittakerLoc v (g * k) = F.whittakerLoc v g) ∧
      (∀ v ∈ T, IsBadPlace K μ v → ∀ W ∈ gl3CyclicSubspace (F.whittakerLoc v), W ≠ 0 →
        F.whittakerLoc v ∈ gl3CyclicSubspace W))
    (v : HeightOneSpectrum (𝓞 ℚ)) : IsLocallyConstant (F.whittakerLoc v) := by
  obtain ⟨Uv, hUo, hU⟩ := exists_open_stabiliser F hBad v
  exact isLocallyConstant_of_rightInvariant Uv hUo _ hU

theorem dualWhittakerFn3_iotaGL_eq_one_of_good
    (hF0 : ∀ v, ¬ IsRamifiedIn K v → addCharLevel (psiLoc ψ v) = 0 → F.whittakerLoc v 1 = 1)
    (hlev : ∀ v : HeightOneSpectrum (𝓞 ℚ), addCharLevel (psiLoc ψ v) = 0)
    {v : HeightOneSpectrum (𝓞 ℚ)} (hgood : ¬ IsBadPlace K μ v)
    {g : GL (Fin 2) (v.adicCompletion ℚ)} (hg : g ∈ localIntegralSet ℚ v) :
    dualWhittakerFn3 (F.whittakerLoc v) (iotaGL g) = 1 := by
  have hnr : ¬ IsRamifiedIn K v := fun h => hgood (Or.inl h)
  have h1 : F.whittakerLoc v 1 = 1 := hF0 v hnr (hlev v)
  have hsph := (F.spherical v hgood).1
  rw [dualWhittakerFn3_apply, ← one_mul (longWeyl3 * transposeInv3 (iotaGL g)), hsph, h1]
  exact Subgroup.mul_mem _ (longWeyl3_mem_localMaximalCompact3 v)
    (transposeInv3_mem_localMaximalCompact3 v (iotaGL_mem_localMaximalCompact3 v hg))

end BadPlaces

section Integrality

theorem finite_setOf_not_mem_localIntegralSet (Y : AdelicGL2 (𝓞 ℚ) ℚ) :
    {v : HeightOneSpectrum (𝓞 ℚ) | localAt ℚ v Y ∉ localIntegralSet ℚ v}.Finite := by
  have hent : ∀ (Z : AdelicGL2 (𝓞 ℚ) ℚ) (i j : Fin 2),
      {v : HeightOneSpectrum (𝓞 ℚ) | ((Z : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 ℚ) ℚ)) i j).2 v ∉ v.adicCompletionIntegers ℚ}.Finite :=
    fun Z i j => Filter.eventually_cofinite.1 ((Z : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 ℚ) ℚ)) i j).2.2
  refine (((Set.finite_iUnion fun i => Set.finite_iUnion fun j => hent Y i j)).union
    (Set.finite_iUnion fun i => Set.finite_iUnion fun j => hent Y⁻¹ i j)).subset ?_
  intro v hv
  simp only [Set.mem_setOf_eq, mem_localIntegralSet, not_and_or, not_forall] at hv
  simp only [Set.mem_union, Set.mem_iUnion, Set.mem_setOf_eq]
  rcases hv with ⟨i, j, h⟩ | ⟨i, j, h⟩
  · exact Or.inl ⟨i, j, h⟩
  · refine Or.inr ⟨i, j, ?_⟩
    rwa [← map_inv] at h

theorem isOpen_setOf_forall_mem_localIntegralSet :
    IsOpen {Y : AdelicGL2 (𝓞 ℚ) ℚ | ∀ v, localAt ℚ v Y ∈ localIntegralSet ℚ v} := by
  have hc : ∀ i j : Fin 2, Continuous fun Y : AdelicGL2 (𝓞 ℚ) ℚ => ((Y : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 ℚ) ℚ)) i j).2 :=
    fun i j => continuous_snd.comp (Units.continuous_val.matrix_elem i j)
  have hc' : ∀ i j : Fin 2, Continuous fun Y : AdelicGL2 (𝓞 ℚ) ℚ =>
      (((Y⁻¹ : AdelicGL2 (𝓞 ℚ) ℚ) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 ℚ) ℚ)) i j).2 :=
    fun i j => continuous_snd.comp (Units.continuous_coe_inv.matrix_elem i j)
  have heq : {Y : AdelicGL2 (𝓞 ℚ) ℚ | ∀ v, localAt ℚ v Y ∈ localIntegralSet ℚ v} =
      (⋂ i, ⋂ j, (fun Y : AdelicGL2 (𝓞 ℚ) ℚ => ((Y : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 ℚ) ℚ)) i j).2) ⁻¹'
        {y | ∀ v : HeightOneSpectrum (𝓞 ℚ), y v ∈ v.adicCompletionIntegers ℚ}) ∩
      ⋂ i, ⋂ j, (fun Y : AdelicGL2 (𝓞 ℚ) ℚ => (((Y⁻¹ : AdelicGL2 (𝓞 ℚ) ℚ) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 ℚ) ℚ)) i j).2) ⁻¹'
        {y | ∀ v : HeightOneSpectrum (𝓞 ℚ), y v ∈ v.adicCompletionIntegers ℚ} := by
    ext Y
    simp only [Set.mem_setOf_eq, mem_localIntegralSet, Set.mem_inter_iff, Set.mem_iInter, Set.mem_preimage]
    constructor
    · intro h
      exact ⟨fun i j v => (h v).1 i j, fun i j v => (h v).2 i j⟩
    · intro h v
      exact ⟨fun i j => h.1 i j v, fun i j => h.2 i j v⟩
  rw [heq]
  exact (isOpen_iInter_of_finite fun i => isOpen_iInter_of_finite fun j => isOpen_forall_mem_integers.preimage (hc i j)).inter
    (isOpen_iInter_of_finite fun i => isOpen_iInter_of_finite fun j => isOpen_forall_mem_integers.preimage (hc' i j))

end Integrality

section EulerFamily

variable {K : Type} [Field K] [NumberField K] [Algebra (𝓞 ℚ) (𝓞 K)] [Algebra.IsIntegral (𝓞 ℚ) (𝓞 K)]
variable {pins : CarrierPins ℚ} {ψ : AddChar (AdeleRing (𝓞 ℚ) ℚ) ℂ} {μ : (AdeleRing (𝓞 K) K)ˣ →* ℂˣ}
  (F : CubicInductionForm K pins ψ μ) (SQ : Finset (HeightOneSpectrum (𝓞 ℚ)))

open scoped Classical in

def eFam (Y : AdelicGL2 (𝓞 ℚ) ℚ) (v : HeightOneSpectrum (𝓞 ℚ)) : ℂ :=
  if v ∈ SQ then 1 else dualWhittakerFn3 (F.whittakerLoc v) (iotaGL (localAt ℚ v Y))

def Efun (Y : AdelicGL2 (𝓞 ℚ) ℚ) : ℂ := ∏ᶠ v, eFam F SQ Y v

variable {F SQ}

theorem eFam_of_mem (Y : AdelicGL2 (𝓞 ℚ) ℚ) {v : HeightOneSpectrum (𝓞 ℚ)} (hv : v ∈ SQ) : eFam F SQ Y v = 1 := by
  simp [eFam, hv]

theorem eFam_of_not_mem (Y : AdelicGL2 (𝓞 ℚ) ℚ) {v : HeightOneSpectrum (𝓞 ℚ)} (hv : v ∉ SQ) :
    eFam F SQ Y v = dualWhittakerFn3 (F.whittakerLoc v) (iotaGL (localAt ℚ v Y)) := by
  simp [eFam, hv]

section Support

variable (hF0 : ∀ v, ¬ IsRamifiedIn K v → addCharLevel (psiLoc ψ v) = 0 → F.whittakerLoc v 1 = 1)
  (hlev : ∀ v : HeightOneSpectrum (𝓞 ℚ), addCharLevel (psiLoc ψ v) = 0)
  {S' : Finset (HeightOneSpectrum (𝓞 ℚ))} (hgood : ∀ p : HeightOneSpectrum (𝓞 ℚ), p ∉ S' → ¬ IsBadPlace K μ p)
include hF0 hlev hgood

theorem mulSupport_eFam_subset (Y : AdelicGL2 (𝓞 ℚ) ℚ) :
    Function.mulSupport (eFam F SQ Y) ⊆ (S' : Set (HeightOneSpectrum (𝓞 ℚ))) ∪ {v | localAt ℚ v Y ∉ localIntegralSet ℚ v} := by
  intro v hv
  by_contra h
  simp only [Set.mem_union, Finset.mem_coe, Set.mem_setOf_eq, not_or, not_not] at h
  apply hv
  by_cases hvS : v ∈ SQ
  · exact eFam_of_mem Y hvS
  · rw [eFam_of_not_mem Y hvS]
    exact dualWhittakerFn3_iotaGL_eq_one_of_good F hF0 hlev (hgood v h.1) h.2

theorem finite_mulSupport_eFam (Y : AdelicGL2 (𝓞 ℚ) ℚ) : (Function.mulSupport (eFam F SQ Y)).Finite :=
  ((S'.finite_toSet).union (finite_setOf_not_mem_localIntegralSet Y)).subset (mulSupport_eFam_subset hF0 hlev hgood Y)

end Support

open scoped Classical in

theorem eFam_unipotentGL2_mul (hψQ : ψ⁻¹ = psiQ) (t : AdeleRing (𝓞 ℚ) ℚ) (Y : AdelicGL2 (𝓞 ℚ) ℚ) (v : HeightOneSpectrum (𝓞 ℚ)) :
    eFam F SQ (unipotentGL2 t * Y) v =
      (if v ∈ SQ then (1 : ℂ) else psiV v (t.2 v)) * eFam F SQ Y v := by
  by_cases hv : v ∈ SQ
  · simp [eFam_of_mem _ hv, hv]
  · rw [eFam_of_not_mem _ hv, eFam_of_not_mem _ hv, if_neg hv, map_mul, localAt_unipotentGL2, ← unipotent_eq_unipotentGL2,
      map_mul, dualWhittakerFn3_apply, dualWhittakerFn3_apply, transposeInv3_mul, ← mul_assoc,
      longWeyl3_mul_transposeInv3_iotaGL_unipotent, mul_assoc, F.whittakerLoc_law v, zero_add,
      psiLoc_eq_of_inv_eq_psiQ hψQ, neg_neg]

section Phase

variable (hψQ : ψ⁻¹ = psiQ)
  (hF0 : ∀ v, ¬ IsRamifiedIn K v → addCharLevel (psiLoc ψ v) = 0 → F.whittakerLoc v 1 = 1)
  (hlev : ∀ v : HeightOneSpectrum (𝓞 ℚ), addCharLevel (psiLoc ψ v) = 0)
  {S' : Finset (HeightOneSpectrum (𝓞 ℚ))} (hgood : ∀ p : HeightOneSpectrum (𝓞 ℚ), p ∉ S' → ¬ IsBadPlace K μ p)
include hψQ hF0 hlev hgood

open scoped Classical in

theorem Efun_unipotentGL2_mul (t : AdeleRing (𝓞 ℚ) ℚ) (Y : AdelicGL2 (𝓞 ℚ) ℚ) :
    ∃ θ : ℂ, ‖θ‖ = 1 ∧ Efun F SQ (unipotentGL2 t * Y) = θ * Efun F SQ Y := by
  let ph : HeightOneSpectrum (𝓞 ℚ) → ℂ := fun v => if v ∈ SQ then (1 : ℂ) else psiV v (t.2 v)
  have hph : (Function.mulSupport ph).Finite := by
    refine (mulSupport_psiV_finite t.2).subset fun v hv => ?_
    simp only [Function.mem_mulSupport, ph] at hv ⊢
    by_cases h : v ∈ SQ
    · simp [h] at hv
    · simpa [h] using hv
  refine ⟨∏ᶠ v, ph v, ?_, ?_⟩
  · rw [finprod_eq_prod_of_mulSupport_subset _ (s := hph.toFinset) (by simp), norm_prod]
    refine Finset.prod_eq_one fun v _ => ?_
    by_cases h : v ∈ SQ
    · simp [ph, h]
    · simp only [ph, if_neg h]; exact norm_psiV v _
  · simp only [Efun]
    rw [show (fun v => eFam F SQ (unipotentGL2 t * Y) v) = fun v => ph v * eFam F SQ Y v from
      funext fun v => eFam_unipotentGL2_mul hψQ t Y v]
    exact finprod_mul_distrib hph (finite_mulSupport_eFam hF0 hlev hgood Y)

end Phase

section Continuity

variable (hBad : ∀ T : Finset (HeightOneSpectrum (𝓞 ℚ)),
      (∀ v ∈ T, IsBadPlace K μ v → ∃ Uv : Subgroup (LocalGL3 v), IsOpen (Uv : Set (LocalGL3 v)) ∧
        ∀ k ∈ Uv, ∀ g : LocalGL3 v, F.whittakerLoc v (g * k) = F.whittakerLoc v g) ∧
      (∀ v ∈ T, IsBadPlace K μ v → ∀ W ∈ gl3CyclicSubspace (F.whittakerLoc v), W ≠ 0 →
        F.whittakerLoc v ∈ gl3CyclicSubspace W))
  {S' : Finset (HeightOneSpectrum (𝓞 ℚ))} (hgood : ∀ p : HeightOneSpectrum (𝓞 ℚ), p ∉ S' → ¬ IsBadPlace K μ p)
include hBad hgood

theorem continuous_Efun_coe : Continuous fun g : finiteAdelicGL2Subgroup ℚ => Efun F SQ (g : AdelicGL2 (𝓞 ℚ) ℚ) := by
  classical
  choose U hUo hU using exists_open_stabiliser F hBad
  refine IsLocallyConstant.continuous ((IsLocallyConstant.iff_exists_open _).2 fun g₀ => ?_)
  let κ : finiteAdelicGL2Subgroup ℚ → AdelicGL2 (𝓞 ℚ) ℚ := fun g => (g₀ : AdelicGL2 (𝓞 ℚ) ℚ)⁻¹ * g
  have hκ : Continuous κ := continuous_const.mul continuous_subtype_val
  let N : Set (finiteAdelicGL2Subgroup ℚ) :=
    κ ⁻¹' {Y : AdelicGL2 (𝓞 ℚ) ℚ | ∀ v, localAt ℚ v Y ∈ localIntegralSet ℚ v} ∩
      ⋂ v ∈ S', (fun g => transposeInv3 (iotaGL (localAt ℚ v (κ g)))) ⁻¹' (U v : Set (LocalGL3 v))
  have hN : IsOpen N := by
    refine (isOpen_setOf_forall_mem_localIntegralSet.preimage hκ).inter (isOpen_biInter_finset fun v _ => ?_)
    exact (hUo v).preimage (continuous_transposeInv3.comp (continuous_iotaGL.comp ((continuous_localAt ℚ v).comp hκ)))
  have hg₀ : g₀ ∈ N := by
    refine ⟨?_, ?_⟩
    · show ∀ v, localAt ℚ v (κ g₀) ∈ localIntegralSet ℚ v
      intro v; simp only [κ, inv_mul_cancel, map_one]; exact one_mem_localIntegralSet ℚ v
    · simp only [Set.mem_iInter, Set.mem_preimage]
      intro v _
      simp only [κ, inv_mul_cancel, map_one, transposeInv3_one]
      exact (U v).one_mem
  refine ⟨N, hN, hg₀, fun g hg => ?_⟩
  have hgκ : (g : AdelicGL2 (𝓞 ℚ) ℚ) = (g₀ : AdelicGL2 (𝓞 ℚ) ℚ) * κ g := by simp only [κ, mul_inv_cancel_left]
  simp only [Efun]
  refine finprod_congr fun v => ?_
  by_cases hv : v ∈ SQ
  · rw [eFam_of_mem _ hv, eFam_of_mem _ hv]
  rw [eFam_of_not_mem _ hv, eFam_of_not_mem _ hv, hgκ, map_mul, map_mul, dualWhittakerFn3_apply, dualWhittakerFn3_apply,
    transposeInv3_mul, ← mul_assoc]
  by_cases hvS : v ∈ S'
  · have hmem : transposeInv3 (iotaGL (localAt ℚ v (κ g))) ∈ U v := by
      have := hg.2
      simp only [Set.mem_iInter, Set.mem_preimage] at this
      exact this v hvS
    exact hU v _ hmem _
  · have hint : localAt ℚ v (κ g) ∈ localIntegralSet ℚ v := hg.1 v
    exact (F.spherical v (hgood v hvS)).1 _ _
      (transposeInv3_mem_localMaximalCompact3 v (iotaGL_mem_localMaximalCompact3 v hint))

end Continuity

end EulerFamily

end KcRsCellEuler
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_finite_mulSupport_and_continuous_and_exists_phase_finprod_dualWhittakerFn3_away.KcRsCellEuler"

open KcRsCellEuler in
open LanglandsTunnell.TateLocal UnramifiedWhittaker in
open scoped Classical in
theorem solution
    (K : Type) [Field K] [NumberField K]
    [Algebra (𝓞 ℚ) (𝓞 K)] [Algebra.IsIntegral (𝓞 ℚ) (𝓞 K)]
    (pins : CarrierPins ℚ) (ψ : AddChar (AdeleRing (𝓞 ℚ) ℚ) ℂ) (hψQ : ψ⁻¹ = NumberField.StandardAddChar.psiQ)
    (μ : (AdeleRing (𝓞 K) K)ˣ →* ℂˣ) (F : CubicInductionForm K pins ψ μ)
    (hF1 : ∀ v, ¬ IsRamifiedIn K v → LanglandsTunnell.TateLocal.addCharLevel (psiLoc ψ v) = 0 → F.whittakerLoc v 1 = 1)
    (hlev : ∀ v : HeightOneSpectrum (𝓞 ℚ), LanglandsTunnell.TateLocal.addCharLevel (psiLoc ψ v) = 0)
    (hBad : ∀ T : Finset (HeightOneSpectrum (𝓞 ℚ)),
      (∀ v ∈ T, IsBadPlace K μ v → ∃ Uv : Subgroup (LocalGL3 v), IsOpen (Uv : Set (LocalGL3 v)) ∧
        ∀ k ∈ Uv, ∀ g : LocalGL3 v, F.whittakerLoc v (g * k) = F.whittakerLoc v g) ∧
      (∀ v ∈ T, IsBadPlace K μ v → ∀ W ∈ gl3CyclicSubspace (F.whittakerLoc v), W ≠ 0 →
        F.whittakerLoc v ∈ gl3CyclicSubspace W))
    (S' : Finset (HeightOneSpectrum (𝓞 ℚ))) (hgood : ∀ p : HeightOneSpectrum (𝓞 ℚ), p ∉ S' → ¬ IsBadPlace K μ p)
    (SQ : Finset (HeightOneSpectrum (𝓞 ℚ))) :
    (∀ v : HeightOneSpectrum (𝓞 ℚ), IsLocallyConstant (F.whittakerLoc v)) ∧
    (∀ Y : AdelicGL2 (𝓞 ℚ) ℚ, (Function.mulSupport fun v : HeightOneSpectrum (𝓞 ℚ) =>
      if v ∈ SQ then (1 : ℂ) else dualWhittakerFn3 (F.whittakerLoc v) (iotaGL (localAt ℚ v Y))).Finite) ∧
    (Continuous fun g : finiteAdelicGL2Subgroup ℚ => ∏ᶠ v : HeightOneSpectrum (𝓞 ℚ),
      if v ∈ SQ then (1 : ℂ) else dualWhittakerFn3 (F.whittakerLoc v) (iotaGL (localAt ℚ v (g : AdelicGL2 (𝓞 ℚ) ℚ)))) ∧
    (∀ (t : AdeleRing (𝓞 ℚ) ℚ) (Y : AdelicGL2 (𝓞 ℚ) ℚ), ∃ θ : ℂ, ‖θ‖ = 1 ∧
      (∏ᶠ v : HeightOneSpectrum (𝓞 ℚ), if v ∈ SQ then (1 : ℂ) else
          dualWhittakerFn3 (F.whittakerLoc v) (iotaGL (localAt ℚ v (unipotentGL2 t * Y)))) =
        θ * ∏ᶠ v : HeightOneSpectrum (𝓞 ℚ), if v ∈ SQ then (1 : ℂ) else
          dualWhittakerFn3 (F.whittakerLoc v) (iotaGL (localAt ℚ v Y))) := by
  refine ⟨isLocallyConstant_whittakerLoc F hBad, fun Y => finite_mulSupport_eFam (F := F) (SQ := SQ) hF1 hlev hgood Y, ?_,
    fun t Y => Efun_unipotentGL2_mul (F := F) (SQ := SQ) hψQ hF1 hlev hgood t Y⟩
  exact continuous_Efun_coe (F := F) (SQ := SQ) hBad hgood

end
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_finite_mulSupport_and_continuous_and_exists_phase_finprod_dualWhittakerFn3_away.KcRsCellEuler"
