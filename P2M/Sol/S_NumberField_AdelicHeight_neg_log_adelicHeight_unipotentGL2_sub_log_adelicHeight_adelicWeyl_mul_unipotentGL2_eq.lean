import Definitions.Def_NumberField_AdelicHeight
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Definitions.Def_AutomorphicForm_WeylIntertwining
import Definitions.Def_AutomorphicForm_BorelSubgroup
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
namespace P2MW.S_NumberField_AdelicHeight_neg_log_adelicHeight_unipotentGL2_sub_log_adelicHeight_adelicWeyl_mul_unipotentGL2_eq

set_option autoImplicit false

open NumberField IsDedekindDomain AutomorphicForm

namespace K42WNFORM

open Matrix NumberField AutomorphicForm

theorem weyl_mul_unipotent_val {A : Type*} [CommRing A] (w : GL (Fin 2) A)
    (h00 : (w : Matrix (Fin 2) (Fin 2) A) 0 0 = 0) (h01 : (w : Matrix (Fin 2) (Fin 2) A) 0 1 = 1)
    (h10 : (w : Matrix (Fin 2) (Fin 2) A) 1 0 = 1) (h11 : (w : Matrix (Fin 2) (Fin 2) A) 1 1 = 0)
    (x : A) :
    ((w * unipotentGL2 x : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) = !![0, 1; 1, x] := by
  rw [Units.val_mul]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, h00, h01, h10, h11, unipotentGL2_coe]

theorem localHeight_formula {K : Type*} [NormedField K] (g : GL (Fin 2) K) :
    WindowedSiegel.localHeight g =
      ‖(g : Matrix (Fin 2) (Fin 2) K) 0 0 * (g : Matrix (Fin 2) (Fin 2) K) 1 1 -
          (g : Matrix (Fin 2) (Fin 2) K) 0 1 * (g : Matrix (Fin 2) (Fin 2) K) 1 0‖ /
        (‖(g : Matrix (Fin 2) (Fin 2) K) 1 0‖ ^ 2 + ‖(g : Matrix (Fin 2) (Fin 2) K) 1 1‖ ^ 2) := by
  unfold WindowedSiegel.localHeight WindowedSiegel.rowNormSq
  rw [Matrix.det_fin_two]

theorem finLocalHeight_formula {K : Type*} [NormedField K] (g : GL (Fin 2) K) :
    AdelicHeight.finLocalHeight g =
      ‖(g : Matrix (Fin 2) (Fin 2) K) 0 0 * (g : Matrix (Fin 2) (Fin 2) K) 1 1 -
          (g : Matrix (Fin 2) (Fin 2) K) 0 1 * (g : Matrix (Fin 2) (Fin 2) K) 1 0‖ /
        (max ‖(g : Matrix (Fin 2) (Fin 2) K) 1 0‖ ‖(g : Matrix (Fin 2) (Fin 2) K) 1 1‖) ^ 2 := by
  unfold AdelicHeight.finLocalHeight AdelicHeight.rowMaxNorm
  rw [Matrix.det_fin_two]

theorem adele_fst_one (F : Type) [Field F] [NumberField F] (w : InfinitePlace F) :
    (1 : AdeleRing (𝓞 F) F).1 w = 1 := rfl
theorem adele_fst_zero (F : Type) [Field F] [NumberField F] (w : InfinitePlace F) :
    (0 : AdeleRing (𝓞 F) F).1 w = 0 := rfl
theorem adele_snd_one (F : Type) [Field F] [NumberField F] (v : HeightOneSpectrum (𝓞 F)) :
    (1 : AdeleRing (𝓞 F) F).2 v = 1 := rfl
theorem adele_snd_zero (F : Type) [Field F] [NumberField F] (v : HeightOneSpectrum (𝓞 F)) :
    (0 : AdeleRing (𝓞 F) F).2 v = 0 := rfl

