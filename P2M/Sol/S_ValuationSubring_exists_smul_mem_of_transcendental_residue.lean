import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.NthRootLemmas
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.SumTwoSquares
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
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
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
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
import Mathlib.NumberTheory.Zsqrtd.QuadraticReciprocity
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationSubring_exists_smul_mem_of_transcendental_residue

open Polynomial

namespace ValuationSubring
p2m_export "ValuationSubring" "subtype algebraMap_apply ext zero_mem valuation_le_one_iff valuation valuation_eq_one_iff"
namespace A36FE
p2m_open "ValuationSubring"

theorem aeval_eq_linearCombination {K B : Type*} [CommRing K] [Ring B] [Algebra K B]
    (x : B) (p : Polynomial K) :
    Polynomial.aeval x p = Finsupp.linearCombination K (fun j : ℕ => x ^ j) p.toFinsupp.coeff := by
  rcases p with ⟨q⟩
  simp only [Polynomial.aeval_def, Polynomial.eval₂_eq_sum, Polynomial.sum_def,
    Polynomial.support_ofFinsupp, Polynomial.coeff_ofFinsupp, Finsupp.linearCombination_apply,
    Finsupp.sum, Algebra.smul_def]

theorem linearIndependent_pow_of_transcendental {K B : Type*} [Field K] [Ring B] [Algebra K B]
    {x : B} (hx : Transcendental K x) : LinearIndependent K (fun j : ℕ => x ^ j) := by
  rw [linearIndependent_iff]
  rw [transcendental_iff] at hx
  intro l hl
  have := hx ⟨.ofCoeff l⟩ (by rw [aeval_eq_linearCombination]; exact hl)
  exact AddMonoidAlgebra.ofCoeff_eq_zero.mp (Polynomial.ofFinsupp_eq_zero.mp this)

variable {L : Type*} [Field L] {A : ValuationSubring L}
  {F : Type*} [Field F] [Algebra L F]
  {O : ValuationSubring F} (hO : ∀ x : L, algebraMap L F x ∈ O ↔ x ∈ A)
  {Fbar : Type*} [Field Fbar] [Algebra (IsLocalRing.ResidueField A) Fbar]
  {ρ : O →+* Fbar} (hker : RingHom.ker ρ = IsLocalRing.maximalIdeal O)
  (hρ : ∀ a : A, ρ ⟨algebraMap L F a, (hO a).mpr a.2⟩ =
      algebraMap (IsLocalRing.ResidueField A) Fbar (IsLocalRing.residue A a))
  {f : F} {hf : f ∈ O}
  (htr : Transcendental (IsLocalRing.ResidueField A) (ρ ⟨f, hf⟩))

include hker in

theorem valuation_eq_one_of_residue_ne_zero (x : O) (hx : ρ x ≠ 0) :
    O.valuation (x : F) = 1 := by
  have hu : IsUnit x := by
    rw [← IsLocalRing.notMem_maximalIdeal, ← hker, RingHom.mem_ker]
    exact hx
  exact (O.valuation_eq_one_iff x).mp hu

include hker in

theorem residue_ne_zero_of_valuation_eq_one (x : O) (hx : O.valuation (x : F) = 1) :
    ρ x ≠ 0 := by
  have hu : IsUnit x := (O.valuation_eq_one_iff x).mpr hx
  rw [← IsLocalRing.notMem_maximalIdeal, ← hker, RingHom.mem_ker] at hu
  exact hu

include hO in
theorem algebraMap_mem_of_valuation_le {x y : L} (hy : y ≠ 0)
    (hle : O.valuation (algebraMap L F x) ≤ O.valuation (algebraMap L F y)) :
    y⁻¹ * x ∈ A := by
  rw [← hO, ← O.valuation_le_one_iff, map_mul, map_inv₀, map_mul, map_inv₀]
  have hy' : O.valuation (algebraMap L F y) ≠ 0 := by
    rw [ne_eq, map_eq_zero, map_eq_zero]; exact hy
  calc (O.valuation (algebraMap L F y))⁻¹ * O.valuation (algebraMap L F x)
      ≤ (O.valuation (algebraMap L F y))⁻¹ * O.valuation (algebraMap L F y) :=
        mul_le_mul_right hle _
    _ = 1 := inv_mul_cancel₀ hy'

include hO hker hρ htr in

