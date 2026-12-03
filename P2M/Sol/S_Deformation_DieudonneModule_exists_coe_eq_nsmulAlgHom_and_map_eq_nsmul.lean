import Mathlib
import Definitions.Def_Dieudonne_DatumAndHonda
import Definitions.Def_Dieudonne_WittVectorHom
import Definitions.Def_Dieudonne_WittHomColimit
import Definitions.Def_PDivisibleGroup_Basic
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
namespace P2MW.S_Deformation_DieudonneModule_exists_coe_eq_nsmulAlgHom_and_map_eq_nsmul

universe u v

set_option autoImplicit false

namespace R4K4cMAdd

open WithConv

private theorem map_nsmulAlgHom_of_mem_wittHom
    {R : Type u} [CommRing R] {p : ℕ} [Fact p.Prime] {m : ℕ}
    {A : Type v} [CommRing A] [Bialgebra R A]
    {x : TruncatedWittVector p m A} (hx : x ∈ Deformation.wittHom R p m A) (n : ℕ) :
    Deformation.TruncWitt.map (PDivisibleGroup.Hopf.nsmulAlgHom R A n).toRingHom x = n • x := by
  induction n with
  | zero =>
    have hfac : (PDivisibleGroup.Hopf.nsmulAlgHom R A 0).toRingHom =
        (algebraMap R A).comp (Bialgebra.counitAlgHom R A).toRingHom := by
      refine RingHom.ext fun a => ?_
      change PDivisibleGroup.Hopf.nsmulAlgHom R A 0 a = _
      rw [PDivisibleGroup.Hopf.nsmulAlgHom_zero_apply]
      rfl
    rw [hfac, ← Deformation.TruncWitt.map_map, Deformation.map_counit_of_mem_wittHom hx, map_zero,
      zero_smul]
  | succ n ih =>
    have h := Deformation.map_convMul_of_mem_wittHom (T := A) hx
      (toConv (PDivisibleGroup.Hopf.nsmulAlgHom R A n)) (toConv (AlgHom.id R A))
    rw [PDivisibleGroup.Hopf.nsmulAlgHom_succ, h, add_smul, one_smul]
    change Deformation.TruncWitt.map (PDivisibleGroup.Hopf.nsmulAlgHom R A n).toRingHom x +
      Deformation.TruncWitt.map (RingHom.id A) x = _
    rw [ih, Deformation.TruncWitt.map_id]

end R4K4cMAdd

theorem solution
    (R : Type u) [CommRing R] (p : ℕ) [Fact p.Prime]
    (A : Type v) [CommRing A] [HopfAlgebra R A] [Coalgebra.IsCocomm R A] (n : ℕ) :
    ∃ φ : A →ₐc[R] A, (φ : A →ₐ[R] A) = PDivisibleGroup.Hopf.nsmulAlgHom R A n ∧
      ∀ z : Deformation.DieudonneModule R p A,
        Deformation.DieudonneModule.map R p φ z = n • z := by
  classical

  let φ : A →ₐc[R] A := ((WithConv.toConv (BialgHom.id R A)) ^ n).ofConv
  have hφ : φ.toAlgHom = PDivisibleGroup.Hopf.nsmulAlgHom R A n := by
    have h := BialgHom.toAlgHom_convPow (WithConv.toConv (BialgHom.id R A)) n
    rw [WithConv.toConv_ofConv] at h
    change WithConv.toConv φ.toAlgHom = WithConv.toConv (AlgHom.id R A) ^ n at h
    exact (congrArg WithConv.ofConv h).trans rfl
  have hφ' : (φ : A →ₐ[R] A) = PDivisibleGroup.Hopf.nsmulAlgHom R A n := by
    rw [← hφ]
  refine ⟨φ, hφ', fun z => ?_⟩
  obtain ⟨m, x, rfl⟩ := Deformation.DieudonneModule.exists_of z
  rw [Deformation.DieudonneModule.map_of, ← map_nsmul]
  congr 1
  refine Subtype.ext ?_
  rw [Deformation.coe_wittHomMap, hφ', AddSubgroup.coe_nsmul]
  exact R4K4cMAdd.map_nsmulAlgHom_of_mem_wittHom x.2 n
