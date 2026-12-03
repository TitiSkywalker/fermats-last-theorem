import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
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
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Subgroup_card_orbitRelQuotient_mul_card_eq_index

set_option autoImplicit false

open Subgroup MulAction

namespace GroupTheory

namespace FreeDoubleCoset

variable {M : Type*} [Group M]

def ConjTrivial (K H : Subgroup M) : Prop :=
  ∀ g x : M, x ∈ K → g⁻¹ * x * g ∈ H → x = 1

theorem stabilizer_eq_bot_of_conjTrivial (K H : Subgroup M) (hKH : ConjTrivial K H) (q : M ⧸ H) :
    MulAction.stabilizer K q = ⊥ := by
  rw [eq_bot_iff]
  intro a ha
  induction q using QuotientGroup.induction_on with
  | H g =>
    have hmem : (a : M) • (g : M ⧸ H) = (g : M ⧸ H) := ha
    rw [MulAction.Quotient.smul_coe, QuotientGroup.eq, smul_eq_mul, mul_inv_rev] at hmem
    have hinv : (a : M)⁻¹ = 1 := hKH g ((a : M)⁻¹) (inv_mem a.2) hmem
    have : (a : M) = 1 := by rw [← inv_inv (a : M), hinv, inv_one]
    exact Subgroup.mem_bot.mpr (Subtype.ext this)

section DoubleCoset

variable (H K : Subgroup M)

