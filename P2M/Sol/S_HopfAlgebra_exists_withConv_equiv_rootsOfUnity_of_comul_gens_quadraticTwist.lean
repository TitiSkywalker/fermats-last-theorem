import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.CharP.MixedCharZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Convolution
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.RingTheory.Bialgebra.TensorProduct
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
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

namespace P2MW.S_HopfAlgebra_exists_withConv_equiv_rootsOfUnity_of_comul_gens_quadraticTwist

set_option maxHeartbeats 16000000

open scoped TensorProduct in
theorem solution
    (K : Type) [Field K] [CharZero K] (c : K) (hc : c ≠ 0) (hnsq : ¬ IsSquare c)
    (n : ℕ) [Fact n.Prime]
    (δ : AlgebraicClosure K) (hδ : δ * δ = algebraMap K (AlgebraicClosure K) c)
    (A : Type) [CommRing A] [HopfAlgebra K A] (u v : A)
    (hrel : u ^ 2 - algebraMap K A c * v ^ 2 = 1)
    (hcu : Coalgebra.comul (R := K) u = u ⊗ₜ[K] u + c • (v ⊗ₜ[K] v))
    (hcv : Coalgebra.comul (R := K) v = u ⊗ₜ[K] v + v ⊗ₜ[K] u)
    (hn : ∀ f : A →ₐ[K] AlgebraicClosure K, (f u + f v * δ) ^ n = 1)
    (hlift : ∀ (w z : AlgebraicClosure K),
      w ^ 2 - algebraMap K (AlgebraicClosure K) c * z ^ 2 = 1 →
      (w + z * δ) ^ n = 1 →
      ∃! f : A →ₐ[K] AlgebraicClosure K, f u = w ∧ f v = z) :
    ∃ eμ : WithConv (A →ₐ[K] AlgebraicClosure K) ≃ rootsOfUnity n (AlgebraicClosure K),
      (∀ f g, eμ (f * g) = eμ f * eμ g) ∧
      ∀ (σ : AlgebraicClosure K ≃ₐ[K] AlgebraicClosure K)
        (f g : WithConv (A →ₐ[K] AlgebraicClosure K)),
        (∀ a : A, g a = σ (f a)) →
        (σ δ = δ →
          ((eμ g : (AlgebraicClosure K)ˣ) : AlgebraicClosure K)
          = σ ((eμ f : (AlgebraicClosure K)ˣ) : AlgebraicClosure K)) ∧
        (σ δ = -δ →
          ((eμ g : (AlgebraicClosure K)ˣ) : AlgebraicClosure K)
          * σ ((eμ f : (AlgebraicClosure K)ˣ) : AlgebraicClosure K) = 1) := by
  have hδne : δ ≠ 0 := fun h => hc ((algebraMap K (AlgebraicClosure K)).injective
    (by rw [← hδ, h, mul_zero, map_zero]))
  have h2ne : (2 : AlgebraicClosure K) ≠ 0 := two_ne_zero
  let raw : WithConv (A →ₐ[K] AlgebraicClosure K) → AlgebraicClosure K :=
    fun f => f.ofConv u + f.ofConv v * δ
  have hrel_φ : ∀ (φ : A →ₐ[K] AlgebraicClosure K),
      φ u ^ 2 - algebraMap K (AlgebraicClosure K) c * φ v ^ 2 = 1 := fun φ => by
    have := congrArg φ hrel
    simp only [map_sub, map_mul, map_pow, map_one, AlgHom.commutes] at this
    exact this
  have hprod : ∀ f, raw f * (f.ofConv u - f.ofConv v * δ) = 1 := fun f => by
    show (f.ofConv u + f.ofConv v * δ) * (f.ofConv u - f.ofConv v * δ) = 1
    have h1 := hrel_φ f.ofConv
    linear_combination h1 - f.ofConv v ^ 2 * hδ
  have hraw_ne : ∀ f, raw f ≠ 0 := fun f h => by
    have := hprod f; rw [h, zero_mul] at this; exact one_ne_zero this.symm
  have hraw_pow : ∀ f, (raw f) ^ n = 1 := fun f => hn f.ofConv
  let toR : WithConv (A →ₐ[K] AlgebraicClosure K) → rootsOfUnity n (AlgebraicClosure K) :=
    fun f => ⟨Units.mk0 _ (hraw_ne f), by
      rw [mem_rootsOfUnity]; ext; push_cast; exact hraw_pow f⟩
  have htoR_coe : ∀ f, ((toR f : (AlgebraicClosure K)ˣ) : AlgebraicClosure K) = raw f :=
    fun _ => rfl

  have hconv_u : ∀ f g : WithConv (A →ₐ[K] AlgebraicClosure K),
      (f * g).ofConv u = f.ofConv u * g.ofConv u
        + algebraMap K (AlgebraicClosure K) c * (f.ofConv v * g.ofConv v) := by
    intro f g
    show LinearMap.mul' K (AlgebraicClosure K)
        (TensorProduct.map f.ofConv.toLinearMap g.ofConv.toLinearMap
          (Coalgebra.comul (R := K) u)) = _
    rw [hcu]
    simp only [map_add, LinearMap.map_smul, TensorProduct.map_tmul,
      LinearMap.mul'_apply, AlgHom.toLinearMap_apply]
    rw [Algebra.smul_def]
  have hconv_v : ∀ f g : WithConv (A →ₐ[K] AlgebraicClosure K),
      (f * g).ofConv v = f.ofConv u * g.ofConv v + f.ofConv v * g.ofConv u := by
    intro f g
    show LinearMap.mul' K (AlgebraicClosure K)
        (TensorProduct.map f.ofConv.toLinearMap g.ofConv.toLinearMap
          (Coalgebra.comul (R := K) v)) = _
    rw [hcv]
    simp only [map_add, TensorProduct.map_tmul, LinearMap.mul'_apply,
      AlgHom.toLinearMap_apply]
  have htoR_mul : ∀ f g, toR (f * g) = toR f * toR g := fun f g => by
    refine Subtype.ext (Units.ext ?_)
    push_cast
    show (f * g).ofConv u + (f * g).ofConv v * δ
      = (f.ofConv u + f.ofConv v * δ) * (g.ofConv u + g.ofConv v * δ)
    rw [hconv_u f g, hconv_v f g, ← hδ]; ring

  have htoR_inj : Function.Injective toR := by
    intro f g h
    have hraw : raw f = raw g := by
      have : ((toR f : (AlgebraicClosure K)ˣ) : AlgebraicClosure K)
           = ((toR g : (AlgebraicClosure K)ˣ) : AlgebraicClosure K) := by rw [h]
      exact this
    have hrawc : f.ofConv u - f.ofConv v * δ = g.ofConv u - g.ofConv v * δ :=
      mul_left_cancel₀ (hraw_ne g) ((hraw ▸ hprod f).trans (hprod g).symm)
    have hu : f.ofConv u = g.ofConv u := by
      have heq : 2 * f.ofConv u = 2 * g.ofConv u := by
        have h' := congrArg₂ (· + ·) hraw hrawc
        simp only [raw] at h'; linear_combination h'
      exact mul_left_cancel₀ h2ne heq
    have hv : f.ofConv v = g.ofConv v := by
      have h2δ : (2 : AlgebraicClosure K) * δ ≠ 0 := mul_ne_zero h2ne hδne
      have heq : (2 * δ) * f.ofConv v = (2 * δ) * g.ofConv v := by
        have h' := congrArg₂ (· - ·) hraw hrawc
        simp only [raw] at h'; linear_combination h'
      exact mul_left_cancel₀ h2δ heq
    obtain ⟨f₀, _, huniq⟩ := hlift (f.ofConv u) (f.ofConv v) (hrel_φ f.ofConv) (hn f.ofConv)
    have hf := huniq f.ofConv ⟨rfl, rfl⟩
    have hg := huniq g.ofConv ⟨hu.symm, hv.symm⟩
    calc f = WithConv.toConv f.ofConv := rfl
      _ = WithConv.toConv g.ofConv := by rw [hf, hg]
      _ = g := rfl

  have htoR_surj : Function.Surjective toR := by
    intro ζ
    set ζv : AlgebraicClosure K := ((ζ : (AlgebraicClosure K)ˣ) : AlgebraicClosure K)
    set ζi : AlgebraicClosure K := (((ζ : (AlgebraicClosure K)ˣ)⁻¹
      : (AlgebraicClosure K)ˣ) : AlgebraicClosure K)
    have hζinv : ζv * ζi = 1 := by
      simp only [ζv, ζi, ← Units.val_mul, mul_inv_cancel, Units.val_one]
    have hζpow : ζv ^ n = 1 := by
      have hmem := (mem_rootsOfUnity n (ζ : (AlgebraicClosure K)ˣ)).mp ζ.2
      calc ζv ^ n = (((ζ:(AlgebraicClosure K)ˣ)^n : (AlgebraicClosure K)ˣ)
            : AlgebraicClosure K) := by push_cast; ring
        _ = 1 := by rw [hmem, Units.val_one]
    let w : AlgebraicClosure K := (ζv + ζi) / 2
    let z : AlgebraicClosure K := (ζv - ζi) / (2 * δ)
    have hwz_sum : w + z * δ = ζv := by
      show (ζv + ζi) / 2 + (ζv - ζi) / (2 * δ) * δ = ζv
      field_simp; ring
    have hwz_diff : w - z * δ = ζi := by
      show (ζv + ζi) / 2 - (ζv - ζi) / (2 * δ) * δ = ζi
      field_simp; ring
    have hwz_rel : w ^ 2 - algebraMap K (AlgebraicClosure K) c * z ^ 2 = 1 := by
      rw [← hδ]
      calc w^2 - (δ*δ)*z^2 = (w+z*δ)*(w-z*δ) := by ring
        _ = ζv * ζi := by rw [hwz_sum, hwz_diff]
        _ = 1 := hζinv
    obtain ⟨f₀, ⟨hfu, hfv⟩, _⟩ := hlift w z hwz_rel (by rw [hwz_sum]; exact hζpow)
    refine ⟨WithConv.toConv f₀, Subtype.ext (Units.ext ?_)⟩
    show f₀ u + f₀ v * δ = ζv
    rw [hfu, hfv, hwz_sum]

  refine ⟨Equiv.ofBijective toR ⟨htoR_inj, htoR_surj⟩, htoR_mul, fun σ f g hfg => ?_⟩
  refine ⟨fun hσ => ?_, fun hσ => ?_⟩
  · show g.ofConv u + g.ofConv v * δ = σ (f.ofConv u + f.ofConv v * δ)
    rw [hfg u, hfg v, map_add, map_mul, hσ]
  · show (g.ofConv u + g.ofConv v * δ) * σ (f.ofConv u + f.ofConv v * δ) = 1
    rw [hfg u, hfg v, map_add, map_mul, hσ]
    have hσrel : (σ (f.ofConv u))^2
        - algebraMap K (AlgebraicClosure K) c * (σ (f.ofConv v))^2 = 1 := by
      have := congrArg σ (hrel_φ f.ofConv)
      simp only [map_sub, map_mul, map_pow, map_one, AlgEquiv.commutes] at this
      exact this
    linear_combination hσrel - (σ (f.ofConv v))^2 * hδ

end S_HopfAlgebra_exists_withConv_equiv_rootsOfUnity_of_comul_gens_quadraticTwist
end P2MW

-- merged from Theorems/Thm_HopfAlgebra_exists_withConv_equiv_rootsOfUnity_of_comul_gens_quadraticTwist.lean
section
open scoped TensorProduct in
theorem HopfAlgebra.exists_withConv_equiv_rootsOfUnity_of_comul_gens_quadraticTwist
    (K : Type) [Field K] [CharZero K] (c : K) (hc : c ≠ 0) (hnsq : ¬ IsSquare c)
    (n : ℕ) [Fact n.Prime]
    (δ : AlgebraicClosure K) (hδ : δ * δ = algebraMap K (AlgebraicClosure K) c)
    (A : Type) [CommRing A] [HopfAlgebra K A] (u v : A)
    (hrel : u ^ 2 - algebraMap K A c * v ^ 2 = 1)
    (hcu : Coalgebra.comul (R := K) u = u ⊗ₜ[K] u + c • (v ⊗ₜ[K] v))
    (hcv : Coalgebra.comul (R := K) v = u ⊗ₜ[K] v + v ⊗ₜ[K] u)
    (hn : ∀ f : A →ₐ[K] AlgebraicClosure K, (f u + f v * δ) ^ n = 1)
    (hlift : ∀ (w z : AlgebraicClosure K),
      w ^ 2 - algebraMap K (AlgebraicClosure K) c * z ^ 2 = 1 →
      (w + z * δ) ^ n = 1 →
      ∃! f : A →ₐ[K] AlgebraicClosure K, f u = w ∧ f v = z) :
    ∃ eμ : WithConv (A →ₐ[K] AlgebraicClosure K) ≃ rootsOfUnity n (AlgebraicClosure K),
      (∀ f g, eμ (f * g) = eμ f * eμ g) ∧
      ∀ (σ : AlgebraicClosure K ≃ₐ[K] AlgebraicClosure K)
        (f g : WithConv (A →ₐ[K] AlgebraicClosure K)),
        (∀ a : A, g a = σ (f a)) →
        (σ δ = δ →
          ((eμ g : (AlgebraicClosure K)ˣ) : AlgebraicClosure K)
          = σ ((eμ f : (AlgebraicClosure K)ˣ) : AlgebraicClosure K)) ∧
        (σ δ = -δ →
          ((eμ g : (AlgebraicClosure K)ˣ) : AlgebraicClosure K)
          * σ ((eμ f : (AlgebraicClosure K)ˣ) : AlgebraicClosure K) = 1) := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_exists_withConv_equiv_rootsOfUnity_of_comul_gens_quadraticTwist.solution

end
