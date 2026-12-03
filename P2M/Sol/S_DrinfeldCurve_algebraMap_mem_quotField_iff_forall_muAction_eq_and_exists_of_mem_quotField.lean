import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
import Mathlib
import Definitions.Def_DrinfeldCurve_FunctionField
import Definitions.Def_ModularCurve_FullLevelSemistableCoveringW2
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
namespace P2MW.S_DrinfeldCurve_algebraMap_mem_quotField_iff_forall_muAction_eq_and_exists_of_mem_quotField

set_option autoImplicit false

open DrinfeldCurve

theorem solution
    (q : ℕ) [Fact q.Prime] (k : Type) [Field k] [Algebra (GaloisField q 2) k] [IsDomain (CoordRing q k)]
    (C : Subgroup (rootsOfUnity (q + 1) (GaloisField q 2))) :
    (∀ b : CoordRing q k,
      algebraMap (CoordRing q k) (drinfeldFunctionField q k) b ∈ quotField q k C ↔
        ∀ ζ : ↥C, muAction q k (ζ : rootsOfUnity (q + 1) (GaloisField q 2)) b = b) ∧
    (∀ z : drinfeldFunctionField q k, z ∈ quotField q k C →
      ∃ g h : CoordRing q k,
        (∀ ζ : ↥C, muAction q k (ζ : rootsOfUnity (q + 1) (GaloisField q 2)) g = g) ∧
        (∀ ζ : ↥C, muAction q k (ζ : rootsOfUnity (q + 1) (GaloisField q 2)) h = h) ∧
        h ≠ 0 ∧ z * algebraMap (CoordRing q k) (drinfeldFunctionField q k) h =
          algebraMap (CoordRing q k) (drinfeldFunctionField q k) g) := by
  classical

  set F := drinfeldFunctionField q k with hF
  haveI : Fintype ↥C := Fintype.ofFinite ↥C
  let gen : ↥C → (drinfeldFunctionField q k ≃ₐ[k] drinfeldFunctionField q k) := fun ζ =>
    hFunctionFieldAction q k ⟨(1, ((ζ : rootsOfUnity (q + 1) (GaloisField q 2)) : (GaloisField q 2)ˣ)),
      one_mem_hSubgroup_of_mem q ζ⟩
  have hquot : quotField q k C = IntermediateField.fixedField (Subgroup.closure (Set.range gen)) := rfl
  have hinj : Function.Injective (algebraMap (CoordRing q k) (drinfeldFunctionField q k)) :=
    IsFractionRing.injective (CoordRing q k) (drinfeldFunctionField q k)

  have hgen : ∀ (ζ : ↥C) (b : CoordRing q k),
      gen ζ (algebraMap (CoordRing q k) (drinfeldFunctionField q k) b) =
        algebraMap (CoordRing q k) (drinfeldFunctionField q k) (muAction q k (ζ : rootsOfUnity (q + 1) (GaloisField q 2)) b) := by
    intro ζ b
    rw [show gen ζ = hFunctionFieldAction q k ⟨_, one_mem_hSubgroup_of_mem q (ζ : rootsOfUnity (q + 1) (GaloisField q 2))⟩ from rfl,
      hFunctionFieldAction_algebraMap, ← muAction_eq_hAction]

  have hmem : ∀ z : drinfeldFunctionField q k, z ∈ quotField q k C ↔ ∀ ζ : ↥C, gen ζ z = z := by
    intro z
    rw [hquot, IntermediateField.mem_fixedField_iff]
    constructor
    · intro h ζ; exact h (gen ζ) (Subgroup.subset_closure ⟨ζ, rfl⟩)
    · intro h f hf
      refine Subgroup.closure_induction (p := fun f _ => f z = z) ?_ ?_ ?_ ?_ hf
      · rintro f ⟨ζ, rfl⟩; exact h ζ
      · rfl
      · intro f g _ _ hf hg; rw [AlgEquiv.mul_apply, hg, hf]
      · intro f _ hf
        rw [AlgEquiv.aut_inv, AlgEquiv.symm_apply_eq]; exact hf.symm

  have part1 : ∀ b : CoordRing q k,
      algebraMap (CoordRing q k) (drinfeldFunctionField q k) b ∈ quotField q k C ↔
        ∀ ζ : ↥C, muAction q k (ζ : rootsOfUnity (q + 1) (GaloisField q 2)) b = b := by
    intro b
    rw [hmem]
    refine forall_congr' fun ζ => ?_
    rw [hgen]
    exact hinj.eq_iff
  refine ⟨part1, ?_⟩

  intro z hz
  obtain ⟨a, d, hd, rfl⟩ := IsFractionRing.div_surjective (A := CoordRing q k) z
  have hd0 : (d : CoordRing q k) ≠ 0 := nonZeroDivisors.ne_zero hd

  set hN : CoordRing q k := ∏ ζ : ↥C, muAction q k (ζ : rootsOfUnity (q + 1) (GaloisField q 2)) d with hhN
  set P : CoordRing q k := ∏ ζ ∈ (Finset.univ : Finset ↥C).erase 1, muAction q k (ζ : rootsOfUnity (q + 1) (GaloisField q 2)) d with hP
  have hNeq : hN = d * P := by
    rw [hhN, hP, ← Finset.mul_prod_erase (Finset.univ : Finset ↥C) _ (Finset.mem_univ (1 : ↥C))]
    congr 1
    rw [OneMemClass.coe_one, map_one]; rfl
  have hNinv : ∀ ζ : ↥C, muAction q k (ζ : rootsOfUnity (q + 1) (GaloisField q 2)) hN = hN := by
    intro ζ
    rw [hhN, map_prod]
    simp_rw [← AlgEquiv.mul_apply, ← map_mul]
    exact Fintype.prod_equiv (Equiv.mulLeft ζ) _ _ (fun η => rfl)
  have hN0 : hN ≠ 0 := by
    rw [hhN, Finset.prod_ne_zero_iff]
    intro ζ _ h0
    exact hd0 ((muAction q k (ζ : rootsOfUnity (q + 1) (GaloisField q 2))).injective (by rw [h0, map_zero]))
  have hzN : algebraMap (CoordRing q k) (drinfeldFunctionField q k) a / algebraMap (CoordRing q k) (drinfeldFunctionField q k) d *
      algebraMap (CoordRing q k) (drinfeldFunctionField q k) hN =
        algebraMap (CoordRing q k) (drinfeldFunctionField q k) (a * P) := by
    have hdne : algebraMap (CoordRing q k) (drinfeldFunctionField q k) d ≠ 0 := (map_ne_zero_iff _ hinj).mpr hd0
    rw [hNeq, map_mul, map_mul, ← mul_assoc, div_mul_cancel₀ _ hdne]
  refine ⟨a * P, hN, ?_, hNinv, hN0, hzN⟩

  rw [← part1, ← hzN]
  exact mul_mem hz ((part1 hN).mpr hNinv)
