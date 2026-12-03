import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.CharP.MixedCharZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Morphisms.FiniteType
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
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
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
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.Coalgebra.MonoidAlgebra
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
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
import P2M.Util

namespace P2MW.S_MonoidAlgebra_exists_equiv_withConv_algHom_rootsOfUnity_zmod

set_option maxHeartbeats 12800000

namespace MuPoints

variable (K : Type) [Field K] [CharZero K] (n : ℕ) [NeZero n]

local notation "K̄" => AlgebraicClosure K
local notation "G" => Multiplicative (ZMod n)
local notation "A" => MonoidAlgebra K (Multiplicative (ZMod n))

abbrev γ : Multiplicative (ZMod n) := Multiplicative.ofAdd (1 : ZMod n)

lemma γ_pow_n : (γ n) ^ n = 1 := by
  rw [← ofAdd_nsmul, nsmul_eq_mul, mul_one, ZMod.natCast_self, ofAdd_zero]

lemma γ_pow_val (g : G) : (γ n) ^ (Multiplicative.toAdd g).val = g := by
  rw [← ofAdd_nsmul, nsmul_eq_mul, mul_one, ZMod.natCast_val, ZMod.cast_id', id_eq,
    ofAdd_toAdd]

lemma val_pow_eq_one (f : WithConv (A →ₐ[K] K̄)) :
    (f (MonoidAlgebra.of K G (γ n))) ^ n = 1 := by
  rw [← map_pow, ← map_pow, γ_pow_n, map_one, map_one]

lemma val_ne_zero (f : WithConv (A →ₐ[K] K̄)) :
    f (MonoidAlgebra.of K G (γ n)) ≠ 0 := fun h => by
  have := val_pow_eq_one K n f
  rw [h, zero_pow (NeZero.ne n)] at this
  exact one_ne_zero this.symm

noncomputable def toRoot (f : WithConv (A →ₐ[K] K̄)) : rootsOfUnity n K̄ :=
  ⟨Units.mk0 _ (val_ne_zero K n f), by
    rw [mem_rootsOfUnity]; ext; push_cast; exact val_pow_eq_one K n f⟩

lemma toRoot_coe (f : WithConv (A →ₐ[K] K̄)) :
    ((toRoot K n f : K̄ˣ) : K̄) = f (MonoidAlgebra.of K G (γ n)) := rfl

lemma convMul_of (f g : WithConv (A →ₐ[K] K̄)) (x : G) :
    (f * g) (MonoidAlgebra.of K G x)
    = f (MonoidAlgebra.of K G x) * g (MonoidAlgebra.of K G x) := by
  show (f * g).ofConv _ = f.ofConv _ * g.ofConv _
  rw [AlgHom.convMul_apply, MonoidAlgebra.of_apply, MonoidAlgebra.comul_single]
  have h1 : (CoalgebraStruct.comul (R := K) (1 : K)) = (1:K) ⊗ₜ[K] (1:K) := by
    simp [CoalgebraStruct.comul]
  rw [h1, TensorProduct.map_tmul, Algebra.TensorProduct.lift_tmul]
  rfl

lemma toRoot_mul (f g : WithConv (A →ₐ[K] K̄)) :
    toRoot K n (f * g) = toRoot K n f * toRoot K n g := by
  refine Subtype.ext (Units.ext ?_)
  push_cast
  exact convMul_of K n f g (γ n)

lemma toRoot_gal (σ : K̄ ≃ₐ[K] K̄) (f g : WithConv (A →ₐ[K] K̄))
    (hfg : ∀ a, g a = σ (f a)) :
    ((toRoot K n g : K̄ˣ) : K̄) = σ ((toRoot K n f : K̄ˣ) : K̄) := by
  rw [toRoot_coe, toRoot_coe]; exact hfg _

lemma toRoot_injective : Function.Injective (toRoot K n) := by
  intro f g h
  have hval : f (MonoidAlgebra.of K G (γ n)) = g (MonoidAlgebra.of K G (γ n)) := by
    have hh : ((toRoot K n f : K̄ˣ) : K̄) = ((toRoot K n g : K̄ˣ) : K̄) := by rw [h]
    rwa [toRoot_coe, toRoot_coe] at hh
  suffices hof : f.ofConv = g.ofConv by
    calc f = WithConv.toConv f.ofConv := rfl
      _ = WithConv.toConv g.ofConv := by rw [hof]
      _ = g := rfl
  apply (MonoidAlgebra.lift K K̄ G).symm.injective
  refine MonoidHom.ext fun x => ?_
  rw [MonoidAlgebra.lift_symm_apply, MonoidAlgebra.lift_symm_apply]
  show f (MonoidAlgebra.of K G x) = g (MonoidAlgebra.of K G x)
  rw [← γ_pow_val n x]; simp only [map_pow]
  exact congrArg (· ^ (Multiplicative.toAdd x).val) hval

