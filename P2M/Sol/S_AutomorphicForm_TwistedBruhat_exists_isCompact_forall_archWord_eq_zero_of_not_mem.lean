import Definitions.Def_AutomorphicForm_ConstantTerm
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.Primrec.Basic
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.GroupTheory.IsPerfect
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Definitions.Def_NumberField_AdelicHaar
import Mathlib
import Definitions.Def_NumberField_AdelicLevel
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
namespace P2MW.S_AutomorphicForm_TwistedBruhat_exists_isCompact_forall_archWord_eq_zero_of_not_mem

set_option autoImplicit false

open NumberField NumberField.AdelicLevel AutomorphicForm

theorem solution
    (L : Type) [Field L] [NumberField L]
    (A : InfiniteAdeleRing L ≃+* InfiniteAdeleRing L) (hA : Continuous A) (hAs : Continuous A.symm)
    (φ : GL (Fin 2) (InfiniteAdeleRing L) → ℂ) (hφ : HasCompactSupport φ)
    (Ct : Set (InfiniteAdeleRing L)ˣ) (hCt : IsCompact Ct)
    (Kk : Set (GL (Fin 2) (InfiniteAdeleRing L))) (hKk : IsCompact Kk) :
    ∃ Cζ : Set (InfiniteAdeleRing L)ˣ, IsCompact Cζ ∧
      ∀ (y : InfiniteAdeleRing L) (t : (InfiniteAdeleRing L)ˣ) (k : GL (Fin 2) (InfiniteAdeleRing L))
        (ζ : (InfiniteAdeleRing L)ˣ), t ∈ Ct → k ∈ Kk → ζ ∉ Cζ →
        φ (k⁻¹ * unipotentGL2 (y * ((t⁻¹ : (InfiniteAdeleRing L)ˣ) : InfiniteAdeleRing L)) *
            diagOne (Units.map A.toRingHom.toMonoidHom t * t⁻¹) *
            Matrix.GeneralLinearGroup.scalar (Fin 2) (Units.map A.toRingHom.toMonoidHom ζ) *
            Matrix.GeneralLinearGroup.map A.toRingHom k) = 0 := by
  classical
  letI : Mul (Set (GL (Fin 2) (InfiniteAdeleRing L))) := Set.mul
  letI : Inv (Set (GL (Fin 2) (InfiniteAdeleRing L))) := Set.inv

  have hAm : Continuous (Matrix.GeneralLinearGroup.map (n := Fin 2) A.toRingHom) := by
    refine Continuous.units_map _ ?_
    exact Continuous.matrix_map continuous_id hA
  have hAsu : Continuous (Units.map A.symm.toRingHom.toMonoidHom :
      (InfiniteAdeleRing L)ˣ → (InfiniteAdeleRing L)ˣ) := Continuous.units_map _ hAs

  have hC1c : IsCompact (Kk * tsupport φ * (Matrix.GeneralLinearGroup.map (n := Fin 2) A.toRingHom '' Kk)⁻¹) :=
    (hKk.mul hφ).mul (hKk.image hAm).inv

  let π : GL (Fin 2) (InfiniteAdeleRing L) → InfiniteAdeleRing L × (InfiniteAdeleRing L)ᵐᵒᵖ := fun g =>
    ((g : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing L)) 1 1,
      MulOpposite.op (((g⁻¹ : GL (Fin 2) (InfiniteAdeleRing L)) : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing L)) 1 1))
  have hπ : Continuous π := by
    refine Continuous.prodMk ?_ (MulOpposite.continuous_op.comp ?_)
    · exact (Units.continuous_val.matrix_elem 1 1)
    · exact (Units.continuous_coe_inv.matrix_elem 1 1)
  have hCζ'c : IsCompact (Units.embedProduct (InfiniteAdeleRing L) ⁻¹'
      (π '' (Kk * tsupport φ * (Matrix.GeneralLinearGroup.map (n := Fin 2) A.toRingHom '' Kk)⁻¹))) :=
    (Units.isClosedEmbedding_embedProduct).isCompact_preimage (hC1c.image hπ)
  refine ⟨Units.map A.symm.toRingHom.toMonoidHom '' (Units.embedProduct (InfiniteAdeleRing L) ⁻¹'
      (π '' (Kk * tsupport φ * (Matrix.GeneralLinearGroup.map (n := Fin 2) A.toRingHom '' Kk)⁻¹))),
    hCζ'c.image hAsu, ?_⟩
  intro y t k ζ ht hk hζ
  by_contra hne
  apply hζ

  have hW := subset_tsupport φ (Function.mem_support.mpr hne)
  set n₁ := unipotentGL2 (y * ((t⁻¹ : (InfiniteAdeleRing L)ˣ) : InfiniteAdeleRing L)) with hn₁
  set d₁ := diagOne (Units.map A.toRingHom.toMonoidHom t * t⁻¹) with hd₁
  set s₁ := Matrix.GeneralLinearGroup.scalar (Fin 2) (Units.map A.toRingHom.toMonoidHom ζ) with hs₁
  set kA := Matrix.GeneralLinearGroup.map A.toRingHom k with hkA
  have hM : k * (k⁻¹ * n₁ * d₁ * s₁ * kA) * kA⁻¹ = n₁ * d₁ * s₁ := by group
  have hMmem : n₁ * d₁ * s₁ ∈
      Kk * tsupport φ * (Matrix.GeneralLinearGroup.map (n := Fin 2) A.toRingHom '' Kk)⁻¹ := by
    rw [← hM]
    refine Set.mul_mem_mul (Set.mul_mem_mul hk hW) ?_
    rw [Set.mem_inv, inv_inv]
    exact ⟨k, hk, hkA.symm⟩
  have hninv : n₁⁻¹ = unipotentGL2 (-(y * ((t⁻¹ : (InfiniteAdeleRing L)ˣ) : InfiniteAdeleRing L))) := by
    rw [hn₁]
    apply inv_eq_of_mul_eq_one_right
    rw [← unipotentGL2_add, add_neg_cancel, unipotentGL2_zero]

  have h11 : ((n₁ * d₁ * s₁ : GL (Fin 2) (InfiniteAdeleRing L)) : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing L)) 1 1 =
      ((Units.map A.toRingHom.toMonoidHom ζ : (InfiniteAdeleRing L)ˣ) : InfiniteAdeleRing L) := by
    simp [hn₁, hd₁, hs₁, Matrix.mul_apply, diagOne, Matrix.GeneralLinearGroup.scalar,
      Matrix.diagonal, Matrix.vecHead, Matrix.vecTail]
  have h11' : (((n₁ * d₁ * s₁)⁻¹ : GL (Fin 2) (InfiniteAdeleRing L)) : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing L)) 1 1 =
      (((Units.map A.toRingHom.toMonoidHom ζ)⁻¹ : (InfiniteAdeleRing L)ˣ) : InfiniteAdeleRing L) := by
    rw [mul_inv_rev, mul_inv_rev, hninv, hd₁, hs₁, ← map_inv, ← map_inv]
    simp [Matrix.mul_apply, diagOne, Matrix.GeneralLinearGroup.scalar,
      Matrix.diagonal, Matrix.vecHead, Matrix.vecTail]
  have hmem' : Units.map A.toRingHom.toMonoidHom ζ ∈ Units.embedProduct (InfiniteAdeleRing L) ⁻¹'
      (π '' (Kk * tsupport φ * (Matrix.GeneralLinearGroup.map (n := Fin 2) A.toRingHom '' Kk)⁻¹)) := by
    refine ⟨n₁ * d₁ * s₁, hMmem, ?_⟩
    simp only [π, Units.embedProduct_apply, h11, h11']
  refine ⟨_, hmem', ?_⟩
  ext
  simp
