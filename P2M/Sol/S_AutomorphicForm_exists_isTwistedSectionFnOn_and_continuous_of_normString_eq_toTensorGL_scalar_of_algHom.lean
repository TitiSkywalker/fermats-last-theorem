module
public import Definitions.Def_AutomorphicForm_SplitFibreIntegral
public import Definitions.Def_AutomorphicForm_UnitFactorizableOfType
public import Theorems.Thm_AutomorphicForm_SplitPlace_continuous_coords_and_coords_sigmaGL_and_coords_normString_and_exists_pos_map_coords_eq_smul_pi
public import Mathlib.Topology.UrysohnsLemma
public import P2M.Sol.S_Matrix_GeneralLinearGroup_isMulRightInvariant_and_isInvInvariant_of_isHaarMeasure_fin_two
public import Mathlib.MeasureTheory.Group.Integral
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_exists_isTwistedSectionFnOn_and_continuous_of_normString_eq_toTensorGL_scalar_of_algHom

set_option autoImplicit false

open MeasureTheory AutomorphicForm
open scoped TensorProduct TensorProduct.RightActions NNReal ENNReal

namespace CentralTorus

variable {G : Type} [Group G] {n : ℕ}

def P (δ : Fin (n + 1) → G) (j : Fin (n + 1)) : G := ((List.ofFn δ).take j.val).prod

theorem P_zero (δ : Fin (n + 1) → G) : P δ 0 = 1 := by simp [P]

theorem val_add_one_of_lt (j : Fin (n + 1)) (hj : j.val < n) : (j + 1 : Fin (n + 1)).val = j.val + 1 := by
  rw [Fin.val_add_one]
  split_ifs with h
  · exact absurd hj (by rw [h, Fin.val_last]; exact lt_irrefl n)
  · rfl

theorem P_succ (δ : Fin (n + 1) → G) (j : Fin (n + 1)) (hj : j.val < n) :
    P δ (j + 1) = P δ j * δ j := by
  simp only [P, val_add_one_of_lt j hj]
  rw [List.prod_take_succ _ _ (by simp [j.isLt]), List.getElem_ofFn]

theorem P_last_mul (δ : Fin (n + 1) → G) : P δ (Fin.last n) * δ (Fin.last n) = (List.ofFn δ).prod := by
  simp only [P, Fin.val_last]
  have h : δ (Fin.last n) = (List.ofFn δ)[n]'(by simp) := by
    rw [List.getElem_ofFn]; rfl
  rw [h, ← List.prod_take_succ, List.take_of_length_le (by simp)]

def tOf (δ : Fin (n + 1) → G) (s : G) : Fin (n + 1) → G := fun j => (P δ j)⁻¹ * s * P δ j

theorem tOf_apply (δ : Fin (n + 1) → G) (s : G) (j : Fin (n + 1)) : tOf δ s j = (P δ j)⁻¹ * s * P δ j := rfl

theorem tOf_zero (δ : Fin (n + 1) → G) (s : G) : tOf δ s 0 = s := by simp [tOf, P_zero]

theorem last_add_one : (Fin.last n : Fin (n + 1)) + 1 = 0 := by
  apply Fin.ext; rw [Fin.val_add_one]; simp

theorem eq_last_of_not_lt (j : Fin (n + 1)) (hj : ¬ j.val < n) : j = Fin.last n := by
  apply Fin.ext; rw [Fin.val_last]; omega

theorem tOf_shift (δ : Fin (n + 1) → G) (s : G) (hs : s * (List.ofFn δ).prod = (List.ofFn δ).prod * s)
    (j : Fin (n + 1)) : (tOf δ s j)⁻¹ * δ j * tOf δ s (j + 1) = δ j := by
  by_cases hj : j.val < n
  · rw [tOf_apply, tOf_apply, P_succ δ j hj]; group
  · obtain rfl := eq_last_of_not_lt j hj
    rw [last_add_one, tOf_zero, tOf_apply]
    have hN := P_last_mul δ

    have key : s⁻¹ * (P δ (Fin.last n) * δ (Fin.last n)) * s = P δ (Fin.last n) * δ (Fin.last n) := by
      rw [hN, mul_assoc, ← hs, ← mul_assoc, inv_mul_cancel, one_mul]
    calc ((P δ (Fin.last n))⁻¹ * s * P δ (Fin.last n))⁻¹ * δ (Fin.last n) * s
        = (P δ (Fin.last n))⁻¹ * (s⁻¹ * (P δ (Fin.last n) * δ (Fin.last n)) * s) := by group
      _ = δ (Fin.last n) := by rw [key, ← mul_assoc, inv_mul_cancel, one_mul]

