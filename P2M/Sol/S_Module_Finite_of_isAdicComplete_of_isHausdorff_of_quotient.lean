import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Data.Pi.Interval
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_Finite_of_isAdicComplete_of_isHausdorff_of_quotient

set_option autoImplicit false

universe u v

theorem solution
    {R : Type u} [CommRing R] (I : Ideal R) [IsAdicComplete I R]
    (M : Type v) [AddCommGroup M] [Module R M] [IsHausdorff I M]
    (h : Module.Finite R (M ⧸ (I • ⊤ : Submodule R M))) :
    Module.Finite R M := by
  classical

  obtain ⟨n, f, hf⟩ := Module.Finite.exists_fin (R := R) (M := M ⧸ (I • ⊤ : Submodule R M))
  choose s hs using fun i => Submodule.mkQ_surjective (I • ⊤ : Submodule R M) (f i)
  set N : Submodule R M := Submodule.span R (Set.range s) with hN
  have hNsup : N ⊔ I • ⊤ = ⊤ := by
    refine eq_top_iff.mpr fun x _ => ?_
    have hx : (I • ⊤ : Submodule R M).mkQ x ∈ Submodule.map (I • ⊤ : Submodule R M).mkQ N := by
      rw [hN, Submodule.map_span, ← Set.range_comp]
      have : ((I • ⊤ : Submodule R M).mkQ ∘ s) = f := funext hs
      rw [this, hf]
      exact Submodule.mem_top
    have hx' : x ∈ Submodule.comap (I • ⊤ : Submodule R M).mkQ (Submodule.map (I • ⊤ : Submodule R M).mkQ N) :=
      hx
    rwa [Submodule.comap_map_eq, Submodule.ker_mkQ] at hx'

  have hstep : ∀ (k : ℕ) (y : M), y ∈ I ^ k • (⊤ : Submodule R M) →
      ∃ a : Fin n → R, (∀ i, a i ∈ I ^ k) ∧ y - ∑ i, a i • s i ∈ I ^ (k + 1) • (⊤ : Submodule R M) := by
    intro k y hy
    have hdec : I ^ k • (⊤ : Submodule R M) = I ^ k • N ⊔ I ^ (k + 1) • (⊤ : Submodule R M) := by
      conv_lhs => rw [← hNsup, Submodule.smul_sup, ← Submodule.smul_assoc, Ideal.smul_eq_mul, ← pow_succ]
    rw [hdec, Submodule.mem_sup] at hy
    obtain ⟨u, hu, w, hw, rfl⟩ := hy
    rw [hN, Submodule.mem_ideal_smul_span_iff_exists_sum] at hu
    obtain ⟨a, ha, rfl⟩ := hu
    refine ⟨a, ha, ?_⟩
    rw [Finsupp.sum_fintype _ _ (fun i => zero_smul R (s i)), add_sub_cancel_left]
    exact hw
  choose a ha using hstep

  suffices htop : ∀ x : M, x ∈ N by
    have hT : (⊤ : Submodule R M) = N := eq_top_iff.mpr (fun x _ => htop x) |>.symm
    rw [Module.finite_def, hT, hN]
    exact Submodule.fg_span (Set.finite_range s)
  intro x

  let seq : (k : ℕ) → {y : M // y ∈ I ^ k • (⊤ : Submodule R M)} :=
    fun k => Nat.rec ⟨x, by rw [pow_zero, Ideal.one_eq_top, Submodule.top_smul]; exact Submodule.mem_top⟩
      (fun k y => ⟨y.1 - ∑ i, a k y.1 y.2 i • s i, (ha k y.1 y.2).2⟩) k
  let A : ℕ → Fin n → R := fun k => a k (seq k).1 (seq k).2
  have hA : ∀ k i, A k i ∈ I ^ k := fun k i => (ha k (seq k).1 (seq k).2).1 i
  have hseq : ∀ k, (seq (k + 1)).1 = (seq k).1 - ∑ i, A k i • s i := fun k => rfl

  let c : ℕ → Fin n → R := fun k i => ∑ j ∈ Finset.range k, A j i
  have hc : ∀ k, x - ∑ i, c k i • s i = (seq k).1 := by
    intro k
    induction k with
    | zero => simp [c]; rfl
    | succ k ih =>
      rw [hseq, ← ih]
      simp only [c, Finset.sum_range_succ, add_smul, Finset.sum_add_distrib]
      abel

  have hmemR : ∀ (m : ℕ) (r : R), r ∈ I ^ m → r ∈ (I ^ m • ⊤ : Submodule R R) := fun m r hr => by
    simpa only [smul_eq_mul, mul_one] using
      Submodule.smul_mem_smul hr (Submodule.mem_top : (1 : R) ∈ (⊤ : Submodule R R))
  have hleR : ∀ m : ℕ, (I ^ m • ⊤ : Submodule R R) ≤ (I ^ m : Ideal R) := fun m =>
    Submodule.smul_le.mpr fun r hr t _ => by rw [smul_eq_mul]; exact Ideal.mul_mem_right _ _ hr
  have hcauchy : ∀ i, ∀ {m n' : ℕ}, m ≤ n' → c m i ≡ c n' i [SMOD (I ^ m • ⊤ : Submodule R R)] := by
    intro i m n' hmn
    rw [SModEq.sub_mem]
    refine hmemR m _ ?_
    have : c m i - c n' i = -∑ j ∈ Finset.Ico m n', A j i := by
      simp only [c]
      rw [← Finset.sum_range_add_sum_Ico _ hmn]
      abel
    rw [this]
    exact Submodule.neg_mem _ (Ideal.sum_mem _ fun j hj =>
      Ideal.pow_le_pow_right (Finset.mem_Ico.mp hj).1 (hA j i))
  choose L hL using fun i => IsPrecomplete.prec (IsAdicComplete.toIsPrecomplete (I := I) (R := R)) (hcauchy i)

  have hlim : ∀ k, x - ∑ i, L i • s i ∈ I ^ k • (⊤ : Submodule R M) := by
    intro k
    have hsplit : x - ∑ i, L i • s i = (x - ∑ i, c k i • s i) + ∑ i, (c k i - L i) • s i := by
      simp only [sub_smul, Finset.sum_sub_distrib]
      abel
    rw [hsplit, hc]
    refine Submodule.add_mem _ (seq k).2 (Submodule.sum_mem _ fun i _ => ?_)
    refine Submodule.smul_mem_smul (hleR k ?_) Submodule.mem_top
    exact (SModEq.sub_mem.mp (hL i k))
  have hzero : x - ∑ i, L i • s i = 0 :=
    IsHausdorff.haus ‹IsHausdorff I M› _ fun k => by
      rw [SModEq.sub_mem, sub_zero]
      exact hlim k
  rw [sub_eq_zero] at hzero
  rw [hzero, hN]
  exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)

end S_Module_Finite_of_isAdicComplete_of_isHausdorff_of_quotient
end P2MW

-- merged from Theorems/Thm_Module_Finite_of_isAdicComplete_of_isHausdorff_of_quotient.lean
section
universe u v

theorem Module.Finite.of_isAdicComplete_of_isHausdorff_of_quotient
    {R : Type u} [CommRing R] (I : Ideal R) [IsAdicComplete I R]
    (M : Type v) [AddCommGroup M] [Module R M] [IsHausdorff I M]
    (h : Module.Finite R (M ⧸ (I • ⊤ : Submodule R M))) :
    Module.Finite R M := by p2m_exact_reverting @_root_.P2MW.S_Module_Finite_of_isAdicComplete_of_isHausdorff_of_quotient.solution

end
