module
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Language
import Mathlib.Data.BitVec
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Ordinal.Notation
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_AlgebraicGeometry_DoubleComplex
import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCover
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
namespace P2MW.S_DoubleComplex_subsingleton_HTot_of_colContraction

set_option autoImplicit false

universe u

namespace ColContraction

open DoubleComplex

set_option maxHeartbeats 3200000 in
theorem main
    {R : Type u} [CommRing R] (T : DoubleComplex.Bounded R)
    (s : ∀ p q : ℕ, T.C p (q + 1) →ₗ[R] T.C p q)
    (h0 : ∀ (p : ℕ) (x : T.C p 0), s p 0 (T.dV p 0 x) = x)
    (hs : ∀ (p q : ℕ) (x : T.C p (q + 1)), s p (q + 1) (T.dV p (q + 1) x) + T.dV p q (s p q x) = x)
    (hsH : ∀ (p q : ℕ) (x : T.C p (q + 1)), s (p + 1) q (T.dH p (q + 1) x) = T.dH p q (s p q x))
    (n : ℕ) :
    Subsingleton (DoubleComplex.HTot T n) := by
  classical
  have hsq : ∀ p' : ℕ, ((-1 : ℤ) ^ p') * (-1) ^ p' = 1 := fun p' => by
    rw [← pow_add, ← two_mul, pow_mul, neg_one_sq, one_pow]
  refine subsingleton_of_forall_eq 0 fun x => ?_
  obtain ⟨c, rfl⟩ := Submodule.Quotient.mk_surjective _ x
  rw [Submodule.Quotient.mk_eq_zero]
  obtain ⟨c, hc⟩ := c
  have hc' : ∀ i : Diag (n + 1), dTot T n c i = 0 := fun i => by rw [LinearMap.mem_ker.mp hc]; rfl
  cases n with
  | zero =>
    change (⟨c, hc⟩ : LinearMap.ker (dTot T 0)) ∈ (⊥ : Submodule R _)
    rw [Submodule.mem_bot]
    apply Subtype.ext
    funext i
    obtain ⟨⟨p, q⟩, h⟩ := i
    have hp : p = 0 := by omega
    have hq : q = 0 := by omega
    subst hp hq
    have h1 : T.dV 0 0 (c ⟨(0, 0), h⟩) = 0 := by
      have := hc' ⟨(0, 1), by omega⟩
      rw [dTot_apply_zero_succ] at this
      exact this
    change c ⟨(0, 0), h⟩ = 0
    rw [← h0 0 (c ⟨(0, 0), h⟩), h1, map_zero]
  | succ m =>
    change (⟨c, hc⟩ : LinearMap.ker (dTot T (m + 1))) ∈ (LinearMap.range (dTot T m)).comap (LinearMap.ker (dTot T (m + 1))).subtype
    rw [Submodule.mem_comap, LinearMap.mem_range]
    let b : Tot T m := fun i => ((-1 : ℤ) ^ i.1.1) • s i.1.1 i.1.2 (c ⟨(i.1.1, i.1.2 + 1), by have := i.2; omega⟩)
    refine ⟨b, ?_⟩
    change dTot T m b = c
    funext i
    obtain ⟨⟨pp, q⟩, h⟩ := i
    match pp, q, h with
    | 0, 0, h => exact absurd h (by omega)
    | 0, q' + 1, h =>
      rw [dTot_apply_zero_succ]
      change T.dV 0 q' (((-1 : ℤ) ^ 0) • s 0 q' (c ⟨(0, q' + 1), by omega⟩)) = c ⟨(0, q' + 1), h⟩
      rw [pow_zero, one_smul]
      have hcoc := hc' ⟨(0, q' + 2), by omega⟩
      rw [dTot_apply_zero_succ] at hcoc
      have e1 : c ⟨(0, q' + 1), (by omega : 0 + (q' + 1) = m + 1)⟩ = c ⟨(0, q' + 1), h⟩ := rfl
      rw [e1] at hcoc
      have := hs 0 q' (c ⟨(0, q' + 1), h⟩)
      rw [hcoc, map_zero, zero_add] at this
      exact this
    | p' + 1, 0, h =>
      rw [dTot_apply_succ_zero]
      change T.dH p' 0 (((-1 : ℤ) ^ p') • s p' 0 (c ⟨(p', 1), by omega⟩)) = c ⟨(p' + 1, 0), h⟩
      have hcoc := hc' ⟨(p' + 1, 1), by omega⟩
      rw [dTot_apply_succ_succ] at hcoc

      have e1 : c ⟨(p' + 1, 0), (by omega : p' + 1 + 0 = m + 1)⟩ = c ⟨(p' + 1, 0), h⟩ := rfl
      rw [e1] at hcoc
      have hdh : T.dH p' 1 (c ⟨(p', 1), by omega⟩) = ((-1 : ℤ) ^ p') • T.dV (p' + 1) 0 (c ⟨(p' + 1, 0), h⟩) := by
        have := eq_neg_of_add_eq_zero_left hcoc
        rw [this, ← neg_smul, pow_succ]
        congr 1; ring
      rw [map_zsmul, ← hsH, hdh, map_zsmul, smul_smul, hsq, one_smul, h0]
    | p' + 1, q' + 1, h =>
      rw [dTot_apply_succ_succ]
      change T.dH p' (q' + 1) (((-1 : ℤ) ^ p') • s p' (q' + 1) (c ⟨(p', q' + 2), by omega⟩)) +
          ((-1 : ℤ) ^ (p' + 1)) • T.dV (p' + 1) q' (((-1 : ℤ) ^ (p' + 1)) • s (p' + 1) q' (c ⟨(p' + 1, q' + 1), by omega⟩)) =
        c ⟨(p' + 1, q' + 1), h⟩
      have hcoc := hc' ⟨(p' + 1, q' + 2), by omega⟩
      rw [dTot_apply_succ_succ] at hcoc

      have e1 : c ⟨(p' + 1, q' + 1), (by omega : p' + 1 + (q' + 1) = m + 1)⟩ = c ⟨(p' + 1, q' + 1), h⟩ := rfl
      rw [e1] at hcoc
      have hdh : T.dH p' (q' + 2) (c ⟨(p', q' + 2), by omega⟩) =
          ((-1 : ℤ) ^ p') • T.dV (p' + 1) (q' + 1) (c ⟨(p' + 1, q' + 1), h⟩) := by
        have := eq_neg_of_add_eq_zero_left hcoc
        rw [this, ← neg_smul, pow_succ]
        congr 1; ring
      rw [map_zsmul, ← hsH, hdh, map_zsmul, smul_smul, hsq, one_smul, map_zsmul, smul_smul, hsq, one_smul]
      exact hs (p' + 1) q' (c ⟨(p' + 1, q' + 1), h⟩)

end ColContraction

theorem solution
    {R : Type u} [CommRing R] (T : DoubleComplex.Bounded R)
    (s : ∀ p q : ℕ, T.C p (q + 1) →ₗ[R] T.C p q)
    (h0 : ∀ (p : ℕ) (x : T.C p 0), s p 0 (T.dV p 0 x) = x)
    (hs : ∀ (p q : ℕ) (x : T.C p (q + 1)), s p (q + 1) (T.dV p (q + 1) x) + T.dV p q (s p q x) = x)
    (hsH : ∀ (p q : ℕ) (x : T.C p (q + 1)), s (p + 1) q (T.dH p (q + 1) x) = T.dH p q (s p q x))
    (n : ℕ) :
    Subsingleton (DoubleComplex.HTot T n) :=
  ColContraction.main T s h0 hs hsH n
