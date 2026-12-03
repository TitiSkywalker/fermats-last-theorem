import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.Ring.FilteredColimits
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.ModelTheory.Satisfiability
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
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.Coalgebra.MonoidAlgebra
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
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

namespace P2MW.S_Bialgebra_nonempty_bialgEquiv_monoidAlgebra_of_basis_pow_of_comul_eq_tmul_self

set_option autoImplicit false
open scoped TensorProduct
universe u v

theorem solution
    {R : Type u} [CommRing R] {H : Type v} [CommRing H] [Bialgebra R H]
    (n : ℕ) [NeZero n] (x : H)
    (hΔ : Coalgebra.comul (R := R) x = x ⊗ₜ[R] x) (hε : Coalgebra.counit (R := R) x = 1)
    (hxn : x ^ n = 1)
    (b : Module.Basis (Fin n) R H) (hb : ∀ i : Fin n, b i = x ^ (i : ℕ)) :
    Nonempty (H ≃ₐc[R] MonoidAlgebra R (Multiplicative (ZMod n))) := by
  classical

  have hmod : ∀ m : ℕ, x ^ (m % n) = x ^ m := fun m => by
    conv_rhs => rw [← Nat.mod_add_div m n, pow_add, pow_mul, hxn, one_pow, mul_one]

  let φ : Multiplicative (ZMod n) →* H :=
    { toFun := fun g => x ^ (Multiplicative.toAdd g).val
      map_one' := by simp
      map_mul' := fun g h => by
        simp only [toAdd_mul]
        rw [ZMod.val_add, hmod, pow_add] }
  have hφ : ∀ g, φ g = x ^ (Multiplicative.toAdd g).val := fun g => rfl

  let e : Multiplicative (ZMod n) ≃ Fin n :=
    { toFun := fun g => ⟨(Multiplicative.toAdd g).val, ZMod.val_lt _⟩
      invFun := fun i => Multiplicative.ofAdd ((i : ℕ) : ZMod n)
      left_inv := fun g => by simp
      right_inv := fun i => by ext; simp [ZMod.val_natCast, Nat.mod_eq_of_lt i.isLt] }
  have he : ∀ g, ((e g : Fin n) : ℕ) = (Multiplicative.toAdd g).val := fun g => rfl

  let θ : MonoidAlgebra R (Multiplicative (ZMod n)) →ₐ[R] H := MonoidAlgebra.lift R H _ φ
  have hθ1 : ∀ g, θ (MonoidAlgebra.single g 1) = x ^ (Multiplicative.toAdd g).val := by
    intro g
    rw [MonoidAlgebra.lift_single, one_smul, hφ]

  let b' : Module.Basis (Multiplicative (ZMod n)) R H := b.reindex e.symm
  have hb' : ∀ g, b' g = x ^ (Multiplicative.toAdd g).val := by
    intro g
    rw [Module.Basis.reindex_apply, Equiv.symm_symm, hb, he]
  have hlin : θ.toLinearMap = (b'.repr.symm : (Multiplicative (ZMod n) →₀ R) →ₗ[R] H) ∘ₗ
      (MonoidAlgebra.coeffLinearEquiv R).toLinearMap := by
    apply MonoidAlgebra.lhom_ext'
    intro g
    apply LinearMap.ext_ring
    simp only [LinearMap.comp_apply, MonoidAlgebra.lsingle_apply, LinearEquiv.coe_coe,
      MonoidAlgebra.coeffLinearEquiv_apply, MonoidAlgebra.coeff_single,
      Module.Basis.repr_symm_apply, Finsupp.linearCombination_single, one_smul, hb']
    exact hθ1 g
  have hbij : Function.Bijective θ := by
    have hcoe : ⇑θ = ⇑(b'.repr.symm) ∘ ⇑(MonoidAlgebra.coeffLinearEquiv R (S := R)
        (M := Multiplicative (ZMod n))) := congrArg DFunLike.coe hlin
    rw [hcoe]
    exact b'.repr.symm.bijective.comp (MonoidAlgebra.coeffLinearEquiv R).bijective
  let f : MonoidAlgebra R (Multiplicative (ZMod n)) ≃ₐ[R] H := AlgEquiv.ofBijective θ hbij
  have hf : ∀ a, f a = θ a := fun a => rfl

  have hΔk : ∀ k : ℕ, Coalgebra.comul (R := R) (x ^ k) = (x ^ k) ⊗ₜ[R] (x ^ k) := by
    intro k
    rw [← Bialgebra.comulAlgHom_apply, map_pow, Bialgebra.comulAlgHom_apply, hΔ, Algebra.TensorProduct.tmul_pow]
  have hεk : ∀ k : ℕ, Coalgebra.counit (R := R) (x ^ k) = 1 := by
    intro k
    rw [← Bialgebra.counitAlgHom_apply, map_pow, Bialgebra.counitAlgHom_apply, hε, one_pow]
  refine ⟨(BialgEquiv.ofAlgEquiv f ?_ ?_).symm⟩
  · apply MonoidAlgebra.algHom_ext _ (Subsingleton.elim _ _)
    intro g
    simp [hf, hθ1, hεk]
  · apply MonoidAlgebra.algHom_ext _ (Subsingleton.elim _ _)
    intro g
    simp [hf, hθ1, hΔk, CommSemiring.comul_apply]

end S_Bialgebra_nonempty_bialgEquiv_monoidAlgebra_of_basis_pow_of_comul_eq_tmul_self
end P2MW

-- merged from Theorems/Thm_Bialgebra_nonempty_bialgEquiv_monoidAlgebra_of_basis_pow_of_comul_eq_tmul_self.lean
section
open scoped TensorProduct

universe u v

theorem Bialgebra.nonempty_bialgEquiv_monoidAlgebra_of_basis_pow_of_comul_eq_tmul_self
    {R : Type u} [CommRing R] {H : Type v} [CommRing H] [Bialgebra R H]
    (n : ℕ) [NeZero n] (x : H)
    (hΔ : Coalgebra.comul (R := R) x = x ⊗ₜ[R] x) (hε : Coalgebra.counit (R := R) x = 1)
    (hxn : x ^ n = 1)
    (b : Module.Basis (Fin n) R H) (hb : ∀ i : Fin n, b i = x ^ (i : ℕ)) :
    Nonempty (H ≃ₐc[R] MonoidAlgebra R (Multiplicative (ZMod n))) := by p2m_exact_reverting @_root_.P2MW.S_Bialgebra_nonempty_bialgEquiv_monoidAlgebra_of_basis_pow_of_comul_eq_tmul_self.solution

end
