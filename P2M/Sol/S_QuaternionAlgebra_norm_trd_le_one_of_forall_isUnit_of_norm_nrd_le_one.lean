module
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Homology.HomotopyCategory.HomComplex
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.PushoutI
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Padics.Hensel
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_QuaternionAlgebra_ReducedNorm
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
namespace P2MW.S_QuaternionAlgebra_norm_trd_le_one_of_forall_isUnit_of_norm_nrd_le_one

set_option autoImplicit false

open scoped Quaternion
open Polynomial

namespace NPChi

variable {p : ℕ} [Fact p.Prime] {a b : ℚ_[p]}

theorem sq_sub_trd_mul_add_nrd (z : ℍ[ℚ_[p], a, b]) :
    z * z - ((QuaternionAlgebra.trd z : ℚ_[p]) : ℍ[ℚ_[p], a, b]) * z + ((QuaternionAlgebra.nrd z : ℚ_[p]) : ℍ[ℚ_[p], a, b]) = 0 := by
  rw [← QuaternionAlgebra.add_star_eq_coe_trd, ← QuaternionAlgebra.star_mul_eq_coe_nrd, add_mul]
  abel

theorem key_expand (z : ℍ[ℚ_[p], a, b]) (r t : ℚ_[p]) :
    (z - ((r : ℚ_[p]) : ℍ[ℚ_[p], a, b])) * (z - (((t - r : ℚ_[p])) : ℍ[ℚ_[p], a, b])) =
      z * z - ((t : ℚ_[p]) : ℍ[ℚ_[p], a, b]) * z + (((t * r - r * r : ℚ_[p])) : ℍ[ℚ_[p], a, b]) := by
  obtain ⟨z₀, z₁, z₂, z₃⟩ := z
  ext <;> simp <;> ring

theorem exists_root_of_norm_lt_one (ε : ℤ_[p]) (hε : ‖ε‖ < 1) : ∃ y : ℤ_[p], y ^ 2 - y + ε = 0 := by
  let F : Polynomial ℤ_[p] := X ^ 2 - X + C ε
  have hF : ∀ y : ℤ_[p], F.aeval y = y ^ 2 - y + ε := by intro y; simp [F]
  have hF' : ∀ y : ℤ_[p], F.derivative.aeval y = 2 * y - 1 := by
    intro y
    have hd : F.derivative = C (2 : ℤ_[p]) * X - 1 := by
      simp only [F, derivative_sub, derivative_add, derivative_X_pow, derivative_X, derivative_C, add_zero, pow_one]
      norm_num
    rw [hd]; simp
  have hnorm : ‖F.aeval (0 : ℤ_[p])‖ < ‖F.derivative.aeval (0 : ℤ_[p])‖ ^ 2 := by
    rw [hF, hF']
    simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, sub_zero, zero_add, mul_zero, zero_sub,
      norm_neg, norm_one, one_pow]
    exact hε
  obtain ⟨y, hy, -⟩ := hensels_lemma hnorm
  exact ⟨y, by rw [hF] at hy; exact hy⟩

theorem main (hdiv : ∀ x : ℍ[ℚ_[p], a, b], x ≠ 0 → IsUnit x)
    (z : ℍ[ℚ_[p], a, b]) (hz : ‖QuaternionAlgebra.nrd z‖ ≤ 1) : ‖QuaternionAlgebra.trd z‖ ≤ 1 := by
  set t := QuaternionAlgebra.trd z with ht
  set n := QuaternionAlgebra.nrd z with hn
  by_contra hlt
  push Not at hlt
  have ht0 : t ≠ 0 := by intro h; rw [h, norm_zero] at hlt; exact not_lt.mpr zero_le_one hlt

  have hnorm_inv : ‖t⁻¹‖ < 1 := by rw [norm_inv]; exact inv_lt_one_of_one_lt₀ hlt
  have hε1 : ‖n * t⁻¹ ^ 2‖ < 1 := by
    rw [norm_mul, norm_pow]
    calc ‖n‖ * ‖t⁻¹‖ ^ 2 ≤ 1 * ‖t⁻¹‖ ^ 2 := by gcongr
      _ < 1 := by rw [one_mul]; exact pow_lt_one₀ (norm_nonneg _) hnorm_inv two_ne_zero
  set ε : ℤ_[p] := ⟨n * t⁻¹ ^ 2, hε1.le⟩ with hεdef
  obtain ⟨y, hy⟩ := exists_root_of_norm_lt_one ε (by simpa [hεdef] using hε1)

  set r : ℚ_[p] := t * (y : ℚ_[p]) with hr
  have hroot : r ^ 2 - t * r + n = 0 := by
    have hy' : ((y : ℚ_[p])) ^ 2 - (y : ℚ_[p]) + n * t⁻¹ ^ 2 = 0 := by
      have := congrArg (fun w : ℤ_[p] => (w : ℚ_[p])) hy
      simpa [hεdef] using this
    have : r ^ 2 - t * r + n = t ^ 2 * (((y : ℚ_[p])) ^ 2 - (y : ℚ_[p]) + n * t⁻¹ ^ 2) := by
      rw [hr]; field_simp
    rw [this, hy', mul_zero]

  have hfac : (z - ((r : ℚ_[p]) : ℍ[ℚ_[p], a, b])) * (z - (((t - r : ℚ_[p])) : ℍ[ℚ_[p], a, b])) = 0 := by
    have hch := sq_sub_trd_mul_add_nrd z
    rw [← ht, ← hn] at hch
    have hn' : n = t * r - r * r := by linear_combination hroot

    rw [key_expand z r t, ← hn']
    exact hch

  have hscalar : ∃ s : ℚ_[p], z = ((s : ℚ_[p]) : ℍ[ℚ_[p], a, b]) := by
    by_cases h1 : z - ((r : ℚ_[p]) : ℍ[ℚ_[p], a, b]) = 0
    · exact ⟨r, sub_eq_zero.mp h1⟩
    · obtain ⟨u, hu⟩ := hdiv _ h1
      have : z - (((t - r : ℚ_[p])) : ℍ[ℚ_[p], a, b]) = 0 := by
        have := congrArg (fun w => (↑u⁻¹ : ℍ[ℚ_[p], a, b]) * w) hfac
        simpa [← hu] using this
      exact ⟨t - r, sub_eq_zero.mp this⟩
  obtain ⟨s, hs⟩ := hscalar

  have hts : t = 2 * s := by rw [ht, hs]; simp [QuaternionAlgebra.trd]
  have hns : n = s ^ 2 := by rw [hn, hs]; exact QuaternionAlgebra.nrd_coe s
  have hs1 : ‖s‖ ≤ 1 := by
    have : ‖s‖ ^ 2 ≤ 1 := by rw [← norm_pow, ← hns]; exact hz
    nlinarith [norm_nonneg s]
  have : ‖t‖ ≤ 1 := by
    rw [hts, norm_mul]
    calc ‖(2 : ℚ_[p])‖ * ‖s‖ ≤ 1 * 1 := by
          gcongr
          · exact_mod_cast Padic.norm_int_le_one (p := p) 2
      _ = 1 := one_mul 1
  exact not_lt.mpr this hlt

end NPChi

theorem solution
    (p : ℕ) [Fact p.Prime] (a b : ℚ_[p])
    (hdiv : ∀ x : ℍ[ℚ_[p], a, b], x ≠ 0 → IsUnit x)
    (z : ℍ[ℚ_[p], a, b]) (hz : ‖QuaternionAlgebra.nrd z‖ ≤ 1) :
    ‖QuaternionAlgebra.trd z‖ ≤ 1 :=
  NPChi.main hdiv z hz
