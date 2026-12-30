module
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Data.Num.Basic
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Sheaves.Init
import Std.Time.DateTime
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Star.Prod
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.EllipticCurve.DivisionPolynomial.Basic
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Pi
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Types.Defs
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Category.TopCat.Limits.Products
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UniformSpace.Matrix
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.PlainDateTime
import Std.Time.Zoned.ZoneRules
public import Definitions.Def_WeierstrassCurve_Velu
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
namespace P2MW.S_WeierstrassCurve_velu2_secant_negAddY_cleared_identity

set_option autoImplicit false

open WeierstrassCurve WeierstrassCurve.Affine

set_option maxHeartbeats 8000000 in
theorem solution
    {F : Type*} [Field F] [DecidableEq F] {W : WeierstrassCurve F} {x₀ y₀ x₁ y₁ x₂ y₂ : F}
    (hP₁ : W.toAffine.Equation x₁ y₁)
    (hP₂ : W.toAffine.Equation x₂ y₂) (hQ : W.toAffine.Equation x₀ y₀)
    (hord : 2 * y₀ + W.a₁ * x₀ + W.a₃ = 0) (hx12 : x₁ ≠ x₂) :
    (x₂ - x₀)
          * (W.toAffine.addX x₁ x₂ (W.toAffine.slope x₁ x₂ y₁ y₂) - x₀)
          * (x₂ - W.toAffine.addX x₁ x₂ (W.toAffine.slope x₁ x₂ y₁ y₂))
          * (y₁ - y₀)
        - (x₁ - x₀)
          * ((W.a₁ * (x₂ - x₀) + y₂ - y₀)
                * (W.toAffine.addX x₁ x₂ (W.toAffine.slope x₁ x₂ y₁ y₂) - x₀) ^ 2
              - (W.a₁ * (W.toAffine.addX x₁ x₂ (W.toAffine.slope x₁ x₂ y₁ y₂) - x₀)
                    + W.toAffine.negAddY x₁ x₂ y₁ (W.toAffine.slope x₁ x₂ y₁ y₂) - y₀)
                * (x₂ - x₀) ^ 2)
        + W.veluGx x₀ y₀
          * ((W.toAffine.addX x₁ x₂ (W.toAffine.slope x₁ x₂ y₁ y₂) - x₀) * (y₂ - y₀)
              - (x₂ - x₀)
                * (W.toAffine.negAddY x₁ x₂ y₁ (W.toAffine.slope x₁ x₂ y₁ y₂) - y₀))
      = 0 := by
  have hd₁₂ : x₁ - x₂ ≠ 0 := sub_ne_zero.mpr hx12
  rw [Affine.equation_iff] at hP₁ hP₂ hQ
  simp only [Affine.slope_of_X_ne hx12, Affine.addX, Affine.negAddY, veluGx]
  field_simp
  linear_combination
    (W.a₁^2*x₀^3*y₂ - W.a₁^2*x₀^2*x₁*y₂ - 2*W.a₁^2*x₀^2*x₂*y₂ + W.a₁^2*x₀*x₁^2*y₁ - 2*W.a₁^2*x₀*x₁^2*y₂ - 2*W.a₁^2*x₀*x₁*x₂*y₁ + 6*W.a₁^2*x₀*x₁*x₂*y₂ + W.a₁^2*x₀*x₂^2*y₁ - W.a₁^2*x₀*x₂^2*y₂ - W.a₁^2*x₁^2*x₂*y₁ + 2*W.a₁^2*x₁^2*x₂*y₂ + 2*W.a₁^2*x₁*x₂^2*y₁ - 5*W.a₁^2*x₁*x₂^2*y₂ - W.a₁^2*x₂^3*y₁ + 2*W.a₁^2*x₂^3*y₂ + 2*W.a₁*W.a₂*x₀^3*x₁ - 2*W.a₁*W.a₂*x₀^3*x₂ + W.a₁*W.a₂*x₀^2*x₁^2 - 4*W.a₁*W.a₂*x₀^2*x₁*x₂ + 4*W.a₁*W.a₂*x₀^2*x₂^2 - W.a₁*W.a₂*x₀*x₁^3 + 3*W.a₁*W.a₂*x₀*x₁^2*x₂ - 4*W.a₁*W.a₂*x₀*x₁*x₂^2 + W.a₁*W.a₂*x₁^3*x₂ - 4*W.a₁*W.a₂*x₁^2*x₂^2 + 6*W.a₁*W.a₂*x₁*x₂^3 - 2*W.a₁*W.a₂*x₂^4 + 2*W.a₁*W.a₄*x₀^2*x₁ - W.a₁*W.a₄*x₀^2*x₂ + W.a₁*W.a₄*x₀*x₁^2 - 5*W.a₁*W.a₄*x₀*x₁*x₂ + 2*W.a₁*W.a₄*x₀*x₂^2 - W.a₁*W.a₄*x₁^2*x₂ + 3*W.a₁*W.a₄*x₁*x₂^2 - W.a₁*W.a₄*x₂^3 + W.a₁*W.a₆*x₀^2 + W.a₁*W.a₆*x₀*x₁ - 3*W.a₁*W.a₆*x₀*x₂ - W.a₁*W.a₆*x₁*x₂ + 2*W.a₁*W.a₆*x₂^2 + 2*W.a₁*x₀^4*x₁ - 2*W.a₁*x₀^4*x₂ + W.a₁*x₀^3*x₁^2 - 4*W.a₁*x₀^3*x₁*x₂ + 3*W.a₁*x₀^3*x₂^2 + W.a₁*x₀^2*x₂^3 + 4*W.a₁*x₀^2*y₀*y₂ + W.a₁*x₀^2*y₁*y₂ - 4*W.a₁*x₀^2*y₂^2 - W.a₁*x₀*x₁^4 + W.a₁*x₀*x₁^3*x₂ + 3*W.a₁*x₀*x₁^2*x₂^2 - 6*W.a₁*x₀*x₁*x₂^3 + 2*W.a₁*x₀*x₁*y₀^2 - 5*W.a₁*x₀*x₁*y₀*y₂ + 2*W.a₁*x₀*x₁*y₁^2 - 6*W.a₁*x₀*x₁*y₁*y₂ + 8*W.a₁*x₀*x₁*y₂^2 + W.a₁*x₀*x₂^4 - 2*W.a₁*x₀*x₂*y₀^2 - 3*W.a₁*x₀*x₂*y₀*y₂ - 2*W.a₁*x₀*x₂*y₁^2 + 4*W.a₁*x₀*x₂*y₁*y₂ + W.a₁*x₁^4*x₂ - W.a₁*x₁^3*x₂^2 - 4*W.a₁*x₁^2*x₂^3 + W.a₁*x₁^2*y₀^2 + W.a₁*x₁^2*y₀*y₁ - 3*W.a₁*x₁^2*y₀*y₂ - W.a₁*x₁^2*y₁*y₂ + 2*W.a₁*x₁^2*y₂^2 + 8*W.a₁*x₁*x₂^4 - 4*W.a₁*x₁*x₂*y₀^2 - 2*W.a₁*x₁*x₂*y₀*y₁ + 11*W.a₁*x₁*x₂*y₀*y₂ - 2*W.a₁*x₁*x₂*y₁^2 + 8*W.a₁*x₁*x₂*y₁*y₂ - 12*W.a₁*x₁*x₂*y₂^2 - 3*W.a₁*x₂^5 + 3*W.a₁*x₂^2*y₀^2 + W.a₁*x₂^2*y₀*y₁ - 4*W.a₁*x₂^2*y₀*y₂ + 2*W.a₁*x₂^2*y₁^2 - 6*W.a₁*x₂^2*y₁*y₂ + 6*W.a₁*x₂^2*y₂^2 + 4*W.a₂*x₀^2*x₁*y₀ + 2*W.a₂*x₀^2*x₁*y₁ - 6*W.a₂*x₀^2*x₁*y₂ - 4*W.a₂*x₀^2*x₂*y₀ - 2*W.a₂*x₀^2*x₂*y₁ + 6*W.a₂*x₀^2*x₂*y₂ - W.a₂*x₀*x₁^2*y₁ + W.a₂*x₀*x₁^2*y₂ + 2*W.a₂*x₀*x₁*x₂*y₁ - 2*W.a₂*x₀*x₁*x₂*y₂ + 2*W.a₂*x₀*x₂^2*y₀ - 2*W.a₂*x₀*x₂^2*y₂ - W.a₂*x₁^3*y₀ + W.a₂*x₁^3*y₂ + 3*W.a₂*x₁^2*x₂*y₀ + W.a₂*x₁^2*x₂*y₁ - 4*W.a₂*x₁^2*x₂*y₂ - 6*W.a₂*x₁*x₂^2*y₀ - 4*W.a₂*x₁*x₂^2*y₁ + 10*W.a₂*x₁*x₂^2*y₂ + 2*W.a₂*x₂^3*y₀ + 2*W.a₂*x₂^3*y₁ - 4*W.a₂*x₂^3*y₂ + 4*W.a₄*x₀*x₁*y₀ + 2*W.a₄*x₀*x₁*y₁ - 6*W.a₄*x₀*x₁*y₂ - 2*W.a₄*x₀*x₂*y₀ - W.a₄*x₀*x₂*y₁ + 3*W.a₄*x₀*x₂*y₂ - 3*W.a₄*x₁*x₂*y₀ - 2*W.a₄*x₁*x₂*y₁ + 5*W.a₄*x₁*x₂*y₂ + W.a₄*x₂^2*y₀ + W.a₄*x₂^2*y₁ - 2*W.a₄*x₂^2*y₂ + 2*W.a₆*x₀*y₀ + W.a₆*x₀*y₁ - 3*W.a₆*x₀*y₂ + W.a₆*x₁*y₀ - W.a₆*x₁*y₂ - 3*W.a₆*x₂*y₀ - W.a₆*x₂*y₁ + 4*W.a₆*x₂*y₂ + 4*x₀^3*x₁*y₀ + 2*x₀^3*x₁*y₁ - 6*x₀^3*x₁*y₂ - 4*x₀^3*x₂*y₀ - 2*x₀^3*x₂*y₁ + 6*x₀^3*x₂*y₂ - x₀*x₁^3*y₁ + x₀*x₁^3*y₂ + 3*x₀*x₁*x₂^2*y₁ - 3*x₀*x₁*x₂^2*y₂ + 2*x₀*x₂^3*y₀ - x₀*x₂^3*y₁ - x₀*x₂^3*y₂ + 4*x₀*y₀^2*y₂ + 2*x₀*y₀*y₁*y₂ - 8*x₀*y₀*y₂^2 + x₀*y₁^3 - 3*x₀*y₁^2*y₂ + 2*x₀*y₁*y₂^2 + 2*x₀*y₂^3 - x₁^4*y₀ + x₁^4*y₂ + x₁^3*x₂*y₀ + x₁^3*x₂*y₁ - 2*x₁^3*x₂*y₂ + 3*x₁^2*x₂^2*y₀ - 3*x₁^2*x₂^2*y₂ - 8*x₁*x₂^3*y₀ - 5*x₁*x₂^3*y₁ + 13*x₁*x₂^3*y₂ + 4*x₁*y₀^3 + 2*x₁*y₀^2*y₁ - 12*x₁*y₀^2*y₂ + x₁*y₀*y₁^2 - 6*x₁*y₀*y₁*y₂ + 14*x₁*y₀*y₂^2 - x₁*y₁^2*y₂ + 4*x₁*y₁*y₂^2 - 6*x₁*y₂^3 + 3*x₂^4*y₀ + 3*x₂^4*y₁ - 6*x₂^4*y₂ - 4*x₂*y₀^3 - 2*x₂*y₀^2*y₁ + 8*x₂*y₀^2*y₂ - x₂*y₀*y₁^2 + 4*x₂*y₀*y₁*y₂ - 6*x₂*y₀*y₂^2 - x₂*y₁^3 + 4*x₂*y₁^2*y₂ - 6*x₂*y₁*y₂^2 + 4*x₂*y₂^3) * hP₁
    + (-W.a₁^2*x₀^3*y₁ + 2*W.a₁^2*x₀^2*x₁*y₁ + W.a₁^2*x₀^2*x₂*y₁ - W.a₁^2*x₀*x₁^2*y₁ + W.a₁^2*x₀*x₁^2*y₂ - 2*W.a₁^2*x₀*x₁*x₂*y₁ - 2*W.a₁^2*x₀*x₁*x₂*y₂ + W.a₁^2*x₀*x₂^2*y₂ - W.a₁^2*x₁^3*y₂ + W.a₁^2*x₁^2*x₂*y₁ + 2*W.a₁^2*x₁^2*x₂*y₂ - W.a₁^2*x₁*x₂^2*y₂ - 2*W.a₁*W.a₂*x₀^3*x₁ + 2*W.a₁*W.a₂*x₀^3*x₂ + 2*W.a₁*W.a₂*x₀^2*x₁^2 - 4*W.a₁*W.a₂*x₀^2*x₁*x₂ + W.a₁*W.a₂*x₀^2*x₂^2 + 2*W.a₁*W.a₂*x₀*x₁^3 - 2*W.a₁*W.a₂*x₀*x₁^2*x₂ + 3*W.a₁*W.a₂*x₀*x₁*x₂^2 - W.a₁*W.a₂*x₀*x₂^3 - 2*W.a₁*W.a₂*x₁^2*x₂^2 + W.a₁*W.a₂*x₁*x₂^3 - 3*W.a₁*W.a₄*x₀^2*x₁ + 2*W.a₁*W.a₄*x₀^2*x₂ + 4*W.a₁*W.a₄*x₀*x₁^2 - 3*W.a₁*W.a₄*x₀*x₁*x₂ + W.a₁*W.a₄*x₀*x₂^2 + W.a₁*W.a₄*x₁^3 - 3*W.a₁*W.a₄*x₁^2*x₂ + W.a₁*W.a₄*x₁*x₂^2 - W.a₁*W.a₆*x₀^2 - W.a₁*W.a₆*x₀*x₁ + 3*W.a₁*W.a₆*x₀*x₂ + 4*W.a₁*W.a₆*x₁^2 - 7*W.a₁*W.a₆*x₁*x₂ + 2*W.a₁*W.a₆*x₂^2 - 2*W.a₁*x₀^4*x₁ + 2*W.a₁*x₀^4*x₂ + 3*W.a₁*x₀^3*x₁^2 - 4*W.a₁*x₀^3*x₁*x₂ + W.a₁*x₀^3*x₂^2 - W.a₁*x₀^2*x₁^3 - 4*W.a₁*x₀^2*y₀*y₁ + 3*W.a₁*x₀^2*y₁*y₂ + 2*W.a₁*x₀*x₁^4 - 3*W.a₁*x₀*x₁^2*x₂^2 + 5*W.a₁*x₀*x₁*x₂^3 - 2*W.a₁*x₀*x₁*y₀^2 + 7*W.a₁*x₀*x₁*y₀*y₁ - 4*W.a₁*x₀*x₁*y₁*y₂ - 2*W.a₁*x₀*x₁*y₂^2 - 2*W.a₁*x₀*x₂^4 + 2*W.a₁*x₀*x₂*y₀^2 + W.a₁*x₀*x₂*y₀*y₁ - 2*W.a₁*x₀*x₂*y₁*y₂ + 2*W.a₁*x₀*x₂*y₂^2 - 2*W.a₁*x₁^4*x₂ + 4*W.a₁*x₁^3*x₂^2 - 5*W.a₁*x₁^2*x₂^3 + 3*W.a₁*x₁^2*y₀^2 - 2*W.a₁*x₁^2*y₀*y₁ + W.a₁*x₁^2*y₀*y₂ + 2*W.a₁*x₁^2*y₂^2 + 2*W.a₁*x₁*x₂^4 - 4*W.a₁*x₁*x₂*y₀^2 - 3*W.a₁*x₁*x₂*y₀*y₁ - 2*W.a₁*x₁*x₂*y₀*y₂ + 4*W.a₁*x₁*x₂*y₁*y₂ - 2*W.a₁*x₁*x₂*y₂^2 + W.a₁*x₂^2*y₀^2 + W.a₁*x₂^2*y₀*y₁ + W.a₁*x₂^2*y₀*y₂ - W.a₁*x₂^2*y₁*y₂ - 4*W.a₂*x₀^2*x₁*y₀ + 6*W.a₂*x₀^2*x₁*y₁ - 2*W.a₂*x₀^2*x₁*y₂ + 4*W.a₂*x₀^2*x₂*y₀ - 6*W.a₂*x₀^2*x₂*y₁ + 2*W.a₂*x₀^2*x₂*y₂ - 2*W.a₂*x₀*x₁^2*y₀ + 2*W.a₂*x₀*x₁^2*y₂ - 2*W.a₂*x₀*x₁*x₂*y₁ + 2*W.a₂*x₀*x₁*x₂*y₂ + W.a₂*x₀*x₂^2*y₁ - W.a₂*x₀*x₂^2*y₂ + 4*W.a₂*x₁^3*y₀ - 4*W.a₂*x₁^3*y₂ - 4*W.a₂*x₁^2*x₂*y₀ + 4*W.a₂*x₁^2*x₂*y₁ + 3*W.a₂*x₁*x₂^2*y₀ - 4*W.a₂*x₁*x₂^2*y₁ + W.a₂*x₁*x₂^2*y₂ - W.a₂*x₂^3*y₀ + W.a₂*x₂^3*y₁ - 6*W.a₄*x₀*x₁*y₀ + 5*W.a₄*x₀*x₁*y₁ + W.a₄*x₀*x₁*y₂ + 4*W.a₄*x₀*x₂*y₀ - 6*W.a₄*x₀*x₂*y₁ + 2*W.a₄*x₀*x₂*y₂ + 3*W.a₄*x₁^2*y₀ + 2*W.a₄*x₁^2*y₁ - 5*W.a₄*x₁^2*y₂ - W.a₄*x₁*x₂*y₀ - W.a₄*x₁*x₂*y₁ + 2*W.a₄*x₁*x₂*y₂ - 2*W.a₆*x₀*y₀ - W.a₆*x₀*y₁ + 3*W.a₆*x₀*y₂ - W.a₆*x₁*y₀ + 8*W.a₆*x₁*y₁ - 7*W.a₆*x₁*y₂ + 3*W.a₆*x₂*y₀ - 7*W.a₆*x₂*y₁ + 4*W.a₆*x₂*y₂ - 4*x₀^3*x₁*y₀ + 6*x₀^3*x₁*y₁ - 2*x₀^3*x₁*y₂ + 4*x₀^3*x₂*y₀ - 6*x₀^3*x₂*y₁ + 2*x₀^3*x₂*y₂ - 2*x₀*x₁^3*y₀ + 2*x₀*x₁^3*y₂ - 3*x₀*x₁*x₂^2*y₁ + 3*x₀*x₁*x₂^2*y₂ + 2*x₀*x₂^3*y₁ - 2*x₀*x₂^3*y₂ - 4*x₀*y₀^2*y₁ + 6*x₀*y₀*y₁*y₂ - 3*x₀*y₁*y₂^2 + x₀*y₂^3 + 4*x₁^4*y₀ - 4*x₁^4*y₂ - 2*x₁^3*x₂*y₀ + 2*x₁^3*x₂*y₂ - 3*x₁^2*x₂^2*y₀ + 6*x₁^2*x₂^2*y₁ - 3*x₁^2*x₂^2*y₂ + 5*x₁*x₂^3*y₀ - 7*x₁*x₂^3*y₁ + 2*x₁*x₂^3*y₂ - 4*x₁*y₀^3 + 12*x₁*y₀^2*y₁ - 2*x₁*y₀^2*y₂ - 8*x₁*y₀*y₁*y₂ - x₁*y₀*y₂^2 + 4*x₁*y₁*y₂^2 - x₁*y₂^3 - 2*x₂^4*y₀ + 2*x₂^4*y₁ + 4*x₂*y₀^3 - 8*x₂*y₀^2*y₁ + 2*x₂*y₀^2*y₂ + 2*x₂*y₀*y₁*y₂ + x₂*y₀*y₂^2 - x₂*y₁*y₂^2) * hP₂
    + (-2*W.a₁^2*x₀^2*x₁*y₁ + 2*W.a₁^2*x₀^2*x₁*y₂ + 2*W.a₁^2*x₀^2*x₂*y₁ - 2*W.a₁^2*x₀^2*x₂*y₂ + W.a₁^2*x₀*x₁^2*y₁ - 3*W.a₁^2*x₀*x₁^2*y₂ + 2*W.a₁^2*x₀*x₁*x₂*y₁ + 2*W.a₁^2*x₀*x₁*x₂*y₂ - 3*W.a₁^2*x₀*x₂^2*y₁ + W.a₁^2*x₀*x₂^2*y₂ + W.a₁^2*x₁^3*y₂ - W.a₁^2*x₁^2*x₂*y₁ - W.a₁^2*x₁*x₂^2*y₂ + W.a₁^2*x₂^3*y₁ - 2*W.a₁*W.a₂*x₀*x₁^3 + 2*W.a₁*W.a₂*x₀*x₁^2*x₂ + 2*W.a₁*W.a₂*x₀*x₁*x₂^2 - 2*W.a₁*W.a₂*x₀*x₂^3 - 2*W.a₁*W.a₄*x₀*x₁^2 + 4*W.a₁*W.a₄*x₀*x₁*x₂ - 2*W.a₁*W.a₄*x₀*x₂^2 - W.a₁*W.a₄*x₁^3 + W.a₁*W.a₄*x₁^2*x₂ + W.a₁*W.a₄*x₁*x₂^2 - W.a₁*W.a₄*x₂^3 - 4*W.a₁*W.a₆*x₁^2 + 8*W.a₁*W.a₆*x₁*x₂ - 4*W.a₁*W.a₆*x₂^2 - 2*W.a₁*x₀*x₁^4 + 2*W.a₁*x₀*x₁^3*x₂ + 2*W.a₁*x₀*x₁*x₂^3 - 8*W.a₁*x₀*x₁*y₀*y₁ + 8*W.a₁*x₀*x₁*y₀*y₂ - 2*W.a₁*x₀*x₂^4 + 8*W.a₁*x₀*x₂*y₀*y₁ - 8*W.a₁*x₀*x₂*y₀*y₂ + 2*W.a₁*x₁^4*x₂ - 5*W.a₁*x₁^3*x₂^2 + 5*W.a₁*x₁^2*x₂^3 + 2*W.a₁*x₁^2*y₀*y₁ - 6*W.a₁*x₁^2*y₀*y₂ - 3*W.a₁*x₁*x₂^4 + 4*W.a₁*x₁*x₂*y₀*y₁ + 4*W.a₁*x₁*x₂*y₀*y₂ + W.a₁*x₂^5 - 6*W.a₁*x₂^2*y₀*y₁ + 2*W.a₁*x₂^2*y₀*y₂ - 4*W.a₂*x₁^3*y₀ + 4*W.a₂*x₁^3*y₂ + 4*W.a₂*x₁^2*x₂*y₀ - 4*W.a₂*x₁^2*x₂*y₁ + 4*W.a₂*x₁*x₂^2*y₀ - 4*W.a₂*x₁*x₂^2*y₂ - 4*W.a₂*x₂^3*y₀ + 4*W.a₂*x₂^3*y₁ - 4*W.a₄*x₁^2*y₀ - 2*W.a₄*x₁^2*y₁ + 6*W.a₄*x₁^2*y₂ + 8*W.a₄*x₁*x₂*y₀ - 4*W.a₄*x₁*x₂*y₁ - 4*W.a₄*x₁*x₂*y₂ - 4*W.a₄*x₂^2*y₀ + 6*W.a₄*x₂^2*y₁ - 2*W.a₄*x₂^2*y₂ - 8*W.a₆*x₁*y₁ + 8*W.a₆*x₁*y₂ + 8*W.a₆*x₂*y₁ - 8*W.a₆*x₂*y₂ - 4*x₁^4*y₀ + 4*x₁^4*y₂ + 4*x₁^3*x₂*y₀ - 4*x₁^3*x₂*y₂ - 6*x₁^2*x₂^2*y₁ + 6*x₁^2*x₂^2*y₂ + 4*x₁*x₂^3*y₀ + 4*x₁*x₂^3*y₁ - 8*x₁*x₂^3*y₂ - 8*x₁*y₀^2*y₁ + 8*x₁*y₀^2*y₂ - 4*x₂^4*y₀ + 2*x₂^4*y₁ + 2*x₂^4*y₂ + 8*x₂*y₀^2*y₁ - 8*x₂*y₀^2*y₂) * hQ
    + (2*W.a₁^2*x₀^2*x₁*y₀*y₁ - 2*W.a₁^2*x₀^2*x₁*y₀*y₂ - W.a₁^2*x₀^2*x₁*y₁*y₂ - 2*W.a₁^2*x₀^2*x₂*y₀*y₁ + 2*W.a₁^2*x₀^2*x₂*y₀*y₂ + W.a₁^2*x₀^2*x₂*y₁*y₂ - W.a₁^2*x₀*x₁^2*y₀*y₁ + 3*W.a₁^2*x₀*x₁^2*y₀*y₂ - W.a₁^2*x₀*x₁^2*y₁^2 + 3*W.a₁^2*x₀*x₁^2*y₁*y₂ - W.a₁^2*x₀*x₁^2*y₂^2 - 2*W.a₁^2*x₀*x₁*x₂*y₀*y₁ - 2*W.a₁^2*x₀*x₁*x₂*y₀*y₂ + 2*W.a₁^2*x₀*x₁*x₂*y₁^2 - 4*W.a₁^2*x₀*x₁*x₂*y₁*y₂ + 2*W.a₁^2*x₀*x₁*x₂*y₂^2 + 3*W.a₁^2*x₀*x₂^2*y₀*y₁ - W.a₁^2*x₀*x₂^2*y₀*y₂ - W.a₁^2*x₀*x₂^2*y₁^2 + W.a₁^2*x₀*x₂^2*y₁*y₂ - W.a₁^2*x₀*x₂^2*y₂^2 - W.a₁^2*x₁^3*y₀*y₂ + W.a₁^2*x₁^3*y₂^2 + W.a₁^2*x₁^2*x₂*y₀*y₁ + W.a₁^2*x₁^2*x₂*y₁^2 - 3*W.a₁^2*x₁^2*x₂*y₁*y₂ - 2*W.a₁^2*x₁^2*x₂*y₂^2 + W.a₁^2*x₁*x₂^2*y₀*y₂ - 2*W.a₁^2*x₁*x₂^2*y₁^2 + 5*W.a₁^2*x₁*x₂^2*y₁*y₂ + W.a₁^2*x₁*x₂^2*y₂^2 - W.a₁^2*x₂^3*y₀*y₁ + W.a₁^2*x₂^3*y₁^2 - 2*W.a₁^2*x₂^3*y₁*y₂ - 2*W.a₁*W.a₂*x₀^3*x₁*y₁ + 2*W.a₁*W.a₂*x₀^3*x₁*y₂ + 2*W.a₁*W.a₂*x₀^3*x₂*y₁ - 2*W.a₁*W.a₂*x₀^3*x₂*y₂ - W.a₁*W.a₂*x₀^2*x₁^2*y₁ - 2*W.a₁*W.a₂*x₀^2*x₁^2*y₂ + 4*W.a₁*W.a₂*x₀^2*x₁*x₂*y₁ + 4*W.a₁*W.a₂*x₀^2*x₁*x₂*y₂ - 4*W.a₁*W.a₂*x₀^2*x₂^2*y₁ - W.a₁*W.a₂*x₀^2*x₂^2*y₂ + 2*W.a₁*W.a₂*x₀*x₁^3*y₀ + W.a₁*W.a₂*x₀*x₁^3*y₁ - 2*W.a₁*W.a₂*x₀*x₁^3*y₂ - 2*W.a₁*W.a₂*x₀*x₁^2*x₂*y₀ - 3*W.a₁*W.a₂*x₀*x₁^2*x₂*y₁ + 2*W.a₁*W.a₂*x₀*x₁^2*x₂*y₂ - 2*W.a₁*W.a₂*x₀*x₁*x₂^2*y₀ + 4*W.a₁*W.a₂*x₀*x₁*x₂^2*y₁ - 3*W.a₁*W.a₂*x₀*x₁*x₂^2*y₂ + 2*W.a₁*W.a₂*x₀*x₂^3*y₀ + W.a₁*W.a₂*x₀*x₂^3*y₂ - W.a₁*W.a₂*x₁^3*x₂*y₁ + 4*W.a₁*W.a₂*x₁^2*x₂^2*y₁ + 2*W.a₁*W.a₂*x₁^2*x₂^2*y₂ - 6*W.a₁*W.a₂*x₁*x₂^3*y₁ - W.a₁*W.a₂*x₁*x₂^3*y₂ + 2*W.a₁*W.a₂*x₂^4*y₁ - 2*W.a₁*W.a₄*x₀^2*x₁*y₁ + 3*W.a₁*W.a₄*x₀^2*x₁*y₂ + W.a₁*W.a₄*x₀^2*x₂*y₁ - 2*W.a₁*W.a₄*x₀^2*x₂*y₂ + 2*W.a₁*W.a₄*x₀*x₁^2*y₀ - W.a₁*W.a₄*x₀*x₁^2*y₁ - 4*W.a₁*W.a₄*x₀*x₁^2*y₂ - 4*W.a₁*W.a₄*x₀*x₁*x₂*y₀ + 5*W.a₁*W.a₄*x₀*x₁*x₂*y₁ + 3*W.a₁*W.a₄*x₀*x₁*x₂*y₂ + 2*W.a₁*W.a₄*x₀*x₂^2*y₀ - 2*W.a₁*W.a₄*x₀*x₂^2*y₁ - W.a₁*W.a₄*x₀*x₂^2*y₂ + W.a₁*W.a₄*x₁^3*y₀ - W.a₁*W.a₄*x₁^3*y₂ - W.a₁*W.a₄*x₁^2*x₂*y₀ + W.a₁*W.a₄*x₁^2*x₂*y₁ + 3*W.a₁*W.a₄*x₁^2*x₂*y₂ - W.a₁*W.a₄*x₁*x₂^2*y₀ - 3*W.a₁*W.a₄*x₁*x₂^2*y₁ - W.a₁*W.a₄*x₁*x₂^2*y₂ + W.a₁*W.a₄*x₂^3*y₀ + W.a₁*W.a₄*x₂^3*y₁ - W.a₁*W.a₆*x₀^2*y₁ + W.a₁*W.a₆*x₀^2*y₂ - W.a₁*W.a₆*x₀*x₁*y₁ + W.a₁*W.a₆*x₀*x₁*y₂ + 3*W.a₁*W.a₆*x₀*x₂*y₁ - 3*W.a₁*W.a₆*x₀*x₂*y₂ + 4*W.a₁*W.a₆*x₁^2*y₀ - 4*W.a₁*W.a₆*x₁^2*y₂ - 8*W.a₁*W.a₆*x₁*x₂*y₀ + W.a₁*W.a₆*x₁*x₂*y₁ + 7*W.a₁*W.a₆*x₁*x₂*y₂ + 4*W.a₁*W.a₆*x₂^2*y₀ - 2*W.a₁*W.a₆*x₂^2*y₁ - 2*W.a₁*W.a₆*x₂^2*y₂ - 2*W.a₁*x₀^4*x₁*y₁ + 2*W.a₁*x₀^4*x₁*y₂ + 2*W.a₁*x₀^4*x₂*y₁ - 2*W.a₁*x₀^4*x₂*y₂ - W.a₁*x₀^3*x₁^2*y₁ - 3*W.a₁*x₀^3*x₁^2*y₂ + 4*W.a₁*x₀^3*x₁*x₂*y₁ + 4*W.a₁*x₀^3*x₁*x₂*y₂ - 3*W.a₁*x₀^3*x₂^2*y₁ - W.a₁*x₀^3*x₂^2*y₂ + W.a₁*x₀^2*x₁^3*y₂ - W.a₁*x₀^2*x₂^3*y₁ - W.a₁*x₀^2*y₁^2*y₂ + W.a₁*x₀^2*y₁*y₂^2 + 2*W.a₁*x₀*x₁^4*y₀ + W.a₁*x₀*x₁^4*y₁ - 2*W.a₁*x₀*x₁^4*y₂ - 2*W.a₁*x₀*x₁^3*x₂*y₀ - W.a₁*x₀*x₁^3*x₂*y₁ - 3*W.a₁*x₀*x₁^2*x₂^2*y₁ + 3*W.a₁*x₀*x₁^2*x₂^2*y₂ - 2*W.a₁*x₀*x₁*x₂^3*y₀ + 6*W.a₁*x₀*x₁*x₂^3*y₁ - 5*W.a₁*x₀*x₁*x₂^3*y₂ + 6*W.a₁*x₀*x₁*y₀^2*y₁ - 6*W.a₁*x₀*x₁*y₀^2*y₂ - 2*W.a₁*x₀*x₁*y₀*y₁*y₂ - 2*W.a₁*x₀*x₁*y₁^3 + 6*W.a₁*x₀*x₁*y₁^2*y₂ - 4*W.a₁*x₀*x₁*y₁*y₂^2 + 2*W.a₁*x₀*x₁*y₂^3 + 2*W.a₁*x₀*x₂^4*y₀ - W.a₁*x₀*x₂^4*y₁ + 2*W.a₁*x₀*x₂^4*y₂ - 6*W.a₁*x₀*x₂*y₀^2*y₁ + 6*W.a₁*x₀*x₂*y₀^2*y₂ + 2*W.a₁*x₀*x₂*y₀*y₁*y₂ + 2*W.a₁*x₀*x₂*y₁^3 - 4*W.a₁*x₀*x₂*y₁^2*y₂ + 2*W.a₁*x₀*x₂*y₁*y₂^2 - 2*W.a₁*x₀*x₂*y₂^3 - 2*W.a₁*x₁^4*x₂*y₀ - W.a₁*x₁^4*x₂*y₁ + 2*W.a₁*x₁^4*x₂*y₂ + 5*W.a₁*x₁^3*x₂^2*y₀ + W.a₁*x₁^3*x₂^2*y₁ - 4*W.a₁*x₁^3*x₂^2*y₂ - 5*W.a₁*x₁^2*x₂^3*y₀ + 4*W.a₁*x₁^2*x₂^3*y₁ + 5*W.a₁*x₁^2*x₂^3*y₂ - 3*W.a₁*x₁^2*y₀^2*y₁ + 3*W.a₁*x₁^2*y₀^2*y₂ - W.a₁*x₁^2*y₀*y₁^2 + 5*W.a₁*x₁^2*y₀*y₁*y₂ - W.a₁*x₁^2*y₀*y₂^2 + W.a₁*x₁^2*y₁^2*y₂ - 2*W.a₁*x₁^2*y₁*y₂^2 - 2*W.a₁*x₁^2*y₂^3 + 3*W.a₁*x₁*x₂^4*y₀ - 8*W.a₁*x₁*x₂^4*y₁ - 2*W.a₁*x₁*x₂^4*y₂ + 2*W.a₁*x₁*x₂*y₀*y₁^2 - 8*W.a₁*x₁*x₂*y₀*y₁*y₂ + 2*W.a₁*x₁*x₂*y₀*y₂^2 + 2*W.a₁*x₁*x₂*y₁^3 - 8*W.a₁*x₁*x₂*y₁^2*y₂ + 8*W.a₁*x₁*x₂*y₁*y₂^2 + 2*W.a₁*x₁*x₂*y₂^3 - W.a₁*x₂^5*y₀ + 3*W.a₁*x₂^5*y₁ + 3*W.a₁*x₂^2*y₀^2*y₁ - 3*W.a₁*x₂^2*y₀^2*y₂ - W.a₁*x₂^2*y₀*y₁^2 + 3*W.a₁*x₂^2*y₀*y₁*y₂ - W.a₁*x₂^2*y₀*y₂^2 - 2*W.a₁*x₂^2*y₁^3 + 6*W.a₁*x₂^2*y₁^2*y₂ - 5*W.a₁*x₂^2*y₁*y₂^2 - 4*W.a₂*x₀^2*x₁*y₀*y₁ + 4*W.a₂*x₀^2*x₁*y₀*y₂ - 2*W.a₂*x₀^2*x₁*y₁^2 + 2*W.a₂*x₀^2*x₁*y₂^2 + 4*W.a₂*x₀^2*x₂*y₀*y₁ - 4*W.a₂*x₀^2*x₂*y₀*y₂ + 2*W.a₂*x₀^2*x₂*y₁^2 - 2*W.a₂*x₀^2*x₂*y₂^2 + 2*W.a₂*x₀*x₁^2*y₀*y₂ + W.a₂*x₀*x₁^2*y₁^2 - W.a₂*x₀*x₁^2*y₁*y₂ - 2*W.a₂*x₀*x₁^2*y₂^2 - 2*W.a₂*x₀*x₁*x₂*y₁^2 + 4*W.a₂*x₀*x₁*x₂*y₁*y₂ - 2*W.a₂*x₀*x₁*x₂*y₂^2 - 2*W.a₂*x₀*x₂^2*y₀*y₁ + W.a₂*x₀*x₂^2*y₁*y₂ + W.a₂*x₀*x₂^2*y₂^2 + 4*W.a₂*x₁^3*y₀^2 + W.a₂*x₁^3*y₀*y₁ - 8*W.a₂*x₁^3*y₀*y₂ - W.a₂*x₁^3*y₁*y₂ + 4*W.a₂*x₁^3*y₂^2 - 4*W.a₂*x₁^2*x₂*y₀^2 + W.a₂*x₁^2*x₂*y₀*y₁ + 4*W.a₂*x₁^2*x₂*y₀*y₂ - W.a₂*x₁^2*x₂*y₁^2 - 4*W.a₂*x₁*x₂^2*y₀^2 + 6*W.a₂*x₁*x₂^2*y₀*y₁ + W.a₂*x₁*x₂^2*y₀*y₂ + 4*W.a₂*x₁*x₂^2*y₁^2 - 6*W.a₂*x₁*x₂^2*y₁*y₂ - W.a₂*x₁*x₂^2*y₂^2 + 4*W.a₂*x₂^3*y₀^2 - 6*W.a₂*x₂^3*y₀*y₁ + W.a₂*x₂^3*y₀*y₂ - 2*W.a₂*x₂^3*y₁^2 + 3*W.a₂*x₂^3*y₁*y₂ - 4*W.a₄*x₀*x₁*y₀*y₁ + 6*W.a₄*x₀*x₁*y₀*y₂ - 2*W.a₄*x₀*x₁*y₁^2 + W.a₄*x₀*x₁*y₁*y₂ - W.a₄*x₀*x₁*y₂^2 + 2*W.a₄*x₀*x₂*y₀*y₁ - 4*W.a₄*x₀*x₂*y₀*y₂ + W.a₄*x₀*x₂*y₁^2 + 3*W.a₄*x₀*x₂*y₁*y₂ - 2*W.a₄*x₀*x₂*y₂^2 + 4*W.a₄*x₁^2*y₀^2 + 2*W.a₄*x₁^2*y₀*y₁ - 9*W.a₄*x₁^2*y₀*y₂ - 2*W.a₄*x₁^2*y₁*y₂ + 5*W.a₄*x₁^2*y₂^2 - 8*W.a₄*x₁*x₂*y₀^2 + 7*W.a₄*x₁*x₂*y₀*y₁ + 5*W.a₄*x₁*x₂*y₀*y₂ + 2*W.a₄*x₁*x₂*y₁^2 - 4*W.a₄*x₁*x₂*y₁*y₂ - 2*W.a₄*x₁*x₂*y₂^2 + 4*W.a₄*x₂^2*y₀^2 - 7*W.a₄*x₂^2*y₀*y₁ + 2*W.a₄*x₂^2*y₀*y₂ - W.a₄*x₂^2*y₁^2 + 2*W.a₄*x₂^2*y₁*y₂ - 2*W.a₆*x₀*y₀*y₁ + 2*W.a₆*x₀*y₀*y₂ - W.a₆*x₀*y₁^2 + 4*W.a₆*x₀*y₁*y₂ - 3*W.a₆*x₀*y₂^2 + 7*W.a₆*x₁*y₀*y₁ - 7*W.a₆*x₁*y₀*y₂ - 7*W.a₆*x₁*y₁*y₂ + 7*W.a₆*x₁*y₂^2 - 5*W.a₆*x₂*y₀*y₁ + 5*W.a₆*x₂*y₀*y₂ + W.a₆*x₂*y₁^2 + 3*W.a₆*x₂*y₁*y₂ - 4*W.a₆*x₂*y₂^2 - 4*x₀^3*x₁*y₀*y₁ + 4*x₀^3*x₁*y₀*y₂ - 2*x₀^3*x₁*y₁^2 + 2*x₀^3*x₁*y₂^2 + 4*x₀^3*x₂*y₀*y₁ - 4*x₀^3*x₂*y₀*y₂ + 2*x₀^3*x₂*y₁^2 - 2*x₀^3*x₂*y₂^2 + 2*x₀*x₁^3*y₀*y₂ + x₀*x₁^3*y₁^2 - x₀*x₁^3*y₁*y₂ - 2*x₀*x₁^3*y₂^2 - 3*x₀*x₁*x₂^2*y₁^2 + 6*x₀*x₁*x₂^2*y₁*y₂ - 3*x₀*x₁*x₂^2*y₂^2 - 2*x₀*x₂^3*y₀*y₁ + x₀*x₂^3*y₁^2 - x₀*x₂^3*y₁*y₂ + 2*x₀*x₂^3*y₂^2 - 2*x₀*y₀*y₁^2*y₂ + 2*x₀*y₀*y₁*y₂^2 - x₀*y₁^4 + 3*x₀*y₁^3*y₂ - 2*x₀*y₁^2*y₂^2 + x₀*y₁*y₂^3 - x₀*y₂^4 + 4*x₁^4*y₀^2 + x₁^4*y₀*y₁ - 8*x₁^4*y₀*y₂ - x₁^4*y₁*y₂ + 4*x₁^4*y₂^2 - 4*x₁^3*x₂*y₀^2 - x₁^3*x₂*y₀*y₁ + 6*x₁^3*x₂*y₀*y₂ - x₁^3*x₂*y₁^2 + 2*x₁^3*x₂*y₁*y₂ - 2*x₁^3*x₂*y₂^2 + 3*x₁^2*x₂^2*y₀*y₁ - 3*x₁^2*x₂^2*y₀*y₂ - 3*x₁^2*x₂^2*y₁*y₂ + 3*x₁^2*x₂^2*y₂^2 - 4*x₁*x₂^3*y₀^2 + 4*x₁*x₂^3*y₀*y₁ + 3*x₁*x₂^3*y₀*y₂ + 5*x₁*x₂^3*y₁^2 - 6*x₁*x₂^3*y₁*y₂ - 2*x₁*x₂^3*y₂^2 + 4*x₁*y₀^3*y₁ - 4*x₁*y₀^3*y₂ - 2*x₁*y₀^2*y₁^2 + 2*x₁*y₀^2*y₂^2 - x₁*y₀*y₁^3 + 6*x₁*y₀*y₁^2*y₂ - 6*x₁*y₀*y₁*y₂^2 + x₁*y₀*y₂^3 + x₁*y₁^3*y₂ - 4*x₁*y₁^2*y₂^2 + 2*x₁*y₁*y₂^3 + x₁*y₂^4 + 4*x₂^4*y₀^2 - 5*x₂^4*y₀*y₁ - 3*x₂^4*y₁^2 + 4*x₂^4*y₁*y₂ - 4*x₂*y₀^3*y₁ + 4*x₂*y₀^3*y₂ + 2*x₂*y₀^2*y₁^2 - 2*x₂*y₀^2*y₂^2 + x₂*y₀*y₁^3 - 4*x₂*y₀*y₁^2*y₂ + 4*x₂*y₀*y₁*y₂^2 - x₂*y₀*y₂^3 + x₂*y₁^4 - 4*x₂*y₁^3*y₂ + 6*x₂*y₁^2*y₂^2 - 3*x₂*y₁*y₂^3) * hord