theorem exists_valuation_aeval_eq (r : L[X]) (hr : r ≠ 0) :
    ∃ d : L, d ≠ 0 ∧ O.valuation (aeval f r) = O.valuation (algebraMap L F d) := by
  classical
  set v := O.valuation with hv
  set n := r.natDegree + 1 with hn
  obtain ⟨i₀, hi₀, hmax⟩ := (Finset.range n).exists_max_image
    (fun i => v (algebraMap L F (r.coeff i))) ⟨0, by simp [hn]⟩
  set d := r.coeff i₀ with hd

  have hd0 : d ≠ 0 := by
    intro h0
    apply hr
    ext i
    rw [Polynomial.coeff_zero]
    by_cases hi : i < n
    · have hle := hmax i (Finset.mem_range.mpr hi)
      have h0' : v (algebraMap L F (r.coeff i₀)) = 0 := by
        rw [map_eq_zero, map_eq_zero]; exact h0
      rw [h0', le_zero_iff, map_eq_zero, map_eq_zero] at hle
      exact hle
    · exact Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)

  have hq : ∀ i, d⁻¹ * r.coeff i ∈ A := by
    intro i
    by_cases hi : i < n
    · exact algebraMap_mem_of_valuation_le hO hd0 (hmax i (Finset.mem_range.mpr hi))
    · rw [Polynomial.coeff_eq_zero_of_natDegree_lt (by omega), mul_zero]
      exact zero_mem _
  let a : ℕ → A := fun i => ⟨d⁻¹ * r.coeff i, hq i⟩
  have hai₀ : a i₀ = 1 := Subtype.ext (by
    change d⁻¹ * r.coeff i₀ = 1
    rw [← hd]; exact inv_mul_cancel₀ hd0)

  let cO : A → O := fun b => ⟨algebraMap L F b, (hO b).mpr b.2⟩
  let fO : O := ⟨f, hf⟩
  let G : O := ∑ i ∈ Finset.range n, cO (a i) * fO ^ i

  have hρG : ρ G = ∑ i ∈ Finset.range n,
      (IsLocalRing.residue A (a i)) • (ρ fO) ^ i := by
    simp only [G, map_sum, map_mul, map_pow]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Algebra.smul_def, ← hρ (a i)]
  have hρG0 : ρ G ≠ 0 := by
    intro h0
    have hli := linearIndependent_pow_of_transcendental htr
    rw [linearIndependent_iff'] at hli
    have := hli (Finset.range n) (fun i => IsLocalRing.residue A (a i)) (by rw [← hρG, h0]) i₀ hi₀
    rw [hai₀, map_one] at this
    exact one_ne_zero this
  have hvG : v (G : F) = 1 := valuation_eq_one_of_residue_ne_zero hker G hρG0

  have hcoeG : ((G : O) : F) = ∑ i ∈ Finset.range n, algebraMap L F (d⁻¹ * r.coeff i) * f ^ i := by
    change O.subtype G = _
    rw [map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_mul, map_pow]
    rfl
  have haeval : aeval f r = algebraMap L F d * (G : F) := by
    rw [hcoeG, Finset.mul_sum, Polynomial.aeval_eq_sum_range]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Algebra.smul_def, ← mul_assoc, ← map_mul, mul_inv_cancel_left₀ hd0]
  refine ⟨d, hd0, ?_⟩
  rw [haeval, map_mul, hvG, mul_one]

include hO hker hρ htr in

theorem exists_valuation_eq_of_mem_adjoin {y : F}
    (hy : y ∈ IntermediateField.adjoin L ({f} : Set F)) (hy0 : y ≠ 0) :
    ∃ d : L, d ≠ 0 ∧ O.valuation y = O.valuation (algebraMap L F d) := by
  rw [IntermediateField.mem_adjoin_simple_iff] at hy
  obtain ⟨r, s, rfl⟩ := hy
  have hr0 : aeval f r ≠ 0 := by
    intro h0; apply hy0; rw [h0, zero_div]
  have hs0 : aeval f s ≠ 0 := by
    intro h0; apply hy0; rw [h0, div_zero]
  have hr : r ≠ 0 := by rintro rfl; exact hr0 (map_zero _)
  have hs : s ≠ 0 := by rintro rfl; exact hs0 (map_zero _)
  obtain ⟨dr, hdr0, hdr⟩ := exists_valuation_aeval_eq hO hker hρ htr r hr
  obtain ⟨ds, hds0, hds⟩ := exists_valuation_aeval_eq hO hker hρ htr s hs
  refine ⟨dr / ds, div_ne_zero hdr0 hds0, ?_⟩
  rw [map_div₀, hdr, hds, ← map_div₀, ← map_div₀]

include hO hker hρ htr in

