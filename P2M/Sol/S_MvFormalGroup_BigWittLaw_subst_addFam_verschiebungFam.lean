module
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Divisibility.Finite
import Mathlib.Algebra.Homology.Additive
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.RegularExpressions
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.BitVec
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.PNat.Factors
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.IsPerfect
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Jordan
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basic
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
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Time.DateTime.Timestamp
import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_MvFormalGroup_CartierModule
public import Definitions.Def_MvFormalGroup_BigWittLaw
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
namespace P2MW.S_MvFormalGroup_BigWittLaw_subst_addFam_verschiebungFam

set_option autoImplicit false
set_option linter.unusedSectionVars false

noncomputable section

universe u

open MvPowerSeries MvFormalGroup

namespace VerBigSol

variable (R : Type u) [CommRing R] (n : ℕ)

def vFam (j : ℕ) : MvPowerSeries ℕ R := if n ∣ j + 1 then X ((j + 1) / n - 1) else 0

theorem constantCoeff_vFam (j : ℕ) : constantCoeff (vFam R n j) = 0 := by
  unfold vFam
  split_ifs
  · exact constantCoeff_X _
  · exact map_zero _

theorem coeff_vFam_ne_zero {j : ℕ} {e : ℕ →₀ ℕ} (h : coeff e (vFam R n j) ≠ 0) :
    n ∣ j + 1 ∧ e = Finsupp.single ((j + 1) / n - 1) 1 := by
  unfold vFam at h
  split_ifs at h with hd
  · rw [coeff_X] at h
    by_cases he : e = Finsupp.single ((j + 1) / n - 1) 1
    · exact ⟨hd, he⟩
    · rw [if_neg he] at h
      exact absurd rfl h
  · exact absurd (map_zero _) h

theorem hasSubst_vFam (hn : 0 < n) : HasSubst (vFam R n) := by
  refine ⟨fun j => by rw [constantCoeff_vFam]; exact IsNilpotent.zero, fun e => ?_⟩
  refine (Set.finite_le_nat (n * Finsupp.weight (fun i : ℕ => i + 1) e)).subset ?_
  intro j hj
  obtain ⟨⟨q, hq⟩, he⟩ := coeff_vFam_ne_zero R n hj
  show j ≤ n * Finsupp.weight (fun i : ℕ => i + 1) e
  have hq1 : 1 ≤ q := Nat.pos_of_ne_zero (by rintro rfl; simp at hq)
  rw [he, Finsupp.weight_single, hq, Nat.mul_div_cancel_left q hn, smul_eq_mul, one_mul]
  have : q - 1 + 1 = q := Nat.sub_add_cancel hq1
  rw [this, ← hq]
  omega

theorem pairFam_vFam (b : Fin 2) (j : ℕ) :
    WittLaw.pairFam (vFam R n) (b, j) =
      if n ∣ j + 1 then (X (b, (j + 1) / n - 1) : MvPowerSeries (Fin 2 × ℕ) R) else 0 := by
  rw [WittLaw.pairFam_apply, vFam]
  split_ifs with hd
  · rw [subst_X (WittLaw.hasSubst_blk b), WittLaw.blk_apply]
  · rw [← coe_substAlgHom (WittLaw.hasSubst_blk b), map_zero]

