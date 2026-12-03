import Definitions.Def_HopfAlgebra_FVectStructure
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.Data.FinEnum
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.RingTheory.Coalgebra.GroupLike
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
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
namespace P2MW.S_HopfAlgebra_exists_fVectStructure_isFCompatible_of_bialgEquiv

universe u v w x

set_option autoImplicit false

namespace FVTransE72

open HopfAlgebra

universe u' v' w' x'

variable {F : Type w'} [Field F] {R : Type u'} [CommRing R]
  {H : Type v'} [CommRing H] [Bialgebra R H] {H' : Type x'} [CommRing H'] [Bialgebra R H']

noncomputable def conj (e : H ≃ₐc[R] H') (f : H →ₐc[R] H) : H' →ₐc[R] H' :=
  (e : H →ₐc[R] H').comp (f.comp (e.symm : H' →ₐc[R] H))

theorem toAlgHom_conj (e : H ≃ₐc[R] H') (f : H →ₐc[R] H) :
    (conj e f : H' →ₐ[R] H') =
      ((e : H →ₐc[R] H') : H →ₐ[R] H').comp ((f : H →ₐ[R] H).comp ((e.symm : H' →ₐc[R] H) : H' →ₐ[R] H)) :=
  rfl

noncomputable def transport (fv : FVectStructure F R H) (e : H ≃ₐc[R] H') : FVectStructure F R H' where
  act a := conj e (fv.act a)
  act_one := by
    apply BialgHom.coe_algHom_injective
    apply AlgHom.ext
    intro x
    show e (fv.act 1 (e.symm x)) = x
    rw [fv.act_one]
    exact e.apply_symm_apply x
  act_mul a b := by
    apply BialgHom.coe_algHom_injective
    apply AlgHom.ext
    intro x
    show e (fv.act (a * b) (e.symm x)) = e (fv.act a (e.symm (e (fv.act b (e.symm x)))))
    rw [fv.act_mul, e.symm_apply_apply]
    rfl
  act_zero := by
    have h0 : ∀ y : H, fv.act 0 y = algebraMap R H (Coalgebra.counit y) := by
      intro y
      have h' : (fv.act 0 : H →ₐ[R] H) = (Algebra.ofId R H).comp (Bialgebra.counitAlgHom R H) :=
        WithConv.toConv_injective (by rw [fv.act_zero, AlgHom.convOne_def])
      simpa using DFunLike.congr_fun h' y
    rw [AlgHom.convOne_def]
    congr 1
    apply AlgHom.ext
    intro x
    show e (fv.act 0 (e.symm x)) = algebraMap R H' (Coalgebra.counit x)
    rw [h0, AlgHomClass.commutes]
    congr 1
    exact CoalgHomClass.counit_comp_apply (e.symm : H' →ₐc[R] H) x
  act_add a b := by
    rw [toAlgHom_conj, toAlgHom_conj, toAlgHom_conj]
    have h := fv.act_add a b
    have h2 : (fv.act (a + b) : H →ₐ[R] H) =
        (WithConv.toConv (fv.act a : H →ₐ[R] H) * WithConv.toConv (fv.act b : H →ₐ[R] H)).ofConv := by
      rw [← h, WithConv.ofConv_toConv]
    apply WithConv.ofConv_injective
    rw [WithConv.ofConv_toConv, h2, AlgHom.convMul_comp_bialgHom_distrib, WithConv.ofConv_toConv,
      WithConv.ofConv_toConv, AlgHom.comp_convMul_distrib, WithConv.ofConv_toConv, WithConv.ofConv_toConv]

theorem transport_act (fv : FVectStructure F R H) (e : H ≃ₐc[R] H') (a : F) :
    (transport fv e).act a = (e : H →ₐc[R] H').comp ((fv.act a).comp (e.symm : H' →ₐc[R] H)) := rfl

theorem isFCompatible_transport (fv : FVectStructure F R H) (e : H ≃ₐc[R] H') :
    IsFCompatible fv (transport fv e) (e : H →ₐc[R] H') := by
  intro a
  apply BialgHom.coe_algHom_injective
  apply AlgHom.ext
  intro x
  show e (fv.act a x) = e (fv.act a (e.symm (e x)))
  rw [e.symm_apply_apply]

theorem main (fv : FVectStructure F R H) (e : H ≃ₐc[R] H') :
    ∃ fv' : FVectStructure F R H',
      (∀ a : F, fv'.act a = (e : H →ₐc[R] H').comp ((fv.act a).comp (e.symm : H' →ₐc[R] H))) ∧
      IsFCompatible fv fv' (e : H →ₐc[R] H') :=
  ⟨transport fv e, transport_act fv e, isFCompatible_transport fv e⟩

end FVTransE72

theorem solution
    {F : Type w} [Field F] {R : Type u} [CommRing R]
    {H : Type v} [CommRing H] [Bialgebra R H] {H' : Type x} [CommRing H'] [Bialgebra R H']
    (σ : HopfAlgebra.FVectStructure F R H) (e : H ≃ₐc[R] H') :
    ∃ σ' : HopfAlgebra.FVectStructure F R H',
      (∀ a : F, σ'.act a = (e : H →ₐc[R] H').comp ((σ.act a).comp (e.symm : H' →ₐc[R] H))) ∧
      HopfAlgebra.IsFCompatible σ σ' (e : H →ₐc[R] H') :=
  FVTransE72.main σ e
