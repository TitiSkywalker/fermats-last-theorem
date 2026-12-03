import Mathlib.Algebra.Category.BialgCat.Monoidal
import Mathlib
import Definitions.Def_PDivisibleGroup_CartierDuality
import Definitions.Def_HopfAlgebra_CartierDualMap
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
namespace P2MW.S_PDivisibleGroup_CartierDuality_pair_comp_eq_pair_comp_cartierTranspose

set_option autoImplicit false

open scoped TensorProduct

theorem solution
    {R : Type} [CommRing R] {p h : ℕ} {G G' : PDivisibleGroup R p h} (D : G.CartierDuality G')
    (v : ℕ) (u : G.level v →ₐc[R] G.level v)
    (L : Type) [CommRing L] [Algebra R L]
    (f : G.Point L v) (ψ : G'.Point L v) :
    D.pair L v (PDivisibleGroup.Point.ofAlgHom ((PDivisibleGroup.Point.toAlgHom f).comp (u : G.level v →ₐ[R] G.level v))) ψ =
      D.pair L v f (PDivisibleGroup.Point.ofAlgHom ((PDivisibleGroup.Point.toAlgHom ψ).comp
        (((D.equiv v).symm : CartierDual R (G.level v) →ₐc[R] G'.level v).comp
          ((CartierDual.map u).comp (D.equiv v : G'.level v →ₐc[R] CartierDual R (G.level v))) :
            G'.level v →ₐ[R] G'.level v))) := by
  classical
  rw [PDivisibleGroup.CartierDuality.pair_def, PDivisibleGroup.CartierDuality.pair_def]
  simp only [PDivisibleGroup.Point.toAlgHom_ofAlgHom, AlgHom.comp_apply]
  set b := Module.Free.chooseBasis R (G.level v) with hb

  have hT : ∀ μ : Module.Dual R (G.level v),
      ((((D.equiv v).symm : CartierDual R (G.level v) →ₐc[R] G'.level v).comp
          ((CartierDual.map u).comp (D.equiv v : G'.level v →ₐc[R] CartierDual R (G.level v))) :
            G'.level v →ₐ[R] G'.level v)) ((D.toDualEquiv v).symm μ) =
        (D.toDualEquiv v).symm (μ ∘ₗ (u : G.level v →ₗ[R] G.level v)) := by
    intro μ
    rw [PDivisibleGroup.CartierDuality.toDualEquiv_symm_apply,
      PDivisibleGroup.CartierDuality.toDualEquiv_symm_apply]
    show (D.equiv v).symm (CartierDual.map u ((D.equiv v) ((D.equiv v).symm
      (CartierDual.ofDual R (G.level v) μ)))) = _
    rw [BialgEquiv.apply_symm_apply]
    congr 1

  have hdual : ∀ i, (b.coord i) ∘ₗ (u : G.level v →ₗ[R] G.level v) =
      ∑ j, (b.coord i (u (b j))) • b.coord j := by
    intro i
    conv_lhs => rw [← Module.Basis.sum_dual_apply_smul_coord b ((b.coord i) ∘ₗ (u : G.level v →ₗ[R] G.level v))]
    rfl
  have hvec : ∀ j, u (b j) = ∑ i, (b.coord i (u (b j))) • b i := by
    intro j
    conv_lhs => rw [← b.sum_repr (u (b j))]
    simp only [Module.Basis.coord_apply]
  have hR : ∀ i, PDivisibleGroup.Point.toAlgHom ψ
        (((((D.equiv v).symm : CartierDual R (G.level v) →ₐc[R] G'.level v).comp
          ((CartierDual.map u).comp (D.equiv v : G'.level v →ₐc[R] CartierDual R (G.level v))) :
            G'.level v →ₐ[R] G'.level v)) ((D.toDualEquiv v).symm (b.coord i))) =
      ∑ j, (b.coord i (u (b j))) • PDivisibleGroup.Point.toAlgHom ψ ((D.toDualEquiv v).symm (b.coord j)) := by
    intro i
    rw [hT, hdual, map_sum, map_sum]
    refine Finset.sum_congr rfl (fun j _ => ?_)
    rw [map_smul, map_smul]
  have hL : ∀ j, PDivisibleGroup.Point.toAlgHom f ((u : G.level v →ₐ[R] G.level v) (b j)) =
      ∑ i, (b.coord i (u (b j))) • PDivisibleGroup.Point.toAlgHom f (b i) := by
    intro j
    have h1 : (u : G.level v →ₐ[R] G.level v) (b j) = u (b j) := rfl
    have h2 := congrArg (PDivisibleGroup.Point.toAlgHom f) (hvec j)
    rw [map_sum] at h2
    rw [h1, h2]
    refine Finset.sum_congr rfl (fun i _ => ?_)
    rw [map_smul]
  simp_rw [hR, hL, Finset.sum_mul, Finset.mul_sum, smul_mul_assoc, mul_smul_comm]
  rw [Finset.sum_comm]
