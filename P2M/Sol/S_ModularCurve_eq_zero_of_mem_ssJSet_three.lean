module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.IdealSheaf.Basic
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.PartrecCode
import Mathlib.Computability.RegularExpressions
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Data.Num.Basic
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.PushoutI
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SpecialLinearGroup
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.AdicCompletion.Algebra
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.Binomial
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.Truncated
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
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
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.LocallyConstant.Algebra
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_ModularCurve_SupersingularModuli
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
namespace P2MW.S_ModularCurve_eq_zero_of_mem_ssJSet_three

open ModularCurve

set_option autoImplicit false

open ModularCurve WeierstrassCurve

namespace FltWs24
namespace SS

theorem three {k : Type*} [Field k] [CharP k 3] [DecidableEq k]
    (a : k) (ha : a ∈ ssJSet 3 k) (ha2 : a ^ (3 ^ 2) = a) : a = 0 := by
  by_contra h0
  have h3 : (3 : k) = 0 := CharP.cast_eq_zero k 3
  have h8 : a ^ 8 = 1 := by
    have h9 : a ^ 8 * a = 1 * a := by
      rw [← pow_succ, one_mul]; norm_num at ha2; exact ha2
    exact mul_right_cancel₀ h0 h9

  set W : WeierstrassCurve k := ⟨0, 1, 0, 0, -a⁻¹⟩ with hW
  have hΔ : W.Δ = a⁻¹ := by
    simp only [hW, WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄, WeierstrassCurve.b₆,
      WeierstrassCurve.b₈]
    linear_combination (21 * a⁻¹ - 144 * (a⁻¹) ^ 2) * h3
  haveI hE : W.IsElliptic := ⟨by rw [hΔ]; exact isUnit_iff_ne_zero.mpr (inv_ne_zero h0)⟩
  have hc4 : W.c₄ = 1 := by
    simp only [WeierstrassCurve.c₄, WeierstrassCurve.b₂, WeierstrassCurve.b₄]
    linear_combination (5 : k) * h3
  have hj : W.j = a := by
    rw [WeierstrassCurve.j, Units.val_inv_eq_inv_val, WeierstrassCurve.coe_Δ', hΔ, inv_inv, hc4]
    ring

  set x₀ : k := (a⁻¹) ^ 3 with hx₀
  have hx₀3 : x₀ ^ 3 = a⁻¹ := by
    rw [hx₀, ← pow_mul]
    show (a⁻¹) ^ 9 = a⁻¹
    rw [inv_pow, show (9 : ℕ) = 8 + 1 from rfl, pow_add, h8, one_mul, pow_one]
  have hx₀0 : x₀ ≠ 0 := by rw [hx₀]; exact pow_ne_zero _ (inv_ne_zero h0)
  have heq : W.toAffine.Equation x₀ x₀ := by
    rw [WeierstrassCurve.Affine.equation_iff]
    show x₀ ^ 2 + 0 * x₀ * x₀ + 0 * x₀ = x₀ ^ 3 + 1 * x₀ ^ 2 + 0 * x₀ + -a⁻¹
    rw [hx₀3]; ring
  have hns : W.toAffine.Nonsingular x₀ x₀ := WeierstrassCurve.Affine.equation_iff_nonsingular.mp heq
  have hnegY : W.toAffine.negY x₀ x₀ = -x₀ := by
    show -x₀ - W.a₁ * x₀ - W.a₃ = -x₀
    simp only [hW]; ring
  have hy : x₀ ≠ W.toAffine.negY x₀ x₀ := by
    rw [hnegY]
    intro h
    apply hx₀0

    linear_combination (-1 : k) * h + x₀ * h3
  have hslope : W.toAffine.slope x₀ x₀ x₀ x₀ = 1 := by
    rw [WeierstrassCurve.Affine.slope_of_Y_ne rfl hy, hnegY]
    show (3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄ - W.a₁ * x₀) / (x₀ - -x₀) = 1
    simp only [hW]
    rw [div_eq_one_iff_eq (by
      intro h; apply hx₀0; linear_combination (-1 : k) * h + x₀ * h3)]
    linear_combination (x₀ ^ 2) * h3
  have hX : W.toAffine.addX x₀ x₀ (W.toAffine.slope x₀ x₀ x₀ x₀) = x₀ := by
    rw [hslope]
    show (1 : k) ^ 2 + W.a₁ * 1 - W.a₂ - x₀ - x₀ = x₀
    simp only [hW]
    linear_combination (-x₀) * h3
  have hY : W.toAffine.addY x₀ x₀ x₀ (W.toAffine.slope x₀ x₀ x₀ x₀) = W.toAffine.negY x₀ x₀ := by
    rw [WeierstrassCurve.Affine.addY, hX, hnegY]
    show -(W.toAffine.negAddY x₀ x₀ x₀ (W.toAffine.slope x₀ x₀ x₀ x₀)) - W.a₁ * x₀ - W.a₃ = -x₀
    rw [WeierstrassCurve.Affine.negAddY, hX]
    simp only [hW]; ring
  have h3P : (3 : ℕ) • (WeierstrassCurve.Affine.Point.some x₀ x₀ hns) = 0 := by
    rw [succ_nsmul, two_nsmul, WeierstrassCurve.Affine.Point.add_self_of_Y_ne hy]
    exact WeierstrassCurve.Affine.Point.add_of_Y_eq hX hY
  have hzero := ha W hj (WeierstrassCurve.Affine.Point.some x₀ x₀ hns) h3P
  exact absurd hzero (by intro h; cases h)

end FltWs24.SS

open ModularCurve in
theorem solution {k : Type*} [Field k] [CharP k 3] [DecidableEq k]
    (a : k) (ha : a ∈ ssJSet 3 k) (ha2 : a ^ (3 ^ 2) = a) : a = 0 :=
  FltWs24.SS.three a ha ha2
