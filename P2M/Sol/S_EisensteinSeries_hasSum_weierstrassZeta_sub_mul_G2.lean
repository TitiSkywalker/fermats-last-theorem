module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Affine.ContinuousAffineMap
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Kernels
import Mathlib.Analysis.Normed.Module.PiTensorProduct.ProjectiveSeminorm
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Galois.Topology
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Holor
import Mathlib.Data.Int.Star
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.AbsoluteGaloisGroup
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.Geometry.Manifold.Bordism
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.CoprodI
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.ModelTheory.Topology.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.ModularForms.EisensteinSeries.E2.Summable
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.IdealFilter.Topology
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Spectrum.Maximal.Topology
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.Ordinal.Topology
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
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
import Mathlib.Topology.Algebra.Constructions.DomMulAct
import Mathlib.Topology.Algebra.Localization
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Category.TopCommRingCat
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Convenient.Category
import Mathlib.Topology.Convenient.HomSpace
import Mathlib.Topology.DiscreteQuotient
import Mathlib.Topology.Filter
import Mathlib.Topology.Instances.Shrink
import Mathlib.Topology.Instances.TrivSqZeroExt
import Mathlib.Topology.Instances.ZMod
import Mathlib.Topology.List
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.Snowflaking
import Mathlib.Topology.Order.Category.FrameAdjunction
import Mathlib.Topology.Order.Completion
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.WithTop
import Mathlib.Topology.Sheaves.EtaleSpace
import Mathlib.Topology.VectorBundle.ContinuousAlternatingMap
import Mathlib.Topology.VectorBundle.Hom
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_EisensteinSeries_WeierstrassZeta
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
namespace P2MW.S_EisensteinSeries_hasSum_weierstrassZeta_sub_mul_G2

set_option autoImplicit false

open scoped Topology Real
open UpperHalfPlane hiding I
open EisensteinSeries Filter Complex Asymptotics

noncomputable section

namespace WZA

variable (τ : ℍ)

def om (v : Fin 2 → ℤ) : ℂ := (v 0 : ℂ) * τ + v 1

def zterm (z : ℂ) (v : Fin 2 → ℤ) : ℂ :=
  if v = 0 then 0 else (1 / (z - om τ v) + 1 / om τ v + z / om τ v ^ 2)

lemma weierstrassZeta_eq (z : ℂ) : weierstrassZeta τ z = 1 / z + ∑' v, zterm τ z v := rfl

lemma om_ne_zero {v : Fin 2 → ℤ} (hv : v ≠ 0) : om τ v ≠ 0 := by
  have := UpperHalfPlane.linear_ne_zero (cd := fun i => (v i : ℝ)) τ
    (by
      intro h
      apply hv
      funext i
      have := congr_fun h i
      simpa using this)
  simpa [om] using this

lemma norm_om_ge {v : Fin 2 → ℤ} (hv : v ≠ 0) : r τ * ‖v‖ ≤ ‖om τ v‖ := by
  simpa [om] using r_mul_max_le τ hv

lemma zterm_eq_of_ne (z : ℂ) {v : Fin 2 → ℤ} (hv : v ≠ 0) (hz : z ≠ om τ v) :
    zterm τ z v = z ^ 2 / (om τ v ^ 2 * (z - om τ v)) := by
  have h1 : om τ v ≠ 0 := om_ne_zero τ hv
  have h2 : z - om τ v ≠ 0 := sub_ne_zero.mpr hz
  rw [zterm, if_neg hv]
  field_simp
  ring

lemma eventually_le_norm (R : ℝ) : ∀ᶠ v : Fin 2 → ℤ in cofinite, R ≤ ‖v‖ := by
  have hfin : Set.Finite (Metric.closedBall (0 : Fin 2 → ℤ) R) :=
    (isCompact_closedBall (0 : Fin 2 → ℤ) R).finite_of_discrete
  filter_upwards [hfin.compl_mem_cofinite] with v hv
  simp only [Set.mem_compl_iff, Metric.mem_closedBall, dist_zero_right, not_le] at hv
  exact hv.le