theorem exists_smul_of_valuation_eq [IsAlgClosed L] {h : F} (hh : h ≠ 0) {i j : ℕ} (hij : i < j)
    {ci cj : F} (hci : ci ∈ IntermediateField.adjoin L ({f} : Set F))
    (hcj : cj ∈ IntermediateField.adjoin L ({f} : Set F)) (hci0 : ci ≠ 0) (hcj0 : cj ≠ 0)
    (heq : O.valuation (ci * h ^ i) = O.valuation (cj * h ^ j)) :
    ∃ c : L, ∃ hc : c • h ∈ O, ρ ⟨c • h, hc⟩ ≠ 0 := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_lt hij

  set m := n + 1 with hm
  have hm0 : m ≠ 0 := by omega
  have hvh : O.valuation h ≠ 0 := by rwa [ne_eq, map_eq_zero]
  have hvcj : O.valuation cj ≠ 0 := by rwa [ne_eq, map_eq_zero]
  obtain ⟨di, hdi0, hdi⟩ := exists_valuation_eq_of_mem_adjoin hO hker hρ htr hci hci0
  obtain ⟨dj, hdj0, hdj⟩ := exists_valuation_eq_of_mem_adjoin hO hker hρ htr hcj hcj0

  have hpow : O.valuation h ^ m = O.valuation (algebraMap L F (dj⁻¹ * di)) := by
    have e1 : O.valuation ci * O.valuation h ^ i =
        (O.valuation cj * O.valuation h ^ m) * O.valuation h ^ i := by
      have e0 := heq
      rw [map_mul, map_pow, map_mul, map_pow, show i + n + 1 = i + m by omega, pow_add] at e0
      rw [e0, mul_assoc, mul_comm (O.valuation h ^ i) (O.valuation h ^ m)]
    have e2 : O.valuation ci = O.valuation cj * O.valuation h ^ m :=
      mul_right_cancel₀ (pow_ne_zero _ hvh) e1
    rw [map_mul, map_inv₀, map_mul, map_inv₀, ← hdi, ← hdj, e2, inv_mul_cancel_left₀ hvcj]
  set e : L := dj⁻¹ * di with he
  have he0 : e ≠ 0 := mul_ne_zero (inv_ne_zero hdj0) hdi0
  obtain ⟨c, hc⟩ := IsAlgClosed.exists_pow_nat_eq e⁻¹ (Nat.pos_of_ne_zero hm0)

  have hone : O.valuation (c • h) ^ m = 1 := by
    rw [Algebra.smul_def, map_mul, mul_pow, hpow, ← map_pow, ← map_pow, hc, ← map_mul,
      ← map_mul, inv_mul_cancel₀ he0, map_one, map_one]
  have hone' : O.valuation (c • h) = 1 :=
    le_antisymm ((pow_le_one_iff hm0).mp hone.le) ((one_le_pow_iff hm0).mp hone.ge)
  have hmem : c • h ∈ O := (O.valuation_le_one_iff _).mp hone'.le
  exact ⟨c, hmem, residue_ne_zero_of_valuation_eq_one hker ⟨c • h, hmem⟩ hone'⟩

include hO hker hρ htr in

