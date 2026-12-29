module
public import Mathlib
public import Definitions.Def_ModularCurve_XHOperators
public import Definitions.Def_ModularCurve_XHDRModelAtP
public import Definitions.Def_ModularCurve_JHNeronObjectAtP
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Definitions.Def_AlgebraicGeometry_RepresentsRelSubPic
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroCut
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroGroupCut
public import Definitions.Def_AlgebraicGeometry_RelativePic0DesignationBaseChange
public import Definitions.Def_PDivisibleGroup_Basic
public import Definitions.Def_PDivisibleGroup_Points
public import Definitions.Def_PDivisibleGroup_BaseChange
public import Theorems.Thm_ModularCurve_JHNeronObjectAtP_LevelData_exists_bialgHom_specMap_comp_eq_of_isHom_baseChange_level
public import Theorems.Thm_ModularCurve_specMap_cokernel_comp_levelBaseChange_comp_abq_eq_one_of_finPtsWitness
public import Theorems.Thm_ModularCurve_exists_hopfCokernel_free_finrank_eq_pow_of_finPtsWitness
public import Theorems.Thm_HopfAlgebra_exists_bialgHom_comp_eq_of_injective_baseChange_of_finrank_eq_of_comp_eq_counit
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_exists_bialgHom_levelTorsion_raynaudQuotient_baseChange_spec_comp_eq_of_finPtsWitness
attribute [-instance] MonoidAlgebra.instModuleFiniteOfCartier CartierDual.instCoalgebra CartierDual.instModuleFinite CartierDual.instBialgebra CartierDual.instFunLike CartierDual.instRing CartierDual.instLinearMapClass CartierDual.instCommRing CartierDual.instIsCocomm MonoidAlgebra.instModuleFreeOfCartier CartierDual.instModuleFree CartierDual.instHopfAlgebra CartierDual.instAlgebra CartierDual.instIsCocommViaBialgebra CartierDual.instModuleFreeViaBialgebra CartierDual.instModuleFiniteViaBialgebra HopfAlgebra.HopfKerHopf.instHopfAlgebra HopfAlgebra.HopfKerHopf.instCoalgebra HopfAlgebra.HopfKerHopf.instIsCocomm HopfAlgebra.HopfKerHopf.instBialgebra
attribute [-simp] CartierDual.toDual_ofDual CartierDual.algebraMap_apply CartierDual.antipode_apply CartierDual.one_apply CartierDual.toDual_apply CartierDual.ofDual_toDual CartierDual.ofDual_apply CartierDual.counit_apply CartierDual.map_apply CartierDual.congr_apply CartierDual.congr_symm_apply CartierDual.pairing_apply CartierDual.mapAlgHom_apply CartierDual.mapLinear_apply HopfAlgebra.HopfKerHopf.ι₂_comulK HopfAlgebra.HopfKerHopf.ι₃_tmul HopfAlgebra.HopfKerHopf.counitK_apply HopfAlgebra.HopfKerHopf.coe_antipodeK HopfAlgebra.HopfKerHopf.ι₂_tmul HopfAlgebra.HopfKerHopf.coe_antipode HopfAlgebra.HopfKerHopf.hopfKerVal_apply HopfAlgebra.HopfKerHopf.valL_apply HopfAlgebra.HopfKerHopf.ι₂_comul

set_option autoImplicit false

open scoped TensorProduct MatrixGroups
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian IsLocalRing AlgebraicCurve ModularCurve.XHDRLevel AlgebraicGeometry.RelPicard AlgebraicGeometry.SmoothProperCurve

open IsLocalRing ModularCurve

namespace T1Geom

set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

end T1Geom

namespace T1Geom

set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

section SIGMA

variable {p M : ℕ} [Fact p.Prime] [NeZero M] {H : Subgroup (ZMod M)ˣ} {hpM : p ∣ M}
  {Pl : ValuationSubring (AlgebraicClosure ℚ)}

end SIGMA

section BCLIFT

variable {R : Type} [CommRing R] (K : Type) [CommRing K] [Algebra R K]
  {Y : Scheme.{0}} (f : Y ⟶ Spec (CommRingCat.of R))
  (A₁ : Type) [CommRing A₁] [Algebra R A₁]

noncomputable def bcLift (i₁ : Spec (CommRingCat.of A₁) ⟶ Y)
    (h₁ : i₁ ≫ f = Spec.map (CommRingCat.ofHom (algebraMap R A₁))) :
    Spec (CommRingCat.of (K ⊗[R] A₁)) ⟶ pullback f (Spec.map (CommRingCat.ofHom (algebraMap R K))) :=
  pullback.lift (Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight.toRingHom : A₁ →+* K ⊗[R] A₁)) ≫ i₁)
    (Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeLeftRingHom : K →+* K ⊗[R] A₁)))
    (by
      rw [Category.assoc, h₁, ← Spec.map_comp, ← Spec.map_comp, ← CommRingCat.ofHom_comp, ← CommRingCat.ofHom_comp]
      congr 2
      ext r
      change (1 : K) ⊗ₜ[R] algebraMap R A₁ r = algebraMap R K r ⊗ₜ[R] (1 : A₁)
      rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, TensorProduct.tmul_smul,
        TensorProduct.smul_tmul'])

variable {K f A₁}

@[reassoc (attr := simp)]
theorem bcLift_fst (i₁ : Spec (CommRingCat.of A₁) ⟶ Y) (h₁ : i₁ ≫ f = Spec.map (CommRingCat.ofHom (algebraMap R A₁))) :
    bcLift K f A₁ i₁ h₁ ≫ pullback.fst _ _ =
      Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight.toRingHom : A₁ →+* K ⊗[R] A₁)) ≫ i₁ :=
  pullback.lift_fst _ _ _

@[reassoc (attr := simp)]
theorem bcLift_snd (i₁ : Spec (CommRingCat.of A₁) ⟶ Y) (h₁ : i₁ ≫ f = Spec.map (CommRingCat.ofHom (algebraMap R A₁))) :
    bcLift K f A₁ i₁ h₁ ≫ pullback.snd _ _ =
      Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeLeftRingHom : K →+* K ⊗[R] A₁)) :=
  pullback.lift_snd _ _ _

end BCLIFT

section IB

variable {p M : ℕ} [Fact p.Prime] [NeZero M] {H : Subgroup (ZMod M)ˣ} {hpM : p ∣ M}
  {Pl : ValuationSubring (AlgebraicClosure ℚ)} {hPl : Pl.LiesOverPrime p}
  [CharP (ResidueField ↥Pl) p] [IsAlgClosed (ResidueField ↥Pl)]
  {Λ : JHNeronObjectAtP.LevelData p M H hpM Pl} (O : JHNeronObjectAtP p M H hpM Pl hPl Λ)
  {Rh : Type} [CommRing Rh] [Algebra Rh ↥Pl] (ρh : XHDRLevel.R p →+* Rh)
  {C K₁ : Type} [CommRing C] [CommRing K₁] [Algebra Rh C] [Algebra Rh K₁] (q : C →ₐ[Rh] K₁)
  (ι₁ : Spec (CommRingCat.of C) ⟶ O.G)
  (hιbase₁ : ι₁ ≫ O.g = Spec.map (CommRingCat.ofHom (algebraMap Rh C)) ≫ Spec.map (CommRingCat.ofHom ρh))

end IB

end T1Geom

namespace T1Geom

set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

section CONV

variable {R S L : Type*} [CommRing R] [CommRing S] [CommRing L] [Algebra R S] [Algebra S L] [Algebra R L]
  [IsScalarTower R S L] {C : Type*} [CommRing C] [Bialgebra R C]

private def _root_.T1Geom.resPt (η : S ⊗[R] C →ₐ[S] L) : C →ₐ[R] L := (η.restrictScalars R).comp Algebra.TensorProduct.includeRight

p2m_export "T1Geom" "resPt"
@[scoped simp] theorem resPt_apply (η : S ⊗[R] C →ₐ[S] L) (c : C) : resPt η c = η (1 ⊗ₜ c) := rfl

