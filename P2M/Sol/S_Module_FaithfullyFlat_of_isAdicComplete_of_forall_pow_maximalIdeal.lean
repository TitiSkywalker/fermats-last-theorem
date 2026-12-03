import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.AdicCompletion.AsTensorProduct
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.AdicCompletion.Exactness
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_FaithfullyFlat_of_isAdicComplete_of_forall_pow_maximalIdeal

set_option autoImplicit false

open IsLocalRing

theorem solution
    (R B : Type*) [CommRing R] [IsLocalRing R] [IsNoetherianRing R]
    [CommRing B] [IsLocalRing B] [IsAdicComplete (IsLocalRing.maximalIdeal B) B]
    [Algebra R B] [IsLocalHom (algebraMap R B)]
    (hinj : ∀ (n : ℕ) (r : R), algebraMap R B r ∈ IsLocalRing.maximalIdeal B ^ n → r ∈ IsLocalRing.maximalIdeal R ^ n)
    (hsurj : ∀ (n : ℕ) (b : B), ∃ r : R, b - algebraMap R B r ∈ IsLocalRing.maximalIdeal B ^ n) :
    Module.FaithfullyFlat R B := by
  classical
  set mR := maximalIdeal R with hmR
  set mB := maximalIdeal B with hmB

  have hloc : ∀ r : R, r ∈ mR → algebraMap R B r ∈ mB := by
    intro r hr
    by_contra h
    have hu : IsUnit (algebraMap R B r) := by
      simpa [hmB, mem_maximalIdeal, mem_nonunits_iff] using h
    exact (hmR ▸ hr : r ∈ maximalIdeal R) (IsLocalHom.map_nonunit r hu)
  have hmapPow : ∀ (n : ℕ) (r : R), r ∈ mR ^ n → algebraMap R B r ∈ mB ^ n := by
    intro n r hr
    have h1 : (mR ^ n).map (algebraMap R B) ≤ mB ^ n := by
      rw [Ideal.map_pow]
      exact Ideal.pow_right_mono (Ideal.map_le_iff_le_comap.mpr fun r hr => Ideal.mem_comap.mpr (hloc r hr)) n
    exact h1 (Ideal.mem_map_of_mem _ hr)

  have smodR : ∀ (n : ℕ) (r : R), r ∈ (mR ^ n • ⊤ : Submodule R R) ↔ r ∈ mR ^ n := by
    intro n r; rw [Ideal.smul_eq_mul, Ideal.mul_top]
  have smodB : ∀ (n : ℕ) (b : B), b ∈ (mB ^ n • ⊤ : Submodule B B) ↔ b ∈ mB ^ n := by
    intro n b; rw [Ideal.smul_eq_mul, Ideal.mul_top]

  choose ρ hρ using fun n b => hsurj n b

  have key : ∀ (n : ℕ) (b : B) (r r' : R), b - algebraMap R B r ∈ mB ^ n → b - algebraMap R B r' ∈ mB ^ n →
      (Submodule.Quotient.mk r : R ⧸ (mR ^ n • ⊤ : Submodule R R)) = Submodule.Quotient.mk r' := by
    intro n b r r' h h'
    rw [Submodule.Quotient.eq, smodR]
    apply hinj
    rw [map_sub]
    have : algebraMap R B r - algebraMap R B r' = (b - algebraMap R B r') - (b - algebraMap R B r) := by ring
    rw [this]
    exact Ideal.sub_mem _ h' h

  let ψ : ∀ n : ℕ, B →ₗ[R] R ⧸ (mR ^ n • ⊤ : Submodule R R) := fun n =>
    { toFun := fun b => Submodule.Quotient.mk (ρ n b)
      map_add' := fun b b' => by
        rw [← Submodule.Quotient.mk_add]
        apply key n (b + b') _ _ (hρ n (b + b'))
        rw [map_add]
        have : b + b' - (algebraMap R B (ρ n b) + algebraMap R B (ρ n b')) =
            (b - algebraMap R B (ρ n b)) + (b' - algebraMap R B (ρ n b')) := by ring
        rw [this]
        exact Ideal.add_mem _ (hρ n b) (hρ n b')
      map_smul' := fun r b => by
        rw [RingHom.id_apply, ← Submodule.Quotient.mk_smul]
        apply key n (r • b) _ _ (hρ n (r • b))
        rw [smul_eq_mul, map_mul, Algebra.smul_def, ← mul_sub]
        exact Ideal.mul_mem_left _ _ (hρ n b) }
  have hψ : ∀ (n : ℕ) (b : B), ψ n b = Submodule.Quotient.mk (ρ n b) := fun n b => rfl
  have hcompat : ∀ {m n : ℕ} (hle : m ≤ n),
      AdicCompletion.transitionMap mR R hle ∘ₗ ψ n = ψ m := by
    intro m n hle
    ext b
    rw [LinearMap.comp_apply, hψ, hψ]
    show Submodule.Quotient.mk (ρ n b) = Submodule.Quotient.mk (ρ m b)
    exact key m b _ _ (Ideal.pow_le_pow_right hle (hρ n b)) (hρ m b)
  let Ψ : B →ₗ[R] AdicCompletion mR R := AdicCompletion.lift mR ψ hcompat
  have hΨ : ∀ (b : B) (n : ℕ), (Ψ b).val n = Submodule.Quotient.mk (ρ n b) := fun b n => rfl

  have hinjΨ : Function.Injective Ψ := by
    rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff]
    intro b hb
    rw [LinearMap.mem_ker] at hb
    apply IsHausdorff.haus (IsAdicComplete.toIsHausdorff : IsHausdorff mB B) b
    intro n
    rw [SModEq.zero, smodB]
    have h0 : (Ψ b).val n = 0 := by rw [hb]; rfl
    rw [hΨ, Submodule.Quotient.mk_eq_zero, smodR] at h0
    have : b = (b - algebraMap R B (ρ n b)) + algebraMap R B (ρ n b) := by ring
    rw [this]
    exact Ideal.add_mem _ (hρ n b) (hmapPow n _ h0)

  have hsurjΨ : Function.Surjective Ψ := by
    intro x
    induction x using AdicCompletion.induction_on with
    | h f =>

      have hcau : ∀ {m n : ℕ}, m ≤ n → algebraMap R B (f m) ≡ algebraMap R B (f n) [SMOD (mB ^ m • ⊤ : Submodule B B)] := by
        intro m n hle
        rw [SModEq.sub_mem, smodB, ← map_sub]
        apply hmapPow
        have := f.property hle
        rw [SModEq.sub_mem, smodR] at this
        exact this
      obtain ⟨L, hL⟩ := IsPrecomplete.prec (IsAdicComplete.toIsPrecomplete : IsPrecomplete mB B) @hcau
      refine ⟨L, ?_⟩
      ext n
      rw [hΨ, AdicCompletion.mk_apply_coe]
      show Submodule.Quotient.mk (ρ n L) = Submodule.Quotient.mk (f n)
      apply key n L _ _ (hρ n L)
      have := (hL n).symm
      rw [SModEq.sub_mem, smodB] at this
      exact this
  let e : B ≃ₗ[R] AdicCompletion mR R := LinearEquiv.ofBijective Ψ ⟨hinjΨ, hsurjΨ⟩

  haveI : Module.Flat R B := Module.Flat.of_linearEquiv e

  refine (Module.FaithfullyFlat.iff_flat_and_proper_ideal R B).mpr ⟨inferInstance, fun I hI => ?_⟩
  intro htop
  have hle : I ≤ mR := IsLocalRing.le_maximalIdeal hI
  have h1 : (1 : B) ∈ I • (⊤ : Submodule R B) := by rw [htop]; exact Submodule.mem_top
  have h2 : I • (⊤ : Submodule R B) ≤ (mB.restrictScalars R) := by
    rw [Ideal.smul_top_eq_map]
    intro b hb
    exact (Ideal.map_le_iff_le_comap.mpr (fun r hr => Ideal.mem_comap.mpr (hloc r (hle hr)))) hb
  exact (Ideal.ne_top_iff_one _).mp (maximalIdeal.isMaximal B).ne_top (h2 h1)

end S_Module_FaithfullyFlat_of_isAdicComplete_of_forall_pow_maximalIdeal
end P2MW

-- merged from Theorems/Thm_Module_FaithfullyFlat_of_isAdicComplete_of_forall_pow_maximalIdeal.lean
section
set_option autoImplicit false

theorem Module.FaithfullyFlat.of_isAdicComplete_of_forall_pow_maximalIdeal
    (R B : Type*) [CommRing R] [IsLocalRing R] [IsNoetherianRing R]
    [CommRing B] [IsLocalRing B] [IsAdicComplete (IsLocalRing.maximalIdeal B) B]
    [Algebra R B] [IsLocalHom (algebraMap R B)]
    (hinj : ∀ (n : ℕ) (r : R), algebraMap R B r ∈ IsLocalRing.maximalIdeal B ^ n → r ∈ IsLocalRing.maximalIdeal R ^ n)
    (hsurj : ∀ (n : ℕ) (b : B), ∃ r : R, b - algebraMap R B r ∈ IsLocalRing.maximalIdeal B ^ n) :
    Module.FaithfullyFlat R B := by p2m_exact_reverting @_root_.P2MW.S_Module_FaithfullyFlat_of_isAdicComplete_of_forall_pow_maximalIdeal.solution

end