theorem sum_cross_eq (hn : 0 < n) (m k : ℕ) (hk : k + 1 = n * (m + 1)) :
    ∑ i ∈ Finset.range k,
        ((if n ∣ i + 1 then (X (0, (i + 1) / n - 1) : MvPowerSeries (Fin 2 × ℕ) R) else 0) *
          (if n ∣ k - 1 - i + 1 then (X (1, (k - 1 - i + 1) / n - 1) : MvPowerSeries (Fin 2 × ℕ) R)
            else 0)) =
      ∑ i ∈ Finset.range m, (X (0, i) : MvPowerSeries (Fin 2 × ℕ) R) * X (1, m - 1 - i) := by
  classical
  let φ : ℕ → ℕ := fun i => n * i + (n - 1)
  have hφ : ∀ i, φ i + 1 = n * (i + 1) := fun i => by
    show n * i + (n - 1) + 1 = n * (i + 1)
    rw [mul_add_one, add_assoc, Nat.sub_add_cancel hn]
  have hlt : ∀ a, a < m → φ a < k := fun a ha => by
    have h1 : n * (a + 1) < n * (m + 1) := Nat.mul_lt_mul_of_pos_left (by omega) hn
    have := hφ a
    omega
  have hinj : Set.InjOn φ ↑(Finset.range m) := fun a _ b _ h => by
    have h' : n * (a + 1) = n * (b + 1) := by rw [← hφ, ← hφ]; exact congrArg (· + 1) h
    have := Nat.eq_of_mul_eq_mul_left hn h'
    omega
  have himg : (Finset.range m).image φ ⊆ Finset.range k := by
    intro i hi
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hi
    exact Finset.mem_range.mpr (hlt a (Finset.mem_range.mp ha))
  rw [← Finset.sum_subset himg, Finset.sum_image hinj]
  · refine Finset.sum_congr rfl fun a ha => ?_
    have ha' := Finset.mem_range.mp ha
    have h1 : n ∣ φ a + 1 := ⟨a + 1, hφ a⟩
    have h1' : (φ a + 1) / n - 1 = a := by rw [hφ, Nat.mul_div_cancel_left _ hn, Nat.add_sub_cancel]
    have h2e : k - 1 - φ a + 1 = n * (m - a) := by
      obtain ⟨c, rfl⟩ : ∃ c, m = a + c := ⟨m - a, by omega⟩
      have e1 : k + 1 = n * (a + 1) + n * c := by rw [hk]; ring
      have e2 := hφ a
      have e3 := hlt a ha'
      rw [Nat.add_sub_cancel_left]
      omega
    have h2 : n ∣ k - 1 - φ a + 1 := ⟨m - a, h2e⟩
    have h2' : (k - 1 - φ a + 1) / n - 1 = m - 1 - a := by
      rw [h2e, Nat.mul_div_cancel_left _ hn]; omega
    rw [if_pos h1, if_pos h2, h1', h2']
  · intro i hi hni
    have hi' := Finset.mem_range.mp hi
    rw [if_neg, zero_mul]
    rintro ⟨q, hq⟩
    apply hni
    have hq1 : 1 ≤ q := Nat.pos_of_ne_zero (by rintro rfl; simp at hq)
    refine Finset.mem_image.mpr ⟨q - 1, Finset.mem_range.mpr ?_, ?_⟩
    · have h1 : n * q < n * (m + 1) := by rw [← hq, ← hk]; omega
      have := Nat.lt_of_mul_lt_mul_left h1
      omega
    · have := hφ (q - 1)
      rw [Nat.sub_add_cancel hq1, ← hq] at this
      omega

theorem sum_cross_eq_zero (k : ℕ) (hk : ¬ n ∣ k + 1) :
    ∑ i ∈ Finset.range k,
        ((if n ∣ i + 1 then (X (0, (i + 1) / n - 1) : MvPowerSeries (Fin 2 × ℕ) R) else 0) *
          (if n ∣ k - 1 - i + 1 then (X (1, (k - 1 - i + 1) / n - 1) : MvPowerSeries (Fin 2 × ℕ) R)
            else 0)) = 0 := by
  refine Finset.sum_eq_zero fun i hi => ?_
  have hi' := Finset.mem_range.mp hi
  split_ifs with h1 h2
  · exfalso
    apply hk
    have : k + 1 = (i + 1) + (k - 1 - i + 1) := by omega
    rw [this]
    exact dvd_add h1 h2
  all_goals simp

theorem subst_addFam_vFam (hn : 0 < n) (k : ℕ) :
    subst (BigWittLaw.addFam R) (vFam R n k) =
      subst (WittLaw.pairFam (vFam R n)) (BigWittLaw.addFam R k) := by
  have hP := WittLaw.hasSubst_pairFam (hasSubst_vFam R n hn) (constantCoeff_vFam R n)
  rw [BigWittLaw.subst_addFam hP k]
  simp only [pairFam_vFam]
  by_cases hk : n ∣ k + 1
  · obtain ⟨q, hq⟩ := hk
    have hq1 : 1 ≤ q := Nat.pos_of_ne_zero (by rintro rfl; simp at hq)
    obtain ⟨m, rfl⟩ : ∃ m, q = m + 1 := ⟨q - 1, by omega⟩
    have hd : n ∣ k + 1 := ⟨m + 1, hq⟩
    have hdiv : (k + 1) / n - 1 = m := by rw [hq, Nat.mul_div_cancel_left _ hn, Nat.add_sub_cancel]
    rw [vFam, if_pos hd, hdiv, subst_X (BigWittLaw.hasSubst_addFam R), BigWittLaw.addFam_eq]
    simp only [if_pos hd]
    rw [sum_cross_eq R n hn m k hq]
  · rw [vFam, if_neg hk, ← coe_substAlgHom (BigWittLaw.hasSubst_addFam R), map_zero]
    simp only [if_neg hk]
    rw [sum_cross_eq_zero R n k hk, zero_add, add_zero]

end VerBigSol

theorem solution
    (R : Type u) [CommRing R] (n : ℕ) (hn : 0 < n) (k : ℕ) :
    MvPowerSeries.subst (MvFormalGroup.BigWittLaw.addFam R)
        ((if n ∣ k + 1 then MvPowerSeries.X ((k + 1) / n - 1) else 0) : MvPowerSeries ℕ R) =
      MvPowerSeries.subst
        (MvFormalGroup.WittLaw.pairFam fun j =>
          ((if n ∣ j + 1 then MvPowerSeries.X ((j + 1) / n - 1) else 0) : MvPowerSeries ℕ R))
        (MvFormalGroup.BigWittLaw.addFam R k) :=
  VerBigSol.subst_addFam_vFam R n hn k

end
