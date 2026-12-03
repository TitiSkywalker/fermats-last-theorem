import Definitions.Def_LanglandsTunnell_ArchParam
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.Calculus.FDeriv.Star
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Lat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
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
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.HomCompletion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Basic
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UniformSpace.Matrix
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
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
namespace P2MW.S_LanglandsTunnell_RealArchParam_eq_of_archFactor_twist_mul_eq_archFactor_twist_mul_entire

set_option autoImplicit false

open Complex LanglandsTunnell

namespace Ws47POLE

theorem coeff_eq_zero (u₁ u₂ : ℂ) (h2 : ∀ n : ℕ, u₁ - u₂ ≠ -(2 * (n : ℂ))) (p q : ℂ) (Φ : ℂ → ℂ)
    (hΦ : Differentiable ℂ Φ) (σ₀ : ℝ)
    (h : ∀ s : ℂ, σ₀ < s.re →
      p * (Gammaℝ (s + u₁ + 1) * Gammaℝ (s + u₂)) + q * (Gammaℝ (s + u₁) * Gammaℝ (s + u₂ + 1)) =
        Gammaℝ (s + u₁) * Gammaℝ (s + u₂ + 1) * Φ s) :
    p = 0 := by

  set I₀ : ℂ → ℂ := fun s => (Gammaℝ (s + u₁))⁻¹ * (Gammaℝ (s + u₂ + 1))⁻¹ with hI₀
  set I₁ : ℂ → ℂ := fun s => (Gammaℝ (s + u₁ + 1))⁻¹ * (Gammaℝ (s + u₂))⁻¹ with hI₁
  have hdI : ∀ c : ℂ, Differentiable ℂ fun s : ℂ => (Gammaℝ (s + c))⁻¹ := fun c =>
    differentiable_Gammaℝ_inv.comp (differentiable_id.add_const c)
  have hI₀d : Differentiable ℂ I₀ := by
    have h2' : Differentiable ℂ fun s : ℂ => (Gammaℝ (s + u₂ + 1))⁻¹ := by
      have := hdI (u₂ + 1); simpa [add_assoc] using this
    exact (hdI u₁).mul h2'
  have hI₁d : Differentiable ℂ I₁ := by
    have h1' : Differentiable ℂ fun s : ℂ => (Gammaℝ (s + u₁ + 1))⁻¹ := by
      have := hdI (u₁ + 1); simpa [add_assoc] using this
    exact h1'.mul (hdI u₂)
  set σ₁ : ℝ := max σ₀ (max (-u₁.re) (-u₂.re)) with hσ₁

  have hent : ∀ s : ℂ, σ₁ < s.re → p * I₀ s + q * I₁ s = I₁ s * Φ s := by
    intro s hs
    have hs0 : σ₀ < s.re := lt_of_le_of_lt (le_max_left _ _) hs
    have hs1 : -u₁.re < s.re := lt_of_le_of_lt ((le_max_left _ _).trans (le_max_right _ _)) hs
    have hs2 : -u₂.re < s.re := lt_of_le_of_lt ((le_max_right _ _).trans (le_max_right _ _)) hs
    have hne1 : Gammaℝ (s + u₁) ≠ 0 := Gammaℝ_ne_zero_of_re_pos (by rw [add_re]; linarith)
    have hne2 : Gammaℝ (s + u₂) ≠ 0 := Gammaℝ_ne_zero_of_re_pos (by rw [add_re]; linarith)
    have hne3 : Gammaℝ (s + u₁ + 1) ≠ 0 := Gammaℝ_ne_zero_of_re_pos (by rw [add_re, add_re, one_re]; linarith)
    have hne4 : Gammaℝ (s + u₂ + 1) ≠ 0 := Gammaℝ_ne_zero_of_re_pos (by rw [add_re, add_re, one_re]; linarith)
    have := h s hs0
    simp only [hI₀, hI₁]
    field_simp
    linear_combination this
  have heq : (fun s => p * I₀ s + q * I₁ s) = fun s => I₁ s * Φ s := by
    have hA : AnalyticOnNhd ℂ (fun s => p * I₀ s + q * I₁ s) Set.univ :=
      Complex.analyticOnNhd_univ_iff_differentiable.mpr
        (((differentiable_const p).mul hI₀d).add ((differentiable_const q).mul hI₁d))
    have hB : AnalyticOnNhd ℂ (fun s => I₁ s * Φ s) Set.univ :=
      Complex.analyticOnNhd_univ_iff_differentiable.mpr (hI₁d.mul hΦ)
    have hopen : IsOpen {s : ℂ | σ₁ < s.re} := isOpen_lt continuous_const Complex.continuous_re
    have hz₀ : ((σ₁ + 1 : ℝ) : ℂ) ∈ {s : ℂ | σ₁ < s.re} := by
      show σ₁ < ((σ₁ + 1 : ℝ) : ℂ).re
      rw [ofReal_re]; linarith
    have hev : (fun s => p * I₀ s + q * I₁ s) =ᶠ[nhds ((σ₁ + 1 : ℝ) : ℂ)] fun s => I₁ s * Φ s :=
      Filter.eventuallyEq_of_mem (hopen.mem_nhds hz₀) fun s hs => hent s hs
    have := AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq hA hB isPreconnected_univ (Set.mem_univ _) hev
    funext s
    exact this (Set.mem_univ s)

  have hval := congrFun heq (-u₂)
  simp only [hI₀, hI₁] at hval
  have h0 : Gammaℝ (-u₂ + u₂) = 0 := by
    rw [neg_add_cancel, Gammaℝ_eq_zero_iff]; exact ⟨0, by simp⟩
  rw [h0, inv_zero, mul_zero, mul_zero, zero_mul, add_zero] at hval
  have h1 : Gammaℝ (-u₂ + u₂ + 1) ≠ 0 := by
    rw [neg_add_cancel, zero_add]; exact Gammaℝ_ne_zero_of_re_pos (by simp)
  have h3 : Gammaℝ (-u₂ + u₁) ≠ 0 := by
    rw [Ne, Gammaℝ_eq_zero_iff]
    rintro ⟨n, hn⟩
    apply h2 n
    linear_combination hn
  rcases mul_eq_zero.mp hval with hk | hk
  · exact hk
  · exfalso
    rcases mul_eq_zero.mp hk with hk | hk
    · exact h3 (inv_eq_zero.mp hk)
    · exact h1 (inv_eq_zero.mp hk)

