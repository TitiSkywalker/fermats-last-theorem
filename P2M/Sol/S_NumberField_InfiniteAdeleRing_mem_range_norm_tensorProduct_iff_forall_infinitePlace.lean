import Definitions.Def_Mathlib_Algebra_Algebra_Hom
import Definitions.Def_Mathlib_RightActionInstances
import Definitions.Def_NumberField_Extension
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.TotallySplit
import Mathlib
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
namespace P2MW.S_NumberField_InfiniteAdeleRing_mem_range_norm_tensorProduct_iff_forall_infinitePlace

set_option autoImplicit false

open NumberField IsDedekindDomain
open scoped TensorProduct

namespace K55

open scoped TensorProduct.RightActions

section general

variable {K L A A' : Type*} [Field K] [CommRing L] [Algebra K L]
  [CommRing A] [Algebra K A] [CommRing A'] [Algebra K A']

theorem rightBasis_apply {ι : Type*} (b : Module.Basis ι K L) (i : ι) :
    TensorProduct.RightActions.Algebra.TensorProduct.basis A b i = b i ⊗ₜ[K] (1 : A) := by
  simp [TensorProduct.RightActions.Algebra.TensorProduct.basis, Module.Basis.map_apply,
    Algebra.TensorProduct.basis_apply]

theorem rightBasis_repr_tmul {ι : Type*} (b : Module.Basis ι K L) (l : L) (a : A) (i : ι) :
    (TensorProduct.RightActions.Algebra.TensorProduct.basis A b).repr (l ⊗ₜ[K] a) i
      = a * algebraMap K A (b.repr l i) := by
  simp [TensorProduct.RightActions.Algebra.TensorProduct.basis,
    Algebra.TensorProduct.basis_repr_tmul]

variable [Module.Finite K L]

theorem norm_map_eq_norm_map (φ : A →ₐ[K] A') (ψ : L ⊗[K] A →ₐ[K] L ⊗[K] A')
    (h : ∀ (l : L) (a : A), ψ (l ⊗ₜ[K] a) = l ⊗ₜ[K] φ a) (t : L ⊗[K] A) :
    φ (Algebra.norm A t) = Algebra.norm A' (ψ t) := by
  classical
  let b := Module.finBasis K L
  let bA := TensorProduct.RightActions.Algebra.TensorProduct.basis A b
  let bA' := TensorProduct.RightActions.Algebra.TensorProduct.basis A' b
  have hrepr : ∀ (y : L ⊗[K] A) (i : Fin (Module.finrank K L)),
      φ (bA.repr y i) = bA'.repr (ψ y) i := by
    intro y i
    induction y using TensorProduct.induction_on with
    | zero => simp
    | tmul l a =>
      simp only [bA, bA']
      rw [h, rightBasis_repr_tmul, rightBasis_repr_tmul, map_mul, AlgHom.commutes]
    | add x y hx hy => simp only [map_add, Finsupp.add_apply, hx, hy]
  have hb : ∀ j, ψ (bA j) = bA' j := by
    intro j
    simp only [bA, bA']
    rw [rightBasis_apply, rightBasis_apply, h, map_one]
  rw [Algebra.norm_eq_matrix_det bA, Algebra.norm_eq_matrix_det bA', AlgHom.map_det]
  congr 1
  ext i j
  simp only [AlgHom.mapMatrix_apply, Matrix.map_apply, Algebra.leftMulMatrix_eq_repr_mul]
  rw [hrepr, map_mul, hb]

end general

section arch

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]

noncomputable def toPlace (v : InfinitePlace K) :
    L ⊗[K] InfiniteAdeleRing K →ₐ[K] L ⊗[K] v.Completion :=
  Algebra.TensorProduct.map (AlgHom.id K L) (FLT.InfiniteAdeleBaseChange.evalAlgHom K v)

omit [NumberField K] [NumberField L] in
theorem toPlace_tmul (v : InfinitePlace K) (l : L) (x : InfiniteAdeleRing K) :
    toPlace K L v (l ⊗ₜ[K] x) = l ⊗ₜ[K] x v := rfl

theorem norm_apply_eq_norm_toPlace (v : InfinitePlace K) (t : L ⊗[K] InfiniteAdeleRing K) :
    (Algebra.norm (InfiniteAdeleRing K) t) v = Algebra.norm v.Completion (toPlace K L v t) := by
  show FLT.InfiniteAdeleBaseChange.evalAlgHom K v (Algebra.norm (InfiniteAdeleRing K) t) = _
  exact norm_map_eq_norm_map (FLT.InfiniteAdeleBaseChange.evalAlgHom K v) (toPlace K L v)
    (fun _ _ => rfl) t

noncomputable def toPi :
    L ⊗[K] InfiniteAdeleRing K →ₐ[K] ((v : InfinitePlace K) → L ⊗[K] v.Completion) :=
  Pi.algHom K (fun v : InfinitePlace K => L ⊗[K] v.Completion) (toPlace K L)

omit [NumberField K] [NumberField L] in
theorem toPi_apply (t : L ⊗[K] InfiniteAdeleRing K) (v : InfinitePlace K) :
    toPi K L t v = toPlace K L v t := rfl

omit [NumberField L] in

theorem toPi_bijective : Function.Bijective (toPi K L) := by
  have key : ⇑(toPi K L) =
      ⇑(AlgEquiv.piCongrRight
          fun v : InfinitePlace K => (Algebra.TensorProduct.comm K v.Completion L)) ∘
        ⇑(FLT.InfiniteAdeleBaseChange.tensorPiAlgEquiv K L) ∘
          ⇑(Algebra.TensorProduct.comm K L (InfiniteAdeleRing K)) := by
    funext z
    induction z using TensorProduct.induction_on with
    | zero => simp only [Function.comp_apply, map_zero]
    | tmul l x =>
      funext v
      simp only [Function.comp_apply, toPi_apply, toPlace_tmul, Algebra.TensorProduct.comm_tmul,
        FLT.InfiniteAdeleBaseChange.tensorPiAlgEquiv_tmul_apply, AlgEquiv.piCongrRight_apply]
    | add z₁ z₂ h₁ h₂ =>
      simp only [Function.comp_apply, map_add] at h₁ h₂ ⊢
      rw [h₁, h₂]
  rw [key]
  exact (AlgEquiv.piCongrRight
      fun v : InfinitePlace K => (Algebra.TensorProduct.comm K v.Completion L)).bijective.comp
    ((FLT.InfiniteAdeleBaseChange.tensorPiAlgEquiv K L).bijective.comp
      (Algebra.TensorProduct.comm K L (InfiniteAdeleRing K)).bijective)

omit [NumberField L] in

noncomputable def piEquiv :
    L ⊗[K] InfiniteAdeleRing K ≃ₐ[K] ((v : InfinitePlace K) → L ⊗[K] v.Completion) :=
  AlgEquiv.ofBijective (toPi K L) (toPi_bijective K L)

end arch

end K55

open scoped TensorProduct.RightActions in

theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (a : (InfiniteAdeleRing K)ˣ) :
    ((a : InfiniteAdeleRing K) ∈ Set.range
        (fun t : (L ⊗[K] InfiniteAdeleRing K)ˣ => Algebra.norm (InfiniteAdeleRing K) (t : L ⊗[K] InfiniteAdeleRing K))) ↔
      ∀ w : InfinitePlace K,
        (a : InfiniteAdeleRing K) w ∈ Set.range
          (fun t : (L ⊗[K] w.Completion)ˣ => Algebra.norm w.Completion (t : L ⊗[K] w.Completion)) := by
  constructor
  · rintro ⟨t, ht⟩ w
    refine ⟨Units.map (K55.toPlace K L w : L ⊗[K] InfiniteAdeleRing K →* L ⊗[K] w.Completion) t, ?_⟩
    have ht' : Algebra.norm (InfiniteAdeleRing K) (t : L ⊗[K] InfiniteAdeleRing K)
        = (a : InfiniteAdeleRing K) := ht
    show Algebra.norm w.Completion (K55.toPlace K L w (t : L ⊗[K] InfiniteAdeleRing K))
        = (a : InfiniteAdeleRing K) w
    rw [← ht', K55.norm_apply_eq_norm_toPlace]
  · intro h
    choose tf htf using h
    let e := K55.piEquiv K L
    let x : (v : InfinitePlace K) → L ⊗[K] v.Completion := fun v => (tf v : L ⊗[K] v.Completion)
    let y : (v : InfinitePlace K) → L ⊗[K] v.Completion :=
      fun v => ((tf v)⁻¹ : (L ⊗[K] v.Completion)ˣ)
    have hxy : x * y = 1 := funext fun v => (tf v).mul_inv
    have hyx : y * x = 1 := funext fun v => (tf v).inv_mul
    let t : (L ⊗[K] InfiniteAdeleRing K)ˣ :=
      ⟨e.symm x, e.symm y, by rw [← map_mul, hxy, map_one], by rw [← map_mul, hyx, map_one]⟩
    refine ⟨t, ?_⟩
    show Algebra.norm (InfiniteAdeleRing K) (e.symm x) = (a : InfiniteAdeleRing K)
    funext w
    have htf' : Algebra.norm w.Completion (tf w : L ⊗[K] w.Completion)
        = (a : InfiniteAdeleRing K) w := htf w
    rw [K55.norm_apply_eq_norm_toPlace, ← htf']
    congr 1
    show e (e.symm x) w = x w
    rw [AlgEquiv.apply_symm_apply]
