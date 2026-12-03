import Mathlib.Algebra.Lie.BaseChange
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Coalgebra.CoassocSimps
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_HopfAlgebra_HopfKer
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
namespace P2MW.S_HopfAlgebra_hopfKer_baseChange_toSubmodule_eq_range_baseChange

open scoped TensorProduct

universe u v w

set_option autoImplicit false

namespace S1A

theorem main
    {R : Type u} [CommRing R] (R₁ : Type u) [CommRing R₁] [Algebra R R₁] [Module.Flat R R₁]
    {H : Type v} [CommRing H] [HopfAlgebra R H]
    {H' : Type w} [CommRing H'] [HopfAlgebra R H']
    (qc : H →ₐc[R] H') :
    Subalgebra.toSubmodule
        (HopfAlgebra.hopfKer (Bialgebra.TensorProduct.map (BialgHom.id R₁ R₁) qc :
          R₁ ⊗[R] H →ₐc[R₁] R₁ ⊗[R] H'))
      = LinearMap.range ((HopfAlgebra.hopfKer qc).val.toLinearMap.baseChange R₁) := by
  classical
  set qc₁ : R₁ ⊗[R] H →ₐc[R₁] R₁ ⊗[R] H' := Bialgebra.TensorProduct.map (BialgHom.id R₁ R₁) qc
    with hqc₁

  let D : H →ₗ[R] H ⊗[R] H' :=
    (HopfAlgebra.coaction qc).toLinearMap - (Algebra.TensorProduct.includeLeft : H →ₐ[R] H ⊗[R] H').toLinearMap
  have hD : ∀ a, D a = HopfAlgebra.coaction qc a - a ⊗ₜ[R] 1 := fun a => rfl
  have hexact : Function.Exact (HopfAlgebra.hopfKer qc).val.toLinearMap D := by
    rw [LinearMap.exact_iff]
    ext a
    rw [LinearMap.mem_ker, hD, sub_eq_zero, LinearMap.mem_range]
    constructor
    · intro ha
      exact ⟨⟨a, (HopfAlgebra.mem_hopfKer_iff qc a).mpr ha⟩, rfl⟩
    · rintro ⟨k, rfl⟩
      exact (HopfAlgebra.mem_hopfKer_iff qc _).mp k.2
  have hker₁ : LinearMap.ker (D.lTensor R₁) =
      LinearMap.range ((HopfAlgebra.hopfKer qc).val.toLinearMap.lTensor R₁) :=
    LinearMap.exact_iff.mp (Module.Flat.lTensor_exact R₁ hexact)

  let Θ : (R₁ ⊗[R] H) ⊗[R₁] (R₁ ⊗[R] H') ≃ₗ[R₁] R₁ ⊗[R] (H ⊗[R] H') :=
    (TensorProduct.AlgebraTensorModule.cancelBaseChange R R₁ R₁ (R₁ ⊗[R] H) H').trans
      (TensorProduct.AlgebraTensorModule.assoc R R R₁ R₁ H H')
  have hΘ : ∀ (r s : R₁) (h : H) (h' : H'),
      Θ ((r ⊗ₜ[R] h) ⊗ₜ[R₁] (s ⊗ₜ[R] h')) = (s * r) ⊗ₜ[R] (h ⊗ₜ[R] h') := by
    intro r s h h'
    show TensorProduct.AlgebraTensorModule.assoc R R R₁ R₁ H H'
        (TensorProduct.AlgebraTensorModule.cancelBaseChange R R₁ R₁ (R₁ ⊗[R] H) H'
          ((r ⊗ₜ[R] h) ⊗ₜ[R₁] (s ⊗ₜ[R] h'))) = (s * r) ⊗ₜ[R] (h ⊗ₜ[R] h')
    rw [TensorProduct.AlgebraTensorModule.cancelBaseChange_tmul, TensorProduct.smul_tmul', smul_eq_mul,
      TensorProduct.AlgebraTensorModule.assoc_tmul]
  let ΘR : (R₁ ⊗[R] H) ⊗[R₁] (R₁ ⊗[R] H') →ₗ[R] R₁ ⊗[R] (H ⊗[R] H') := Θ.toLinearMap.restrictScalars R
  have hΘR : ∀ z, ΘR z = Θ z := fun _ => rfl

  have hco_lin : ΘR ∘ₗ ((HopfAlgebra.coaction qc₁).toLinearMap.restrictScalars R)
      = (HopfAlgebra.coaction qc).toLinearMap.lTensor R₁ := by
    refine TensorProduct.ext' fun r h => ?_
    show Θ (HopfAlgebra.coaction qc₁ (r ⊗ₜ[R] h)) = (HopfAlgebra.coaction qc).toLinearMap.lTensor R₁ (r ⊗ₜ[R] h)
    rw [LinearMap.lTensor_tmul, AlgHom.toLinearMap_apply, HopfAlgebra.coaction_apply,
      HopfAlgebra.coaction_apply, TensorProduct.comul_tmul, CommSemiring.comul_apply]

    let L₁ : H ⊗[R] H →ₗ[R] R₁ ⊗[R] (H ⊗[R] H') :=
      ΘR ∘ₗ ((Algebra.TensorProduct.map (AlgHom.id R₁ (R₁ ⊗[R] H)) (qc₁ : R₁ ⊗[R] H →ₐ[R₁] R₁ ⊗[R] H')).toLinearMap.restrictScalars R)
        ∘ₗ ((TensorProduct.AlgebraTensorModule.tensorTensorTensorComm R R₁ R R₁ R₁ R₁ H H).toLinearMap.restrictScalars R)
        ∘ₗ (TensorProduct.mk R (R₁ ⊗[R₁] R₁) (H ⊗[R] H) ((1 : R₁) ⊗ₜ[R₁] r))
    let L₂ : H ⊗[R] H →ₗ[R] R₁ ⊗[R] (H ⊗[R] H') :=
      (TensorProduct.mk R R₁ (H ⊗[R] H') r) ∘ₗ (Algebra.TensorProduct.map (AlgHom.id R H) (qc : H →ₐ[R] H')).toLinearMap
    have hL : L₁ = L₂ := by
      refine TensorProduct.ext' fun a b => ?_
      show Θ (Algebra.TensorProduct.map (AlgHom.id R₁ (R₁ ⊗[R] H)) (qc₁ : R₁ ⊗[R] H →ₐ[R₁] R₁ ⊗[R] H')
          (TensorProduct.AlgebraTensorModule.tensorTensorTensorComm R R₁ R R₁ R₁ R₁ H H
            (((1 : R₁) ⊗ₜ[R₁] r) ⊗ₜ[R] (a ⊗ₜ[R] b))))
        = r ⊗ₜ[R] (Algebra.TensorProduct.map (AlgHom.id R H) (qc : H →ₐ[R] H') (a ⊗ₜ[R] b))
      rw [TensorProduct.AlgebraTensorModule.tensorTensorTensorComm_tmul, Algebra.TensorProduct.map_tmul,
        Algebra.TensorProduct.map_tmul, AlgHom.id_apply, AlgHom.id_apply]
      show Θ ((1 ⊗ₜ[R] a) ⊗ₜ[R₁] (qc₁ (r ⊗ₜ[R] b))) = r ⊗ₜ[R] (a ⊗ₜ[R] qc b)
      rw [hqc₁, Bialgebra.TensorProduct.map_tmul, hΘ, mul_one]
      rfl
    exact LinearMap.congr_fun hL (Coalgebra.comul (R := R) h)
  have hco : ∀ x : R₁ ⊗[R] H,
      Θ (HopfAlgebra.coaction qc₁ x) = (HopfAlgebra.coaction qc).toLinearMap.lTensor R₁ x :=
    fun x => LinearMap.congr_fun hco_lin x

  have hone_lin : ΘR ∘ₗ (((TensorProduct.mk R₁ (R₁ ⊗[R] H) (R₁ ⊗[R] H')).flip (1 : R₁ ⊗[R] H')).restrictScalars R)
      = (Algebra.TensorProduct.includeLeft : H →ₐ[R] H ⊗[R] H').toLinearMap.lTensor R₁ := by
    refine TensorProduct.ext' fun r h => ?_
    show Θ ((r ⊗ₜ[R] h) ⊗ₜ[R₁] (1 : R₁ ⊗[R] H')) = _
    rw [Algebra.TensorProduct.one_def, hΘ, one_mul, LinearMap.lTensor_tmul, AlgHom.toLinearMap_apply,
      Algebra.TensorProduct.includeLeft_apply]
  have hone : ∀ x : R₁ ⊗[R] H,
      Θ (x ⊗ₜ[R₁] (1 : R₁ ⊗[R] H')) =
        (Algebra.TensorProduct.includeLeft : H →ₐ[R] H ⊗[R] H').toLinearMap.lTensor R₁ x :=
    fun x => LinearMap.congr_fun hone_lin x

  ext x
  rw [Subalgebra.mem_toSubmodule, HopfAlgebra.mem_hopfKer_iff, LinearMap.mem_range]
  constructor
  · intro hx
    have hmem : x ∈ LinearMap.ker (D.lTensor R₁) := by
      rw [LinearMap.mem_ker, LinearMap.lTensor_sub, LinearMap.sub_apply, ← hco, ← hone, hx, sub_self]
    rw [hker₁, LinearMap.mem_range] at hmem
    obtain ⟨y, hy⟩ := hmem
    exact ⟨y, (congrFun (LinearMap.baseChange_eq_ltensor _) y).trans hy⟩
  · rintro ⟨y, rfl⟩
    apply Θ.injective
    rw [hco, hone]
    have hmem : (HopfAlgebra.hopfKer qc).val.toLinearMap.lTensor R₁ y ∈ LinearMap.ker (D.lTensor R₁) := by
      rw [hker₁]; exact ⟨y, rfl⟩
    rw [LinearMap.mem_ker, LinearMap.lTensor_sub, LinearMap.sub_apply, sub_eq_zero] at hmem
    rw [congrFun (LinearMap.baseChange_eq_ltensor _) y]
    exact hmem

end S1A

theorem solution
    {R : Type u} [CommRing R] (R₁ : Type u) [CommRing R₁] [Algebra R R₁] [Module.Flat R R₁]
    {H : Type v} [CommRing H] [HopfAlgebra R H]
    {H' : Type w} [CommRing H'] [HopfAlgebra R H']
    (qc : H →ₐc[R] H') :
    Subalgebra.toSubmodule
        (HopfAlgebra.hopfKer (Bialgebra.TensorProduct.map (BialgHom.id R₁ R₁) qc :
          R₁ ⊗[R] H →ₐc[R₁] R₁ ⊗[R] H'))
      = LinearMap.range ((HopfAlgebra.hopfKer qc).val.toLinearMap.baseChange R₁) :=
  S1A.main R₁ qc
