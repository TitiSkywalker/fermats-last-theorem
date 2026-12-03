import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Cyclotomic.CyclotomicCharacter
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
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
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.AdicCompletion.RingHom
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.EnoughRootsOfUnity
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.Tactic.ModCases
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_EllipticCurve_TateModule
import Theorems.Thm_TateModule_nonempty_basis_of_card_torsionBy
namespace P2MW.S_TateModule_nonempty_basis_pi_units_and_eq_cyclotomicCharacter_smul_of_forall_apply_eq

set_option autoImplicit false

namespace HTTORIC

open Submodule

variable (p : ℕ) [Fact p.Prime] (L : Type) [Field L] [∀ i : ℕ, HasEnoughRootsOfUnity L (p ^ i)]

theorem natCard_torsionBy_units (n : ℕ) :
    Nat.card (torsionBy ℤ (Additive Lˣ) ((p ^ n : ℕ) : ℤ)) = p ^ n := by
  haveI : NeZero (p ^ n) := ⟨pow_ne_zero _ (Fact.out : p.Prime).ne_zero⟩
  have e : torsionBy ℤ (Additive Lˣ) ((p ^ n : ℕ) : ℤ) ≃ rootsOfUnity (p ^ n) L :=
    ⟨fun u => ⟨Additive.toMul u.1, by
        have hu := u.2
        rw [mem_torsionBy_iff, natCast_zsmul] at hu
        rw [mem_rootsOfUnity]
        exact congrArg Additive.toMul hu⟩,
     fun ζ => ⟨Additive.ofMul ζ.1, by
        have hζ := ζ.2
        rw [mem_rootsOfUnity] at hζ
        rw [mem_torsionBy_iff, natCast_zsmul]
        exact congrArg Additive.ofMul hζ⟩,
     fun u => rfl, fun ζ => rfl⟩
  rw [Nat.card_congr e, HasEnoughRootsOfUnity.natCard_rootsOfUnity L (p ^ n)]

variable (ι : Type) [Finite ι]

def torsionByPiEquiv (n : ℕ) :
    torsionBy ℤ (ι → Additive Lˣ) ((p ^ n : ℕ) : ℤ) ≃ (ι → torsionBy ℤ (Additive Lˣ) ((p ^ n : ℕ) : ℤ)) where
  toFun f := fun i => ⟨f.1 i, by
    have hf := f.2
    rw [mem_torsionBy_iff] at hf ⊢
    exact congrFun hf i⟩
  invFun g := ⟨fun i => (g i).1, by
    rw [mem_torsionBy_iff]
    funext i
    exact (mem_torsionBy_iff _ _).1 (g i).2⟩
  left_inv f := rfl
  right_inv g := rfl

theorem natCard_torsionBy_pi_units (n : ℕ) :
    Nat.card (torsionBy ℤ (ι → Additive Lˣ) ((p ^ n : ℕ) : ℤ)) = (p ^ n) ^ Nat.card ι := by
  rw [Nat.card_congr (torsionByPiEquiv p L ι n), Nat.card_fun, natCard_torsionBy_units]

theorem nonempty_basis :
    Nonempty (Module.Basis ι ℤ_[p] (TateModule p (ι → Additive Lˣ))) := by
  obtain ⟨b⟩ := TateModule.nonempty_basis_of_card_torsionBy p (Nat.card ι)
    (natCard_torsionBy_pi_units p L ι)
  exact ⟨b.reindex (Finite.equivFin ι).symm⟩

variable {p L ι}

private def _root_.HTTORIC.val (t : TateModule p (ι → Additive Lˣ)) (v : ℕ) (i : ι) : L :=
  ((Additive.toMul ((t : ℕ → ι → Additive Lˣ) v i) : Lˣ) : L)

p2m_export "HTTORIC" "val"
omit [Fact p.Prime] [∀ i : ℕ, HasEnoughRootsOfUnity L (p ^ i)] [Finite ι] in
theorem val_pow (t : TateModule p (ι → Additive Lˣ)) (v : ℕ) (i : ι) : val t v i ^ (p ^ v) = 1 := by
  have h := TateModule.torsion t v
  rw [natCast_zsmul] at h
  have hi : (p ^ v) • ((t : ℕ → ι → Additive Lˣ) v i) = 0 := by
    have := congrFun h i
    exact this
  have h' : (Additive.toMul ((t : ℕ → ι → Additive Lˣ) v i)) ^ (p ^ v) = 1 := congrArg Additive.toMul hi
  rw [val, ← Units.val_pow_eq_pow_val, h', Units.val_one]

omit [∀ i : ℕ, HasEnoughRootsOfUnity L (p ^ i)] [Finite ι] in
theorem val_smul (a : ℤ_[p]) (t : TateModule p (ι → Additive Lˣ)) (v : ℕ) (i : ι) :
    val (a • t) v i = val t v i ^ (a.appr v) := by
  rw [val, TateModule.smul_apply, Pi.smul_apply, toMul_zsmul, Units.val_zpow_eq_zpow_val, zpow_natCast]
  rfl

omit [Fact p.Prime] [∀ i : ℕ, HasEnoughRootsOfUnity L (p ^ i)] [Finite ι] in
theorem ext_val {s t : TateModule p (ι → Additive Lˣ)} (h : ∀ v i, val s v i = val t v i) : s = t := by
  refine Subtype.ext (funext fun v => funext fun i => ?_)
  exact congrArg Additive.ofMul (Units.ext (h v i))

omit [Finite ι] in

theorem eq_smul_of_val_eq (σ : L ≃+* L) (s t : TateModule p (ι → Additive Lˣ))
    (hst : ∀ v i, val s v i = σ (val t v i)) :
    s = ((cyclotomicCharacter L p σ : ℤ_[p]ˣ) : ℤ_[p]) • t := by
  refine ext_val fun v i => ?_
  rw [hst, val_smul]
  have hspec := cyclotomicCharacter.spec p (n := v) σ (val t v i) (val_pow t v i)
  have hval : (((cyclotomicCharacter L p σ).val.toZModPow v).val) =
      ((cyclotomicCharacter L p σ : ℤ_[p]ˣ) : ℤ_[p]).appr v := by
    rw [TateModule.toZModPow_eq_appr, ZMod.val_natCast, Nat.mod_eq_of_lt (PadicInt.appr_lt _ _)]
  rw [hval] at hspec
  exact hspec

end HTTORIC

theorem solution
    (p : ℕ) [Fact p.Prime] (L : Type) [Field L] [∀ i : ℕ, HasEnoughRootsOfUnity L (p ^ i)]
    (ι : Type) [Finite ι] :
    Nonempty (Module.Basis ι ℤ_[p] (TateModule p (ι → Additive Lˣ))) ∧
    ∀ (σ : L ≃+* L) (s t : TateModule p (ι → Additive Lˣ)),
      (∀ (v : ℕ) (i : ι), ((Additive.toMul ((s : ℕ → ι → Additive Lˣ) v i) : Lˣ) : L) =
          σ (((Additive.toMul ((t : ℕ → ι → Additive Lˣ) v i) : Lˣ) : L))) →
      s = ((cyclotomicCharacter L p σ : ℤ_[p]ˣ) : ℤ_[p]) • t :=
  ⟨HTTORIC.nonempty_basis p L ι, fun σ s t hst => HTTORIC.eq_smul_of_val_eq σ s t hst⟩