theorem resPt_convMul (χ χ' : WithConv (S ⊗[R] C →ₐ[S] L)) :
    resPt (χ * χ').ofConv = (WithConv.toConv (resPt χ.ofConv) * WithConv.toConv (resPt χ'.ofConv)).ofConv := by
  apply AlgHom.ext
  intro c
  let 𝓡 := Coalgebra.Repr.arbitrary R c
  have hc : Coalgebra.comul (R := R) c = 𝓡.index.sum fun i => 𝓡.left i ⊗ₜ[R] 𝓡.right i := 𝓡.eq.symm
  simp only [resPt_apply, AlgHom.convMul_def, AlgHom.coe_comp, Function.comp_apply,
    Bialgebra.comulAlgHom_apply, TensorProduct.comul_tmul, CommSemiring.comul_apply, hc, TensorProduct.tmul_sum,
    map_sum, TensorProduct.AlgebraTensorModule.tensorTensorTensorComm_tmul, Algebra.TensorProduct.map_tmul,
    Algebra.TensorProduct.lmul'_apply_tmul, resPt_apply]

end CONV

section QUOT

variable {R L : Type*} [CommRing R] [CommRing L] [Algebra R L]
  {B C K : Type*} [CommRing B] [CommRing C] [CommRing K] [Bialgebra R B] [Bialgebra R C] [Bialgebra R K]
  (ψ : B →ₐc[R] C) (q : C →ₐc[R] K) (hq : Function.Surjective q)
  (hkerq : RingHom.ker (q : C →+* K) = Ideal.map (ψ : B →ₐ[R] C) (RingHom.ker (Bialgebra.counitAlgHom R B)))

end QUOT

end T1Geom
p2m_reactivate "P2MW.S_ModularCurve_exists_bialgHom_levelTorsion_raynaudQuotient_baseChange_spec_comp_eq_of_finPtsWitness.T1Geom"

namespace T1GeomW

open T1Geom

set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

section FRAMEPTSW

variable {p M : ℕ} [Fact p.Prime] [NeZero M] {H : Subgroup (ZMod M)ˣ} {hpM : p ∣ M}
  {Pl : ValuationSubring (AlgebraicClosure ℚ)} {hPl : Pl.LiesOverPrime p}
  [CharP (ResidueField ↥Pl) p] [IsAlgClosed (ResidueField ↥Pl)]
  {Λ : JHNeronObjectAtP.LevelData p M H hpM Pl} (O : JHNeronObjectAtP p M H hpM Pl hPl Λ)
  {Rh : Type} [CommRing Rh] [Algebra Rh (AlgebraicClosure ℚ)] [Algebra Rh ↥Pl]
  [IsScalarTower Rh ↥Pl (AlgebraicClosure ℚ)]
  (ρh : XHDRLevel.R p →+* Rh)
  (hρh : (algebraMap Rh (AlgebraicClosure ℚ)).comp ρh = algebraMap (ModularCurve.XHDRLevel.R p) (AlgebraicClosure ℚ))
  {h : ℕ} (𝒢 : PDivisibleGroup Rh p h) {hB : ℕ} (ℬ : PDivisibleGroup Rh p hB)
  (ψ : ∀ v : ℕ, ℬ.level v →ₐc[Rh] 𝒢.level v)
  (Δ : 𝒢.Points (AlgebraicClosure ℚ) →+ ModularCurve.JH M H)
  (ι : ∀ v : ℕ, Spec (CommRingCat.of (𝒢.level v)) ⟶ O.G)
  (hιbase : ∀ v : ℕ, ι v ≫ O.g = Spec.map (CommRingCat.ofHom (algebraMap Rh (𝒢.level v))) ≫ Spec.map (CommRingCat.ofHom ρh))
  {K₁ : Type} [CommRing K₁] [HopfAlgebra Rh K₁] {w : ℕ} (q : 𝒢.level w →ₐc[Rh] K₁)

variable (hιpts : ∀ (v : ℕ) (x : 𝒢.Point (AlgebraicClosure ℚ) v),
    (O.pts (Δ (𝒢.pointsMkAdd (AlgebraicClosure ℚ) v (Additive.ofMul x)))).1 =
      Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom x : 𝒢.level v →ₐ[Rh] (AlgebraicClosure ℚ)) :
        𝒢.level v →+* (AlgebraicClosure ℚ))) ≫ ι v)
  (hιmul : ∀ (v : ℕ) (B : Type) [CommRing B] [Algebra Rh B] (x y : 𝒢.Point B v)
    (hx : (Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom x : 𝒢.level v →ₐ[Rh] B) : 𝒢.level v →+* B)) ≫ ι v) ≫ O.g =
      (Spec.map (CommRingCat.ofHom (algebraMap Rh B)) ≫ Spec.map (CommRingCat.ofHom ρh)))
    (hy : (Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom y : 𝒢.level v →ₐ[Rh] B) : 𝒢.level v →+* B)) ≫ ι v) ≫ O.g =
      (Spec.map (CommRingCat.ofHom (algebraMap Rh B)) ≫ Spec.map (CommRingCat.ofHom ρh))),
    Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom (x * y) : 𝒢.level v →ₐ[Rh] B) : 𝒢.level v →+* B)) ≫ ι v =
      (O.L.mul (Spec.map (CommRingCat.ofHom (algebraMap Rh B)) ≫ Spec.map (CommRingCat.ofHom ρh)) ⟨_, hx⟩ ⟨_, hy⟩).1)
  (hψker : ∀ (v : ℕ) (x : 𝒢.Point (AlgebraicClosure ℚ) v),
    PDivisibleGroup.Point.ofAlgHom ((PDivisibleGroup.Point.toAlgHom x).comp (ψ v : ℬ.level v →ₐ[Rh] 𝒢.level v)) =
        (1 : ℬ.Point (AlgebraicClosure ℚ) v) ↔
      Δ (𝒢.pointsMkAdd (AlgebraicClosure ℚ) v (Additive.ofMul x)) ∈ O.toricPts (p ^ v))
  (htor : ∀ (v : ℕ) (y : ModularCurve.JH M H), y ∈ O.toricPts (p ^ v) →
    ∃ x : 𝒢.Point (AlgebraicClosure ℚ) v, Δ (𝒢.pointsMkAdd (AlgebraicClosure ℚ) v (Additive.ofMul x)) = y)
  (hq : Function.Surjective q)
  (hkerq : RingHom.ker (q : 𝒢.level w →+* K₁) =
    Ideal.map (ψ w : ℬ.level w →ₐ[Rh] 𝒢.level w) (RingHom.ker (Bialgebra.counitAlgHom Rh (ℬ.level w))))

theorem mul_castOver_val {T : Scheme.{0}} {s₁ s₂ : T ⟶ JZeroNeronObjectAtP.base p} (hs : s₁ = s₂) (a b : SchemeHomOver s₁ O.g) :
    (O.L.mul s₂ (JZeroNeronObjectAtP.castOver hs a) (JZeroNeronObjectAtP.castOver hs b)).1 = (O.L.mul s₁ a b).1 := by
  subst hs
  rfl

end FRAMEPTSW
p2m_reactivate "P2MW.S_ModularCurve_exists_bialgHom_levelTorsion_raynaudQuotient_baseChange_spec_comp_eq_of_finPtsWitness.T1Geom"

end T1GeomW
p2m_reactivate "P2MW.S_ModularCurve_exists_bialgHom_levelTorsion_raynaudQuotient_baseChange_spec_comp_eq_of_finPtsWitness.T1Geom"

namespace N1a

set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

theorem ringHom_eq_of_specMap_comp_eq {A B : Type} [CommRing A] [CommRing B] {Y : Scheme.{0}}
    (ι : Spec (CommRingCat.of A) ⟶ Y) [Mono ι] (f g : A →+* B)
    (h : Spec.map (CommRingCat.ofHom f) ≫ ι = Spec.map (CommRingCat.ofHom g) ≫ ι) : f = g := by
  rw [cancel_mono] at h
  exact congr_arg CommRingCat.Hom.hom (Spec.map_injective h)

