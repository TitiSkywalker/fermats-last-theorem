import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Analytic.IteratedFDeriv
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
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
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_deriv_deriv_comm_of_contDiffOn

set_option autoImplicit false

namespace S1aAsm

theorem nested_eq (f : ℝ × ℝ → ℂ) (U : Set (ℝ × ℝ)) (hU : IsOpen U) (h0 : ((0 : ℝ), (0 : ℝ)) ∈ U)
    (hf : ContDiffOn ℝ 2 f U)
    (a b : ℝ × ℝ) :
    deriv (fun s : ℝ => deriv (fun t : ℝ => f (s • a + t • b)) 0) 0 = fderiv ℝ (fderiv ℝ f) (0, 0) a b := by

  have hdiff : ∀ p ∈ U, DifferentiableAt ℝ f p := fun p hp =>
    (hf.differentiableOn (by norm_num)).differentiableAt (hU.mem_nhds hp)
  have hf0 : ContDiffAt ℝ 2 f (0, 0) := hf.contDiffAt (hU.mem_nhds h0)
  have hfd : DifferentiableAt ℝ (fderiv ℝ f) (0, 0) :=
    (hf0.fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)

  have hnear : ∀ᶠ s in nhds (0 : ℝ), deriv (fun t : ℝ => f (s • a + t • b)) 0 = fderiv ℝ f (s • a) b := by
    have hc : Continuous fun s : ℝ => s • a := continuous_id.smul continuous_const
    have hop : IsOpen ((fun s : ℝ => s • a) ⁻¹' U) := hc.isOpen_preimage U hU
    have hmem : (0 : ℝ) ∈ (fun s : ℝ => s • a) ⁻¹' U := by simp at h0 ⊢; exact h0
    filter_upwards [hop.mem_nhds hmem] with s hs
    have hcurve : HasDerivAt (fun t : ℝ => s • a + t • b) b 0 := by
      have := ((hasDerivAt_id (0 : ℝ)).smul_const b).const_add (s • a)
      simpa using this
    have hcomp := (hdiff _ hs).hasFDerivAt.comp_hasDerivAt_of_eq (0 : ℝ) hcurve (by simp)
    exact hcomp.deriv
  rw [Filter.EventuallyEq.deriv_eq hnear]

  have hcurve : HasDerivAt (fun s : ℝ => s • a) a 0 := by
    simpa using (hasDerivAt_id (0 : ℝ)).smul_const a
  have h1 : HasDerivAt (fun s : ℝ => fderiv ℝ f (s • a)) (fderiv ℝ (fderiv ℝ f) (0, 0) a) 0 :=
    hfd.hasFDerivAt.comp_hasDerivAt_of_eq (0 : ℝ) hcurve (by simp)
  have h2 : HasDerivAt (fun s : ℝ => fderiv ℝ f (s • a) b) (fderiv ℝ (fderiv ℝ f) (0, 0) a b) 0 := by
    have := h1.clm_apply (hasDerivAt_const (0 : ℝ) b)
    simpa using this
  exact h2.deriv

end S1aAsm

theorem solution
    (F : ℝ → ℝ → ℂ) (U : Set (ℝ × ℝ)) (hU : IsOpen U) (h0 : ((0 : ℝ), (0 : ℝ)) ∈ U)
    (hF : ContDiffOn ℝ 2 (fun p : ℝ × ℝ => F p.1 p.2) U) :
    deriv (fun s : ℝ => deriv (fun t : ℝ => F s t) 0) 0
      = deriv (fun t : ℝ => deriv (fun s : ℝ => F s t) 0) 0 := by
  set f : ℝ × ℝ → ℂ := fun p => F p.1 p.2 with hf
  have hsymm : IsSymmSndFDerivAt ℝ f (0, 0) :=
    (hF.contDiffAt (hU.mem_nhds h0)).isSymmSndFDerivAt (by simp)
  have e1 : deriv (fun s : ℝ => deriv (fun t : ℝ => F s t) 0) 0
      = deriv (fun s : ℝ => deriv (fun t : ℝ => f (s • ((1 : ℝ), (0 : ℝ)) + t • ((0 : ℝ), (1 : ℝ)))) 0) 0 := by
    congr 1; funext s; congr 1; funext t; simp [hf]
  have e2 : deriv (fun t : ℝ => deriv (fun s : ℝ => F s t) 0) 0
      = deriv (fun t : ℝ => deriv (fun s : ℝ => f (t • ((0 : ℝ), (1 : ℝ)) + s • ((1 : ℝ), (0 : ℝ)))) 0) 0 := by
    congr 1; funext t; congr 1; funext s; simp [hf]
  rw [e1, e2, S1aAsm.nested_eq f U hU h0 hF, S1aAsm.nested_eq f U hU h0 hF]
  exact hsymm _ _

end S_deriv_deriv_comm_of_contDiffOn
end P2MW

-- merged from Theorems/Thm_deriv_deriv_comm_of_contDiffOn.lean
section
set_option autoImplicit false

theorem deriv_deriv_comm_of_contDiffOn
    (F : ℝ → ℝ → ℂ) (U : Set (ℝ × ℝ)) (hU : IsOpen U) (h0 : ((0 : ℝ), (0 : ℝ)) ∈ U)
    (hF : ContDiffOn ℝ 2 (fun p : ℝ × ℝ => F p.1 p.2) U) :
    deriv (fun s : ℝ => deriv (fun t : ℝ => F s t) 0) 0
      = deriv (fun t : ℝ => deriv (fun s : ℝ => F s t) 0) 0 := by p2m_exact_reverting @_root_.P2MW.S_deriv_deriv_comm_of_contDiffOn.solution

end
