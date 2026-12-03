import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Ring.WithZero
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.UniformSpace
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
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
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Valued_exists_mulVec_add_eq_of_v_det_eq_one

set_option autoImplicit false

namespace NewtonNA

open Matrix

variable {K : Type} [Field K] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀]

theorem v_sum_le {ι : Type} (s : Finset ι) (f : ι → K) (g : Γ₀) (h : ∀ i ∈ s, Valued.v (f i) ≤ g) :
    Valued.v (∑ i ∈ s, f i) ≤ g :=
  Valuation.map_sum_le _ h

theorem v_det_le_one {n : ℕ} (M : Matrix (Fin n) (Fin n) K) (hM : ∀ i j, Valued.v (M i j) ≤ 1) :
    Valued.v M.det ≤ 1 := by
  rw [Matrix.det_apply']
  refine v_sum_le _ _ _ fun σ _ => ?_
  rw [map_mul, map_prod]
  have hsign : Valued.v ((Equiv.Perm.sign σ : ℤ) : K) = 1 := by
    rcases Int.units_eq_one_or (Equiv.Perm.sign σ) with h | h
    · rw [h]; simp
    · rw [h]; simp
  rw [hsign, one_mul]
  exact Finset.prod_le_one' fun i _ => hM _ _

theorem v_adjugate_le_one {n : ℕ} (M : Matrix (Fin n) (Fin n) K) (hM : ∀ i j, Valued.v (M i j) ≤ 1) (i j : Fin n) :
    Valued.v (M.adjugate i j) ≤ 1 := by
  rw [Matrix.adjugate_apply]
  refine v_det_le_one _ fun k l => ?_
  rw [Matrix.updateRow_apply]
  split_ifs with h
  · rw [Pi.single_apply]
    split_ifs <;> simp
  · exact hM k l

theorem v_inv_le_one {n : ℕ} (M : Matrix (Fin n) (Fin n) K) (hM : ∀ i j, Valued.v (M i j) ≤ 1)
    (hdet : Valued.v M.det = 1) (i j : Fin n) : Valued.v (M⁻¹ i j) ≤ 1 := by
  rw [Matrix.inv_def, Matrix.smul_apply, smul_eq_mul, map_mul, Ring.inverse_eq_inv', map_inv₀, hdet, inv_one, one_mul]
  exact v_adjugate_le_one M hM i j

theorem v_mulVec_le {n : ℕ} (M : Matrix (Fin n) (Fin n) K) (hM : ∀ i j, Valued.v (M i j) ≤ 1)
    (w : Fin n → K) (τ : Γ₀) (hw : ∀ j, Valued.v (w j) ≤ τ) (i : Fin n) :
    Valued.v ((M *ᵥ w) i) ≤ τ := by
  change Valued.v (∑ j, M i j * w j) ≤ τ
  refine v_sum_le _ _ _ fun j _ => ?_
  rw [map_mul]
  exact mul_le_of_le_one_left' (hM i j) |>.trans (hw j)

end NewtonNA

namespace NewtonNA

variable {K : Type} [Field K] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀]

theorem exists_eq_restrict (γ : (MonoidWithZeroHom.ValueGroup₀ (MonoidWithZeroHom.ofClass (Valued.v : Valuation K Γ₀)))ˣ) :
    ∃ w : K, w ≠ 0 ∧ (Valued.v : Valuation K Γ₀).restrict w = (γ : MonoidWithZeroHom.ValueGroup₀ (MonoidWithZeroHom.ofClass (Valued.v : Valuation K Γ₀))) := by
  obtain ⟨w, hw⟩ := MonoidWithZeroHom.ValueGroup₀.restrict₀_surjective (MonoidWithZeroHom.ofClass (Valued.v : Valuation K Γ₀)) γ
  refine ⟨w, ?_, hw⟩
  intro h0
  rw [h0, map_zero] at hw
  exact γ.ne_zero hw.symm

theorem eventually_lt_of_tendsto {f : ℕ → K} {a : K} (h : Filter.Tendsto f Filter.atTop (nhds a))
    (w : K) (hw : w ≠ 0) : ∃ N : ℕ, ∀ k, N ≤ k → Valued.v (f k - a) < Valued.v w := by
  have hw' : (Valued.v : Valuation K Γ₀).restrict w ≠ 0 :=
    ((Valuation.restrict_pos_iff (Valued.v : Valuation K Γ₀) w).2 (zero_lt_iff.2 ((Valuation.ne_zero_iff _).2 hw))).ne'
  have hmem : {x : K | (Valued.v : Valuation K Γ₀).restrict (x - a) < (Units.mk0 _ hw' : (MonoidWithZeroHom.ValueGroup₀ (MonoidWithZeroHom.ofClass (Valued.v : Valuation K Γ₀)))ˣ).1} ∈ nhds a :=
    Valued.mem_nhds.2 ⟨Units.mk0 _ hw', fun x hx => hx⟩
  have hev := h hmem
  rw [Filter.mem_map, Filter.mem_atTop_sets] at hev
  obtain ⟨N, hN⟩ := hev
  refine ⟨N, fun k hk => ?_⟩
  have := hN k hk
  simp only [Set.mem_preimage, Set.mem_setOf_eq, Units.val_mk0] at this
  exact (Valuation.restrict_lt_iff _).1 this

theorem exists_tendsto_of_v_sub_le_pow [CompleteSpace K]
    (hrk : ∀ x y : K, Valued.v x < 1 → y ≠ 0 → ∃ m : ℕ, Valued.v x ^ m ≤ Valued.v y)
    (x₀ : K) (hx₀0 : Valued.v x₀ ≠ 0) (hx₀ : Valued.v x₀ < 1) (f : ℕ → K)
    (hf : ∀ a b : ℕ, a ≤ b → Valued.v (f b - f a) ≤ Valued.v x₀ ^ (a + 1)) :
    ∃ a : K, Filter.Tendsto f Filter.atTop (nhds a) := by
  apply cauchySeq_tendsto_of_complete
  rw [CauchySeq, Valued.cauchy_iff]
  refine ⟨Filter.map_neBot, fun γ => ?_⟩
  obtain ⟨w, hw, hγ⟩ := exists_eq_restrict γ
  obtain ⟨m, hm⟩ := hrk x₀ w hx₀ hw
  refine ⟨f '' Set.Ici m, Filter.mem_map.2 (Filter.mem_of_superset (Filter.Ici_mem_atTop m) (Set.subset_preimage_image _ _)), ?_⟩
  rintro x ⟨a, ha, rfl⟩ y ⟨b, hb, rfl⟩
  rw [← hγ, Valuation.restrict_lt_iff]
  have key : ∀ a b : ℕ, m ≤ a → a ≤ b → Valued.v (f b - f a) < Valued.v w := by
    intro a b ha hab
    refine (hf a b hab).trans_lt ?_
    calc Valued.v x₀ ^ (a + 1) ≤ Valued.v x₀ ^ (m + 1) := pow_le_pow_right_of_le_one' hx₀.le (by omega)
      _ = Valued.v x₀ ^ m * Valued.v x₀ := pow_succ _ _
      _ < Valued.v x₀ ^ m * 1 := mul_lt_mul_of_pos_left hx₀ (pow_pos (zero_lt_iff.2 hx₀0) m)
      _ = Valued.v x₀ ^ m := mul_one _
      _ ≤ Valued.v w := hm
  rcases le_total a b with hab | hba
  · exact key a b ha hab
  · rw [Valuation.map_sub_swap]; exact key b a hb hba

end NewtonNA

open Matrix NewtonNA in
theorem solution
    {K : Type} [Field K] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀] [CompleteSpace K]
    (hrk : ∀ x y : K, Valued.v x < 1 → y ≠ 0 → ∃ m : ℕ, Valued.v x ^ m ≤ Valued.v y)
    {n : ℕ} (A : Matrix (Fin n) (Fin n) K) (hA : ∀ i j : Fin n, Valued.v (A i j) ≤ 1)
    (hdet : Valued.v A.det = 1)
    (R : (Fin n → K) → (Fin n → K)) (hR0 : R 0 = 0)
    (hR : ∀ (ε ε' : Fin n → K) (s t : Γ₀), s < 1 → (∀ j, Valued.v (ε j) ≤ s) → (∀ j, Valued.v (ε' j) ≤ s) →
      (∀ j, Valued.v (ε j - ε' j) ≤ t) → ∀ i, Valued.v (R ε i - R ε' i) ≤ t * s)
    (y : Fin n → K) (s : Γ₀) (hs : s < 1) (hy : ∀ i, Valued.v (y i) ≤ s) :
    ∃ ε : Fin n → K, (∀ i, Valued.v (ε i) ≤ s) ∧ A.mulVec ε + R ε = y := by
  classical

  set σ : Γ₀ := Finset.univ.sup (fun i => Valued.v (y i)) with hσ
  have hyσ : ∀ i, Valued.v (y i) ≤ σ := fun i => Finset.le_sup (f := fun i => Valued.v (y i)) (Finset.mem_univ i)
  have hσs : σ ≤ s := Finset.sup_le fun i _ => hy i
  have hσ1 : σ < 1 := hσs.trans_lt hs
  by_cases hσ0 : σ = 0
  · have hy0 : y = 0 := by
      funext i
      exact (Valuation.zero_iff _).1 (le_antisymm (hσ0 ▸ hyσ i) zero_le')
    refine ⟨0, fun i => by simp, ?_⟩
    rw [hy0, Matrix.mulVec_zero, hR0, add_zero]
  have hne : (Finset.univ : Finset (Fin n)).Nonempty := by
    by_contra h
    rw [Finset.not_nonempty_iff_eq_empty] at h
    apply hσ0
    have : σ ≤ 0 := by rw [hσ, h, Finset.sup_empty]; exact bot_le
    exact le_antisymm this zero_le'
  obtain ⟨i₀, -, hi₀⟩ := Finset.exists_mem_eq_sup _ hne (fun i => Valued.v (y i))
  have hσx : σ = Valued.v (y i₀) := hi₀
  have hx₀0 : Valued.v (y i₀) ≠ 0 := hσx ▸ hσ0
  have hx₀ne : y i₀ ≠ 0 := (Valuation.ne_zero_iff _).1 hx₀0
  have hx₀1 : Valued.v (y i₀) < 1 := hσx ▸ hσ1

  have hdet0 : A.det ≠ 0 := (Valuation.ne_zero_iff Valued.v).1 (by rw [hdet]; exact one_ne_zero)
  have hB : ∀ i j, Valued.v (A⁻¹ i j) ≤ 1 := v_inv_le_one A hA hdet
  have hAB : ∀ w : Fin n → K, A *ᵥ (A⁻¹ *ᵥ w) = w := by
    intro w
    rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.2 hdet0), Matrix.one_mulVec]

  set T : (Fin n → K) → (Fin n → K) := fun ε => A⁻¹ *ᵥ (y - R ε) with hT
  set e : ℕ → (Fin n → K) := fun k => (T^[k]) 0 with he
  have e0 : e 0 = 0 := rfl
  have esucc' : ∀ k, e (k + 1) = T (e k) := fun k => Function.iterate_succ_apply' T k 0
  have esucc : ∀ k, e (k + 1) = A⁻¹ *ᵥ (y - R (e k)) := fun k => Function.iterate_succ_apply' T k 0
  have hTsub : ∀ a b : Fin n → K, T a - T b = A⁻¹ *ᵥ (R b - R a) := by
    intro a b
    show A⁻¹ *ᵥ (y - R a) - A⁻¹ *ᵥ (y - R b) = A⁻¹ *ᵥ (R b - R a)
    rw [← Matrix.mulVec_sub, sub_sub_sub_cancel_left]

  have hball : ∀ k i, Valued.v (e k i) ≤ σ := by
    intro k
    induction k with
    | zero => intro i; rw [e0, Pi.zero_apply, map_zero]; exact zero_le'
    | succ k ih =>
      intro i
      rw [esucc]
      refine v_mulVec_le _ hB _ σ (fun j => ?_) i
      rw [Pi.sub_apply]
      have hRj : Valued.v (R (e k) j) ≤ σ := by
        have h := hR (e k) 0 σ σ hσ1 ih (fun j => by rw [Pi.zero_apply, map_zero]; exact zero_le')
          (fun j => by rw [Pi.zero_apply, sub_zero]; exact ih j) j
        rw [hR0, Pi.zero_apply, sub_zero] at h
        exact h.trans (mul_le_of_le_one_right' hσ1.le)
      exact Valuation.map_sub_le Valued.v (hyσ j) hRj

  have hdiff : ∀ k i, Valued.v (e (k + 1) i - e k i) ≤ σ ^ (k + 1) := by
    intro k
    induction k with
    | zero =>
      intro i
      rw [esucc, e0, hR0, sub_zero, Pi.zero_apply, sub_zero, pow_one]
      exact v_mulVec_le _ hB y σ hyσ i
    | succ k ih =>
      intro i
      have hstep : e (k + 1 + 1) - e (k + 1) = A⁻¹ *ᵥ (R (e k) - R (e (k + 1))) := by
        have h2 : e (k + 1 + 1) = T (e (k + 1)) := esucc' (k + 1)
        have h1 : e (k + 1) = T (e k) := esucc' k
        calc e (k + 1 + 1) - e (k + 1) = T (e (k + 1)) - T (e k) := by rw [← h2, ← h1]
          _ = A⁻¹ *ᵥ (R (e k) - R (e (k + 1))) := hTsub _ _
      rw [← Pi.sub_apply, hstep]
      refine v_mulVec_le _ hB _ _ (fun j => ?_) i
      rw [Pi.sub_apply]
      have h := hR (e k) (e (k + 1)) σ (σ ^ (k + 1)) hσ1 (hball k) (hball (k + 1))
        (fun j => by rw [Valuation.map_sub_swap]; exact ih j) j
      rw [pow_succ]
      exact h

  have htel : ∀ i (a b : ℕ), a ≤ b → Valued.v (e b i - e a i) ≤ σ ^ (a + 1) := by
    intro i a b hab
    induction b, hab using Nat.le_induction with
    | base => rw [sub_self, map_zero]; exact zero_le'
    | succ b hab ih =>
      have hstep : Valued.v (e (b + 1) i - e b i) ≤ σ ^ (a + 1) :=
        (hdiff b i).trans (pow_le_pow_right_of_le_one' hσ1.le (by omega))
      have := Valuation.map_add_le Valued.v hstep ih
      rwa [sub_add_sub_cancel] at this

  have hlim : ∀ i, ∃ a : K, Filter.Tendsto (fun k => e k i) Filter.atTop (nhds a) := fun i =>
    exists_tendsto_of_v_sub_le_pow hrk (y i₀) hx₀0 hx₀1 _ (fun a b hab => by rw [← hσx]; exact htel i a b hab)
  choose ε hε using hlim
  have hclose : ∀ w : K, w ≠ 0 → ∃ N : ℕ, ∀ k, N ≤ k → ∀ j, Valued.v (e k j - ε j) < Valued.v w := by
    intro w hw
    have h := fun j => eventually_lt_of_tendsto (hε j) w hw
    choose N hN using h
    exact ⟨Finset.univ.sup N, fun k hk j => hN j k ((Finset.le_sup (f := N) (Finset.mem_univ j)).trans hk)⟩

  have hεσ : ∀ i, Valued.v (ε i) ≤ σ := by
    intro i
    obtain ⟨N, hN⟩ := hclose (y i₀) hx₀ne
    have h1 : Valued.v (e N i - ε i) ≤ σ := by rw [hσx]; exact (hN N le_rfl i).le
    have := Valuation.map_sub_le Valued.v (hball N i) h1
    rwa [sub_sub_cancel] at this
  refine ⟨ε, fun i => (hεσ i).trans hσs, ?_⟩

  funext i
  by_contra hne'
  have hd0 : (A *ᵥ ε + R ε) i - y i ≠ 0 := sub_ne_zero.2 hne'
  obtain ⟨N, hN⟩ := hclose _ hd0
  have hAe : A *ᵥ e (N + 1) = y - R (e N) := by rw [esucc]; exact hAB _
  have hdecomp : (A *ᵥ ε + R ε) i - y i = (A *ᵥ (ε - e (N + 1))) i + (R ε i - R (e N) i) := by
    rw [Matrix.mulVec_sub, Pi.sub_apply, hAe, Pi.add_apply, Pi.sub_apply]
    ring
  have h1 : Valued.v ((A *ᵥ (ε - e (N + 1))) i) < Valued.v ((A *ᵥ ε + R ε) i - y i) := by
    change Valued.v (∑ j, A i j * (ε - e (N + 1)) j) < _
    refine Valuation.map_sum_lt _ ((Valuation.ne_zero_iff _).2 hd0) fun j _ => ?_
    rw [map_mul, Pi.sub_apply, Valuation.map_sub_swap]
    exact (mul_le_of_le_one_left' (hA i j)).trans_lt (hN (N + 1) (Nat.le_succ N) j)
  have h2 : Valued.v (R ε i - R (e N) i) < Valued.v ((A *ᵥ ε + R ε) i - y i) := by
    have h := hR ε (e N) σ (Valued.v ((A *ᵥ ε + R ε) i - y i)) hσ1 hεσ (hball N)
      (fun j => by rw [Valuation.map_sub_swap]; exact (hN N le_rfl j).le) i
    refine h.trans_lt ?_
    calc Valued.v ((A *ᵥ ε + R ε) i - y i) * σ < Valued.v ((A *ᵥ ε + R ε) i - y i) * 1 :=
          mul_lt_mul_of_pos_left hσ1 (zero_lt_iff.2 ((Valuation.ne_zero_iff _).2 hd0))
      _ = _ := mul_one _
  have := Valuation.map_add_lt Valued.v h1 h2
  rw [← hdecomp] at this
  exact lt_irrefl _ this

end S_Valued_exists_mulVec_add_eq_of_v_det_eq_one
end P2MW

-- merged from Theorems/Thm_Valued_exists_mulVec_add_eq_of_v_det_eq_one.lean
section
set_option autoImplicit false

theorem Valued.exists_mulVec_add_eq_of_v_det_eq_one
    {K : Type} [Field K] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀] [CompleteSpace K]
    (hrk : ∀ x y : K, Valued.v x < 1 → y ≠ 0 → ∃ m : ℕ, Valued.v x ^ m ≤ Valued.v y)
    {n : ℕ} (A : Matrix (Fin n) (Fin n) K) (hA : ∀ i j : Fin n, Valued.v (A i j) ≤ 1)
    (hdet : Valued.v A.det = 1)
    (R : (Fin n → K) → (Fin n → K)) (hR0 : R 0 = 0)
    (hR : ∀ (ε ε' : Fin n → K) (s t : Γ₀), s < 1 → (∀ j, Valued.v (ε j) ≤ s) → (∀ j, Valued.v (ε' j) ≤ s) →
      (∀ j, Valued.v (ε j - ε' j) ≤ t) → ∀ i, Valued.v (R ε i - R ε' i) ≤ t * s)
    (y : Fin n → K) (s : Γ₀) (hs : s < 1) (hy : ∀ i, Valued.v (y i) ≤ s) :
    ∃ ε : Fin n → K, (∀ i, Valued.v (ε i) ≤ s) ∧ A.mulVec ε + R ε = y := by p2m_exact_reverting @_root_.P2MW.S_Valued_exists_mulVec_add_eq_of_v_det_eq_one.solution

end
