module
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.LocallyConstant.Algebra
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_MvPolynomial_CrossingResolution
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
namespace P2MW.S_MvPolynomial_CrossingQuotient_exists_comp_resolutionChart_eq_of_valuationRing

set_option autoImplicit false

open MvPolynomial MvPolynomial.CrossingQuotient

namespace CrossingResolutionR2

theorem exists_factor {O : Type*} [CommRing O] [IsDomain O] [ValuationRing O] :
    ∀ (n : ℕ) (a b c : O), a * b = c ^ (n + 1) →
      ∃ (i : ℕ) (x y : O), i ≤ n ∧ x * y = c ∧ a = c ^ i * x ∧ b = c ^ (n - i) * y := by
  intro n
  induction n with
  | zero =>
    intro a b c h
    exact ⟨0, a, b, le_rfl, by rw [h, zero_add, pow_one], by rw [pow_zero, one_mul],
      by rw [Nat.sub_zero, pow_zero, one_mul]⟩
  | succ n ih =>
    intro a b c h
    by_cases ha : a = 0
    ·
      have hc : c = 0 := by
        rw [ha, zero_mul] at h
        exact eq_zero_of_pow_eq_zero h.symm
      refine ⟨n + 1, 0, b, le_rfl, ?_, ?_, ?_⟩
      · rw [zero_mul, hc]
      · rw [ha, mul_zero]
      · rw [Nat.sub_self, pow_zero, one_mul]
    obtain ⟨d, hd | hd⟩ := ValuationRing.cond c a
    ·
      have hc : c ≠ 0 := by rintro rfl; rw [zero_mul] at hd; exact ha hd.symm
      have hdb : d * b = c ^ (n + 1) := by
        apply mul_left_cancel₀ hc
        rw [← mul_assoc, hd, h, pow_succ' c (n + 1)]
      obtain ⟨i, x, y, hi, hxy, hdx, hby⟩ := ih d b c hdb
      refine ⟨i + 1, x, y, by omega, hxy, ?_, ?_⟩
      · rw [← hd, hdx, pow_succ]; ring
      · rw [hby]; congr 2; omega
    ·
      refine ⟨0, a, d, Nat.zero_le _, hd, by rw [pow_zero, one_mul], ?_⟩
      apply mul_left_cancel₀ ha
      rw [Nat.sub_zero, h, pow_succ, ← hd]; ring

variable {W : Type*} [CommRing W] (t : W)

theorem mk_C_eq (s : W) (w : W) : mk s (C w) = algebraMap W (CrossingQuotient W s) w := by
  change mk s (algebraMap W (MvPolynomial (Fin 2) W) w) = _
  exact AlgHom.commutes _ w

theorem exists_comp_resolutionChart_eq {e : ℕ} (he : 0 < e)
    {O : Type*} [CommRing O] [IsDomain O] [ValuationRing O]
    (g : CrossingQuotient W (t ^ e) →+* O) :
    ∃ (i : Fin e) (g' : CrossingQuotient W t →+* O),
      g'.comp (resolutionChart t e i).toRingHom = g := by
  obtain ⟨n, rfl⟩ : ∃ n, e = n + 1 := ⟨e - 1, by omega⟩

  set a : O := g (U (t ^ (n + 1))) with ha
  set b : O := g (V (t ^ (n + 1))) with hb
  set c : O := g (algebraMap W _ t) with hc
  have hct : ∀ m : ℕ, g (algebraMap W _ (t ^ m)) = c ^ m := fun m => by
    rw [hc, ← map_pow, ← map_pow]
  have hab : a * b = c ^ (n + 1) := by
    rw [ha, hb, ← map_mul, U_mul_V, hct]
  obtain ⟨i, x, y, hi, hxy, hax, hby⟩ := exists_factor n a b c hab

  letI : Algebra W O := (g.comp (algebraMap W (CrossingQuotient W (t ^ (n + 1))))).toAlgebra
  have halg : ∀ w : W, algebraMap W O w = g (algebraMap W _ w) := fun w => rfl
  have hxy' : x * y = algebraMap W O t := by rw [halg, hxy]
  refine ⟨⟨i, by omega⟩, (CrossingQuotient.lift t x y hxy').toRingHom, ?_⟩
  apply Ideal.Quotient.ringHom_ext
  apply MvPolynomial.ringHom_ext
  · intro w
    show (CrossingQuotient.lift t x y hxy') (resolutionChart t (n + 1) ⟨i, _⟩ (mk _ (C w))) =
      g (mk _ (C w))
    rw [mk_C_eq, AlgHom.commutes, AlgHom.commutes, halg]
  · intro j
    fin_cases j
    · show (CrossingQuotient.lift t x y hxy') (resolutionChart t (n + 1) ⟨i, _⟩ (U (t ^ (n + 1))))
        = g (U (t ^ (n + 1)))
      rw [resolutionChart_U, map_mul, AlgHom.commutes, lift_U, halg, hct, ← ha, hax]
    · show (CrossingQuotient.lift t x y hxy') (resolutionChart t (n + 1) ⟨i, _⟩ (V (t ^ (n + 1))))
        = g (V (t ^ (n + 1)))
      rw [resolutionChart_V, map_mul, AlgHom.commutes, lift_V, halg, hct, ← hb, hby]
      congr 2

end CrossingResolutionR2

open MvPolynomial MvPolynomial.CrossingQuotient in

theorem solution
    {W : Type*} [CommRing W] (t : W) {e : ℕ} (he : 0 < e)
    {O : Type*} [CommRing O] [IsDomain O] [ValuationRing O]
    (g : CrossingQuotient W (t ^ e) →+* O) :
    ∃ (i : Fin e) (g' : CrossingQuotient W t →+* O),
      g'.comp (resolutionChart t e i).toRingHom = g :=
  CrossingResolutionR2.exists_comp_resolutionChart_eq t he g
