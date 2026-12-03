import Definitions.Def_AutomorphicForm_LocalOrbitalBase
import Definitions.Def_AutomorphicForm_SmoothAutomorphicFnAt
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.RingTheory.LaurentSeries
import Definitions.Def_UnramifiedWhittaker_HeckeRecursion
import Lean.Compiler.LCNF.Main
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinDo.For
import Lean.Elab.BuiltinDo.If
import Lean.Elab.BuiltinDo.Jump
import Lean.Elab.BuiltinDo.Let
import Lean.Elab.BuiltinDo.Match
import Lean.Elab.BuiltinDo.MatchExpr
import Lean.Elab.BuiltinDo.Misc
import Lean.Elab.BuiltinDo.Repeat
import Lean.Elab.BuiltinDo.TryCatch
import Lean.Elab.BuiltinEvalCommand
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.DocString
import Lean.Elab.ErrorExplanation
import Lean.Elab.Extra
import Lean.Elab.GenInjective
import Lean.Elab.GuardMsgs
import Lean.Elab.Idbg
import Lean.Elab.Inductive
import Lean.Elab.InfoTrees
import Lean.Elab.InheritDoc
import Lean.Elab.LetRec
import Lean.Elab.Macro
import Lean.Elab.MacroRules
import Lean.Elab.MatchExpr
import Lean.Elab.Mixfix
import Lean.Elab.Print
import Lean.Elab.Quotation
import Lean.Elab.RecommendedSpelling
import Lean.Elab.StructInst
import Lean.Elab.Structure
import Lean.Elab.Tactic.AsAuxLemma
import Lean.Elab.Tactic.BVDecide.BVTrace
import Lean.Elab.Tactic.BVDecide.Normalize
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Rewrite
import Lean.Elab.Tactic.Conv.Unfold
import Lean.Elab.Tactic.Decide
import Lean.Elab.Tactic.DiscrTreeKey
import Lean.Elab.Tactic.Do.Internal.VCGen.Frontend
import Lean.Elab.Tactic.Do.ProofMode.Cases
import Lean.Elab.Tactic.Do.ProofMode.Clear
import Lean.Elab.Tactic.Do.ProofMode.Constructor
import Lean.Elab.Tactic.Do.ProofMode.Delab
import Lean.Elab.Tactic.Do.ProofMode.Exfalso
import Lean.Elab.Tactic.Do.ProofMode.Have
import Lean.Elab.Tactic.Do.ProofMode.LeftRight
import Lean.Elab.Tactic.Do.ProofMode.Refine
import Lean.Elab.Tactic.Do.ProofMode.RenameI
import Lean.Elab.Tactic.Do.ProofMode.Revert
import Lean.Elab.Tactic.Do.ProofMode.Specialize
import Lean.Elab.Tactic.Do.Spec
import Lean.Elab.Tactic.Do.Syntax
import Lean.Elab.Tactic.ExposeNames
import Lean.Elab.Tactic.Generalize
import Lean.Elab.Tactic.Grind.BuiltinTactic
import Lean.Elab.Tactic.Grind.Cbv
import Lean.Elab.Tactic.Grind.DSimp
import Lean.Elab.Tactic.Grind.DSimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Have
import Lean.Elab.Tactic.Grind.Lint
import Lean.Elab.Tactic.Grind.RegisterSymDSimp
import Lean.Elab.Tactic.Grind.RegisterSymSimp
import Lean.Elab.Tactic.Grind.Rewrite
import Lean.Elab.Tactic.Grind.ShowState
import Lean.Elab.Tactic.Grind.SimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Sym
import Lean.Elab.Tactic.Grind.Trace
import Lean.Elab.Tactic.Guard
import Lean.Elab.Tactic.Impossible
import Lean.Elab.Tactic.Injection
import Lean.Elab.Tactic.Match
import Lean.Elab.Tactic.NormCast
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Delta
import Lean.Elab.Tactic.Do.Internal.VCGen.Driver
import Lean.Elab.Tactic.Do.Internal.VCGen.FrameProcAttr
import Lean.Elab.Tactic.Do.ProofMode.Assumption
import Lean.Elab.Tactic.Do.ProofMode.Frame
import Lean.Elab.Tactic.Do.ProofMode.Intro
import Lean.Elab.Tactic.Do.ProofMode.Pure
import Lean.Elab.Tactic.Do.VCGen
import Lean.Elab.Tactic.Do.VCGen.SuggestInvariant
import Lean.Elab.Tactic.Grind.Filter
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
namespace P2MW.S_AutomorphicForm_exists_eq_mul_mem_levelOne_inf_finiteAdelicGL2Subgroup_commute_placeEmbed_of_forall_mem_localIntegralSet

