import Mathlib.Algebra.CharP.MixedCharZero
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Action
import Mathlib.LinearAlgebra.Projectivization.Cardinality
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.EnoughRootsOfUnity
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_CuspidalType_IsCuspidalOfType
import P2M.Sol.S_CuspidalType_pow_add_one_eq_one_iff_forall_theta_scalarUnit_eq_one

namespace P2MW.S_CuspidalType_exists_finset_monoidHom_mem_iff_forall_apply_eq_one_and_card_eq

set_option autoImplicit false

open Polynomial CuspidalType

open Finset

theorem solution (q : ℕ) [Fact q.Prime] (K : Type*) [Field K] [IsAlgClosed K] [CharZero K] :
    ∃ S₀ : Finset ((GaloisField q 2)ˣ →* Kˣ),
      (∀ μ : (GaloisField q 2)ˣ →* Kˣ,
        μ ∈ S₀ ↔ ∀ c : (ZMod q)ˣ, μ (Units.map (algebraMap (ZMod q) (GaloisField q 2)).toMonoidHom c) = 1) ∧
      S₀.card = q + 1 := by
  classical
  haveI : Fintype (GaloisField q 2)ˣ := Fintype.ofFinite _
  haveI : NeZero ((q + 1 : ℕ) : K) := ⟨by exact_mod_cast Nat.succ_ne_zero q⟩
  haveI : Fintype (rootsOfUnity (q + 1) K) := Fintype.ofFinite _

  obtain ⟨β, hβ⟩ := IsCyclic.exists_generator (α := (GaloisField q 2)ˣ)
  have hcardT : Fintype.card (GaloisField q 2)ˣ = q ^ 2 - 1 := by
    rw [Fintype.card_eq_nat_card, Nat.card_units, GaloisField.card q 2 two_ne_zero]
  have hordβ : orderOf β = q ^ 2 - 1 := by
    rw [orderOf_eq_card_of_forall_mem_zpowers hβ, ← hcardT, Nat.card_eq_fintype_card]
  have hdvd : q + 1 ∣ orderOf β := ⟨q - 1, by rw [hordβ, ← Nat.sq_sub_sq, one_pow]⟩

  have hgen : ∀ μ ν : (GaloisField q 2)ˣ →* Kˣ, μ β = ν β → μ = ν := by
    intro μ ν h
    refine MonoidHom.ext fun x => ?_
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.1 (hβ x)
    rw [map_zpow, map_zpow, h]

  have hdiv : ∀ ζ : rootsOfUnity (q + 1) K, orderOf (ζ : Kˣ) ∣ orderOf β := fun ζ =>
    (orderOf_dvd_of_pow_eq_one ((mem_rootsOfUnity _ _).1 ζ.2)).trans hdvd
  let Φ : rootsOfUnity (q + 1) K → ((GaloisField q 2)ˣ →* Kˣ) := fun ζ =>
    monoidHomOfForallMemZpowers hβ (hdiv ζ)
  have hΦ : ∀ ζ, Φ ζ β = (ζ : Kˣ) := fun ζ => monoidHomOfForallMemZpowers_apply_gen hβ (hdiv ζ)
  have hΦinj : Function.Injective Φ := fun ζ ζ' h => Subtype.ext (by rw [← hΦ ζ, ← hΦ ζ', h])
  refine ⟨univ.image Φ, fun μ => ?_, ?_⟩
  · rw [← CuspidalType.pow_add_one_eq_one_iff_forall_theta_scalarUnit_eq_one μ, mem_image]
    constructor
    · rintro ⟨ζ, -, rfl⟩
      refine hgen _ _ ?_
      rw [MonoidHom.pow_apply, hΦ, MonoidHom.one_apply]
      exact (mem_rootsOfUnity _ _).1 ζ.2
    · intro h
      have hζ : μ β ∈ rootsOfUnity (q + 1) K := by
        rw [mem_rootsOfUnity]
        have := DFunLike.congr_fun h β
        rwa [MonoidHom.pow_apply, MonoidHom.one_apply] at this
      exact ⟨⟨μ β, hζ⟩, mem_univ _, hgen _ _ (hΦ _)⟩
  · rw [card_image_of_injective _ hΦinj, card_univ, ← Nat.card_eq_fintype_card,
      HasEnoughRootsOfUnity.natCard_rootsOfUnity]

end S_CuspidalType_exists_finset_monoidHom_mem_iff_forall_apply_eq_one_and_card_eq
end P2MW

-- merged from Theorems/Thm_CuspidalType_exists_finset_monoidHom_mem_iff_forall_apply_eq_one_and_card_eq.lean
section
set_option autoImplicit false

open Polynomial CuspidalType

theorem CuspidalType.exists_finset_monoidHom_mem_iff_forall_apply_eq_one_and_card_eq (q : ℕ) [Fact q.Prime] (K : Type*) [Field K] [IsAlgClosed K] [CharZero K] :
    ∃ S₀ : Finset ((GaloisField q 2)ˣ →* Kˣ),
      (∀ μ : (GaloisField q 2)ˣ →* Kˣ,
        μ ∈ S₀ ↔ ∀ c : (ZMod q)ˣ, μ (Units.map (algebraMap (ZMod q) (GaloisField q 2)).toMonoidHom c) = 1) ∧
      S₀.card = q + 1 := by p2m_exact_reverting @_root_.P2MW.S_CuspidalType_exists_finset_monoidHom_mem_iff_forall_apply_eq_one_and_card_eq.solution

end
