import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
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
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_FormallySmooth_exists_algEquiv_comp_eq_of_isNilpotent_of_ker_eq_map

set_option autoImplicit false

universe u v w x

namespace SmoothLiftUnique

variable {R : Type u} [CommRing R] (I : Ideal R)
variable {A : Type v} [CommRing A] [Algebra R A]

def K (k : ℕ) : Submodule R A := (I ^ k) • ⊤

theorem K_zero : K I (A := A) 0 = ⊤ := by
  rw [K, pow_zero, Ideal.one_eq_top, Submodule.top_smul]

theorem K_one : K I (A := A) 1 = (I.map (algebraMap R A)).restrictScalars R := by
  rw [K, pow_one, Ideal.smul_top_eq_map]

theorem mem_K_one_iff (a : A) : a ∈ K I (A := A) 1 ↔ a ∈ I.map (algebraMap R A) := by
  rw [K_one]; rfl

theorem K_eq_bot_of_pow_eq_bot {n : ℕ} (hn : I ^ n = ⊥) : K I (A := A) n = ⊥ := by
  rw [K, hn, Submodule.bot_smul]

theorem sub_mem_K_succ (θ : A →ₐ[R] A) (hθ : ∀ a, θ a - a ∈ I.map (algebraMap R A))
    {k : ℕ} {a : A} (ha : a ∈ K I k) : θ a - a ∈ K I (k + 1) := by
  rw [K] at ha
  induction ha using Submodule.smul_induction_on' with
  | smul r hr m _ =>
    have hθm : θ m - m ∈ K I (A := A) 1 := (mem_K_one_iff I _).mpr (hθ m)
    rw [K, pow_one] at hθm
    rw [map_smul, ← smul_sub, K, pow_succ, Submodule.mul_smul]
    exact Submodule.smul_mem_smul hr hθm
  | add x _ y _ hx hy =>
    have : θ (x + y) - (x + y) = (θ x - x) + (θ y - y) := by rw [map_add]; ring
    rw [this]
    exact Submodule.add_mem _ hx hy

