import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_TensorProduct_specialFibre_coordinates_sumElim_tmul

set_option autoImplicit false

open scoped TensorProduct
open Function

universe u v w w'

namespace TCBody

section One

variable {𝓞 : Type u} [CommRing 𝓞] (p : ℕ) [Algebra 𝓞 (ZMod p)]
  (R : ℕ → Type v) [∀ v, CommRing (R v)] [∀ v, Algebra 𝓞 (R v)]
  (t : ∀ v, R (v + 1) →ₐ[𝓞] R v)
  {σ : Type w} (x : ∀ v, σ → R v)

variable (𝓞) in

private noncomputable abbrev φ (v : ℕ) : MvPolynomial σ (ZMod p) →ₐ[ZMod p] ZMod p ⊗[𝓞] R v :=
  MvPolynomial.aeval fun i => (1 : ZMod p) ⊗ₜ[𝓞] x v i

variable {p R t x}

private theorem map_comp_φ (hxt : ∀ v i, t v (x (v + 1) i) = x v i) (v : ℕ) :
    (Algebra.TensorProduct.map (AlgHom.id (ZMod p) (ZMod p)) (t v)).comp (φ 𝓞 p R x (v + 1)) = φ 𝓞 p R x v := by
  refine MvPolynomial.algHom_ext fun i => ?_
  rw [AlgHom.comp_apply, MvPolynomial.aeval_X, MvPolynomial.aeval_X, Algebra.TensorProduct.map_tmul,
    AlgHom.id_apply, hxt v i]

private theorem ker_φ_anti (hxt : ∀ v i, t v (x (v + 1) i) = x v i) {v w : ℕ} (h : v ≤ w) :
    RingHom.ker (φ 𝓞 p R x w) ≤ RingHom.ker (φ 𝓞 p R x v) := by
  induction h with
  | refl => exact le_rfl
  | @step w _ ih =>
    refine le_trans ?_ ih
    intro P hP
    rw [RingHom.mem_ker] at hP ⊢
    rw [← map_comp_φ hxt w, AlgHom.comp_apply, hP, map_zero]

private theorem exists_forall_ker_le (hxt : ∀ v i, t v (x (v + 1) i) = x v i)
    (hxker : ∀ N : ℕ, ∃ v, RingHom.ker (φ 𝓞 p R x v) ≤
      (Ideal.span (Set.range (MvPolynomial.X : σ → MvPolynomial σ (ZMod p)))) ^ N) (N : ℕ) :
    ∃ v₀, ∀ v, v₀ ≤ v → RingHom.ker (φ 𝓞 p R x v) ≤
      (Ideal.span (Set.range (MvPolynomial.X : σ → MvPolynomial σ (ZMod p)))) ^ N := by
  obtain ⟨v₀, hv₀⟩ := hxker N
  exact ⟨v₀, fun v hv => (ker_φ_anti hxt hv).trans hv₀⟩

end One

section Two

variable {𝓞 : Type u} [CommRing 𝓞] (p : ℕ)
  (R : ℕ → Type v) [∀ v, CommRing (R v)] [∀ v, Algebra 𝓞 (R v)]
  (R' : ℕ → Type v) [∀ v, CommRing (R' v)] [∀ v, Algebra 𝓞 (R' v)]

private theorem tmul_one_mem_radical (v : ℕ) {a : R v} (ha : a ∈ (Ideal.span {(p : R v)}).radical) :
    a ⊗ₜ[𝓞] (1 : R' v) ∈ (Ideal.span {(p : R v ⊗[𝓞] R' v)}).radical := by
  obtain ⟨n, hn⟩ := ha
  obtain ⟨c, hc⟩ := Ideal.mem_span_singleton'.1 hn
  refine ⟨n, ?_⟩
  rw [Algebra.TensorProduct.tmul_pow, one_pow, ← hc,
    show (c * (p : R v)) ⊗ₜ[𝓞] (1 : R' v) = (c ⊗ₜ[𝓞] (1 : R' v)) * ((p : R v) ⊗ₜ[𝓞] (1 : R' v)) by
      rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one],
    ← Algebra.TensorProduct.natCast_def]
  exact Ideal.mul_mem_left _ _ (Ideal.mem_span_singleton_self _)

