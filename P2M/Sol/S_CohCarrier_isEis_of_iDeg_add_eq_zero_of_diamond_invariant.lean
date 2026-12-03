import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Transfer
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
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
import Definitions.Def_CohCarrier_Tower
import Theorems.Thm_CohCarrier_injective_iDeg_one_and_range_eq_of_isUnit_index
import Theorems.Thm_CohCarrier_iDeg_comp
import Theorems.Thm_CohCarrier_iDeg_heckeT_comm_of_coprime
namespace P2MW.S_CohCarrier_isEis_of_iDeg_add_eq_zero_of_diamond_invariant
attribute [-instance] CohCarrier.HeckeData.V_isScalarTower CohCarrier.HeckeData.opSubalgebra_isMulCommutative CohCarrier.HeckeData.mTheta_isPrime
attribute [-simp] CohCarrier.Gen.dia.sizeOf_spec CohCarrier.Gen.U.injEq CohCarrier.Gen.T.sizeOf_spec CohCarrier.Gen.U.sizeOf_spec CohCarrier.Gen.T.injEq CohCarrier.Gen.dia.injEq CohCarrier.HeckeData.mk.sizeOf_spec CohCarrier.HeckeData.opAlgHom_X CohCarrier.HeckeData.toMLₒ_apply CohCarrier.HeckeData.mk.injEq

set_option autoImplicit false

p2m_open "CohCarrier P2MW.S_CohCarrier_isEis_of_iDeg_add_eq_zero_of_diamond_invariant.CohCarrier CongruenceSubgroup"
open scoped MatrixGroups

namespace CohCarrier p2m_export "CohCarrier" "IsEis H1 diamondRaw LevelLE iDeg' injective_iDeg_one_and_range_eq_of_isUnit_index iDeg_comp iDeg_heckeT_comm_of_coprime" end CohCarrier
p2m_open_scoped "CohCarrier" in

