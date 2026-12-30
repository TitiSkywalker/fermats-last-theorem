module
public import Definitions.Def_QuaternionAlgebra_QMPeriodLattice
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
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Homology.Additive
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.IdealSheaf.Basic
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.CategoryTheory.WithTerminal.FinCategory
import Mathlib.Combinatorics.Additive.VerySmallDoubling
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Derangements.Finite
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Encoding
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.RegularExpressions
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Fintype.Shrink
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.Set.PowersetCard
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.QuadraticForm.Isometry
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Jordan
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basic
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.WithTopology
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_QuaternionAlgebra_smul_eq_qmPeriodLattice_of_forall_mem_iff_of_smul_eq_qmPeriodMap

set_option autoImplicit false
set_option maxHeartbeats 4000000

open scoped Quaternion MatrixGroups Pointwise BigOperators
open QuaternionAlgebra

noncomputable section

namespace LevConst

theorem qmPeriodMap_injective {a b : ℚ} (ι : ℍ[ℚ, a, b] →ₐ[ℚ] Matrix (Fin 2) (Fin 2) ℝ) (hι : Function.Injective ι)
    (τ : UpperHalfPlane) : Function.Injective (qmPeriodMap ι τ) := by
  intro x y hxy
  have h : qmPeriodMap ι τ (x - y) = 0 := by rw [map_sub, hxy, sub_self]
  have hτ : τ.im ≠ 0 := τ.im_pos.ne'
  have hτ' : (τ : ℂ).im ≠ 0 := τ.im_pos.ne'
  have hM : ι (x - y) = 0 := by
    ext i j
    have hi := congr_fun h i
    simp only [qmPeriodMap_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.map_apply,
      Matrix.cons_val_zero, Matrix.cons_val_one, Pi.zero_apply, mul_one, Complex.coe_algebraMap] at hi
    have h0 : ι (x - y) i 0 = 0 := by
      have := congrArg Complex.im hi
      simpa [hτ] using this
    fin_cases j
    · exact h0
    · have := congrArg Complex.re hi
      simpa [h0] using this
  have : x - y = 0 := hι (by rw [hM, map_zero])
  exact sub_eq_zero.mp this

theorem qmPeriodMap_rat_smul {a b : ℚ} (ι : ℍ[ℚ, a, b] →ₐ[ℚ] Matrix (Fin 2) (Fin 2) ℝ) (τ : UpperHalfPlane)
    (q : ℚ) (x : ℍ[ℚ, a, b]) : qmPeriodMap ι τ (q • x) = (q : ℂ) • qmPeriodMap ι τ x := by
  ext i
  simp only [qmPeriodMap_apply, map_smul, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.map_apply,
    Matrix.smul_apply, Pi.smul_apply, smul_eq_mul, Rat.smul_def, Complex.coe_algebraMap,
    Matrix.cons_val_zero]
  push_cast
  ring

theorem qmPeriodMap_sum_zsmul {a b : ℚ} (ι : ℍ[ℚ, a, b] →ₐ[ℚ] Matrix (Fin 2) (Fin 2) ℝ) (τ : UpperHalfPlane)
    (m : Fin 4 → ℤ) (y : Fin 4 → ℍ[ℚ, a, b]) :
    qmPeriodMap ι τ (∑ i, (m i) • y i) = ∑ i, ((m i : ℤ) : ℂ) • qmPeriodMap ι τ (y i) := by
  rw [map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_zsmul, Int.cast_smul_eq_zsmul]

end LevConst