lemma zterm_isBigO (z : ℂ) :
    zterm τ z =O[cofinite] fun v : Fin 2 → ℤ => (‖v‖ ^ (3 : ℝ))⁻¹ := by
  have hr : 0 < r τ := r_pos τ
  rw [Asymptotics.isBigO_iff]
  refine ⟨2 * ‖z‖ ^ 2 * (r τ)⁻¹ ^ 3, ?_⟩
  filter_upwards [eventually_le_norm (2 * ‖z‖ / r τ + 1)] with v hv
  have hv1 : 1 ≤ ‖v‖ := by
    have : 0 ≤ 2 * ‖z‖ / r τ := by positivity
    linarith
  have hv0 : v ≠ 0 := by
    intro h; rw [h, norm_zero] at hv1; exact absurd hv1 (by norm_num)
  have hom : r τ * ‖v‖ ≤ ‖om τ v‖ := norm_om_ge τ hv0
  have hom2 : 2 * ‖z‖ ≤ ‖om τ v‖ := by
    have : 2 * ‖z‖ ≤ r τ * ‖v‖ := by
      have h1 : 2 * ‖z‖ / r τ ≤ ‖v‖ := by linarith
      have := (div_le_iff₀ hr).mp h1
      linarith
    linarith
  have hompos : 0 < ‖om τ v‖ := norm_pos_iff.mpr (om_ne_zero τ hv0)
  have hz : z ≠ om τ v := by
    intro h
    rw [← h] at hom2 hompos
    have : ‖z‖ = 0 := by linarith
    rw [this] at hompos
    exact lt_irrefl _ hompos
  have hsub : ‖om τ v‖ / 2 ≤ ‖z - om τ v‖ := by
    have := norm_sub_norm_le (om τ v) z
    rw [norm_sub_rev] at this
    linarith
  rw [zterm_eq_of_ne τ z hv0 hz]
  rw [norm_div, norm_mul, norm_pow, norm_pow, Real.norm_of_nonneg (by positivity)]
  have hpos3 : 0 < ‖om τ v‖ ^ 2 * ‖z - om τ v‖ := by
    apply mul_pos (by positivity)
    linarith
  calc ‖z‖ ^ 2 / (‖om τ v‖ ^ 2 * ‖z - om τ v‖)
      ≤ ‖z‖ ^ 2 / (‖om τ v‖ ^ 2 * (‖om τ v‖ / 2)) := by
        apply div_le_div_of_nonneg_left (by positivity) (by positivity)
        exact mul_le_mul_of_nonneg_left hsub (by positivity)
    _ = 2 * ‖z‖ ^ 2 * (‖om τ v‖ ^ 3)⁻¹ := by
        field_simp
    _ ≤ 2 * ‖z‖ ^ 2 * ((r τ * ‖v‖) ^ 3)⁻¹ := by
        apply mul_le_mul_of_nonneg_left _ (by positivity)
        apply inv_anti₀ (by positivity)
        exact pow_le_pow_left₀ (by positivity) hom 3
    _ = 2 * ‖z‖ ^ 2 * (r τ)⁻¹ ^ 3 * (‖v‖ ^ (3 : ℝ))⁻¹ := by
        rw [show (3 : ℝ) = ((3 : ℕ) : ℝ) by norm_num, Real.rpow_natCast, mul_pow, mul_inv, inv_pow]
        ring

lemma summable_zterm (z : ℂ) : Summable (zterm τ z) :=
  summable_of_isBigO_rpow_norm (by norm_num) (zterm_isBigO τ z)

lemma summable_zterm_prod (z : ℂ) : Summable fun p : ℤ × ℤ => zterm τ z ![p.1, p.2] := by
  apply (finTwoArrowEquiv _).symm.summable_iff.mpr (summable_zterm τ z)

def row (z : ℂ) (m : ℤ) : ℂ := ∑' n : ℤ, zterm τ z ![m, n]

lemma summable_row (z : ℂ) : Summable (row τ z) :=
  (summable_zterm_prod τ z).prod

lemma summable_zterm_right (z : ℂ) (m : ℤ) : Summable fun n : ℤ => zterm τ z ![m, n] :=
  (summable_zterm_prod τ z).prod_factor m

lemma tsum_zterm_eq_tsum_row (z : ℂ) : ∑' v, zterm τ z v = ∑' m, row τ z m := by
  rw [← (finTwoArrowEquiv _).symm.tsum_eq]
  exact (summable_zterm_prod τ z).tsum_prod' (summable_zterm_right τ z)

end WZA

namespace WZA

local notation "ℂ_ℤ" => Complex.integerComplement

lemma cot_neg (x : ℂ) : Complex.cot (-x) = -Complex.cot x := by
  simp [Complex.cot_eq_cos_div_sin, Complex.sin_neg, div_neg]

lemma intComp_add_ne_zero {w : ℂ} (hw : w ∈ ℂ_ℤ) (n : ℤ) : w + n ≠ 0 := by
  intro h
  rw [Complex.mem_integerComplement_iff] at hw
  exact hw ⟨-n, by rw [Int.cast_neg]; linear_combination -h⟩

