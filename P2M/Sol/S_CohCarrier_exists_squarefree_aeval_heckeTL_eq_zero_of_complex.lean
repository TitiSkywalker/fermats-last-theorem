import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.Transfer
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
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
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_CohCarrier_Inst
import Theorems.Thm_CohCarrier_heckeT_comp_coeff
namespace P2MW.S_CohCarrier_exists_squarefree_aeval_heckeTL_eq_zero_of_complex

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000

namespace RDesc

open Polynomial CohCarrier

variable (M : ℕ) (H : Subgroup (ZMod M)ˣ) (ℓ : ℕ) [NeZero ℓ]

theorem natT (A B : Type) [CommRing A] [CommRing B] (f : A →+ B) (φ : H1 M H A) :
    heckeTL M H B ℓ (f.comp φ) = f.comp (heckeTL M H A ℓ φ) := by
  rw [heckeTL_apply, heckeTL_apply]
  exact heckeT_comp_coeff M H ℓ f φ

theorem natT_pow (A B : Type) [CommRing A] [CommRing B] (f : A →+ B) (φ : H1 M H A) (j : ℕ) :
    (heckeTL M H B ℓ ^ j) (f.comp φ) = f.comp ((heckeTL M H A ℓ ^ j) φ) := by
  induction j with
  | zero => simp
  | succ j ih => simp only [pow_succ', Module.End.mul_apply, ih, natT]

theorem evalE (A : Type) [CommRing A] (a : ℕ → A) (s : Finset ℕ) (ψ : H1 M H A)
    (γ : Additive ↥(GammaH M H)) :
    (aeval (heckeTL M H A ℓ) (∑ j ∈ s, monomial j (a j)) ψ) γ
      = ∑ j ∈ s, a j * ((heckeTL M H A ℓ ^ j) ψ) γ := by
  rw [map_sum, LinearMap.sum_apply, AddMonoidHom.finsetSum_apply]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [aeval_monomial, Module.End.mul_apply, Module.algebraMap_end_apply, AddMonoidHom.smul_apply,
    smul_eq_mul]

theorem natAeval (A B : Type) [CommRing A] [CommRing B] [Algebra ℚ A] [Algebra ℚ B]
    (f : A →+ B) (q : ℚ[X]) (φ : H1 M H A) :
    aeval (heckeTL M H B ℓ) (q.map (algebraMap ℚ B)) (f.comp φ)
      = f.comp (aeval (heckeTL M H A ℓ) (q.map (algebraMap ℚ A)) φ) := by
  have hq : q = ∑ j ∈ Finset.range (q.natDegree + 1), monomial j (q.coeff j) :=
    q.as_sum_range' _ (Nat.lt_succ_self _)
  have hmap : ∀ (C : Type) [CommRing C] [Algebra ℚ C], q.map (algebraMap ℚ C)
      = ∑ j ∈ Finset.range (q.natDegree + 1), monomial j (algebraMap ℚ C (q.coeff j)) := by
    intro C _ _
    conv_lhs => rw [hq]
    rw [Polynomial.map_sum]
    simp only [Polynomial.map_monomial]
  refine AddMonoidHom.ext fun γ => ?_
  rw [hmap B, hmap A, evalE, AddMonoidHom.comp_apply, evalE, map_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [natT_pow, AddMonoidHom.comp_apply, ← Algebra.smul_def, ← Algebra.smul_def, map_rat_smul]

end RDesc

open Polynomial CohCarrier in
theorem solution
    (M : ℕ) [NeZero M] (H : Subgroup (ZMod M)ˣ) (ℓ : ℕ) [NeZero ℓ]
    (h : ∃ p : Polynomial ℂ, Squarefree p ∧ Polynomial.aeval (CohCarrier.heckeTL M H ℂ ℓ) p = 0)
    (K : Type) [Field K] [CharZero K] :
    ∃ p : Polynomial K, Squarefree p ∧ Polynomial.aeval (CohCarrier.heckeTL M H K ℓ) p = 0 := by
  classical
  obtain ⟨p, hp, hp0⟩ := h
  set n : ℕ := p.natDegree + 1 with hn
  let B := Module.Basis.ofVectorSpace ℚ ℂ
  let ι : ℚ →+ ℂ := (algebraMap ℚ ℂ).toAddMonoidHom
  have hι : ∀ x, ι x = algebraMap ℚ ℂ x := fun _ => rfl
  let P : Module.Basis.ofVectorSpaceIndex ℚ ℂ → ℚ[X] :=
    fun i => ∑ j ∈ Finset.range n, monomial j (B.repr (p.coeff j) i)

  have hP : ∀ i (w : H1 M H ℚ), aeval (heckeTL M H ℚ ℓ) (P i) w = 0 := by
    intro i w
    refine AddMonoidHom.ext fun γ => ?_
    have h1 : (aeval (heckeTL M H ℂ ℓ) p (ι.comp w)) γ = 0 := by rw [hp0]; rfl
    rw [p.as_sum_range' n (by omega), RDesc.evalE] at h1
    simp_rw [RDesc.natT_pow, AddMonoidHom.comp_apply, hι] at h1
    have h2 : ∑ j ∈ Finset.range n, (((heckeTL M H ℚ ℓ ^ j) w) γ) • p.coeff j = 0 := by
      rw [← h1]; exact Finset.sum_congr rfl fun j _ => by rw [Algebra.smul_def, mul_comm]
    have h3 := congrArg (B.coord i) h2
    rw [map_sum, map_zero] at h3
    simp_rw [map_smul, Module.Basis.coord_apply, smul_eq_mul] at h3
    rw [RDesc.evalE, AddMonoidHom.zero_apply, ← h3]
    exact Finset.sum_congr rfl fun j _ => mul_comm _ _

  let g : ℚ[X] := Submodule.IsPrincipal.generator (RingHom.ker (aeval (heckeTL M H ℚ ℓ)).toRingHom)
  have hg0 : aeval (heckeTL M H ℚ ℓ) g = 0 :=
    RingHom.mem_ker.mp (Submodule.IsPrincipal.generator_mem (RingHom.ker (aeval (heckeTL M H ℚ ℓ)).toRingHom))
  have hgP : ∀ i, g ∣ P i := fun i =>
    (Submodule.IsPrincipal.mem_iff_generator_dvd _).mp (RingHom.mem_ker.mpr (LinearMap.ext (hP i)))

  have hPcoeff : ∀ i k, (P i).coeff k = if k < n then B.repr (p.coeff k) i else 0 := by
    intro i k
    simp only [P, finsetSum_coeff, coeff_monomial, Finset.sum_ite_eq', Finset.mem_range]
  have hdvd : g.map (algebraMap ℚ ℂ) ∣ p := by
    let S : Finset _ := (Finset.range n).biUnion fun j => (B.repr (p.coeff j)).support
    have hpS : p = ∑ i ∈ S, C (B i) * (P i).map (algebraMap ℚ ℂ) := by
      ext k
      simp only [finsetSum_coeff, coeff_C_mul, coeff_map, hPcoeff]
      by_cases hk : k < n
      · simp only [if_pos hk]
        have hsub : (B.repr (p.coeff k)).support ⊆ S :=
          Finset.subset_biUnion_of_mem (fun j => (B.repr (p.coeff j)).support) (Finset.mem_range.mpr hk)
        calc p.coeff k = Finsupp.linearCombination ℚ B (B.repr (p.coeff k)) :=
              (B.linearCombination_repr _).symm
          _ = ∑ i ∈ S, (B.repr (p.coeff k) i) • B i := by
              rw [Finsupp.linearCombination_apply, Finsupp.sum_of_support_subset _ hsub]
              intro i _; exact zero_smul _ _
          _ = _ := Finset.sum_congr rfl fun i _ => by rw [Algebra.smul_def, mul_comm]
      · simp only [if_neg hk, map_zero, mul_zero, Finset.sum_const_zero]
        exact coeff_eq_zero_of_natDegree_lt (by omega)
    rw [hpS]
    exact Finset.dvd_sum fun i _ => Dvd.dvd.mul_left (Polynomial.map_dvd _ (hgP i)) _

  have hsep : g.Separable := by
    have h1 : (g.map (algebraMap ℚ ℂ)).Separable :=
      (PerfectField.separable_iff_squarefree.mpr hp).of_dvd hdvd
    rwa [Polynomial.separable_map] at h1
  refine ⟨g.map (algebraMap ℚ K), ((Polynomial.separable_map _).mpr hsep).squarefree, ?_⟩

  refine LinearMap.ext fun φ => AddMonoidHom.ext fun γ => ?_
  rw [LinearMap.zero_apply, AddMonoidHom.zero_apply]
  let BK := Module.Basis.ofVectorSpace ℚ K
  refine BK.forall_coord_eq_zero_iff.mp fun i => ?_
  have hnat := RDesc.natAeval M H ℓ K ℚ (BK.coord i).toAddMonoidHom g φ
  have hgg : g.map (algebraMap ℚ ℚ) = g := by ext k; simp
  rw [hgg, hg0, LinearMap.zero_apply] at hnat
  have h5 := congrArg (fun ψ : H1 M H ℚ => ψ γ) hnat
  simp only [AddMonoidHom.zero_apply, AddMonoidHom.comp_apply, LinearMap.toAddMonoidHom_coe] at h5
  exact h5.symm