theorem eq_tOf_of_shift (δ : Fin (n + 1) → G) (t : Fin (n + 1) → G)
    (ht : ∀ j, (t j)⁻¹ * δ j * t (j + 1) = δ j) : t = tOf δ (t 0) := by
  funext j
  induction j using Fin.induction with
  | zero => rw [tOf_zero]
  | succ i ih =>
    have hi : (Fin.castSucc i).val < n := by simp
    have hsucc : Fin.castSucc i + 1 = i.succ := by
      apply Fin.ext; rw [val_add_one_of_lt _ hi]; simp
    have hrel := ht (Fin.castSucc i)
    rw [hsucc] at hrel
    have hstep : t i.succ = (δ (Fin.castSucc i))⁻¹ * t (Fin.castSucc i) * δ (Fin.castSucc i) := by
      calc t i.succ = (δ (Fin.castSucc i))⁻¹ * t (Fin.castSucc i) * ((t (Fin.castSucc i))⁻¹ * δ (Fin.castSucc i) * t i.succ) := by group
        _ = (δ (Fin.castSucc i))⁻¹ * t (Fin.castSucc i) * δ (Fin.castSucc i) := by rw [hrel]
    rw [hstep, ih, tOf_apply, tOf_apply, ← hsucc, P_succ δ _ hi]
    group

theorem zero_comm_prod_of_shift (δ : Fin (n + 1) → G) (t : Fin (n + 1) → G)
    (ht : ∀ j, (t j)⁻¹ * δ j * t (j + 1) = δ j) : t 0 * (List.ofFn δ).prod = (List.ofFn δ).prod * t 0 := by
  have heq := eq_tOf_of_shift δ t ht
  have hl := ht (Fin.last n)
  rw [last_add_one] at hl
  have htl : t (Fin.last n) = (P δ (Fin.last n))⁻¹ * t 0 * P δ (Fin.last n) := by
    conv_lhs => rw [heq]
    rw [tOf_apply]
  rw [htl] at hl
  rw [← P_last_mul]

  calc t 0 * (P δ (Fin.last n) * δ (Fin.last n))
      = (P δ (Fin.last n)) * (((P δ (Fin.last n))⁻¹ * t 0 * P δ (Fin.last n)) * δ (Fin.last n)) := by group
    _ = (P δ (Fin.last n)) * (((P δ (Fin.last n))⁻¹ * t 0 * P δ (Fin.last n)) * (((P δ (Fin.last n))⁻¹ * t 0 * P δ (Fin.last n))⁻¹ * δ (Fin.last n) * t 0)) := by rw [hl]
    _ = (P δ (Fin.last n) * δ (Fin.last n)) * t 0 := by group

theorem inv_mul_P_mul_eq_P_twc (δ ξ : Fin (n + 1) → G) (j : Fin (n + 1)) :
    (ξ 0)⁻¹ * P δ j * ξ j = P (fun k => (ξ k)⁻¹ * δ k * ξ (k + 1)) j := by
  induction j using Fin.induction with
  | zero => rw [P_zero, P_zero, mul_one, inv_mul_cancel]
  | succ i ih =>
    have hi : (Fin.castSucc i).val < n := by simp
    have hsucc : Fin.castSucc i + 1 = i.succ := by
      apply Fin.ext; rw [val_add_one_of_lt _ hi]; simp
    rw [← hsucc, P_succ δ _ hi, P_succ _ _ hi, ← ih, hsucc]
    group

end CentralTorus

namespace SplitCentralAux

variable (A : Type) [CommRing A] [TopologicalSpace A] [IsTopologicalRing A] [T2Space A]
  [LocallyCompactSpace A] [SecondCountableTopology A]

theorem secondCountableTopology_gl : SecondCountableTopology (GL (Fin 2) A) := by
  haveI : SecondCountableTopology (Matrix (Fin 2) (Fin 2) A) :=
    inferInstanceAs (SecondCountableTopology (Fin 2 → Fin 2 → A))
  haveI : SecondCountableTopology (Matrix (Fin 2) (Fin 2) A)ᵐᵒᵖ :=
    MulOpposite.opHomeomorph.symm.isInducing.secondCountableTopology
  exact Units.isInducing_embedProduct.secondCountableTopology

theorem locallyCompactSpace_gl : LocallyCompactSpace (GL (Fin 2) A) := by
  haveI : T2Space (Matrix (Fin 2) (Fin 2) A) := inferInstanceAs (T2Space (Fin 2 → Fin 2 → A))
  haveI : LocallyCompactSpace (Matrix (Fin 2) (Fin 2) A) :=
    inferInstanceAs (LocallyCompactSpace (Fin 2 → Fin 2 → A))
  exact Units.isClosedEmbedding_embedProduct.locallyCompactSpace

