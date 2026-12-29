module
public import Definitions.Def_LanglandsTunnell_CubicInduction_ArchCentre3
public import Definitions.Def_LanglandsTunnell_CubicInduction_AutomorphyDatum31
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_CubicInduction_componentAt3_archRealLift3_eq_one_and_realMat_archComponent3_eq

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm
open LanglandsTunnell.CubicInduction

namespace WsB
namespace QT

noncomputable section

def ofRealHom : ℝ →+* InfiniteAdeleRing ℚ :=
  RingHom.pi fun v : InfinitePlace ℚ =>
    (InfinitePlace.Completion.ringEquivRealOfIsReal (IsTotallyReal.isReal v)).symm.toRingHom

def realM (e : Matrix (Fin 3) (Fin 3) ℝ) : Matrix (Fin 3) (Fin 3) (InfiniteAdeleRing ℚ) := e.map ofRealHom

theorem archRealMat3_eq (e : Fin 3 → Fin 3 → ℝ) :
    WhittakerBlock.archRealMat3 e = archMatrixInclN (Fin 3) ℚ (realM e) := rfl

theorem isUnit_of_det_ne_zero (e : Matrix (Fin 3) (Fin 3) ℝ) (h : e.det ≠ 0) : IsUnit e :=
  (Matrix.isUnit_iff_isUnit_det e).mpr (isUnit_iff_ne_zero.mpr h)

theorem isUnit_archRealMat3 (e : Fin 3 → Fin 3 → ℝ) (h : (Matrix.of e).det ≠ 0) :
    IsUnit (WhittakerBlock.archRealMat3 e) := by
  rw [archRealMat3_eq]
  have h1 : IsUnit (realM e) := (isUnit_of_det_ne_zero (Matrix.of e) h).map (RingHom.mapMatrix ofRealHom)
  exact h1.map (archMatrixInclHomN (Fin 3) ℚ)

theorem val_lift (e : Fin 3 → Fin 3 → ℝ) (h : (Matrix.of e).det ≠ 0) :
    ((WhittakerBlock.archRealLift3 e : AdelicGL 3 (𝓞 ℚ) ℚ) : Matrix (Fin 3) (Fin 3) (AdeleRing (𝓞 ℚ) ℚ)) =
      WhittakerBlock.archRealMat3 e := by
  unfold WhittakerBlock.archRealLift3
  rw [dif_pos (isUnit_archRealMat3 e h)]
  exact IsUnit.unit_spec _

def unitInf (e : Matrix (Fin 3) (Fin 3) ℝ) (h : e.det ≠ 0) : GL (Fin 3) (InfiniteAdeleRing ℚ) :=
  Matrix.GeneralLinearGroup.map ofRealHom (e.nonsingInvUnit (isUnit_iff_ne_zero.mpr h))

theorem val_unitInf (e : Matrix (Fin 3) (Fin 3) ℝ) (h : e.det ≠ 0) :
    ((unitInf e h : GL (Fin 3) (InfiniteAdeleRing ℚ)) : Matrix (Fin 3) (Fin 3) (InfiniteAdeleRing ℚ)) = realM e :=
  rfl

theorem lift_eq_archInclN (e : Fin 3 → Fin 3 → ℝ) (h : (Matrix.of e).det ≠ 0) :
    WhittakerBlock.archRealLift3 e = archInclN (Fin 3) ℚ (unitInf (Matrix.of e) h) := by
  refine Units.ext ?_
  rw [val_lift e h]
  rfl

theorem componentAt3_lift (f : Matrix (Fin 3) (Fin 3) ℝ) (h : f.det ≠ 0) (q : HeightOneSpectrum (𝓞 ℚ)) :
    componentAt3 (𝓞 ℚ) ℚ q (WhittakerBlock.archRealLift3 f) = 1 := by
  rw [lift_eq_archInclN f h]
  exact componentAtN_archInclN (Fin 3) ℚ q _

theorem archComponent3_lift_mem_orth3 (f : Matrix (Fin 3) (Fin 3) ℝ) (h : f.det ≠ 0) (horth : f.transpose * f = 1) :
    archComponent3 (𝓞 ℚ) ℚ (WhittakerBlock.archRealLift3 f) ∈ orth3 := by
  rw [lift_eq_archInclN f h]
  change archComponentN (Fin 3) (𝓞 ℚ) ℚ (archInclN (Fin 3) ℚ (unitInf (Matrix.of f) h)) ∈ orth3
  rw [archComponentN_archInclN]
  change (realM f).transpose * realM f = 1
  rw [realM, ← Matrix.transpose_map, ← Matrix.map_mul, horth,
    Matrix.map_one ofRealHom (map_zero _) (map_one _)]

end

end WsB.QT

namespace WsB
namespace QT

theorem realCoord_ofRealHom (r : ℝ) : StandardKernel.realCoord (ofRealHom r) = r :=
  (InfinitePlace.Completion.ringEquivRealOfIsReal Rat.isReal_infinitePlace).apply_symm_apply r

theorem colOrth_matrix (o : Matrix (Fin 3) (Fin 3) ℝ)
    (h : ∀ i j : Fin 3, ∑ a : Fin 3, o a i * o a j = if i = j then 1 else 0) : o.transpose * o = 1 := by
  ext i j
  rw [Matrix.mul_apply, Matrix.one_apply]
  simpa [Matrix.transpose_apply] using h i j

theorem realMat_archComponent3_lift (e : Fin 3 → Fin 3 → ℝ) (h : (Matrix.of e).det ≠ 0) :
    StandardKernel.realMat (archComponent3 (𝓞 ℚ) ℚ (WhittakerBlock.archRealLift3 e)) = Matrix.of e := by
  rw [StandardKernel.realMat_eq, lift_eq_archInclN e h]
  change ((archComponentN (Fin 3) (𝓞 ℚ) ℚ (archInclN (Fin 3) ℚ (unitInf (Matrix.of e) h)) :
    GL (Fin 3) (InfiniteAdeleRing ℚ)) : Matrix (Fin 3) (Fin 3) (InfiniteAdeleRing ℚ)).map StandardKernel.realCoord = Matrix.of e
  rw [archComponentN_archInclN, val_unitInf, realM, Matrix.map_map]
  have : (⇑StandardKernel.realCoord ∘ ⇑ofRealHom) = id := funext realCoord_ofRealHom
  rw [this, Matrix.map_id]

end WsB.QT

open IsDedekindDomain NumberField AutomorphicForm
open LanglandsTunnell.CubicInduction

theorem solution
    (e : Fin 3 → Fin 3 → ℝ) (he : (Matrix.of e).det ≠ 0) :
    (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p (WhittakerBlock.archRealLift3 e) = 1) ∧
    AutomorphicForm.StandardKernel.realMat (archComponent3 (𝓞 ℚ) ℚ (WhittakerBlock.archRealLift3 e)) =
      Matrix.of e ∧
    ((∀ i j : Fin 3, ∑ a : Fin 3, e a i * e a j = if i = j then 1 else 0) →
      archComponent3 (𝓞 ℚ) ℚ (WhittakerBlock.archRealLift3 e) ∈ orth3) :=
  ⟨fun p => WsB.QT.componentAt3_lift (Matrix.of e) he p,
   WsB.QT.realMat_archComponent3_lift e he,
   fun ho => WsB.QT.archComponent3_lift_mem_orth3 (Matrix.of e) he (WsB.QT.colOrth_matrix (Matrix.of e) ho)⟩