theorem coeff_eq_zero' (u₁ u₂ : ℂ) (h2 : ∀ n : ℕ, u₂ - u₁ ≠ -(2 * (n : ℂ))) (p q : ℂ) (Φ : ℂ → ℂ)
    (hΦ : Differentiable ℂ Φ) (σ₀ : ℝ)
    (h : ∀ s : ℂ, σ₀ < s.re →
      p * (Gammaℝ (s + u₁ + 1) * Gammaℝ (s + u₂)) + q * (Gammaℝ (s + u₁) * Gammaℝ (s + u₂ + 1)) =
        Gammaℝ (s + u₁ + 1) * Gammaℝ (s + u₂) * Φ s) :
    q = 0 := by
  refine coeff_eq_zero u₂ u₁ h2 q p Φ hΦ σ₀ fun s hs => ?_
  have := h s hs
  linear_combination this

theorem not_even_of_abs_re_lt_one {u₁ u₂ : ℂ} (hu : u₁ ≠ u₂) (htype : |(u₁ - u₂).re| < 1) (n : ℕ) :
    u₁ - u₂ ≠ -(2 * (n : ℂ)) := by
  intro h
  have hre : (u₁ - u₂).re = -(2 * (n : ℝ)) := by
    rw [h]; simp
  rw [hre, abs_neg, abs_of_nonneg (by positivity)] at htype
  have hn : n = 0 := by
    by_contra hn
    have : (1 : ℝ) ≤ n := Nat.one_le_cast.mpr (Nat.pos_of_ne_zero hn)
    linarith
  subst hn
  apply hu
  have : u₁ - u₂ = 0 := by rw [h]; simp
  exact sub_eq_zero.mp this

