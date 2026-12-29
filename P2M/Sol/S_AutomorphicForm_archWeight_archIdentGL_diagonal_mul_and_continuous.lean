module
public import Definitions.Def_AutomorphicForm_BaseChangePlaces
public import Definitions.Def_AutomorphicForm_WeightedOrbitalRelation
public import Definitions.Def_AutomorphicForm_WeylIntertwining
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-ext] NumberField.InfinitePlace.Completion.ext
namespace P2MW.S_AutomorphicForm_archWeight_archIdentGL_diagonal_mul_and_continuous

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicHaar IsDedekindDomain
open scoped TensorProduct TensorProduct.RightActions

namespace ArchWeightDiagL

open AutomorphicForm AutomorphicForm.WindowedSiegel NumberField.AdelicLevel

theorem val_archComponent_adelicWeyl (L : Type) [Field L] [NumberField L] (w : NumberField.InfinitePlace L) :
    ((NumberField.AdelicLevel.archComponent L w
        (AdelicLevel.glArch (𝓞 L) L (AutomorphicForm.adelicWeyl (𝓞 L) L)) : GL (Fin 2) w.Completion) :
      Matrix (Fin 2) (Fin 2) w.Completion) = !![0, 1; 1, 0] := by
  ext i j
  rw [NumberField.AdelicLevel.archComponent_apply, NumberField.AdelicLevel.glArch_apply]
  change (algebraMap L (AdeleRing (𝓞 L) L)
      (((AutomorphicForm.gl2Weyl : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L) i j)).1 w = !![0, 1; 1, 0] i j
  have hval : ((AutomorphicForm.gl2Weyl : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L) = !![0, 1; 1, 0] := rfl
  rw [hval]
  fin_cases i <;> fin_cases j <;> simp <;> rfl

theorem topNormSq_pos {F : Type*} [NormedField F] (g : GL (Fin 2) F) :
    0 < topNormSq (g : Matrix (Fin 2) (Fin 2) F) := by
  unfold topNormSq
  rcases eq_or_ne ((g : Matrix (Fin 2) (Fin 2) F) 0 0) 0 with h0 | h0
  · rcases eq_or_ne ((g : Matrix (Fin 2) (Fin 2) F) 0 1) 0 with h1 | h1
    · exact absurd (by rw [Matrix.det_fin_two, h0, h1]; ring) (Matrix.GeneralLinearGroup.det_ne_zero g)
    · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (pow_pos (norm_pos_iff.2 h1) 2)
  · exact add_pos_of_pos_of_nonneg (pow_pos (norm_pos_iff.2 h0) 2) (sq_nonneg _)

theorem rowNormSq_swap_mul {F : Type*} [NormedField F] (M : Matrix (Fin 2) (Fin 2) F) :
    rowNormSq (!![(0 : F), 1; 1, 0] * M) = topNormSq M := by
  simp [rowNormSq, topNormSq, Matrix.mul_apply]

theorem det_swap {F : Type*} [NormedField F] : (!![(0 : F), 1; 1, 0]).det = -1 := by
  simp

theorem continuous_localHeight' {F : Type*} [NormedField F] :
    Continuous fun g : GL (Fin 2) F => localHeight g := by
  have h1 : Continuous fun g : GL (Fin 2) F => ‖(g : Matrix (Fin 2) (Fin 2) F).det‖ :=
    (Units.continuous_val.matrix_det).norm
  have h2 : Continuous fun g : GL (Fin 2) F => rowNormSq (g : Matrix (Fin 2) (Fin 2) F) := by
    unfold rowNormSq
    exact (((Units.continuous_val.matrix_elem 1 0).norm).pow 2).add
      (((Units.continuous_val.matrix_elem 1 1).norm).pow 2)
  exact h1.div h2 fun g => (rowNormSq_pos g).ne'

theorem localHeight_diag_mul_mul_localHeight_swap_mul {F : Type*} [NormedField F]
    (S T X : GL (Fin 2) F) (hS : (S : Matrix (Fin 2) (Fin 2) F) = !![0, 1; 1, 0])
    (hT01 : (T : Matrix (Fin 2) (Fin 2) F) 0 1 = 0) (hT10 : (T : Matrix (Fin 2) (Fin 2) F) 1 0 = 0) :
    localHeight (T * X) * localHeight (S * (T * X)) = localHeight X * localHeight (S * X) := by
  have hdetT : (T : Matrix (Fin 2) (Fin 2) F).det =
      (T : Matrix (Fin 2) (Fin 2) F) 0 0 * (T : Matrix (Fin 2) (Fin 2) F) 1 1 := by
    rw [Matrix.det_fin_two, hT01, hT10]; ring
  have ha : (T : Matrix (Fin 2) (Fin 2) F) 0 0 ≠ 0 := by
    intro h; exact Matrix.GeneralLinearGroup.det_ne_zero T (by rw [hdetT, h, zero_mul])
  have hb : (T : Matrix (Fin 2) (Fin 2) F) 1 1 ≠ 0 := by
    intro h; exact Matrix.GeneralLinearGroup.det_ne_zero T (by rw [hdetT, h, mul_zero])
  have hrowTX : rowNormSq ((T * X : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F) =
      ‖(T : Matrix (Fin 2) (Fin 2) F) 1 1‖ ^ 2 * rowNormSq (X : Matrix (Fin 2) (Fin 2) F) :=
    rowNormSq_scalar_entries_mul hT10 rfl X
  have htopTX : topNormSq ((T * X : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F) =
      ‖(T : Matrix (Fin 2) (Fin 2) F) 0 0‖ ^ 2 * topNormSq (X : Matrix (Fin 2) (Fin 2) F) :=
    topNormSq_scalar_entries_mul rfl hT01 X
  have hrowSTX : rowNormSq ((S * (T * X) : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F) =
      topNormSq ((T * X : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F) := by
    rw [Units.val_mul, hS, rowNormSq_swap_mul]
  have hrowSX : rowNormSq ((S * X : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F) =
      topNormSq (X : Matrix (Fin 2) (Fin 2) F) := by
    rw [Units.val_mul, hS, rowNormSq_swap_mul]
  have hdTX : ‖((T * X : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F).det‖ =
      ‖(T : Matrix (Fin 2) (Fin 2) F) 0 0‖ * ‖(T : Matrix (Fin 2) (Fin 2) F) 1 1‖ *
        ‖(X : Matrix (Fin 2) (Fin 2) F).det‖ := by
    rw [Units.val_mul, Matrix.det_mul, hdetT, norm_mul, norm_mul]
  have hdSTX : ‖((S * (T * X) : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F).det‖ =
      ‖((T * X : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F).det‖ := by
    rw [Units.val_mul, Matrix.det_mul, hS, det_swap, norm_mul, norm_neg, norm_one, one_mul]
  have hdSX : ‖((S * X : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F).det‖ =
      ‖(X : Matrix (Fin 2) (Fin 2) F).det‖ := by
    rw [Units.val_mul, Matrix.det_mul, hS, det_swap, norm_mul, norm_neg, norm_one, one_mul]
  have hr := rowNormSq_pos X
  have ht := topNormSq_pos X
  have hna : 0 < ‖(T : Matrix (Fin 2) (Fin 2) F) 0 0‖ := norm_pos_iff.2 ha
  have hnb : 0 < ‖(T : Matrix (Fin 2) (Fin 2) F) 1 1‖ := norm_pos_iff.2 hb
  unfold localHeight
  rw [hdSTX, hdTX, hrowSTX, hrowTX, htopTX, hdSX, hrowSX]
  field_simp

section Sigma

variable (K L : Type) [Field K] [Field L] [Algebra K L] (A : Type) [CommRing A] [Algebra K A]

end Sigma

end ArchWeightDiagL

open ArchWeightDiagL AutomorphicForm.WindowedSiegel in
theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L] :
    (∀ t x : GL (Fin 2) (L ⊗[K] InfiniteAdeleRing K),
      (t : Matrix (Fin 2) (Fin 2) (L ⊗[K] InfiniteAdeleRing K)) 0 1 = 0 →
      (t : Matrix (Fin 2) (Fin 2) (L ⊗[K] InfiniteAdeleRing K)) 1 0 = 0 →
        (fun y : GL (Fin 2) (L ⊗[K] InfiniteAdeleRing K) =>
          -Real.log (AutomorphicForm.WindowedSiegel.archHeight L (AutomorphicForm.archIdentGL K L y))
            - Real.log (AutomorphicForm.WindowedSiegel.archHeight L
                (AdelicLevel.glArch (𝓞 L) L (AutomorphicForm.adelicWeyl (𝓞 L) L) *
                  AutomorphicForm.archIdentGL K L y))) (t * x) =
        (fun y : GL (Fin 2) (L ⊗[K] InfiniteAdeleRing K) =>
          -Real.log (AutomorphicForm.WindowedSiegel.archHeight L (AutomorphicForm.archIdentGL K L y))
            - Real.log (AutomorphicForm.WindowedSiegel.archHeight L
                (AdelicLevel.glArch (𝓞 L) L (AutomorphicForm.adelicWeyl (𝓞 L) L) *
                  AutomorphicForm.archIdentGL K L y))) x) ∧
    Continuous (fun y : GL (Fin 2) (L ⊗[K] InfiniteAdeleRing K) =>
          -Real.log (AutomorphicForm.WindowedSiegel.archHeight L (AutomorphicForm.archIdentGL K L y))
            - Real.log (AutomorphicForm.WindowedSiegel.archHeight L
                (AdelicLevel.glArch (𝓞 L) L (AutomorphicForm.adelicWeyl (𝓞 L) L) *
                  AutomorphicForm.archIdentGL K L y))) := by
  set Wl := AdelicLevel.glArch (𝓞 L) L (AutomorphicForm.adelicWeyl (𝓞 L) L) with hWdef
  have hW : ∀ v : NumberField.InfinitePlace L,
      ((NumberField.AdelicLevel.archComponent L v Wl : GL (Fin 2) v.Completion) : Matrix (Fin 2) (Fin 2) v.Completion) =
        !![0, 1; 1, 0] := fun v => by rw [hWdef]; exact val_archComponent_adelicWeyl L v

  have hHc : Continuous (AutomorphicForm.WindowedSiegel.archHeight L) := by
    unfold AutomorphicForm.WindowedSiegel.archHeight
    exact continuous_finsetProd _ fun v _ =>
      (continuous_localHeight'.comp (NumberField.AdelicLevel.continuous_archComponent L v)).pow _
  have hAc : Continuous (AutomorphicForm.archIdentGL K L) := map_continuous (AutomorphicForm.archIdentGLEquiv K L)
  have hcont : Continuous (fun y : GL (Fin 2) (L ⊗[K] InfiniteAdeleRing K) =>
      -Real.log (AutomorphicForm.WindowedSiegel.archHeight L (AutomorphicForm.archIdentGL K L y))
        - Real.log (AutomorphicForm.WindowedSiegel.archHeight L (Wl * AutomorphicForm.archIdentGL K L y))) :=
    (((hHc.comp hAc).log fun y => (archHeight_pos L _).ne').neg).sub
      ((hHc.comp ((continuous_const.mul continuous_id).comp hAc)).log fun y => (archHeight_pos L _).ne')
  refine ⟨?_, hcont⟩
  intro t x ht01 ht10
  have hg01 : ((AutomorphicForm.archIdentGL K L t : GL (Fin 2) (InfiniteAdeleRing L)) :
      Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing L)) 0 1 = 0 := by
    change AutomorphicForm.archIdent K L ((t : Matrix (Fin 2) (Fin 2) (L ⊗[K] InfiniteAdeleRing K)) 0 1) = 0
    rw [ht01, map_zero]
  have hg10 : ((AutomorphicForm.archIdentGL K L t : GL (Fin 2) (InfiniteAdeleRing L)) :
      Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing L)) 1 0 = 0 := by
    change AutomorphicForm.archIdent K L ((t : Matrix (Fin 2) (Fin 2) (L ⊗[K] InfiniteAdeleRing K)) 1 0) = 0
    rw [ht10, map_zero]
  have key : ∀ y : GL (Fin 2) (InfiniteAdeleRing L),
      AutomorphicForm.WindowedSiegel.archHeight L (AutomorphicForm.archIdentGL K L t * y) *
        AutomorphicForm.WindowedSiegel.archHeight L (Wl * (AutomorphicForm.archIdentGL K L t * y)) =
      AutomorphicForm.WindowedSiegel.archHeight L y * AutomorphicForm.WindowedSiegel.archHeight L (Wl * y) := by
    intro y
    unfold AutomorphicForm.WindowedSiegel.archHeight
    rw [← Finset.prod_mul_distrib, ← Finset.prod_mul_distrib]
    refine Finset.prod_congr rfl fun v _ => ?_
    rw [← mul_pow, ← mul_pow]
    congr 1
    rw [map_mul, map_mul, map_mul, map_mul]
    exact localHeight_diag_mul_mul_localHeight_swap_mul _ _ _ (hW v)
      (by rw [NumberField.AdelicLevel.archComponent_apply, hg01]; rfl)
      (by rw [NumberField.AdelicLevel.archComponent_apply, hg10]; rfl)
  have hlog : ∀ y : GL (Fin 2) (InfiniteAdeleRing L),
      -Real.log (AutomorphicForm.WindowedSiegel.archHeight L y)
        - Real.log (AutomorphicForm.WindowedSiegel.archHeight L (Wl * y)) =
      -Real.log (AutomorphicForm.WindowedSiegel.archHeight L y *
        AutomorphicForm.WindowedSiegel.archHeight L (Wl * y)) := fun y => by
    rw [Real.log_mul (archHeight_pos L _).ne' (archHeight_pos L _).ne']
    ring
  show -Real.log _ - Real.log _ = -Real.log _ - Real.log _
  rw [map_mul, hlog, hlog, key]
