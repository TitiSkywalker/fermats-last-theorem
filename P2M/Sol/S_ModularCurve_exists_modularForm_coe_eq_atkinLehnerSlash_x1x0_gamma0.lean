import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.CharP.MixedCharZero
import Mathlib.Algebra.GroupWithZero.Action.ConjAct
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Archimedean.Real.Hom
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Seq.Defs
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Archimedean.Hom
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.FDeriv.Star
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Manifold
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.BoundedAtCusp
import Mathlib.NumberTheory.ModularForms.SlashInvariantForms
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularForm_HeckeOperator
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
namespace P2MW.S_ModularCurve_exists_modularForm_coe_eq_atkinLehnerSlash_x1x0_gamma0

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

open scoped MatrixGroups ModularForm
open ConjAct Pointwise

namespace ALFORMFloor

abbrev ΓF (M p : ℕ) : Subgroup (GL (Fin 2) ℝ) :=
  ((CongruenceSubgroup.Gamma1 M ⊓ CongruenceSubgroup.Gamma0 p : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ))

variable {p : ℕ} [Fact p.Prime] {M : ℕ} [NeZero M]

theorem intCast_zmod_eq_one_iff (N : ℕ) (x : ℤ) : ((x : ZMod N) = 1) ↔ (N : ℤ) ∣ x - 1 := by
  rw [← ZMod.intCast_zmod_eq_zero_iff_dvd, Int.cast_sub, Int.cast_one, sub_eq_zero]

