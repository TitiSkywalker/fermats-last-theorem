import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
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
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.IsAdjoinRoot
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsAdjoinRoot_mul_ncard_minimalPrimes_le_of_forall_exists_roots

set_option autoImplicit false

theorem solution
    (R S : Type) [CommRing R] [CommRing S] [Algebra R S]
    (f : Polynomial R) (hf : f.Monic) (hS : IsAdjoinRoot S f) (n : ℕ)
    (hroots : ∀ 𝔭 ∈ minimalPrimes R, ∃ s : Finset (FractionRing (R ⧸ 𝔭)), n ≤ s.card ∧
      ∀ z ∈ s, (f.map (algebraMap R (FractionRing (R ⧸ 𝔭)))).IsRoot z)
    (hfin : (minimalPrimes S).Finite) :
    n * (minimalPrimes R).ncard ≤ (minimalPrimes S).ncard := by
  classical

  by_cases hR : (minimalPrimes R).Finite
  swap
  · rw [Set.Infinite.ncard hR, mul_zero]; exact Nat.zero_le _

  haveI : Module.Finite R S := Module.Finite.of_basis (IsAdjoinRootMonic.basis ⟨hS, hf⟩)
  haveI : Algebra.IsIntegral R S := Algebra.IsIntegral.of_finite R S

  have key : ∀ 𝔭 ∈ minimalPrimes R, ∃ T : Finset (Ideal S), n ≤ T.card ∧ (↑T : Set (Ideal S)) ⊆ minimalPrimes S ∧
      ∀ 𝔓 ∈ T, 𝔓.comap (algebraMap R S) = 𝔭 := by
    intro 𝔭 h𝔭
    haveI h𝔭p : 𝔭.IsPrime := h𝔭.1.1
    obtain ⟨s, hn, hs⟩ := hroots 𝔭 h𝔭

    have hev : ∀ z ∈ s, Polynomial.eval₂ (algebraMap R (FractionRing (R ⧸ 𝔭))) z f = 0 := by
      intro z hz
      rw [Polynomial.eval₂_eq_eval_map]; exact hs z hz
    let φ : ↥s → (S →+* FractionRing (R ⧸ 𝔭)) := fun z => hS.lift (algebraMap R _) z.1 (hev z.1 z.2)
    have hφroot : ∀ z : ↥s, φ z hS.root = z.1 := fun z => hS.lift_root _
    have hφalg : ∀ (z : ↥s) (a : R), φ z (algebraMap R S a) = algebraMap R (FractionRing (R ⧸ 𝔭)) a :=
      fun z a => hS.lift_algebraMap _ a
    have halg : ∀ a : R, algebraMap R (FractionRing (R ⧸ 𝔭)) a = 0 ↔ a ∈ 𝔭 := by
      intro a
      rw [IsScalarTower.algebraMap_apply R (R ⧸ 𝔭) (FractionRing (R ⧸ 𝔭)), ← map_zero (algebraMap (R ⧸ 𝔭) _),
        (IsFractionRing.injective (R ⧸ 𝔭) (FractionRing (R ⧸ 𝔭))).eq_iff, Ideal.Quotient.algebraMap_eq,
        Ideal.Quotient.eq_zero_iff_mem]

    let P : ↥s → Ideal S := fun z => RingHom.ker (φ z)
    have hPprime : ∀ z, (P z).IsPrime := fun z => RingHom.ker_isPrime _
    have hPcomap : ∀ z, (P z).comap (algebraMap R S) = 𝔭 := by
      intro z; ext a
      rw [Ideal.mem_comap, RingHom.mem_ker, hφalg, halg]
    have hPmin : ∀ z, P z ∈ minimalPrimes S := by
      intro z
      refine ⟨⟨hPprime z, bot_le⟩, ?_⟩
      rintro Q ⟨hQ, -⟩ hQle

      by_contra hne
      have hlt : Q < P z := lt_of_le_of_ne hQle (fun h => hne (h ▸ le_rfl))
      obtain ⟨y, hyP, hyQ⟩ := Set.exists_of_ssubset hlt
      haveI := hQ
      have := Ideal.comap_lt_comap_of_integral_mem_sdiff hQle ⟨hyP, hyQ⟩ (Algebra.IsIntegral.isIntegral (R := R) y)
      rw [hPcomap] at this
      have hQc : (Q.comap (algebraMap R S)).IsPrime := Ideal.comap_isPrime _ _
      exact absurd (h𝔭.2 ⟨hQc, bot_le⟩ this.le) (not_le_of_gt this)
    have hPinj : Function.Injective P := by
      intro z z' hzz'
      by_contra hne
      have hne' : z.1 ≠ z'.1 := fun h => hne (Subtype.ext h)

      obtain ⟨a, b, hb, hab⟩ := IsFractionRing.div_surjective (A := R ⧸ 𝔭) z.1
      obtain ⟨a₀, rfl⟩ := Ideal.Quotient.mk_surjective a
      obtain ⟨b₀, rfl⟩ := Ideal.Quotient.mk_surjective b
      have hb0 : algebraMap R (FractionRing (R ⧸ 𝔭)) b₀ ≠ 0 := by
        rw [Ne, halg, ← Ideal.Quotient.eq_zero_iff_mem]; exact nonZeroDivisors.ne_zero hb

      have hw : algebraMap R S b₀ * hS.root - algebraMap R S a₀ ∈ P z := by
        rw [RingHom.mem_ker, map_sub, map_mul, hφroot, hφalg, hφalg, ← hab,
          IsScalarTower.algebraMap_apply R (R ⧸ 𝔭) (FractionRing (R ⧸ 𝔭)),
          IsScalarTower.algebraMap_apply R (R ⧸ 𝔭) (FractionRing (R ⧸ 𝔭)), Ideal.Quotient.algebraMap_eq,
          div_eq_mul_inv, sub_eq_zero]
        rw [mul_comm, mul_assoc, inv_mul_cancel₀, mul_one]
        rw [Ne, ← Ideal.Quotient.algebraMap_eq, ← IsScalarTower.algebraMap_apply]; exact hb0
      have hw' : algebraMap R S b₀ * hS.root - algebraMap R S a₀ ∉ P z' := by
        rw [RingHom.mem_ker, map_sub, map_mul, hφroot, hφalg, hφalg, sub_eq_zero]
        intro h
        apply hne'
        have hz : z.1 = algebraMap R (FractionRing (R ⧸ 𝔭)) a₀ / algebraMap R (FractionRing (R ⧸ 𝔭)) b₀ := by
          rw [← hab]; rfl
        rw [hz, div_eq_iff hb0, mul_comm]
        exact h.symm
      rw [hzz'] at hw
      exact hw' hw
    refine ⟨s.attach.image P, ?_, ?_, ?_⟩
    · rw [Finset.card_image_of_injective _ hPinj, Finset.card_attach]; exact hn
    · intro 𝔓 h𝔓
      obtain ⟨z, -, rfl⟩ := Finset.mem_image.mp h𝔓
      exact hPmin z
    · intro 𝔓 h𝔓
      obtain ⟨z, -, rfl⟩ := Finset.mem_image.mp h𝔓
      exact hPcomap z

  choose T hTn hTmin hTcomap using key
  let T' : ↥(minimalPrimes R) → Finset (Ideal S) := fun 𝔭 => T 𝔭.1 𝔭.2
  haveI : Fintype ↥(minimalPrimes R) := hR.fintype
  have hdisj : (↑(Finset.univ : Finset ↥(minimalPrimes R)) : Set ↥(minimalPrimes R)).PairwiseDisjoint T' := by
    intro 𝔭 _ 𝔭' _ hne
    rw [Function.onFun, Finset.disjoint_left]
    intro 𝔓 h1 h2
    apply hne
    exact Subtype.ext ((hTcomap _ _ 𝔓 h1).symm.trans (hTcomap _ _ 𝔓 h2))
  have hsub : (↑(Finset.univ.biUnion T') : Set (Ideal S)) ⊆ minimalPrimes S := by
    intro 𝔓 h𝔓
    obtain ⟨𝔭, -, h⟩ := Finset.mem_biUnion.mp h𝔓
    exact hTmin _ _ h
  calc n * (minimalPrimes R).ncard = ∑ 𝔭 : ↥(minimalPrimes R), n := by
        rw [Finset.sum_const, Finset.card_univ, smul_eq_mul, mul_comm, Set.fintypeCard_eq_ncard]
    _ ≤ ∑ 𝔭 : ↥(minimalPrimes R), (T' 𝔭).card := Finset.sum_le_sum fun 𝔭 _ => hTn _ _
    _ = (Finset.univ.biUnion T').card := (Finset.card_biUnion hdisj).symm
    _ = (↑(Finset.univ.biUnion T') : Set (Ideal S)).ncard := (Set.ncard_coe_finset _).symm
    _ ≤ (minimalPrimes S).ncard := Set.ncard_le_ncard hsub hfin

end S_IsAdjoinRoot_mul_ncard_minimalPrimes_le_of_forall_exists_roots
end P2MW

-- merged from Theorems/Thm_IsAdjoinRoot_mul_ncard_minimalPrimes_le_of_forall_exists_roots.lean
section
set_option autoImplicit false

theorem IsAdjoinRoot.mul_ncard_minimalPrimes_le_of_forall_exists_roots
    (R S : Type) [CommRing R] [CommRing S] [Algebra R S]
    (f : Polynomial R) (hf : f.Monic) (hS : IsAdjoinRoot S f) (n : ℕ)
    (hroots : ∀ 𝔭 ∈ minimalPrimes R, ∃ s : Finset (FractionRing (R ⧸ 𝔭)), n ≤ s.card ∧
      ∀ z ∈ s, (f.map (algebraMap R (FractionRing (R ⧸ 𝔭)))).IsRoot z)
    (hfin : (minimalPrimes S).Finite) :
    n * (minimalPrimes R).ncard ≤ (minimalPrimes S).ncard := by p2m_exact_reverting @_root_.P2MW.S_IsAdjoinRoot_mul_ncard_minimalPrimes_le_of_forall_exists_roots.solution

end
