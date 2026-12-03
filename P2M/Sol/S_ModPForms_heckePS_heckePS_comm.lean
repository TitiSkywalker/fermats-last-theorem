import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Topology.Sheaves.Init
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_CuspForm_ModPForms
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
namespace P2MW.S_ModPForms_heckePS_heckePS_comm

set_option autoImplicit false

open ModPForms

namespace S2A

open PowerSeries

variable {F : Type} [Field F]

theorem coeff_heckePS (k : ℤ) (ℓ : ℕ) (φ : PowerSeries F) (n : ℕ) :
    coeff n (heckePS k ℓ φ) =
      coeff (n * ℓ) φ + if ℓ ∣ n then (ℓ : F) ^ (k - 1) * coeff (n / ℓ) φ else 0 := by
  unfold heckePS; rw [coeff_mk]

theorem heckePS_comm (k : ℤ) {ℓ ℓ' : ℕ} (hℓ : ℓ ≠ 0) (hℓ' : ℓ' ≠ 0) (hcop : Nat.Coprime ℓ ℓ')
    (φ : PowerSeries F) : heckePS k ℓ (heckePS k ℓ' φ) = heckePS k ℓ' (heckePS k ℓ φ) := by
  ext n
  simp only [coeff_heckePS]

  have h1 : ℓ' ∣ n * ℓ ↔ ℓ' ∣ n := hcop.symm.dvd_mul_right
  have h2 : ℓ ∣ n * ℓ' ↔ ℓ ∣ n := hcop.dvd_mul_right
  have e1 : n * ℓ * ℓ' = n * ℓ' * ℓ := by ring
  by_cases hn' : ℓ' ∣ n <;> by_cases hn : ℓ ∣ n
  ·
    obtain ⟨a, rfl⟩ := hn
    have hn'' : ℓ' ∣ a := (hcop.symm.dvd_mul_left).1 (by simpa [mul_comm] using hn')
    obtain ⟨b, rfl⟩ := hn''
    have d1 : ℓ * (ℓ' * b) * ℓ / ℓ' = ℓ * b * ℓ := by
      rw [show ℓ * (ℓ' * b) * ℓ = (ℓ * b * ℓ) * ℓ' by ring, Nat.mul_div_cancel _ (Nat.pos_of_ne_zero hℓ')]
    have d2 : ℓ * (ℓ' * b) / ℓ = ℓ' * b := Nat.mul_div_cancel_left _ (Nat.pos_of_ne_zero hℓ)
    have d3 : ℓ' * b / ℓ' = b := Nat.mul_div_cancel_left _ (Nat.pos_of_ne_zero hℓ')
    have d4 : ℓ * (ℓ' * b) * ℓ' / ℓ = ℓ' * b * ℓ' := by
      rw [show ℓ * (ℓ' * b) * ℓ' = (ℓ' * b * ℓ') * ℓ by ring, Nat.mul_div_cancel _ (Nat.pos_of_ne_zero hℓ)]
    have d5 : ℓ * (ℓ' * b) / ℓ' = ℓ * b := by
      rw [show ℓ * (ℓ' * b) = (ℓ * b) * ℓ' by ring, Nat.mul_div_cancel _ (Nat.pos_of_ne_zero hℓ')]
    have d6 : ℓ * b / ℓ = b := Nat.mul_div_cancel_left _ (Nat.pos_of_ne_zero hℓ)
    have s1 : ℓ' ∣ ℓ * (ℓ' * b) * ℓ := ⟨ℓ * b * ℓ, by ring⟩
    have s2 : ℓ ∣ ℓ * (ℓ' * b) := ⟨ℓ' * b, rfl⟩
    have s3 : ℓ' ∣ ℓ' * b := ⟨b, rfl⟩
    have s4 : ℓ ∣ ℓ * (ℓ' * b) * ℓ' := ⟨ℓ' * b * ℓ', by ring⟩
    have s5 : ℓ' ∣ ℓ * (ℓ' * b) := ⟨ℓ * b, by ring⟩
    have s6 : ℓ ∣ ℓ * b := ⟨b, rfl⟩
    simp only [s1, s2, s3, s4, s5, s6, if_true, d1, d2, d3, d4, d5, d6, e1]
    ring
  ·
    have t1 : ¬ ℓ ∣ n * ℓ' := fun h => hn (h2.1 h)
    have t2 : ℓ' ∣ n * ℓ := h1.2 hn'
    have t3 : ¬ ℓ ∣ n / ℓ' := fun h => hn (by
      obtain ⟨c, hc⟩ := hn'
      rw [hc, Nat.mul_div_cancel_left _ (Nat.pos_of_ne_zero hℓ')] at h
      rw [hc]; exact Dvd.dvd.mul_left h _)
    have d1 : n * ℓ / ℓ' = n / ℓ' * ℓ := by
      obtain ⟨c, rfl⟩ := hn'
      rw [show ℓ' * c * ℓ = (c * ℓ) * ℓ' by ring, Nat.mul_div_cancel _ (Nat.pos_of_ne_zero hℓ'),
        Nat.mul_div_cancel_left _ (Nat.pos_of_ne_zero hℓ')]
    simp only [hn', hn, t1, t2, t3, if_true, if_false, d1, e1]
    ring
  ·
    have t1 : ¬ ℓ' ∣ n * ℓ := fun h => hn' (h1.1 h)
    have t2 : ℓ ∣ n * ℓ' := h2.2 hn
    have t3 : ¬ ℓ' ∣ n / ℓ := fun h => hn' (by
      obtain ⟨c, hc⟩ := hn
      rw [hc, Nat.mul_div_cancel_left _ (Nat.pos_of_ne_zero hℓ)] at h
      rw [hc]; exact Dvd.dvd.mul_left h _)
    have d1 : n * ℓ' / ℓ = n / ℓ * ℓ' := by
      obtain ⟨c, rfl⟩ := hn
      rw [show ℓ * c * ℓ' = (c * ℓ') * ℓ by ring, Nat.mul_div_cancel _ (Nat.pos_of_ne_zero hℓ),
        Nat.mul_div_cancel_left _ (Nat.pos_of_ne_zero hℓ)]
    simp only [hn', hn, t1, t2, t3, if_true, if_false, d1, e1]
    ring
  ·
    have t1 : ¬ ℓ' ∣ n * ℓ := fun h => hn' (h1.1 h)
    have t2 : ¬ ℓ ∣ n * ℓ' := fun h => hn (h2.1 h)
    simp only [hn', hn, t1, t2, if_false, e1]

end S2A

open ModPForms

theorem solution
    (F : Type) [Field F] (k : ℤ) (ℓ ℓ' : ℕ) (hℓ : ℓ.Prime) (hℓ' : ℓ'.Prime) (φ : PowerSeries F) :
    ModPForms.heckePS k ℓ (ModPForms.heckePS k ℓ' φ) = ModPForms.heckePS k ℓ' (ModPForms.heckePS k ℓ φ) := by
  by_cases h : ℓ = ℓ'
  · subst h; rfl
  · exact S2A.heckePS_comm k hℓ.ne_zero hℓ'.ne_zero ((Nat.coprime_primes hℓ hℓ').2 h) φ