lemma summable_inv_mul_linear (w w' : ℂ) :
    Summable fun n : ℤ => ((w + n) * (w' + n))⁻¹ := by
  apply summable_inv_of_isBigO_rpow_inv (a := 2) (by norm_num)
  have h1 := linear_inv_isBigO_right 1 w
  have h2 := linear_inv_isBigO_right 1 w'
  simp only [Int.cast_one, one_mul] at h1 h2
  refine ((h1.mul h2).congr_left ?_).congr_right ?_
  · intro n; rw [mul_inv]
  · intro n
    rw [← mul_inv, Real.rpow_two, sq_abs, sq]

lemma hasSum_inv_linear_sub (w w' : ℂ) (hw : w ∈ ℂ_ℤ) (hw' : w' ∈ ℂ_ℤ) :
    HasSum (fun n : ℤ => 1 / (w + n) - 1 / (w' + n))
      (π * Complex.cot (π * w) - π * Complex.cot (π * w')) := by
  set g : ℤ → ℂ := fun n => 1 / (w + n) - 1 / (w' + n) with hg
  have hgs : Summable g := by
    apply (( summable_inv_mul_linear w w').mul_left (w' - w)).congr
    intro n
    have h1 := intComp_add_ne_zero hw n
    have h2 := intComp_add_ne_zero hw' n
    simp only [hg]
    field_simp
    ring
  rw [hgs.hasSum_iff]
  have hnat : Summable fun n : ℕ => g n := hgs.comp_injective Nat.cast_injective
  have hneg : Summable fun n : ℕ => g (-(n + 1 : ℤ)) :=
    hgs.comp_injective (fun a b hab => by simpa using hab)
  rw [tsum_of_nat_of_neg_add_one hnat hneg, hnat.tsum_eq_zero_add]
  have hnat1 : Summable fun n : ℕ => g ((n + 1 : ℕ) : ℤ) :=
    hgs.comp_injective (fun a b hab => by simpa using hab)
  have hcw := summable_cotTerm hw
  have hcw' := summable_cotTerm hw'
  have key : ∀ n : ℕ, g ((n + 1 : ℕ) : ℤ) + g (-(n + 1 : ℤ)) = cotTerm w n - cotTerm w' n := by
    intro n
    simp only [hg]
    push_cast
    ring
  rw [add_assoc, ← hnat1.tsum_add hneg, tsum_congr key, hcw.tsum_sub hcw', ← cot_series_rep' hw,
    ← cot_series_rep' hw']
  simp only [hg]
  ring

variable (τ : ℍ)
variable {τ}

def IsLatticePt (τ : ℍ) (z : ℂ) : Prop := ∃ v : Fin 2 → ℤ, z = om τ v

lemma intComp_of_not_isLatticePt {z : ℂ} (hz : ¬ IsLatticePt τ z) (m : ℤ) :
    (m : ℂ) * τ - z ∈ ℂ_ℤ := by
  rw [Complex.mem_integerComplement_iff]
  rintro ⟨k, hk⟩
  exact hz ⟨![m, -k], by simp [om]; linear_combination hk⟩

lemma intComp_self_of_not_isLatticePt {z : ℂ} (hz : ¬ IsLatticePt τ z) : z ∈ ℂ_ℤ := by
  rw [Complex.mem_integerComplement_iff]
  rintro ⟨k, hk⟩
  exact hz ⟨![0, k], by simp [om, hk]⟩

lemma intComp_mul_of_ne_zero (τ : ℍ) {m : ℤ} (hm : m ≠ 0) : (m : ℂ) * τ ∈ ℂ_ℤ := by
  rw [Complex.mem_integerComplement_iff]
  rintro ⟨k, hk⟩
  have := congr_arg Complex.im hk
  simp only [Complex.intCast_im, Complex.mul_im, Complex.intCast_re, UpperHalfPlane.coe_re, zero_mul, add_zero] at this
  have h2 : (m : ℝ) * τ.im ≠ 0 := mul_ne_zero (by exact_mod_cast hm) τ.im_ne_zero
  exact h2 this.symm

variable (τ)

def E2row (m : ℤ) : ℂ := ∑' n : ℤ, 1 / ((m : ℂ) * τ + n) ^ 2

lemma summable_E2row_summand (m : ℤ) : Summable fun n : ℤ => 1 / ((m : ℂ) * τ + n) ^ 2 := by
  simpa [one_div] using linear_right_summable (τ : ℂ) m (k := 2) le_rfl

lemma E2row_eq_e2Summand (m : ℤ) : E2row τ m = e2Summand m τ := by
  simp only [e2Summand, eisSummand, one_div]
  refine tsum_congr fun n => ?_
  simp

lemma row_of_ne_zero {z : ℂ} (hz : ¬ IsLatticePt τ z) {m : ℤ} (hm : m ≠ 0) :
    row τ z m = (π * Complex.cot (π * ((m : ℂ) * τ)) + π * Complex.cot (π * (z - (m : ℂ) * τ))) +
      z * E2row τ m := by
  have hw : (m : ℂ) * τ ∈ ℂ_ℤ := intComp_mul_of_ne_zero τ hm
  have hw' : (m : ℂ) * τ - z ∈ ℂ_ℤ := intComp_of_not_isLatticePt hz m
  have h1 := hasSum_inv_linear_sub _ _ hw hw'
  have h2 := (summable_E2row_summand τ m).hasSum
  have h3 := h1.add (h2.mul_left z)
  rw [row]
  have hv : ∀ n : ℤ, (![m, n] : Fin 2 → ℤ) ≠ 0 := by
    intro n h
    have := congr_fun h 0
    simp [hm] at this
  have key : ∀ n : ℤ, zterm τ z ![m, n] =
      (1 / ((m : ℂ) * τ + n) - 1 / ((m : ℂ) * τ - z + n)) + z * (1 / ((m : ℂ) * τ + n) ^ 2) := by
    intro n
    rw [zterm, if_neg (hv n)]
    simp only [om, Matrix.cons_val_zero, Matrix.cons_val_one]
    have e1 : z - ((m : ℂ) * τ + n) = -((m : ℂ) * τ - z + n) := by ring
    rw [e1, one_div_neg_eq_neg_one_div]
    ring
  rw [tsum_congr key, h3.tsum_eq, E2row]
  congr 1
  rw [show π * ((m : ℂ) * τ - z) = -(π * (z - (m : ℂ) * τ)) by ring, cot_neg]
  ring

def azero (z : ℂ) (n : ℤ) : ℂ := if n = 0 then 0 else 1 / (z - n) + 1 / n

lemma tsum_azero {z : ℂ} (hzC : z ∈ ℂ_ℤ) (has : Summable (azero z)) :
    ∑' n, azero z n = π * Complex.cot (π * z) - 1 / z := by
  have hnat : Summable fun n : ℕ => azero z n := has.comp_injective Nat.cast_injective
  have hneg : Summable fun n : ℕ => azero z (-(n + 1 : ℤ)) :=
    has.comp_injective (fun x y hxy => by simpa using hxy)
  have hnat1 : Summable fun n : ℕ => azero z ((n + 1 : ℕ) : ℤ) :=
    has.comp_injective (fun x y hxy => by simpa using hxy)
  rw [tsum_of_nat_of_neg_add_one hnat hneg, hnat.tsum_eq_zero_add]
  have key : ∀ n : ℕ, azero z ((n + 1 : ℕ) : ℤ) + azero z (-(n + 1 : ℤ)) = cotTerm z n := by
    intro n
    have h1 : ((n + 1 : ℕ) : ℤ) ≠ 0 := by omega
    have h2 : (-(n + 1 : ℤ)) ≠ 0 := by omega
    have h3 : ((n : ℂ) + 1) ≠ 0 := Nat.cast_add_one_ne_zero n
    have h4 : z - ((n : ℂ) + 1) ≠ 0 := by
      simpa [sub_eq_add_neg] using integerComplement_add_ne_zero hzC (-(n + 1) : ℤ)
    have h5 : z + ((n : ℂ) + 1) ≠ 0 := by
      simpa using integerComplement_add_ne_zero hzC ((n : ℤ) + 1)
    simp only [azero, if_neg h1, if_neg h2]
    push_cast
    simp only [sub_neg_eq_add, div_neg, one_div]
    ring
  rw [add_assoc, ← hnat1.tsum_add hneg, tsum_congr key, ← cot_series_rep' hzC]
  simp [azero]

lemma row_zero {z : ℂ} (hz : ¬ IsLatticePt τ z) :
    row τ z 0 = (π * Complex.cot (π * z) - 1 / z) + z * E2row τ 0 := by
  have hzC : z ∈ ℂ_ℤ := intComp_self_of_not_isLatticePt hz
  have hkey : ∀ n : ℤ, zterm τ z ![0, n] = azero z n + z * (1 / (((0 : ℤ) : ℂ) * τ + n) ^ 2) := by
    intro n
    by_cases hn : n = 0
    · subst hn
      have h00 : (![0, 0] : Fin 2 → ℤ) = 0 := by
        funext i; fin_cases i <;> rfl
      rw [zterm, if_pos h00]
      simp [azero]
    · have hv : (![0, n] : Fin 2 → ℤ) ≠ 0 := by
        intro h; exact hn (congr_fun h 1)
      rw [zterm, if_neg hv, azero, if_neg hn]
      simp only [om, Matrix.cons_val_zero, Matrix.cons_val_one, Int.cast_zero, zero_mul,
        zero_add]
      ring
  have hbs := summable_E2row_summand τ 0
  have has : Summable (azero z) := by
    have : Summable fun n : ℤ => zterm τ z ![0, n] - z * (1 / (((0 : ℤ) : ℂ) * τ + n) ^ 2) :=
      (summable_zterm_right τ z 0).sub (hbs.mul_left z)
    apply this.congr
    intro n; rw [hkey]; ring
  rw [row, tsum_congr hkey, has.tsum_add (hbs.mul_left z), tsum_mul_left, tsum_azero hzC has,
    E2row]

lemma norm_cexp_two_pi_I (w : ℂ) : ‖cexp (2 * π * I * w)‖ = Real.exp (-2 * π * w.im) := by
  rw [Complex.norm_exp]
  congr 1
  simp [Complex.mul_re, Complex.mul_im]

lemma pi_cot_add_eq (w : ℂ) (hq : cexp (2 * π * I * w) ≠ 1) :
    π * Complex.cot (π * w) + π * I =
      2 * π * cexp (2 * π * I * w) / (I * (1 - cexp (2 * π * I * w))) := by
  rw [Complex.cot_pi_eq_exp_ratio]
  set q := cexp (2 * π * I * w) with hq_def
  have h1 : (1 - q) ≠ 0 := sub_ne_zero.mpr (Ne.symm hq)
  have h2 : I * (1 - q) ≠ 0 := mul_ne_zero I_ne_zero h1
  rw [eq_div_iff h2, add_mul, mul_assoc, div_mul_cancel₀ _ h2]
  ring_nf
  rw [I_sq]
  ring

lemma norm_pi_cot_add_le {w : ℂ} {Y : ℝ} (hY : 0 < Y) (hw : Y ≤ w.im) :
    ‖π * Complex.cot (π * w) + π * I‖ ≤
      2 * π * Real.exp (-2 * π * w.im) / (1 - Real.exp (-2 * π * Y)) := by
  have hq : ‖cexp (2 * π * I * w)‖ = Real.exp (-2 * π * w.im) := norm_cexp_two_pi_I w
  have hqY : Real.exp (-2 * π * w.im) ≤ Real.exp (-2 * π * Y) := by
    apply Real.exp_le_exp.mpr
    nlinarith [Real.pi_pos]
  have hY1 : Real.exp (-2 * π * Y) < 1 := by
    rw [Real.exp_lt_one_iff]
    nlinarith [Real.pi_pos]
  have hq1 : ‖cexp (2 * π * I * w)‖ < 1 := by rw [hq]; linarith
  have hne : cexp (2 * π * I * w) ≠ 1 := by
    intro h; rw [h, norm_one] at hq1; exact lt_irrefl _ hq1
  rw [pi_cot_add_eq w hne, norm_div, norm_mul, norm_mul, norm_mul, Complex.norm_I, one_mul,
    Complex.norm_two, Complex.norm_real, Real.norm_of_nonneg Real.pi_pos.le, hq]
  have hden : 1 - Real.exp (-2 * π * Y) ≤ ‖1 - cexp (2 * π * I * w)‖ := by
    calc 1 - Real.exp (-2 * π * Y) ≤ 1 - ‖cexp (2 * π * I * w)‖ := by rw [hq]; linarith
      _ = ‖(1 : ℂ)‖ - ‖cexp (2 * π * I * w)‖ := by rw [norm_one]
      _ ≤ ‖1 - cexp (2 * π * I * w)‖ := norm_sub_norm_le _ _
  have hpos : 0 < 1 - Real.exp (-2 * π * Y) := by linarith
  exact div_le_div_of_nonneg_left (by positivity) hpos hden

lemma norm_pi_cot_sub_le {w : ℂ} {Y : ℝ} (hY : 0 < Y) (hw : w.im ≤ -Y) :
    ‖π * Complex.cot (π * w) - π * I‖ ≤
      2 * π * Real.exp (2 * π * w.im) / (1 - Real.exp (-2 * π * Y)) := by
  have hw' : Y ≤ (-w).im := by simp; linarith
  have := norm_pi_cot_add_le hY hw'
  rw [show π * (-w) = -(π * w) by ring, cot_neg] at this
  rw [show π * Complex.cot (π * w) - π * I = -(π * -Complex.cot (π * w) + π * I) by ring, norm_neg]
  simpa using this

def crow (z : ℂ) (m : ℤ) : ℂ :=
  if m = 0 then π * Complex.cot (π * z) - 1 / z
  else π * Complex.cot (π * ((m : ℂ) * τ)) + π * Complex.cot (π * (z - (m : ℂ) * τ))

lemma row_eq_crow_add {z : ℂ} (hz : ¬ IsLatticePt τ z) (m : ℤ) :
    row τ z m = crow τ z m + z * E2row τ m := by
  by_cases hm : m = 0
  · subst hm; rw [row_zero τ hz, crow, if_pos rfl]
  · rw [row_of_ne_zero τ hz hm, crow, if_neg hm]

lemma im_int_mul (m : ℤ) : ((m : ℂ) * τ).im = m * τ.im := by simp

lemma summable_crow_nat (z : ℂ) : Summable fun n : ℕ => crow τ z n := by
  have hτ : 0 < τ.im := τ.2
  set ρ : ℝ := Real.exp (-2 * π * τ.im) with hρ
  have hρ0 : 0 ≤ ρ := (Real.exp_pos _).le
  have hρ1 : ρ < 1 := by rw [hρ, Real.exp_lt_one_iff]; nlinarith [Real.pi_pos]
  set K : ℝ := 1 - ρ with hK
  have hKpos : 0 < K := by rw [hK]; linarith
  set A : ℝ := 2 * π / K * (1 + Real.exp (2 * π * z.im)) with hA
  refine Summable.of_norm_bounded_eventually (g := fun n : ℕ => A * ρ ^ n)
    ((summable_geometric_of_lt_one hρ0 hρ1).mul_left A) ?_

  obtain ⟨N₀, hN₀⟩ : ∃ N₀ : ℕ, z.im / τ.im + 1 ≤ N₀ := exists_nat_ge _
  rw [Nat.cofinite_eq_atTop, Filter.eventually_atTop]
  refine ⟨max N₀ 1, fun n hn => ?_⟩
  have hn1 : 1 ≤ n := le_of_max_le_right hn
  have hn0 : (n : ℤ) ≠ 0 := by omega
  have hnN : (N₀ : ℝ) ≤ n := by exact_mod_cast le_of_max_le_left hn
  rw [crow, if_neg hn0]
  have hIm1 : τ.im ≤ (((n : ℤ) : ℂ) * τ).im := by
    rw [im_int_mul]; push_cast
    have : (1 : ℝ) ≤ n := by exact_mod_cast hn1
    nlinarith
  have hIm2 : (z - ((n : ℤ) : ℂ) * τ).im ≤ -τ.im := by
    rw [Complex.sub_im, im_int_mul]; push_cast
    have h1 : z.im / τ.im + 1 ≤ n := le_trans hN₀ hnN
    have h2 := (div_le_iff₀ hτ).mp (by linarith : z.im / τ.im ≤ n - 1)
    linarith
  have hb1 := norm_pi_cot_add_le hτ hIm1
  have hb2 := norm_pi_cot_sub_le hτ hIm2
  have hsplit : π * Complex.cot (π * (((n : ℤ) : ℂ) * τ)) + π * Complex.cot (π * (z - ((n : ℤ) : ℂ) * τ)) =
      (π * Complex.cot (π * (((n : ℤ) : ℂ) * τ)) + π * I) +
        (π * Complex.cot (π * (z - ((n : ℤ) : ℂ) * τ)) - π * I) := by ring
  rw [hsplit]
  refine (norm_add_le _ _).trans ?_
  have e1 : Real.exp (-2 * π * (((n : ℤ) : ℂ) * τ).im) = ρ ^ n := by
    rw [im_int_mul, hρ, ← Real.exp_nat_mul]; push_cast; ring_nf
  have e2 : Real.exp (2 * π * (z - ((n : ℤ) : ℂ) * τ).im) = Real.exp (2 * π * z.im) * ρ ^ n := by
    rw [Complex.sub_im, im_int_mul, hρ, ← Real.exp_nat_mul, ← Real.exp_add]; push_cast; ring_nf
  rw [e1] at hb1
  rw [e2] at hb2
  calc _ ≤ 2 * π * ρ ^ n / (1 - ρ) + 2 * π * (Real.exp (2 * π * z.im) * ρ ^ n) / (1 - ρ) :=
        add_le_add hb1 hb2
    _ = A * ρ ^ n := by rw [hA, hK]; field_simp; try ring_nf

lemma summable_crow_neg (z : ℂ) : Summable fun n : ℕ => crow τ z (-n) := by
  have hτ : 0 < τ.im := τ.2
  set ρ : ℝ := Real.exp (-2 * π * τ.im) with hρ
  have hρ0 : 0 ≤ ρ := (Real.exp_pos _).le
  have hρ1 : ρ < 1 := by rw [hρ, Real.exp_lt_one_iff]; nlinarith [Real.pi_pos]
  set K : ℝ := 1 - ρ with hK
  have hKpos : 0 < K := by rw [hK]; linarith
  set A : ℝ := 2 * π / K * (1 + Real.exp (-2 * π * z.im)) with hA
  refine Summable.of_norm_bounded_eventually (g := fun n : ℕ => A * ρ ^ n)
    ((summable_geometric_of_lt_one hρ0 hρ1).mul_left A) ?_
  obtain ⟨N₀, hN₀⟩ : ∃ N₀ : ℕ, -z.im / τ.im + 1 ≤ N₀ := exists_nat_ge _
  rw [Nat.cofinite_eq_atTop, Filter.eventually_atTop]
  refine ⟨max N₀ 1, fun n hn => ?_⟩
  have hn1 : 1 ≤ n := le_of_max_le_right hn
  have hn0 : (-(n : ℤ)) ≠ 0 := by omega
  have hnN : (N₀ : ℝ) ≤ n := by exact_mod_cast le_of_max_le_left hn
  rw [crow, if_neg hn0]
  have hIm1 : τ.im ≤ (((n : ℤ) : ℂ) * τ).im := by
    rw [im_int_mul]; push_cast
    have : (1 : ℝ) ≤ n := by exact_mod_cast hn1
    nlinarith
  have hIm2 : τ.im ≤ (z + ((n : ℤ) : ℂ) * τ).im := by
    rw [Complex.add_im, im_int_mul]; push_cast
    have h1 : -z.im / τ.im + 1 ≤ n := le_trans hN₀ hnN
    have h2 := (div_le_iff₀ hτ).mp (by linarith : -z.im / τ.im ≤ n - 1)
    linarith
  have hb1 := norm_pi_cot_add_le hτ hIm1
  have hb2 := norm_pi_cot_add_le hτ hIm2
  have hsplit : π * Complex.cot (π * (((-(n : ℤ) : ℤ) : ℂ) * τ)) +
      π * Complex.cot (π * (z - ((-(n : ℤ) : ℤ) : ℂ) * τ)) =
      (π * Complex.cot (π * (z + ((n : ℤ) : ℂ) * τ)) + π * I) -
        (π * Complex.cot (π * (((n : ℤ) : ℂ) * τ)) + π * I) := by
    push_cast
    rw [show π * (-(n : ℂ) * τ) = -(π * ((n : ℂ) * τ)) by ring, cot_neg]
    ring_nf
  rw [hsplit]
  refine (norm_sub_le _ _).trans ?_
  have e1 : Real.exp (-2 * π * (((n : ℤ) : ℂ) * τ).im) = ρ ^ n := by
    rw [im_int_mul, hρ, ← Real.exp_nat_mul]; push_cast; ring_nf
  have e2 : Real.exp (-2 * π * (z + ((n : ℤ) : ℂ) * τ).im) = Real.exp (-2 * π * z.im) * ρ ^ n := by
    rw [Complex.add_im, im_int_mul, hρ, ← Real.exp_nat_mul, ← Real.exp_add]; push_cast; ring_nf
  rw [e2] at hb2
  rw [e1] at hb1
  calc _ ≤ 2 * π * (Real.exp (-2 * π * z.im) * ρ ^ n) / (1 - ρ) + 2 * π * ρ ^ n / (1 - ρ) :=
        add_le_add hb2 hb1
    _ = A * ρ ^ n := by rw [hA, hK]; field_simp; try ring_nf

lemma summable_crow (z : ℂ) : Summable (crow τ z) :=
  summable_int_iff_summable_nat_and_neg.mpr ⟨summable_crow_nat τ z, summable_crow_neg τ z⟩

lemma not_isLatticePt_half : ¬ IsLatticePt τ (1 / 2 : ℂ) := by
  rintro ⟨v, hv⟩
  have him := congr_arg Complex.im hv
  simp only [om, Complex.add_im, Complex.mul_im, Complex.intCast_re, Complex.intCast_im,
    UpperHalfPlane.coe_im, UpperHalfPlane.coe_re, add_zero] at him
  norm_num at him
  have hv0 : v 0 = 0 := by
    rcases him with h | h
    · exact_mod_cast h
    · exact absurd h τ.im_ne_zero
  have hre := congr_arg Complex.re hv
  simp only [om, hv0, zero_mul, zero_add] at hre
  norm_num at hre
  have h2 : (2 : ℝ) * (v 1 : ℤ) = 1 := by rw [← hre]; norm_num
  have h3 : (2 * v 1 : ℤ) = 1 := by exact_mod_cast h2
  omega

lemma summable_E2row : Summable (E2row τ) := by
  set z : ℂ := 1 / 2 with hzdef
  have hz : ¬ IsLatticePt τ z := not_isLatticePt_half τ
  have hz0 : z ≠ 0 := by rw [hzdef]; norm_num
  have h : Summable fun m => z * E2row τ m := by
    have := (summable_row τ z).sub (summable_crow τ z)
    apply this.congr
    intro m; rw [row_eq_crow_add τ hz]; ring
  have := h.mul_left z⁻¹
  simpa [hz0] using this

lemma hasSum_E2row : HasSum (E2row τ) (G2 τ) := by
  have h1 : HasSum (E2row τ) (∑' m, E2row τ m) (SummationFilter.symmetricIcc ℤ) :=
    (summable_E2row τ).hasSum.mono_left (SummationFilter.symmetricIcc ℤ).le_atTop
  have h2 : HasSum (e2Summand · τ) (G2 τ) (SummationFilter.symmetricIcc ℤ) := by
    rw [G2_eq_tsum_cexp]; exact hasSum_e2Summand_symmetricIcc τ
  have h3 : (E2row τ) = (e2Summand · τ) := funext (E2row_eq_e2Summand τ)
  rw [h3] at h1 ⊢
  rw [← h1.unique h2]
  exact (h3 ▸ summable_E2row τ).hasSum

theorem hasSum_weierstrassZeta_sub {z : ℂ} (hz : ¬ IsLatticePt τ z) :
    HasSum (fun m : ℕ => π * Complex.cot (π * (z + ((m : ℂ) + 1) * τ)) +
        π * Complex.cot (π * (z - ((m : ℂ) + 1) * τ)))
      (weierstrassZeta τ z - z * G2 τ - π * Complex.cot (π * z)) := by
  have hrow : ∑' m, row τ z m = ∑' m, crow τ z m + z * G2 τ := by
    rw [tsum_congr (row_eq_crow_add τ hz), (summable_crow τ z).tsum_add
      ((summable_E2row τ).mul_left z), tsum_mul_left, (hasSum_E2row τ).tsum_eq]
  have hZ : weierstrassZeta τ z - z * G2 τ = 1 / z + ∑' m, crow τ z m := by
    rw [weierstrassZeta_eq, tsum_zterm_eq_tsum_row, hrow]; ring
  have hC := summable_crow τ z
  have hnat : Summable fun n : ℕ => crow τ z n := hC.comp_injective Nat.cast_injective
  have hnat1 : Summable fun n : ℕ => crow τ z ((n + 1 : ℕ) : ℤ) :=
    hC.comp_injective (fun x y hxy => by simpa using hxy)
  have hneg : Summable fun n : ℕ => crow τ z (-(n + 1 : ℤ)) :=
    hC.comp_injective (fun x y hxy => by simpa using hxy)
  have htot : ∑' m, crow τ z m =
      crow τ z 0 + ∑' n : ℕ, (crow τ z ((n + 1 : ℕ) : ℤ) + crow τ z (-(n + 1 : ℤ))) := by
    rw [tsum_of_nat_of_neg_add_one hnat hneg, hnat.tsum_eq_zero_add, add_assoc,
      hnat1.tsum_add hneg]
    push_cast
    rfl
  have key : ∀ n : ℕ, crow τ z ((n + 1 : ℕ) : ℤ) + crow τ z (-(n + 1 : ℤ)) =
      π * Complex.cot (π * (z + ((n : ℂ) + 1) * τ)) +
        π * Complex.cot (π * (z - ((n : ℂ) + 1) * τ)) := by
    intro n
    have h1 : ((n + 1 : ℕ) : ℤ) ≠ 0 := by omega
    have h2 : (-(n + 1 : ℤ)) ≠ 0 := by omega
    rw [crow, if_neg h1, crow, if_neg h2]
    push_cast
    rw [show π * (-((n : ℂ) + 1) * τ) = -(π * (((n : ℂ) + 1) * τ)) by ring, cot_neg]
    ring_nf
  have h0 : crow τ z 0 = π * Complex.cot (π * z) - 1 / z := by simp [crow]
  have hs : Summable fun n : ℕ => π * Complex.cot (π * (z + ((n : ℂ) + 1) * τ)) +
      π * Complex.cot (π * (z - ((n : ℂ) + 1) * τ)) := (hnat1.add hneg).congr key
  convert hs.hasSum using 1
  rw [hZ, htot, h0, ← tsum_congr key]
  ring

end WZA

end

theorem solution (τ : UpperHalfPlane) (z : ℂ)
    (hz : ∀ v : Fin 2 → ℤ, z ≠ (v 0 : ℂ) * τ + v 1) :
    HasSum (fun m : ℕ => π * Complex.cot (π * (z + ((m : ℂ) + 1) * τ)) +
        π * Complex.cot (π * (z - ((m : ℂ) + 1) * τ)))
      (EisensteinSeries.weierstrassZeta τ z - z * EisensteinSeries.G2 τ -
        π * Complex.cot (π * z)) := by
  have hz' : ¬ WZA.IsLatticePt τ z := by
    rintro ⟨v, hv⟩
    exact hz v (by simpa [WZA.om] using hv)
  exact WZA.hasSum_weierstrassZeta_sub τ hz'