theorem archFactor_principal_twist (u₁ u₂ : ℂ) (a₁ a₂ b : ZMod 2) (s : ℂ) :
    ((RealArchParam.principal u₁ a₁ u₂ a₂).twist 0 b).archFactor s =
      Gammaℝ (s + (u₁ + signShift (a₁ + b))) * Gammaℝ (s + (u₂ + signShift (a₂ + b))) := by
  simp [RealArchParam.twist, RealArchParam.archFactor, RealArchParam.gammaR, RealArchParam.gammaC]

end Ws47POLE

open Ws47POLE in
theorem solution
    (u₁ u₂ : ℂ) (a₁ a₂ : ZMod 2) (ha : a₁ ≠ a₂) (hu : u₁ ≠ u₂) (htype : |(u₁ - u₂).re| < 1)
    (P' : RealArchParam) (hP' : P' = .principal u₁ a₁ u₂ a₂ ∨ P' = .principal u₁ a₂ u₂ a₁)
    (ρ : ℂ) (hρ : ρ ≠ 0) (Φ : ℂ → ℂ) (hΦ : Differentiable ℂ Φ) (σ₀ : ℝ)
    (h : ∀ s : ℂ, σ₀ < s.re →
      ρ * (P'.twist 0 0).archFactor s = ((RealArchParam.principal u₁ a₁ u₂ a₂).twist 0 0).archFactor s * Φ s) :
    P' = .principal u₁ a₁ u₂ a₂ := by
  rcases hP' with hP | hP
  · exact hP
  · exfalso
    subst hP
    have hn12 : ∀ n : ℕ, u₁ - u₂ ≠ -(2 * (n : ℂ)) := not_even_of_abs_re_lt_one hu htype
    have hn21 : ∀ n : ℕ, u₂ - u₁ ≠ -(2 * (n : ℂ)) := by
      refine not_even_of_abs_re_lt_one (Ne.symm hu) ?_
      rwa [← neg_sub, neg_re, abs_neg]
    have ha2 : a₂ = a₁ + 1 := by
      have h1 : a₁ = 0 ∨ a₁ = 1 := by fin_cases a₁ <;> first | exact Or.inl rfl | exact Or.inr rfl
      have h2 : a₂ = 0 ∨ a₂ = 1 := by fin_cases a₂ <;> first | exact Or.inl rfl | exact Or.inr rfl
      rcases h1 with rfl | rfl <;> rcases h2 with rfl | rfl <;> first | exact absurd rfl ha | decide
    subst ha2
    have h11 : (1 : ZMod 2) + 1 = 0 := by decide
    have ha1 : a₁ = 0 ∨ a₁ = 1 := by fin_cases a₁ <;> first | exact Or.inl rfl | exact Or.inr rfl
    rcases ha1 with rfl | rfl
    ·
      apply hρ
      refine coeff_eq_zero u₁ u₂ hn12 ρ 0 Φ hΦ σ₀ fun s hs => ?_
      have := h s hs
      simp only [archFactor_principal_twist, zero_add, add_zero, signShift_zero, signShift_one, h11] at this
      simp only [add_assoc] at this ⊢
      linear_combination this
    ·
      apply hρ
      refine coeff_eq_zero' u₁ u₂ hn21 0 ρ Φ hΦ σ₀ fun s hs => ?_
      have := h s hs
      simp only [archFactor_principal_twist, zero_add, add_zero, signShift_zero, signShift_one, h11] at this
      simp only [add_assoc] at this ⊢
      linear_combination this