private theorem one_tmul_mem_radical (v : ℕ) {a : R' v} (ha : a ∈ (Ideal.span {(p : R' v)}).radical) :
    (1 : R v) ⊗ₜ[𝓞] a ∈ (Ideal.span {(p : R v ⊗[𝓞] R' v)}).radical := by
  obtain ⟨n, hn⟩ := ha
  obtain ⟨c, hc⟩ := Ideal.mem_span_singleton'.1 hn
  refine ⟨n, ?_⟩
  rw [Algebra.TensorProduct.tmul_pow, one_pow, ← hc,
    show (1 : R v) ⊗ₜ[𝓞] (c * (p : R' v)) = ((1 : R v) ⊗ₜ[𝓞] c) * ((1 : R v) ⊗ₜ[𝓞] (p : R' v)) by
      rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one],
    ← Algebra.TensorProduct.natCast_def']
  exact Ideal.mul_mem_left _ _ (Ideal.mem_span_singleton_self _)

end Two

section Three

variable {𝓞 : Type u} [CommRing 𝓞] (p : ℕ) [Fact p.Prime] [Algebra 𝓞 (ZMod p)]
  (R : ℕ → Type v) [∀ v, CommRing (R v)] [∀ v, Algebra 𝓞 (R v)]
  (R' : ℕ → Type v) [∀ v, CommRing (R' v)] [∀ v, Algebra 𝓞 (R' v)]
  {σ : Type w} (x : ∀ v, σ → R v) {σ' : Type w'} (x' : ∀ v, σ' → R' v)

variable (𝓞) in

private noncomputable abbrev Φ (v : ℕ) :
    MvPolynomial (σ ⊕ σ') (ZMod p) →ₐ[ZMod p] ZMod p ⊗[𝓞] (R v ⊗[𝓞] R' v) :=
  MvPolynomial.aeval fun s => (1 : ZMod p) ⊗ₜ[𝓞]
    Sum.elim (fun i => x v i ⊗ₜ[𝓞] (1 : R' v)) (fun i => (1 : R v) ⊗ₜ[𝓞] x' v i) s

variable (𝓞) in

private noncomputable abbrev ι₁ (v : ℕ) : ZMod p ⊗[𝓞] R v →ₐ[ZMod p] ZMod p ⊗[𝓞] (R v ⊗[𝓞] R' v) :=
  Algebra.TensorProduct.map (AlgHom.id (ZMod p) (ZMod p))
    (Algebra.TensorProduct.includeLeft : R v →ₐ[𝓞] R v ⊗[𝓞] R' v)

variable (𝓞) in

private noncomputable abbrev ι₂ (v : ℕ) : ZMod p ⊗[𝓞] R' v →ₐ[ZMod p] ZMod p ⊗[𝓞] (R v ⊗[𝓞] R' v) :=
  Algebra.TensorProduct.map (AlgHom.id (ZMod p) (ZMod p))
    (Algebra.TensorProduct.includeRight : R' v →ₐ[𝓞] R v ⊗[𝓞] R' v)

variable {p R R' x x'}

private theorem Φ_rename_inl (v : ℕ) (P : MvPolynomial σ (ZMod p)) :
    Φ 𝓞 p R R' x x' v (MvPolynomial.rename Sum.inl P) = ι₁ 𝓞 p R R' v (φ 𝓞 p R x v P) := by
  have h : (Φ 𝓞 p R R' x x' v).comp (MvPolynomial.rename Sum.inl) = (ι₁ 𝓞 p R R' v).comp (φ 𝓞 p R x v) :=
    MvPolynomial.algHom_ext fun i => by
      simp only [AlgHom.comp_apply, MvPolynomial.rename_X, MvPolynomial.aeval_X, Sum.elim_inl,
        Algebra.TensorProduct.map_tmul, AlgHom.id_apply, Algebra.TensorProduct.includeLeft_apply]
  exact AlgHom.congr_fun h P

private theorem Φ_rename_inr (v : ℕ) (P : MvPolynomial σ' (ZMod p)) :
    Φ 𝓞 p R R' x x' v (MvPolynomial.rename Sum.inr P) = ι₂ 𝓞 p R R' v (φ 𝓞 p R' x' v P) := by
  have h : (Φ 𝓞 p R R' x x' v).comp (MvPolynomial.rename Sum.inr) = (ι₂ 𝓞 p R R' v).comp (φ 𝓞 p R' x' v) :=
    MvPolynomial.algHom_ext fun i => by
      simp only [AlgHom.comp_apply, MvPolynomial.rename_X, MvPolynomial.aeval_X, Sum.elim_inr,
        Algebra.TensorProduct.map_tmul, AlgHom.id_apply, Algebra.TensorProduct.includeRight_apply]
  exact AlgHom.congr_fun h P

private theorem Φ_surjective (hxsurj : ∀ v, Surjective (φ 𝓞 p R x v))
    (hxsurj' : ∀ v, Surjective (φ 𝓞 p R' x' v)) (v : ℕ) : Surjective (Φ 𝓞 p R R' x x' v) := by
  have hmem : ∀ z, z ∈ (Φ 𝓞 p R R' x x' v).range := by
    intro z
    induction z using TensorProduct.induction_on with
    | zero => exact Subalgebra.zero_mem _
    | add a b ha hb => exact Subalgebra.add_mem _ ha hb
    | tmul c w =>
      have hcw : c ⊗ₜ[𝓞] w = c • ((1 : ZMod p) ⊗ₜ[𝓞] w) := by
        rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one]
      rw [hcw]
      refine Subalgebra.smul_mem _ ?_ c
      clear hcw
      induction w using TensorProduct.induction_on with
      | zero => rw [TensorProduct.tmul_zero]; exact Subalgebra.zero_mem _
      | add a b ha hb => rw [TensorProduct.tmul_add]; exact Subalgebra.add_mem _ ha hb
      | tmul r r' =>
        have hrr : (1 : ZMod p) ⊗ₜ[𝓞] (r ⊗ₜ[𝓞] r') =
            ((1 : ZMod p) ⊗ₜ[𝓞] (r ⊗ₜ[𝓞] (1 : R' v))) * ((1 : ZMod p) ⊗ₜ[𝓞] ((1 : R v) ⊗ₜ[𝓞] r')) := by
          rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
        rw [hrr]
        refine Subalgebra.mul_mem _ ?_ ?_
        · obtain ⟨P, hP⟩ := hxsurj v ((1 : ZMod p) ⊗ₜ[𝓞] r)
          refine ⟨MvPolynomial.rename Sum.inl P, ?_⟩
          change Φ 𝓞 p R R' x x' v _ = _
          rw [Φ_rename_inl, hP, Algebra.TensorProduct.map_tmul, AlgHom.id_apply,
            Algebra.TensorProduct.includeLeft_apply]
        · obtain ⟨P, hP⟩ := hxsurj' v ((1 : ZMod p) ⊗ₜ[𝓞] r')
          refine ⟨MvPolynomial.rename Sum.inr P, ?_⟩
          change Φ 𝓞 p R R' x x' v _ = _
          rw [Φ_rename_inr, hP, Algebra.TensorProduct.map_tmul, AlgHom.id_apply,
            Algebra.TensorProduct.includeRight_apply]
  intro z
  obtain ⟨P, hP⟩ := hmem z
  exact ⟨P, hP⟩

end Three

section Four

variable {𝓞 : Type u} [CommRing 𝓞] (p : ℕ) [Fact p.Prime] [Algebra 𝓞 (ZMod p)]
  (R : ℕ → Type v) [∀ v, CommRing (R v)] [∀ v, Algebra 𝓞 (R v)]
  (R' : ℕ → Type v) [∀ v, CommRing (R' v)] [∀ v, Algebra 𝓞 (R' v)]
  {σ : Type w} (x : ∀ v, σ → R v) {σ' : Type w'} (x' : ∀ v, σ' → R' v)

private theorem ker_Φ_le {N v : ℕ}
    (hs : Surjective (φ 𝓞 p R x v)) (hs' : Surjective (φ 𝓞 p R' x' v))
    (hv : RingHom.ker (φ 𝓞 p R x v) ≤
      (Ideal.span (Set.range (MvPolynomial.X : σ → MvPolynomial σ (ZMod p)))) ^ N)
    (hv' : RingHom.ker (φ 𝓞 p R' x' v) ≤
      (Ideal.span (Set.range (MvPolynomial.X : σ' → MvPolynomial σ' (ZMod p)))) ^ N) :
    RingHom.ker (Φ 𝓞 p R R' x x' v) ≤
      (Ideal.span (Set.range (MvPolynomial.X : σ ⊕ σ' → MvPolynomial (σ ⊕ σ') (ZMod p)))) ^ N := by
  classical
  set 𝔛 : Ideal (MvPolynomial (σ ⊕ σ') (ZMod p)) :=
    Ideal.span (Set.range (MvPolynomial.X : σ ⊕ σ' → MvPolynomial (σ ⊕ σ') (ZMod p))) with h𝔛

  let θ : MvPolynomial σ (ZMod p) →ₐ[ZMod p] MvPolynomial (σ ⊕ σ') (ZMod p) ⧸ 𝔛 ^ N :=
    (Ideal.Quotient.mkₐ (ZMod p) (𝔛 ^ N)).comp (MvPolynomial.rename Sum.inl)
  let θ' : MvPolynomial σ' (ZMod p) →ₐ[ZMod p] MvPolynomial (σ ⊕ σ') (ZMod p) ⧸ 𝔛 ^ N :=
    (Ideal.Quotient.mkₐ (ZMod p) (𝔛 ^ N)).comp (MvPolynomial.rename Sum.inr)
  have hθ : ∀ P ∈ RingHom.ker (φ 𝓞 p R x v), θ P = 0 := by
    intro P hP
    have h2 := Ideal.mem_map_of_mem (MvPolynomial.rename (Sum.inl : σ → σ ⊕ σ')) (hv hP)
    rw [Ideal.map_pow, Ideal.map_span, ← Set.range_comp] at h2
    have h3 : Ideal.span (Set.range (⇑(MvPolynomial.rename (Sum.inl : σ → σ ⊕ σ')) ∘
        (MvPolynomial.X : σ → MvPolynomial σ (ZMod p)))) ≤ 𝔛 := by
      rw [h𝔛]
      refine Ideal.span_mono ?_
      rintro _ ⟨i, rfl⟩
      exact ⟨Sum.inl i, (MvPolynomial.rename_X _ i).symm⟩
    change Ideal.Quotient.mk (𝔛 ^ N) (MvPolynomial.rename Sum.inl P) = 0
    exact Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.pow_right_mono h3 N h2)
  have hθ' : ∀ P ∈ RingHom.ker (φ 𝓞 p R' x' v), θ' P = 0 := by
    intro P hP
    have h2 := Ideal.mem_map_of_mem (MvPolynomial.rename (Sum.inr : σ' → σ ⊕ σ')) (hv' hP)
    rw [Ideal.map_pow, Ideal.map_span, ← Set.range_comp] at h2
    have h3 : Ideal.span (Set.range (⇑(MvPolynomial.rename (Sum.inr : σ' → σ ⊕ σ')) ∘
        (MvPolynomial.X : σ' → MvPolynomial σ' (ZMod p)))) ≤ 𝔛 := by
      rw [h𝔛]
      refine Ideal.span_mono ?_
      rintro _ ⟨i, rfl⟩
      exact ⟨Sum.inr i, (MvPolynomial.rename_X _ i).symm⟩
    change Ideal.Quotient.mk (𝔛 ^ N) (MvPolynomial.rename Sum.inr P) = 0
    exact Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.pow_right_mono h3 N h2)

  let ψ : ZMod p ⊗[𝓞] R v →ₐ[ZMod p] MvPolynomial (σ ⊕ σ') (ZMod p) ⧸ 𝔛 ^ N :=
    (Ideal.Quotient.liftₐ (RingHom.ker (φ 𝓞 p R x v)) θ hθ).comp
      (Ideal.quotientKerAlgEquivOfSurjective hs).symm.toAlgHom
  let ψ' : ZMod p ⊗[𝓞] R' v →ₐ[ZMod p] MvPolynomial (σ ⊕ σ') (ZMod p) ⧸ 𝔛 ^ N :=
    (Ideal.Quotient.liftₐ (RingHom.ker (φ 𝓞 p R' x' v)) θ' hθ').comp
      (Ideal.quotientKerAlgEquivOfSurjective hs').symm.toAlgHom
  have hψ : ∀ P, ψ (φ 𝓞 p R x v P) = θ P := by
    intro P
    change Ideal.Quotient.liftₐ _ θ hθ ((Ideal.quotientKerAlgEquivOfSurjective hs).symm (φ 𝓞 p R x v P)) = θ P
    rw [Ideal.quotientKerAlgEquivOfSurjective_symm_apply]
    rfl
  have hψ' : ∀ P, ψ' (φ 𝓞 p R' x' v P) = θ' P := by
    intro P
    change Ideal.Quotient.liftₐ _ θ' hθ' ((Ideal.quotientKerAlgEquivOfSurjective hs').symm (φ 𝓞 p R' x' v P)) = θ' P
    rw [Ideal.quotientKerAlgEquivOfSurjective_symm_apply]
    rfl

  let gR : R v →ₐ[𝓞] MvPolynomial (σ ⊕ σ') (ZMod p) ⧸ 𝔛 ^ N :=
    (ψ.restrictScalars 𝓞).comp (Algebra.TensorProduct.includeRight : R v →ₐ[𝓞] ZMod p ⊗[𝓞] R v)
  let gR' : R' v →ₐ[𝓞] MvPolynomial (σ ⊕ σ') (ZMod p) ⧸ 𝔛 ^ N :=
    (ψ'.restrictScalars 𝓞).comp (Algebra.TensorProduct.includeRight : R' v →ₐ[𝓞] ZMod p ⊗[𝓞] R' v)
  let g : R v ⊗[𝓞] R' v →ₐ[𝓞] MvPolynomial (σ ⊕ σ') (ZMod p) ⧸ 𝔛 ^ N :=
    Algebra.TensorProduct.lift gR gR' fun _ _ => Commute.all _ _
  let Ψ : ZMod p ⊗[𝓞] (R v ⊗[𝓞] R' v) →ₐ[ZMod p] MvPolynomial (σ ⊕ σ') (ZMod p) ⧸ 𝔛 ^ N :=
    Algebra.TensorProduct.lift (Algebra.ofId (ZMod p) _) g fun _ _ => Commute.all _ _
  have hgR : ∀ i, gR (x v i) = Ideal.Quotient.mk (𝔛 ^ N) (MvPolynomial.X (Sum.inl i)) := by
    intro i
    change ψ ((1 : ZMod p) ⊗ₜ[𝓞] x v i) = _
    rw [← MvPolynomial.aeval_X (R := ZMod p) (fun i => (1 : ZMod p) ⊗ₜ[𝓞] x v i) i]
    change ψ (φ 𝓞 p R x v (MvPolynomial.X i)) = _
    rw [hψ]
    change Ideal.Quotient.mk (𝔛 ^ N) (MvPolynomial.rename Sum.inl (MvPolynomial.X i)) = _
    rw [MvPolynomial.rename_X]
  have hgR' : ∀ i, gR' (x' v i) = Ideal.Quotient.mk (𝔛 ^ N) (MvPolynomial.X (Sum.inr i)) := by
    intro i
    change ψ' ((1 : ZMod p) ⊗ₜ[𝓞] x' v i) = _
    rw [← MvPolynomial.aeval_X (R := ZMod p) (fun i => (1 : ZMod p) ⊗ₜ[𝓞] x' v i) i]
    change ψ' (φ 𝓞 p R' x' v (MvPolynomial.X i)) = _
    rw [hψ']
    change Ideal.Quotient.mk (𝔛 ^ N) (MvPolynomial.rename Sum.inr (MvPolynomial.X i)) = _
    rw [MvPolynomial.rename_X]
  have hcomp : Ψ.comp (Φ 𝓞 p R R' x x' v) = Ideal.Quotient.mkₐ (ZMod p) (𝔛 ^ N) := by
    refine MvPolynomial.algHom_ext fun s => ?_
    rw [AlgHom.comp_apply, MvPolynomial.aeval_X, Ideal.Quotient.mkₐ_eq_mk]
    cases s with
    | inl i =>
      rw [Sum.elim_inl]
      change Algebra.TensorProduct.lift (Algebra.ofId (ZMod p) _) g _ ((1 : ZMod p) ⊗ₜ[𝓞] (x v i ⊗ₜ[𝓞] (1 : R' v))) = _
      rw [Algebra.TensorProduct.lift_tmul, map_one, one_mul]
      change Algebra.TensorProduct.lift gR gR' _ (x v i ⊗ₜ[𝓞] (1 : R' v)) = _
      rw [Algebra.TensorProduct.lift_tmul, map_one, mul_one, hgR]
    | inr i =>
      rw [Sum.elim_inr]
      change Algebra.TensorProduct.lift (Algebra.ofId (ZMod p) _) g _ ((1 : ZMod p) ⊗ₜ[𝓞] ((1 : R v) ⊗ₜ[𝓞] x' v i)) = _
      rw [Algebra.TensorProduct.lift_tmul, map_one, one_mul]
      change Algebra.TensorProduct.lift gR gR' _ ((1 : R v) ⊗ₜ[𝓞] x' v i) = _
      rw [Algebra.TensorProduct.lift_tmul, map_one, one_mul, hgR']

  intro P hP
  rw [RingHom.mem_ker] at hP
  have h : Ideal.Quotient.mkₐ (ZMod p) (𝔛 ^ N) P = 0 := by
    rw [← hcomp, AlgHom.comp_apply, hP, map_zero]
  rw [Ideal.Quotient.mkₐ_eq_mk, Ideal.Quotient.eq_zero_iff_mem] at h
  exact h

end Four

end TCBody

open TCBody in
theorem solution
    {𝓞 : Type u} [CommRing 𝓞] (p : ℕ) [Fact p.Prime] [Algebra 𝓞 (ZMod p)]
    (R : ℕ → Type v) [∀ v, CommRing (R v)] [∀ v, Algebra 𝓞 (R v)]
    (t : ∀ v, R (v + 1) →ₐ[𝓞] R v)
    {σ : Type w} [Finite σ] (x : ∀ v, σ → R v) (hxt : ∀ v i, t v (x (v + 1) i) = x v i)
    (hxrad : ∀ v i, x v i ∈ (Ideal.span {(p : R v)}).radical)
    (hxsurj : ∀ v, Function.Surjective
      (MvPolynomial.aeval (fun i => (1 : ZMod p) ⊗ₜ[𝓞] x v i) :
        MvPolynomial σ (ZMod p) →ₐ[ZMod p] TensorProduct 𝓞 (ZMod p) (R v)))
    (hxker : ∀ N : ℕ, ∃ v, RingHom.ker
      (MvPolynomial.aeval (fun i => (1 : ZMod p) ⊗ₜ[𝓞] x v i) :
        MvPolynomial σ (ZMod p) →ₐ[ZMod p] TensorProduct 𝓞 (ZMod p) (R v)) ≤
      (Ideal.span (Set.range (MvPolynomial.X : σ → MvPolynomial σ (ZMod p)))) ^ N)
    (R' : ℕ → Type v) [∀ v, CommRing (R' v)] [∀ v, Algebra 𝓞 (R' v)]
    (t' : ∀ v, R' (v + 1) →ₐ[𝓞] R' v)
    {σ' : Type w'} [Finite σ'] (x' : ∀ v, σ' → R' v) (hxt' : ∀ v i, t' v (x' (v + 1) i) = x' v i)
    (hxrad' : ∀ v i, x' v i ∈ (Ideal.span {(p : R' v)}).radical)
    (hxsurj' : ∀ v, Function.Surjective
      (MvPolynomial.aeval (fun i => (1 : ZMod p) ⊗ₜ[𝓞] x' v i) :
        MvPolynomial σ' (ZMod p) →ₐ[ZMod p] TensorProduct 𝓞 (ZMod p) (R' v)))
    (hxker' : ∀ N : ℕ, ∃ v, RingHom.ker
      (MvPolynomial.aeval (fun i => (1 : ZMod p) ⊗ₜ[𝓞] x' v i) :
        MvPolynomial σ' (ZMod p) →ₐ[ZMod p] TensorProduct 𝓞 (ZMod p) (R' v)) ≤
      (Ideal.span (Set.range (MvPolynomial.X : σ' → MvPolynomial σ' (ZMod p)))) ^ N) :
    (∀ v s, Algebra.TensorProduct.map (t v) (t' v)
        (Sum.elim (fun i => x (v + 1) i ⊗ₜ[𝓞] (1 : R' (v + 1)))
          (fun i => (1 : R (v + 1)) ⊗ₜ[𝓞] x' (v + 1) i) s) =
      Sum.elim (fun i => x v i ⊗ₜ[𝓞] (1 : R' v)) (fun i => (1 : R v) ⊗ₜ[𝓞] x' v i) s) ∧
    (∀ v s, Sum.elim (fun i => x v i ⊗ₜ[𝓞] (1 : R' v)) (fun i => (1 : R v) ⊗ₜ[𝓞] x' v i) s ∈
      (Ideal.span {(p : R v ⊗[𝓞] R' v)}).radical) ∧
    (∀ v, Function.Surjective
      (MvPolynomial.aeval (fun s => (1 : ZMod p) ⊗ₜ[𝓞]
          Sum.elim (fun i => x v i ⊗ₜ[𝓞] (1 : R' v)) (fun i => (1 : R v) ⊗ₜ[𝓞] x' v i) s) :
        MvPolynomial (σ ⊕ σ') (ZMod p) →ₐ[ZMod p] TensorProduct 𝓞 (ZMod p) (R v ⊗[𝓞] R' v))) ∧
    (∀ N : ℕ, ∃ v, RingHom.ker
      (MvPolynomial.aeval (fun s => (1 : ZMod p) ⊗ₜ[𝓞]
          Sum.elim (fun i => x v i ⊗ₜ[𝓞] (1 : R' v)) (fun i => (1 : R v) ⊗ₜ[𝓞] x' v i) s) :
        MvPolynomial (σ ⊕ σ') (ZMod p) →ₐ[ZMod p] TensorProduct 𝓞 (ZMod p) (R v ⊗[𝓞] R' v)) ≤
      (Ideal.span (Set.range
        (MvPolynomial.X : σ ⊕ σ' → MvPolynomial (σ ⊕ σ') (ZMod p)))) ^ N) := by
  refine ⟨?_, ?_, fun v => Φ_surjective hxsurj hxsurj' v, fun N => ?_⟩
  · rintro v (i | i)
    · simp only [Sum.elim_inl, Algebra.TensorProduct.map_tmul, map_one, hxt]
    · simp only [Sum.elim_inr, Algebra.TensorProduct.map_tmul, map_one, hxt']
  · rintro v (i | i)
    · exact tmul_one_mem_radical p R R' v (hxrad v i)
    · exact one_tmul_mem_radical p R R' v (hxrad' v i)
  · obtain ⟨v₁, hv₁⟩ := exists_forall_ker_le hxt hxker N
    obtain ⟨v₂, hv₂⟩ := exists_forall_ker_le hxt' hxker' N
    exact ⟨max v₁ v₂, ker_Φ_le p R R' x x' (hxsurj _) (hxsurj' _) (hv₁ _ (le_max_left _ _))
      (hv₂ _ (le_max_right _ _))⟩

end S_Algebra_TensorProduct_specialFibre_coordinates_sumElim_tmul
end P2MW

-- merged from Theorems/Thm_Algebra_TensorProduct_specialFibre_coordinates_sumElim_tmul.lean
section
open scoped TensorProduct

universe u v w w'

theorem Algebra.TensorProduct.specialFibre_coordinates_sumElim_tmul
    {𝓞 : Type u} [CommRing 𝓞] (p : ℕ) [Fact p.Prime] [Algebra 𝓞 (ZMod p)]
    (R : ℕ → Type v) [∀ v, CommRing (R v)] [∀ v, Algebra 𝓞 (R v)]
    (t : ∀ v, R (v + 1) →ₐ[𝓞] R v)
    {σ : Type w} [Finite σ] (x : ∀ v, σ → R v) (hxt : ∀ v i, t v (x (v + 1) i) = x v i)
    (hxrad : ∀ v i, x v i ∈ (Ideal.span {(p : R v)}).radical)
    (hxsurj : ∀ v, Function.Surjective
      (MvPolynomial.aeval (fun i => (1 : ZMod p) ⊗ₜ[𝓞] x v i) :
        MvPolynomial σ (ZMod p) →ₐ[ZMod p] TensorProduct 𝓞 (ZMod p) (R v)))
    (hxker : ∀ N : ℕ, ∃ v, RingHom.ker
      (MvPolynomial.aeval (fun i => (1 : ZMod p) ⊗ₜ[𝓞] x v i) :
        MvPolynomial σ (ZMod p) →ₐ[ZMod p] TensorProduct 𝓞 (ZMod p) (R v)) ≤
      (Ideal.span (Set.range (MvPolynomial.X : σ → MvPolynomial σ (ZMod p)))) ^ N)
    (R' : ℕ → Type v) [∀ v, CommRing (R' v)] [∀ v, Algebra 𝓞 (R' v)]
    (t' : ∀ v, R' (v + 1) →ₐ[𝓞] R' v)
    {σ' : Type w'} [Finite σ'] (x' : ∀ v, σ' → R' v) (hxt' : ∀ v i, t' v (x' (v + 1) i) = x' v i)
    (hxrad' : ∀ v i, x' v i ∈ (Ideal.span {(p : R' v)}).radical)
    (hxsurj' : ∀ v, Function.Surjective
      (MvPolynomial.aeval (fun i => (1 : ZMod p) ⊗ₜ[𝓞] x' v i) :
        MvPolynomial σ' (ZMod p) →ₐ[ZMod p] TensorProduct 𝓞 (ZMod p) (R' v)))
    (hxker' : ∀ N : ℕ, ∃ v, RingHom.ker
      (MvPolynomial.aeval (fun i => (1 : ZMod p) ⊗ₜ[𝓞] x' v i) :
        MvPolynomial σ' (ZMod p) →ₐ[ZMod p] TensorProduct 𝓞 (ZMod p) (R' v)) ≤
      (Ideal.span (Set.range (MvPolynomial.X : σ' → MvPolynomial σ' (ZMod p)))) ^ N) :
    (∀ v s, Algebra.TensorProduct.map (t v) (t' v)
        (Sum.elim (fun i => x (v + 1) i ⊗ₜ[𝓞] (1 : R' (v + 1)))
          (fun i => (1 : R (v + 1)) ⊗ₜ[𝓞] x' (v + 1) i) s) =
      Sum.elim (fun i => x v i ⊗ₜ[𝓞] (1 : R' v)) (fun i => (1 : R v) ⊗ₜ[𝓞] x' v i) s) ∧
    (∀ v s, Sum.elim (fun i => x v i ⊗ₜ[𝓞] (1 : R' v)) (fun i => (1 : R v) ⊗ₜ[𝓞] x' v i) s ∈
      (Ideal.span {(p : R v ⊗[𝓞] R' v)}).radical) ∧
    (∀ v, Function.Surjective
      (MvPolynomial.aeval (fun s => (1 : ZMod p) ⊗ₜ[𝓞]
          Sum.elim (fun i => x v i ⊗ₜ[𝓞] (1 : R' v)) (fun i => (1 : R v) ⊗ₜ[𝓞] x' v i) s) :
        MvPolynomial (σ ⊕ σ') (ZMod p) →ₐ[ZMod p] TensorProduct 𝓞 (ZMod p) (R v ⊗[𝓞] R' v))) ∧
    (∀ N : ℕ, ∃ v, RingHom.ker
      (MvPolynomial.aeval (fun s => (1 : ZMod p) ⊗ₜ[𝓞]
          Sum.elim (fun i => x v i ⊗ₜ[𝓞] (1 : R' v)) (fun i => (1 : R v) ⊗ₜ[𝓞] x' v i) s) :
        MvPolynomial (σ ⊕ σ') (ZMod p) →ₐ[ZMod p] TensorProduct 𝓞 (ZMod p) (R v ⊗[𝓞] R' v)) ≤
      (Ideal.span (Set.range
        (MvPolynomial.X : σ ⊕ σ' → MvPolynomial (σ ⊕ σ') (ZMod p)))) ^ N) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_TensorProduct_specialFibre_coordinates_sumElim_tmul.solution

end
