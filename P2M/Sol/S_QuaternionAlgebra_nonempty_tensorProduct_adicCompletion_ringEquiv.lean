import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.QuaternionBasis
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib
import Definitions.Def_Submodule_LocalBox
import Definitions.Def_QuaternionAlgebra_Order_FiniteIdele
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
namespace P2MW.S_QuaternionAlgebra_nonempty_tensorProduct_adicCompletion_ringEquiv

set_option autoImplicit false

open scoped TensorProduct Quaternion
open IsDedekindDomain NumberField

namespace E1bChi

section General

variable {R : Type} [CommRing R] {K : Type} [CommRing K] [Algebra R K] (a b : R)

local notation "a'" => algebraMap R K a
local notation "b'" => algebraMap R K b

def basisRK : QuaternionAlgebra.Basis (R := R) ℍ[K, a', b'] a 0 b where
  i := ⟨0, 1, 0, 0⟩
  j := ⟨0, 0, 1, 0⟩
  k := ⟨0, 0, 0, 1⟩
  i_mul_i := by
    ext <;> simp [Algebra.smul_def, QuaternionAlgebra.algebraMap_eq] <;>
      simp [Algebra.algebraMap_eq_smul_one]
  j_mul_j := by
    ext <;> simp [Algebra.smul_def, QuaternionAlgebra.algebraMap_eq] <;>
      simp [Algebra.algebraMap_eq_smul_one]
  i_mul_j := by ext <;> simp
  j_mul_i := by ext <;> simp

def toK : ℍ[R, a, b] →ₐ[R] ℍ[K, a', b'] := (basisRK a b).liftHom

theorem algebraMap_apply' (s : R) : algebraMap R ℍ[K, a', b'] s = ((algebraMap R K s : K) : ℍ[K, a', b']) := rfl

theorem toK_apply (x : ℍ[R, a, b]) :
    toK a b x = ⟨algebraMap R K x.re, algebraMap R K x.imI, algebraMap R K x.imJ, algebraMap R K x.imK⟩ := by
  show (basisRK a b).lift x = _
  rw [QuaternionAlgebra.Basis.lift]
  ext <;> simp [basisRK, algebraMap_apply', Algebra.smul_def]

def ofK : K →ₐ[R] ℍ[K, a', b'] := (Algebra.ofId K ℍ[K, a', b']).restrictScalars R

theorem ofK_apply (t : K) : ofK a b t = (t : ℍ[K, a', b']) := rfl

def fwd : ℍ[R, a, b] ⊗[R] K →ₐ[R] ℍ[K, a', b'] :=
  Algebra.TensorProduct.lift (toK a b) (ofK a b) fun x t => by
    rw [ofK_apply]; exact (QuaternionAlgebra.coe_commute t (toK a b x)).symm

theorem fwd_tmul (x : ℍ[R, a, b]) (t : K) :
    fwd a b (x ⊗ₜ t) = ⟨t * algebraMap R K x.re, t * algebraMap R K x.imI, t * algebraMap R K x.imJ, t * algebraMap R K x.imK⟩ := by
  rw [fwd, Algebra.TensorProduct.lift_tmul, toK_apply, ofK_apply, ← QuaternionAlgebra.coe_commutes, QuaternionAlgebra.coe_mul_eq_smul]
  ext <;> simp

def bwd (y : ℍ[K, a', b']) : ℍ[R, a, b] ⊗[R] K :=
  (1 : ℍ[R, a, b]) ⊗ₜ y.re + (⟨0, 1, 0, 0⟩ : ℍ[R, a, b]) ⊗ₜ y.imI + (⟨0, 0, 1, 0⟩ : ℍ[R, a, b]) ⊗ₜ y.imJ +
    (⟨0, 0, 0, 1⟩ : ℍ[R, a, b]) ⊗ₜ y.imK

theorem bwd_add (y z : ℍ[K, a', b']) : bwd a b (y + z) = bwd a b y + bwd a b z := by
  simp only [bwd]
  show (1 : ℍ[R, a, b]) ⊗ₜ[R] (y.re + z.re) + (⟨0, 1, 0, 0⟩ : ℍ[R, a, b]) ⊗ₜ[R] (y.imI + z.imI) +
      (⟨0, 0, 1, 0⟩ : ℍ[R, a, b]) ⊗ₜ[R] (y.imJ + z.imJ) + (⟨0, 0, 0, 1⟩ : ℍ[R, a, b]) ⊗ₜ[R] (y.imK + z.imK) = _
  simp only [TensorProduct.tmul_add]
  abel

theorem fwd_bwd (y : ℍ[K, a', b']) : fwd a b (bwd a b y) = y := by
  simp only [bwd, map_add, fwd_tmul]
  ext <;> simp

theorem bwd_fwd_tmul (x : ℍ[R, a, b]) (t : K) : bwd a b (fwd a b (x ⊗ₜ t)) = x ⊗ₜ t := by
  rw [fwd_tmul]
  simp only [bwd]

  have hx : x = x.re • (1 : ℍ[R, a, b]) + x.imI • (⟨0, 1, 0, 0⟩ : ℍ[R, a, b]) + x.imJ • (⟨0, 0, 1, 0⟩ : ℍ[R, a, b]) +
      x.imK • (⟨0, 0, 0, 1⟩ : ℍ[R, a, b]) := by
    ext <;> simp
  rw [mul_comm t, mul_comm t, mul_comm t, mul_comm t]
  conv_rhs => rw [hx]
  simp only [TensorProduct.add_tmul, TensorProduct.smul_tmul]
  simp only [Algebra.smul_def]

theorem bwd_fwd (z : ℍ[R, a, b] ⊗[R] K) : bwd a b (fwd a b z) = z := by
  induction z using TensorProduct.induction_on with
  | zero => simp [bwd]
  | tmul x t => exact bwd_fwd_tmul a b x t
  | add u w hu hw => rw [map_add, bwd_add, hu, hw]

def equiv : ℍ[R, a, b] ⊗[R] K ≃+* ℍ[K, a', b'] :=
  { toFun := fwd a b
    invFun := bwd a b
    left_inv := bwd_fwd a b
    right_inv := fwd_bwd a b
    map_mul' := map_mul (fwd a b)
    map_add' := map_add (fwd a b) }

end General

theorem main (a b : ℚ) (v : HeightOneSpectrum (𝓞 ℚ)) :
    Nonempty (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ ≃+*
      ℍ[v.adicCompletion ℚ, (a : v.adicCompletion ℚ), (b : v.adicCompletion ℚ)]) := by
  have ha : algebraMap ℚ (v.adicCompletion ℚ) a = (a : v.adicCompletion ℚ) := eq_ratCast _ a
  have hb : algebraMap ℚ (v.adicCompletion ℚ) b = (b : v.adicCompletion ℚ) := eq_ratCast _ b
  have e := equiv (K := v.adicCompletion ℚ) a b
  rw [ha, hb] at e
  exact ⟨e⟩

end E1bChi

theorem solution
    (a b : ℚ) (v : IsDedekindDomain.HeightOneSpectrum (NumberField.RingOfIntegers ℚ)) :
    Nonempty (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ ≃+*
      ℍ[v.adicCompletion ℚ, (a : v.adicCompletion ℚ), (b : v.adicCompletion ℚ)]) :=
  E1bChi.main a b v