theorem CohCarrier.iDeg'_congr_d {M M' : ℕ} {H : Subgroup (ZMod M)ˣ} {H' : Subgroup (ZMod M')ˣ} {A : Type} [AddCommGroup A]
    [NeZero M'] {d₁ d₂ : ℕ} [NeZero d₁] [NeZero d₂] (hd : d₁ = d₂) (h₁ : LevelLE M M' H H' d₁) (h₂ : LevelLE M M' H H' d₂)
    (φ : H1 M H A) : iDeg' M M' H H' d₁ A h₁ φ = iDeg' M M' H H' d₂ A h₂ φ := by
  subst hd; rfl

theorem solution
    (R : Type) [CommRing R] (A : Type) [AddCommGroup A] [Module R A] (ℓ₀ : ℕ) [NeZero ℓ₀]
    (N q : ℕ) [NeZero N] [NeZero q] (H : Subgroup (ZMod N)ˣ) (H' : Subgroup (ZMod (N * q))ˣ)
    (h₁ : LevelLE N (N * q) H H' 1) (hq : LevelLE N (N * q) H H' q)
    (h₁top : LevelLE N (N * q) (⊤ : Subgroup (ZMod N)ˣ) (⊤ : Subgroup (ZMod (N * q))ˣ) 1)
    (hqtop : LevelLE N (N * q) (⊤ : Subgroup (ZMod N)ˣ) (⊤ : Subgroup (ZMod (N * q))ˣ) q)
    (hℓ : ℓ₀.Prime) (hℓNq : ¬ ℓ₀ ∣ N * q)
    (hunit : IsUnit ((H.index : ℕ) : R)) (hunit' : IsUnit ((H'.index : ℕ) : R))
    (hihara_top : ∀ g₀ h₀ : H1 N ⊤ A,
      iDeg' N (N * q) ⊤ ⊤ 1 A h₁top g₀ + iDeg' N (N * q) ⊤ ⊤ q A hqtop h₀ = 0 →
        IsEis R A N ⊤ ℓ₀ g₀ ∧ IsEis R A N ⊤ ℓ₀ h₀)
    (g h : H1 N H A)
    (hg : ∀ σ : Gamma0 N, diamondRaw N H A σ g = g) (hh : ∀ σ : Gamma0 N, diamondRaw N H A σ h = h)
    (hgh : iDeg' N (N * q) H H' 1 A h₁ g + iDeg' N (N * q) H H' q A hq h = 0) :
    IsEis R A N H ℓ₀ g ∧ IsEis R A N H ℓ₀ h := by

  have hN0 : 0 < N := Nat.pos_of_ne_zero (NeZero.ne N)
  have hNq0 : 0 < N * q := Nat.pos_of_ne_zero (NeZero.ne (N * q))
  have hres : LevelLE N N (⊤ : Subgroup (ZMod N)ˣ) H 1 := ⟨dvd_refl N, by rw [Nat.div_self hN0], fun u _ => Subgroup.mem_top _⟩
  have hres' : LevelLE (N * q) (N * q) (⊤ : Subgroup (ZMod (N * q))ˣ) H' 1 :=
    ⟨dvd_refl _, by rw [Nat.div_self hNq0], fun u _ => Subgroup.mem_top _⟩

  have hm1 : LevelLE N (N * q) (⊤ : Subgroup (ZMod N)ˣ) H' (1 * 1) :=
    ⟨dvd_mul_right N q, by rw [mul_one]; exact one_dvd _, fun u _ => Subgroup.mem_top _⟩
  have hmq : LevelLE N (N * q) (⊤ : Subgroup (ZMod N)ˣ) H' (1 * q) :=
    ⟨dvd_mul_right N q, by rw [one_mul, Nat.mul_div_cancel_left q hN0], fun u _ => Subgroup.mem_top _⟩
  have hmq' : LevelLE N (N * q) (⊤ : Subgroup (ZMod N)ˣ) H' (q * 1) :=
    ⟨dvd_mul_right N q, by rw [mul_one, Nat.mul_div_cancel_left q hN0], fun u _ => Subgroup.mem_top _⟩

  obtain ⟨-, hinj, hrange, -⟩ := CohCarrier.injective_iDeg_one_and_range_eq_of_isUnit_index N H R A hres hunit
  obtain ⟨-, hinj', -, -⟩ := CohCarrier.injective_iDeg_one_and_range_eq_of_isUnit_index (N * q) H' R A hres' hunit'
  have hg' : g ∈ Set.range (iDeg' N N ⊤ H 1 A hres) := by rw [hrange]; exact hg
  have hh' : h ∈ Set.range (iDeg' N N ⊤ H 1 A hres) := by rw [hrange]; exact hh
  obtain ⟨g₀, rfl⟩ := hg'
  obtain ⟨h₀, rfl⟩ := hh'

  have hker : iDeg' N (N * q) ⊤ ⊤ 1 A h₁top g₀ + iDeg' N (N * q) ⊤ ⊤ q A hqtop h₀ = 0 := by
    apply hinj'
    rw [map_add, map_zero]
    have e1 : iDeg' (N * q) (N * q) ⊤ H' 1 A hres' (iDeg' N (N * q) ⊤ ⊤ 1 A h₁top g₀) =
        iDeg' N (N * q) H H' 1 A h₁ (iDeg' N N ⊤ H 1 A hres g₀) := by
      rw [← CohCarrier.iDeg_comp h₁top hres' hm1, ← CohCarrier.iDeg_comp hres h₁ hm1]
    have eq : iDeg' (N * q) (N * q) ⊤ H' 1 A hres' (iDeg' N (N * q) ⊤ ⊤ q A hqtop h₀) =
        iDeg' N (N * q) H H' q A hq (iDeg' N N ⊤ H 1 A hres h₀) := by
      haveI : NeZero (q * 1) := ⟨by rw [mul_one]; exact NeZero.ne q⟩
      haveI : NeZero (1 * q) := ⟨by rw [one_mul]; exact NeZero.ne q⟩
      have a := CohCarrier.iDeg_comp (A := A) hqtop hres' hmq' h₀
      have b := CohCarrier.iDeg_comp (A := A) hres hq hmq h₀

      have c : iDeg' N (N * q) ⊤ H' (q * 1) A hmq' h₀ = iDeg' N (N * q) ⊤ H' (1 * q) A hmq h₀ :=
        CohCarrier.iDeg'_congr_d (by ring) hmq' hmq h₀
      rw [← a, c, b]
    rw [e1, eq, hgh]
  obtain ⟨hEg, hEh⟩ := hihara_top g₀ h₀ hker
  have hℓN : ¬ ℓ₀ ∣ N := fun hd => hℓNq (dvd_mul_of_dvd_left hd q)

  have tr : ∀ φ₀ : H1 N ⊤ A, IsEis R A N ⊤ ℓ₀ φ₀ → IsEis R A N H ℓ₀ (iDeg' N N ⊤ H 1 A hres φ₀) := by
    intro φ₀ hφ
    rw [IsEis] at hφ ⊢
    rw [← CohCarrier.iDeg_heckeT_comm_of_coprime hres (Nat.coprime_one_right ℓ₀) hℓ hℓN φ₀, hφ]
    rfl
  exact ⟨tr g₀ hEg, tr h₀ hEh⟩