set_option autoImplicit false

open NumberField NumberField.AdelicLevel IsDedekindDomain AutomorphicForm AdelicDock

noncomputable section

namespace RS11SURG

open scoped Classical

variable {K : Type} [Field K] [NumberField K]

def cut (S : Finset (HeightOneSpectrum (𝓞 K))) (x : FiniteAdeleRing (𝓞 K) K)
    (c : ∀ v : HeightOneSpectrum (𝓞 K), v.adicCompletionIntegers K) : FiniteAdeleRing (𝓞 K) K :=
  ⟨fun v => if v ∈ S then ((c v : v.adicCompletionIntegers K) : v.adicCompletion K) else x v, by
    filter_upwards [x.2] with v hv
    by_cases h : v ∈ S
    · simp only [h, if_true]; exact SetLike.coe_mem _
    · simp only [h, if_false]; exact hv⟩

theorem cut_apply_of_mem {S : Finset (HeightOneSpectrum (𝓞 K))} (x : FiniteAdeleRing (𝓞 K) K)
    (c : ∀ v : HeightOneSpectrum (𝓞 K), v.adicCompletionIntegers K) {v : HeightOneSpectrum (𝓞 K)} (hv : v ∈ S) :
    cut S x c v = c v := by
  show (if v ∈ S then ((c v : v.adicCompletionIntegers K) : v.adicCompletion K) else x v) = _
  rw [if_pos hv]

theorem cut_apply_of_not_mem {S : Finset (HeightOneSpectrum (𝓞 K))} (x : FiniteAdeleRing (𝓞 K) K)
    (c : ∀ v : HeightOneSpectrum (𝓞 K), v.adicCompletionIntegers K) {v : HeightOneSpectrum (𝓞 K)} (hv : v ∉ S) :
    cut S x c v = x v := by
  show (if v ∈ S then ((c v : v.adicCompletionIntegers K) : v.adicCompletion K) else x v) = _
  rw [if_neg hv]

def deltaInt (i j : Fin 2) (v : HeightOneSpectrum (𝓞 K)) : v.adicCompletionIntegers K :=
  if i = j then 1 else 0

theorem coe_deltaInt (i j : Fin 2) (v : HeightOneSpectrum (𝓞 K)) :
    ((deltaInt (K := K) i j v : v.adicCompletionIntegers K) : v.adicCompletion K) =
      (1 : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) i j := by
  unfold deltaInt
  by_cases h : i = j
  · subst h; rw [if_pos rfl, Matrix.one_apply_eq]; rfl
  · rw [if_neg h, Matrix.one_apply_ne h]; rfl

def offS (S : Finset (HeightOneSpectrum (𝓞 K))) (M : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K)) :
    Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K) :=
  fun i j => cut S (M i j) (deltaInt i j)

theorem mapMatrix_offS_of_mem {S : Finset (HeightOneSpectrum (𝓞 K))} (M : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K))
    {v : HeightOneSpectrum (𝓞 K)} (hv : v ∈ S) :
    (finAdeleEval (𝓞 K) K v).mapMatrix (offS S M) = 1 := by
  ext i j
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, offS, finAdeleEval_apply]
  rw [cut_apply_of_mem _ _ hv, coe_deltaInt]

theorem mapMatrix_offS_of_not_mem {S : Finset (HeightOneSpectrum (𝓞 K))}
    (M : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K)) {v : HeightOneSpectrum (𝓞 K)} (hv : v ∉ S) :
    (finAdeleEval (𝓞 K) K v).mapMatrix (offS S M) = (finAdeleEval (𝓞 K) K v).mapMatrix M := by
  ext i j
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, offS, finAdeleEval_apply]
  rw [cut_apply_of_not_mem _ _ hv]

theorem offS_mul_offS_inv (S : Finset (HeightOneSpectrum (𝓞 K))) (g : GL (Fin 2) (FiniteAdeleRing (𝓞 K) K)) :
    offS S (g : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K)) *
      offS S ((g⁻¹ : GL (Fin 2) (FiniteAdeleRing (𝓞 K) K)) : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K)) = 1 := by
  refine matrix_eq_of_forall_mapMatrix_finAdeleEval_eq (𝓞 K) K fun v => ?_
  rw [map_mul, map_one]
  by_cases hv : v ∈ S
  · rw [mapMatrix_offS_of_mem _ hv, mapMatrix_offS_of_mem _ hv, one_mul]
  · rw [mapMatrix_offS_of_not_mem _ hv, mapMatrix_offS_of_not_mem _ hv, ← map_mul,
      ← Matrix.GeneralLinearGroup.coe_mul, mul_inv_cancel, Matrix.GeneralLinearGroup.coe_one, map_one]

