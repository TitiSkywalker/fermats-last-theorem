import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Bicategory.Product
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
import Mathlib.Data.Pi.Interval
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Bicategory.Functor.StrictPseudofunctor
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_choose_two_le_of_basis_ker_linearCombination

set_option autoImplicit false

open scoped BigOperators

namespace KoszulMin

open IsLocalRing TensorProduct

abbrev LtPair (m : ℕ) : Type := {p : Fin m × Fin m // p.1 < p.2}

theorem card_ltPairs (m : ℕ) : Fintype.card (LtPair m) = m.choose 2 := by
  classical
  rw [Fintype.card_subtype, Finset.card_filter, Fintype.sum_prod_type, Finset.sum_comm]
  have h1 : ∀ j : Fin m, (∑ i : Fin m, if i < j then 1 else 0) = (j : ℕ) := by
    intro j
    rw [← Finset.card_filter, Finset.filter_gt_eq_Iio, Fin.card_Iio]
  simp_rw [h1]
  rw [Fin.sum_univ_eq_sum_range (fun i => i) m, Finset.sum_range_id, Nat.choose_two_right]

variable {R : Type} [CommRing R] {m : ℕ} (σ : Fin m → R)

def kvec (q : Fin m × Fin m) : Fin m → R :=
  Pi.single q.1 (σ q.2) - Pi.single q.2 (σ q.1)

theorem kvec_mem_ker (q : Fin m × Fin m) :
    kvec σ q ∈ LinearMap.ker (Fintype.linearCombination R σ) := by
  classical
  rw [LinearMap.mem_ker, kvec, map_sub, Fintype.linearCombination_apply_single,
    Fintype.linearCombination_apply_single, smul_eq_mul, smul_eq_mul, mul_comm, sub_self]

theorem sum_kvec_apply (c : Fin m → Fin m → R) (k : Fin m) :
    (∑ q : Fin m × Fin m, c q.1 q.2 • kvec σ q) k = ∑ l, (c k l - c l k) * σ l := by
  classical
  rw [Finset.sum_apply]
  simp only [kvec, Pi.smul_apply, Pi.sub_apply, Pi.single_apply, smul_eq_mul, mul_sub, mul_ite,
    mul_zero]
  rw [Finset.sum_sub_distrib, Fintype.sum_prod_type, Fintype.sum_prod_type, Finset.sum_comm]
  simp only [Finset.sum_ite_eq, Finset.mem_univ, if_true]
  rw [← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun l _ => (sub_mul _ _ _).symm

theorem main [IsLocalRing R]
    (hσ : ∀ c : Fin m → R, ∑ i, c i * σ i ∈ maximalIdeal R ^ 2 → ∀ i, c i ∈ maximalIdeal R)
    {ρ : ℕ} (η : Module.Basis (Fin ρ) R (LinearMap.ker (Fintype.linearCombination R σ))) :
    m.choose 2 ≤ ρ := by
  classical

  set K := LinearMap.ker (Fintype.linearCombination R σ) with hKdef
  set 𝔪 := maximalIdeal R with h𝔪
  let κ : Type := R ⧸ 𝔪
  haveI : Nontrivial κ := Ideal.Quotient.nontrivial_iff.mpr (Ideal.IsMaximal.ne_top inferInstance)

  have hK : ∀ v : K, ∀ i, (v : Fin m → R) i ∈ 𝔪 := by
    intro v i
    apply hσ
    have hv := v.2
    rw [LinearMap.mem_ker, Fintype.linearCombination_apply] at hv
    simp only [smul_eq_mul] at hv
    rw [hv]
    exact Submodule.zero_mem _

  have hmK : ∀ w : K, w ∈ (𝔪 • ⊤ : Submodule R K) → ∀ i, (w : Fin m → R) i ∈ 𝔪 ^ 2 := by
    intro w hw
    refine Submodule.smul_induction_on (p := fun w : K => ∀ i, (w : Fin m → R) i ∈ 𝔪 ^ 2) hw ?_ ?_
    · intro r hr n _ i
      rw [Submodule.coe_smul, Pi.smul_apply, smul_eq_mul, pow_two]
      exact Ideal.mul_mem_mul hr (hK n i)
    · intro x y hx hy i
      rw [Submodule.coe_add, Pi.add_apply]
      exact Ideal.add_mem _ (hx i) (hy i)

  let kv : LtPair m → K := fun p => ⟨kvec σ p.1, kvec_mem_ker σ p.1⟩
  have hkv : ∀ p : LtPair m, ((kv p : K) : Fin m → R) = kvec σ p.1 := fun p => rfl
  let fam : LtPair m → κ ⊗[R] K := fun p => (1 : κ) ⊗ₜ[R] kv p

  have hli : LinearIndependent κ fam := by
    rw [Fintype.linearIndependent_iff]
    intro g hg p₀

    obtain ⟨G, hG⟩ : ∃ G : LtPair m → R, ∀ p, Ideal.Quotient.mk 𝔪 (G p) = g p :=
      ⟨fun p => (Ideal.Quotient.mk_surjective (g p)).choose,
        fun p => (Ideal.Quotient.mk_surjective (g p)).choose_spec⟩
    set w : K := ∑ p, G p • kv p with hw

    have h1w : (1 : κ) ⊗ₜ[R] w = 0 := by
      rw [hw, TensorProduct.tmul_sum, ← hg]
      refine Finset.sum_congr rfl fun p _ => ?_
      rw [← hG p, ← Ideal.Quotient.algebraMap_eq, algebraMap_smul, TensorProduct.tmul_smul]
    have hwmem : w ∈ (𝔪 • ⊤ : Submodule R K) := by
      have h := congrArg (TensorProduct.quotTensorEquivQuotSMul K 𝔪) h1w
      rw [TensorProduct.quotTensorEquivQuotSMul_mk_one_tmul, LinearEquiv.map_zero,
        Submodule.Quotient.mk_eq_zero] at h
      exact h
    have hcoord := hmK w hwmem

    let c : Fin m → Fin m → R := fun i j => if h : i < j then G ⟨(i, j), h⟩ else 0
    have hwc : (w : Fin m → R) = ∑ q : Fin m × Fin m, c q.1 q.2 • kvec σ q := by
      rw [hw, Submodule.coe_sum]
      simp only [Submodule.coe_smul, hkv]
      have hGc : ∀ p : LtPair m, G p • kvec σ p.1 =
          (fun q : Fin m × Fin m => c q.1 q.2 • kvec σ q) p.1 := by
        rintro ⟨⟨i, j⟩, hij⟩
        simp only [c, dif_pos hij]
      calc ∑ p : LtPair m, G p • kvec σ p.1
          = ∑ p : LtPair m, (fun q : Fin m × Fin m => c q.1 q.2 • kvec σ q) p.1 :=
            Finset.sum_congr rfl fun p _ => hGc p
        _ = ∑ q ∈ Finset.univ.filter (fun q : Fin m × Fin m => q.1 < q.2),
              (fun q : Fin m × Fin m => c q.1 q.2 • kvec σ q) q :=
            (Finset.sum_subtype (p := fun q : Fin m × Fin m => q.1 < q.2)
              (Finset.univ.filter fun q : Fin m × Fin m => q.1 < q.2)
              (fun q => by simp) (fun q : Fin m × Fin m => c q.1 q.2 • kvec σ q)).symm
        _ = ∑ q, c q.1 q.2 • kvec σ q := by
            rw [Finset.sum_filter]
            refine Finset.sum_congr rfl fun q _ => ?_
            by_cases hq : q.1 < q.2
            · simp only [if_pos hq]
            · simp only [if_neg hq, c, dif_neg hq, zero_smul]

    obtain ⟨⟨k, l⟩, hkl⟩ := p₀
    have hk : (w : Fin m → R) k = ∑ j, (c k j - c j k) * σ j := by
      rw [hwc, sum_kvec_apply]
    have hmem := hσ (fun j => c k j - c j k) (hk ▸ hcoord k) l
    have hc1 : c k l = G ⟨(k, l), hkl⟩ := by simp only [c, dif_pos hkl]
    have hc2 : c l k = 0 := by simp only [c, dif_neg (not_lt.mpr hkl.le)]
    simp only [hc1, hc2, sub_zero] at hmem
    rw [← hG]
    exact Ideal.Quotient.eq_zero_iff_mem.mpr hmem

  let β := Algebra.TensorProduct.basis κ η
  haveI : Module.Finite κ (κ ⊗[R] K) := Module.Finite.of_basis β
  have hle := hli.fintype_card_le_finrank
  rw [Module.finrank_eq_card_basis β, Fintype.card_fin] at hle
  simpa only [card_ltPairs] using hle

end KoszulMin

theorem solution
    {R : Type} [CommRing R] [IsLocalRing R] {m : ℕ} (σ : Fin m → R)
    (hσ : ∀ c : Fin m → R, ∑ i, c i * σ i ∈ IsLocalRing.maximalIdeal R ^ 2 →
      ∀ i, c i ∈ IsLocalRing.maximalIdeal R)
    {ρ : ℕ} (η : Module.Basis (Fin ρ) R (LinearMap.ker (Fintype.linearCombination R σ))) :
    m.choose 2 ≤ ρ :=
  KoszulMin.main σ hσ η

end S_IsLocalRing_choose_two_le_of_basis_ker_linearCombination
end P2MW

-- merged from Theorems/Thm_IsLocalRing_choose_two_le_of_basis_ker_linearCombination.lean
section
set_option autoImplicit false

open scoped BigOperators

theorem IsLocalRing.choose_two_le_of_basis_ker_linearCombination
    {R : Type} [CommRing R] [IsLocalRing R] {m : ℕ} (σ : Fin m → R)
    (hσ : ∀ c : Fin m → R, ∑ i, c i * σ i ∈ IsLocalRing.maximalIdeal R ^ 2 →
      ∀ i, c i ∈ IsLocalRing.maximalIdeal R)
    {ρ : ℕ} (η : Module.Basis (Fin ρ) R (LinearMap.ker (Fintype.linearCombination R σ))) :
    m.choose 2 ≤ ρ := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_choose_two_le_of_basis_ker_linearCombination.solution

end