theorem bookkeeping {κ ι : Type*} [Fintype κ] (m : κ → ℕ) (t : κ → ℝ) (ht : ∀ w, 0 ≤ t w)
    (u : ι → ℝ) (hu : ∀ v, 1 ≤ u v)
    (hfin : (Function.mulSupport fun v => ((u v) ^ 2)⁻¹).Finite) :
    -Real.log 1 - Real.log ((∏ w, ((1 + t w)⁻¹) ^ m w) * ∏ᶠ v, ((u v) ^ 2)⁻¹) =
      (∑ w, (m w : ℝ) * Real.log (1 + t w)) + 2 * ∑ᶠ v, Real.log (u v) := by
  classical
  set S := hfin.toFinset with hS
  have hB : ∏ᶠ v, ((u v) ^ 2)⁻¹ = ∏ v ∈ S, ((u v) ^ 2)⁻¹ :=
    finprod_eq_prod_of_mulSupport_subset _ (by rw [hS, Set.Finite.coe_toFinset])
  have hC : ∑ᶠ v, Real.log (u v) = ∑ v ∈ S, Real.log (u v) := by
    refine finsum_eq_sum_of_support_subset _ (fun v hv => ?_)
    rw [Function.mem_support] at hv
    simp only [hS, Set.Finite.coe_toFinset, Function.mem_mulSupport]
    intro h1
    apply hv
    have hu1 : u v = 1 :=
      (pow_eq_one_iff_of_nonneg (zero_le_one.trans (hu v)) two_ne_zero).mp (inv_eq_one.mp h1)
    rw [hu1, Real.log_one]
  have hA0 : ∀ w ∈ (Finset.univ : Finset κ), ((1 + t w)⁻¹) ^ m w ≠ 0 := fun w _ =>
    pow_ne_zero _ (inv_ne_zero (by linarith [ht w]))
  have hB0 : ∀ v ∈ S, ((u v) ^ 2)⁻¹ ≠ 0 := fun v _ =>
    inv_ne_zero (pow_ne_zero _ (by linarith [hu v]))
  rw [hB, hC, Real.log_one, neg_zero, zero_sub,
    Real.log_mul (Finset.prod_ne_zero_iff.mpr hA0) (Finset.prod_ne_zero_iff.mpr hB0),
    Real.log_prod hA0, Real.log_prod hB0]
  simp only [Real.log_pow, Real.log_inv, mul_neg, Finset.sum_neg_distrib, Finset.mul_sum]
  push_cast
  ring

end K42WNFORM

open NumberField.AdelicHeight NumberField.AdelicLevel AutomorphicForm AutomorphicForm.WindowedSiegel in

