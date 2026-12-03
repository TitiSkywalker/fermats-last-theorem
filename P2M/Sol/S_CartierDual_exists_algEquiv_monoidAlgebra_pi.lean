import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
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
namespace P2MW.S_CartierDual_exists_algEquiv_monoidAlgebra_pi

set_option autoImplicit false

open scoped TensorProduct

namespace P2mS17E

variable (R : Type*) [CommRing R] (Γ : Type*) [CommGroup Γ] [Fintype Γ]

noncomputable def evalLin : CartierDual R (MonoidAlgebra R Γ) →ₗ[R] (Γ → R) where
  toFun φ x := φ (MonoidAlgebra.single x 1)
  map_add' φ ψ := by ext x; rfl
  map_smul' r φ := by ext x; rfl

noncomputable def ofFun (f : Γ → R) : CartierDual R (MonoidAlgebra R Γ) :=
  CartierDual.ofDual R _ ((Finsupp.lsum R fun x => LinearMap.id.smulRight (f x) : (Γ →₀ R) →ₗ[R] R) ∘ₗ
    (MonoidAlgebra.coeffLinearEquiv R).toLinearMap)

theorem ofFun_single (f : Γ → R) (x : Γ) (r : R) : ofFun R Γ f (MonoidAlgebra.single x r) = r * f x := by
  show ((Finsupp.lsum R fun x => LinearMap.id.smulRight (f x) : (Γ →₀ R) →ₗ[R] R) ∘ₗ
      (MonoidAlgebra.coeffLinearEquiv R).toLinearMap) (MonoidAlgebra.single x r) = r * f x
  rw [LinearMap.comp_apply, LinearEquiv.coe_coe, MonoidAlgebra.coeffLinearEquiv_apply,
    MonoidAlgebra.coeff_single, Finsupp.lsum_single]
  simp [smul_eq_mul]

noncomputable def evalEquiv : CartierDual R (MonoidAlgebra R Γ) ≃ₗ[R] (Γ → R) where
  toLinearMap := evalLin R Γ
  invFun := ofFun R Γ
  left_inv φ := by
    apply CartierDual.ext
    intro a
    show (CartierDual.toDual R _ (ofFun R Γ (fun x => φ (MonoidAlgebra.single x 1)))) a = φ a

    induction a using MonoidAlgebra.induction_on with
    | of g =>
      show ofFun R Γ _ (MonoidAlgebra.single g 1) = φ (MonoidAlgebra.of R Γ g)
      rw [ofFun_single, one_mul]; rfl
    | add a b ha hb =>
      show ofFun R Γ _ (a + b) = φ (a + b)
      rw [map_add, map_add]; exact congrArg₂ (· + ·) ha hb
    | smul r a ha =>
      show ofFun R Γ _ (r • a) = φ (r • a)
      rw [map_smul, map_smul]; exact congrArg (r • ·) ha
  right_inv f := by
    ext x
    show ofFun R Γ f (MonoidAlgebra.single x 1) = f x
    rw [ofFun_single, one_mul]

theorem evalEquiv_apply (φ : CartierDual R (MonoidAlgebra R Γ)) (x : Γ) :
    evalEquiv R Γ φ x = φ (MonoidAlgebra.single x 1) := rfl

theorem comul_single_one (x : Γ) :
    Coalgebra.comul (R := R) (MonoidAlgebra.single x (1 : R)) =
      MonoidAlgebra.single x 1 ⊗ₜ[R] MonoidAlgebra.single x 1 := by
  rw [MonoidAlgebra.comul_single, CommSemiring.comul_apply, TensorProduct.map_tmul]
  rfl

theorem evalEquiv_mul (φ ψ : CartierDual R (MonoidAlgebra R Γ)) :
    evalEquiv R Γ (φ * ψ) = evalEquiv R Γ φ * evalEquiv R Γ ψ := by
  ext x
  rw [Pi.mul_apply, evalEquiv_apply, evalEquiv_apply, evalEquiv_apply, CartierDual.mul_apply,
    comul_single_one, TensorProduct.dualDistrib_apply]
  rfl

theorem evalEquiv_one : evalEquiv R Γ 1 = 1 := by
  ext x
  rw [evalEquiv_apply, CartierDual.one_apply, MonoidAlgebra.counit_single, CommSemiring.counit_apply, Pi.one_apply]

noncomputable def evalAlgEquiv : CartierDual R (MonoidAlgebra R Γ) ≃ₐ[R] (Γ → R) :=
  AlgEquiv.ofLinearEquiv (evalEquiv R Γ) (evalEquiv_one R Γ) (evalEquiv_mul R Γ)

end P2mS17E

open P2mS17E in
theorem solution
    (R : Type*) [CommRing R] (Γ : Type*) [CommGroup Γ] [Fintype Γ] :
    ∃ e : CartierDual R (MonoidAlgebra R Γ) ≃ₐ[R] (Γ → R),
      (∀ (φ : CartierDual R (MonoidAlgebra R Γ)) (x : Γ), e φ x = φ (MonoidAlgebra.single x 1)) ∧
      (∀ (φ : CartierDual R (MonoidAlgebra R Γ)) (x y : Γ),
        TensorProduct.dualDistrib R (MonoidAlgebra R Γ) (MonoidAlgebra R Γ)
          (TensorProduct.map (CartierDual.toDual R (MonoidAlgebra R Γ)).toLinearMap
            (CartierDual.toDual R (MonoidAlgebra R Γ)).toLinearMap (Coalgebra.comul (R := R) φ))
          (MonoidAlgebra.single x 1 ⊗ₜ[R] MonoidAlgebra.single y 1) = φ (MonoidAlgebra.single (x * y) 1)) ∧
      (∀ φ : CartierDual R (MonoidAlgebra R Γ), Coalgebra.counit (R := R) φ = φ 1) := by
  refine ⟨evalAlgEquiv R Γ, fun φ x => rfl, fun φ x y => ?_, fun φ => CartierDual.counit_apply φ⟩
  rw [CartierDual.comul_pairing, MonoidAlgebra.single_mul_single, mul_one]