open LevConst in
theorem solution
    {a b : ℚ} (ι : ℍ[ℚ, a, b] →ₐ[ℚ] Matrix (Fin 2) (Fin 2) ℝ) (hι : Function.Injective ι)
    (J' : Submodule ℤ ℍ[ℚ, a, b]) (N : ℕ) [NeZero N]
    (D : Set ℂ) (z₀ : ℂ) (hz₀ : z₀ ∈ D)
    (L ME : ℂ → Submodule ℤ (Fin 2 → ℂ)) (κ c : ℂ → ℂ) (v : Fin 4 → ℂ → (Fin 2 → ℂ))
    (y : Fin 4 → ℍ[ℚ, a, b]) (τ : ℂ → UpperHalfPlane) (T : Set (Fin 4 → ℤ))
    (hκ : ∀ z ∈ D, κ z ≠ 0) (hc : ∀ z ∈ D, c z ≠ 0)
    (hbasis : ∀ z ∈ D,
      (∀ i : Fin 4, v i z ∈ κ z • L z) ∧ ∀ x ∈ κ z • L z, ∃! n : Fin 4 → ℤ, (∑ i, (n i : ℂ) • v i z) = x)
    (hME : ∀ z ∈ D, ∀ w : Fin 2 → ℂ,
      w ∈ ME z ↔ ∃ n ∈ T, (w : (Fin 2 → ℂ) ⧸ (L z).toAddSubgroup) =
        (((κ z)⁻¹ • (((N : ℂ)⁻¹) • ∑ i, (n i : ℂ) • v i z) : Fin 2 → ℂ) : (Fin 2 → ℂ) ⧸ (L z).toAddSubgroup))
    (hper : ∀ z ∈ D, ∀ i : Fin 4, c z • v i z = qmPeriodMap ι (τ z) (y i))
    (h₀ : (c z₀ * κ z₀) • ME z₀ = qmPeriodLattice ι J' (τ z₀)) :
    ∀ z ∈ D, (c z * κ z) • ME z = qmPeriodLattice ι J' (τ z) := by
  classical
  intro z hz
  have hinj := LevConst.qmPeriodMap_injective ι hι
  have hN : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (NeZero.ne N)

  have hκL : ∀ z ∈ D, ∀ x : Fin 2 → ℂ, x ∈ κ z • L z ↔ ∃ m : Fin 4 → ℤ, (∑ i, ((m i : ℤ) : ℂ) • v i z) = x := by
    intro z hz x
    constructor
    · intro hx
      obtain ⟨m, hm, -⟩ := (hbasis z hz).2 x hx
      exact ⟨m, hm⟩
    · rintro ⟨m, rfl⟩
      refine Submodule.sum_mem _ fun i _ => ?_
      rw [Int.cast_smul_eq_zsmul]
      exact Submodule.smul_mem _ _ ((hbasis z hz).1 i)

  have hperX : ∀ z ∈ D, ∀ (n m : Fin 4 → ℤ),
      qmPeriodMap ι (τ z) (((N : ℚ)⁻¹) • (∑ i, (n i) • y i) + ∑ i, (m i) • y i) =
        c z • (((N : ℂ)⁻¹) • ∑ i, ((n i : ℤ) : ℂ) • v i z) + c z • ∑ i, ((m i : ℤ) : ℂ) • v i z := by
    intro z hz n m
    rw [map_add, LevConst.qmPeriodMap_rat_smul, LevConst.qmPeriodMap_sum_zsmul, LevConst.qmPeriodMap_sum_zsmul]
    simp_rw [← hper z hz]
    simp only [Finset.smul_sum, smul_smul]
    push_cast
    congr 1
    · refine Finset.sum_congr rfl fun i _ => ?_
      congr 1
      ring
    · refine Finset.sum_congr rfl fun i _ => ?_
      congr 1
      ring

  set X₀ : Set ℍ[ℚ, a, b] := {x | ∃ n ∈ T, ∃ m : Fin 4 → ℤ,
      x = ((N : ℚ)⁻¹) • (∑ i, (n i) • y i) + ∑ i, (m i) • y i} with hX₀
  have hS : ∀ z ∈ D, (((c z * κ z) • ME z : Submodule ℤ (Fin 2 → ℂ)) : Set (Fin 2 → ℂ)) =
      qmPeriodMap ι (τ z) '' X₀ := by
    intro z hz
    have hκz := hκ z hz
    have hcz := hc z hz
    ext w'
    simp only [SetLike.mem_coe]
    constructor
    · intro hw'
      obtain ⟨w, hw, rfl⟩ := (Submodule.mem_smul_pointwise_iff_exists _ _ _).mp hw'
      obtain ⟨n, hnT, hq⟩ := (hME z hz w).mp hw
      have hℓ : -w + (κ z)⁻¹ • (((N : ℂ)⁻¹) • ∑ i, ((n i : ℤ) : ℂ) • v i z) ∈ L z := QuotientAddGroup.eq.mp hq
      have hκℓ : κ z • (w - (κ z)⁻¹ • (((N : ℂ)⁻¹) • ∑ i, ((n i : ℤ) : ℂ) • v i z)) ∈ κ z • L z := by
        refine Submodule.smul_mem_pointwise_smul _ _ _ ?_
        have := (L z).neg_mem hℓ
        rwa [neg_add, neg_neg, ← sub_eq_add_neg] at this
      obtain ⟨m, hm⟩ := (hκL z hz _).mp hκℓ
      refine ⟨_, ⟨n, hnT, m, rfl⟩, ?_⟩
      rw [hperX z hz n m, hm]
      ext j
      simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
      field_simp
      try ring
    · rintro ⟨x, ⟨n, hnT, m, rfl⟩, rfl⟩
      rw [hperX z hz n m]
      refine (Submodule.mem_smul_pointwise_iff_exists _ _ _).mpr
        ⟨(κ z)⁻¹ • (((N : ℂ)⁻¹) • ∑ i, ((n i : ℤ) : ℂ) • v i z) + (κ z)⁻¹ • ∑ i, ((m i : ℤ) : ℂ) • v i z, ?_, ?_⟩
      · refine (hME z hz _).mpr ⟨n, hnT, ?_⟩
        refine QuotientAddGroup.eq.mpr ?_
        obtain ⟨ℓ, hℓ, hℓeq⟩ := (Submodule.mem_smul_pointwise_iff_exists _ _ _).mp ((hκL z hz _).mpr ⟨m, rfl⟩)
        have hℓ' : (κ z)⁻¹ • ∑ i, ((m i : ℤ) : ℂ) • v i z = ℓ := by
          rw [← hℓeq, smul_smul, inv_mul_cancel₀ hκz, one_smul]
        have e : -((κ z)⁻¹ • (((N : ℂ)⁻¹) • ∑ i, ((n i : ℤ) : ℂ) • v i z) + (κ z)⁻¹ • ∑ i, ((m i : ℤ) : ℂ) • v i z) +
            (κ z)⁻¹ • (((N : ℂ)⁻¹) • ∑ i, ((n i : ℤ) : ℂ) • v i z) = -((κ z)⁻¹ • ∑ i, ((m i : ℤ) : ℂ) • v i z) := by
          abel
        rw [e, hℓ']
        exact (L z).neg_mem hℓ
      · ext j
        simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
        field_simp
        try ring

  have h0' : qmPeriodMap ι (τ z₀) '' X₀ = qmPeriodMap ι (τ z₀) '' (J' : Set ℍ[ℚ, a, b]) := by
    rw [← hS z₀ hz₀, h₀, qmPeriodLattice, Submodule.map_coe]
  have hX : X₀ = (J' : Set ℍ[ℚ, a, b]) := (hinj (τ z₀)).image_injective h0'
  refine SetLike.coe_injective ?_
  rw [hS z hz, hX, qmPeriodLattice, Submodule.map_coe]
