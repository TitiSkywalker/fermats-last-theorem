import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ZMod_exists_surjective_units_to_multiplicative_padic_family

set_option autoImplicit false

namespace SurjD

theorem exists_surjective_of_dvd_card (G : Type*) [CommGroup G] [Finite G] [hG : IsCyclic G]
    (n : ℕ) [NeZero n] (hn : n ∣ Nat.card G) :
    ∃ f : G →* Multiplicative (ZMod n), Function.Surjective f := by

  let e : G ≃* Multiplicative (ZMod (Nat.card G)) := (zmodCyclicMulEquiv hG).symm

  let r : Multiplicative (ZMod (Nat.card G)) →* Multiplicative (ZMod n) :=
    AddMonoidHom.toMultiplicative (ZMod.castHom hn (ZMod n)).toAddMonoidHom
  refine ⟨r.comp e.toMonoidHom, ?_⟩
  have hr : Function.Surjective r := by
    intro y
    refine ⟨Multiplicative.ofAdd (((Multiplicative.toAdd y).val : ℕ) : ZMod (Nat.card G)), ?_⟩
    show Multiplicative.ofAdd (ZMod.castHom hn (ZMod n) (((Multiplicative.toAdd y).val : ℕ) : ZMod (Nat.card G))) = y
    rw [map_natCast, ZMod.natCast_zmod_val]
    rfl
  exact hr.comp e.surjective

noncomputable def piDelta (p : ℕ) [Fact p.Prime] (q : ℕ) :
    (ZMod q)ˣ →* Multiplicative (ZMod (p ^ padicValNat p (q - 1))) :=
  if h : q.Prime ∧ (p ^ padicValNat p (q - 1) ∣ Nat.card (ZMod q)ˣ) then
    haveI : Fact q.Prime := ⟨h.1⟩
    (exists_surjective_of_dvd_card (ZMod q)ˣ (p ^ padicValNat p (q - 1)) h.2).choose
  else 1

theorem main (p : ℕ) [Fact p.Prime] :
    ∃ πΔ : (q : ℕ) → ((ZMod q)ˣ →* Multiplicative (ZMod (p ^ padicValNat p (q - 1)))),
      ∀ q : ℕ, q.Prime → q ≠ p → Function.Surjective (πΔ q) := by
  refine ⟨piDelta p, fun q hq _ => ?_⟩
  haveI : Fact q.Prime := ⟨hq⟩
  have hcard : Nat.card (ZMod q)ˣ = q - 1 := by
    rw [Nat.card_eq_fintype_card, ZMod.card_units]
  have hdvd : p ^ padicValNat p (q - 1) ∣ Nat.card (ZMod q)ˣ := by
    rw [hcard]; exact pow_padicValNat_dvd
  have h : q.Prime ∧ (p ^ padicValNat p (q - 1) ∣ Nat.card (ZMod q)ˣ) := ⟨hq, hdvd⟩
  unfold piDelta
  rw [dif_pos h]
  exact (exists_surjective_of_dvd_card (ZMod q)ˣ (p ^ padicValNat p (q - 1)) h.2).choose_spec

end SurjD

theorem solution (p : ℕ) [Fact p.Prime] :
    ∃ πΔ : (q : ℕ) → ((ZMod q)ˣ →* Multiplicative (ZMod (p ^ padicValNat p (q - 1)))),
      ∀ q : ℕ, q.Prime → q ≠ p → Function.Surjective (πΔ q) :=
  SurjD.main p

end S_ZMod_exists_surjective_units_to_multiplicative_padic_family
end P2MW

-- merged from Theorems/Thm_ZMod_exists_surjective_units_to_multiplicative_padic_family.lean
section
set_option autoImplicit false
theorem ZMod.exists_surjective_units_to_multiplicative_padic_family (p : ℕ) [Fact p.Prime] :
    ∃ πΔ : (q : ℕ) → ((ZMod q)ˣ →* Multiplicative (ZMod (p ^ padicValNat p (q - 1)))),
      ∀ q : ℕ, q.Prime → q ≠ p → Function.Surjective (πΔ q) := by p2m_exact_reverting @_root_.P2MW.S_ZMod_exists_surjective_units_to_multiplicative_padic_family.solution

end