theorem specMap_ofHom_comp {X Y Z : Type} [CommRing X] [CommRing Y] [CommRing Z] (f : X →+* Y) (g : Y →+* Z) :
    Spec.map (CommRingCat.ofHom (g.comp f)) = Spec.map (CommRingCat.ofHom g) ≫ Spec.map (CommRingCat.ofHom f) := by
  rw [CommRingCat.ofHom_comp, Spec.map_comp]

section NSMUL

variable {R : Type} [CommRing R] {X : Scheme.{0}} {f : X ⟶ Spec (CommRingCat.of R)} (L : RelativeGroupLaw R f)
  {p h : ℕ} (G : PDivisibleGroup R p h) (w : ℕ)
  (ι : Spec (CommRingCat.of (G.level w)) ⟶ X)
  (hιbase : ι ≫ f = Spec.map (CommRingCat.ofHom (algebraMap R (G.level w))))
  (hιmul : ∀ (B : Type) [CommRing B] [Algebra R B] (x y : G.Point B w)
    (hx : (Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom x : G.level w →ₐ[R] B) : G.level w →+* B)) ≫ ι) ≫ f =
      Spec.map (CommRingCat.ofHom (algebraMap R B)))
    (hy : (Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom y : G.level w →ₐ[R] B) : G.level w →+* B)) ≫ ι) ≫ f =
      Spec.map (CommRingCat.ofHom (algebraMap R B))),
    Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom (x * y) : G.level w →ₐ[R] B) : G.level w →+* B)) ≫ ι =
      (L.mul (Spec.map (CommRingCat.ofHom (algebraMap R B))) ⟨_, hx⟩ ⟨_, hy⟩).1)

end NSMUL
p2m_reactivate "P2MW.S_ModularCurve_exists_bialgHom_levelTorsion_raynaudQuotient_baseChange_spec_comp_eq_of_finPtsWitness.T1Geom"

end N1a
p2m_reactivate "P2MW.S_ModularCurve_exists_bialgHom_levelTorsion_raynaudQuotient_baseChange_spec_comp_eq_of_finPtsWitness.T1Geom"

namespace N1a

section HOMPT

variable {R : Type} [CommRing R] {X : Scheme.{0}} {f : X ⟶ Spec (CommRingCat.of R)} (L : RelativeGroupLaw R f)
  {p h : ℕ} (G : PDivisibleGroup R p h) (w : ℕ)
  (ι : Spec (CommRingCat.of (G.level w)) ⟶ X)
  (hιbase : ι ≫ f = Spec.map (CommRingCat.ofHom (algebraMap R (G.level w))))
  (hιmul : ∀ (B : Type) [CommRing B] [Algebra R B] (x y : G.Point B w)
    (hx : (Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom x : G.level w →ₐ[R] B) : G.level w →+* B)) ≫ ι) ≫ f =
      Spec.map (CommRingCat.ofHom (algebraMap R B)))
    (hy : (Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom y : G.level w →ₐ[R] B) : G.level w →+* B)) ≫ ι) ≫ f =
      Spec.map (CommRingCat.ofHom (algebraMap R B))),
    Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom (x * y) : G.level w →ₐ[R] B) : G.level w →+* B)) ≫ ι =
      (L.mul (Spec.map (CommRingCat.ofHom (algebraMap R B))) ⟨_, hx⟩ ⟨_, hy⟩).1)

include hιbase in

theorem hover {B : Type} [CommRing B] [Algebra R B] (x : G.Point B w) :
    (Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom x : G.level w →ₐ[R] B) : G.level w →+* B)) ≫ ι) ≫ f =
      Spec.map (CommRingCat.ofHom (algebraMap R B)) := by
  rw [Category.assoc, hιbase, ← Spec.map_comp, ← CommRingCat.ofHom_comp]
  congr 2
  exact (PDivisibleGroup.Point.toAlgHom x).comp_algebraMap

include hιbase hιmul in

theorem specMap_one_comp (B : Type) [CommRing B] [Algebra R B] :
    Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom (1 : G.Point B w) : G.level w →ₐ[R] B) : G.level w →+* B)) ≫ ι =
      (L.one (Spec.map (CommRingCat.ofHom (algebraMap R B)))).1 := by
  have h1 := hover G w ι hιbase (1 : G.Point B w)
  have H := hιmul B 1 1 h1 h1
  rw [mul_one] at H
  letI := L.pointGroup (Spec.map (CommRingCat.ofHom (algebraMap R B)))
  have HP : (⟨_, h1⟩ : SchemeHomOver (Spec.map (CommRingCat.ofHom (algebraMap R B))) f) *
      (⟨_, h1⟩ : SchemeHomOver (Spec.map (CommRingCat.ofHom (algebraMap R B))) f) = ⟨_, h1⟩ :=
    Subtype.ext H.symm
  rw [mul_eq_left] at HP
  exact congr_arg Subtype.val HP

end HOMPT
p2m_reactivate "P2MW.S_ModularCurve_exists_bialgHom_levelTorsion_raynaudQuotient_baseChange_spec_comp_eq_of_finPtsWitness.T1Geom"

end N1a
p2m_reactivate "P2MW.S_ModularCurve_exists_bialgHom_levelTorsion_raynaudQuotient_baseChange_spec_comp_eq_of_finPtsWitness.T1Geom"

namespace N1a

section CONV

variable {R : Type} [CommRing R] {p h : ℕ} (G : PDivisibleGroup R p h) (w : ℕ)

end CONV
p2m_reactivate "P2MW.S_ModularCurve_exists_bialgHom_levelTorsion_raynaudQuotient_baseChange_spec_comp_eq_of_finPtsWitness.T1Geom"

end N1a
p2m_reactivate "P2MW.S_ModularCurve_exists_bialgHom_levelTorsion_raynaudQuotient_baseChange_spec_comp_eq_of_finPtsWitness.T1Geom"

namespace N1b

set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

open T1Geom

section HOMIP

variable {p M : ℕ} [Fact p.Prime] [NeZero M] {H : Subgroup (ZMod M)ˣ} {hpM : p ∣ M}
  {Pl : ValuationSubring (AlgebraicClosure ℚ)} {hPl : Pl.LiesOverPrime p}
  [CharP (ResidueField ↥Pl) p] [IsAlgClosed (ResidueField ↥Pl)]
  {Λ : JHNeronObjectAtP.LevelData p M H hpM Pl} (O : JHNeronObjectAtP p M H hpM Pl hPl Λ)
  {Rh : Type} [CommRing Rh] [Algebra Rh (ZMod p)]
  (ρh : XHDRLevel.R p →+* Rh) {h : ℕ} (𝒢 : PDivisibleGroup Rh p h) (v : ℕ)
  (ι : ∀ v : ℕ, Spec (CommRingCat.of (𝒢.level v)) ⟶ O.G)
  (hιbase : ∀ v : ℕ, ι v ≫ O.g = Spec.map (CommRingCat.ofHom (algebraMap Rh (𝒢.level v))) ≫ Spec.map (CommRingCat.ofHom ρh))
  (hιmul : ∀ (v : ℕ) (B : Type) [CommRing B] [Algebra Rh B] (x y : 𝒢.Point B v)
    (hx : (Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom x : 𝒢.level v →ₐ[Rh] B) : 𝒢.level v →+* B)) ≫ ι v) ≫ O.g =
      (Spec.map (CommRingCat.ofHom (algebraMap Rh B)) ≫ Spec.map (CommRingCat.ofHom ρh)))
    (hy : (Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom y : 𝒢.level v →ₐ[Rh] B) : 𝒢.level v →+* B)) ≫ ι v) ≫ O.g =
      (Spec.map (CommRingCat.ofHom (algebraMap Rh B)) ≫ Spec.map (CommRingCat.ofHom ρh))),
    Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom (x * y) : 𝒢.level v →ₐ[Rh] B) : 𝒢.level v →+* B)) ≫ ι v =
      (O.L.mul (Spec.map (CommRingCat.ofHom (algebraMap Rh B)) ≫ Spec.map (CommRingCat.ofHom ρh)) ⟨_, hx⟩ ⟨_, hy⟩).1)
  (σp : Spec (CommRingCat.of (ZMod p)) ⟶ JZeroNeronObjectAtP.base p)
  (hσp : Spec.map (CommRingCat.ofHom (algebraMap Rh (ZMod p))) ≫ Spec.map (CommRingCat.ofHom ρh) = σp)
  (ιp : ∀ v : ℕ, Spec (CommRingCat.of (ZMod p ⊗[Rh] 𝒢.level v)) ⟶ pullback O.g σp)
  (hιp₁ : ∀ v : ℕ, ιp v ≫ pullback.fst O.g σp =
    Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight.toRingHom : 𝒢.level v →+* ZMod p ⊗[Rh] 𝒢.level v)) ≫ ι v)
  (hιp₂ : ∀ v : ℕ, ιp v ≫ pullback.snd O.g σp = Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) (ZMod p ⊗[Rh] 𝒢.level v))))