theorem offS_inv_mul_offS (S : Finset (HeightOneSpectrum (𝓞 K))) (g : GL (Fin 2) (FiniteAdeleRing (𝓞 K) K)) :
    offS S ((g⁻¹ : GL (Fin 2) (FiniteAdeleRing (𝓞 K) K)) : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K)) *
      offS S (g : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K)) = 1 := by
  have := offS_mul_offS_inv S g⁻¹
  rwa [inv_inv] at this

def offSGL (S : Finset (HeightOneSpectrum (𝓞 K))) (g : GL (Fin 2) (FiniteAdeleRing (𝓞 K) K)) :
    GL (Fin 2) (FiniteAdeleRing (𝓞 K) K) where
  val := offS S (g : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K))
  inv := offS S ((g⁻¹ : GL (Fin 2) (FiniteAdeleRing (𝓞 K) K)) : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K))
  val_inv := offS_mul_offS_inv S g
  inv_val := offS_inv_mul_offS S g

theorem finComponent_offSGL_of_not_mem {S : Finset (HeightOneSpectrum (𝓞 K))} (g : GL (Fin 2) (FiniteAdeleRing (𝓞 K) K))
    {v : HeightOneSpectrum (𝓞 K)} (hv : v ∉ S) : finComponent (𝓞 K) K v (offSGL S g) = finComponent (𝓞 K) K v g := by
  refine Units.ext ?_
  show (finAdeleEval (𝓞 K) K v).mapMatrix (offS S (g : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K))) =
    (finAdeleEval (𝓞 K) K v).mapMatrix (g : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K))
  rw [mapMatrix_offS_of_not_mem _ hv]

theorem isLevelOneMatrix_offS (N : Ideal (𝓞 K)) (S : Finset (HeightOneSpectrum (𝓞 K)))
    (hNS : ∀ v : HeightOneSpectrum (𝓞 K), v.asIdeal ∣ N → v ∈ S)
    (M : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K))
    (hint : ∀ v : HeightOneSpectrum (𝓞 K), v ∉ S → ∀ i j, (M i j) v ∈ v.adicCompletionIntegers K) :
    IsLevelOneMatrix (𝓞 K) K N (offS S M) := by

  have hbound : ∀ v : HeightOneSpectrum (𝓞 K), v ∉ S → idealBound (𝓞 K) N v = 1 := by
    intro v hv
    have hndvd : ¬ v.asIdeal ∣ N := fun h => hv (hNS v h)
    have hN : N ≠ ⊥ := by
      rintro rfl
      exact hndvd (by rw [← Ideal.zero_eq_bot]; exact dvd_zero _)
    exact idealBound_eq_one_of_not_dvd hN hndvd
  have hentry : ∀ (i j : Fin 2) (v : HeightOneSpectrum (𝓞 K)), (offS S M i j) v ∈ v.adicCompletionIntegers K := by
    intro i j v
    by_cases hv : v ∈ S
    · show cut S (M i j) (deltaInt i j) v ∈ _
      rw [cut_apply_of_mem _ _ hv]; exact SetLike.coe_mem _
    · show cut S (M i j) (deltaInt i j) v ∈ _
      rw [cut_apply_of_not_mem _ _ hv]; exact hint v hv i j
  refine ⟨⟨fun i j v => hentry i j v, fun v => ?_⟩, fun v => ?_⟩
  · by_cases hv : v ∈ S
    · show Valued.v (cut S (M 1 0) (deltaInt 1 0) v) ≤ _
      rw [cut_apply_of_mem _ _ hv, coe_deltaInt, Matrix.one_apply_ne (by decide), map_zero]
      exact zero_le'
    · rw [hbound v hv]
      exact (HeightOneSpectrum.mem_adicCompletionIntegers _ _ _).mp (hentry 1 0 v)
  · rw [coe_sub_apply, coe_one_apply]
    by_cases hv : v ∈ S
    · show Valued.v (cut S (M 1 1) (deltaInt 1 1) v - 1) ≤ _
      rw [cut_apply_of_mem _ _ hv, coe_deltaInt, Matrix.one_apply_eq, sub_self, map_zero]
      exact zero_le'
    · rw [hbound v hv]
      exact (HeightOneSpectrum.mem_adicCompletionIntegers _ _ _).mp (sub_mem (hentry 1 1 v) (one_mem _))