end SplitCentralAux

namespace SplitLiftAux

end SplitLiftAux

namespace SplitLiftAux

section Helpers
variable (K L : Type) [Field K] [Field L] [Algebra K L] [FiniteDimensional K L]
  (A : Type) [CommRing A] [Algebra K A] [TopologicalSpace A] [IsTopologicalRing A]

omit [FiniteDimensional K L] [TopologicalSpace A] [IsTopologicalRing A] in
theorem mem_twistedCentralizer_iff_shift (σ : L ≃ₐ[K] L) {n : ℕ} (Θ : GL (Fin 2) (L ⊗[K] A) ≃* (Fin (n + 1) → GL (Fin 2) A))
    (hΘσ : ∀ x δ : GL (Fin 2) (L ⊗[K] A),
      Θ (x⁻¹ * δ * sigmaGL K L A σ x) = fun j => (Θ x j)⁻¹ * Θ δ j * Θ x (j + 1))
    (δ s : GL (Fin 2) (L ⊗[K] A)) :
    s ∈ twistedCentralizer K L A σ δ ↔ ∀ j, (Θ s j)⁻¹ * Θ δ j * Θ s (j + 1) = Θ δ j := by
  rw [twistedCentralizer, mem_sigmaCentralizer_iff_inv, ← Θ.injective.eq_iff, hΘσ, funext_iff]
end Helpers

end SplitLiftAux

namespace SplitLiftAux

end SplitLiftAux

namespace TwistedSectionAux
open AutomorphicForm CentralTorus

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] {n : ℕ}

theorem continuous_P (j : Fin (n + 1)) : Continuous fun c : Fin (n + 1) → G => P c j := by
  induction j using Fin.induction with
  | zero => simp only [P_zero]; exact continuous_const
  | succ i ih =>
    have hi : (Fin.castSucc i).val < n := by simp
    have hsucc : Fin.castSucc i + 1 = i.succ := by
      apply Fin.ext; rw [val_add_one_of_lt _ hi]; simp
    have : (fun c : Fin (n + 1) → G => P c i.succ) = fun c => P c (Fin.castSucc i) * c (Fin.castSucc i) := by
      funext c; rw [← hsucc, P_succ c _ hi]
    rw [this]; exact ih.mul (continuous_apply _)

theorem continuous_Pvec : Continuous fun c : Fin (n + 1) → G => fun j => P c j :=
  continuous_pi fun j => continuous_P j

theorem continuous_tOf (δ : Fin (n + 1) → G) : Continuous fun s : G => tOf δ s :=
  continuous_pi fun j => (continuous_const.mul continuous_id).mul continuous_const

end TwistedSectionAux

section M4Generic
open AutomorphicForm CentralTorus TwistedSectionAux

theorem secondCountableTopology_tensor' (K L : Type) [Field K] [Field L] [Algebra K L] [FiniteDimensional K L]
    (A : Type) [CommRing A] [Algebra K A] [TopologicalSpace A] [IsTopologicalRing A] [SecondCountableTopology A] :
    SecondCountableTopology (L ⊗[K] A) := by
  obtain ⟨n, f, hf⟩ := Module.Finite.exists_fin' A (L ⊗[K] A)
  have hq : IsOpenQuotientMap f := IsModuleTopology.isOpenQuotientMap_of_surjective hf
  exact hq.isQuotientMap.secondCountableTopology hq.isOpenMap

end M4Generic

section TSCentSplit
open AutomorphicForm CentralTorus TwistedSectionAux

