import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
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
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.AdicCompletion.Algebra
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FintypeCat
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AdicCompletion_exists_linearMap_forall_val_apply_eq_mk_apply

set_option autoImplicit false

universe u

theorem solution
    {A : Type u} [CommRing A] (I : Ideal A)
    (M N : Type u) [AddCommGroup M] [Module A M] [AddCommGroup N] [Module A N] :
    ∃ θ : AdicCompletion I (M →ₗ[A] N) →ₗ[A] (M →ₗ[A] AdicCompletion I N),
      ∀ (x : AdicCompletion I (M →ₗ[A] N)) (n : ℕ) (g : M →ₗ[A] N),
        Submodule.Quotient.mk g = x.val n →
          ∀ m : M, (θ x m).val n = Submodule.Quotient.mk (g m) := by
  classical

  let β : ∀ n : ℕ, (M →ₗ[A] N) →ₗ[A] (M →ₗ[A] N ⧸ (I ^ n • ⊤ : Submodule A N)) :=
    fun n => LinearMap.compRight A (Submodule.mkQ (I ^ n • ⊤ : Submodule A N))
  have hβ : ∀ n : ℕ, (I ^ n • ⊤ : Submodule A (M →ₗ[A] N)) ≤ LinearMap.ker (β n) := by
    intro n
    refine Submodule.smul_le.mpr fun a ha g _ => ?_
    rw [LinearMap.mem_ker]
    ext m
    simp only [β, LinearMap.compRight_apply, LinearMap.comp_apply, LinearMap.smul_apply,
      Submodule.mkQ_apply, LinearMap.zero_apply]
    exact (Submodule.Quotient.mk_eq_zero _).mpr (Submodule.smul_mem_smul ha Submodule.mem_top)
  let α : ∀ n : ℕ, (M →ₗ[A] N) ⧸ (I ^ n • ⊤ : Submodule A (M →ₗ[A] N)) →ₗ[A]
      (M →ₗ[A] N ⧸ (I ^ n • ⊤ : Submodule A N)) :=
    fun n => (I ^ n • ⊤ : Submodule A (M →ₗ[A] N)).liftQ (β n) (hβ n)
  have hα : ∀ (n : ℕ) (g : M →ₗ[A] N) (m : M),
      α n (Submodule.Quotient.mk g) m = Submodule.Quotient.mk (g m) := by
    intro n g m
    simp only [α, Submodule.liftQ_apply, β, LinearMap.compRight_apply, LinearMap.comp_apply,
      Submodule.mkQ_apply]

  have hcompat : ∀ (x : AdicCompletion I (M →ₗ[A] N)) {m n : ℕ} (hle : m ≤ n),
      AdicCompletion.transitionMap I N hle ∘ₗ α n (x.val n) = α m (x.val m) := by
    intro x m n hle
    obtain ⟨g, hg⟩ := Submodule.Quotient.mk_surjective _ (x.val n)
    have hm : x.val m = Submodule.Quotient.mk g := by
      rw [← x.property hle, ← hg]
      exact Submodule.factor_mk _ g
    ext v
    rw [LinearMap.comp_apply, ← hg, hm, hα, hα]
    exact Submodule.factor_mk _ (g v)

  let θfun : AdicCompletion I (M →ₗ[A] N) → (M →ₗ[A] AdicCompletion I N) :=
    fun x => AdicCompletion.lift I (fun n => α n (x.val n)) (fun hle => hcompat x hle)
  have hθfun : ∀ (x : AdicCompletion I (M →ₗ[A] N)) (m : M) (n : ℕ),
      (θfun x m).val n = α n (x.val n) m := fun x m n => rfl
  refine ⟨{ toFun := θfun, map_add' := ?_, map_smul' := ?_ }, ?_⟩
  · intro x y
    refine LinearMap.ext fun m => AdicCompletion.ext fun n => ?_
    simp only [hθfun, LinearMap.add_apply, AdicCompletion.val_add_apply, LinearMap.map_add]
  · intro a x
    refine LinearMap.ext fun m => AdicCompletion.ext fun n => ?_
    simp only [hθfun, RingHom.id_apply, LinearMap.smul_apply, AdicCompletion.val_smul_apply,
      LinearMap.map_smul]
  · intro x n g hg m
    show (θfun x m).val n = _
    rw [hθfun, ← hg, hα]

end S_AdicCompletion_exists_linearMap_forall_val_apply_eq_mk_apply
end P2MW

-- merged from Theorems/Thm_AdicCompletion_exists_linearMap_forall_val_apply_eq_mk_apply.lean
section
set_option autoImplicit false

universe u

theorem AdicCompletion.exists_linearMap_forall_val_apply_eq_mk_apply
    {A : Type u} [CommRing A] (I : Ideal A)
    (M N : Type u) [AddCommGroup M] [Module A M] [AddCommGroup N] [Module A N] :
    ∃ θ : AdicCompletion I (M →ₗ[A] N) →ₗ[A] (M →ₗ[A] AdicCompletion I N),
      ∀ (x : AdicCompletion I (M →ₗ[A] N)) (n : ℕ) (g : M →ₗ[A] N),
        Submodule.Quotient.mk g = x.val n →
          ∀ m : M, (θ x m).val n = Submodule.Quotient.mk (g m) := by p2m_exact_reverting @_root_.P2MW.S_AdicCompletion_exists_linearMap_forall_val_apply_eq_mk_apply.solution

end
