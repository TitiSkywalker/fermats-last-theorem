import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Graph
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ReduceModChar
import Mathlib
import Definitions.Def_AlgebraicGeometry_SplitTorusMu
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
namespace P2MW.S_AlgebraicGeometry_SplitTorus_convPow_eq_one_and_comp_mapDomain_convMul

set_option autoImplicit false

universe u v

open AlgebraicGeometry AlgebraicGeometry.SplitTorus

theorem solution
    (S : Type u) [CommRing S] (T : Type u) [CommRing T] [Algebra S T] (t m : ℕ) :
    (∀ χ : WithConv (muCoord S t m →ₐ[S] T), χ ^ m = 1) ∧
    (∀ χ χ' : WithConv (muCoord S t m →ₐ[S] T),
      WithConv.toConv ((χ * χ').ofConv.comp (AddMonoidAlgebra.mapDomainAlgHom S S
          (AddMonoidHom.pi fun i => (Int.castAddHom (ZMod m)).comp (Pi.evalAddMonoidHom (fun _ : Fin t => ℤ) i)))) =
        WithConv.toConv (χ.ofConv.comp (AddMonoidAlgebra.mapDomainAlgHom S S
          (AddMonoidHom.pi fun i => (Int.castAddHom (ZMod m)).comp (Pi.evalAddMonoidHom (fun _ : Fin t => ℤ) i)))) * WithConv.toConv (χ'.ofConv.comp (AddMonoidAlgebra.mapDomainAlgHom S S
          (AddMonoidHom.pi fun i => (Int.castAddHom (ZMod m)).comp (Pi.evalAddMonoidHom (fun _ : Fin t => ℤ) i))))) ∧
    (WithConv.toConv ((1 : WithConv (muCoord S t m →ₐ[S] T)).ofConv.comp (AddMonoidAlgebra.mapDomainAlgHom S S
          (AddMonoidHom.pi fun i => (Int.castAddHom (ZMod m)).comp (Pi.evalAddMonoidHom (fun _ : Fin t => ℤ) i)))) =
      (1 : WithConv (torusCoord S t →ₐ[S] T))) := by
  classical

  set F : torusCoord S t →ₐ[S] muCoord S t m := AddMonoidAlgebra.mapDomainAlgHom S S
    (AddMonoidHom.pi fun i => (Int.castAddHom (ZMod m)).comp (Pi.evalAddMonoidHom (fun _ : Fin t => ℤ) i)) with hF

  have hglμ : ∀ (χ ψ : WithConv (muCoord S t m →ₐ[S] T)) (g : Fin t → ZMod m),
      (χ * ψ).ofConv (AddMonoidAlgebra.single g 1) =
        χ.ofConv (AddMonoidAlgebra.single g 1) * ψ.ofConv (AddMonoidAlgebra.single g 1) := by
    intro χ ψ g
    rw [AlgHom.convMul_def]
    simp [AddMonoidAlgebra.comul_single, Algebra.TensorProduct.lmul'_apply_tmul]
  have hglT : ∀ (χ ψ : WithConv (torusCoord S t →ₐ[S] T)) (g : Fin t → ℤ),
      (χ * ψ).ofConv (AddMonoidAlgebra.single g 1) =
        χ.ofConv (AddMonoidAlgebra.single g 1) * ψ.ofConv (AddMonoidAlgebra.single g 1) := by
    intro χ ψ g
    rw [AlgHom.convMul_def]
    simp [AddMonoidAlgebra.comul_single, Algebra.TensorProduct.lmul'_apply_tmul]
  have honeμ : ∀ g : Fin t → ZMod m,
      (1 : WithConv (muCoord S t m →ₐ[S] T)).ofConv (AddMonoidAlgebra.single g 1) = 1 := by
    intro g
    rw [AlgHom.convOne_def]
    simp [AddMonoidAlgebra.counit_single]
  have honeT : ∀ g : Fin t → ℤ,
      (1 : WithConv (torusCoord S t →ₐ[S] T)).ofConv (AddMonoidAlgebra.single g 1) = 1 := by
    intro g
    rw [AlgHom.convOne_def]
    simp [AddMonoidAlgebra.counit_single]
  have hFs : ∀ g : Fin t → ℤ, F (AddMonoidAlgebra.single g 1) =
      AddMonoidAlgebra.single ((AddMonoidHom.pi fun i => (Int.castAddHom (ZMod m)).comp
        (Pi.evalAddMonoidHom (fun _ : Fin t => ℤ) i)) g) 1 := by
    intro g
    simp [hF, AddMonoidAlgebra.mapDomain_single]
  refine ⟨?_, ?_, ?_⟩
  ·
    intro χ
    have hpow : ∀ (k : ℕ) (g : Fin t → ZMod m),
        (χ ^ k).ofConv (AddMonoidAlgebra.single g 1) = (χ.ofConv (AddMonoidAlgebra.single g 1)) ^ k := by
      intro k g
      induction k with
      | zero => rw [pow_zero, pow_zero, honeμ]
      | succ k ih => rw [pow_succ, hglμ, ih, pow_succ]
    have hext : (χ ^ m).ofConv = (1 : WithConv (muCoord S t m →ₐ[S] T)).ofConv := by
      apply AddMonoidAlgebra.algHom_ext
      intro g
      rw [hpow, honeμ, ← map_pow, AddMonoidAlgebra.single_pow, one_pow]
      have hmg : m • g = 0 := by
        funext j; simp
      rw [hmg]
      exact map_one χ.ofConv
      exact Subsingleton.elim _ _
    exact congrArg WithConv.toConv hext
  ·
    intro χ χ'
    apply WithConv.ofConv_injective
    show (χ * χ').ofConv.comp F =
      (WithConv.toConv (χ.ofConv.comp F) * WithConv.toConv (χ'.ofConv.comp F)).ofConv
    apply AddMonoidAlgebra.algHom_ext
    intro g
    rw [hglT, AlgHom.comp_apply, hFs, hglμ]
    simp only [WithConv.ofConv_toConv, AlgHom.comp_apply, hFs]
    exact Subsingleton.elim _ _
  ·
    apply WithConv.ofConv_injective
    show (1 : WithConv (muCoord S t m →ₐ[S] T)).ofConv.comp F = (1 : WithConv (torusCoord S t →ₐ[S] T)).ofConv
    apply AddMonoidAlgebra.algHom_ext
    intro g
    rw [AlgHom.comp_apply, hFs, honeμ, honeT]
    exact Subsingleton.elim _ _
