module
import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Coalgebra.CoassocSimps
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib
public import Definitions.Def_PDivisibleGroup_Basic
import Lean.Compiler.LCNF.Main
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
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
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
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
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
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
import Lean.Elab.Tactic.Ext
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
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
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
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_PDivisibleGroup_Hopf_map_id_nsmulAlgHom_eq_nsmulAlgHom_baseChange

set_option autoImplicit false

open scoped TensorProduct
open Function

universe u u' v w w'

namespace K4dBody

section Fibre

variable {O : Type u} [CommRing O] {κ : Type u'} [CommRing κ] [Algebra O κ]
variable {A : Type v} [CommRing A] [Bialgebra O A]

private noncomputable def redLeft (κ : Type u') [CommRing κ] [Algebra O κ] (A : Type v) [CommRing A]
    [Algebra O A] : A →ₐ[O] (κ ⊗[O] A) ⊗[κ] (κ ⊗[O] A) :=
  (Algebra.TensorProduct.includeLeft (S := O)).comp Algebra.TensorProduct.includeRight

private noncomputable def redRight (κ : Type u') [CommRing κ] [Algebra O κ] (A : Type v) [CommRing A]
    [Algebra O A] : A →ₐ[O] (κ ⊗[O] A) ⊗[κ] (κ ⊗[O] A) :=
  ((Algebra.TensorProduct.includeRight :
        κ ⊗[O] A →ₐ[κ] (κ ⊗[O] A) ⊗[κ] (κ ⊗[O] A)).restrictScalars O).comp
      Algebra.TensorProduct.includeRight

private noncomputable def pi2 (κ : Type u') [CommRing κ] [Algebra O κ] (A : Type v) [CommRing A]
    [Algebra O A] : A ⊗[O] A →ₐ[O] (κ ⊗[O] A) ⊗[κ] (κ ⊗[O] A) :=
  Algebra.TensorProduct.lift (redLeft κ A) (redRight κ A)
    (fun _ _ => Commute.all (S := (κ ⊗[O] A) ⊗[κ] (κ ⊗[O] A)) _ _)

private theorem pi2_tmul (x y : A) :
    pi2 κ A (x ⊗ₜ[O] y) = ((1 : κ) ⊗ₜ[O] x) ⊗ₜ[κ] ((1 : κ) ⊗ₜ[O] y) := by
  rw [pi2, Algebra.TensorProduct.lift_tmul]
  change (((1 : κ) ⊗ₜ[O] x) ⊗ₜ[κ] (1 : κ ⊗[O] A)) * ((1 : κ ⊗[O] A) ⊗ₜ[κ] ((1 : κ) ⊗ₜ[O] y)) = _
  rw [Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one]

private theorem comul_one_tmul (a : A) :
    Coalgebra.comul (R := κ) ((1 : κ) ⊗ₜ[O] a) = pi2 κ A (Coalgebra.comul (R := O) a) := by
  rw [TensorProduct.comul_tmul, CommSemiring.comul_apply κ 1]
  induction Coalgebra.comul (R := O) a using TensorProduct.induction_on with
  | zero => rw [TensorProduct.tmul_zero, LinearEquiv.map_zero, map_zero]
  | tmul x y =>
    rw [pi2_tmul]
    rfl
  | add x y hx hy => rw [TensorProduct.tmul_add, map_add, map_add, hx, hy]

private theorem counit_tmul' (c : κ) (a : A) :
    Coalgebra.counit (R := κ) (c ⊗ₜ[O] a) = algebraMap O κ (Coalgebra.counit (R := O) a) * c := by
  rw [TensorProduct.counit_tmul, CommSemiring.counit_apply, Algebra.smul_def]

private theorem convMul_apply_one_tmul {T : Type w} [CommRing T] [Algebra κ T] [Algebra O T]
    [IsScalarTower O κ T]
    (φ ψ : WithConv (κ ⊗[O] A →ₐ[κ] T)) (a : A) :
    (φ * ψ) ((1 : κ) ⊗ₜ[O] a) =
      Algebra.TensorProduct.lift
        ((φ.ofConv.restrictScalars O).comp Algebra.TensorProduct.includeRight)
        ((ψ.ofConv.restrictScalars O).comp Algebra.TensorProduct.includeRight)
        (fun _ _ => Commute.all (S := T) _ _) (Coalgebra.comul (R := O) a) := by
  rw [AlgHom.convMul_apply, comul_one_tmul]
  induction Coalgebra.comul (R := O) a using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | tmul x y =>
    rw [pi2_tmul, Algebra.TensorProduct.lift_tmul, Algebra.TensorProduct.lift_tmul]
    rfl
  | add x y hx hy => simp only [map_add, hx, hy]

private theorem nsmulAlgHom_tmul (n : ℕ) (c : κ) (a : A) :
    PDivisibleGroup.Hopf.nsmulAlgHom κ (κ ⊗[O] A) n (c ⊗ₜ[O] a) =
      c ⊗ₜ[O] PDivisibleGroup.Hopf.nsmulAlgHom O A n a := by

  have key : ∀ a : A, PDivisibleGroup.Hopf.nsmulAlgHom κ (κ ⊗[O] A) n ((1 : κ) ⊗ₜ[O] a) =
      (1 : κ) ⊗ₜ[O] PDivisibleGroup.Hopf.nsmulAlgHom O A n a := by
    induction n with
    | zero =>
      intro a
      rw [PDivisibleGroup.Hopf.nsmulAlgHom_zero_apply, PDivisibleGroup.Hopf.nsmulAlgHom_zero_apply,
        counit_tmul', mul_one, Algebra.TensorProduct.algebraMap_apply, Algebra.algebraMap_self,
        RingHom.id_apply, Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one,
        TensorProduct.smul_tmul]
    | succ n ih =>
      intro a
      rw [PDivisibleGroup.Hopf.nsmulAlgHom_succ, PDivisibleGroup.Hopf.nsmulAlgHom_succ]
      change (WithConv.toConv (PDivisibleGroup.Hopf.nsmulAlgHom κ (κ ⊗[O] A) n) *
          WithConv.toConv (AlgHom.id κ (κ ⊗[O] A))) ((1 : κ) ⊗ₜ[O] a) =
        (1 : κ) ⊗ₜ[O] (WithConv.toConv (PDivisibleGroup.Hopf.nsmulAlgHom O A n) *
          WithConv.toConv (AlgHom.id O A)) a
      rw [convMul_apply_one_tmul, AlgHom.convMul_apply]
      induction Coalgebra.comul (R := O) a using TensorProduct.induction_on with
      | zero => simp only [map_zero, TensorProduct.tmul_zero]
      | tmul x y =>
        rw [Algebra.TensorProduct.lift_tmul, Algebra.TensorProduct.lift_tmul]
        change PDivisibleGroup.Hopf.nsmulAlgHom κ (κ ⊗[O] A) n ((1 : κ) ⊗ₜ[O] x) * ((1 : κ) ⊗ₜ[O] y) =
          (1 : κ) ⊗ₜ[O] (PDivisibleGroup.Hopf.nsmulAlgHom O A n x * y)
        rw [ih, Algebra.TensorProduct.tmul_mul_tmul, one_mul]
      | add x y hx hy => simp only [map_add, TensorProduct.tmul_add, hx, hy]
  have hc : c ⊗ₜ[O] a = c • ((1 : κ) ⊗ₜ[O] a) := by
    rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one]
  rw [hc, map_smul, key, TensorProduct.smul_tmul', smul_eq_mul, mul_one]

private theorem nsmulAlgHom_baseChange (n : ℕ) :
    PDivisibleGroup.Hopf.nsmulAlgHom κ (κ ⊗[O] A) n =
      Algebra.TensorProduct.map (AlgHom.id κ κ) (PDivisibleGroup.Hopf.nsmulAlgHom O A n) := by
  refine Algebra.TensorProduct.ext' fun c a => ?_
  rw [nsmulAlgHom_tmul, Algebra.TensorProduct.map_tmul, AlgHom.id_apply]

end Fibre

end K4dBody

theorem solution
    (R : Type u) [CommRing R] (S : Type v) [CommRing S] [Algebra R S]
    (A : Type w) [CommRing A] [Bialgebra R A] (n : ℕ) :
    Algebra.TensorProduct.map (AlgHom.id S S) (PDivisibleGroup.Hopf.nsmulAlgHom R A n) =
      PDivisibleGroup.Hopf.nsmulAlgHom S (S ⊗[R] A) n :=
  (K4dBody.nsmulAlgHom_baseChange (O := R) (κ := S) (A := A) n).symm
