import Mathlib.NumberTheory.NumberField.AdeleRing
import Definitions.Def_NumberField_PrincipalLevel
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.RingTheory.LaurentSeries
import Mathlib.Tactic.Monotonicity.Lemmas
import Definitions.Def_AutomorphicForm_AdelicLsXi
import Definitions.Def_AutomorphicForm_SmoothAutomorphicFnAt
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
namespace P2MW.S_NumberField_AdelicLevel_centralScalar_finIncl_localUnit_mem_principalLevel_inf_finiteAdelicGL2Subgroup

set_option autoImplicit false

open NumberField NumberField.AdelicLevel IsDedekindDomain

theorem solution
    (K : Type) [Field K] [NumberField K]
    (N : Ideal (𝓞 K)) (v : HeightOneSpectrum (𝓞 K)) (hv : ¬ v.asIdeal ∣ N)
    (t : (v.adicCompletion K)ˣ) (ht : Valued.v (t : v.adicCompletion K) = 1) :
    AutomorphicForm.centralScalar (𝓞 K) K (Units.map (finIncl (𝓞 K) K) (localUnit (𝓞 K) K v t)) ∈
      principalLevel (𝓞 K) K N ⊓ AutomorphicForm.finiteAdelicGL2Subgroup K := by
  classical
  have hN : N ≠ ⊥ := by
    rintro rfl
    exact hv (dvd_zero _)

  set z : (AdeleRing (𝓞 K) K)ˣ := Units.map (finIncl (𝓞 K) K) (localUnit (𝓞 K) K v t) with hz
  set c := AutomorphicForm.centralScalar (𝓞 K) K z with hc
  have hcij : ∀ i j : Fin 2, ((c : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j) =
      if i = j then (z : AdeleRing (𝓞 K) K) else 0 := by
    intro i j
    simp [c, AutomorphicForm.centralScalar, Matrix.GeneralLinearGroup.scalar, Matrix.scalar_apply,
      Matrix.diagonal_apply]
  have hcinv : ∀ i j : Fin 2, (((c⁻¹ : GL (Fin 2) (AdeleRing (𝓞 K) K)) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j) =
      if i = j then ((z⁻¹ : (AdeleRing (𝓞 K) K)ˣ) : AdeleRing (𝓞 K) K) else 0 := by
    intro i j
    have : c⁻¹ = AutomorphicForm.centralScalar (𝓞 K) K z⁻¹ := by simp [c]
    rw [this]
    simp [AutomorphicForm.centralScalar, Matrix.GeneralLinearGroup.scalar, Matrix.scalar_apply,
      Matrix.diagonal_apply]

  have hz2 : (z : AdeleRing (𝓞 K) K).2 = (localUnit (𝓞 K) K v t : (FiniteAdeleRing (𝓞 K) K)ˣ) := rfl
  have hz1 : (z : AdeleRing (𝓞 K) K).1 = 1 := rfl
  have hzi2 : ((z⁻¹ : (AdeleRing (𝓞 K) K)ˣ) : AdeleRing (𝓞 K) K).2 =
      (localUnit (𝓞 K) K v t⁻¹ : (FiniteAdeleRing (𝓞 K) K)ˣ) := by
    rw [← map_inv, ← map_inv]; rfl
  have hti : Valued.v ((t⁻¹ : (v.adicCompletion K)ˣ) : v.adicCompletion K) = 1 := by
    rw [Units.val_inv_eq_inv_val, map_inv₀, ht, inv_one]
  have hint : ∀ s : (v.adicCompletion K)ˣ, Valued.v (s : v.adicCompletion K) = 1 →
      ((localUnit (𝓞 K) K v s : (FiniteAdeleRing (𝓞 K) K)ˣ) : FiniteAdeleRing (𝓞 K) K)
        ∈ integralFiniteAdeles (𝓞 K) K := by
    intro s hs w
    by_cases hw : w = v
    · subst hw
      rw [localUnit_apply_self, HeightOneSpectrum.mem_adicCompletionIntegers, hs]
    · rw [localUnit_apply_of_ne (𝓞 K) K v s hw]; exact one_mem _
  have hball : ∀ s : (v.adicCompletion K)ˣ, Valued.v (s : v.adicCompletion K) = 1 →
      ((localUnit (𝓞 K) K v s : (FiniteAdeleRing (𝓞 K) K)ˣ) : FiniteAdeleRing (𝓞 K) K) - 1
        ∈ idealBall (𝓞 K) K N := by
    intro s hs w
    by_cases hw : w = v
    · subst hw
      rw [coe_sub_apply, localUnit_apply_self, coe_one_apply, idealBound_eq_one_of_not_dvd hN hv]
      refine (Valuation.map_sub _ _ _).trans ?_
      rw [hs, Valuation.map_one, max_self]
    · rw [coe_sub_apply, localUnit_apply_of_ne (𝓞 K) K v s hw, coe_one_apply, sub_self, map_zero]
      exact zero_le'

  have key : ∀ (m : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) (s : (v.adicCompletion K)ˣ),
      Valued.v (s : v.adicCompletion K) = 1 →
      (∀ i j : Fin 2, m i j = if i = j then
        ((Units.map (finIncl (𝓞 K) K) (localUnit (𝓞 K) K v s) : (AdeleRing (𝓞 K) K)ˣ) : AdeleRing (𝓞 K) K)
        else 0) →
      IsLevelOneMatrix (𝓞 K) K N (fun i j => (m i j).2) := by
    intro m s hs hm
    have e : ∀ i j : Fin 2, (m i j).2 = if i = j then
        ((localUnit (𝓞 K) K v s : (FiniteAdeleRing (𝓞 K) K)ˣ) : FiniteAdeleRing (𝓞 K) K) else 0 := by
      intro i j; rw [hm i j]; split_ifs <;> rfl
    refine ⟨⟨fun i j => ?_, ?_⟩, ?_⟩
    · rw [e]; split_ifs
      · exact hint s hs
      · exact zero_mem_integralFiniteAdeles
    · show (m 1 0).2 ∈ _
      rw [e, if_neg (by decide)]; exact zero_mem_idealBall N
    · show (m 1 1).2 - 1 ∈ _
      rw [e, if_pos rfl]; exact hball s hs
  refine Subgroup.mem_inf.mpr ⟨?_, ?_⟩
  ·
    have hlev : c ∈ levelOne (𝓞 K) K N := by
      rw [mem_levelOne_iff, mem_finiteLevelOne_iff]
      refine ⟨?_, ?_⟩
      · have := key (c : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) t ht hcij
        exact this
      · rw [← map_inv]
        have hm' : ∀ i j : Fin 2, (((c⁻¹ : GL (Fin 2) (AdeleRing (𝓞 K) K)) : Matrix (Fin 2) (Fin 2)
            (AdeleRing (𝓞 K) K)) i j) = if i = j then
            ((Units.map (finIncl (𝓞 K) K) (localUnit (𝓞 K) K v t⁻¹) : (AdeleRing (𝓞 K) K)ˣ) :
              AdeleRing (𝓞 K) K) else 0 := by
          intro i j; rw [hcinv i j, ← map_inv, ← map_inv]
        exact key _ t⁻¹ hti hm'
    rw [mem_principalLevel_iff]
    refine ⟨hlev, ⟨c, hlev, ?_⟩⟩

    show weyl (𝓞 K) K * c * (weyl (𝓞 K) K)⁻¹ = c
    have hcomm : weyl (𝓞 K) K * c = c * weyl (𝓞 K) K := by
      apply Units.ext
      ext i j
      simp only [Units.val_mul, Matrix.mul_apply, Fin.sum_univ_two, hcij]
      fin_cases i <;> fin_cases j <;> simp [weyl]
    rw [hcomm, mul_inv_cancel_right]
  ·
    show glArch (𝓞 K) K c = 1
    apply Units.ext
    ext i j
    rw [glArch_apply, hcij]
    split_ifs with h
    · subst h; rw [hz1]; simp
    · rw [Units.val_one, Matrix.one_apply_ne h]; rfl
