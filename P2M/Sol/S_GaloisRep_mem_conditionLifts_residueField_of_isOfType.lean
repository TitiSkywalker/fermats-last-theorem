module
public import Mathlib
public import Definitions.Def_GaloisRep_DeformationCondition
public import Definitions.Def_GaloisRep_ConditionLifts
public import Definitions.Def_Deformations_ProartinianCompact
public import Theorems.Thm_IsProartinian_finite_quotient_of_isOpen
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_GaloisRep_mem_conditionLifts_residueField_of_isOfType

set_option autoImplicit false
set_option maxHeartbeats 0

open CategoryTheory CategoryTheory.Limits IsLocalRing Deformation Deformation.ProartinianCat

namespace GaloisRep
p2m_export "GaloisRep" "IsArtinianTestAlgebra IsDeformationCondition conditionLifts"
namespace SolAuxRow
p2m_open "GaloisRep"

local notation "Γℚ" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

variable {𝒪 : Type} [CommRing 𝒪] [IsLocalRing 𝒪]

abbrev StdCont (X : ProartinianCat 𝒪) (τ : Γℚ →ₜ* GL (Fin 2) X) : Prop :=
  GaloisActionIsAdicContinuous X
    ((Units.coeHom _).comp (Matrix.GeneralLinearGroup.toLin.toMonoidHom.comp τ.toMonoidHom))

noncomputable def mkStd (X : ProartinianCat 𝒪) (τ : Γℚ →ₜ* GL (Fin 2) X) (hc : StdCont X τ) :
    GaloisRepAdic X where
  V := Fin 2 → X
  finrank_eq := by simp
  ρ := (Units.coeHom _).comp (Matrix.GeneralLinearGroup.toLin.toMonoidHom.comp τ.toMonoidHom)
  isAdicContinuous := hc

lemma mkStd_ρ_apply (X : ProartinianCat 𝒪) (τ : Γℚ →ₜ* GL (Fin 2) X) (hc : StdCont X τ) (σ : Γℚ) (v : Fin 2 → X) :
    (mkStd X τ hc).ρ σ v = ((τ σ : GL (Fin 2) X) : Matrix (Fin 2) (Fin 2) X).mulVec v := by
  show ((Matrix.GeneralLinearGroup.toLin (τ σ) : LinearMap.GeneralLinearGroup X (Fin 2 → X)) :
    (Fin 2 → X) →ₗ[X] (Fin 2 → X)) v = _
  rw [Matrix.GeneralLinearGroup.coe_toLin]; rfl

theorem isEquiv_baseChangeAlong_mkStd (X Y : ProartinianCat 𝒪) (f : X ⟶ Y) (hf : IsLocalHom f.hom.toRingHom)
    (τ : Γℚ →ₜ* GL (Fin 2) X) (hcX : StdCont X τ) (hcY : StdCont Y (mapRepn (Fin 2) Γℚ 𝒪 f τ)) :
    ((mkStd X τ hcX).baseChangeAlong f.hom.toRingHom hf).IsEquiv
      (mkStd Y (mapRepn (Fin 2) Γℚ 𝒪 f τ) hcY) := by
  letI : Algebra X Y := f.hom.toRingHom.toAlgebra
  refine ⟨{ toLinearEquiv := TensorProduct.piScalarRight X Y Y (Fin 2), map_apply := fun σ => ?_ }⟩
  change ∀ x : TensorProduct X Y (Fin 2 → X),
    (TensorProduct.piScalarRight X Y Y (Fin 2))
        (((Matrix.mulVecLin ((τ σ : GL (Fin 2) X) : Matrix (Fin 2) (Fin 2) X)).baseChange Y) x) =
      ((Matrix.GeneralLinearGroup.map f.hom.toRingHom (τ σ) : GL (Fin 2) Y) :
          Matrix (Fin 2) (Fin 2) Y).mulVec ((TensorProduct.piScalarRight X Y Y (Fin 2)) x)
  intro x
  induction x using TensorProduct.induction_on with
  | zero => rw [map_zero, map_zero, Matrix.mulVec_zero]
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, Matrix.mulVec_add]
  | tmul n v =>
    rw [LinearMap.baseChange_tmul, Matrix.mulVecLin_apply]
    funext i
    rw [TensorProduct.piScalarRight_apply, TensorProduct.piScalarRight_apply,
      TensorProduct.piScalarRightHom_tmul, TensorProduct.piScalarRightHom_tmul]
    have hmap : ((Matrix.GeneralLinearGroup.map f.hom.toRingHom (τ σ) : GL (Fin 2) Y) : Matrix (Fin 2) (Fin 2) Y)
        = ((τ σ : GL (Fin 2) X) : Matrix (Fin 2) (Fin 2) X).map f.hom.toRingHom := by
      rw [Matrix.GeneralLinearGroup.map, Units.coe_map]; rfl
    simp only [hmap, Matrix.map_apply, Matrix.mulVec, dotProduct, Algebra.smul_def, RingHom.algebraMap_toAlgebra,
      map_sum, map_mul, Finset.sum_mul, mul_assoc]

