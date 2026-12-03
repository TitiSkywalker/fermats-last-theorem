import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Hom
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Hom
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_groupCohomology_coind_cocycles1_mem_coboundaries1_of_eval_one_mem_coboundaries1

set_option autoImplicit false

universe u

open CategoryTheory

open groupCohomology in
theorem solution {k G : Type u} [CommRing k] [Group G] (S : Subgroup G) (N : Rep.{u} k S)
    (c : groupCohomology.cocycles₁ (Rep.coind S.subtype N))
    (hc : (fun s : S => ((c (s : G) : Rep.coind S.subtype N) : G → N) 1) ∈ groupCohomology.coboundaries₁ N) :
    (c : G → Rep.coind S.subtype N) ∈ groupCohomology.coboundaries₁ (Rep.coind S.subtype N) := by
  classical
  obtain ⟨n, hn⟩ := hc
  have hn' : ∀ s : S, ((c (s : G) : Rep.coind S.subtype N) : G → N) 1 = N.ρ s n - n := fun s => by
    have := congrFun hn s; rw [d₀₁_hom_apply] at this; exact this.symm

  let rep : G → G := fun g => (Quotient.mk (QuotientGroup.rightRel S) g).out
  have rep_spec : ∀ g : G, g * (rep g)⁻¹ ∈ S := fun g =>
    QuotientGroup.rightRel_apply.1 (Quotient.mk_out (s := QuotientGroup.rightRel S) g)

  have I1 : ∀ g x : G, ((c g : Rep.coind S.subtype N) : G → N) x
      = ((c (x * g) : Rep.coind S.subtype N) : G → N) 1 - ((c x : Rep.coind S.subtype N) : G → N) 1 := by
    intro g x
    have h := (mem_cocycles₁_iff (c : G → Rep.coind S.subtype N)).1 c.2 x g
    have := congrArg (fun f : Rep.coind S.subtype N => (f : G → N) 1) h
    simp only [Submodule.coe_add] at this
    rw [this, Pi.add_apply]
    show _ = ((c g : Rep.coind S.subtype N) : G → N) (1 * x) + _ - _
    rw [one_mul, add_sub_cancel_right]
  have I2 : ∀ (s : S) (y : G), ((c ((s : G) * y) : Rep.coind S.subtype N) : G → N) 1
      = N.ρ s (((c y : Rep.coind S.subtype N) : G → N) 1) + ((c (s : G) : Rep.coind S.subtype N) : G → N) 1 := by
    intro s y
    have h := (mem_cocycles₁_iff (c : G → Rep.coind S.subtype N)).1 c.2 (s : G) y
    have := congrArg (fun f : Rep.coind S.subtype N => (f : G → N) 1) h
    simp only [Submodule.coe_add] at this
    rw [this, Pi.add_apply]
    congr 1
    show ((c y : Rep.coind S.subtype N) : G → N) (1 * (s : G)) = _
    rw [one_mul, ← mul_one (s : G)]
    exact (c y : Rep.coind S.subtype N).2 s 1

  let f₀fun : G → N := fun x => N.ρ ⟨x * (rep x)⁻¹, rep_spec x⟩
    (((c (rep x) : Rep.coind S.subtype N) : G → N) 1 + n)
  have rep_mul : ∀ (s : S) (g : G), rep ((s : G) * g) = rep g := fun s g => by
    show (Quotient.mk _ ((s : G) * g)).out = (Quotient.mk _ g).out
    congr 1
    apply Quotient.sound
    show @Setoid.r _ (QuotientGroup.rightRel S) ((s : G) * g) g
    rw [QuotientGroup.rightRel_apply]; simp
  have hf₀ : f₀fun ∈ Representation.coindV S.subtype N.ρ := by
    intro s x
    simp only [Subgroup.coe_subtype]
    show N.ρ ⟨(s : G) * x * (rep ((s : G) * x))⁻¹, rep_spec _⟩ _ = N.ρ s (N.ρ ⟨x * (rep x)⁻¹, rep_spec x⟩ _)
    rw [← Module.End.mul_apply, ← map_mul]
    have e : (⟨(s : G) * x * (rep ((s : G) * x))⁻¹, rep_spec _⟩ : S) = s * ⟨x * (rep x)⁻¹, rep_spec x⟩ := by
      apply Subtype.ext; simp only [Subgroup.coe_mul, rep_mul, mul_assoc]
    rw [e, rep_mul]
  refine ⟨⟨f₀fun, hf₀⟩, funext fun g => Subtype.ext (funext fun x => ?_)⟩

  rw [d₀₁_hom_apply]
  show f₀fun (x * g) - f₀fun x = ((c g : Rep.coind S.subtype N) : G → N) x
  have key : ∀ y : G, f₀fun y = ((c y : Rep.coind S.subtype N) : G → N) 1 + n := by
    intro y
    have hy : y = ((⟨y * (rep y)⁻¹, rep_spec y⟩ : S) : G) * rep y := by simp
    conv_rhs => rw [hy, I2, hn']
    show N.ρ ⟨y * (rep y)⁻¹, rep_spec y⟩ (((c (rep y) : Rep.coind S.subtype N) : G → N) 1 + n) = _
    rw [map_add]; abel
  rw [key, key, I1 g x]
  abel

end S_groupCohomology_coind_cocycles1_mem_coboundaries1_of_eval_one_mem_coboundaries1
end P2MW

-- merged from Theorems/Thm_groupCohomology_coind_cocycles1_mem_coboundaries1_of_eval_one_mem_coboundaries1.lean
section
set_option autoImplicit false

universe u

open CategoryTheory
theorem groupCohomology.coind_cocycles1_mem_coboundaries1_of_eval_one_mem_coboundaries1 {k G : Type u} [CommRing k] [Group G] (S : Subgroup G) (N : Rep.{u} k S)
    (c : groupCohomology.cocycles₁ (Rep.coind S.subtype N))
    (hc : (fun s : S => ((c (s : G) : Rep.coind S.subtype N) : G → N) 1) ∈ groupCohomology.coboundaries₁ N) :
    (c : G → Rep.coind S.subtype N) ∈ groupCohomology.coboundaries₁ (Rep.coind S.subtype N) := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_coind_cocycles1_mem_coboundaries1_of_eval_one_mem_coboundaries1.solution

end