theorem exists_continuous_section_scalar
    (A : Type) [CommRing A] [TopologicalSpace A] [IsTopologicalRing A] [T2Space A]
    [LocallyCompactSpace A] [SecondCountableTopology A]
    (μA : @Measure (GL (Fin 2) A) (glBorelOf A))
    (hμA : @Measure.IsHaarMeasure (GL (Fin 2) A) _ _ (glBorelOf A) μA)
    (hμAr : @Measure.IsMulRightInvariant (GL (Fin 2) A) (glBorelOf A) _ μA)
    (z : Aˣ)
    (τ : @Measure (Subgroup.centralizer ({Matrix.GeneralLinearGroup.scalar (Fin 2) z} : Set (GL (Fin 2) A)))
      (centralizerBorel A (Matrix.GeneralLinearGroup.scalar (Fin 2) z)))
    (c₀ : ℝ≥0) (hc₀ : c₀ ≠ 0)
    (hτ : @Measure.map _ _ (centralizerBorel A (Matrix.GeneralLinearGroup.scalar (Fin 2) z)) (glBorelOf A)
      Subtype.val τ = c₀ • μA) :
    letI : MeasurableSpace (GL (Fin 2) A) := glBorelOf A
    ∃ w : GL (Fin 2) A → ℝ, (∀ x, 0 ≤ w x) ∧ Continuous w ∧ HasCompactSupport w ∧
      ∀ x : GL (Fin 2) A, ∫ t : Subgroup.centralizer ({Matrix.GeneralLinearGroup.scalar (Fin 2) z} : Set (GL (Fin 2) A)),
        w ((t : GL (Fin 2) A) * x) ∂τ = 1 := by
  letI : MeasurableSpace (GL (Fin 2) A) := glBorelOf A
  letI : MeasurableSpace (Subgroup.centralizer ({Matrix.GeneralLinearGroup.scalar (Fin 2) z} : Set (GL (Fin 2) A))) :=
    centralizerBorel A (Matrix.GeneralLinearGroup.scalar (Fin 2) z)
  haveI : BorelSpace (GL (Fin 2) A) := borelSpace_glBorelOf A
  haveI : BorelSpace (Subgroup.centralizer ({Matrix.GeneralLinearGroup.scalar (Fin 2) z} : Set (GL (Fin 2) A))) := ⟨rfl⟩
  haveI := SplitCentralAux.locallyCompactSpace_gl A
  haveI := SplitCentralAux.secondCountableTopology_gl A
  haveI : μA.IsHaarMeasure := hμA
  haveI : μA.IsMulRightInvariant := hμAr

  obtain ⟨ψ, hψ1, -, hψcs, hψ01⟩ := exists_continuous_one_zero_of_isCompact (isCompact_singleton : IsCompact ({1} : Set (GL (Fin 2) A)))
    isClosed_empty (Set.disjoint_empty _)
  have hψ0 : ∀ x, 0 ≤ ψ x := fun x => (hψ01 x).1
  have hψpos : 0 < ∫ x, ψ x ∂μA :=
    ψ.continuous.integral_pos_of_hasCompactSupport_nonneg_nonzero hψcs hψ0 (by rw [hψ1 (Set.mem_singleton 1)]; exact one_ne_zero)
  set m : ℝ := ∫ x, ψ x ∂μA with hm
  have hc₀pos : 0 < (c₀ : ℝ) := by exact_mod_cast pos_iff_ne_zero.mpr hc₀
  set a : ℝ := ((c₀ : ℝ) * m)⁻¹ with ha
  have hapos : 0 < a := by rw [ha]; positivity
  refine ⟨fun x => a * ψ x, fun x => mul_nonneg hapos.le (hψ0 x), continuous_const.mul ψ.continuous, hψcs.mul_left, fun x => ?_⟩
  have hval : Measurable (Subtype.val : Subgroup.centralizer ({Matrix.GeneralLinearGroup.scalar (Fin 2) z} : Set (GL (Fin 2) A)) → GL (Fin 2) A) :=
    continuous_subtype_val.measurable
  have h1 : ∫ t : Subgroup.centralizer ({Matrix.GeneralLinearGroup.scalar (Fin 2) z} : Set (GL (Fin 2) A)), a * ψ ((t : GL (Fin 2) A) * x) ∂τ
      = ∫ g, a * ψ (g * x) ∂(Measure.map Subtype.val τ) := by
    rw [integral_map hval.aemeasurable]
    exact ((continuous_const.mul (ψ.continuous.comp (continuous_id.mul continuous_const))).measurable.aestronglyMeasurable)
  rw [h1, hτ, integral_smul_nnreal_measure, integral_const_mul, integral_mul_right_eq_self (fun g => ψ g) x, ← hm, ha]
  rw [NNReal.smul_def, smul_eq_mul]; push_cast
  field_simp