theorem isEquiv_symm {B : Type} [CommRing B] [IsLocalRing B] {ρ ρ' : GaloisRepAdic B} (h : ρ.IsEquiv ρ') :
    ρ'.IsEquiv ρ := ⟨h.some.symm⟩
theorem isEquiv_trans {B : Type} [CommRing B] [IsLocalRing B] {ρ ρ' ρ'' : GaloisRepAdic B}
    (h : ρ.IsEquiv ρ') (h' : ρ'.IsEquiv ρ'') : ρ.IsEquiv ρ'' := ⟨h.some.trans h'.some⟩
open Deformation Deformation.ProartinianCat TensorProduct

theorem discreteTopology_of_isArtinianRing (B : ProartinianCat 𝒪) [IsArtinianRing B] :
    DiscreteTopology B := by

  have hne : {I : Ideal B | IsOpen (I : Set B)}.Nonempty := ⟨⊤, isOpen_univ⟩
  obtain ⟨I₀, hI₀open, hI₀min⟩ :=
    (IsArtinian.set_has_minimal (R := B) (M := B) {I : Ideal B | IsOpen (I : Set B)} hne)

  have hle : ∀ J : Ideal B, IsOpen (J : Set B) → I₀ ≤ J := by
    intro J hJ
    have hinf : IsOpen ((I₀ ⊓ J : Ideal B) : Set B) := by
      have : ((I₀ ⊓ J : Ideal B) : Set B) = (I₀ : Set B) ∩ (J : Set B) := rfl
      rw [this]; exact hI₀open.inter hJ
    have := hI₀min (I₀ ⊓ J) hinf

    have heq : I₀ ⊓ J = I₀ := by
      by_contra hne'
      exact this (lt_of_le_of_ne inf_le_left hne')
    exact heq ▸ inf_le_right

  have hbot : I₀ = ⊥ := by
    refine le_bot_iff.mp fun x hx => ?_
    by_contra hx0

    have hmem : ({x}ᶜ : Set B) ∈ nhds (0 : B) :=
      isOpen_compl_singleton.mem_nhds (fun h => hx0 (Set.mem_singleton_iff.mp h).symm)
    obtain ⟨J, hJopen, hJsub⟩ := (IsLinearTopology.hasBasis_open_ideal.mem_iff).mp hmem
    exact hJsub (hle J hJopen hx) rfl

  rw [hbot] at hI₀open
  have h0 : IsOpen ({0} : Set B) := hI₀open
  exact discreteTopology_iff_isOpen_singleton_zero.mpr h0 |> fun h => h

theorem isArtinianTestAlgebra_obj (B : ProartinianCat 𝒪) [IsArtinianRing B] :
    GaloisRep.IsArtinianTestAlgebra 𝒪 B where
  isLocalHom := inferInstance
  residue_surjective := by
    have h := IsResidueAlgebra.algebraMap_surjective 𝒪 (B : Type)
    rwa [IsScalarTower.algebraMap_eq 𝒪 B (ResidueField B), ResidueField.algebraMap_eq, RingHom.coe_comp] at h
  isArtinian := inferInstance

theorem finite_of_isArtinianRing' [Finite (ResidueField 𝒪)] (B : ProartinianCat 𝒪) [IsArtinianRing B] :
    Finite B := by
  haveI : DiscreteTopology B := discreteTopology_of_isArtinianRing B
  haveI : Finite (B ⧸ (⊥ : Ideal B)) := IsProartinian.finite_quotient_of_isOpen (R := B) ⊥ (isOpen_discrete _)
  exact Finite.of_equiv _ (RingEquiv.quotientBot B).toEquiv

theorem isLocalHom_of_algHom_of_residue_surjective'
    {R A : Type} [CommRing R] [IsLocalRing R] [Algebra 𝒪 R] [CommRing A] [IsLocalRing A] [Algebra 𝒪 A]
    [IsLocalHom (algebraMap 𝒪 A)]
    (hA : Function.Surjective (IsLocalRing.residue A ∘ algebraMap 𝒪 A))
    (φ : R →ₐ[𝒪] A) : IsLocalHom (φ : R →+* A) := by
  refine ⟨fun x hx => ?_⟩
  by_contra hxu
  have hxm : x ∈ IsLocalRing.maximalIdeal R := (IsLocalRing.mem_maximalIdeal x).mpr hxu
  obtain ⟨o, ho⟩ := hA (IsLocalRing.residue A (φ x))
  simp only [Function.comp_apply] at ho
  have hou : IsUnit o := by
    by_contra hou
    have hom : algebraMap 𝒪 A o ∈ IsLocalRing.maximalIdeal A := by
      rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
      exact fun h => hou ((isUnit_map_iff (algebraMap 𝒪 A) o).mp h)
    have h0 : IsLocalRing.residue A (φ x) = 0 := by
      rw [← ho, IsLocalRing.residue_eq_zero_iff]
      exact hom
    rw [IsLocalRing.residue_eq_zero_iff, IsLocalRing.mem_maximalIdeal, mem_nonunits_iff] at h0
    exact h0 hx
  have hker : x - algebraMap 𝒪 R o ∈ IsLocalRing.maximalIdeal R := by
    have hmem : x - algebraMap 𝒪 R o ∈ RingHom.ker ((IsLocalRing.residue A).comp (φ : R →+* A)) := by
      rw [RingHom.mem_ker, RingHom.comp_apply, map_sub, RingHom.coe_coe, AlgHom.commutes, map_sub, ho, sub_self]
    exact IsLocalRing.le_maximalIdeal (RingHom.ker_ne_top _) hmem
  have : algebraMap 𝒪 R o ∈ IsLocalRing.maximalIdeal R := by
    have h := sub_mem hxm hker
    rwa [sub_sub_cancel] at h
  exact (IsLocalRing.mem_maximalIdeal _).mp this (hou.map _)

theorem stdCont_of_isArtinianRing (B : ProartinianCat 𝒪) [IsArtinianRing B] (τ : Γℚ →ₜ* GL (Fin 2) B) :
    StdCont B τ := by
  haveI : DiscreteTopology B := discreteTopology_of_isArtinianRing B
  intro n
  have hcont : Continuous fun σ : Γℚ => ((τ σ : GL (Fin 2) B) : Matrix (Fin 2) (Fin 2) B) :=
    Units.continuous_val.comp (map_continuous τ)
  have hmem : (fun σ : Γℚ => ((τ σ : GL (Fin 2) B) : Matrix (Fin 2) (Fin 2) B)) ⁻¹' {1} ∈ nhds (1 : Γℚ) := by
    refine ((isOpen_discrete _).preimage hcont).mem_nhds ?_
    simp
  obtain ⟨L, hL, hsub⟩ := (krullTopology_mem_nhds_one_iff ℚ (AlgebraicClosure ℚ) _).mp hmem
  refine ⟨L, hL, fun σ hσ v => ?_⟩
  have hσmem : σ ∈ (L.fixingSubgroup : Set Γℚ) := by
    rw [SetLike.mem_coe, IntermediateField.mem_fixingSubgroup_iff]; exact hσ
  have h1 : ((τ σ : GL (Fin 2) B) : Matrix (Fin 2) (Fin 2) B) = 1 := hsub hσmem
  have hact : ((Units.coeHom _).comp (Matrix.GeneralLinearGroup.toLin.toMonoidHom.comp τ.toMonoidHom)) σ v =
      ((τ σ : GL (Fin 2) B) : Matrix (Fin 2) (Fin 2) B).mulVec v := by
    show ((Matrix.GeneralLinearGroup.toLin (τ σ) : LinearMap.GeneralLinearGroup B (Fin 2 → B)) :
      (Fin 2 → B) →ₗ[B] (Fin 2 → B)) v = _
    rw [Matrix.GeneralLinearGroup.coe_toLin]; rfl
  rw [hact, h1, Matrix.one_mulVec, sub_self]
  exact Submodule.zero_mem _

theorem isEquiv_mkStd_of_toMatrix (Y : ProartinianCat 𝒪) (τ : Γℚ →ₜ* GL (Fin 2) Y) (hc : StdCont Y τ)
    (ρY : GaloisRepAdic Y) (bY : Module.Basis (Fin 2) Y ρY.V)
    (hb : ∀ σ, LinearMap.toMatrix bY bY (ρY.ρ σ) = ((τ σ : GL (Fin 2) Y) : Matrix (Fin 2) (Fin 2) Y)) :
    ρY.IsEquiv (mkStd Y τ hc) := by
  refine ⟨{ toLinearEquiv := bY.equivFun, map_apply := fun σ x => ?_ }⟩
  rw [mkStd_ρ_apply, ← hb σ]
  show (bY.equivFun : ρY.V → (Fin 2 → Y)) (ρY.ρ σ x) = _
  funext i
  simp only [Module.Basis.equivFun_apply]
  rw [← LinearMap.toMatrix_mulVec_repr bY bY (ρY.ρ σ) x]
  rfl

end GaloisRep.SolAuxRow

open GaloisRep.SolAuxRow in
theorem solution
    (𝒪 : Type) [CommRing 𝒪] [IsLocalRing 𝒪] [Finite (IsLocalRing.ResidueField 𝒪)]
    (ρbar : ResidualGaloisRep (IsLocalRing.ResidueField 𝒪))
    (𝒟 : ∀ ⦃A : Type⦄ [CommRing A] [IsLocalRing A] [Algebra 𝒪 A], GaloisRepAdic A → Prop)
    (h𝒟 : GaloisRep.IsDeformationCondition 𝒪 𝒟)
    (ρ₀ : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →ₜ* GL (Fin 2) (Deformation.ProartinianCat.residueField (𝓞 := 𝒪)))
    (b : Module.Basis (Fin 2) (IsLocalRing.ResidueField 𝒪) ρbar.V)
    (hρ₀ : ∀ σ, (ρ₀ σ).val = LinearMap.toMatrix b b (ρbar.ρ σ))
    (hbar : 𝒟 (GaloisRepAdic.ofResidualGaloisRep ρbar)) :
    ρ₀ ∈ GaloisRep.conditionLifts 𝒪 𝒟 ρ₀ Deformation.ProartinianCat.residueField := by
  classical
  let Γ := (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
  let kobj : ProartinianCat 𝒪 := ProartinianCat.residueField
  let ρk : GaloisRepAdic (kobj : Type) := GaloisRepAdic.ofResidualGaloisRep ρbar
  have tk : GaloisRep.IsArtinianTestAlgebra 𝒪 (kobj : Type) := isArtinianTestAlgebra_obj (𝒪 := 𝒪) kobj
  have hck : StdCont kobj ρ₀ := stdCont_of_isArtinianRing kobj ρ₀
  have ek : ρk.IsEquiv (mkStd kobj ρ₀ hck) := isEquiv_mkStd_of_toMatrix kobj ρ₀ hck ρk b (fun σ => (hρ₀ σ).symm)
  refine ⟨?_, ?_⟩
  · show (repnFunctor (Fin 2) Γ 𝒪).map (isTerminalResidueField.from kobj) ρ₀ ∈ ({ρ₀} : Set _)
    rw [Subsingleton.elim (isTerminalResidueField.from kobj) (𝟙 kobj), FunctorToTypes.map_id_apply]
    exact Set.mem_singleton _
  · intro B' _ f ρB' bB' hbB'
    haveI : Finite B' := finite_of_isArtinianRing' (𝒪 := 𝒪) B'
    have tB' : GaloisRep.IsArtinianTestAlgebra 𝒪 B' := isArtinianTestAlgebra_obj (𝒪 := 𝒪) B'
    have hfloc : IsLocalHom f.hom.toRingHom := by
      have := isLocalHom_of_algHom_of_residue_surjective' (𝒪 := 𝒪) tB'.residue_surjective (f.hom : kobj →ₐ[𝒪] B')
      exact this
    have hDk : 𝒟 (mkStd kobj ρ₀ hck) := h𝒟.of_isEquiv tk ek hbar
    have hDf : 𝒟 ((mkStd kobj ρ₀ hck).baseChangeAlong f.hom.toRingHom hfloc) :=
      h𝒟.baseChangeAlong tk tB' (f.hom : kobj →ₐ[𝒪] B') hfloc hDk
    have hcB' : StdCont B' (mapRepn (Fin 2) _ 𝒪 f ρ₀) := stdCont_of_isArtinianRing B' _
    have e1 := isEquiv_baseChangeAlong_mkStd kobj B' f hfloc ρ₀ hck hcB'
    have e2 : ρB'.IsEquiv (mkStd B' (mapRepn (Fin 2) _ 𝒪 f ρ₀) hcB') :=
      isEquiv_mkStd_of_toMatrix B' _ hcB' ρB' bB' hbB'
    exact h𝒟.of_isEquiv tB' (isEquiv_trans e1 (isEquiv_symm e2)) hDf
