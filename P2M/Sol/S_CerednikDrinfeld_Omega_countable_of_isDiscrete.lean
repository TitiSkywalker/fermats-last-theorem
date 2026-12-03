import Definitions.Def_CerednikDrinfeld_DrinfeldHolomorphic
import Mathlib.Topology.Category.Compactum
import Definitions.Def_CerednikDrinfeld_DiscreteProjectiveAction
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
namespace P2MW.S_CerednikDrinfeld_Omega_countable_of_isDiscrete

set_option autoImplicit false

open scoped MatrixGroups
open CerednikDrinfeld.Omega

namespace Law3R2

variable {K₀ : Type} [Field K₀] {K : Type} [Field K] [Algebra K₀ K]
  {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀]

theorem exists_normalised (g₀ : GL (Fin 2) K₀) :
    ∃ g : GL (Fin 2) K₀, Matrix.ProjGenLinGroup.mk g = Matrix.ProjGenLinGroup.mk g₀ ∧
      (∀ i j : Fin 2, Valued.v (algebraMap K₀ K (g i j)) ≤ 1) ∧
      ∃ i j : Fin 2, Valued.v (algebraMap K₀ K (g i j)) = 1 := by
  classical
  obtain ⟨p, -, hp⟩ := Finset.exists_max_image (Finset.univ : Finset (Fin 2 × Fin 2))
    (fun p => Valued.v (algebraMap K₀ K (g₀ p.1 p.2))) Finset.univ_nonempty
  set m : K₀ := g₀ p.1 p.2 with hm_def
  have hm : m ≠ 0 := by
    intro hm0
    apply g₀.det_ne_zero
    have hall : ∀ i j : Fin 2, g₀ i j = 0 := by
      intro i j
      have h := hp (i, j) (Finset.mem_univ _)
      rw [hm0, map_zero, Valuation.map_zero, le_zero_iff, Valuation.zero_iff] at h
      exact (algebraMap K₀ K).injective (by rw [h, map_zero])
    rw [Matrix.det_fin_two]
    simp [hall]
  refine ⟨g₀ * Matrix.GeneralLinearGroup.scalar (Fin 2) (Units.mk0 m hm)⁻¹, ?_, ?_, ?_⟩
  · rw [map_mul, Matrix.ProjGenLinGroup.mk_scalar, mul_one]
  · have hentry : ∀ i j : Fin 2, (g₀ * Matrix.GeneralLinearGroup.scalar (Fin 2) (Units.mk0 m hm)⁻¹) i j = g₀ i j * m⁻¹ := by
      intro i j
      simp [Matrix.GeneralLinearGroup.scalar, Matrix.mul_apply, Matrix.diagonal_apply]
    have hvm : Valued.v (algebraMap K₀ K m) ≠ 0 := by
      rw [ne_eq, Valuation.zero_iff]; exact fun h => hm ((algebraMap K₀ K).injective (by rw [h, map_zero]))
    intro i j
    rw [hentry, map_mul, map_inv₀, Valuation.map_mul, Valuation.map_inv, mul_inv_le_iff₀ (zero_lt_iff.2 hvm),
      one_mul]
    exact hp (i, j) (Finset.mem_univ _)
  · refine ⟨p.1, p.2, ?_⟩
    have hentry : (g₀ * Matrix.GeneralLinearGroup.scalar (Fin 2) (Units.mk0 m hm)⁻¹) p.1 p.2 = g₀ p.1 p.2 * m⁻¹ := by
      simp [Matrix.GeneralLinearGroup.scalar, Matrix.mul_apply, Matrix.diagonal_apply]
    rw [hentry, ← hm_def, mul_inv_cancel₀ hm, map_one, Valuation.map_one]

end Law3R2

theorem solution
    {K₀ : Type} [Field K₀] {K : Type} [Field K] [Algebra K₀ K]
    {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀]
    (ϖ : PseudoUniformizer K₀ K) {G : Type} [Group G] (ρ : G →* PGL(2, K₀)) (hρ : IsDiscrete K ρ) :
    Countable G := by
  classical
  set q : Γ₀ := Valued.v (algebraMap K₀ K ϖ.ϖ) with hq
  have hq0 : q ≠ 0 := ϖ.pos.ne'
  let S : ℕ → Set G := fun N => {γ : G | ∃ g : GL (Fin 2) K₀, Matrix.ProjGenLinGroup.mk g = ρ γ ∧
      (∀ i j : Fin 2, Valued.v (algebraMap K₀ K (g i j)) ≤ 1) ∧
      q ^ N ≤ Valued.v (algebraMap K₀ K (Matrix.det (g : Matrix (Fin 2) (Fin 2) K₀)))}
  have hS : ∀ N, (S N).Finite := fun N => hρ (q ^ N) (pow_ne_zero N hq0)
  have hcov : ∀ γ : G, ∃ N, γ ∈ S N := by
    intro γ
    obtain ⟨g₀, hg₀⟩ := Matrix.ProjGenLinGroup.mk_surjective (ρ γ)
    obtain ⟨g, hg, hle, -⟩ := Law3R2.exists_normalised (K := K) g₀
    have hdet : Matrix.det (g : Matrix (Fin 2) (Fin 2) K₀) ≠ 0 := g.det_ne_zero
    obtain ⟨N, hN, -⟩ := ϖ.scale _ hdet
    exact ⟨N, g, hg.trans hg₀, hle, hN⟩
  have hc : (Set.univ : Set G).Countable :=
    (Set.countable_iUnion fun N => (hS N).countable).mono fun γ _ => Set.mem_iUnion.2 (hcov γ)
  exact Set.countable_univ_iff.1 hc