theorem exists_conj (hpM : ¬ p ∣ M) (γ : SL(2, ℤ)) (hγ : γ ∈ CongruenceSubgroup.Gamma0 M) (hγp : (p : ℤ) ∣ γ 1 1)
    (δ : SL(2, ℤ)) (hδ : δ ∈ CongruenceSubgroup.Gamma1 M ⊓ CongruenceSubgroup.Gamma0 p) :
    ∃ δ' : SL(2, ℤ), δ' ∈ CongruenceSubgroup.Gamma1 M ⊓ CongruenceSubgroup.Gamma0 p ∧
      ((γ : GL (Fin 2) ℝ) * ModularForm.heckeDiagMatrix p) * (δ : GL (Fin 2) ℝ)
        = (δ' : GL (Fin 2) ℝ) * ((γ : GL (Fin 2) ℝ) * ModularForm.heckeDiagMatrix p) := by
  have hp0 : p ≠ 0 := (Fact.out : p.Prime).ne_zero
  have hcop : IsCoprime (M : ℤ) (p : ℤ) :=
    (Nat.isCoprime_iff_coprime.mpr ((Nat.Prime.coprime_iff_not_dvd Fact.out).mpr hpM)).symm

  set a := γ 0 0 with ha; set b := γ 0 1 with hb; set c := γ 1 0 with hc; set d := γ 1 1 with hd
  set α := δ 0 0 with hα0; set β := δ 0 1 with hβ0; set κ := δ 1 0 with hκ0; set l := δ 1 1 with hl0
  obtain ⟨d', hd'⟩ := hγp
  have hcM : (M : ℤ) ∣ c := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp (CongruenceSubgroup.Gamma0_mem.mp hγ)
  obtain ⟨c', hc'⟩ := hcM
  obtain ⟨hδ1, hδ0⟩ := Subgroup.mem_inf.mp hδ
  obtain ⟨hα, hl, hκM⟩ := (CongruenceSubgroup.Gamma1_mem _ _).mp hδ1
  rw [intCast_zmod_eq_one_iff] at hα hl
  rw [ZMod.intCast_zmod_eq_zero_iff_dvd] at hκM
  have hκp : (p : ℤ) ∣ κ := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp (CongruenceSubgroup.Gamma0_mem.mp hδ0)
  obtain ⟨tα, htα⟩ := hα
  obtain ⟨tl, htl⟩ := hl
  obtain ⟨κ', hκ'⟩ := hcop.mul_dvd hκM hκp
  change α - 1 = M * tα at htα
  change l - 1 = M * tl at htl
  change κ = M * p * κ' at hκ'
  have hdet : a * d - b * c = 1 := by
    have h := γ.det_coe; rw [Matrix.det_fin_two] at h; exact h
  have hδdet : α * l - β * κ = 1 := by
    have h := δ.det_coe; rw [Matrix.det_fin_two] at h; exact h
  have hu : a * (p * d') - b * (M * c') = 1 := by rw [← hd', ← hc']; exact hdet
  have hδ' : α * l - β * (M * p * κ') = 1 := by rw [← hκ']; exact hδdet

  let e00 : ℤ := p * d' * (a * α + b * (M * κ')) - a * p * (M * c') * β - b * (M * c') * l
  let e01 : ℤ := -a * b * α - b * b * (M * κ') + a * a * p * β + a * b * l
  let e10 : ℤ := p * (d' * ((M * c') * α + d' * (M * p * κ')) - (M * c') * (M * c') * β - (M * c') * d' * l)
  let e11 : ℤ := -b * (M * c') * α - b * d' * (M * p * κ') + a * (M * c') * p * β + a * (p * d') * l
  have hdet' : e00 * e11 - e01 * e10 = 1 := by
    simp only [e00, e01, e10, e11]
    linear_combination (a * (p * d') - b * (M * c')) ^ 2 * hδ' + ((a * (p * d') - b * (M * c')) + 1) * hu
  refine ⟨⟨!![e00, e01; e10, e11], by rw [Matrix.det_fin_two_of]; exact hdet'⟩, ?_, ?_⟩
  ·
    refine Subgroup.mem_inf.mpr ⟨?_, ?_⟩
    · rw [CongruenceSubgroup.Gamma1_mem]
      simp only [Matrix.SpecialLinearGroup.coe_mk, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_fin_one, Matrix.empty_val']
      refine ⟨?_, ?_, ?_⟩
      · rw [intCast_zmod_eq_one_iff]; push_cast
        exact ⟨tα + b * c' * α + p * d' * b * κ' - a * p * c' * β - b * c' * l, by
          simp only [e00]; linear_combination α * hu + htα⟩
      · rw [intCast_zmod_eq_one_iff]; push_cast
        exact ⟨tl - b * c' * α - b * d' * p * κ' + a * c' * p * β + b * c' * l, by
          simp only [e11]; linear_combination l * hu + htl⟩
      · rw [ZMod.intCast_zmod_eq_zero_iff_dvd]; push_cast
        exact ⟨p * (d' * c' * α + d' * d' * p * κ' - M * c' * c' * β - c' * d' * l), by simp only [e10]; ring⟩
    · rw [CongruenceSubgroup.Gamma0_mem]
      simp only [Matrix.SpecialLinearGroup.coe_mk, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_fin_one, Matrix.empty_val']
      rw [ZMod.intCast_zmod_eq_zero_iff_dvd]; push_cast
      exact ⟨d' * (M * c') * α + d' * d' * (M * p * κ') - (M * c') * (M * c') * β - (M * c') * d' * l, by
        simp only [e10]; ring⟩
  ·
    have haR : (((γ : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) 0 0) = (a : ℝ) := by simp [ha]
    have hbR : (((γ : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) 0 1) = (b : ℝ) := by simp [hb]
    have hcR : (((γ : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) 1 0) = (M : ℝ) * c' := by
      rw [show ((M : ℝ) * c' : ℝ) = ((M * c' : ℤ) : ℝ) by push_cast; ring, ← hc']; simp [hc]
    have hdR : (((γ : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) 1 1) = (p : ℝ) * d' := by
      rw [show ((p : ℝ) * d' : ℝ) = ((p * d' : ℤ) : ℝ) by push_cast; ring, ← hd']; simp [hd]
    have hαR : (((δ : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) 0 0) = (α : ℝ) := by simp [hα0]
    have hβR : (((δ : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) 0 1) = (β : ℝ) := by simp [hβ0]
    have hκR : (((δ : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) 1 0) = (M : ℝ) * p * κ' := by
      rw [show ((M : ℝ) * p * κ' : ℝ) = ((M * p * κ' : ℤ) : ℝ) by push_cast; ring, ← hκ']; simp [hκ0]
    have hlR : (((δ : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) 1 1) = (l : ℝ) := by simp [hl0]
    have huR : (a : ℝ) * (p * d') - b * (M * c') = 1 := by exact_mod_cast hu
    set δ' : SL(2, ℤ) := ⟨!![e00, e01; e10, e11], by rw [Matrix.det_fin_two_of]; exact hdet'⟩ with hδ'def
    have h00 : (((δ' : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) 0 0) = (e00 : ℝ) := by simp [δ']
    have h01 : (((δ' : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) 0 1) = (e01 : ℝ) := by simp [δ']
    have h10 : (((δ' : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) 1 0) = (e10 : ℝ) := by simp [δ']
    have h11 : (((δ' : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) 1 1) = (e11 : ℝ) := by simp [δ']
    have D00 : (((ModularForm.heckeDiagMatrix p : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) 0 0) = (p : ℝ) := by
      simp [ModularForm.val_heckeDiagMatrix hp0]
    have D01 : (((ModularForm.heckeDiagMatrix p : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) 0 1) = 0 := by
      simp [ModularForm.val_heckeDiagMatrix hp0]
    have D10 : (((ModularForm.heckeDiagMatrix p : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) 1 0) = 0 := by
      simp [ModularForm.val_heckeDiagMatrix hp0]
    have D11 : (((ModularForm.heckeDiagMatrix p : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) 1 1) = 1 := by
      simp [ModularForm.val_heckeDiagMatrix hp0]
    apply Units.ext
    ext i j
    simp only [Units.val_mul]
    fin_cases i <;> fin_cases j <;>
      simp only [Matrix.mul_apply, Fin.sum_univ_two, Fin.isValue, Fin.zero_eta, Fin.mk_one, haR, hbR, hcR, hdR, hαR, hβR,
        hκR, hlR, h00, h01, h10, h11, D00, D01, D10, D11, e00, e01, e10, e11] <;> push_cast
    · linear_combination (-((a : ℝ) * p * α + b * (M * p * κ'))) * huR
    · linear_combination (-((a : ℝ) * p * β + b * l)) * huR
    · linear_combination (-((M : ℝ) * c' * p * α + p * d' * (M * p * κ'))) * huR
    · linear_combination (-((M : ℝ) * c' * p * β + p * d' * l)) * huR

theorem exists_opposite (γ : SL(2, ℤ)) (hγ : γ ∈ CongruenceSubgroup.Gamma0 M) (hγp : (p : ℤ) ∣ γ 1 1) :
    ∃ γ' : SL(2, ℤ), γ' ∈ CongruenceSubgroup.Gamma0 M ∧ (p : ℤ) ∣ γ' 1 1 ∧
      ((γ : GL (Fin 2) ℝ) * ModularForm.heckeDiagMatrix p) * ((γ' : GL (Fin 2) ℝ) * ModularForm.heckeDiagMatrix p)
        = Matrix.GeneralLinearGroup.scalar (Fin 2) (Units.mk0 (p : ℝ) (Nat.cast_ne_zero.mpr (Fact.out : p.Prime).ne_zero)) := by
  have hp0 : p ≠ 0 := (Fact.out : p.Prime).ne_zero
  obtain ⟨d', hd'⟩ := hγp
  have hdet : γ 0 0 * γ 1 1 - γ 0 1 * γ 1 0 = 1 := by
    have h := γ.det_coe; rw [Matrix.det_fin_two] at h; exact h
  have hu : γ 0 0 * (p * d') - γ 0 1 * γ 1 0 = 1 := by rw [← hd']; exact hdet
  refine ⟨⟨!![d', -γ 0 1; -γ 1 0, γ 0 0 * p], by rw [Matrix.det_fin_two_of]; linear_combination hu⟩, ?_, ?_, ?_⟩
  · rw [CongruenceSubgroup.Gamma0_mem]
    have := CongruenceSubgroup.Gamma0_mem.mp hγ
    simp [this]
  · simp
  · apply Units.ext
    ext i j
    rw [Matrix.GeneralLinearGroup.scalar, Units.coe_map]
    have hdR : (((γ : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) 1 1) = (p : ℝ) * d' := by
      rw [show ((p : ℝ) * d' : ℝ) = ((p * d' : ℤ) : ℝ) by push_cast; ring, ← hd']; simp
    have huR : ((γ 0 0 : ℤ) : ℝ) * (p * d') - (γ 0 1 : ℤ) * (γ 1 0 : ℤ) = 1 := by exact_mod_cast hu
    fin_cases i <;> fin_cases j <;>
      simp [Matrix.mul_apply, Fin.sum_univ_two, ModularForm.val_heckeDiagMatrix hp0, Matrix.SpecialLinearGroup.toGL,
        Matrix.SpecialLinearGroup.map, Units.val_mul, Matrix.natCast_apply, hd'] <;>
      first | ring1 | linear_combination (p : ℝ) * huR

variable (p M) in

theorem conj_Γ1_eq (hpM : ¬ p ∣ M) (γ : SL(2, ℤ)) (hγ : γ ∈ CongruenceSubgroup.Gamma0 M) (hγp : (p : ℤ) ∣ γ 1 1) :
    toConjAct ((γ : GL (Fin 2) ℝ) * ModularForm.heckeDiagMatrix p)⁻¹ • ΓF M p = ΓF M p := by
  set W : GL (Fin 2) ℝ := (γ : GL (Fin 2) ℝ) * ModularForm.heckeDiagMatrix p with hW
  set S : GL (Fin 2) ℝ := Matrix.GeneralLinearGroup.scalar (Fin 2) (Units.mk0 (p : ℝ)
    (Nat.cast_ne_zero.mpr (Fact.out : p.Prime).ne_zero)) with hS
  have hcentral : ∀ y : GL (Fin 2) ℝ, S * y = y * S := fun y => Units.ext (by
    rw [Units.val_mul, Units.val_mul, hS, Matrix.GeneralLinearGroup.scalar, Units.coe_map]
    exact (Matrix.scalar_commute _ (fun r' => Commute.all _ r') (y : Matrix (Fin 2) (Fin 2) ℝ)).eq)
  ext x
  rw [Subgroup.mem_pointwise_smul_iff_inv_smul_mem, ← map_inv, inv_inv, toConjAct_smul]
  constructor
  · intro hx
    obtain ⟨δ, hδ, hδx⟩ := Subgroup.mem_map.mp hx
    obtain ⟨γ', hγ', hγ'p, hsc⟩ := exists_opposite (p := p) γ hγ hγp
    obtain ⟨δ', hδ', hconj⟩ := exists_conj hpM γ' hγ' hγ'p δ hδ
    set W' : GL (Fin 2) ℝ := (γ' : GL (Fin 2) ℝ) * ModularForm.heckeDiagMatrix p with hW'
    have hW'eq : W' = W⁻¹ * S := by rw [eq_inv_mul_iff_mul_eq]; exact hsc
    set D : GL (Fin 2) ℝ := Matrix.SpecialLinearGroup.mapGL ℝ δ with hD
    have e1 : x = W⁻¹ * D * W := by rw [hδx]; group
    have e2 : W' * D * W'⁻¹ = Matrix.SpecialLinearGroup.mapGL ℝ δ' := by
      rw [mul_inv_eq_iff_eq_mul]; exact hconj
    have e3 : W' * D * W'⁻¹ = W⁻¹ * D * W := by
      have hSD : S * D * S⁻¹ = D := by rw [hcentral, mul_inv_cancel_right]
      calc W' * D * W'⁻¹ = W⁻¹ * (S * D * S⁻¹) * W := by rw [hW'eq]; group
        _ = W⁻¹ * D * W := by rw [hSD]
    rw [e1, ← e3, e2]
    exact Subgroup.mem_map_of_mem _ hδ'
  · intro hx
    obtain ⟨δ, hδ, rfl⟩ := Subgroup.mem_map.mp hx
    obtain ⟨δ', hδ', hconj⟩ := exists_conj hpM γ hγ hγp δ hδ
    have : W * Matrix.SpecialLinearGroup.mapGL ℝ δ * W⁻¹ = Matrix.SpecialLinearGroup.mapGL ℝ δ' := by
      rw [mul_inv_eq_iff_eq_mul]; exact hconj
    rw [this]
    exact Subgroup.mem_map_of_mem _ hδ'

end ALFORMFloor

open ALFORMFloor ConjAct Pointwise in
open scoped MatrixGroups ModularForm in
theorem solution
    (p : ℕ) [Fact p.Prime] (M : ℕ) [NeZero M] (hpM : ¬ p ∣ M) {k : ℤ}
    (f : ModularForm ((CongruenceSubgroup.Gamma1 M ⊓ CongruenceSubgroup.Gamma0 p : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)) k)
    (γ : SL(2, ℤ)) (hγ : γ ∈ CongruenceSubgroup.Gamma0 M) (hγp : (p : ℤ) ∣ γ 1 1) :
    ∃ F : ModularForm ((CongruenceSubgroup.Gamma1 M ⊓ CongruenceSubgroup.Gamma0 p : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)) k,
      (⇑F : UpperHalfPlane → ℂ) = fun τ : UpperHalfPlane =>
        ((⇑f : UpperHalfPlane → ℂ) ∣[k] γ) (ModularForm.heckeDiagMatrix p • τ) := by
  have hp0 : p ≠ 0 := (Fact.out : p.Prime).ne_zero
  have hpC : (p : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hp0
  set W : GL (Fin 2) ℝ := (γ : GL (Fin 2) ℝ) * ModularForm.heckeDiagMatrix p with hW
  have hΓ : ΓF M p = toConjAct W⁻¹ • ΓF M p := (conj_Γ1_eq p M hpM γ hγ hγp).symm
  let G : ModularForm (ΓF M p) k := (ModularForm.translate f W).mcast rfl hΓ
  have hG : (⇑G : UpperHalfPlane → ℂ) = (⇑f : UpperHalfPlane → ℂ) ∣[k] W := rfl
  refine ⟨((p : ℂ) ^ (k - 1))⁻¹ • G, ?_⟩
  ext τ
  rw [ModularForm.IsGLPos.coe_smul, Pi.smul_apply, hG, hW, SlashAction.slash_mul, ModularForm.SL_slash,
    ModularForm.slash_heckeDiagMatrix_apply k hp0, smul_eq_mul, ← mul_assoc, inv_mul_cancel₀ (zpow_ne_zero _ hpC), one_mul]