theorem gl_ext {a b : AdelicGL2 (𝓞 K) K} (h₁ : glArch (𝓞 K) K a = glArch (𝓞 K) K b)
    (h₂ : ∀ w : HeightOneSpectrum (𝓞 K),
      finComponent (𝓞 K) K w (glFin (𝓞 K) K a) = finComponent (𝓞 K) K w (glFin (𝓞 K) K b)) : a = b := by
  refine Units.ext (matrix_eq_of_mapMatrix_arch_fin_eq (𝓞 K) K ?_ ?_)
  · exact congrArg (fun u : GL (Fin 2) (InfiniteAdeleRing K) => (u : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing K))) h₁
  · refine matrix_eq_of_forall_mapMatrix_finAdeleEval_eq (𝓞 K) K fun w => ?_
    exact congrArg (fun u : GL (Fin 2) (w.adicCompletion K) => (u : Matrix (Fin 2) (Fin 2) (w.adicCompletion K))) (h₂ w)

end RS11SURG

end

theorem solution
    (K : Type) [Field K] [NumberField K]
    (N : Ideal (𝓞 K)) (S : Finset (HeightOneSpectrum (𝓞 K)))
    (hNS : ∀ v : HeightOneSpectrum (𝓞 K), v.asIdeal ∣ N → v ∈ S)
    (z : AdelicGL2 (𝓞 K) K)
    (hz : ∀ v : HeightOneSpectrum (𝓞 K), v ∉ S → finComponent (𝓞 K) K v (glFin (𝓞 K) K z) ∈ localIntegralSet K v) :
    ∃ z₁ z₂ : AdelicGL2 (𝓞 K) K, z = z₁ * z₂ ∧
      z₂ ∈ levelOne (𝓞 K) K N ⊓ finiteAdelicGL2Subgroup K ∧
      ∀ v : HeightOneSpectrum (𝓞 K), v ∉ S → ∀ xv : GL (Fin 2) (v.adicCompletion K),
        z₁ * UnramifiedWhittaker.placeEmbed K v xv = UnramifiedWhittaker.placeEmbed K v xv * z₁ := by
  classical
  refine ⟨z * (finEmbed (𝓞 K) K (RS11SURG.offSGL S (glFin (𝓞 K) K z)))⁻¹,
    finEmbed (𝓞 K) K (RS11SURG.offSGL S (glFin (𝓞 K) K z)), by rw [inv_mul_cancel_right], ?_, ?_⟩
  ·
    refine Subgroup.mem_inf.mpr ⟨?_, ?_⟩
    · show glFin (𝓞 K) K (finEmbed (𝓞 K) K (RS11SURG.offSGL S (glFin (𝓞 K) K z))) ∈ finiteLevelOne (𝓞 K) K N
      rw [glFin_finEmbed, mem_finiteLevelOne_iff]
      have hint : ∀ v : HeightOneSpectrum (𝓞 K), v ∉ S → ∀ i j,
          ((glFin (𝓞 K) K z : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K)) i j) v ∈ v.adicCompletionIntegers K := by
        intro v hv i j
        have h := ((mem_localIntegralSet K v).mp (hz v hv)).1 i j
        rwa [finComponent_apply] at h
      have hint' : ∀ v : HeightOneSpectrum (𝓞 K), v ∉ S → ∀ i j,
          ((((glFin (𝓞 K) K z)⁻¹ : GL (Fin 2) (FiniteAdeleRing (𝓞 K) K)) :
              Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K)) i j) v ∈ v.adicCompletionIntegers K := by
        intro v hv i j
        have h := ((mem_localIntegralSet K v).mp (hz v hv)).2 i j
        rwa [← map_inv, finComponent_apply] at h
      exact ⟨RS11SURG.isLevelOneMatrix_offS N S hNS _ hint, RS11SURG.isLevelOneMatrix_offS N S hNS _ hint'⟩
    · rw [mem_finiteAdelicGL2Subgroup_iff, glArch_finEmbed]
  ·
    intro v hv xv
    have hP : UnramifiedWhittaker.placeEmbed K v xv = finEmbed (𝓞 K) K (localEmbed (𝓞 K) K v xv) := rfl
    refine RS11SURG.gl_ext ?_ fun w => ?_
    · simp only [map_mul, map_inv, hP, glArch_finEmbed, inv_one, mul_one, one_mul]
    · simp only [map_mul, map_inv, hP, glFin_finEmbed]
      by_cases hw : w = v
      · subst hw
        rw [RS11SURG.finComponent_offSGL_of_not_mem _ hv, finComponent_localEmbed_self, mul_inv_cancel, one_mul,
          mul_one]
      · rw [finComponent_localEmbed_of_ne _ _ _ _ hw, mul_one, one_mul]
