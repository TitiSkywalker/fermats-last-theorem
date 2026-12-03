import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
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
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IntermediateField_exists_algEquiv_adjoin_rootsOfUnity_apply_eq_pow

set_option autoImplicit false
set_option maxHeartbeats 1600000
open IntermediateField
open Polynomial

theorem solution {F E : Type} [Field F] [Field E] [Algebra F E] (m : ℕ) (hm : 0 < m) (ζ₀ : E) (hζ₀ : IsPrimitiveRoot ζ₀ m)
    (a : ℕ) (ha : a.Coprime m) (hroot : Polynomial.aeval (ζ₀ ^ a) (minpoly F ζ₀) = 0) :
    ∃ φ : (IntermediateField.adjoin F {ζ : E | ζ ^ m = 1}) ≃ₐ[F] (IntermediateField.adjoin F {ζ : E | ζ ^ m = 1}),
      ∀ ζ : IntermediateField.adjoin F {ζ : E | ζ ^ m = 1}, (ζ : E) ^ m = 1 → (φ ζ : E) = (ζ : E) ^ a := by
  classical
  haveI : NeZero m := ⟨hm.ne'⟩
  have hint : IsIntegral F ζ₀ := IsIntegral.of_pow hm (by rw [hζ₀.pow_eq_one]; exact isIntegral_one)
  have hζa : IsPrimitiveRoot (ζ₀ ^ a) m := hζ₀.pow_of_coprime a ha
  have hinta : IsIntegral F (ζ₀ ^ a) := hint.pow a
  set L := IntermediateField.adjoin F {ζ : E | ζ ^ m = 1} with hLdef

  have hgen : ∀ (η : E), IsPrimitiveRoot η m → L = F⟮η⟯ := by
    intro η hη
    apply le_antisymm
    · rw [hLdef, IntermediateField.adjoin_le_iff]
      intro ζ hζ
      obtain ⟨i, -, rfl⟩ := hη.eq_pow_of_pow_eq_one hζ
      exact pow_mem (IntermediateField.mem_adjoin_simple_self F η) i
    · rw [IntermediateField.adjoin_simple_le_iff, hLdef]
      exact IntermediateField.subset_adjoin F _ hη.pow_eq_one
  have h1 : L = F⟮ζ₀⟯ := hgen ζ₀ hζ₀
  have h2 : L = F⟮ζ₀ ^ a⟯ := hgen _ hζa

  have hmin : minpoly F ζ₀ = minpoly F (ζ₀ ^ a) :=
    minpoly.eq_of_irreducible_of_monic (minpoly.irreducible hint) hroot (minpoly.monic hint)
  let pb₁ := IntermediateField.adjoin.powerBasis hint
  let pb₂ := IntermediateField.adjoin.powerBasis hinta
  have hpb : minpoly F pb₁.gen = minpoly F pb₂.gen := by
    rw [IntermediateField.adjoin.powerBasis_gen, IntermediateField.adjoin.powerBasis_gen,
      IntermediateField.minpoly_gen, IntermediateField.minpoly_gen, hmin]
  let e₁ : F⟮ζ₀⟯ ≃ₐ[F] F⟮ζ₀ ^ a⟯ := pb₁.equivOfMinpoly pb₂ hpb
  have he₁ : e₁ (IntermediateField.AdjoinSimple.gen F ζ₀) = IntermediateField.AdjoinSimple.gen F (ζ₀ ^ a) := by
    have := pb₁.equivOfMinpoly_gen pb₂ hpb
    rwa [IntermediateField.adjoin.powerBasis_gen, IntermediateField.adjoin.powerBasis_gen] at this
  let φ : L ≃ₐ[F] L :=
    (IntermediateField.equivOfEq h1).trans (e₁.trans (IntermediateField.equivOfEq h2.symm))
  refine ⟨φ, fun ζ hζ => ?_⟩
  obtain ⟨i, -, hi⟩ := hζ₀.eq_pow_of_pow_eq_one hζ

  have hx : IntermediateField.equivOfEq h1 ζ = (IntermediateField.AdjoinSimple.gen F ζ₀) ^ i :=
    Subtype.ext (by
      rw [IntermediateField.equivOfEq_apply]
      change (ζ : E) = ((IntermediateField.AdjoinSimple.gen F ζ₀ ^ i : F⟮ζ₀⟯) : E)
      rw [SubmonoidClass.coe_pow, IntermediateField.AdjoinSimple.coe_gen, hi])
  change (((IntermediateField.equivOfEq h2.symm) (e₁ ((IntermediateField.equivOfEq h1) ζ)) : L) : E) = _
  rw [IntermediateField.equivOfEq_apply, hx, map_pow, he₁]
  change (((IntermediateField.AdjoinSimple.gen F (ζ₀ ^ a)) ^ i : F⟮ζ₀ ^ a⟯) : E) = _
  rw [SubmonoidClass.coe_pow, IntermediateField.AdjoinSimple.coe_gen, ← hi, ← pow_mul, ← pow_mul, mul_comm]

end S_IntermediateField_exists_algEquiv_adjoin_rootsOfUnity_apply_eq_pow
end P2MW

-- merged from Theorems/Thm_IntermediateField_exists_algEquiv_adjoin_rootsOfUnity_apply_eq_pow.lean
section
set_option autoImplicit false
open IntermediateField
theorem IntermediateField.exists_algEquiv_adjoin_rootsOfUnity_apply_eq_pow {F E : Type} [Field F] [Field E] [Algebra F E] (m : ℕ) (hm : 0 < m) (ζ₀ : E) (hζ₀ : IsPrimitiveRoot ζ₀ m)
    (a : ℕ) (ha : a.Coprime m) (hroot : Polynomial.aeval (ζ₀ ^ a) (minpoly F ζ₀) = 0) :
    ∃ φ : (IntermediateField.adjoin F {ζ : E | ζ ^ m = 1}) ≃ₐ[F] (IntermediateField.adjoin F {ζ : E | ζ ^ m = 1}),
      ∀ ζ : IntermediateField.adjoin F {ζ : E | ζ ^ m = 1}, (ζ : E) ^ m = 1 → (φ ζ : E) = (ζ : E) ^ a := by p2m_exact_reverting @_root_.P2MW.S_IntermediateField_exists_algEquiv_adjoin_rootsOfUnity_apply_eq_pow.solution

end
