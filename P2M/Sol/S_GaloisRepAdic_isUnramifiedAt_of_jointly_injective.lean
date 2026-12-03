import Mathlib.RingTheory.TensorProduct.Free
import Definitions.Def_GaloisRep_Adic
import Definitions.Def_GaloisRep_ResidualEquiv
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
namespace P2MW.S_GaloisRepAdic_isUnramifiedAt_of_jointly_injective

open scoped TensorProduct
open Module

namespace LCMazur

private theorem eq_zero_of_forall_toMatrix_eq_zero {R : Type} [CommRing R] {V : Type}
    [AddCommGroup V] [Module R V] {ι : Type} [Fintype ι] [DecidableEq ι] (b : Basis ι R V)
    (T : Module.End R V) (h : ∀ i j, LinearMap.toMatrix b b T i j = 0) : T = 0 :=
  (LinearMap.toMatrix b b).map_eq_zero_iff.mp (Matrix.ext fun i j => by rw [h, Matrix.zero_apply])

private theorem baseChange_eq_zero_iff {R : Type} [CommRing R] {V : Type} [AddCommGroup V]
    [Module R V] {ι : Type} [Fintype ι] [DecidableEq ι] (b : Basis ι R V) (B : Type) [CommRing B]
    [Algebra R B] (T : Module.End R V) :
    T.baseChange B = 0 ↔ ∀ i j, algebraMap R B (LinearMap.toMatrix b b T i j) = 0 := by
  rw [← (LinearMap.toMatrix (Algebra.TensorProduct.basis B b)
      (Algebra.TensorProduct.basis B b)).map_eq_zero_iff, LinearMap.toMatrix_baseChange,
    ← Matrix.ext_iff]
  simp only [Matrix.map_apply, Matrix.zero_apply]

private theorem eq_zero_of_baseChange_eq_zero_of_jointly_injective {P A B : Type} [CommRing P]
    [CommRing A] [CommRing B] (πA : P →+* A) (πB : P →+* B)
    (hinj : ∀ x, πA x = 0 → πB x = 0 → x = 0) {V : Type} [AddCommGroup V] [Module P V]
    [Module.Free P V] [Module.Finite P V] (T : Module.End P V)
    (hA : letI := πA.toAlgebra; T.baseChange A = 0)
    (hB : letI := πB.toAlgebra; T.baseChange B = 0) : T = 0 := by
  classical
  let b := Module.Free.chooseBasis P V
  refine eq_zero_of_forall_toMatrix_eq_zero b T fun i j => hinj _ ?_ ?_
  · letI := πA.toAlgebra
    exact (baseChange_eq_zero_iff b A T).mp hA i j
  · letI := πB.toAlgebra
    exact (baseChange_eq_zero_iff b B T).mp hB i j

end LCMazur

theorem solution {P A B : Type} [CommRing P]
    [IsLocalRing P] [CommRing A] [IsLocalRing A] [CommRing B] [IsLocalRing B]
    (πA : P →+* A) (hπA : IsLocalHom πA) (πB : P →+* B) (hπB : IsLocalHom πB)
    (hinj : ∀ x, πA x = 0 → πB x = 0 → x = 0) (ρ : GaloisRepAdic P) {q : ℕ}
    (hA : (ρ.baseChangeAlong πA hπA).IsUnramifiedAt q)
    (hB : (ρ.baseChangeAlong πB hπB).IsUnramifiedAt q) : ρ.IsUnramifiedAt q := by
  intro P' hP' σ hσ
  rw [← sub_eq_zero]
  refine LCMazur.eq_zero_of_baseChange_eq_zero_of_jointly_injective πA πB hinj (ρ.ρ σ - 1) ?_ ?_
  · letI := πA.toAlgebra
    have h1 : (ρ.ρ σ).baseChange A = 1 := hA P' hP' σ hσ
    rw [LinearMap.baseChange_sub, LinearMap.baseChange_one]; exact sub_eq_zero.mpr h1
  · letI := πB.toAlgebra
    have h1 : (ρ.ρ σ).baseChange B = 1 := hB P' hP' σ hσ
    rw [LinearMap.baseChange_sub, LinearMap.baseChange_one]; exact sub_eq_zero.mpr h1
