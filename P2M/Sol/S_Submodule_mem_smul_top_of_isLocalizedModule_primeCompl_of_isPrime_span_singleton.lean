import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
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
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Submodule_mem_smul_top_of_isLocalizedModule_primeCompl_of_isPrime_span_singleton

set_option autoImplicit false

open scoped Pointwise

theorem solution
    {A : Type*} [CommRing A] {M N : Type*} [AddCommGroup M] [Module A M] [Module.Projective A M]
    [AddCommGroup N] [Module A N]
    (ϖ : A) (hϖ : (Ideal.span {ϖ} : Ideal A).IsPrime)
    (𝔭 : Ideal A) [𝔭.IsPrime] (h𝔭 : ϖ ∈ 𝔭)
    (f : M →ₗ[A] N) [IsLocalizedModule 𝔭.primeCompl f]
    (m : M) (hm : f m ∈ ϖ • (⊤ : Submodule A N)) :
    m ∈ ϖ • (⊤ : Submodule A M) := by
  classical
  set S := 𝔭.primeCompl with hSdef

  obtain ⟨y, -, hy⟩ := (Submodule.mem_smul_pointwise_iff_exists _ _ _).mp hm
  obtain ⟨⟨m', s⟩, hms⟩ := IsLocalizedModule.mk'_surjective S f y
  simp only [Function.uncurry_apply_pair] at hms
  have h1 : f ((s : A) • m) = f (ϖ • m') := by
    calc f ((s : A) • m) = (s : A) • f m := f.map_smul _ _
      _ = ϖ • ((s : A) • y) := by rw [← hy, smul_comm]
      _ = ϖ • (s • IsLocalizedModule.mk' f m' s) := by rw [hms]; rfl
      _ = ϖ • f m' := by rw [IsLocalizedModule.mk'_cancel']
      _ = f (ϖ • m') := (f.map_smul _ _).symm
  obtain ⟨c, hc⟩ := (IsLocalizedModule.eq_iff_exists S f).mp h1
  have hc' : (c : A) • (s : A) • m = (c : A) • ϖ • m' := hc
  set u : A := (c : A) * (s : A) with hu
  have huS : u ∈ S := S.mul_mem c.2 s.2
  have hum : u • m = ϖ • ((c : A) • m') := by
    rw [hu, mul_smul, hc', smul_comm]
  have huϖ : u ∉ (Ideal.span {ϖ} : Ideal A) := fun h =>
    huS ((Ideal.span_singleton_le_iff_mem 𝔭).mpr h𝔭 h)

  obtain ⟨sec, hsec⟩ := Module.Projective.out (R := A) (P := M)
  set v : M →₀ A := sec m with hv
  have hcoord : ∀ i, v i ∈ (Ideal.span {ϖ} : Ideal A) := by
    intro i
    have h2 : u * v i = ϖ * sec ((c : A) • m') i := by
      have := congrArg (fun w : M →₀ A => w i) (congrArg sec hum)
      simpa only [map_smul, Finsupp.smul_apply, smul_eq_mul] using this
    have h3 : u * v i ∈ (Ideal.span {ϖ} : Ideal A) :=
      h2 ▸ Ideal.mul_mem_right _ _ (Ideal.mem_span_singleton_self ϖ)
    exact (hϖ.mem_or_mem h3).resolve_left huϖ

  have hdiv : ∀ i, ∃ b : A, ϖ * b = v i := fun i => by
    obtain ⟨b, hb⟩ := Ideal.mem_span_singleton'.mp (hcoord i)
    exact ⟨b, by rw [mul_comm, hb]⟩
  choose b hb using hdiv
  set g : M →₀ A := Finsupp.onFinset v.support (fun i => if v i = 0 then 0 else b i) (by
    intro i hi
    rw [Finsupp.mem_support_iff]
    intro h0
    exact hi (if_pos h0)) with hg
  have hϖg : ϖ • g = v := by
    ext i
    rw [Finsupp.smul_apply, hg, Finsupp.onFinset_apply, smul_eq_mul]
    by_cases h0 : v i = 0
    · rw [if_pos h0, mul_zero, h0]
    · rw [if_neg h0, hb]

  have hm' : m = ϖ • Finsupp.linearCombination A id g := by
    rw [← map_smul, hϖg, hv]
    exact (hsec m).symm
  rw [hm']
  exact Submodule.smul_mem_pointwise_smul _ _ _ Submodule.mem_top

end S_Submodule_mem_smul_top_of_isLocalizedModule_primeCompl_of_isPrime_span_singleton
end P2MW

-- merged from Theorems/Thm_Submodule_mem_smul_top_of_isLocalizedModule_primeCompl_of_isPrime_span_singleton.lean
section
set_option autoImplicit false

open scoped Pointwise

theorem Submodule.mem_smul_top_of_isLocalizedModule_primeCompl_of_isPrime_span_singleton
    {A : Type*} [CommRing A] {M N : Type*} [AddCommGroup M] [Module A M] [Module.Projective A M]
    [AddCommGroup N] [Module A N]
    (ϖ : A) (hϖ : (Ideal.span {ϖ} : Ideal A).IsPrime)
    (𝔭 : Ideal A) [𝔭.IsPrime] (h𝔭 : ϖ ∈ 𝔭)
    (f : M →ₗ[A] N) [IsLocalizedModule 𝔭.primeCompl f]
    (m : M) (hm : f m ∈ ϖ • (⊤ : Submodule A N)) :
    m ∈ ϖ • (⊤ : Submodule A M) := by p2m_exact_reverting @_root_.P2MW.S_Submodule_mem_smul_top_of_isLocalizedModule_primeCompl_of_isPrime_span_singleton.solution

end