theorem solution
    (F : Type) [Field F] [NumberField F] (x : AdeleRing (𝓞 F) F) :
    -Real.log (NumberField.AdelicHeight.adelicHeight F (unipotentGL2 x))
        - Real.log (NumberField.AdelicHeight.adelicHeight F (AutomorphicForm.adelicWeyl (𝓞 F) F * unipotentGL2 x)) =
      (∑ w : InfinitePlace F, (w.mult : ℝ) * Real.log (1 + ‖x.1 w‖ ^ 2)) +
        2 * ∑ᶠ v : HeightOneSpectrum (𝓞 F), Real.log (max 1 ‖x.2 v‖) := by

  have hw : ∀ i j : Fin 2, ((adelicWeyl (𝓞 F) F : AdelicGL2 (𝓞 F) F) :
      Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)) i j =
        algebraMap F (AdeleRing (𝓞 F) F) ((!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) F) i j) := by
    intro i j
    show ((globalPoints (𝓞 F) F gl2Weyl : AdelicGL2 (𝓞 F) F) :
      Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)) i j = _
    rw [globalPoints_apply, gl2Weyl_val]
  have hW := K42WNFORM.weyl_mul_unipotent_val (adelicWeyl (𝓞 F) F)
    (by rw [hw]; simp) (by rw [hw]; simp) (by rw [hw]; simp) (by rw [hw]; simp) x

  have hH1 : NumberField.AdelicHeight.adelicHeight F (unipotentGL2 x) = 1 := by
    unfold NumberField.AdelicHeight.adelicHeight WindowedSiegel.archHeight NumberField.AdelicHeight.finHeight
    have ha : ∀ w : InfinitePlace F,
        WindowedSiegel.localHeight (AdelicLevel.archComponent F w
          (AdelicLevel.glArch (𝓞 F) F (unipotentGL2 x))) = 1 := by
      intro w
      rw [K42WNFORM.localHeight_formula]
      simp only [AdelicLevel.archComponent_apply, AdelicLevel.glArch_apply, unipotentGL2_coe]
      simp [K42WNFORM.adele_fst_one, K42WNFORM.adele_fst_zero]
    have hf : ∀ v : HeightOneSpectrum (𝓞 F),
        finLocalHeight (AdelicLevel.finComponent (𝓞 F) F v
          (AdelicLevel.glFin (𝓞 F) F (unipotentGL2 x))) = 1 := by
      intro v
      rw [K42WNFORM.finLocalHeight_formula]
      simp only [AdelicLevel.finComponent_apply, AdelicLevel.glFin_apply, unipotentGL2_coe]
      simp [K42WNFORM.adele_snd_one, K42WNFORM.adele_snd_zero]
    simp only [ha, hf, one_pow, Finset.prod_const_one, finprod_one, mul_one]
  have hf2 : ∀ v : HeightOneSpectrum (𝓞 F),
      finLocalHeight (AdelicLevel.finComponent (𝓞 F) F v
        (AdelicLevel.glFin (𝓞 F) F (adelicWeyl (𝓞 F) F * unipotentGL2 x))) = ((max 1 ‖x.2 v‖) ^ 2)⁻¹ := by
    intro v
    rw [K42WNFORM.finLocalHeight_formula]
    simp only [AdelicLevel.finComponent_apply, AdelicLevel.glFin_apply, hW]
    simp [K42WNFORM.adele_snd_one, K42WNFORM.adele_snd_zero]
  have ha2 : ∀ w : InfinitePlace F,
      WindowedSiegel.localHeight (AdelicLevel.archComponent F w
        (AdelicLevel.glArch (𝓞 F) F (adelicWeyl (𝓞 F) F * unipotentGL2 x))) = (1 + ‖x.1 w‖ ^ 2)⁻¹ := by
    intro w
    rw [K42WNFORM.localHeight_formula]
    simp only [AdelicLevel.archComponent_apply, AdelicLevel.glArch_apply, hW]
    simp [K42WNFORM.adele_fst_one, K42WNFORM.adele_fst_zero]
  have hfin : (Function.mulSupport fun v : HeightOneSpectrum (𝓞 F) => ((max 1 ‖x.2 v‖) ^ 2)⁻¹).Finite := by
    have := hasFiniteMulSupport_finLocalHeight
      (AdelicLevel.glFin (𝓞 F) F (adelicWeyl (𝓞 F) F * unipotentGL2 x))
    simp only [hf2] at this
    exact this
  have hH2 : NumberField.AdelicHeight.adelicHeight F (adelicWeyl (𝓞 F) F * unipotentGL2 x) =
      (∏ w : InfinitePlace F, ((1 + ‖x.1 w‖ ^ 2)⁻¹) ^ w.mult) *
        ∏ᶠ v : HeightOneSpectrum (𝓞 F), ((max 1 ‖x.2 v‖) ^ 2)⁻¹ := by
    unfold NumberField.AdelicHeight.adelicHeight WindowedSiegel.archHeight NumberField.AdelicHeight.finHeight
    simp only [ha2, hf2]
  rw [hH1, hH2]
  exact K42WNFORM.bookkeeping (fun w : InfinitePlace F => w.mult) (fun w => ‖x.1 w‖ ^ 2)
    (fun w => by positivity) (fun v => max 1 ‖x.2 v‖) (fun v => le_max_left _ _) hfin