theorem exists_smul_mem [IsAlgClosed L]
    [Algebra.IsAlgebraic (IntermediateField.adjoin L ({f} : Set F)) F]
    (h : F) (hh : h ≠ 0) :
    ∃ c : L, ∃ hc : c • h ∈ O, ρ ⟨c • h, hc⟩ ≠ 0 := by
  classical
  set K := IntermediateField.adjoin L ({f} : Set F) with hK
  set v := O.valuation with hv
  obtain ⟨p, hp0, hp⟩ := (Algebra.IsAlgebraic.isAlgebraic (R := K) h)
  set N := p.natDegree + 1 with hN

  let t : ℕ → F := fun i => ((p.coeff i : K) : F) * h ^ i
  have hsum : ∑ i ∈ Finset.range N, t i = 0 := by
    have e : aeval h p = ∑ i ∈ Finset.range N, t i := by
      rw [Polynomial.aeval_eq_sum_range]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Algebra.smul_def, IntermediateField.algebraMap_apply]
    rw [← e, hp]

  have hlead : t p.natDegree ≠ 0 := by
    have h1 : ((p.coeff p.natDegree : K) : F) ≠ 0 := by
      have : p.coeff p.natDegree ≠ 0 := by
        rw [Polynomial.coeff_natDegree]; exact Polynomial.leadingCoeff_ne_zero.mpr hp0
      exact_mod_cast this
    exact mul_ne_zero h1 (pow_ne_zero _ hh)
  have hleadmem : p.natDegree ∈ Finset.range N := Finset.mem_range.mpr (by omega)

  obtain ⟨j₀, hj₀, hmax⟩ := (Finset.range N).exists_max_image (fun i => v (t i))
    ⟨p.natDegree, hleadmem⟩
  have hvj₀ : v (t j₀) ≠ 0 := by
    intro h0
    have := hmax p.natDegree hleadmem
    rw [h0, le_zero_iff, map_eq_zero] at this
    exact hlead this

  have hex : ∃ i₁ ∈ Finset.range N \ {j₀}, ¬ v (t i₁) < v (t j₀) := by
    by_contra hall
    push Not at hall
    have := Valuation.map_sum_eq_of_lt v hj₀ hall
    rw [hsum, map_zero] at this
    exact hvj₀ this.symm
  obtain ⟨i₁, hi₁, hnot⟩ := hex
  rw [Finset.mem_sdiff, Finset.mem_singleton] at hi₁
  have hEq : v (t i₁) = v (t j₀) := le_antisymm (hmax i₁ hi₁.1) (not_lt.mp hnot)
  have hvi₁ : v (t i₁) ≠ 0 := hEq ▸ hvj₀

  have hc0 : ∀ i, v (t i) ≠ 0 → ((p.coeff i : K) : F) ≠ 0 := by
    intro i hi h0
    apply hi
    show v (((p.coeff i : K) : F) * h ^ i) = 0
    rw [h0, zero_mul, map_zero]

  rcases lt_or_gt_of_ne hi₁.2 with hlt | hgt
  · exact exists_smul_of_valuation_eq hO hker hρ htr hh hlt (p.coeff i₁).2 (p.coeff j₀).2
      (hc0 i₁ hvi₁) (hc0 j₀ hvj₀) hEq
  · exact exists_smul_of_valuation_eq hO hker hρ htr hh hgt (p.coeff j₀).2 (p.coeff i₁).2
      (hc0 j₀ hvj₀) (hc0 i₁ hvi₁) hEq.symm

end ValuationSubring.A36FE

theorem solution
    {L : Type*} [Field L] [IsAlgClosed L] (A : ValuationSubring L)
    {F : Type*} [Field F] [Algebra L F]
    (O : ValuationSubring F) (hO : ∀ x : L, algebraMap L F x ∈ O ↔ x ∈ A)
    {Fbar : Type*} [Field Fbar] [Algebra (IsLocalRing.ResidueField A) Fbar]
    (ρ : O →+* Fbar) (hker : RingHom.ker ρ = IsLocalRing.maximalIdeal O)
    (hρ : ∀ a : A, ρ ⟨algebraMap L F a, (hO a).mpr a.2⟩ =
      algebraMap (IsLocalRing.ResidueField A) Fbar (IsLocalRing.residue A a))
    (f : F) (hf : f ∈ O)
    (htr : Transcendental (IsLocalRing.ResidueField A) (ρ ⟨f, hf⟩))
    [Algebra.IsAlgebraic (IntermediateField.adjoin L ({f} : Set F)) F]
    (h : F) (hh : h ≠ 0) :
    ∃ c : L, ∃ hc : c • h ∈ O, ρ ⟨c • h, hc⟩ ≠ 0 :=
  ValuationSubring.A36FE.exists_smul_mem hO hker hρ htr h hh

end S_ValuationSubring_exists_smul_mem_of_transcendental_residue
end P2MW

-- merged from Theorems/Thm_ValuationSubring_exists_smul_mem_of_transcendental_residue.lean
section
theorem ValuationSubring.exists_smul_mem_of_transcendental_residue
    {L : Type*} [Field L] [IsAlgClosed L] (A : ValuationSubring L)
    {F : Type*} [Field F] [Algebra L F]
    (O : ValuationSubring F) (hO : ∀ x : L, algebraMap L F x ∈ O ↔ x ∈ A)
    {Fbar : Type*} [Field Fbar] [Algebra (IsLocalRing.ResidueField A) Fbar]
    (ρ : O →+* Fbar) (hker : RingHom.ker ρ = IsLocalRing.maximalIdeal O)
    (hρ : ∀ a : A, ρ ⟨algebraMap L F a, (hO a).mpr a.2⟩ =
      algebraMap (IsLocalRing.ResidueField A) Fbar (IsLocalRing.residue A a))
    (f : F) (hf : f ∈ O)
    (htr : Transcendental (IsLocalRing.ResidueField A) (ρ ⟨f, hf⟩))
    [Algebra.IsAlgebraic (IntermediateField.adjoin L ({f} : Set F)) F]
    (h : F) (hh : h ≠ 0) :
    ∃ c : L, ∃ hc : c • h ∈ O, ρ ⟨c • h, hc⟩ ≠ 0 := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_exists_smul_mem_of_transcendental_residue.solution

end
