import Definitions.Def_LanglandsTunnell_CubicInduction_ArchSmooth3
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.Topology.Algebra.ProperAction.Basic
import Definitions.Def_AutomorphicForm_SmoothingKernel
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
namespace P2MW.S_LanglandsTunnell_CubicInduction_deriv_archRealLift3_mul_eq_of_upperTriangular_equivariant

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm
open LanglandsTunnell.CubicInduction

theorem solution
    (ν : Fin 3 → ℂ) (F : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ)
    (hB : ∀ e : Fin 3 → Fin 3 → ℝ, (∀ i j : Fin 3, j < i → e i j = 0) → (∀ i : Fin 3, 0 < e i i) →
      ∀ g : AdelicGL 3 (𝓞 ℚ) ℚ,
        F (WhittakerBlock.archRealLift3 e * g) =
          (∏ a : Fin 3, ((e a a : ℝ) : ℂ) ^ (ν a + (![1, 0, -1] : Fin 3 → ℂ) a)) * F g) :
    (∀ i j : Fin 3, i < j → ∀ g : AdelicGL 3 (𝓞 ℚ) ℚ,
      deriv (fun s : ℝ => F (WhittakerBlock.archRealLift3 (fun a b => (if a = b then (1 : ℝ) else 0) + if a = i ∧ b = j then s else 0) * g)) 0 = 0) ∧
    (∀ (c : Fin 3) (g : AdelicGL 3 (𝓞 ℚ) ℚ),
      deriv (fun s : ℝ => F (WhittakerBlock.archRealLift3 (fun a b => (if a = b then (1 : ℝ) else 0) + if a = c ∧ b = c then s else 0) * g)) 0 =
        (ν c + (![1, 0, -1] : Fin 3 → ℂ) c) * F g) := by

  set M : Fin 3 → Fin 3 → ℝ → (Fin 3 → Fin 3 → ℝ) :=
    fun i j s a b => (if a = b then (1 : ℝ) else 0) + if a = i ∧ b = j then s else 0 with hM
  have hupper : ∀ (i j : Fin 3), i ≤ j → ∀ (s : ℝ) (a b : Fin 3), b < a → M i j s a b = 0 := by
    intro i j hij s a b hba
    have h1 : a ≠ b := fun h => by rw [h] at hba; exact lt_irrefl _ hba
    have h2 : ¬ (a = i ∧ b = j) := fun h => by
      rcases h with ⟨rfl, rfl⟩; exact absurd (lt_of_lt_of_le hba hij) (lt_irrefl _)
    simp [hM, h1, h2]
  refine ⟨?_, ?_⟩
  ·
    intro i j hij g
    have hconst : ∀ s : ℝ, F (WhittakerBlock.archRealLift3 (M i j s) * g) = F g := by
      intro s
      have hpos : ∀ a : Fin 3, 0 < M i j s a a := fun a => by
        have : ¬ (a = i ∧ a = j) := fun h => by rcases h with ⟨rfl, h2⟩; exact absurd (h2 ▸ hij) (lt_irrefl _)
        simp [hM, this]
      rw [hB (M i j s) (fun a b hba => hupper i j hij.le s a b hba) hpos g]
      have : (∏ a : Fin 3, (((M i j s a a : ℝ)) : ℂ) ^ (ν a + (![1, 0, -1] : Fin 3 → ℂ) a)) = 1 := by
        refine Finset.prod_eq_one fun a _ => ?_
        have : ¬ (a = i ∧ a = j) := fun h => by rcases h with ⟨rfl, h2⟩; exact absurd (h2 ▸ hij) (lt_irrefl _)
        simp [hM, this]
      rw [this, one_mul]
    have : (fun s : ℝ => F (WhittakerBlock.archRealLift3 (M i j s) * g)) = fun _ => F g := funext hconst
    show deriv (fun s : ℝ => F (WhittakerBlock.archRealLift3 (M i j s) * g)) 0 = 0
    rw [this, deriv_const]
  ·
    intro c g
    show deriv (fun s : ℝ => F (WhittakerBlock.archRealLift3 (M c c s) * g)) 0 = _
    set z : ℂ := ν c + (![1, 0, -1] : Fin 3 → ℂ) c with hz
    have hnear : ∀ᶠ s in nhds (0 : ℝ), F (WhittakerBlock.archRealLift3 (M c c s) * g) =
        (((1 + s : ℝ)) : ℂ) ^ z * F g := by
      have hopen : ∀ᶠ s in nhds (0 : ℝ), -1 < s := by
        exact (isOpen_Ioi.mem_nhds (by norm_num : (-1 : ℝ) < 0))
      filter_upwards [hopen] with s hs
      have hdiag : ∀ a : Fin 3, M c c s a a = if a = c then 1 + s else 1 := fun a => by
        by_cases hac : a = c <;> simp [hM, hac]
      have hpos : ∀ a : Fin 3, 0 < M c c s a a := fun a => by
        rw [hdiag]; split_ifs <;> linarith
      rw [hB (M c c s) (fun a b hba => hupper c c le_rfl s a b hba) hpos g]
      congr 1
      rw [Finset.prod_eq_single c (fun a _ hac => by rw [hdiag, if_neg hac]; simp) (fun h => absurd (Finset.mem_univ c) h)]
      rw [hdiag, if_pos rfl, hz]
    rw [Filter.EventuallyEq.deriv_eq hnear]

    have hcast : (fun s : ℝ => (((1 + s : ℝ)) : ℂ) ^ z * F g) = fun s : ℝ => ((1 : ℂ) + (s : ℂ)) ^ z * F g := by
      funext s; push_cast; ring_nf
    rw [hcast]
    have h1 : HasDerivAt (fun w : ℂ => (1 : ℂ) + w) 1 ((0 : ℝ) : ℂ) := (hasDerivAt_id _).const_add 1
    have h2 : HasDerivAt (fun w : ℂ => ((1 : ℂ) + w) ^ z) (z * ((1 : ℂ) + ((0 : ℝ) : ℂ)) ^ (z - 1) * 1) ((0 : ℝ) : ℂ) :=
      h1.cpow_const (by simp [Complex.one_mem_slitPlane])
    have h2' : HasDerivAt (fun s : ℝ => ((1 : ℂ) + (s : ℂ)) ^ z) (z * ((1 : ℂ) + ((0 : ℝ) : ℂ)) ^ (z - 1) * 1) 0 :=
      h2.comp_ofReal
    have h3 := h2'.mul_const (F g)
    rw [h3.deriv, hz]
    simp
