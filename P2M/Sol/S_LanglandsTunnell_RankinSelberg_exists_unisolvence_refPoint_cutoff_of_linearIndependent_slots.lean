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
import P2M.Sol.S_exists_det_of_apply_ne_zero_of_linearIndependent
import Lean
import P2M.Util
namespace P2MW.S_LanglandsTunnell_RankinSelberg_exists_unisolvence_refPoint_cutoff_of_linearIndependent_slots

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

namespace KcRsCellChoice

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

end MatrixFurniture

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

theorem localAt_placeEmbed (x : GL (Fin 2) (p.adicCompletion ℚ)) : localAt ℚ p (placeEmbed ℚ p x) = x := by
  show finComponent (𝓞 ℚ) ℚ p (glFin (𝓞 ℚ) ℚ (finEmbed (𝓞 ℚ) ℚ (localEmbed (𝓞 ℚ) ℚ p x))) = x
  rw [glFin_finEmbed, finComponent_localEmbed_self]

@[scoped simp] theorem projAt_embAt (x : GL (Fin 2) (p.adicCompletion ℚ)) : projAt p (embAt p x) = x :=
  localAt_placeEmbed p x

end AdelicGL2

section MultiPlace

variable (SQ : Finset (HeightOneSpectrum (𝓞 ℚ)))

abbrev LocProd : Type := ∀ p : ↥SQ, GL (Fin 2) ((p : HeightOneSpectrum (𝓞 ℚ)).adicCompletion ℚ)

def projS : ↥(finiteAdelicGL2Subgroup ℚ) →* LocProd SQ :=
  MonoidHom.pi fun p : ↥SQ => projAt (p : HeightOneSpectrum (𝓞 ℚ))

@[scoped simp] theorem projS_apply (g : finiteAdelicGL2Subgroup ℚ) (p : ↥SQ) :
    projS SQ g p = localAt ℚ (p : HeightOneSpectrum (𝓞 ℚ)) (g : AdelicGL2 (𝓞 ℚ) ℚ) := rfl

end MultiPlace

section LocallyConstant

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] {Y : Type*}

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