include hιbase hιmul hσp hιp₁ hιp₂ in

theorem hom_ιp (B : Type) [CommRing B] [Algebra (ZMod p) B] (x y : (𝒢.baseChange (ZMod p)).Point B v)
    (hx : (Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom x : (𝒢.baseChange (ZMod p)).level v →ₐ[ZMod p] B) :
        (𝒢.baseChange (ZMod p)).level v →+* B)) ≫ ιp v) ≫ pullback.snd O.g σp = Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) B)))
    (hy : (Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom y : (𝒢.baseChange (ZMod p)).level v →ₐ[ZMod p] B) :
        (𝒢.baseChange (ZMod p)).level v →+* B)) ≫ ιp v) ≫ pullback.snd O.g σp = Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) B))) :
    Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom (x * y) : (𝒢.baseChange (ZMod p)).level v →ₐ[ZMod p] B) :
        (𝒢.baseChange (ZMod p)).level v →+* B)) ≫ ιp v =
      ((O.L.baseChange σp).mul (Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) B))) ⟨_, hx⟩ ⟨_, hy⟩).1 := by
  letI : Algebra Rh B := ((algebraMap (ZMod p) B).comp (algebraMap Rh (ZMod p))).toAlgebra
  haveI : IsScalarTower Rh (ZMod p) B := IsScalarTower.of_algebraMap_eq fun _ => rfl

  let pt : (𝒢.baseChange (ZMod p)).Point B v → 𝒢.Point B v := fun z =>
    PDivisibleGroup.Point.ofAlgHom (resPt (PDivisibleGroup.Point.toAlgHom z))
  have hpt_mul : pt (x * y) = pt x * pt y := by
    apply PDivisibleGroup.Point.ext; intro a
    exact DFunLike.congr_fun (resPt_convMul (R := Rh) (S := ZMod p) (C := 𝒢.level v) (L := B)
      (WithConv.toConv (PDivisibleGroup.Point.toAlgHom x)) (WithConv.toConv (PDivisibleGroup.Point.toAlgHom y))) a

  have kz : ∀ z : (𝒢.baseChange (ZMod p)).Point B v,
      (Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom z : (𝒢.baseChange (ZMod p)).level v →ₐ[ZMod p] B) :
        (𝒢.baseChange (ZMod p)).level v →+* B)) ≫ ιp v) ≫ pullback.fst O.g σp =
      Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom (pt z) : 𝒢.level v →ₐ[Rh] B) : 𝒢.level v →+* B)) ≫ ι v := by
    intro z
    rw [Category.assoc]
    erw [hιp₁]
    erw [← Spec.map_comp_assoc, ← CommRingCat.ofHom_comp]
    rfl

  have hs : Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) B)) ≫ σp =
      Spec.map (CommRingCat.ofHom (algebraMap Rh B)) ≫ Spec.map (CommRingCat.ofHom ρh) := by
    rw [← hσp, ← Spec.map_comp_assoc, ← CommRingCat.ofHom_comp]
  have hover : ∀ z : (𝒢.baseChange (ZMod p)).Point B v,
      (Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom (pt z) : 𝒢.level v →ₐ[Rh] B) : 𝒢.level v →+* B)) ≫ ι v) ≫ O.g =
      Spec.map (CommRingCat.ofHom (algebraMap Rh B)) ≫ Spec.map (CommRingCat.ofHom ρh) := by
    intro z
    rw [Category.assoc, hιbase, ← Spec.map_comp_assoc, ← CommRingCat.ofHom_comp]
    congr 2
    exact congr_arg _ (PDivisibleGroup.Point.toAlgHom (pt z)).comp_algebraMap
  have H := hιmul v B (pt x) (pt y) (hover x) (hover y)
  rw [← hpt_mul, ← kz (x * y)] at H
  apply pullback.hom_ext
  · rw [H, RelativeGroupLaw.baseChange_mul, RelativeGroupLaw.baseChangePointOfBase_coe, pullback.lift_fst]
    have e1 : (⟨_, hover x⟩ : SchemeHomOver _ O.g) =
        JZeroNeronObjectAtP.castOver hs (RelativeGroupLaw.baseChangePointToBase σp ⟨_, hx⟩) := Subtype.ext (kz x).symm
    have e2 : (⟨_, hover y⟩ : SchemeHomOver _ O.g) =
        JZeroNeronObjectAtP.castOver hs (RelativeGroupLaw.baseChangePointToBase σp ⟨_, hy⟩) := Subtype.ext (kz y).symm
    rw [e1, e2, T1GeomW.mul_castOver_val O hs]
  · rw [RelativeGroupLaw.baseChange_mul, RelativeGroupLaw.baseChangePointOfBase_coe, pullback.lift_snd, Category.assoc]
    erw [hιp₂, ← Spec.map_comp, ← CommRingCat.ofHom_comp]
    congr 2
    exact (PDivisibleGroup.Point.toAlgHom (x * y)).comp_algebraMap

end HOMIP
p2m_reactivate "P2MW.S_ModularCurve_exists_bialgHom_levelTorsion_raynaudQuotient_baseChange_spec_comp_eq_of_finPtsWitness.T1Geom"

end N1b
p2m_reactivate "P2MW.S_ModularCurve_exists_bialgHom_levelTorsion_raynaudQuotient_baseChange_spec_comp_eq_of_finPtsWitness.T1Geom"

open ModularCurve in

