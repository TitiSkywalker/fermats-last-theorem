import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib
import Definitions.Def_FLTPrelim_FreyPackage
import Definitions.Def_FLTPrelim_GaloisRep
import Definitions.Def_GaloisRep_CompletionBridge
import Definitions.Def_FLTPrelim_Ramification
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
namespace P2MW.S_PadicAlgCl_mem_inertiaSubgroupIn_iff_forall_norm_sub_lt_one

set_option autoImplicit false

open scoped TensorProduct

open scoped NNReal Pointwise

theorem solution
    (p : ℕ) [Fact p.Prime] (σ : PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p) :
    σ ∈ (padicIntegers p).inertiaSubgroupIn ℚ_[p] ↔
      ∀ x : PadicAlgCl p, ‖x‖ ≤ 1 → ‖σ x - x‖ < 1 := by
  classical
  set A : ValuationSubring (PadicAlgCl p) := padicIntegers p with hA

  have hmax : ∀ a : A, a ∈ IsLocalRing.maximalIdeal A ↔ ‖(a : PadicAlgCl p)‖ < 1 := by
    intro a
    rw [ValuationSubring.valuation_lt_one_iff,
      ← (Valuation.isEquiv_valuation_valuationSubring (Valued.v : Valuation (PadicAlgCl p) NNReal)).lt_one_iff_lt_one]
    show ‖(a : PadicAlgCl p)‖₊ < 1 ↔ _
    exact Iff.rfl

  have hstab : ∀ τ : PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p, τ ∈ A.decompositionSubgroup ℚ_[p] := by
    intro τ
    rw [ValuationSubring.decompositionSubgroup, MulAction.mem_stabilizer_iff]
    apply SetLike.ext
    intro x
    rw [ValuationSubring.mem_pointwise_smul_iff_inv_smul_mem, AlgEquiv.smul_def, hA, mem_padicIntegers_iff,
      mem_padicIntegers_iff, nnnorm_padicAlgCl_algEquiv]

  have key : ∀ d : A.decompositionSubgroup ℚ_[p],
      d ∈ A.inertiaSubgroup ℚ_[p] ↔ ∀ x : PadicAlgCl p, ‖x‖ ≤ 1 → ‖(d : PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p) x - x‖ < 1 := by
    intro d
    rw [ValuationSubring.inertiaSubgroup, MonoidHom.mem_ker]
    constructor
    · intro hd x hx
      set a : A := ⟨x, (mem_padicIntegers_iff p).2 (by exact_mod_cast hx)⟩ with ha
      have h1 : (MulSemiringAction.toRingAut (A.decompositionSubgroup ℚ_[p]) (IsLocalRing.ResidueField A) d)
          (IsLocalRing.residue A a) = IsLocalRing.residue A a := by rw [hd]; rfl
      rw [MulSemiringAction.toRingAut_apply, MulSemiringAction.toRingEquiv_apply, ← IsLocalRing.ResidueField.residue_smul] at h1
      have h2 : d • a - a ∈ IsLocalRing.maximalIdeal A := Ideal.Quotient.eq.mp h1
      rw [hmax] at h2
      exact h2
    · intro h
      apply RingEquiv.ext
      intro r
      obtain ⟨a, rfl⟩ := Ideal.Quotient.mk_surjective r
      show (MulSemiringAction.toRingAut (A.decompositionSubgroup ℚ_[p]) (IsLocalRing.ResidueField A) d)
          (IsLocalRing.residue A a) = IsLocalRing.residue A a
      rw [MulSemiringAction.toRingAut_apply, MulSemiringAction.toRingEquiv_apply, ← IsLocalRing.ResidueField.residue_smul]
      refine Ideal.Quotient.eq.mpr ?_
      rw [hmax]
      have hx : ‖(a : PadicAlgCl p)‖ ≤ 1 := by exact_mod_cast (mem_padicIntegers_iff p).1 a.2
      exact h a hx
  constructor
  · rintro ⟨d, hd, rfl⟩
    exact (key d).mp hd
  · intro h
    exact ⟨⟨σ, hstab σ⟩, (key ⟨σ, hstab σ⟩).mpr h, rfl⟩
