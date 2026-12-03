import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Seq.Defs
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Rep_nonempty_invariants_coind_equiv

set_option autoImplicit false
open CategoryTheory

set_option maxHeartbeats 3200000 in

theorem solution {k G : Type} [CommRing k] [Group G] (H : Subgroup G) (N : Rep.{0} k ↥H) :
    Nonempty ((Rep.coind H.subtype N).ρ.invariants ≃ₗ[k] N.ρ.invariants) := by

  have hact : ∀ (g x : G) (f : (Rep.coind H.subtype N)), ((Rep.coind H.subtype N).ρ g f : G → N) x = (f : G → N) (x * g) :=
    fun _ _ _ => rfl

  have hconst : ∀ f : (Rep.coind H.subtype N).ρ.invariants, ∀ x : G, ((f : Rep.coind H.subtype N) : G → N) x
      = ((f : Rep.coind H.subtype N) : G → N) 1 := by
    intro f x
    have := congrArg (fun φ : Rep.coind H.subtype N => (φ : G → N) 1) (f.2 x)
    simpa [hact] using this

  have hval : ∀ f : (Rep.coind H.subtype N).ρ.invariants, ((f : Rep.coind H.subtype N) : G → N) 1 ∈ N.ρ.invariants := by
    intro f s
    have h1 := (Representation.mem_coindV H.subtype N.ρ _).1 (f : Rep.coind H.subtype N).2 s 1
    rw [mul_one] at h1
    rw [← h1]
    exact hconst f _

  have hmem : ∀ n : N.ρ.invariants, (fun _ : G => (n : N)) ∈ Representation.coindV H.subtype N.ρ := by
    intro n
    rw [Representation.mem_coindV]
    intro s _
    exact (n.2 s).symm
  have hinv : ∀ n : N.ρ.invariants, (⟨fun _ : G => (n : N), hmem n⟩ : Rep.coind H.subtype N) ∈ (Rep.coind H.subtype N).ρ.invariants := by
    intro n g
    apply Subtype.ext
    funext x
    rw [hact]
  refine ⟨{ toFun := fun f => ⟨((f : Rep.coind H.subtype N) : G → N) 1, hval f⟩
            invFun := fun n => ⟨⟨fun _ : G => (n : N), hmem n⟩, hinv n⟩
            map_add' := fun _ _ => rfl
            map_smul' := fun _ _ => rfl
            left_inv := fun f => ?_
            right_inv := fun _ => rfl }⟩
  apply Subtype.ext
  apply Subtype.ext
  funext x
  exact (hconst f x).symm

end S_Rep_nonempty_invariants_coind_equiv
end P2MW

-- merged from Theorems/Thm_Rep_nonempty_invariants_coind_equiv.lean
section
set_option autoImplicit false
open CategoryTheory Module
theorem Rep.nonempty_invariants_coind_equiv
    {k G : Type} [CommRing k] [Group G] (H : Subgroup G) (N : Rep.{0} k ↥H) :
    Nonempty ((Rep.coind H.subtype N).ρ.invariants ≃ₗ[k] N.ρ.invariants) := by p2m_exact_reverting @_root_.P2MW.S_Rep_nonempty_invariants_coind_equiv.solution

end