theorem exists_isTwistedSectionFnOn_and_continuous_of_normString_eq_toTensorGL_scalar_of_algHom_field
    (K L : Type) [Field K] [Field L] [Algebra K L] [FiniteDimensional K L]
    (hdeg : (Module.finrank K L).Prime) (σ : L ≃ₐ[K] L) (hσ : σ ≠ 1)
    (A : Type) [Field A] [Algebra K A] [TopologicalSpace A] [IsTopologicalRing A] [T2Space A]
    [LocallyCompactSpace A] [SecondCountableTopology A]
    (ι : L →ₐ[K] A)
    (δ : GL (Fin 2) (L ⊗[K] A)) (z : Aˣ)
    (hδ : normString K L A σ δ = toTensorGL K L A (Matrix.GeneralLinearGroup.scalar (Fin 2) z))
    (φ : GL (Fin 2) (L ⊗[K] A) → ℂ) (hφ : Continuous φ) (hφc : HasCompactSupport φ)
    (τ' : @Measure (twistedCentralizer K L A σ δ) (twistedCentralizerBorel K L A σ δ))
    (hτ' : @Measure.IsHaarMeasure _ _ _ (twistedCentralizerBorel K L A σ δ) τ') :
    ∃ w : GL (Fin 2) (L ⊗[K] A) → ℝ, IsTwistedSectionFnOn K L A σ δ τ' φ w ∧ Continuous w := by
  classical
  letI mG : MeasurableSpace (GL (Fin 2) A) := glBorelOf A
  letI mGL : MeasurableSpace (GL (Fin 2) (L ⊗[K] A)) := glBorelOf (L ⊗[K] A)
  letI mT : MeasurableSpace (twistedCentralizer K L A σ δ) := twistedCentralizerBorel K L A σ δ
  haveI : BorelSpace (GL (Fin 2) A) := borelSpace_glBorelOf A
  haveI : BorelSpace (GL (Fin 2) (L ⊗[K] A)) := borelSpace_glBorelOf (L ⊗[K] A)
  haveI : IsTopologicalRing (L ⊗[K] A) := isTopologicalRing_tensor K L A
  haveI : T2Space (L ⊗[K] A) := t2Space_tensor K L A
  haveI : LocallyCompactSpace (L ⊗[K] A) := locallyCompactSpace_tensor K L A
  haveI : SecondCountableTopology (L ⊗[K] A) := secondCountableTopology_tensor' K L A
  haveI : IsTopologicalGroup (GL (Fin 2) (L ⊗[K] A)) := isTopologicalGroup_tensorGL K L A
  haveI : LocallyCompactSpace (GL (Fin 2) A) := SplitCentralAux.locallyCompactSpace_gl A
  haveI : SecondCountableTopology (GL (Fin 2) A) := SplitCentralAux.secondCountableTopology_gl A
  haveI : LocallyCompactSpace (GL (Fin 2) (L ⊗[K] A)) := SplitCentralAux.locallyCompactSpace_gl (L ⊗[K] A)
  haveI : SecondCountableTopology (GL (Fin 2) (L ⊗[K] A)) := SplitCentralAux.secondCountableTopology_gl (L ⊗[K] A)
  haveI : BorelSpace (twistedCentralizer K L A σ δ) := ⟨rfl⟩
  haveI : τ'.IsHaarMeasure := hτ'
  let μA : Measure (GL (Fin 2) A) := Measure.haar
  have hμAr : μA.IsMulRightInvariant :=
    (Matrix.GeneralLinearGroup.isMulRightInvariant_and_isInvInvariant_of_isHaarMeasure_fin_two μA).1
  obtain ⟨hΘc, hΘc', hΘσ, hΘ1, hΘN, hΘN0, -⟩ :=
    AutomorphicForm.SplitPlace.continuous_coords_and_coords_sigmaGL_and_coords_normString_and_exists_pos_map_coords_eq_smul_pi
      K L hdeg σ hσ A ι (Measure.haar) inferInstance μA inferInstance
  set Θ := AutomorphicForm.SplitPlace.coords A σ ι hdeg hσ with hΘdef
  set dv : Fin (Module.finrank K L - 1 + 1) → GL (Fin 2) A := Θ δ with hdv
  set ν : GL (Fin 2) A := Matrix.GeneralLinearGroup.scalar (Fin 2) z with hνz
  have hνdef : (List.ofFn dv).prod = ν := by
    rw [hdv, ← hΘN0, hδ, hΘ1]

  have hΘσ' : ∀ x d : GL (Fin 2) (L ⊗[K] A),
      Θ (x⁻¹ * d * sigmaGL K L A σ x) = fun j => (Θ x j)⁻¹ * Θ d j * Θ x (j + 1) := by
    intro x d; funext j; simp only [map_mul, map_inv, Pi.mul_apply, Pi.inv_apply, hΘσ]
  have hmem : ∀ s : GL (Fin 2) (L ⊗[K] A), s ∈ twistedCentralizer K L A σ δ ↔
      ∀ j, (Θ s j)⁻¹ * dv j * Θ s (j + 1) = dv j := by
    intro s; rw [SplitLiftAux.mem_twistedCentralizer_iff_shift K L A σ Θ hΘσ' δ s, hdv]
  have hcen : ∀ t : twistedCentralizer K L A σ δ, Θ (t : GL (Fin 2) (L ⊗[K] A)) 0 ∈ Subgroup.centralizer ({ν} : Set (GL (Fin 2) A)) := by
    intro t; rw [Subgroup.mem_centralizer_iff]
    rintro m hm; rw [Set.mem_singleton_iff] at hm; rw [hm, ← hνdef]
    exact (zero_comm_prod_of_shift dv (Θ (t : GL (Fin 2) (L ⊗[K] A))) ((hmem _).1 t.2)).symm
  have hcomm : ∀ s : Subgroup.centralizer ({ν} : Set (GL (Fin 2) A)), (s : GL (Fin 2) A) * (List.ofFn dv).prod = (List.ofFn dv).prod * s := by
    intro s; rw [hνdef]; exact ((Subgroup.mem_centralizer_iff.1 s.2) ν (Set.mem_singleton ν)).symm
  have hin : ∀ s : Subgroup.centralizer ({ν} : Set (GL (Fin 2) A)), Θ.symm (tOf dv (s : GL (Fin 2) A)) ∈ twistedCentralizer K L A σ δ := by
    intro s; rw [hmem]; intro j; rw [MulEquiv.apply_symm_apply]; exact tOf_shift dv _ (hcomm s) j
  let e : twistedCentralizer K L A σ δ ≃* Subgroup.centralizer ({ν} : Set (GL (Fin 2) A)) :=
    { toFun := fun t => ⟨Θ (t : GL (Fin 2) (L ⊗[K] A)) 0, hcen t⟩
      invFun := fun s => ⟨Θ.symm (tOf dv (s : GL (Fin 2) A)), hin s⟩
      left_inv := fun t => Subtype.ext (by
        show Θ.symm (tOf dv (Θ (t : GL (Fin 2) (L ⊗[K] A)) 0)) = t
        apply Θ.symm_apply_eq.mpr
        exact (eq_tOf_of_shift dv _ ((hmem _).1 t.2)).symm)
      right_inv := fun s => Subtype.ext (by
        show Θ (Θ.symm (tOf dv (s : GL (Fin 2) A))) 0 = s
        rw [MulEquiv.apply_symm_apply, tOf_zero])
      map_mul' := fun a b => Subtype.ext (by
        show Θ ((a : GL (Fin 2) (L ⊗[K] A)) * b) 0 = Θ (a : GL (Fin 2) (L ⊗[K] A)) 0 * Θ (b : GL (Fin 2) (L ⊗[K] A)) 0
        rw [map_mul, Pi.mul_apply]) }
  have hec : Continuous e :=
    ((continuous_apply (0 : Fin (Module.finrank K L - 1 + 1))).comp (hΘc.comp continuous_subtype_val)).subtype_mk _
  have hec' : Continuous e.symm :=
    (hΘc'.comp ((continuous_tOf dv).comp continuous_subtype_val)).subtype_mk _
  let eC : twistedCentralizer K L A σ δ ≃ₜ* Subgroup.centralizer ({ν} : Set (GL (Fin 2) A)) :=
    { e with continuous_toFun := hec, continuous_invFun := hec' }
  have heC : ∀ t, ((eC t : Subgroup.centralizer ({ν} : Set (GL (Fin 2) A))) : GL (Fin 2) A) = Θ (t : GL (Fin 2) (L ⊗[K] A)) 0 := fun t => rfl
  letI mC : MeasurableSpace (Subgroup.centralizer ({ν} : Set (GL (Fin 2) A))) := centralizerBorel A ν
  haveI : BorelSpace (Subgroup.centralizer ({ν} : Set (GL (Fin 2) A))) := ⟨rfl⟩
  let τν : Measure (Subgroup.centralizer ({ν} : Set (GL (Fin 2) A))) := Measure.map eC τ'
  haveI hτν : τν.IsHaarMeasure := eC.isHaarMeasure_map τ'

  obtain ⟨c₀, hc₀ne, hc₀⟩ : ∃ c₀ : ℝ≥0, c₀ ≠ 0 ∧ Measure.map Subtype.val τν = c₀ • μA := by
    have htop : Subgroup.centralizer ({ν} : Set (GL (Fin 2) A)) = ⊤ := by
      rw [Subgroup.eq_top_iff']
      intro x; rw [Subgroup.mem_centralizer_iff]
      rintro m rfl
      rw [hνz]; refine Units.ext ?_
      push_cast
      exact (Matrix.scalar_commute (z : A) (fun r' => mul_comm _ r') (x : Matrix (Fin 2) (Fin 2) A)).eq
    let e0 : Subgroup.centralizer ({ν} : Set (GL (Fin 2) A)) ≃* GL (Fin 2) A :=
      (MulEquiv.subgroupCongr htop).trans Subgroup.topEquiv
    have he0 : ∀ s, e0 s = (s : GL (Fin 2) A) := fun s => rfl
    let e1 : Subgroup.centralizer ({ν} : Set (GL (Fin 2) A)) ≃ₜ* GL (Fin 2) A :=
      { e0 with
        continuous_toFun := by
          show Continuous fun s => e0 s
          simp only [he0]; exact continuous_subtype_val
        continuous_invFun := by
          have : ∀ g, e0.symm g = ⟨g, htop.symm ▸ Subgroup.mem_top g⟩ := fun g => by
            apply e0.injective; rw [MulEquiv.apply_symm_apply]; rfl
          show Continuous fun g => e0.symm g
          simp only [this]; exact continuous_id.subtype_mk _ }
    have he1 : ⇑e1 = (Subtype.val : _ → GL (Fin 2) A) := funext he0
    haveI : (Measure.map Subtype.val τν).IsHaarMeasure := by rw [← he1]; exact e1.isHaarMeasure_map τν
    exact ⟨Measure.haarScalarFactor (Measure.map Subtype.val τν) μA, (Measure.haarScalarFactor_pos_of_isHaarMeasure _ _).ne',
      Measure.isMulLeftInvariant_eq_smul _ _⟩

  obtain ⟨w, hw0, hwc, hwcs, hw1⟩ := exists_continuous_section_scalar A μA inferInstance hμAr z τν c₀ hc₀ne hc₀

  let Φ : (Fin (Module.finrank K L - 1 + 1) → GL (Fin 2) A) → ℂ := fun ξ => φ (Θ.symm ξ)
  have hΦcs : HasCompactSupport Φ := hφc.comp_homeomorph ⟨Θ.symm.toEquiv, hΘc', hΘc⟩
  let C := tsupport Φ
  have hC : IsCompact C := hΦcs
  let R₀ : Set (Fin (Module.finrank K L - 1 + 1) → GL (Fin 2) A) := (fun c => fun j => P c j) '' C
  have hR₀ : IsCompact R₀ := hC.image continuous_Pvec
  obtain ⟨β, hβ1, -, hβcs, hβ01⟩ := exists_continuous_one_zero_of_isCompact hR₀ isClosed_empty (Set.disjoint_empty R₀)
  let R : (Fin (Module.finrank K L - 1 + 1) → GL (Fin 2) A) → (Fin (Module.finrank K L - 1 + 1) → GL (Fin 2) A) :=
    fun ξ j => (ξ 0)⁻¹ * P dv j * ξ j
  have hRc : Continuous R := continuous_pi fun j =>
    (((continuous_apply 0).inv).mul continuous_const).mul (continuous_apply j)
  let W : (Fin (Module.finrank K L - 1 + 1) → GL (Fin 2) A) → ℝ := fun ξ => w (ξ 0) * β (R ξ)
  have hWc : Continuous W := (hwc.comp (continuous_apply 0)).mul (β.continuous.comp hRc)
  let w' : GL (Fin 2) (L ⊗[K] A) → ℝ := fun x => W (Θ x)
  have hw'c : Continuous w' := hWc.comp hΘc
  let M : GL (Fin 2) A × (Fin (Module.finrank K L - 1 + 1) → GL (Fin 2) A) → (Fin (Module.finrank K L - 1 + 1) → GL (Fin 2) A) :=
    fun p j => (P dv j)⁻¹ * p.1 * p.2 j
  have hMc : Continuous M := continuous_pi fun j =>
    ((continuous_const.mul continuous_fst)).mul ((continuous_apply j).comp continuous_snd)
  have hWcs : HasCompactSupport W := by
    refine HasCompactSupport.intro ((hwcs.prod hβcs).image hMc) fun ξ hξ => ?_
    by_contra hne
    have hw_ne : w (ξ 0) ≠ 0 := fun h => hne (by simp [W, h])
    have hβ_ne : β (R ξ) ≠ 0 := fun h => hne (by simp [W, h])
    apply hξ
    refine ⟨(ξ 0, R ξ), ⟨subset_tsupport _ hw_ne, subset_tsupport _ hβ_ne⟩, ?_⟩
    funext j; show (P dv j)⁻¹ * ξ 0 * ((ξ 0)⁻¹ * P dv j * ξ j) = ξ j; group
  have hw'cs : HasCompactSupport w' := hWcs.comp_homeomorph ⟨Θ.toEquiv, hΘc, hΘc'⟩
  refine ⟨w', ⟨fun x => mul_nonneg (hw0 _) (hβ01 _).1, hw'c.measurable, hw'cs, ?_⟩, hw'c⟩
  intro x hx
  set ξ := Θ x with hξ
  have htwc_mem : (fun j => (ξ j)⁻¹ * dv j * ξ (j + 1)) ∈ C := by
    apply subset_tsupport
    rw [Function.mem_support]
    show φ (Θ.symm (fun j => (ξ j)⁻¹ * dv j * ξ (j + 1))) ≠ 0
    have : Θ.symm (fun j => (ξ j)⁻¹ * dv j * ξ (j + 1)) = x⁻¹ * δ * sigmaGL K L A σ x := by
      apply Θ.symm_apply_eq.mpr; rw [hΘσ']
    rwa [this]
  have hRξ : R ξ ∈ R₀ := ⟨_, htwc_mem, by funext j; exact (inv_mul_P_mul_eq_P_twc dv ξ j).symm⟩
  have hβR : β (R ξ) = 1 := hβ1 hRξ
  have hint : ∀ t : twistedCentralizer K L A σ δ,
      w' ((t : GL (Fin 2) (L ⊗[K] A)) * x) = w (((eC t : Subgroup.centralizer ({ν} : Set (GL (Fin 2) A))) : GL (Fin 2) A) * ξ 0) := by
    intro t
    have ht : Θ (t : GL (Fin 2) (L ⊗[K] A)) = tOf dv (Θ (t : GL (Fin 2) (L ⊗[K] A)) 0) := eq_tOf_of_shift dv _ ((hmem _).1 t.2)
    show W (Θ ((t : GL (Fin 2) (L ⊗[K] A)) * x)) = _
    rw [map_mul, ← hξ, ht, heC]
    simp only [W]
    have hR_inv : R (tOf dv (Θ (t : GL (Fin 2) (L ⊗[K] A)) 0) * ξ) = R ξ := by
      funext j; simp only [R, Pi.mul_apply, tOf_apply, P_zero, one_mul, mul_one]; group
    rw [hR_inv, hβR, mul_one, Pi.mul_apply, tOf_zero]
  simp_rw [hint]
  have hmeas : AEMeasurable (fun t : twistedCentralizer K L A σ δ => eC t) τ' := eC.continuous.measurable.aemeasurable
  have : ∫ t : twistedCentralizer K L A σ δ, w (((eC t : Subgroup.centralizer ({ν} : Set (GL (Fin 2) A))) : GL (Fin 2) A) * ξ 0) ∂τ'
      = ∫ s : Subgroup.centralizer ({ν} : Set (GL (Fin 2) A)), w ((s : GL (Fin 2) A) * ξ 0) ∂τν := by
    rw [show τν = Measure.map (fun t => eC t) τ' from rfl, integral_map hmeas]
    exact ((hwc.comp (continuous_subtype_val.mul continuous_const)).measurable.aestronglyMeasurable)
  rw [this]
  exact hw1 (ξ 0)

end TSCentSplit

theorem solution
    (K L : Type) [Field K] [Field L] [Algebra K L] [FiniteDimensional K L]
    (hdeg : (Module.finrank K L).Prime) (σ : L ≃ₐ[K] L) (hσ : σ ≠ 1)
    (A : Type) [Field A] [Algebra K A] [TopologicalSpace A] [IsTopologicalRing A] [T2Space A]
    [LocallyCompactSpace A] [SecondCountableTopology A]
    (ι : L →ₐ[K] A)
    (δ : GL (Fin 2) (L ⊗[K] A)) (z : Aˣ)
    (hδ : normString K L A σ δ = toTensorGL K L A (Matrix.GeneralLinearGroup.scalar (Fin 2) z))
    (φ : GL (Fin 2) (L ⊗[K] A) → ℂ) (hφ : Continuous φ) (hφc : HasCompactSupport φ)
    (τ' : @Measure (twistedCentralizer K L A σ δ) (twistedCentralizerBorel K L A σ δ))
    (hτ' : @Measure.IsHaarMeasure _ _ _ (twistedCentralizerBorel K L A σ δ) τ') :
    ∃ w : GL (Fin 2) (L ⊗[K] A) → ℝ, IsTwistedSectionFnOn K L A σ δ τ' φ w ∧ Continuous w := exists_isTwistedSectionFnOn_and_continuous_of_normString_eq_toTensorGL_scalar_of_algHom_field K L hdeg σ hσ A ι δ z hδ φ hφ hφc τ' hτ'