theorem solution
    (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) (hpM2 : ¬ p ^ 2 ∣ M)
    (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (Nat.div_dvd_of_dvd hpM) u = 1 → u ∈ H) [NeZero (M / p)]
    (Pl : ValuationSubring (AlgebraicClosure ℚ)) (hPl : Pl.LiesOverPrime p)
    [CharP (ResidueField ↥Pl) p] [IsAlgClosed (ResidueField ↥Pl)]
    (hj : ModularCurve.jqModC ℚ ∈ ModularCurve.qExpFunctionFieldC ℚ (⊤ : Subgroup SL(2, ℤ)))
    (𝔛 : ModularCurve.XHDRModelAtP p M H hpM hj)
    (Λ : ModularCurve.JHNeronObjectAtP.LevelData p M H hpM Pl)
    (O : ModularCurve.JHNeronObjectAtP p M H hpM Pl hPl Λ)
    (hrep : Nonempty (RepresentsRelSubPic (toBase p (ΓM M H) hj) 𝔛.εinf (algEquivZeroCut (toBase p (ΓM M H) hj) 𝔛.εinf) (⟨O.G, O.g, (O.L.one (𝟙 (Spec (CommRingCat.of (R p))))).1, (O.L.one (𝟙 (Spec (CommRingCat.of (R p))))).2⟩ : RelativePic0Designation (R p) (toBase p (ΓM M H) hj))))

    (hrepΛ : Nonempty (RepresentsRelSubPic (toBase p (XHDRLevel.ΓN p M H hpM) hj) (schemeHomOverComp 𝔛.εinf 𝔛.π)
          (algEquivZeroCut (toBase p (XHDRLevel.ΓN p M H hpM) hj) (schemeHomOverComp 𝔛.εinf 𝔛.π)) (⟨Λ.X, Λ.f, (Λ.L.one (𝟙 (Spec (CommRingCat.of (R p))))).1, (Λ.L.one (𝟙 (Spec (CommRingCat.of (R p))))).2⟩ : RelativePic0Designation (R p) (toBase p (XHDRLevel.ΓN p M H hpM) hj))))

    (Rh : Type) [CommRing Rh] [IsDomain Rh] [HenselianLocalRing Rh]
    [Algebra Rh (AlgebraicClosure ℚ)] [FaithfulSMul Rh (AlgebraicClosure ℚ)]
    (hRA : ∀ x : Rh, algebraMap Rh (AlgebraicClosure ℚ) x ∈ Pl)
    (hRloc : ∀ x : Rh, x ∈ maximalIdeal Rh ↔ Pl.valuation (algebraMap Rh (AlgebraicClosure ℚ) x) < 1)
    [IsDiscreteValuationRing Rh]
    [Algebra Rh (ZMod p)]
    (hres : ∀ x : Rh, algebraMap Rh (ZMod p) x = 0 ↔ Pl.valuation (algebraMap Rh (AlgebraicClosure ℚ) x) < 1)
    (S : Set ℕ) (d : (ZMod M)ˣ)
    (hd : ((ZMod.unitsMap (Nat.div_dvd_of_dvd hpM) d : (ZMod (M / p))ˣ) : ZMod (M / p)) = (p : ZMod (M / p)))

    {h : ℕ}
    (𝒢 : PDivisibleGroup Rh p h)
    (Δ : 𝒢.Points (AlgebraicClosure ℚ) →+ ModularCurve.JH M H)
    (e : TateModule p (𝒢.Points (AlgebraicClosure ℚ)) →ₗ[ℤ_[p]] TateModule p (ModularCurve.JH M H))
    (hΔinj : Function.Injective Δ)
    (hΔlev : ∀ (v : ℕ) (y : ModularCurve.JH M H), y ∈ O.finPts (p ^ v) ↔
      ∃ x : 𝒢.Point (AlgebraicClosure ℚ) v, Δ (𝒢.pointsMkAdd (AlgebraicClosure ℚ) v (Additive.ofMul x)) = y)
    (hΔgal : ∀ (τ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (τ' : AlgebraicClosure ℚ ≃ₐ[Rh] AlgebraicClosure ℚ),
      (∀ x : AlgebraicClosure ℚ, τ' x = τ x) →
      ∀ z : 𝒢.Points (AlgebraicClosure ℚ), Δ (τ' • z) = τ • Δ z)
    (hΔhecke : ∀ (S : Set ℕ) (g : CohCarrier.Gen M S), ∃ φ : ∀ v : ℕ, 𝒢.level v →ₐc[Rh] 𝒢.level v,
      (∀ v : ℕ, (𝒢.transition v).comp (φ (v + 1)) = (φ v).comp (𝒢.transition v)) ∧
      ∀ (v : ℕ) (x : 𝒢.Point (AlgebraicClosure ℚ) v),
        Δ (𝒢.pointsMkAdd (AlgebraicClosure ℚ) v (Additive.ofMul (PDivisibleGroup.Point.ofAlgHom
          ((PDivisibleGroup.Point.toAlgHom x).comp (φ v : 𝒢.level v →ₐ[Rh] 𝒢.level v))))) =
          ModularCurve.genOpH M H S g (Δ (𝒢.pointsMkAdd (AlgebraicClosure ℚ) v (Additive.ofMul x))))
    (he : ∀ (x : TateModule p (𝒢.Points (AlgebraicClosure ℚ))) (n : ℕ),
      ((e x : TateModule p (ModularCurve.JH M H)) : ℕ → ModularCurve.JH M H) n =
        Δ ((x : ℕ → 𝒢.Points (AlgebraicClosure ℚ)) n))
    (heinj : Function.Injective e)
    (herange : ∀ y : TateModule p (ModularCurve.JH M H), y ∈ LinearMap.range e ↔
      ∀ n : ℕ, (y : ℕ → ModularCurve.JH M H) n ∈ O.finPts (p ^ n))
    (hegal : ∀ (τ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (τ' : AlgebraicClosure ℚ ≃ₐ[Rh] AlgebraicClosure ℚ),
      (∀ x : AlgebraicClosure ℚ, τ' x = τ x) →
      ∀ x : TateModule p (𝒢.Points (AlgebraicClosure ℚ)),
        e (𝒢.tateModuleRep (AlgebraicClosure ℚ) τ' x) = ModularCurve.JH.tateGaloisRep M H p τ (e x))
    (hsat : ∀ y : TateModule p (ModularCurve.JH M H), (p : ℤ_[p]) • y ∈ LinearMap.range e → y ∈ LinearMap.range e)
    (hcoker : Nonempty ((TateModule p (ModularCurve.JH M H) ⧸ LinearMap.range e) ≃ₗ[ℤ_[p]] (Fin O.toricRank → ℤ_[p])))
    (htor : ∀ (v : ℕ) (y : ModularCurve.JH M H), y ∈ O.toricPts (p ^ v) →
      ∃ x : 𝒢.Point (AlgebraicClosure ℚ) v, Δ (𝒢.pointsMkAdd (AlgebraicClosure ℚ) v (Additive.ofMul x)) = y)
    {hB : ℕ}
    (ℬ : PDivisibleGroup Rh p hB)
    (ψ : ∀ v : ℕ, ℬ.level v →ₐc[Rh] 𝒢.level v)
    {h' : ℕ}
    (hhB : h = O.toricRank + hB)
    (hhB2 : hB = 2 * h')
    (hψt : ∀ v : ℕ, (𝒢.transition v).comp (ψ (v + 1)) = (ψ v).comp (ℬ.transition v))
    (hψker : ∀ (v : ℕ) (x : 𝒢.Point (AlgebraicClosure ℚ) v),
      PDivisibleGroup.Point.ofAlgHom ((PDivisibleGroup.Point.toAlgHom x).comp (ψ v : ℬ.level v →ₐ[Rh] 𝒢.level v)) =
          (1 : ℬ.Point (AlgebraicClosure ℚ) v) ↔
        Δ (𝒢.pointsMkAdd (AlgebraicClosure ℚ) v (Additive.ofMul x)) ∈ O.toricPts (p ^ v))
    (hψsurj : ∀ (v : ℕ) (b : ℬ.Point (AlgebraicClosure ℚ) v), ∃ x : 𝒢.Point (AlgebraicClosure ℚ) v,
      PDivisibleGroup.Point.ofAlgHom ((PDivisibleGroup.Point.toAlgHom x).comp (ψ v : ℬ.level v →ₐ[Rh] 𝒢.level v)) = b)
    (hψred : ∀ (v : ℕ) (x : 𝒢.Point (AlgebraicClosure ℚ) v),
      (∀ a : ℬ.level v, Pl.valuation (PDivisibleGroup.Point.toAlgHom (PDivisibleGroup.Point.ofAlgHom ((PDivisibleGroup.Point.toAlgHom x).comp (ψ v : ℬ.level v →ₐ[Rh] 𝒢.level v))) a -
          algebraMap Rh (AlgebraicClosure ℚ) (Coalgebra.counit a)) < 1) →
      (∀ a : 𝒢.level v, Pl.valuation (PDivisibleGroup.Point.toAlgHom x a -
          algebraMap Rh (AlgebraicClosure ℚ) (Coalgebra.counit a)) < 1))
    (hperiod : ∀ (v : ℕ), ∀ σ ∈ Pl.inertiaSubgroupIn ℚ,
      ∀ z ∈ AlgebraicCurve.Pic0.torsion (AlgebraicClosure ℚ) (ModularCurve.xHFunctionFieldBar M H) (p ^ v),
      ∀ y : 𝒢.Point (AlgebraicClosure ℚ) v,
        Δ (𝒢.pointsMkAdd (AlgebraicClosure ℚ) v (Additive.ofMul y)) = σ • z - z →
        (∀ a : ℬ.level v, Pl.valuation (PDivisibleGroup.Point.toAlgHom (PDivisibleGroup.Point.ofAlgHom ((PDivisibleGroup.Point.toAlgHom y).comp (ψ v : ℬ.level v →ₐ[Rh] 𝒢.level v))) a -
          algebraMap Rh (AlgebraicClosure ℚ) (Coalgebra.counit a)) < 1))
    (ρh : ModularCurve.XHDRLevel.R p →+* Rh)
    (ι : ∀ v : ℕ, Spec (CommRingCat.of (𝒢.level v)) ⟶ O.G)
    (hρh : (algebraMap Rh (AlgebraicClosure ℚ)).comp ρh = algebraMap (ModularCurve.XHDRLevel.R p) (AlgebraicClosure ℚ))
    (hιbase : ∀ v : ℕ, ι v ≫ O.g = Spec.map (CommRingCat.ofHom (algebraMap Rh (𝒢.level v))) ≫ Spec.map (CommRingCat.ofHom ρh))
    (hιcl : ∀ (v : ℕ) (h1 : ι v ≫ O.g = Spec.map (CommRingCat.ofHom (algebraMap Rh (𝒢.level v))) ≫ Spec.map (CommRingCat.ofHom ρh)),
      IsClosedImmersion (pullback.lift (f := O.g) (g := Spec.map (CommRingCat.ofHom ρh)) (ι v)
        (Spec.map (CommRingCat.ofHom (algebraMap Rh (𝒢.level v)))) h1))
    (hιp : ∀ v : ℕ, ι v ≫ O.L.schemeNsmul (p ^ v) = (ι v ≫ O.g) ≫ (O.L.one (𝟙 (ModularCurve.JZeroNeronObjectAtP.base p))).1)
    (hιpts : ∀ (v : ℕ) (x : 𝒢.Point (AlgebraicClosure ℚ) v),
      (O.pts (Δ (𝒢.pointsMkAdd (AlgebraicClosure ℚ) v (Additive.ofMul x)))).1 =
        Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom x : 𝒢.level v →ₐ[Rh] (AlgebraicClosure ℚ)) : 𝒢.level v →+* (AlgebraicClosure ℚ))) ≫ ι v)
    (hιmul : ∀ (v : ℕ) (B : Type) [CommRing B] [Algebra Rh B] (x y : 𝒢.Point B v)
      (hx : (Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom x : 𝒢.level v →ₐ[Rh] B) : 𝒢.level v →+* B)) ≫ ι v) ≫ O.g = (Spec.map (CommRingCat.ofHom (algebraMap Rh B)) ≫ Spec.map (CommRingCat.ofHom ρh)))
      (hy : (Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom y : 𝒢.level v →ₐ[Rh] B) : 𝒢.level v →+* B)) ≫ ι v) ≫ O.g = (Spec.map (CommRingCat.ofHom (algebraMap Rh B)) ≫ Spec.map (CommRingCat.ofHom ρh))),
      Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom (x * y) : 𝒢.level v →ₐ[Rh] B) : 𝒢.level v →+* B)) ≫ ι v =
        (O.L.mul (Spec.map (CommRingCat.ofHom (algebraMap Rh B)) ≫ Spec.map (CommRingCat.ofHom ρh)) ⟨_, hx⟩ ⟨_, hy⟩).1)
    (hιt : ∀ v : ℕ, Spec.map (CommRingCat.ofHom (𝒢.transition v : 𝒢.level (v + 1) →+* 𝒢.level v)) ≫ ι (v + 1) = ι v)
    (hιhecke : ∀ (S : Set ℕ) (g : CohCarrier.Gen M S), ∃ φ : ∀ v : ℕ, 𝒢.level v →ₐc[Rh] 𝒢.level v,
      (∀ v : ℕ, (𝒢.transition v).comp (φ (v + 1)) = (φ v).comp (𝒢.transition v)) ∧
      (∀ v : ℕ, Spec.map (CommRingCat.ofHom (φ v : 𝒢.level v →+* 𝒢.level v)) ≫ ι v = ι v ≫ (O.hecke S g).1) ∧
      ∀ (v : ℕ) (x : 𝒢.Point (AlgebraicClosure ℚ) v),
        Δ (𝒢.pointsMkAdd (AlgebraicClosure ℚ) v (Additive.ofMul (PDivisibleGroup.Point.ofAlgHom
          ((PDivisibleGroup.Point.toAlgHom x).comp (φ v : 𝒢.level v →ₐ[Rh] 𝒢.level v))))) =
          ModularCurve.genOpH M H S g (Δ (𝒢.pointsMkAdd (AlgebraicClosure ℚ) v (Additive.ofMul x))))
    (hιfin : ∀ (v : ℕ)
      (h3 : ι v ≫ O.L.schemeNsmul (p ^ v) = (ι v ≫ O.g) ≫ (O.L.one (𝟙 (ModularCurve.JZeroNeronObjectAtP.base p))).1)
      (h4 : pullback.lift (f := O.L.schemeNsmul (p ^ v)) (g := (O.L.one (𝟙 (ModularCurve.JZeroNeronObjectAtP.base p))).1) (ι v) (ι v ≫ O.g) h3 ≫
          (pullback.fst (O.L.schemeNsmul (p ^ v)) ((O.L.one (𝟙 (ModularCurve.JZeroNeronObjectAtP.base p))).1) ≫ O.g) =
        Spec.map (CommRingCat.ofHom (algebraMap Rh (𝒢.level v))) ≫ Spec.map (CommRingCat.ofHom ρh)),
      let jv := pullback.lift
        (f := pullback.fst (O.L.schemeNsmul (p ^ v)) ((O.L.one (𝟙 (ModularCurve.JZeroNeronObjectAtP.base p))).1) ≫ O.g)
        (g := Spec.map (CommRingCat.ofHom ρh))
        (pullback.lift (f := O.L.schemeNsmul (p ^ v)) (g := (O.L.one (𝟙 (ModularCurve.JZeroNeronObjectAtP.base p))).1) (ι v) (ι v ≫ O.g) h3)
        (Spec.map (CommRingCat.ofHom (algebraMap Rh (𝒢.level v)))) h4
      IsOpenImmersion jv ∧ IsClosedImmersion jv ∧
      ∀ x : ↥(Limits.pullback (pullback.fst (O.L.schemeNsmul (p ^ v)) ((O.L.one (𝟙 (ModularCurve.JZeroNeronObjectAtP.base p))).1) ≫ O.g)
              (Spec.map (CommRingCat.ofHom ρh))),
        (pullback.snd (pullback.fst (O.L.schemeNsmul (p ^ v)) ((O.L.one (𝟙 (ModularCurve.JZeroNeronObjectAtP.base p))).1) ≫ O.g)
            (Spec.map (CommRingCat.ofHom ρh))).base x = IsLocalRing.closedPoint Rh →
          x ∈ Set.range jv.base)

    (σp : Spec (CommRingCat.of (ZMod p)) ⟶ ModularCurve.JZeroNeronObjectAtP.base p)
    (hσp : Spec.map (CommRingCat.ofHom (algebraMap Rh (ZMod p))) ≫ Spec.map (CommRingCat.ofHom ρh) = σp)
    (ιp : ∀ v : ℕ, Spec (CommRingCat.of (ZMod p ⊗[Rh] 𝒢.level v)) ⟶ pullback O.g σp)
    (hιp₁ : ∀ v : ℕ, ιp v ≫ pullback.fst O.g σp =
      Spec.map (CommRingCat.ofHom (Algebra.TensorProduct.includeRight.toRingHom : 𝒢.level v →+* ZMod p ⊗[Rh] 𝒢.level v)) ≫ ι v)
    (hιp₂ : ∀ v : ℕ, ιp v ≫ pullback.snd O.g σp = Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) (ZMod p ⊗[Rh] 𝒢.level v))))
    (q : Fin 2 → NeronModelInfra.SchemeHomOver (RelativeGroupLaw.baseChangeStr σp O.g) (RelativeGroupLaw.baseChangeStr σp Λ.f))

    [Algebra (ZMod p) (ResidueField ↥Pl)]
    (hfac : Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) (ResidueField ↥Pl))) ≫ σp = ModularCurve.JZeroNeronObjectAtP.resPt Pl ≫ Λ.σA)
    (hqmul : ∀ (i : Fin 2) {T : Scheme.{0}} (s : T ⟶ Spec (CommRingCat.of (ZMod p)))
        (x y : NeronModelInfra.SchemeHomOver s (RelativeGroupLaw.baseChangeStr σp O.g)),
        NeronModelInfra.schemeHomOverComp ((O.L.baseChange σp).mul s x y) (q i) =
          (Λ.L.baseChange σp).mul s (NeronModelInfra.schemeHomOverComp x (q i)) (NeronModelInfra.schemeHomOverComp y (q i)))
    (hqbc : ∀ i : Fin 2,
        (O.abqFibre i).1 ≫ pullback.map Λ.f (ModularCurve.JZeroNeronObjectAtP.resPt Pl ≫ Λ.σA) Λ.f σp (𝟙 _)
            (Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) (ResidueField ↥Pl)))) (𝟙 _)
            (by rw [Category.comp_id, Category.id_comp]) (by rw [Category.comp_id]; exact hfac.symm) =
          pullback.map O.g (ModularCurve.JZeroNeronObjectAtP.resPt Pl ≫ Λ.σA) O.g σp (𝟙 _)
            (Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) (ResidueField ↥Pl)))) (𝟙 _)
            (by rw [Category.comp_id, Category.id_comp]) (by rw [Category.comp_id]; exact hfac.symm) ≫ (q i).1)

    (hjB : ∀ v, Function.Injective (Bialgebra.TensorProduct.map (BialgHom.id (ZMod p) (ZMod p)) (ψ v)))

    {hΛ : ℕ} (𝒜 : PDivisibleGroup (ModularCurve.JZeroNeronObjectAtP.baseRing p) p hΛ)

    (hBΛ : hB = 2 * hΛ)
    [Algebra (ModularCurve.JZeroNeronObjectAtP.baseRing p) (ZMod p)]
    (hσp' : σp = Spec.map (CommRingCat.ofHom (algebraMap (ModularCurve.JZeroNeronObjectAtP.baseRing p) (ZMod p))))
    (ι' : ∀ v : ℕ, Spec (CommRingCat.of ((𝒜.baseChange (ZMod p)).level v)) ⟶ pullback Λ.f σp)
    (hι'base : ∀ v : ℕ, ι' v ≫ pullback.snd Λ.f σp = Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) ((𝒜.baseChange (ZMod p)).level v))))
    (hι'cl : ∀ v : ℕ, IsClosedImmersion (ι' v))
    (hι'p : ∀ (v : ℕ), ∃ h3 : ι' v ≫ (Λ.L.baseChange σp).schemeNsmul (p ^ v) =
          (ι' v ≫ pullback.snd Λ.f σp) ≫ ((Λ.L.baseChange σp).one (𝟙 (Spec (CommRingCat.of (ZMod p))))).1,
      IsIso (pullback.lift (f := (Λ.L.baseChange σp).schemeNsmul (p ^ v)) (g := ((Λ.L.baseChange σp).one (𝟙 (Spec (CommRingCat.of (ZMod p))))).1)
        (ι' v) (ι' v ≫ pullback.snd Λ.f σp) h3))

    (hι'mul : ∀ (v : ℕ) (B : Type) [CommRing B] [Algebra (ZMod p) B] (x y : (𝒜.baseChange (ZMod p)).Point B v)
      (hx : (Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom x : (𝒜.baseChange (ZMod p)).level v →ₐ[ZMod p] B) : (𝒜.baseChange (ZMod p)).level v →+* B)) ≫ ι' v) ≫ pullback.snd Λ.f σp =
        Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) B)))
      (hy : (Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom y : (𝒜.baseChange (ZMod p)).level v →ₐ[ZMod p] B) : (𝒜.baseChange (ZMod p)).level v →+* B)) ≫ ι' v) ≫ pullback.snd Λ.f σp =
        Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) B))),
      Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom (x * y) : (𝒜.baseChange (ZMod p)).level v →ₐ[ZMod p] B) : (𝒜.baseChange (ZMod p)).level v →+* B)) ≫ ι' v =
        ((Λ.L.baseChange σp).mul (Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) B))) ⟨_, hx⟩ ⟨_, hy⟩).1)

    (hι't : ∀ v : ℕ, Spec.map (CommRingCat.ofHom
        ((𝒜.baseChange (ZMod p)).transition v : (𝒜.baseChange (ZMod p)).level (v + 1) →+* (𝒜.baseChange (ZMod p)).level v)) ≫ ι' (v + 1) = ι' v)
    :
    ∀ v : ℕ, ∃ (r : Fin 2 → (Spec (CommRingCat.of ((ℬ.baseChange (ZMod p)).level v)) ⟶ pullback Λ.f σp)) (ρ : Fin 2 → ((𝒜.baseChange (ZMod p)).level v →ₐc[ZMod p] (ℬ.baseChange (ZMod p)).level v)),

      (∀ i : Fin 2, Spec.map (CommRingCat.ofHom
          (Bialgebra.TensorProduct.map (BialgHom.id (ZMod p) (ZMod p)) (ψ v) : ZMod p ⊗[Rh] ℬ.level v →+* ZMod p ⊗[Rh] 𝒢.level v)) ≫ r i = ιp v ≫ (q i).1) ∧

      (∀ i : Fin 2, Spec.map (CommRingCat.ofHom (ρ i : (𝒜.baseChange (ZMod p)).level v →+* (ℬ.baseChange (ZMod p)).level v)) ≫ ι' v = r i) := by
  intro v
  classical
  haveI : Mono (ι' v) := by haveI := hι'cl v; infer_instance

  obtain ⟨K, _, _, _, _, qK, hqK, hkerK, hrankK⟩ :=
    ModularCurve.exists_hopfCokernel_free_finrank_eq_pow_of_finPtsWitness p M H hpM hpM2 hHp Pl hPl hj 𝔛 Λ O hrep hrepΛ Rh hRA hRloc hres S d
      hd 𝒢 Δ e hΔinj hΔlev hΔgal hΔhecke he heinj herange hegal hsat hcoker htor ℬ ψ hhB hhB2 hψt hψker hψsurj hψred hperiod ρh ι hρh hιbase
      hιcl hιp hιpts hιmul hιt hιhecke hιfin σp hσp ιp hιp₁ hιp₂ q hfac hqmul hqbc hjB 𝒜 hBΛ hσp' ι' hι'base hι'cl hι'p hι'mul hι't v

  have hq2 : ∀ i, (q i).1 ≫ pullback.snd Λ.f σp = pullback.snd O.g σp := fun i => (q i).2
  have hφbase : ∀ i, (ιp v ≫ (q i).1) ≫ pullback.snd Λ.f σp =
      Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) (ZMod p ⊗[Rh] 𝒢.level v))) := fun i => by
    rw [Category.assoc, hq2]; exact hιp₂ v
  have hφmul : ∀ (i : Fin 2) (B : Type) [CommRing B] [Algebra (ZMod p) B] (x y : (𝒢.baseChange (ZMod p)).Point B v)
      (hx : (Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom x : (𝒢.baseChange (ZMod p)).level v →ₐ[ZMod p] B) :
          (𝒢.baseChange (ZMod p)).level v →+* B)) ≫ (ιp v ≫ (q i).1)) ≫ pullback.snd Λ.f σp =
        Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) B)))
      (hy : (Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom y : (𝒢.baseChange (ZMod p)).level v →ₐ[ZMod p] B) :
          (𝒢.baseChange (ZMod p)).level v →+* B)) ≫ (ιp v ≫ (q i).1)) ≫ pullback.snd Λ.f σp =
        Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) B))),
      Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom (x * y) : (𝒢.baseChange (ZMod p)).level v →ₐ[ZMod p] B) :
          (𝒢.baseChange (ZMod p)).level v →+* B)) ≫ (ιp v ≫ (q i).1) =
        ((Λ.L.baseChange σp).mul (Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) B))) ⟨_, hx⟩ ⟨_, hy⟩).1 := by
    intro i B _ _ x y hx hy
    have hx' : (Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom x : (𝒢.baseChange (ZMod p)).level v →ₐ[ZMod p] B) :
        (𝒢.baseChange (ZMod p)).level v →+* B)) ≫ ιp v) ≫ pullback.snd O.g σp = Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) B)) := by
      rw [← hx, Category.assoc, Category.assoc, Category.assoc, hq2]
    have hy' : (Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom y : (𝒢.baseChange (ZMod p)).level v →ₐ[ZMod p] B) :
        (𝒢.baseChange (ZMod p)).level v →+* B)) ≫ ιp v) ≫ pullback.snd O.g σp = Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) B)) := by
      rw [← hy, Category.assoc, Category.assoc, Category.assoc, hq2]
    have H1 := N1b.hom_ιp O ρh 𝒢 v ι hιbase hιmul σp hσp ιp hιp₁ hιp₂ B x y hx' hy'
    rw [← Category.assoc, H1]
    have H2 := congr_arg Subtype.val (hqmul i (Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) B))) ⟨_, hx'⟩ ⟨_, hy'⟩)
    rw [NeronModelInfra.schemeHomOverComp_coe] at H2
    rw [H2]
    congr 2 <;> exact Subtype.ext (Category.assoc _ _ _)

  have hrk : Module.finrank Rh (ℬ.level v) * Module.finrank Rh K = Module.finrank Rh (𝒢.level v) := by
    rw [ℬ.finrank_level, hrankK, 𝒢.finrank_level, ← pow_add, hhB]; ring_nf
  have main : ∀ i : Fin 2, ∃ ρ : (𝒜.baseChange (ZMod p)).level v →ₐc[ZMod p] ZMod p ⊗[Rh] ℬ.level v,
      Spec.map (CommRingCat.ofHom (Bialgebra.TensorProduct.map (BialgHom.id (ZMod p) (ZMod p)) (ψ v) :
        ZMod p ⊗[Rh] ℬ.level v →+* ZMod p ⊗[Rh] 𝒢.level v)) ≫
        Spec.map (CommRingCat.ofHom (ρ : (𝒜.baseChange (ZMod p)).level v →+* ZMod p ⊗[Rh] ℬ.level v)) ≫ ι' v =
      ιp v ≫ (q i).1 := by
    intro i
    obtain ⟨ρt, hρt⟩ :=
      ModularCurve.JHNeronObjectAtP.LevelData.exists_bialgHom_specMap_comp_eq_of_isHom_baseChange_level p M H hpM Pl Λ σp 𝒜 ι' hι'base
        hι'cl hι'p hι'mul Rh 𝒢 v (ιp v ≫ (q i).1) (hφbase i) (hφmul i)
    have hkill := ModularCurve.specMap_cokernel_comp_levelBaseChange_comp_abq_eq_one_of_finPtsWitness p M H hpM hpM2 hHp Pl hPl hj 𝔛 Λ O
      hrep hrepΛ Rh hRA hRloc hres S d hd 𝒢 Δ e hΔinj hΔlev hΔgal hΔhecke he heinj herange hegal hsat hcoker htor ℬ ψ hhB hhB2 hψt hψker
      hψsurj hψred hperiod ρh ι hρh hιbase hιcl hιp hιpts hιmul hιt hιhecke hιfin σp hσp ιp hιp₁ hιp₂ q hfac hqmul hqbc hjB 𝒜 hBΛ hσp' ι'
      hι'base hι'cl hι'p hι'mul hι't v K qK hqK hkerK i

    have hunit := N1a.specMap_one_comp (Λ.L.baseChange σp) (𝒜.baseChange (ZMod p)) v (ι' v) (hι'base v) (hι'mul v) (ZMod p ⊗[Rh] K)
    have hsK : (Spec.map (CommRingCat.ofHom (Bialgebra.TensorProduct.map (BialgHom.id (ZMod p) (ZMod p)) qK :
        ZMod p ⊗[Rh] 𝒢.level v →+* ZMod p ⊗[Rh] K)) ≫ ιp v ≫ (q i).1) ≫ pullback.snd Λ.f σp =
        Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) (ZMod p ⊗[Rh] K))) := by
      rw [Category.assoc]
      erw [hφbase i, ← Spec.map_comp, ← CommRingCat.ofHom_comp]
      congr 2
      exact (Bialgebra.TensorProduct.map (BialgHom.id (ZMod p) (ZMod p)) qK :
        ZMod p ⊗[Rh] 𝒢.level v →ₐ[ZMod p] ZMod p ⊗[Rh] K).comp_algebraMap
    rw [hsK] at hkill
    have h1n := (Λ.L.baseChange σp).one_natural (𝟙 _) (Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) (ZMod p ⊗[Rh] K))))
      (Spec.map (CommRingCat.ofHom (algebraMap (ZMod p) (ZMod p ⊗[Rh] K)))) (Category.comp_id _)
    have h1n' := congr_arg Subtype.val h1n
    rw [GoodReductionJacobian.schemeHomOverComp_coe] at h1n'
    rw [h1n', ← hunit, ← hρt] at hkill
    have hkill2 : Spec.map (CommRingCat.ofHom ((Bialgebra.TensorProduct.map (BialgHom.id (ZMod p) (ZMod p)) qK :
        ZMod p ⊗[Rh] 𝒢.level v →+* ZMod p ⊗[Rh] K).comp
          (ρt : (𝒜.baseChange (ZMod p)).level v →+* (𝒢.baseChange (ZMod p)).level v))) ≫ ι' v =
        Spec.map (CommRingCat.ofHom ((PDivisibleGroup.Point.toAlgHom (1 : (𝒜.baseChange (ZMod p)).Point (ZMod p ⊗[Rh] K) v) :
          (𝒜.baseChange (ZMod p)).level v →ₐ[ZMod p] ZMod p ⊗[Rh] K) : (𝒜.baseChange (ZMod p)).level v →+* ZMod p ⊗[Rh] K)) ≫ ι' v := by
      rw [N1a.specMap_ofHom_comp, Category.assoc]
      exact hkill
    have hring := N1a.ringHom_eq_of_specMap_comp_eq (ι' v) _ _ hkill2
    have hf : ((Bialgebra.TensorProduct.map (BialgHom.id (ZMod p) (ZMod p)) qK).comp ρt :
        (𝒜.baseChange (ZMod p)).level v →ₐ[ZMod p] ZMod p ⊗[Rh] K) =
        (Algebra.ofId (ZMod p) (ZMod p ⊗[Rh] K)).comp (Bialgebra.counitAlgHom (ZMod p) ((𝒜.baseChange (ZMod p)).level v)) := by
      apply AlgHom.coe_ringHom_injective
      convert hring using 1
      rfl
      rfl
    obtain ⟨g, hg⟩ := HopfAlgebra.exists_bialgHom_comp_eq_of_injective_baseChange_of_finrank_eq_of_comp_eq_counit (ψ v) qK hqK hkerK hrk
      (ZMod p) (hjB v) ρt hf
    refine ⟨g, ?_⟩
    have e3 : Spec.map (CommRingCat.ofHom ((Bialgebra.TensorProduct.map (BialgHom.id (ZMod p) (ZMod p)) (ψ v) :
        ZMod p ⊗[Rh] ℬ.level v →+* ZMod p ⊗[Rh] 𝒢.level v).comp
          (g : (𝒜.baseChange (ZMod p)).level v →+* ZMod p ⊗[Rh] ℬ.level v))) =
        Spec.map (CommRingCat.ofHom (Bialgebra.TensorProduct.map (BialgHom.id (ZMod p) (ZMod p)) (ψ v) :
          ZMod p ⊗[Rh] ℬ.level v →+* ZMod p ⊗[Rh] 𝒢.level v)) ≫
          Spec.map (CommRingCat.ofHom (g : (𝒜.baseChange (ZMod p)).level v →+* ZMod p ⊗[Rh] ℬ.level v)) := by
      rw [CommRingCat.ofHom_comp, Spec.map_comp]
    rw [← hρt, ← hg, ← Category.assoc, ← e3]
    rfl
  choose ρ hρ using main
  exact ⟨fun i => Spec.map (CommRingCat.ofHom (ρ i : (𝒜.baseChange (ZMod p)).level v →+* ZMod p ⊗[Rh] ℬ.level v)) ≫ ι' v,
    ρ, fun i => hρ i, fun i => rfl⟩