noncomputable def rootHom (ζ : K̄ˣ) (hζ : ζ ^ n = 1) : G →* K̄ˣ where
  toFun g := ζ ^ (Multiplicative.toAdd g).val
  map_one' := by simp
  map_mul' a b := by
    have hζpow : ∀ m : ℕ, ζ ^ m = ζ ^ (m % n) := fun m => by
      conv_lhs => rw [← Nat.mod_add_div m n, pow_add, pow_mul, hζ, one_pow, mul_one]
    simp only [toAdd_mul]
    rw [ZMod.val_add, ← hζpow, pow_add]

lemma rootHom_γ (ζ : K̄ˣ) (hζ : ζ ^ n = 1) : rootHom K n ζ hζ (γ n) = ζ := by
  show ζ ^ (Multiplicative.toAdd (γ n)).val = ζ
  have hv : (Multiplicative.toAdd (γ n)).val = 1 % n := by
    rw [show Multiplicative.toAdd (γ n) = (1:ZMod n) from rfl,
      show (1:ZMod n) = ((1:ℕ):ZMod n) from (Nat.cast_one (R := ZMod n)).symm,
      ZMod.val_natCast]
  have hζpow : ∀ m : ℕ, ζ ^ (m % n) = ζ ^ m := fun m => by
    conv_rhs => rw [← Nat.mod_add_div m n, pow_add, pow_mul, hζ, one_pow, mul_one]
  rw [hv, hζpow 1, pow_one]

noncomputable def fromRoot (ζ : rootsOfUnity n K̄) : WithConv (A →ₐ[K] K̄) :=
  WithConv.toConv <| (MonoidAlgebra.lift K K̄ G) <|
    (Units.coeHom K̄).comp (rootHom K n (ζ : K̄ˣ) ((mem_rootsOfUnity ..).mp ζ.2))

lemma fromRoot_val (ζ : rootsOfUnity n K̄) :
    (fromRoot K n ζ) (MonoidAlgebra.of K G (γ n)) = ((ζ : K̄ˣ) : K̄) := by
  show ((MonoidAlgebra.lift K K̄ G) _) (MonoidAlgebra.of K G (γ n)) = _
  rw [show (MonoidAlgebra.of K G (γ n)) = MonoidAlgebra.single (γ n) 1 from rfl,
    ← MonoidAlgebra.lift_symm_apply, Equiv.symm_apply_apply]
  simp only [MonoidHom.comp_apply, Units.coeHom_apply]
  rw [rootHom_γ]

lemma toRoot_fromRoot (ζ : rootsOfUnity n K̄) :
    toRoot K n (fromRoot K n ζ) = ζ := by
  refine Subtype.ext (Units.ext ?_)
  rw [toRoot_coe, fromRoot_val]

lemma toRoot_surjective : Function.Surjective (toRoot K n) :=
  fun ζ => ⟨fromRoot K n ζ, toRoot_fromRoot K n ζ⟩

end MuPoints

open MuPoints in
theorem solution
    (K : Type) [Field K] [CharZero K] (n : ℕ) [NeZero n] :
    ∃ eμ : WithConv (MonoidAlgebra K (Multiplicative (ZMod n)) →ₐ[K] AlgebraicClosure K)
        ≃ rootsOfUnity n (AlgebraicClosure K),
      (∀ f g, eμ (f * g) = eμ f * eμ g) ∧
      ∀ (σ : AlgebraicClosure K ≃ₐ[K] AlgebraicClosure K) f g,
        (∀ a, g a = σ (f a))
        → ((eμ g : (AlgebraicClosure K)ˣ) : AlgebraicClosure K)
          = σ ((eμ f : (AlgebraicClosure K)ˣ) : AlgebraicClosure K) := by
  exact ⟨Equiv.ofBijective (toRoot K n) ⟨toRoot_injective K n, toRoot_surjective K n⟩,
    toRoot_mul K n, toRoot_gal K n⟩

end S_MonoidAlgebra_exists_equiv_withConv_algHom_rootsOfUnity_zmod
end P2MW

-- merged from Theorems/Thm_MonoidAlgebra_exists_equiv_withConv_algHom_rootsOfUnity_zmod.lean
section
theorem MonoidAlgebra.exists_equiv_withConv_algHom_rootsOfUnity_zmod
    (K : Type) [Field K] [CharZero K] (n : ℕ) [NeZero n] :
    ∃ eμ : WithConv (MonoidAlgebra K (Multiplicative (ZMod n)) →ₐ[K] AlgebraicClosure K)
        ≃ rootsOfUnity n (AlgebraicClosure K),
      (∀ f g, eμ (f * g) = eμ f * eμ g) ∧
      ∀ (σ : AlgebraicClosure K ≃ₐ[K] AlgebraicClosure K) f g,
        (∀ a, g a = σ (f a))
        → ((eμ g : (AlgebraicClosure K)ˣ) : AlgebraicClosure K)
          = σ ((eμ f : (AlgebraicClosure K)ˣ) : AlgebraicClosure K) := by p2m_exact_reverting @_root_.P2MW.S_MonoidAlgebra_exists_equiv_withConv_algHom_rootsOfUnity_zmod.solution

end
