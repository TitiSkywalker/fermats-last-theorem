module
public import Definitions.Def_CerednikDrinfeld_MumfordGlueCore
public import Definitions.Def_CerednikDrinfeld_SchottkyTreeAction
public import Theorems.Thm_CerednikDrinfeld_FormalOmega_exists_deligneDatum_line_eq_inEdgeChart_of_isNilpotent
public import Theorems.Thm_CerednikDrinfeld_FormalOmega_act_stdVertex_or_isUnit_of_isPullback_of_line_eq_chartERing
public import Theorems.Thm_CerednikDrinfeld_FormalOmega_associated_algEquiv_chartERing_xi_eta_of_isPullback
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_FormalOmega_MumfordGlueCore_exists_isPullback_of_zeta_comp_eq_of_edge_rel
attribute [-instance] CerednikDrinfeld.FormalOmega.DrinfeldDatum.invertible₀ CerednikDrinfeld.FormalOmega.DrinfeldDatum.addCommGroup₁ CerednikDrinfeld.FormalOmega.DrinfeldDatum.invertible₁ CerednikDrinfeld.FormalOmega.DrinfeldDatum.module₀ CerednikDrinfeld.FormalOmega.DrinfeldDatum.module₁ CerednikDrinfeld.FormalOmega.DrinfeldDatum.addCommGroup₀

set_option autoImplicit false
set_option linter.unusedSectionVars false

open scoped TensorProduct MatrixGroups
p2m_open "CategoryTheory AlgebraicGeometry LT.LatticeTree CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_MumfordGlueCore_exists_isPullback_of_zeta_comp_eq_of_edge_rel.CerednikDrinfeld CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_MumfordGlueCore_exists_isPullback_of_zeta_comp_eq_of_edge_rel.CerednikDrinfeld.FormalOmega CerednikDrinfeld.Mumford"

section Kit
namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "FormalOmega.DeligneDatum gl_smul_def scalar_eq_scalarGL scalar_smul_vertex tree BruhatTits.gl_smul_def BruhatTits.scalar_eq_scalarGL BruhatTits.tree BruhatTits.scalar_smul_vertex"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "MumfordGlueCore stdFullLattice stdBasisVec DeligneDatum.pullback DeligneDatum.isPullback_pullback Omega Omega.action latticeBaseChange FullLattice.act actBaseChange DeligneDatum DeligneDatum.ext' DeligneDatum.IsPullback chartVRing chartVRing.ζ chartVRing.isUnit_ζ_pow_sub chartERing chartERing.ξ chartERing.η chartERing.corepEquiv chartERing.corepEquiv_apply_val exists_deligneDatum_line_eq_inEdgeChart_of_isNilpotent associated_algEquiv_chartERing_xi_eta_of_isPullback"
namespace DeligneDatum
p2m_export "CerednikDrinfeld.FormalOmega.DeligneDatum" "InEdgeChart pullback isPullback_pullback map ext' IsPullback mono invertible line mk"
p2m_open "CerednikDrinfeld.FormalOmega.DeligneDatum CerednikDrinfeld.FormalOmega CerednikDrinfeld"

variable {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] {π : 𝒪}
variable {B : Type} [CommRing B] [Algebra 𝒪 B]

