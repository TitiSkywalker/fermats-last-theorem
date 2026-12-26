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
namespace P2MW.S_GaloisRep_isOfType_framed_of_mem_conditionLifts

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
theorem isEquiv_baseChangeAlong_congr {A B : Type} [CommRing A] [IsLocalRing A] [CommRing B] [IsLocalRing B]
    {φ ψ : A →+* B} (h : φ = ψ) (hφ : IsLocalHom φ) (hψ : IsLocalHom ψ) (ρ : GaloisRepAdic A) :
    (ρ.baseChangeAlong φ hφ).IsEquiv (ρ.baseChangeAlong ψ hψ) := by
  subst h; exact ⟨GaloisRepAdic.Equiv.refl _⟩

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

theorem toMatrix_mkStd (Y : ProartinianCat 𝒪) (τ : Γℚ →ₜ* GL (Fin 2) Y) (hc : StdCont Y τ) (σ : Γℚ) :
    LinearMap.toMatrix (Pi.basisFun Y (Fin 2)) (Pi.basisFun Y (Fin 2)) ((mkStd Y τ hc).ρ σ) =
      ((τ σ : GL (Fin 2) Y) : Matrix (Fin 2) (Fin 2) Y) := by
  have h : (mkStd Y τ hc).ρ σ = Matrix.toLin' ((τ σ : GL (Fin 2) Y) : Matrix (Fin 2) (Fin 2) Y) := by
    apply LinearMap.ext; intro v; rw [mkStd_ρ_apply]; exact (Matrix.toLin'_apply _ _).symm
  rw [h, LinearMap.toMatrix_eq_toMatrix', LinearMap.toMatrix'_toLin']

theorem isArtinianTestAlgebra_aux_residue (B : ProartinianCat 𝒪) :
    Function.Surjective (IsLocalRing.residue B ∘ algebraMap 𝒪 B) := by
  have h := IsResidueAlgebra.algebraMap_surjective 𝒪 (B : Type)
  rwa [IsScalarTower.algebraMap_eq 𝒪 B (ResidueField B), ResidueField.algebraMap_eq, RingHom.coe_comp] at h

end GaloisRep.SolAuxRow

open GaloisRep.SolAuxRow in
theorem solution
    (𝒪 : Type) [CommRing 𝒪] [IsLocalRing 𝒪] [Finite (IsLocalRing.ResidueField 𝒪)]
    (𝒟 : ∀ ⦃A : Type⦄ [CommRing A] [IsLocalRing A] [Algebra 𝒪 A], GaloisRepAdic A → Prop)
    (h𝒟 : GaloisRep.IsDeformationCondition 𝒪 𝒟)
    (ρ₀ : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →ₜ* GL (Fin 2) (Deformation.ProartinianCat.residueField (𝓞 := 𝒪)))
    {R : Deformation.ProartinianCat 𝒪} [IsNoetherianRing R] [IsAdicComplete (IsLocalRing.maximalIdeal R) R]
    [IsLocalRing.IsAdicTopology R]
    (ρu : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →ₜ* GL (Fin 2) R)
    (hρu : ρu ∈ GaloisRep.conditionLifts 𝒪 𝒟 ρ₀ R)
    (hcont : GaloisActionIsAdicContinuous R
      ((Units.coeHom _).comp (Matrix.GeneralLinearGroup.toLin.toMonoidHom.comp ρu.toMonoidHom))) :
    𝒟 ({ V := Fin 2 → R, finrank_eq := by simp,
          ρ := (Units.coeHom _).comp (Matrix.GeneralLinearGroup.toLin.toMonoidHom.comp ρu.toMonoidHom),
          isAdicContinuous := hcont } : GaloisRepAdic R) := by
  classical
  let ρR : GaloisRepAdic R := mkStd R ρu hcont
  show 𝒟 ρR
  have hresR : Function.Surjective (residue R ∘ algebraMap 𝒪 R) := isArtinianTestAlgebra_aux_residue (𝒪 := 𝒪) R
  refine (h𝒟.iff_forall_surjective (inferInstance : IsLocalHom (algebraMap 𝒪 R)) hresR ρR).mpr ?_
  intro B _ _ _ tB q hq hqs
  letI : TopologicalSpace B := ⊥
  haveI : DiscreteTopology B := ⟨rfl⟩
  haveI : IsArtinianRing B := tB.isArtinian
  haveI : IsLocalHom (algebraMap 𝒪 B) := tB.isLocalHom
  haveI : IsTopologicalRing B := inferInstance
  haveI : IsResidueAlgebra 𝒪 B := ⟨by
    have h := tB.residue_surjective
    rwa [IsScalarTower.algebraMap_eq 𝒪 B (ResidueField B), ResidueField.algebraMap_eq, RingHom.coe_comp]⟩
  haveI : IsLocalProartinianAlgebra 𝒪 B := ⟨⟩
  let Bobj : ProartinianCat 𝒪 := ProartinianCat.of 𝒪 B
  haveI : IsArtinianRing Bobj := tB.isArtinian
  haveI := hq
  have hqcont : Continuous q := isContinuous_of_isProartinian_of_isLocalHom (q : R →+* B)
  let qm : R ⟶ Bobj := ⟨⟨q, hqcont⟩⟩
  have hqe : (q : R →+* B) = qm.hom.toRingHom := RingHom.ext fun _ => rfl
  have hqloc : IsLocalHom qm.hom.toRingHom := hqe ▸ hq
  have hcB : StdCont Bobj (mapRepn (Fin 2) _ 𝒪 qm ρu) := stdCont_of_isArtinianRing Bobj _
  have hDstd : 𝒟 (mkStd Bobj (mapRepn (Fin 2) _ 𝒪 qm ρu) hcB) :=
    hρu.2 Bobj qm _ (Pi.basisFun _ _) (toMatrix_mkStd Bobj _ hcB)
  have e1 := isEquiv_baseChangeAlong_mkStd R Bobj qm hqloc ρu hcont hcB
  have e2 := isEquiv_baseChangeAlong_congr hqe hq hqloc ρR
  have tBobj : GaloisRep.IsArtinianTestAlgebra 𝒪 (Bobj : Type) := tB
  exact h𝒟.of_isEquiv tBobj (isEquiv_symm (isEquiv_trans e2 e1)) hDstd
