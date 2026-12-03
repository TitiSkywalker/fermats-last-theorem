import Definitions.Def_AutomorphicForm_SatakeCombinationCoeff
import Mathlib.CategoryTheory.Preadditive.Mat
import Definitions.Def_AutomorphicForm_ArithCuspRealization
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
namespace P2MW.S_AutomorphicForm_sum_slotFamilyCoeff_mul_prod_pow_mul_pow_eq_prod_eval_slotWord_div

set_option autoImplicit false

open IsDedekindDomain NumberField

open AutomorphicForm in

theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    [DecidableEq (HeightOneSpectrum (𝓞 K))]
    (ws : ∀ v : HeightOneSpectrum (𝓞 K), v.Extension (𝓞 L))
    (ks js : HeightOneSpectrum (𝓞 K) → ℕ) (T : Finset (HeightOneSpectrum (𝓞 K)))
    (a b : HeightOneSpectrum (𝓞 K) → ℂ) :
    ∑ m ∈ SatakeCombination.slotIndex K L ws ks js T,
        SatakeCombination.slotFamilyCoeff K L ws ks js T m *
          ∏ v ∈ T.attach, a v.1 ^ ((m v.1 v.2) 0) *
            ((HeckeEigensystem.cNorm v.1)⁻¹ * b v.1) ^ ((m v.1 v.2) 1) =
      ∏ v ∈ T, MvPolynomial.eval ![a v, b v] (SatakeCombination.slotWord K L ws v (ks v) (js v)) /
          HeckeEigensystem.cNorm (ws v).1 ^ js v := by

  have h1 : ∀ m ∈ SatakeCombination.slotIndex K L ws ks js T,
      SatakeCombination.slotFamilyCoeff K L ws ks js T m *
          ∏ v ∈ T.attach, a v.1 ^ ((m v.1 v.2) 0) *
            ((HeckeEigensystem.cNorm v.1)⁻¹ * b v.1) ^ ((m v.1 v.2) 1) =
        ∏ v ∈ T.attach, (SatakeCombination.slotCoeff K L ws v.1 (ks v.1) (js v.1) (m v.1 v.2) *
          (a v.1 ^ ((m v.1 v.2) 0) * ((HeckeEigensystem.cNorm v.1)⁻¹ * b v.1) ^ ((m v.1 v.2) 1))) := by
    intro m _
    rw [SatakeCombination.slotFamilyCoeff, ← Finset.prod_mul_distrib]
  rw [Finset.sum_congr rfl h1]

  have h2 := Finset.prod_sum T (fun v => (SatakeCombination.slotWord K L ws v (ks v) (js v)).support)
    (fun v r => SatakeCombination.slotCoeff K L ws v (ks v) (js v) r *
      (a v ^ (r 0) * ((HeckeEigensystem.cNorm v)⁻¹ * b v) ^ (r 1)))
  unfold SatakeCombination.slotIndex
  rw [← h2]
  refine Finset.prod_congr rfl fun v _ => ?_

  have hN : HeckeEigensystem.cNorm v ≠ 0 := HeckeEigensystem.cNorm_ne_zero v
  have hNw : HeckeEigensystem.cNorm (ws v).1 ≠ 0 := HeckeEigensystem.cNorm_ne_zero (ws v).1
  have h3 : ∀ r ∈ (SatakeCombination.slotWord K L ws v (ks v) (js v)).support,
      SatakeCombination.slotCoeff K L ws v (ks v) (js v) r *
          (a v ^ (r 0) * ((HeckeEigensystem.cNorm v)⁻¹ * b v) ^ (r 1)) =
        (SatakeCombination.slotWord K L ws v (ks v) (js v)).coeff r * (a v ^ (r 0) * b v ^ (r 1)) /
          HeckeEigensystem.cNorm (ws v).1 ^ js v := by
    intro r _
    simp only [SatakeCombination.slotCoeff, HeckeEigensystem.cNorm] at hN hNw ⊢
    have hNp : ((Ideal.absNorm v.asIdeal : ℕ) : ℂ) ^ (r 1) ≠ 0 := pow_ne_zero _ hN
    rw [mul_pow, inv_pow]
    field_simp
  rw [Finset.sum_congr rfl h3, ← Finset.sum_div]
  congr 1
  rw [MvPolynomial.eval_eq']
  refine Finset.sum_congr rfl fun r _ => ?_
  rw [Fin.prod_univ_two]
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