theorem isPullback_iff_eq_pullback (g : Matrix.GeneralLinearGroup (Fin 2) K) (d d' : DeligneDatum (K := K) π B) :
    DeligneDatum.IsPullback (K := K) (π := π) B g d d' ↔ d' = DeligneDatum.pullback π B g d := by
  constructor
  · intro h
    exact DeligneDatum.ext' (funext h)
  · rintro rfl
    exact DeligneDatum.isPullback_pullback π B g d

namespace IsPullback

private theorem _root_.CerednikDrinfeld.FormalOmega.DeligneDatum.IsPullback.eq {g : Matrix.GeneralLinearGroup (Fin 2) K} {d d' d'' : DeligneDatum (K := K) π B}
    (h' : DeligneDatum.IsPullback (K := K) (π := π) B g d d') (h'' : DeligneDatum.IsPullback (K := K) (π := π) B g d d'') :
    d' = d'' := by
  rw [(isPullback_iff_eq_pullback g d d').mp h', (isPullback_iff_eq_pullback g d d'').mp h'']

end IsPullback
p2m_export "CerednikDrinfeld.FormalOmega.DeligneDatum" "IsPullback.eq"

theorem pullback_one (d : DeligneDatum (K := K) π B) : DeligneDatum.pullback π B 1 d = d := by
  have h := (Omega.action K π).act_one B d
  change DeligneDatum.pullback π B (1 : Matrix.GeneralLinearGroup (Fin 2) K)⁻¹ d = d at h
  rwa [inv_one] at h

theorem pullback_mul (a b : Matrix.GeneralLinearGroup (Fin 2) K) (d : DeligneDatum (K := K) π B) :
    DeligneDatum.pullback π B (a * b) d = DeligneDatum.pullback π B b (DeligneDatum.pullback π B a d) := by
  have h := (Omega.action K π).act_mul B b⁻¹ a⁻¹ d
  change DeligneDatum.pullback π B (b⁻¹ * a⁻¹)⁻¹ d =
    DeligneDatum.pullback π B b⁻¹⁻¹ (DeligneDatum.pullback π B a⁻¹⁻¹ d) at h
  simp only [inv_inv] at h
  exact h

namespace IsPullback

private theorem _root_.CerednikDrinfeld.FormalOmega.DeligneDatum.IsPullback.trans {a b : Matrix.GeneralLinearGroup (Fin 2) K} {d d' d'' : DeligneDatum (K := K) π B}
    (h₁ : DeligneDatum.IsPullback (K := K) (π := π) B a d d') (h₂ : DeligneDatum.IsPullback (K := K) (π := π) B b d' d'') :
    DeligneDatum.IsPullback (K := K) (π := π) B (a * b) d d'' := by
  rw [isPullback_iff_eq_pullback] at h₁ h₂ ⊢
  rw [h₂, h₁, pullback_mul]

end IsPullback
p2m_export "CerednikDrinfeld.FormalOmega.DeligneDatum" "IsPullback.trans"
namespace IsPullback

private theorem _root_.CerednikDrinfeld.FormalOmega.DeligneDatum.IsPullback.symm {g : Matrix.GeneralLinearGroup (Fin 2) K} {d d' : DeligneDatum (K := K) π B}
    (h : DeligneDatum.IsPullback (K := K) (π := π) B g d d') :
    DeligneDatum.IsPullback (K := K) (π := π) B g⁻¹ d' d := by
  rw [isPullback_iff_eq_pullback] at h ⊢
  rw [h, ← pullback_mul, mul_inv_cancel, pullback_one]

end IsPullback
p2m_export "CerednikDrinfeld.FormalOmega.DeligneDatum" "IsPullback.symm"

end CerednikDrinfeld.FormalOmega.DeligneDatum
end Kit

noncomputable section

namespace ZetaRelGC6
namespace Coord

variable {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] [IsFractionRing 𝒪 K]

def coordFun (w : ↥(stdLattice 𝒪 K)) (i : Fin 2) : 𝒪 := Classical.choose (w.2 i)

theorem algebraMap_coordFun (w : ↥(stdLattice 𝒪 K)) (i : Fin 2) :
    algebraMap 𝒪 K (coordFun w i) = (w : Fin 2 → K) i := Classical.choose_spec (w.2 i)

def coordEquiv : ↥(stdLattice 𝒪 K) ≃ₗ[𝒪] (Fin 2 → 𝒪) where
  toFun := coordFun
  map_add' v w := by
    funext i
    apply IsFractionRing.injective 𝒪 K
    rw [algebraMap_coordFun, Pi.add_apply, map_add, algebraMap_coordFun, algebraMap_coordFun]
    rfl
  map_smul' r w := by
    funext i
    apply IsFractionRing.injective 𝒪 K
    rw [algebraMap_coordFun, RingHom.id_apply, Pi.smul_apply, smul_eq_mul, map_mul, algebraMap_coordFun,
      Submodule.coe_smul, Pi.smul_apply, Algebra.smul_def]
  invFun a := ⟨fun i => algebraMap 𝒪 K (a i), fun i => ⟨a i, rfl⟩⟩
  left_inv w := Subtype.ext (funext fun i => algebraMap_coordFun w i)
  right_inv a := funext fun i => IsFractionRing.injective 𝒪 K (by rw [algebraMap_coordFun])

def stdBasis : Module.Basis (Fin 2) 𝒪 ↥(stdFullLattice (𝒪 := 𝒪) K).1 := Module.Basis.ofEquivFun coordEquiv

variable (B : Type) [CommRing B] [Algebra 𝒪 B]

def tensorBasis : Module.Basis (Fin 2) B (latticeBaseChange 𝒪 K B (stdFullLattice (𝒪 := 𝒪) K)) :=
  Algebra.TensorProduct.basis B stdBasis

private def _root_.ZetaRelGC6.Coord.coord (i : Fin 2) : latticeBaseChange 𝒪 K B (stdFullLattice (𝒪 := 𝒪) K) →ₗ[B] B := (tensorBasis B).coord i

p2m_export "ZetaRelGC6.Coord" "coord"
end ZetaRelGC6.Coord

namespace ZetaRelGC6

variable {r : ℕ} [Fact r.Prime]
  (𝒪 : Type) [CommRing 𝒪] [IsDomain 𝒪] (hdvr : IsDiscreteValuationRing 𝒪)
  (π : 𝒪) (hπ : Irreducible π) (hres : Nat.card (𝒪 ⧸ Ideal.span {π}) = r)
  (K₀ : Type) [Field K₀] [Algebra 𝒪 K₀] [IsFractionRing 𝒪 K₀]
  (g₁ : Matrix.GeneralLinearGroup (Fin 2) K₀) (hg₁ : (g₁ : Matrix (Fin 2) (Fin 2) K₀) = Matrix.diagonal ![algebraMap 𝒪 K₀ π, 1])

variable (N : Subgroup (PGL(2, K₀))) (M : MumfordGlueCore 𝒪 π K₀ r g₁ N)

section Wrev

private def swapO : Matrix.GeneralLinearGroup (Fin 2) 𝒪 :=
  ⟨!![0, 1; 1, 0], !![0, 1; 1, 0], by ext i j; fin_cases i <;> fin_cases j <;> simp, by ext i j; fin_cases i <;> fin_cases j <;> simp⟩

private def swap : Matrix.GeneralLinearGroup (Fin 2) K₀ := Matrix.GeneralLinearGroup.map (algebraMap 𝒪 K₀) (swapO 𝒪)

end Wrev

end ZetaRelGC6

end

open ZetaRelGC6 in
theorem solution
    {r : ℕ} [Fact r.Prime]
    (𝒪 : Type) [CommRing 𝒪] [IsDomain 𝒪] (hdvr : IsDiscreteValuationRing 𝒪)
    (π : 𝒪) (hπ : Irreducible π) (hres : Nat.card (𝒪 ⧸ Ideal.span {π}) = r)
    (K₀ : Type) [Field K₀] [Algebra 𝒪 K₀] [IsFractionRing 𝒪 K₀]
    (g₁ : Matrix.GeneralLinearGroup (Fin 2) K₀) (hg₁ : (g₁ : Matrix (Fin 2) (Fin 2) K₀) = Matrix.diagonal ![algebraMap 𝒪 K₀ π, 1])
    (N : Subgroup (PGL(2, K₀)))
    (hN : IsSchottky (↥N) (BruhatTits.tree 𝒪 K₀))
    (hNtype : N ≤ typePreserving (PGL(2, K₀)) (BruhatTits.tree 𝒪 K₀) (LT.LatticeTree.stdVertex 𝒪 K₀))
    (M : MumfordGlueCore 𝒪 π K₀ r g₁ N) :
    ∀ (n : ℕ) (B : Type) [CommRing B] [IsLocalRing B] [Algebra 𝒪 B]
    (h h' : Matrix.GeneralLinearGroup (Fin 2) K₀) (xq xq' : ((chartERing 𝒪 π r) ⧸ (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (n + 1)})) →ₐ[𝒪] B) (d d' P P' : DeligneDatum (K := K₀) π B),
    (d.line (stdFullLattice K₀) =
          Submodule.span B {((xq.comp (Ideal.Quotient.mkₐ 𝒪 (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (n + 1)}))) (chartERing.ξ 𝒪 π r)) ⊗ₜ[𝒪] stdBasisVec K₀ 0 + (1 : B) ⊗ₜ[𝒪] stdBasisVec K₀ 1} ∧
        d.line (FullLattice.act g₁ (stdFullLattice K₀)) =
          (Submodule.span B {(1 : B) ⊗ₜ[𝒪] stdBasisVec K₀ 0 + ((xq.comp (Ideal.Quotient.mkₐ 𝒪 (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (n + 1)}))) (chartERing.η 𝒪 π r)) ⊗ₜ[𝒪] stdBasisVec K₀ 1}).map
            (actBaseChange B g₁ (stdFullLattice K₀)).toLinearMap ∧
        d.InEdgeChart π (FullLattice.act g₁ (stdFullLattice K₀)) (stdFullLattice K₀)) →
    (d'.line (stdFullLattice K₀) =
          Submodule.span B {((xq'.comp (Ideal.Quotient.mkₐ 𝒪 (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (n + 1)}))) (chartERing.ξ 𝒪 π r)) ⊗ₜ[𝒪] stdBasisVec K₀ 0 + (1 : B) ⊗ₜ[𝒪] stdBasisVec K₀ 1} ∧
        d'.line (FullLattice.act g₁ (stdFullLattice K₀)) =
          (Submodule.span B {(1 : B) ⊗ₜ[𝒪] stdBasisVec K₀ 0 + ((xq'.comp (Ideal.Quotient.mkₐ 𝒪 (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (n + 1)}))) (chartERing.η 𝒪 π r)) ⊗ₜ[𝒪] stdBasisVec K₀ 1}).map
            (actBaseChange B g₁ (stdFullLattice K₀)).toLinearMap ∧
        d'.InEdgeChart π (FullLattice.act g₁ (stdFullLattice K₀)) (stdFullLattice K₀)) →
    DeligneDatum.IsPullback (K := K₀) (π := π) B h⁻¹ d P → DeligneDatum.IsPullback (K := K₀) (π := π) B h'⁻¹ d' P' →
    (∃ g : Matrix.GeneralLinearGroup (Fin 2) K₀, Matrix.ProjGenLinGroup.mk g ∈ N ∧
      ((Vertex.act h' (stdVertex 𝒪 K₀) = Vertex.act (g * h) (stdVertex 𝒪 K₀) ∧ Vertex.act h' (Vertex.act g₁ (stdVertex 𝒪 K₀)) = Vertex.act (g * h) (Vertex.act g₁ (stdVertex 𝒪 K₀))) ∨
        (Vertex.act h' (stdVertex 𝒪 K₀) = Vertex.act (g * h) (Vertex.act g₁ (stdVertex 𝒪 K₀)) ∧ Vertex.act h' (Vertex.act g₁ (stdVertex 𝒪 K₀)) = Vertex.act (g * h) (stdVertex 𝒪 K₀)))) →
    Spec.map (CommRingCat.ofHom xq.toRingHom) ≫ M.ζ h n = Spec.map (CommRingCat.ofHom xq'.toRingHom) ≫ M.ζ h' n →
      ∃ g : Matrix.GeneralLinearGroup (Fin 2) K₀, Matrix.ProjGenLinGroup.mk g ∈ N ∧ DeligneDatum.IsPullback (K := K₀) (π := π) B g⁻¹ P P' := by
  intro n B _ _ _ h h' xq xq' d d' P P' hd hd' hP hP' hedge heq
  obtain ⟨g, hgN, hrel⟩ := hedge
  haveI := hdvr
  haveI := M.ζ_isOpenImmersion h n
  refine ⟨g, hgN, ?_⟩

  have hc : (Vertex.act ((g * h)⁻¹ * h') (stdVertex 𝒪 K₀) = (stdVertex 𝒪 K₀) ∧
        Vertex.act ((g * h)⁻¹ * h') (Vertex.act g₁ (stdVertex 𝒪 K₀)) = (Vertex.act g₁ (stdVertex 𝒪 K₀))) ∨
      (Vertex.act ((g * h)⁻¹ * h') (stdVertex 𝒪 K₀) = (Vertex.act g₁ (stdVertex 𝒪 K₀)) ∧
        Vertex.act ((g * h)⁻¹ * h') (Vertex.act g₁ (stdVertex 𝒪 K₀)) = (stdVertex 𝒪 K₀)) := by
    rcases hrel with ⟨h0, h1⟩ | ⟨h0, h1⟩
    · left
      constructor
      · rw [Vertex.act_mul, h0, ← Vertex.act_mul, inv_mul_cancel, Vertex.act_one]
      · rw [Vertex.act_mul, h1, ← Vertex.act_mul, inv_mul_cancel, Vertex.act_one]
    · right
      constructor
      · rw [Vertex.act_mul, h0, ← Vertex.act_mul, inv_mul_cancel, Vertex.act_one]
      · rw [Vertex.act_mul, h1, ← Vertex.act_mul, inv_mul_cancel, Vertex.act_one]

  have hζ : M.ζ h' n = Spec.map (CommRingCat.ofHom (M.α ((g * h)⁻¹ * h') n).toAlgHom.toRingHom) ≫ M.ζ h n := by
    rw [← M.ζ_inv g h n hgN, ← M.ζ_edge (g * h) ((g * h)⁻¹ * h') n hc, mul_inv_cancel_left]
  have hcomp : CommRingCat.ofHom (xq'.comp (M.α ((g * h)⁻¹ * h') n).toAlgHom).toRingHom =
      CommRingCat.ofHom (M.α ((g * h)⁻¹ * h') n).toAlgHom.toRingHom ≫ CommRingCat.ofHom xq'.toRingHom := rfl
  have hx : xq = xq'.comp (M.α ((g * h)⁻¹ * h') n).toAlgHom := by
    have h1 : Spec.map (CommRingCat.ofHom xq.toRingHom) =
        Spec.map (CommRingCat.ofHom (xq'.comp (M.α ((g * h)⁻¹ * h') n).toAlgHom).toRingHom) := by
      rw [← cancel_mono (M.ζ h n), heq, hζ, hcomp, Spec.map_comp, Category.assoc]
    have h2 := Spec.map_injective h1
    have h3 : xq.toRingHom = (xq'.comp (M.α ((g * h)⁻¹ * h') n).toAlgHom).toRingHom := congrArg CommRingCat.Hom.hom h2
    exact AlgHom.coe_ringHom_injective h3

  have hcd : DeligneDatum.IsPullback (K := K₀) (π := π) B ((g * h)⁻¹ * h')⁻¹ d' d :=
    M.α_spec ((g * h)⁻¹ * h') hc n B xq' d' d hd' (by rw [← hx]; exact hd)
  have := ((hcd.trans hP).symm).trans hP'
  have hgg : ((((g * h)⁻¹ * h')⁻¹ * h⁻¹)⁻¹ * h'⁻¹) = g⁻¹ := by
    group
  rwa [hgg] at this