theorem mk''_mk_inv_eq {g g' : M} (η : M) (hη : η ∈ H) (hk : g'⁻¹ * η⁻¹ * g ∈ K) :
    (Quotient.mk'' ((g⁻¹ : M) : M ⧸ H) : orbitRel.Quotient K (M ⧸ H)) =
      Quotient.mk'' ((g'⁻¹ : M) : M ⧸ H) := by
  refine Quotient.sound' (mem_orbit_iff.mpr ⟨(⟨g'⁻¹ * η⁻¹ * g, hk⟩ : K)⁻¹, ?_⟩)
  show (((⟨g'⁻¹ * η⁻¹ * g, hk⟩ : K)⁻¹ : K) : M) • ((g'⁻¹ : M) : M ⧸ H) = ((g⁻¹ : M) : M ⧸ H)
  rw [MulAction.Quotient.smul_coe, smul_eq_mul, QuotientGroup.eq]
  show ((((g'⁻¹ * η⁻¹ * g)⁻¹ : M) : M) * g'⁻¹)⁻¹ * g⁻¹ ∈ H
  have key : (((g'⁻¹ * η⁻¹ * g)⁻¹ : M) * g'⁻¹)⁻¹ * g⁻¹ = η⁻¹ := by group
  rw [key]
  exact H.inv_mem hη

def toOrbitAux (x : M ⧸ K) : orbitRel.Quotient K (M ⧸ H) :=
  Quotient.liftOn' x (fun g => Quotient.mk'' ((g⁻¹ : M) : M ⧸ H)) fun g g' hgg' => by
    have hk : g'⁻¹ * (1 : M)⁻¹ * g ∈ K := by
      simpa using K.inv_mem (QuotientGroup.leftRel_apply.mp hgg')
    exact mk''_mk_inv_eq H K 1 H.one_mem hk

@[scoped simp]
theorem toOrbitAux_mk (g : M) :
    toOrbitAux H K ((g : M) : M ⧸ K) = Quotient.mk'' ((g⁻¹ : M) : M ⧸ H) :=
  rfl

theorem toOrbitAux_eq_of_mem_orbit {x y : M ⧸ K} (hxy : x ∈ orbit H y) :
    toOrbitAux H K x = toOrbitAux H K y := by
  obtain ⟨η, hη⟩ := hxy
  induction y using QuotientGroup.induction_on with
  | H g' =>
  rw [← hη]
  show toOrbitAux H K (((η : M) * g' : M) : M ⧸ K) = toOrbitAux H K ((g' : M) : M ⧸ K)
  rw [toOrbitAux_mk, toOrbitAux_mk]
  refine mk''_mk_inv_eq H K (η : M) η.2 ?_
  have : g'⁻¹ * (η : M)⁻¹ * ((η : M) * g') = 1 := by group
  rw [this]
  exact K.one_mem

def orbitQuotientEquiv :
    orbitRel.Quotient H (M ⧸ K) ≃ orbitRel.Quotient K (M ⧸ H) where
  toFun q := Quotient.liftOn' q (toOrbitAux H K) fun _ _ h => toOrbitAux_eq_of_mem_orbit H K h
  invFun q := Quotient.liftOn' q (toOrbitAux K H) fun _ _ h => toOrbitAux_eq_of_mem_orbit K H h
  left_inv q := by
    induction q using Quotient.inductionOn' with
    | h x =>
      induction x using QuotientGroup.induction_on with
      | H g =>
        show Quotient.mk'' ((g⁻¹⁻¹ : M) : M ⧸ K) = Quotient.mk'' ((g : M) : M ⧸ K)
        rw [inv_inv]
  right_inv q := by
    induction q using Quotient.inductionOn' with
    | h x =>
      induction x using QuotientGroup.induction_on with
      | H g =>
        show Quotient.mk'' ((g⁻¹⁻¹ : M) : M ⧸ H) = Quotient.mk'' ((g : M) : M ⧸ H)
        rw [inv_inv]

theorem card_orbitRel_quotient_eq :
    Nat.card (orbitRel.Quotient H (M ⧸ K)) = Nat.card (orbitRel.Quotient K (M ⧸ H)) :=
  Nat.card_congr (orbitQuotientEquiv H K)

noncomputable def quotientEquivOrbitsProd (hKH : ConjTrivial K H) :
    (M ⧸ H) ≃ orbitRel.Quotient K (M ⧸ H) × K := by
  classical
  refine (MulAction.selfEquivSigmaOrbitsQuotientStabilizer K (M ⧸ H)).trans ?_
  refine (Equiv.sigmaCongrRight fun ω => ?_).trans (Equiv.sigmaEquivProd _ _)
  exact (Subgroup.quotientEquivOfEq
    (stabilizer_eq_bot_of_conjTrivial K H hKH ω.out)).trans
    QuotientGroup.quotientBot.toEquiv

theorem card_orbitRelQuotient_mul_card (hKH : ConjTrivial K H) :
    Nat.card (orbitRel.Quotient K (M ⧸ H)) * Nat.card K = H.index := by
  rw [Subgroup.index_eq_card, Nat.card_congr (quotientEquivOrbitsProd H K hKH), Nat.card_prod]

theorem card_orbitRelQuotient_mul_card' (hKH : ConjTrivial K H) :
    Nat.card (orbitRel.Quotient H (M ⧸ K)) * Nat.card K = H.index := by
  rw [card_orbitRel_quotient_eq]
  exact card_orbitRelQuotient_mul_card H K hKH

end DoubleCoset

end FreeDoubleCoset
p2m_reactivate "P2MW.S_Subgroup_card_orbitRelQuotient_mul_card_eq_index.GroupTheory.FreeDoubleCoset"

end GroupTheory
p2m_reactivate "P2MW.S_Subgroup_card_orbitRelQuotient_mul_card_eq_index.GroupTheory.FreeDoubleCoset P2MW.S_Subgroup_card_orbitRelQuotient_mul_card_eq_index.GroupTheory"

theorem solution {M : Type*} [Group M] (H K : Subgroup M)
    (hKH : ∀ g x : M, x ∈ K → g⁻¹ * x * g ∈ H → x = 1) :
    Nat.card (MulAction.orbitRel.Quotient H (M ⧸ K)) * Nat.card K = H.index :=
  GroupTheory.FreeDoubleCoset.card_orbitRelQuotient_mul_card' H K hKH

end S_Subgroup_card_orbitRelQuotient_mul_card_eq_index
end P2MW

-- merged from Theorems/Thm_Subgroup_card_orbitRelQuotient_mul_card_eq_index.lean
section
set_option autoImplicit false
theorem Subgroup.card_orbitRelQuotient_mul_card_eq_index {M : Type*} [Group M] (H K : Subgroup M)
    (hKH : ∀ g x : M, x ∈ K → g⁻¹ * x * g ∈ H → x = 1) :
    Nat.card (MulAction.orbitRel.Quotient H (M ⧸ K)) * Nat.card K = H.index := by p2m_exact_reverting @_root_.P2MW.S_Subgroup_card_orbitRelQuotient_mul_card_eq_index.solution

end
