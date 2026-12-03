import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Order.SuccPred.Tree
import Mathlib
import Definitions.Def_HopfAlgebra_CartierDualInstances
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
namespace P2MW.S_CartierDual_isLocalRing_cartierDual_of_bialgHom_surjective

set_option autoImplicit false

open scoped TensorProduct

set_option maxHeartbeats 6400000 in
theorem solution
    (R : Type) [CommRing R]
    (H : Type) [CommRing H] [HopfAlgebra R H] [Module.Finite R H] [Module.Free R H] [Coalgebra.IsCocomm R H]
    (HV : Type) [CommRing HV] [HopfAlgebra R HV] [Module.Finite R HV] [Module.Free R HV]
    [Coalgebra.IsCocomm R HV] [Nontrivial HV]
    (π : H →ₐc[R] HV) (hπ : Function.Surjective π)
    (hdual : IsLocalRing (CartierDual R H)) :
    IsLocalRing (CartierDual R HV) := by
  classical
  haveI := hdual

  haveI : Nontrivial R := Module.nontrivial R HV
  haveI : Nontrivial (CartierDual R HV) := by
    refine ⟨⟨0, 1, fun h => ?_⟩⟩
    have h1 : (1 : CartierDual R HV) 1 = 0 := by rw [← h]; rfl
    rw [CartierDual.one_apply, Bialgebra.counit_one] at h1
    exact one_ne_zero h1

  have hnat : ∀ (φ ψ : Module.Dual R HV) (x : H ⊗[R] H),
      TensorProduct.dualDistrib R HV HV (φ ⊗ₜ[R] ψ)
          (TensorProduct.map (π : H →ₐc[R] HV).toLinearMap (π : H →ₐc[R] HV).toLinearMap x) =
        TensorProduct.dualDistrib R H H
          ((φ ∘ₗ (π : H →ₐc[R] HV).toLinearMap) ⊗ₜ[R] (ψ ∘ₗ (π : H →ₐc[R] HV).toLinearMap)) x := by
    intro φ ψ x
    induction x using TensorProduct.induction_on with
    | zero => simp
    | tmul a b => simp [TensorProduct.dualDistrib_apply]
    | add x y hx hy => simp only [map_add, hx, hy]
  let t : CartierDual R HV →ₐ[R] CartierDual R H :=
    { toFun := fun φ => CartierDual.ofDual R H ((CartierDual.toDual R HV φ) ∘ₗ (π : H →ₐc[R] HV).toLinearMap)
      map_one' := by
        apply CartierDual.ext; intro a
        simp only [CartierDual.ofDual_apply, LinearMap.comp_apply, CartierDual.toDual_apply, CartierDual.one_apply]
        exact CoalgHomClass.counit_comp_apply π a
      map_mul' := fun φ ψ => by
        apply CartierDual.ext; intro a
        simp only [CartierDual.ofDual_apply, LinearMap.comp_apply, CartierDual.toDual_apply, CartierDual.mul_apply]
        rw [show (π : H →ₐc[R] HV).toLinearMap a = π a from rfl, ← CoalgHomClass.map_comp_comul_apply π a]
        exact hnat _ _ _
      map_zero' := by apply CartierDual.ext; intro a; rfl
      map_add' := fun φ ψ => by apply CartierDual.ext; intro a; rfl
      commutes' := fun r => by
        apply CartierDual.ext; intro a
        simp only [CartierDual.ofDual_apply, LinearMap.comp_apply, CartierDual.toDual_apply,
          CartierDual.algebraMap_apply]
        rw [show (π : H →ₐc[R] HV).toLinearMap a = π a from rfl, CoalgHomClass.counit_comp_apply π a] }
  have ht : ∀ φ a, t φ a = φ (π a) := fun φ a => rfl
  have htinj : Function.Injective t := by
    intro φ ψ h
    apply CartierDual.ext; intro b
    obtain ⟨a, rfl⟩ := hπ b
    rw [← ht, ← ht, h]

  let B : Subalgebra R (CartierDual R H) := t.range
  haveI : Algebra.IsIntegral B (CartierDual R H) :=
    ⟨fun a => (Algebra.IsIntegral.isIntegral (R := R) a).tower_top⟩

  haveI : Nontrivial B := ⟨⟨0, 1, fun h => zero_ne_one (congrArg Subtype.val h)⟩⟩
  have hBloc : IsLocalRing B := by
    apply IsLocalRing.of_unique_max_ideal
    obtain ⟨𝔫, h𝔫⟩ := Ideal.exists_maximal B
    refine ⟨𝔫, h𝔫, fun 𝔫' h𝔫' => ?_⟩
    have hker : RingHom.ker (algebraMap B (CartierDual R H)) = ⊥ :=
      (RingHom.injective_iff_ker_eq_bot _).mp Subtype.val_injective
    haveI := h𝔫
    haveI := h𝔫'
    obtain ⟨Q, hQmax, hQ⟩ := Ideal.exists_ideal_over_maximal_of_isIntegral (S := CartierDual R H) 𝔫 (by rw [hker]; exact bot_le)
    obtain ⟨Q', hQ'max, hQ'⟩ := Ideal.exists_ideal_over_maximal_of_isIntegral (S := CartierDual R H) 𝔫' (by rw [hker]; exact bot_le)
    have hQQ' : Q = Q' := by
      rw [IsLocalRing.eq_maximalIdeal hQmax, IsLocalRing.eq_maximalIdeal hQ'max]
    rw [← hQ, ← hQ', hQQ']

  haveI := hBloc
  let e : CartierDual R HV ≃+* B := RingEquiv.ofBijective (t.toRingHom.rangeRestrict)
    ⟨fun x y h => htinj (congrArg Subtype.val h), fun ⟨y, hy⟩ => by
      obtain ⟨x, rfl⟩ := hy; exact ⟨x, rfl⟩⟩
  exact IsLocalRing.of_surjective' (e.symm : B →+* CartierDual R HV) e.symm.surjective