theorem continuous_transposeInvN2 : Continuous (transposeInvN (Fin 2) : GL (Fin 2) F → GL (Fin 2) F) := by
  refine Units.continuous_iff.2 ⟨?_, ?_⟩
  · exact (Units.continuous_coe_inv.matrix_transpose :
      Continuous fun g : GL (Fin 2) F => (((g⁻¹ : GL (Fin 2) F)) : Matrix (Fin 2) (Fin 2) F)ᵀ)
  · exact (Units.continuous_val.matrix_transpose :
      Continuous fun g : GL (Fin 2) F => ((g : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F)ᵀ)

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

end BadPlaces

section GL2Side

variable (SQ : Finset (HeightOneSpectrum (𝓞 ℚ))) (m : ℕ)
  (w : ∀ p : ↥SQ, Fin m → GL (Fin 2) ((p : HeightOneSpectrum (𝓞 ℚ)).adicCompletion ℚ) → ℂ)
  (Wrem : Fin m → AdelicGL2 (𝓞 ℚ) ℚ → ℂ)
  (par : InfinitePlace ℚ → ZMod 2)
  (Wf Wfd : (InfinitePlace ℚ → ZMod 2) → finiteAdelicGL2Subgroup ℚ → ℂ)
  (w₀ : GL (Fin 2) ℚ)

def w₀At (p : HeightOneSpectrum (𝓞 ℚ)) : GL (Fin 2) (p.adicCompletion ℚ) := localAt ℚ p (globalPoints (𝓞 ℚ) ℚ w₀)

def slotMat (y : LocProd SQ) (β : Fin m) : ℂ := ∏ p : ↥SQ, w p β (w₀At w₀ (p : HeightOneSpectrum (𝓞 ℚ)) * transposeInvN (Fin 2) (y p))

variable {SQ m w Wrem par Wf Wfd w₀}

end GL2Side

section Choices

variable {SQ : Finset (HeightOneSpectrum (𝓞 ℚ))} {m : ℕ}
  {w : ∀ p : ↥SQ, Fin m → GL (Fin 2) ((p : HeightOneSpectrum (𝓞 ℚ)).adicCompletion ℚ) → ℂ}
  {w₀ : GL (Fin 2) ℚ}

def transposeInvN2Hom {A : Type*} [CommRing A] : GL (Fin 2) A →* GL (Fin 2) A where
  toFun := transposeInvN (Fin 2)
  map_one' := Units.ext (by rw [coe_transposeInvN, inv_one, Units.val_one, Matrix.transpose_one])
  map_mul' := transposeInvN_mul (Fin 2)

@[scoped simp] theorem transposeInvN2Hom_apply {A : Type*} [CommRing A] (g : GL (Fin 2) A) : transposeInvN2Hom g = transposeInvN (Fin 2) g := rfl

theorem exists_unisolvence
    (hind : LinearIndependent ℂ (fun α : Fin m => fun y : LocProd SQ => ∏ p : ↥SQ, w p α (y p))) :
    ∃ yy : Fin m → LocProd SQ, (Matrix.of fun i j : Fin m => slotMat SQ m w w₀ (yy i) j).det ≠ 0 := by
  classical
  let φ : LocProd SQ → LocProd SQ := fun y p => w₀At w₀ (p : HeightOneSpectrum (𝓞 ℚ)) * transposeInvN (Fin 2) (y p)
  have hφ : Function.Surjective φ := by
    intro z
    refine ⟨fun p => transposeInvN (Fin 2) ((w₀At w₀ (p : HeightOneSpectrum (𝓞 ℚ)))⁻¹ * z p), funext fun p => ?_⟩
    simp only [φ, transposeInvN_transposeInvN, mul_inv_cancel_left]
  have hli : LinearIndependent ℂ (fun β : Fin m => fun y : LocProd SQ => slotMat SQ m w w₀ y β) := by
    have := hind.map' (LinearMap.funLeft ℂ ℂ φ) (LinearMap.ker_eq_bot.2 (LinearMap.funLeft_injective_of_surjective ℂ ℂ φ hφ))
    convert this using 1
    all_goals try rfl
  obtain ⟨yy, hyy⟩ := exists_det_of_apply_ne_zero_of_linearIndependent (fun β : Fin m => fun y : LocProd SQ => slotMat SQ m w w₀ y β) hli
  exact ⟨yy, hyy⟩

variable {K : Type} [Field K] [NumberField K] [Algebra (𝓞 ℚ) (𝓞 K)] [Algebra.IsIntegral (𝓞 ℚ) (𝓞 K)]
  {pins : CarrierPins ℚ} {ψ : AddChar (AdeleRing (𝓞 ℚ) ℚ) ℂ} {μ : (AdeleRing (𝓞 K) K)ˣ →* ℂˣ}
  (F : CubicInductionForm K pins ψ μ)

theorem exists_refPoint (Wb : ∀ p : ↥SQ, LocalGL3 p.1 → ℂ)
    (_hWbmem : ∀ p : ↥SQ, Wb p ∈ gl3CyclicSubspace (F.whittakerLoc p.1))
    (_hWbone : ∀ p : ↥SQ, Wb p (iotaGL 1) = 1) :
    ∃ k₀ : ∀ p : ↥SQ, LocalGL3 (p : HeightOneSpectrum (𝓞 ℚ)), ∀ p : ↥SQ, F.whittakerLoc (p : HeightOneSpectrum (𝓞 ℚ)) (longWeyl3 * k₀ p) ≠ 0 := by
  have hne : ∀ p : ↥SQ, F.whittakerLoc (p : HeightOneSpectrum (𝓞 ℚ)) ≠ 0 := by
    intro p h0
    have hbot : gl3CyclicSubspace (F.whittakerLoc (p : HeightOneSpectrum (𝓞 ℚ))) = ⊥ := by rw [h0]; exact gl3CyclicSubspace_zero
    have hWb : Wb p = 0 := (Submodule.mem_bot ℂ).1 (hbot ▸ _hWbmem p)
    have := _hWbone p
    rw [hWb, Pi.zero_apply] at this
    exact zero_ne_one this
  have hex : ∀ p : ↥SQ, ∃ z : LocalGL3 (p : HeightOneSpectrum (𝓞 ℚ)), F.whittakerLoc (p : HeightOneSpectrum (𝓞 ℚ)) z ≠ 0 :=
    fun p => Function.ne_iff.1 (hne p)
  choose z hz using hex
  refine ⟨fun p => longWeyl3⁻¹ * z p, fun p => ?_⟩
  rw [mul_inv_cancel_left]; exact hz p

theorem exists_cutoff
    (hBad : ∀ T : Finset (HeightOneSpectrum (𝓞 ℚ)),
      (∀ v ∈ T, IsBadPlace K μ v → ∃ Uv : Subgroup (LocalGL3 v), IsOpen (Uv : Set (LocalGL3 v)) ∧
        ∀ k ∈ Uv, ∀ g : LocalGL3 v, F.whittakerLoc v (g * k) = F.whittakerLoc v g) ∧
      (∀ v ∈ T, IsBadPlace K μ v → ∀ W ∈ gl3CyclicSubspace (F.whittakerLoc v), W ≠ 0 →
        F.whittakerLoc v ∈ gl3CyclicSubspace W))
    (_hwsm : ∀ (p : ↥SQ) (α : Fin m), ∃ U : Subgroup (GL (Fin 2) ((p : HeightOneSpectrum (𝓞 ℚ)).adicCompletion ℚ)),
      IsOpen (U : Set (GL (Fin 2) ((p : HeightOneSpectrum (𝓞 ℚ)).adicCompletion ℚ))) ∧
      ∀ k ∈ U, ∀ g : GL (Fin 2) ((p : HeightOneSpectrum (𝓞 ℚ)).adicCompletion ℚ), w p α (g * k) = w p α g)
    (yy : Fin m → LocProd SQ) (k₀ : ∀ p : ↥SQ, LocalGL3 (p : HeightOneSpectrum (𝓞 ℚ))) :
    ∃ U : ∀ p : ↥SQ, Subgroup (GL (Fin 2) ((p : HeightOneSpectrum (𝓞 ℚ)).adicCompletion ℚ)),
      (∀ p : ↥SQ, IsOpen (U p : Set (GL (Fin 2) ((p : HeightOneSpectrum (𝓞 ℚ)).adicCompletion ℚ)))) ∧
      (∀ (p : ↥SQ), ∀ u ∈ U p, ∀ (β : Fin m) (i : Fin m),
        w p β (w₀At w₀ (p : HeightOneSpectrum (𝓞 ℚ)) * transposeInvN (Fin 2) (u * yy i p)) =
          w p β (w₀At w₀ (p : HeightOneSpectrum (𝓞 ℚ)) * transposeInvN (Fin 2) (yy i p))) ∧
      (∀ (p : ↥SQ), ∀ u ∈ U p,
        F.whittakerLoc (p : HeightOneSpectrum (𝓞 ℚ)) (longWeyl3 * transposeInv3 (iotaGL u) * k₀ p) =
          F.whittakerLoc (p : HeightOneSpectrum (𝓞 ℚ)) (longWeyl3 * k₀ p)) := by
  have hwsm' := _hwsm
  choose Uw hUwo hUw using hwsm'
  choose Uv hUvo hUv using exists_open_stabiliser F hBad

  let cj : ∀ p : ↥SQ, Fin m → GL (Fin 2) ((p : HeightOneSpectrum (𝓞 ℚ)).adicCompletion ℚ) →* GL (Fin 2) ((p : HeightOneSpectrum (𝓞 ℚ)).adicCompletion ℚ) :=
    fun p i => (MulAut.conj (transposeInvN (Fin 2) (yy i p))⁻¹).toMonoidHom.comp transposeInvN2Hom
  let c3 : ∀ p : ↥SQ, GL (Fin 2) ((p : HeightOneSpectrum (𝓞 ℚ)).adicCompletion ℚ) →* LocalGL3 (p : HeightOneSpectrum (𝓞 ℚ)) :=
    fun p => (MulAut.conj (k₀ p)⁻¹).toMonoidHom.comp (transposeInv3Hom.comp iotaGL)
  have hcj : ∀ p i, Continuous (cj p i) := fun p i =>
    (continuous_const.mul continuous_id).mul continuous_const |>.comp continuous_transposeInvN2
  have hc3 : ∀ p, Continuous (c3 p) := fun p =>
    ((continuous_const.mul continuous_id).mul continuous_const).comp (continuous_transposeInv3.comp continuous_iotaGL)
  refine ⟨fun p => (⨅ β : Fin m, ⨅ i : Fin m, (Uw p β).comap (cj p i)) ⊓ (Uv (p : HeightOneSpectrum (𝓞 ℚ))).comap (c3 p), ?_, ?_, ?_⟩
  · intro p
    rw [Subgroup.coe_inf, Subgroup.coe_iInf]
    refine (isOpen_iInter_of_finite fun β => ?_).inter ((hUvo _).preimage (hc3 p))
    rw [Subgroup.coe_iInf]
    exact isOpen_iInter_of_finite fun i => (hUwo p β).preimage (hcj p i)
  · intro p u hu β i
    have hu' : cj p i u ∈ Uw p β := by
      have := (Subgroup.mem_inf.1 hu).1
      rw [Subgroup.mem_iInf] at this
      have := this β
      rw [Subgroup.mem_iInf] at this
      exact this i
    have heq : w₀At w₀ (p : HeightOneSpectrum (𝓞 ℚ)) * transposeInvN (Fin 2) (u * yy i p) =
        (w₀At w₀ (p : HeightOneSpectrum (𝓞 ℚ)) * transposeInvN (Fin 2) (yy i p)) * cj p i u := by
      simp only [cj, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, MulAut.conj_apply, transposeInvN2Hom_apply, inv_inv,
        transposeInvN_mul]
      group
    rw [heq, hUw p β _ hu']
  · intro p u hu
    have hu' : c3 p u ∈ Uv (p : HeightOneSpectrum (𝓞 ℚ)) := (Subgroup.mem_inf.1 hu).2
    have heq : longWeyl3 * transposeInv3 (iotaGL u) * k₀ p = (longWeyl3 * k₀ p) * c3 p u := by
      simp only [c3, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, MulAut.conj_apply, transposeInv3Hom_apply, inv_inv]
      group
    rw [heq, hUv _ _ hu']

end Choices

end KcRsCellChoice
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_exists_unisolvence_refPoint_cutoff_of_linearIndependent_slots.KcRsCellChoice"

open KcRsCellChoice in
open LanglandsTunnell.TateLocal UnramifiedWhittaker in
theorem solution
    (K : Type) [Field K] [NumberField K]
    [Algebra (𝓞 ℚ) (𝓞 K)] [Algebra.IsIntegral (𝓞 ℚ) (𝓞 K)]
    (pins : CarrierPins ℚ) (ψ : AddChar (AdeleRing (𝓞 ℚ) ℚ) ℂ)
    (μ : (AdeleRing (𝓞 K) K)ˣ →* ℂˣ) (F : CubicInductionForm K pins ψ μ)
    (hBad : ∀ T : Finset (HeightOneSpectrum (𝓞 ℚ)),
      (∀ v ∈ T, IsBadPlace K μ v → ∃ Uv : Subgroup (LocalGL3 v), IsOpen (Uv : Set (LocalGL3 v)) ∧
        ∀ k ∈ Uv, ∀ g : LocalGL3 v, F.whittakerLoc v (g * k) = F.whittakerLoc v g) ∧
      (∀ v ∈ T, IsBadPlace K μ v → ∀ W ∈ gl3CyclicSubspace (F.whittakerLoc v), W ≠ 0 →
        F.whittakerLoc v ∈ gl3CyclicSubspace W))
    (SQ : Finset (HeightOneSpectrum (𝓞 ℚ)))
    (m : ℕ) (w : ∀ p : ↥SQ, Fin m → GL (Fin 2) ((p : HeightOneSpectrum (𝓞 ℚ)).adicCompletion ℚ) → ℂ)
    (_hwsm : ∀ (p : ↥SQ) (α : Fin m), ∃ U : Subgroup (GL (Fin 2) ((p : HeightOneSpectrum (𝓞 ℚ)).adicCompletion ℚ)), IsOpen (U : Set (GL (Fin 2) ((p : HeightOneSpectrum (𝓞 ℚ)).adicCompletion ℚ))) ∧
      ∀ k ∈ U, ∀ g : GL (Fin 2) ((p : HeightOneSpectrum (𝓞 ℚ)).adicCompletion ℚ), w p α (g * k) = w p α g)
    (w₀ : GL (Fin 2) ℚ)
    (_hind : LinearIndependent ℂ (fun α : Fin m => fun y : (∀ p : ↥SQ, GL (Fin 2) ((p : HeightOneSpectrum (𝓞 ℚ)).adicCompletion ℚ)) => ∏ p : ↥SQ, w p α (y p)))
    (Wb : ∀ p : ↥SQ, LocalGL3 p.1 → ℂ)
    (_hWbmem : ∀ p : ↥SQ, Wb p ∈ gl3CyclicSubspace (F.whittakerLoc p.1))
    (_hWbone : ∀ p : ↥SQ, Wb p (iotaGL 1) = 1) :
    ∃ (yy : Fin m → ∀ p : ↥SQ, GL (Fin 2) ((p : HeightOneSpectrum (𝓞 ℚ)).adicCompletion ℚ)) (k₀ : ∀ p : ↥SQ, LocalGL3 (p : HeightOneSpectrum (𝓞 ℚ)))
      (U : ∀ p : ↥SQ, Subgroup (GL (Fin 2) ((p : HeightOneSpectrum (𝓞 ℚ)).adicCompletion ℚ))),
      (∀ p : ↥SQ, IsOpen (U p : Set (GL (Fin 2) ((p : HeightOneSpectrum (𝓞 ℚ)).adicCompletion ℚ)))) ∧
      (∀ p : ↥SQ, F.whittakerLoc (p : HeightOneSpectrum (𝓞 ℚ)) (longWeyl3 * k₀ p) ≠ 0) ∧
      ((Matrix.of fun i j : Fin m => ∏ p : ↥SQ,
        w p j (localAt ℚ (p : HeightOneSpectrum (𝓞 ℚ)) (globalPoints (𝓞 ℚ) ℚ w₀) * transposeInvN (Fin 2) (yy i p))).det ≠ 0) ∧
      (∀ (p : ↥SQ), ∀ u ∈ U p, ∀ (β : Fin m) (i : Fin m),
        w p β (localAt ℚ (p : HeightOneSpectrum (𝓞 ℚ)) (globalPoints (𝓞 ℚ) ℚ w₀) * transposeInvN (Fin 2) (u * yy i p)) =
          w p β (localAt ℚ (p : HeightOneSpectrum (𝓞 ℚ)) (globalPoints (𝓞 ℚ) ℚ w₀) * transposeInvN (Fin 2) (yy i p))) ∧
      (∀ (p : ↥SQ), ∀ u ∈ U p,
        F.whittakerLoc (p : HeightOneSpectrum (𝓞 ℚ)) (longWeyl3 * transposeInv3 (iotaGL u) * k₀ p) =
          F.whittakerLoc (p : HeightOneSpectrum (𝓞 ℚ)) (longWeyl3 * k₀ p)) := by
  obtain ⟨yy, hM⟩ := exists_unisolvence (w₀ := w₀) _hind
  obtain ⟨k₀, hc₀⟩ := exists_refPoint F Wb _hWbmem _hWbone
  obtain ⟨U, hUo, hU1, hU2⟩ := exists_cutoff (w₀ := w₀) F hBad _hwsm yy k₀
  exact ⟨yy, k₀, U, hUo, hc₀, hM, hU1, hU2⟩

end
p2m_reactivate "P2MW.S_LanglandsTunnell_RankinSelberg_exists_unisolvence_refPoint_cutoff_of_linearIndependent_slots.KcRsCellChoice"
