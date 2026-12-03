import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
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
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
import Mathlib.NumberTheory.NumberField.Ideal.KummerDedekind
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Injective
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.LocalSubring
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

namespace P2MW.S_Ideal_ramificationIdx_and_inertiaDeg_under_eq_one_of_isGaloisGroup_stabilizer

set_option autoImplicit false

open scoped Pointwise

theorem solution
    {A B C : Type*} [CommRing A] [CommRing B] [CommRing C]
    [IsDedekindDomain A] [IsDedekindDomain B] [IsDedekindDomain C]
    [Algebra A B] [Algebra A C] [Algebra C B] [IsScalarTower A C B]
    [Module.Finite A B] [Module.IsTorsionFree A B] [Module.Finite C B] [Module.IsTorsionFree C B]
    (G : Type*) [Group G] [Finite G] [MulSemiringAction G B] [IsGaloisGroup G A B]
    (p : Ideal A) (hp : p ≠ ⊥) [p.IsMaximal] (P : Ideal B) [P.IsMaximal] [P.LiesOver p]
    [Algebra.IsSeparable (A ⧸ p) (B ⧸ P)]
    [IsGaloisGroup (MulAction.stabilizer G P) C B] :
    p.ramificationIdx' (P.under C) = 1 ∧ p.inertiaDeg' (P.under C) = 1 := by
  classical
  set S : Subgroup G := MulAction.stabilizer G P with hS
  set q : Ideal C := P.under C with hq

  have hPbot : P ≠ ⊥ := Ideal.ne_bot_of_liesOver_of_ne_bot hp P
  haveI : q.IsMaximal := Ideal.IsMaximal.under C P
  haveI hPq : P.LiesOver q := ⟨rfl⟩
  haveI : q.LiesOver p := ⟨by rw [hq, Ideal.under_under]; exact Ideal.LiesOver.over⟩
  have hqbot : q ≠ ⊥ := by
    intro h
    apply hPbot
    exact Ideal.eq_bot_of_comap_eq_bot (by simpa [hq, Ideal.under_def] using h)
  have hCB : Function.Injective (algebraMap C B) := FaithfulSMul.algebraMap_injective C B
  have hAB : Function.Injective (algebraMap A B) := FaithfulSMul.algebraMap_injective A B
  have hmapq : Ideal.map (algebraMap C B) q ≠ ⊥ := by
    rwa [Ne, Ideal.map_eq_bot_iff_of_injective hCB]
  have hmapp : Ideal.map (algebraMap A B) p ≠ ⊥ := by
    rwa [Ne, Ideal.map_eq_bot_iff_of_injective hAB]
  have hmapq_le : Ideal.map (algebraMap C B) q ≤ P := Ideal.map_le_of_le_comap le_rfl

  have h1 : Nat.card S = p.ramificationIdxIn B * p.inertiaDegIn B := by
    have hG := Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn p B G
    rw [← Algebra.IsInvariant.orbit_eq_primesOver A B G p P, ← MulAction.index_stabilizer,
      ← (MulAction.stabilizer G P).index_mul_card] at hG
    exact (Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero Subgroup.index_ne_zero_of_finite) hG).symm

  have h2 := Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn q B S

  have h3 : (q.primesOver B).ncard = 1 := by
    rw [Set.ncard_eq_one]
    refine ⟨P, Set.eq_singleton_iff_unique_mem.mpr ⟨⟨inferInstance, hPq⟩, fun Q hQ => ?_⟩⟩
    haveI := Ideal.isPretransitive_of_isGaloisGroup q S (B := B)
    obtain ⟨σ, hσ⟩ := MulAction.exists_smul_eq S (⟨P, inferInstance, hPq⟩ : q.primesOver B) ⟨Q, hQ⟩
    have hσ' : (σ : G) • P = Q := by
      have := congrArg Subtype.val hσ
      exact this
    rw [← hσ']
    exact σ.2
  rw [h3, one_mul, h1, Ideal.ramificationIdxIn_eq_ramificationIdx q P S, Ideal.inertiaDegIn_eq_inertiaDeg q P S,
    Ideal.ramificationIdxIn_eq_ramificationIdx p P G, Ideal.inertiaDegIn_eq_inertiaDeg p P G] at h2
  rw [← Ideal.ramificationIdx'_eq_ramificationIdx (p := q) (q := P) hqbot,
    ← Ideal.inertiaDeg'_eq_inertiaDeg (p := q) (q := P),
    ← Ideal.ramificationIdx'_eq_ramificationIdx (p := p) (q := P) hp,
    ← Ideal.inertiaDeg'_eq_inertiaDeg (p := p) (q := P)] at h2

  have he : p.ramificationIdx' P = p.ramificationIdx' q * q.ramificationIdx' P :=
    Ideal.ramificationIdx_algebra_tower hmapq hmapp hmapq_le
  have hf : p.inertiaDeg' P = p.inertiaDeg' q * q.inertiaDeg' P := Ideal.inertiaDeg_algebra_tower p q P
  have he' : q.ramificationIdx' P ≠ 0 := Ideal.IsDedekindDomain.ramificationIdx_ne_zero hmapq inferInstance hmapq_le
  have hf' : q.inertiaDeg' P ≠ 0 := Ideal.inertiaDeg_ne_zero q P

  rw [he, hf] at h2
  have hprod : p.ramificationIdx' q * p.inertiaDeg' q = 1 := by
    have h' : q.ramificationIdx' P * q.inertiaDeg' P * (p.ramificationIdx' q * p.inertiaDeg' q) =
        q.ramificationIdx' P * q.inertiaDeg' P * 1 := by
      rw [mul_one]
      calc q.ramificationIdx' P * q.inertiaDeg' P * (p.ramificationIdx' q * p.inertiaDeg' q)
          = p.ramificationIdx' q * q.ramificationIdx' P * (p.inertiaDeg' q * q.inertiaDeg' P) := by ring
        _ = q.ramificationIdx' P * q.inertiaDeg' P := h2.symm
    exact Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero (mul_ne_zero he' hf')) h'
  exact ⟨Nat.eq_one_of_mul_eq_one_right hprod, Nat.eq_one_of_mul_eq_one_left hprod⟩

end S_Ideal_ramificationIdx_and_inertiaDeg_under_eq_one_of_isGaloisGroup_stabilizer
end P2MW

-- merged from Theorems/Thm_Ideal_ramificationIdx_and_inertiaDeg_under_eq_one_of_isGaloisGroup_stabilizer.lean
section
open scoped Pointwise

theorem Ideal.ramificationIdx_and_inertiaDeg_under_eq_one_of_isGaloisGroup_stabilizer
    {A B C : Type*} [CommRing A] [CommRing B] [CommRing C]
    [IsDedekindDomain A] [IsDedekindDomain B] [IsDedekindDomain C]
    [Algebra A B] [Algebra A C] [Algebra C B] [IsScalarTower A C B]
    [Module.Finite A B] [Module.IsTorsionFree A B] [Module.Finite C B] [Module.IsTorsionFree C B]
    (G : Type*) [Group G] [Finite G] [MulSemiringAction G B] [IsGaloisGroup G A B]
    (p : Ideal A) (hp : p ≠ ⊥) [p.IsMaximal] (P : Ideal B) [P.IsMaximal] [P.LiesOver p]
    [Algebra.IsSeparable (A ⧸ p) (B ⧸ P)]
    [IsGaloisGroup (MulAction.stabilizer G P) C B] :
    p.ramificationIdx' (P.under C) = 1 ∧ p.inertiaDeg' (P.under C) = 1 := by p2m_exact_reverting @_root_.P2MW.S_Ideal_ramificationIdx_and_inertiaDeg_under_eq_one_of_isGaloisGroup_stabilizer.solution

end
