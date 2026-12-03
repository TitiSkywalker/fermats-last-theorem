import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.Ring.WithZero
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.PontryaginDuality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Category.Compactum
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.AddChar
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.FiniteAbelian.Basic
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.Haar.DistribChar
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_LanglandsTunnell_TateLocalConstantsAt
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
namespace P2MW.S_LanglandsTunnell_TateLocal_exists_finset_forall_exists_eq_sum_of_forall_mem_higherUnitsAt

set_option autoImplicit false

open NumberField IsDedekindDomain

namespace KcUniformFourier

noncomputable section

open LanglandsTunnell.TateLocal

variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

local notation "F" => (IsDedekindDomain.HeightOneSpectrum.adicCompletion K v)

theorem val_units_ne_zero (u : (v.adicCompletion K)ˣ) :
    Valued.v (u : v.adicCompletion K) ≠ 0 :=
  (Valuation.ne_zero_iff _).mpr u.ne_zero

def higherUnitsSubgroup (b : ℕ) : Subgroup (v.adicCompletion K)ˣ where
  carrier := higherUnitsAt K v b
  one_mem' := one_mem_higherUnitsAt K v b
  mul_mem' := by
    intro x y hx hy
    rcases hx with ⟨hx1, hx2⟩
    rcases hy with ⟨hy1, hy2⟩
    refine ⟨by simp [Units.val_mul, map_mul, hx1, hy1], ?_⟩
    rcases Nat.eq_zero_or_pos b with hb | hb
    · exact Or.inl hb
    · right
      have hx2' : Valued.v ((x : v.adicCompletion K) - 1) ≤ WithZero.exp (-(b : ℤ)) := by
        rcases hx2 with h | h
        · omega
        · exact h
      have hy2' : Valued.v ((y : v.adicCompletion K) - 1) ≤ WithZero.exp (-(b : ℤ)) := by
        rcases hy2 with h | h
        · omega
        · exact h
      have hsplit : ((x * y : (v.adicCompletion K)ˣ) : v.adicCompletion K) - 1 =
          (x : v.adicCompletion K) * ((y : v.adicCompletion K) - 1) + ((x : v.adicCompletion K) - 1) := by
        push_cast; ring
      rw [hsplit]
      refine (Valuation.map_add _ _ _).trans (max_le ?_ hx2')
      rw [map_mul, hx1, one_mul]
      exact hy2'
  inv_mem' := by
    intro x hx
    rcases hx with ⟨hx1, hx2⟩
    have hinv : Valued.v ((x⁻¹ : (v.adicCompletion K)ˣ) : v.adicCompletion K) = 1 := by
      rw [Units.val_inv_eq_inv_val, map_inv₀, hx1, inv_one]
    refine ⟨hinv, ?_⟩
    rcases Nat.eq_zero_or_pos b with hb | hb
    · exact Or.inl hb
    · right
      have hx2' : Valued.v ((x : v.adicCompletion K) - 1) ≤ WithZero.exp (-(b : ℤ)) := by
        rcases hx2 with h | h
        · omega
        · exact h
      have hsplit : ((x⁻¹ : (v.adicCompletion K)ˣ) : v.adicCompletion K) - 1 =
          -(((x⁻¹ : (v.adicCompletion K)ˣ) : v.adicCompletion K) * ((x : v.adicCompletion K) - 1)) := by
        rw [mul_sub, mul_one, ← Units.val_mul, inv_mul_cancel, Units.val_one]
        ring
      rw [hsplit, Valuation.map_neg, map_mul, hinv, one_mul]
      exact hx2'

theorem mem_higherUnitsSubgroup_iff (b : ℕ) (u : (v.adicCompletion K)ˣ) :
    u ∈ higherUnitsSubgroup K v b ↔ u ∈ higherUnitsAt K v b := Iff.rfl

theorem mem_higherUnitsAt_of_le (b : ℕ) (u : (v.adicCompletion K)ˣ)
    (h1 : Valued.v (u : v.adicCompletion K) = 1)
    (h2 : Valued.v ((u : v.adicCompletion K) - 1) ≤ WithZero.exp (-(b : ℤ))) :
    u ∈ higherUnitsAt K v b :=
  ⟨h1, Or.inr h2⟩

theorem exists_uniformizer :
    ∃ ϖ : v.adicCompletion K, Valued.v ϖ = WithZero.exp (-1 : ℤ) := by
  obtain ⟨π, hπ⟩ := v.valuation_exists_uniformizer K
  refine ⟨((WithVal.equiv (v.valuation K)).symm π : v.adicCompletion K), ?_⟩
  rw [IsDedekindDomain.HeightOneSpectrum.valuedAdicCompletion_eq_valuation']
  exact hπ

section WithUniformizer

variable {K v}
variable (ϖu : (v.adicCompletion K)ˣ) (hϖ : Valued.v (ϖu : v.adicCompletion K) = WithZero.exp (-1 : ℤ))

def retract : (v.adicCompletion K)ˣ →* (v.adicCompletion K)ˣ where
  toFun x := x * ϖu ^ (WithZero.log (Valued.v (x : v.adicCompletion K)))
  map_one' := by simp
  map_mul' x y := by
    have hx := val_units_ne_zero K v x
    have hy := val_units_ne_zero K v y
    rw [Units.val_mul, map_mul, WithZero.log_mul hx hy, zpow_add]
    simp only [mul_mul_mul_comm]

theorem retract_apply (x : (v.adicCompletion K)ˣ) :
    retract ϖu x = x * ϖu ^ (WithZero.log (Valued.v (x : v.adicCompletion K))) := rfl

include hϖ in
theorem val_retract (x : (v.adicCompletion K)ˣ) :
    Valued.v ((retract ϖu x : (v.adicCompletion K)ˣ) : v.adicCompletion K) = 1 := by
  have hx := val_units_ne_zero K v x
  rw [retract_apply]
  set n : ℤ := WithZero.log (Valued.v (x : v.adicCompletion K)) with hn
  have hvx : Valued.v (x : v.adicCompletion K) = WithZero.exp n := by
    rw [hn, WithZero.exp_log hx]
  rw [Units.val_mul, map_mul, Units.val_zpow_eq_zpow_val, map_zpow₀, hϖ, ← WithZero.exp_zsmul,
    smul_neg, zsmul_eq_mul, mul_one, Int.cast_id, hvx, ← WithZero.exp_add, add_neg_cancel, WithZero.exp_zero]

theorem retract_of_val_eq_one (u : (v.adicCompletion K)ˣ) (hu : Valued.v (u : v.adicCompletion K) = 1) :
    retract ϖu u = u := by
  rw [retract_apply, hu, WithZero.log_one, zpow_zero, mul_one]

include hϖ in
theorem retract_uniformizer : retract ϖu ϖu = 1 := by
  rw [retract_apply, hϖ, WithZero.log_exp]
  simp

def bigSubgroup (b : ℕ) : Subgroup (v.adicCompletion K)ˣ :=
  higherUnitsSubgroup K v b ⊔ Subgroup.zpowers ϖu

theorem mem_bigSubgroup_of_mem_higherUnitsAt (b : ℕ) {h : (v.adicCompletion K)ˣ}
    (hh : h ∈ higherUnitsAt K v b) : h ∈ bigSubgroup ϖu b :=
  Subgroup.mem_sup_left ((mem_higherUnitsSubgroup_iff K v b h).mpr hh)

theorem uniformizer_mem_bigSubgroup (b : ℕ) : ϖu ∈ bigSubgroup ϖu b :=
  Subgroup.mem_sup_right (Subgroup.mem_zpowers ϖu)

theorem val_eq_one_iff_norm_eq_one (x : v.adicCompletion K) :
    Valued.v x = 1 ↔ ‖x‖ = 1 := by
  constructor
  · intro h
    apply le_antisymm
    · exact Valued.toNormedField.norm_le_one_iff.mpr h.le
    · exact Valued.toNormedField.one_le_norm_iff.mpr h.ge
  · intro h
    apply le_antisymm
    · exact Valued.toNormedField.norm_le_one_iff.mp h.le
    · exact Valued.toNormedField.one_le_norm_iff.mp h.ge

include hϖ in
theorem finite_quotient_bigSubgroup (b : ℕ) :
    Finite ((v.adicCompletion K)ˣ ⧸ bigSubgroup ϖu b) := by

  have hS : IsCompact (Metric.sphere (0 : v.adicCompletion K) 1) := isCompact_sphere _ _

  have hϖ0 : (ϖu : v.adicCompletion K) ≠ 0 := ϖu.ne_zero
  set r : ℝ := ‖(ϖu : v.adicCompletion K) ^ b‖ with hr
  have hrpos : 0 < r := by rw [hr]; exact norm_pos_iff.mpr (pow_ne_zero _ hϖ0)
  obtain ⟨t, htS, htfin, hcover⟩ := hS.finite_cover_balls hrpos

  have htne : ∀ x ∈ t, x ≠ 0 := by
    intro x hx h0
    have := htS hx
    rw [mem_sphere_zero_iff_norm, h0, norm_zero] at this
    exact zero_ne_one this

  let f : t → (v.adicCompletion K)ˣ ⧸ bigSubgroup ϖu b := fun x =>
    QuotientGroup.mk (Units.mk0 (x : v.adicCompletion K) (htne x x.2))
  haveI : Finite t := htfin.to_subtype
  refine Finite.of_surjective f ?_
  intro q
  induction q using QuotientGroup.induction_on with
  | H x =>

    set u := retract ϖu x with hu
    have hu1 : Valued.v (u : v.adicCompletion K) = 1 := val_retract ϖu hϖ x
    have huS : (u : v.adicCompletion K) ∈ Metric.sphere (0 : v.adicCompletion K) 1 := by
      rw [mem_sphere_zero_iff_norm]
      exact (val_eq_one_iff_norm_eq_one (u : v.adicCompletion K)).mp hu1
    obtain ⟨y, hy, hyball⟩ : ∃ y ∈ t, (u : v.adicCompletion K) ∈ Metric.ball y r := by
      have := hcover huS
      simpa only [Set.mem_iUnion, exists_prop] using this
    refine ⟨⟨y, hy⟩, ?_⟩

    have hy0 : y ≠ 0 := htne y hy
    have hy1 : Valued.v y = 1 := by
      have := htS hy
      rw [mem_sphere_zero_iff_norm] at this
      exact (val_eq_one_iff_norm_eq_one y).mpr this

    have hxu : (QuotientGroup.mk x : (v.adicCompletion K)ˣ ⧸ bigSubgroup ϖu b) = QuotientGroup.mk u := by
      rw [QuotientGroup.eq, hu, retract_apply, ← mul_assoc, inv_mul_cancel, one_mul]
      exact Subgroup.zpow_mem _ (uniformizer_mem_bigSubgroup ϖu b) _
    change (QuotientGroup.mk (Units.mk0 y hy0) : (v.adicCompletion K)ˣ ⧸ bigSubgroup ϖu b) = QuotientGroup.mk x
    rw [hxu, QuotientGroup.eq]
    apply mem_bigSubgroup_of_mem_higherUnitsAt
    apply mem_higherUnitsAt_of_le
    · rw [Units.val_mul, map_mul, Units.val_inv_eq_inv_val, map_inv₀, Units.val_mk0, hy1, inv_one, one_mul, hu1]
    ·
      have hsplit : (((Units.mk0 y hy0)⁻¹ * u : (v.adicCompletion K)ˣ) : v.adicCompletion K) - 1 =
          y⁻¹ * ((u : v.adicCompletion K) - y) := by
        rw [Units.val_mul, Units.val_inv_eq_inv_val, Units.val_mk0, mul_sub, inv_mul_cancel₀ hy0]
      rw [hsplit, map_mul, map_inv₀, hy1, inv_one, one_mul]
      have hlt : ‖(u : v.adicCompletion K) - y‖ < ‖(ϖu : v.adicCompletion K) ^ b‖ := by
        rw [← dist_eq_norm]; exact hyball
      have hlt' := Valued.toNormedField.norm_lt_iff.mp hlt
      rw [map_pow, hϖ, ← WithZero.exp_nsmul, nsmul_eq_mul, mul_neg, mul_one] at hlt'
      exact hlt'.le

theorem exists_hasConductorExponentAt_le (b : ℕ) (η : (v.adicCompletion K)ˣ →* ℂˣ)
    (hη : ∀ h ∈ higherUnitsAt K v b, η h = 1) :
    ∃ m ≤ b, HasConductorExponentAt K v η m := by
  classical
  have hex : ∃ m, ∀ h ∈ higherUnitsAt K v m, η h = 1 := ⟨b, hη⟩
  refine ⟨Nat.find hex, Nat.find_min' hex hη, Nat.find_spec hex, ?_⟩
  intro m hm
  have := Nat.find_min hex hm
  push Not at this
  exact this

end WithUniformizer

section Abstract

variable {G : Type*} [CommGroup G]

def charHom {Q : Type*} [CommGroup Q] (θ : AddChar (Additive Q) ℂ) : Q →* ℂ where
  toFun q := θ (Additive.ofMul q)
  map_one' := θ.map_zero_eq_one
  map_mul' a c := θ.map_add_eq_mul (Additive.ofMul a) (Additive.ofMul c)

def pullChar (P : Subgroup G) (θ : AddChar (Additive (G ⧸ P)) ℂ) : G →* ℂˣ :=
  (charHom θ).toHomUnits.comp (QuotientGroup.mk' P)

theorem pullChar_apply (P : Subgroup G) (θ : AddChar (Additive (G ⧸ P)) ℂ) (x : G) :
    ((pullChar P θ x : ℂˣ) : ℂ) = θ (Additive.ofMul (QuotientGroup.mk x : G ⧸ P)) :=
  rfl

theorem pullChar_eq_one_of_mem (P : Subgroup G) (θ : AddChar (Additive (G ⧸ P)) ℂ)
    {h : G} (hh : h ∈ P) : pullChar P θ h = 1 := by
  apply Units.ext
  rw [pullChar_apply, Units.val_one]
  have : (QuotientGroup.mk h : G ⧸ P) = 1 := (QuotientGroup.eq_one_iff h).mpr hh
  rw [this, ofMul_one, AddChar.map_zero_eq_one]

theorem norm_pullChar (P : Subgroup G) [Finite (G ⧸ P)] (θ : AddChar (Additive (G ⧸ P)) ℂ) (x : G) :
    ‖((pullChar P θ x : ℂˣ) : ℂ)‖ = 1 := by
  rw [pullChar_apply]
  exact AddChar.norm_apply θ _

theorem pullChar_injective (P : Subgroup G) : Function.Injective (pullChar P) := by
  intro θ₁ θ₂ h12
  apply AddChar.ext
  intro a
  obtain ⟨x, hx⟩ : ∃ x : G, (QuotientGroup.mk x : G ⧸ P) = Additive.toMul a :=
    QuotientGroup.mk_surjective (Additive.toMul a)
  have := congr_arg (fun η : G →* ℂˣ => ((η x : ℂˣ) : ℂ)) h12
  simp only [pullChar_apply, hx, ofMul_toMul] at this
  exact this

theorem abstract_uniform_expansion (P : Subgroup G) (hP : Finite (G ⧸ P)) :
    ∃ S : Finset (G →* ℂˣ),
      (∀ η ∈ S, ∀ p ∈ P, η p = 1) ∧
      (∀ η ∈ S, ∀ x : G, ‖((η x : ℂˣ) : ℂ)‖ = 1) ∧
      ∀ f : G → ℂ, (∀ x p : G, p ∈ P → f (x * p) = f x) →
        ∃ c : (G →* ℂˣ) → ℂ, ∀ x : G, f x = ∑ η ∈ S, c η * ((η x : ℂˣ) : ℂ) := by
  classical
  haveI := hP
  set B := AddChar.complexBasis (Additive (G ⧸ P)) with hB
  refine ⟨Finset.univ.image (pullChar P), ?_, ?_, ?_⟩
  · intro η hη
    rw [Finset.mem_image] at hη
    obtain ⟨θ, -, rfl⟩ := hη
    exact fun p hp => pullChar_eq_one_of_mem P θ hp
  · intro η hη x
    rw [Finset.mem_image] at hη
    obtain ⟨θ, -, rfl⟩ := hη
    exact norm_pullChar P θ x
  · intro f hf

    have hfbar_mk : ∀ x : G, f ((QuotientGroup.mk x : G ⧸ P).out) = f x := by
      intro x
      obtain ⟨p, hp⟩ := QuotientGroup.mk_out_eq_mul P x
      rw [hp]
      exact hf x p p.2

    set fa : Additive (G ⧸ P) → ℂ := fun a => f (Additive.toMul a).out with hfa
    have hexp : ∀ q : G ⧸ P,
        f q.out = ∑ θ : AddChar (Additive (G ⧸ P)) ℂ, B.repr fa θ * θ (Additive.ofMul q) := by
      intro q
      have h := congr_fun (B.sum_repr fa) (Additive.ofMul q)
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, hB, AddChar.complexBasis_apply] at h
      rw [hB]
      exact h.symm
    refine ⟨fun η => if h : ∃ θ, pullChar P θ = η then B.repr fa h.choose else 0, ?_⟩
    intro x
    rw [Finset.sum_image (fun θ₁ _ θ₂ _ h => pullChar_injective P h), ← hfbar_mk x, hexp]
    refine Finset.sum_congr rfl fun θ _ => ?_
    have hex : ∃ θ', pullChar P θ' = pullChar P θ := ⟨θ, rfl⟩
    simp only [dif_pos hex]
    rw [pullChar_injective P hex.choose_spec, pullChar_apply]

end Abstract

section Final

variable {K v}
variable (ϖu : (v.adicCompletion K)ˣ) (hϖ : Valued.v (ϖu : v.adicCompletion K) = WithZero.exp (-1 : ℤ))

include hϖ in
theorem uniform_expansion (b : ℕ) :
    ∃ S : Finset ((v.adicCompletion K)ˣ →* ℂˣ),
      (∀ η ∈ S, ∃ m ≤ b, HasConductorExponentAt K v η m) ∧
      (∀ η ∈ S, ∀ x : (v.adicCompletion K)ˣ, ‖((η x : ℂˣ) : ℂ)‖ = 1) ∧
      ∀ g : (v.adicCompletion K)ˣ → ℂ,
        (∀ u : (v.adicCompletion K)ˣ, Valued.v (u : v.adicCompletion K) = 1 →
          ∀ h ∈ higherUnitsAt K v b, g (u * h) = g u) →
        ∃ c : ((v.adicCompletion K)ˣ →* ℂˣ) → ℂ,
          ∀ u : (v.adicCompletion K)ˣ, Valued.v (u : v.adicCompletion K) = 1 →
            g u = ∑ η ∈ S, c η * ((η u : ℂˣ) : ℂ) := by
  obtain ⟨S, hS1, hS2, hS3⟩ := abstract_uniform_expansion (bigSubgroup ϖu b)
    (finite_quotient_bigSubgroup ϖu hϖ b)
  refine ⟨S, ?_, hS2, ?_⟩
  · intro η hη
    exact exists_hasConductorExponentAt_le b η
      (fun h hh => hS1 η hη h (mem_bigSubgroup_of_mem_higherUnitsAt ϖu b hh))
  · intro g hg

    have hg'inv : ∀ (x p : (v.adicCompletion K)ˣ), p ∈ bigSubgroup ϖu b →
        g (retract ϖu (x * p)) = g (retract ϖu x) := by
      intro x p hp
      rw [bigSubgroup, Subgroup.mem_sup] at hp
      obtain ⟨h, hh, z, hz, rfl⟩ := hp
      rw [Subgroup.mem_zpowers_iff] at hz
      obtain ⟨n, rfl⟩ := hz
      have hh' : h ∈ higherUnitsAt K v b := (mem_higherUnitsSubgroup_iff K v b h).mp hh
      rw [map_mul, map_mul, map_zpow, retract_uniformizer ϖu hϖ, one_zpow, mul_one,
        retract_of_val_eq_one ϖu h hh'.1]
      exact hg _ (val_retract ϖu hϖ x) h hh'
    obtain ⟨c, hc⟩ := hS3 (fun x => g (retract ϖu x)) hg'inv
    refine ⟨c, fun u hu => ?_⟩
    have := hc u
    rwa [retract_of_val_eq_one ϖu u hu] at this

end Final

end

end KcUniformFourier

open LanglandsTunnell.TateLocal in
theorem solution
    (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K)) (b : ℕ) :
    ∃ S : Finset ((v.adicCompletion K)ˣ →* ℂˣ),
      (∀ η ∈ S, ∃ m ≤ b, LanglandsTunnell.TateLocal.HasConductorExponentAt K v η m) ∧
      (∀ η ∈ S, ∀ x : (v.adicCompletion K)ˣ, ‖((η x : ℂˣ) : ℂ)‖ = 1) ∧
      ∀ g : (v.adicCompletion K)ˣ → ℂ,
        (∀ u : (v.adicCompletion K)ˣ, Valued.v (u : v.adicCompletion K) = 1 →
          ∀ h ∈ LanglandsTunnell.TateLocal.higherUnitsAt K v b, g (u * h) = g u) →
        ∃ c : ((v.adicCompletion K)ˣ →* ℂˣ) → ℂ,
          ∀ u : (v.adicCompletion K)ˣ, Valued.v (u : v.adicCompletion K) = 1 →
            g u = ∑ η ∈ S, c η * ((η u : ℂˣ) : ℂ) := by
  obtain ⟨ϖ, hϖ⟩ := KcUniformFourier.exists_uniformizer K v
  have hϖ0 : ϖ ≠ 0 := by
    intro h; rw [h, map_zero] at hϖ; exact WithZero.exp_ne_zero hϖ.symm
  exact KcUniformFourier.uniform_expansion (Units.mk0 ϖ hϖ0) (by simpa using hϖ) b