theorem bijective_of_forall_sub_mem (hI : IsNilpotent I) (θ : A →ₐ[R] A)
    (hθ : ∀ a, θ a - a ∈ I.map (algebraMap R A)) : Function.Bijective θ := by
  obtain ⟨n, hn⟩ := hI
  have hKn : K I (A := A) n = ⊥ := K_eq_bot_of_pow_eq_bot I hn
  constructor
  ·
    intro a b hab
    have hab' : θ (a - b) = 0 := by rw [map_sub, hab, sub_self]
    suffices h : ∀ k, a - b ∈ K I (A := A) k by
      have := h n
      rw [hKn, Submodule.mem_bot] at this
      exact sub_eq_zero.mp this
    intro k
    induction k with
    | zero => rw [K_zero]; exact Submodule.mem_top
    | succ k ih =>
      have := sub_mem_K_succ I θ hθ ih
      rw [hab', zero_sub] at this
      simpa using Submodule.neg_mem _ this
  ·
    intro b
    suffices h : ∀ k, ∃ a, b - θ a ∈ K I (A := A) k by
      obtain ⟨a, ha⟩ := h n
      rw [hKn, Submodule.mem_bot, sub_eq_zero] at ha
      exact ⟨a, ha.symm⟩
    intro k
    induction k with
    | zero => exact ⟨0, by rw [K_zero]; exact Submodule.mem_top⟩
    | succ k ih =>
      obtain ⟨a, ha⟩ := ih
      refine ⟨a + (b - θ a), ?_⟩
      have := sub_mem_K_succ I θ hθ ha
      have h : b - θ (a + (b - θ a)) = -(θ (b - θ a) - (b - θ a)) := by rw [map_add]; ring
      rw [h]
      exact Submodule.neg_mem _ this

end SmoothLiftUnique

open SmoothLiftUnique in

theorem solution
    {R : Type u} [CommRing R] (I : Ideal R) (hI : IsNilpotent I)
    {A : Type v} {A' : Type w} {A₀ : Type x} [CommRing A] [CommRing A'] [CommRing A₀]
    [Algebra R A] [Algebra R A'] [Algebra R A₀]
    [Algebra.FormallySmooth R A] [Algebra.FormallySmooth R A']
    (g : A →ₐ[R] A₀) (g' : A' →ₐ[R] A₀)
    (hg : Function.Surjective g) (hg' : Function.Surjective g')
    (hkg : RingHom.ker g = I.map (algebraMap R A)) (hkg' : RingHom.ker g' = I.map (algebraMap R A')) :
    ∃ e : A ≃ₐ[R] A', g'.comp (e : A →ₐ[R] A') = g := by
  obtain ⟨n, hn⟩ := id hI
  have hnil : IsNilpotent (RingHom.ker (g : A →+* A₀)) := by
    refine ⟨n, ?_⟩
    rw [RingHom.ker_coe_toRingHom, hkg, ← Ideal.map_pow, hn, Ideal.zero_eq_bot, Ideal.map_bot]
    exact Ideal.zero_eq_bot.symm
  have hnil' : IsNilpotent (RingHom.ker (g' : A' →+* A₀)) := by
    refine ⟨n, ?_⟩
    rw [RingHom.ker_coe_toRingHom, hkg', ← Ideal.map_pow, hn, Ideal.zero_eq_bot, Ideal.map_bot]
    exact Ideal.zero_eq_bot.symm

  let φ : A →ₐ[R] A' := Algebra.FormallySmooth.liftOfSurjective g g' hg' hnil'
  have hφ : g'.comp φ = g := Algebra.FormallySmooth.comp_liftOfSurjective g g' hg' hnil'
  let ψ : A' →ₐ[R] A := Algebra.FormallySmooth.liftOfSurjective g' g hg hnil
  have hψ : g.comp ψ = g' := Algebra.FormallySmooth.comp_liftOfSurjective g' g hg hnil

  have h1 : Function.Bijective (ψ.comp φ) := by
    refine bijective_of_forall_sub_mem I hI _ (fun a => ?_)
    rw [← hkg, RingHom.mem_ker, map_sub, sub_eq_zero, AlgHom.comp_apply]
    change (g.comp ψ) (φ a) = g a
    rw [hψ, ← AlgHom.comp_apply, hφ]
  have h2 : Function.Bijective (φ.comp ψ) := by
    refine bijective_of_forall_sub_mem I hI _ (fun a => ?_)
    rw [← hkg', RingHom.mem_ker, map_sub, sub_eq_zero, AlgHom.comp_apply]
    change (g'.comp φ) (ψ a) = g' a
    rw [hφ, ← AlgHom.comp_apply, hψ]
  have hφbij : Function.Bijective φ :=
    ⟨Function.Injective.of_comp (f := ψ) h1.1, Function.Surjective.of_comp (g := ψ) h2.2⟩
  exact ⟨AlgEquiv.ofBijective φ hφbij, hφ⟩

end S_Algebra_FormallySmooth_exists_algEquiv_comp_eq_of_isNilpotent_of_ker_eq_map
end P2MW

-- merged from Theorems/Thm_Algebra_FormallySmooth_exists_algEquiv_comp_eq_of_isNilpotent_of_ker_eq_map.lean
section
set_option autoImplicit false

universe u v w x

theorem Algebra.FormallySmooth.exists_algEquiv_comp_eq_of_isNilpotent_of_ker_eq_map
    {R : Type u} [CommRing R] (I : Ideal R) (hI : IsNilpotent I)
    {A : Type v} {A' : Type w} {A₀ : Type x} [CommRing A] [CommRing A'] [CommRing A₀]
    [Algebra R A] [Algebra R A'] [Algebra R A₀]
    [Algebra.FormallySmooth R A] [Algebra.FormallySmooth R A']
    (g : A →ₐ[R] A₀) (g' : A' →ₐ[R] A₀)
    (hg : Function.Surjective g) (hg' : Function.Surjective g')
    (hkg : RingHom.ker g = I.map (algebraMap R A)) (hkg' : RingHom.ker g' = I.map (algebraMap R A')) :
    ∃ e : A ≃ₐ[R] A', g'.comp (e : A →ₐ[R] A') = g := by p2m_exact_reverting @_root_.P2MW.S_Algebra_FormallySmooth_exists_algEquiv_comp_eq_of_isNilpotent_of_ker_eq_map.solution

end
