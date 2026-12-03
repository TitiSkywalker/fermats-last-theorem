import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Mon
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_Gamma0HeckeOperatorHom
import Definitions.Def_IharaIota
import P2M.Sol.S_Int_exists_modEq_and_modEq_and_isCoprime
namespace P2MW.S_HeckeEis_exists_iota0_inv_mul_mem_heckeUpper

set_option autoImplicit false

open scoped MatrixGroups

noncomputable section

set_option autoImplicit false

namespace HeckeEis
p2m_export "HeckeEis" "heckeUpper mem_heckeUpper"
p2m_open "HeckeEis"
namespace Sh4
open CongruenceSubgroup Matrix
open scoped MatrixGroups

theorem iota0_inv_mul_apply (N q : ℕ) (h : Gamma0 (N * q)) (γ : Gamma0 N) :
    (((Ihara.ι₀ N q h)⁻¹ * γ : Gamma0 N) : SL(2, ℤ)) 0 1 =
      ((h : SL(2, ℤ)) 1 1) * ((γ : SL(2, ℤ)) 0 1) -
        ((h : SL(2, ℤ)) 0 1) * ((γ : SL(2, ℤ)) 1 1) := by
  have h1 : (((Ihara.ι₀ N q h)⁻¹ * γ : Gamma0 N) : SL(2, ℤ)) =
      ((h : SL(2, ℤ)))⁻¹ * (γ : SL(2, ℤ)) := by
    push_cast [Ihara.coe_iota0]
    rfl
  rw [h1]
  simp only [Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_inv,
    Matrix.adjugate_fin_two, Matrix.mul_apply, Fin.sum_univ_two, Matrix.of_apply,
    Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.empty_val', Matrix.cons_val_fin_one]
  ring

def gamma0Of (M : ℕ) (a b k d : ℤ) (hdet : a * d + k * ((M : ℤ) * b) = 1) : Gamma0 M :=
  ⟨⟨!![a, b; -(k * (M : ℤ)), d], by rw [Matrix.det_fin_two_of]; linear_combination hdet⟩, by
    rw [Gamma0_mem]
    show ((-(k * (M : ℤ)) : ℤ) : ZMod M) = 0
    rw [ZMod.intCast_zmod_eq_zero_iff_dvd]
    exact ⟨-k, by ring⟩⟩

@[scoped simp] theorem gamma0Of_apply_zero_one (M : ℕ) (a b k d : ℤ) (hdet : a * d + k * ((M : ℤ) * b) = 1) :
    ((gamma0Of M a b k d hdet : Gamma0 M) : SL(2, ℤ)) 0 1 = b := rfl

@[scoped simp] theorem gamma0Of_apply_one_one (M : ℕ) (a b k d : ℤ) (hdet : a * d + k * ((M : ℤ) * b) = 1) :
    ((gamma0Of M a b k d hdet : Gamma0 M) : SL(2, ℤ)) 1 1 = d := rfl

theorem exists_iota0_inv_mul_mem_heckeUpper (N p ℓ : ℕ) (hℓ : Nat.Coprime ℓ (N * p)) (γ : Gamma0 N) :
    ∃ h : Gamma0 (N * p), (Ihara.ι₀ N p h)⁻¹ * γ ∈ heckeUpper N ℓ := by

  set g00 : ℤ := (γ : SL(2, ℤ)) 0 0
  set g01 : ℤ := (γ : SL(2, ℤ)) 0 1
  set g10 : ℤ := (γ : SL(2, ℤ)) 1 0
  set g11 : ℤ := (γ : SL(2, ℤ)) 1 1
  have hdet : g00 * g11 - g01 * g10 = 1 := by
    rw [← Matrix.det_fin_two]; exact (γ : SL(2, ℤ)).2

  have hcop : IsCoprime (ℓ : ℤ) ((N * p : ℕ) : ℤ) := Nat.isCoprime_iff_coprime.mpr hℓ
  obtain ⟨u, v, huv⟩ := hcop
  set M : ℤ := ((N * p : ℕ) : ℤ) with hM

  set d0 : ℤ := g11 * (v * M) + u * (ℓ : ℤ) with hd0

  have h3 : ∃ x y z : ℤ, x * g01 + y * d0 + z * ((ℓ : ℤ) * M) = 1 := by
    refine ⟨-g10 * (v * M), g00 * (v * M) + u * (ℓ : ℤ), u * v * (g00 - 1) * (g11 - 1), ?_⟩
    linear_combination (v * M) * hdet + (M * g00 * g11 * v + (ℓ : ℤ) * u + 1) * huv
  obtain ⟨b, d, hb, hd, hbd⟩ := Int.exists_modEq_and_modEq_and_isCoprime h3

  have hdM : IsCoprime d M := by
    have hd1 : d ≡ 1 [ZMOD M] := by
      have h1 : d0 ≡ 1 [ZMOD M] := by
        have : d0 - 1 = M * (g11 * v - v) := by
          rw [hd0]; linear_combination huv
        exact (Int.modEq_iff_dvd.mpr ⟨-(g11 * v - v), by linear_combination (-1 : ℤ) * this⟩)
      exact (hd.of_mul_left _).trans h1
    obtain ⟨k, hk⟩ := Int.modEq_iff_dvd.mp hd1.symm

    exact ⟨1, -k, by linear_combination hk⟩
  have hcop2 : IsCoprime d (M * b) := hdM.mul_right hbd.symm
  obtain ⟨a', k, hak⟩ := hcop2
  refine ⟨gamma0Of (N * p) a' b k d (by rw [← hM]; linear_combination hak), ?_⟩
  rw [mem_heckeUpper, iota0_inv_mul_apply, gamma0Of_apply_one_one, gamma0Of_apply_zero_one]

  have hdℓ : d ≡ g11 [ZMOD (ℓ : ℤ)] := by
    have h1 : d0 ≡ g11 [ZMOD (ℓ : ℤ)] := by
      have : d0 - g11 = (ℓ : ℤ) * (u - g11 * u) := by
        rw [hd0]; linear_combination g11 * huv
      exact Int.modEq_iff_dvd.mpr ⟨-(u - g11 * u), by linear_combination (-1 : ℤ) * this⟩
    exact (hd.of_mul_right _).trans h1
  have hbℓ : b ≡ g01 [ZMOD (ℓ : ℤ)] := hb.of_mul_right _
  have : d * g01 - b * g11 ≡ g11 * g01 - g01 * g11 [ZMOD (ℓ : ℤ)] :=
    (hdℓ.mul_right _).sub (hbℓ.mul_right _)
  rw [show g11 * g01 - g01 * g11 = 0 by ring] at this
  exact (Int.modEq_zero_iff_dvd.mp this)

end Sh4
p2m_reactivate "P2MW.S_HeckeEis_exists_iota0_inv_mul_mem_heckeUpper.HeckeEis.Sh4"
end HeckeEis
p2m_reactivate "P2MW.S_HeckeEis_exists_iota0_inv_mul_mem_heckeUpper.HeckeEis.Sh4 P2MW.S_HeckeEis_exists_iota0_inv_mul_mem_heckeUpper.HeckeEis"

end
p2m_reactivate "P2MW.S_HeckeEis_exists_iota0_inv_mul_mem_heckeUpper.HeckeEis.Sh4 P2MW.S_HeckeEis_exists_iota0_inv_mul_mem_heckeUpper.HeckeEis"

theorem solution (N p ℓ : ℕ) (hℓ : Nat.Coprime ℓ (N * p))
    (γ : CongruenceSubgroup.Gamma0 N) :
    ∃ h : CongruenceSubgroup.Gamma0 (N * p), (Ihara.ι₀ N p h)⁻¹ * γ ∈ HeckeEis.heckeUpper N ℓ :=
  HeckeEis.Sh4.exists_iota0_inv_mul_mem_heckeUpper N p ℓ hℓ γ
