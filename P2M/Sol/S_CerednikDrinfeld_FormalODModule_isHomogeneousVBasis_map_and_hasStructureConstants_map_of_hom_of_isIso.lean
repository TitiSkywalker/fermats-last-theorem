module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_MvFormalGroup_CartierModule
public import Definitions.Def_MvFormalGroup_CartierModuleHomothety
public import Definitions.Def_MvFormalGroup_CartierModuleWittAction
public import Definitions.Def_MvFormalGroup_CartierModuleIntVerschiebung
public import Definitions.Def_MvFormalGroup_CartierModuleBaseChange
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import Definitions.Def_CerednikDrinfeld_CartierGradedPiece
public import Definitions.Def_CerednikDrinfeld_CartierStructureConstants
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_FormalODModule_isHomogeneousVBasis_map_and_hasStructureConstants_map_of_hom_of_isIso

set_option autoImplicit false

universe u

namespace DDTr
open CerednikDrinfeld CerednikDrinfeld.SpecialFormal
open scoped Matrix

section Generic
variable {q : ℕ} [Fact q.Prime]
variable {B : Type u} [CommRing B] {B' : Type u} [CommRing B']

open MvPowerSeries in
theorem linearPart_comp (ψ φ : Series B) (hφ : ∀ i, constantCoeff (φ i) = 0) :
    MvFormalGroup.linearPart (ψ.comp φ) = MvFormalGroup.linearPart ψ * MvFormalGroup.linearPart φ :=
  MvFormalGroup.linearPart_subst hφ ψ

theorem linearPart_id : MvFormalGroup.linearPart (Series.id B) = 1 := by
  unfold Series.id
  exact MvFormalGroup.linearPart_X

end Generic

end DDTr

open DDTr in
theorem solution
    (p : ℕ) [Fact p.Prime] {B : Type u} [CommRing B] (j : CerednikDrinfeld.Zp2 p →+* B)
    (X Y : CerednikDrinfeld.FormalODModule p B) (θ : X.Hom Y) (hθ : θ.IsIso)
    (γ : Fin 2 → MvFormalGroup.CartierModule p X.F) (hγ : X.IsHomogeneousVBasis j γ)
    (a : ℕ → Fin 2 → B) (ha : X.HasStructureConstants γ a) :
    Y.IsHomogeneousVBasis j (fun i => MvFormalGroup.CartierModule.map θ.toLawHom (γ i)) ∧
      Y.HasStructureConstants (fun i => MvFormalGroup.CartierModule.map θ.toLawHom (γ i)) a := by
  classical

  have hact : ∀ c : CerednikDrinfeld.Zp2 p, (Y.actEnd c).comp θ.toLawHom = θ.toLawHom.comp (X.actEnd c) := by
    intro c
    apply MvFormalGroup.Hom.ext
    funext i
    exact (congrFun (θ.isODHom.2.1 c) i).symm
  have hvarpi : Y.varpiEnd.comp θ.toLawHom = θ.toLawHom.comp X.varpiEnd := by
    apply MvFormalGroup.Hom.ext
    funext i
    exact (congrFun θ.isODHom.2.2 i).symm
  have hendAct : ∀ (φX : MvFormalGroup.End X.F) (φY : MvFormalGroup.End Y.F), φY.comp θ.toLawHom = θ.toLawHom.comp φX →
      ∀ f : MvFormalGroup.CartierModule p X.F, MvFormalGroup.CartierModule.endAct φY (MvFormalGroup.CartierModule.map θ.toLawHom f) =
        MvFormalGroup.CartierModule.map θ.toLawHom (MvFormalGroup.CartierModule.endAct φX f) := by
    intro φX φY h f
    rw [MvFormalGroup.CartierModule.endAct_apply, MvFormalGroup.CartierModule.endAct_apply,
      ← MvFormalGroup.CartierModule.map_comp, h, MvFormalGroup.CartierModule.map_comp]

  have hVit : ∀ (n : ℕ) (f : MvFormalGroup.CartierModule p X.F),
      MvFormalGroup.CartierModule.map θ.toLawHom ((⇑(MvFormalGroup.CartierModule.verschiebungInt (p := p) (Φ := X.F)))^[n] f) =
        (⇑(MvFormalGroup.CartierModule.verschiebungInt (p := p) (Φ := Y.F)))^[n] (MvFormalGroup.CartierModule.map θ.toLawHom f) := by
    intro n
    induction n with
    | zero => intro f; rfl
    | succ n ih => intro f; rw [Function.iterate_succ_apply', Function.iterate_succ_apply', MvFormalGroup.CartierModule.map_verschiebungInt, ih]

  obtain ⟨g, hg₁, hg₂⟩ := hθ
  have hgθ : g.toSeries.comp θ.toSeries = CerednikDrinfeld.SpecialFormal.Series.id B := congrArg CerednikDrinfeld.FormalODModule.Hom.toSeries hg₁
  have hlin : MvFormalGroup.linearPart g.toSeries * MvFormalGroup.linearPart θ.toSeries = 1 := by
    have h := congrArg MvFormalGroup.linearPart hgθ

    rwa [linearPart_comp _ _ θ.isODHom.1.1, linearPart_id] at h
  refine ⟨⟨fun i => ?_, ?_⟩, ?_⟩
  ·
    rw [CerednikDrinfeld.FormalODModule.mem_gradedPiece_iff]
    intro c
    rw [hendAct _ _ (hact _), (CerednikDrinfeld.FormalODModule.mem_gradedPiece_iff X j i (γ i)).mp (hγ.1 i) c,
      MvFormalGroup.CartierModule.map_homothety]
  ·
    have ht : (Matrix.of fun i k => MvFormalGroup.CartierModule.tangent (MvFormalGroup.CartierModule.map θ.toLawHom (γ i)) k) =
        (Matrix.of fun i k => MvFormalGroup.CartierModule.tangent (γ i) k) * (MvFormalGroup.linearPart θ.toSeries).transpose := by
      ext i k
      rw [Matrix.of_apply, MvFormalGroup.CartierModule.tangent_map, Matrix.mul_apply]
      simp only [Matrix.mulVec, Matrix.of_apply, Matrix.transpose_apply]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [mul_comm]; rfl
    rw [ht, Matrix.det_mul, Matrix.det_transpose]
    have hu : IsUnit ((MvFormalGroup.linearPart g.toSeries).det * (MvFormalGroup.linearPart θ.toSeries).det) := by
      rw [← Matrix.det_mul, hlin, Matrix.det_one]; exact isUnit_one
    exact hγ.2.mul (IsUnit.mul_iff.mp hu).2
  ·
    intro i N
    obtain ⟨h, hh⟩ := ha i N
    refine ⟨MvFormalGroup.CartierModule.map θ.toLawHom h, ?_⟩
    rw [hendAct _ _ hvarpi, hh, map_add, map_sum, hVit]
    congr 1
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [hVit, MvFormalGroup.CartierModule.map_homothety]

