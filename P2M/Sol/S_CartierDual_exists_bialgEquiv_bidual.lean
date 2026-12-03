import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib
import Definitions.Def_HopfAlgebra_CartierDual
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
namespace P2MW.S_CartierDual_exists_bialgEquiv_bidual

set_option autoImplicit false
set_option maxHeartbeats 3200000
set_option synthInstance.maxHeartbeats 800000

open scoped TensorProduct

namespace P2mS17B

variable (R : Type*) [CommRing R] (A : Type*) [CommRing A] [Bialgebra R A]
variable [Module.Finite R A] [Module.Free R A] [Coalgebra.IsCocomm R A]

noncomputable def ev : A →ₗ[R] CartierDual R (CartierDual R A) where
  toFun a := CartierDual.ofDual R (CartierDual R A)
    { toFun := fun φ => φ a
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  map_add' a b := by
    apply CartierDual.ext; intro φ
    show φ (a + b) = φ a + φ b
    exact map_add φ a b
  map_smul' r a := by
    apply CartierDual.ext; intro φ
    show φ (r • a) = r • φ a
    exact map_smul φ r a

theorem ev_apply (a : A) (φ : CartierDual R A) : ev R A a φ = φ a := rfl

theorem ev_bijective : Function.Bijective (ev R A) :=
  (Module.evalEquiv R A).bijective

theorem flip₁ (a b : A) (w : CartierDual R A ⊗[R] CartierDual R A) :
    TensorProduct.dualDistrib R (CartierDual R A) (CartierDual R A)
        (CartierDual.toDual R _ (ev R A a) ⊗ₜ[R] CartierDual.toDual R _ (ev R A b)) w =
      TensorProduct.dualDistrib R A A
        (TensorProduct.map (CartierDual.toDual R A).toLinearMap (CartierDual.toDual R A).toLinearMap w) (a ⊗ₜ[R] b) := by
  induction w using TensorProduct.induction_on with
  | zero => simp only [map_zero, LinearMap.zero_apply]
  | tmul φ ψ =>
    rw [TensorProduct.dualDistrib_apply, TensorProduct.map_tmul, TensorProduct.dualDistrib_apply]
    rfl
  | add x y hx hy => rw [map_add, map_add, map_add, LinearMap.add_apply, hx, hy]

theorem flip₂ (φ ψ : CartierDual R A) (z : A ⊗[R] A) :
    TensorProduct.dualDistrib R (CartierDual R A) (CartierDual R A)
        (TensorProduct.map (CartierDual.toDual R (CartierDual R A)).toLinearMap
          (CartierDual.toDual R (CartierDual R A)).toLinearMap (TensorProduct.map (ev R A) (ev R A) z)) (φ ⊗ₜ[R] ψ) =
      TensorProduct.dualDistrib R A A (CartierDual.toDual R A φ ⊗ₜ[R] CartierDual.toDual R A ψ) z := by
  induction z using TensorProduct.induction_on with
  | zero => simp only [map_zero, LinearMap.zero_apply]
  | tmul a b => rfl
  | add x y hx hy => simp only [map_add, LinearMap.add_apply, hx, hy]

theorem ev_mul (a b : A) : ev R A (a * b) = ev R A a * ev R A b := by
  apply CartierDual.ext; intro φ
  rw [CartierDual.mul_apply, flip₁, CartierDual.comul_pairing]
  rfl

theorem ev_one : ev R A 1 = 1 := by
  apply CartierDual.ext; intro φ
  rw [CartierDual.one_apply, CartierDual.counit_apply]
  rfl

noncomputable def evAlgEquiv : A ≃ₐ[R] CartierDual R (CartierDual R A) :=
  AlgEquiv.ofBijective (AlgHom.ofLinearMap (ev R A) (ev_one R A) (ev_mul R A)) (ev_bijective R A)

theorem evAlgEquiv_apply (a : A) : evAlgEquiv R A a = ev R A a := rfl

theorem counit_comp :
    (Bialgebra.counitAlgHom R (CartierDual R (CartierDual R A))).comp (evAlgEquiv R A : A →ₐ[R] _) =
      Bialgebra.counitAlgHom R A := by
  apply AlgHom.ext; intro a
  rw [AlgHom.comp_apply, Bialgebra.counitAlgHom_apply, Bialgebra.counitAlgHom_apply, AlgEquiv.coe_algHom,
    evAlgEquiv_apply]
  exact (CartierDual.counit_apply (R := R) (A := CartierDual R A) (ev R A a)).trans (CartierDual.one_apply a)

theorem map_comp_comul :
    (Algebra.TensorProduct.map (evAlgEquiv R A : A →ₐ[R] CartierDual R (CartierDual R A))
        (evAlgEquiv R A : A →ₐ[R] CartierDual R (CartierDual R A))).comp (Bialgebra.comulAlgHom R A) =
      (Bialgebra.comulAlgHom R (CartierDual R (CartierDual R A))).comp (evAlgEquiv R A : A →ₐ[R] _) := by
  apply AlgHom.ext; intro a
  rw [AlgHom.comp_apply, AlgHom.comp_apply, Bialgebra.comulAlgHom_apply, Bialgebra.comulAlgHom_apply,
    AlgEquiv.coe_algHom, evAlgEquiv_apply]
  have hmap : ∀ w : A ⊗[R] A,
      (Algebra.TensorProduct.map (evAlgEquiv R A : A →ₐ[R] CartierDual R (CartierDual R A))
        (evAlgEquiv R A : A →ₐ[R] CartierDual R (CartierDual R A))) w =
      TensorProduct.map (ev R A) (ev R A) w := by
    intro w
    induction w using TensorProduct.induction_on with
    | zero => rw [map_zero, map_zero]
    | tmul a b => rfl
    | add x y hx hy => rw [map_add, map_add, hx, hy]
  rw [hmap]
  apply CartierDual.tmul_eq_of_pairing_eq
  intro φ ψ
  rw [flip₂ R A φ ψ]
  erw [CartierDual.comul_pairing (R := R) (A := CartierDual R A) (ev R A a) φ ψ]
  rw [ev_apply, CartierDual.mul_apply]

end P2mS17B

open P2mS17B in
theorem solution
    (R : Type*) [CommRing R] (A : Type*) [CommRing A] [Bialgebra R A]
    [Module.Finite R A] [Module.Free R A] [Coalgebra.IsCocomm R A] :
    ∃ e : A ≃ₐc[R] CartierDual R (CartierDual R A), ∀ (a : A) (φ : CartierDual R A), e a φ = φ a :=
  ⟨BialgEquiv.ofAlgEquiv (evAlgEquiv R A) (counit_comp R A) (map_comp_comul R A), fun _ _ => rfl⟩
