import Mathlib.Algebra.BrauerGroup.Defs
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Algebra.TrivSqZeroExt
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.DualNumber
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Instances.TrivSqZeroExt
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_TrivSqZeroExt_isArtinianRing_and_exists_linearMap_range_eq_ker_fstHom_dualNumber

set_option autoImplicit false

open IsLocalRing

namespace DualNumberSmall28

variable (k : Type) [Field k]

theorem mem_maximalIdeal_iff (x : DualNumber k) :
    x ∈ maximalIdeal (DualNumber k) ↔ x.fst = 0 := by
  rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff, TrivSqZeroExt.isUnit_iff_isUnit_fst,
    isUnit_iff_ne_zero, not_not]

theorem mem_ker_fstHom_iff (x : DualNumber k) :
    x ∈ RingHom.ker (TrivSqZeroExt.fstHom k k k).toRingHom ↔ x.fst = 0 := by
  rw [RingHom.mem_ker]; rfl

theorem ker_fstHom_eq :
    RingHom.ker (TrivSqZeroExt.fstHom k k k).toRingHom = maximalIdeal (DualNumber k) := by
  ext x; rw [mem_ker_fstHom_iff, mem_maximalIdeal_iff]

theorem eq_inr_of_fst_eq_zero (x : DualNumber k) (hx : x.fst = 0) :
    x = TrivSqZeroExt.inr x.snd := by
  ext <;> simp [hx]

theorem maximalIdeal_mul_maximalIdeal :
    maximalIdeal (DualNumber k) * maximalIdeal (DualNumber k) = ⊥ := by
  rw [eq_bot_iff, Ideal.mul_le]
  intro r hr s hs
  rw [mem_maximalIdeal_iff] at hr hs
  rw [Ideal.mem_bot, eq_inr_of_fst_eq_zero k r hr, eq_inr_of_fst_eq_zero k s hs,
    TrivSqZeroExt.inr_mul_inr]

scoped instance : Module.Finite k (DualNumber k) := by
  change Module.Finite k (k × k); infer_instance

theorem isArtinianRing : IsArtinianRing (DualNumber k) :=
  IsArtinianRing.of_finite k (DualNumber k)

noncomputable def mulEps : DualNumber k →ₗ[DualNumber k] DualNumber k :=
  (LinearMap.id : DualNumber k →ₗ[DualNumber k] DualNumber k).smulRight DualNumber.eps

theorem mulEps_apply (x : DualNumber k) : mulEps k x = TrivSqZeroExt.inr x.fst := by
  change x • (DualNumber.eps : DualNumber k) = _
  rw [smul_eq_mul]
  ext
  · rw [TrivSqZeroExt.fst_mul, DualNumber.fst_eps, mul_zero, TrivSqZeroExt.fst_inr]
  · rw [TrivSqZeroExt.snd_mul, DualNumber.snd_eps, DualNumber.fst_eps, TrivSqZeroExt.snd_inr,
      MulOpposite.op_zero, zero_smul, add_zero, smul_eq_mul, mul_one]

theorem mem_ker_mulEps_iff (x : DualNumber k) : x ∈ LinearMap.ker (mulEps k) ↔ x.fst = 0 := by
  rw [LinearMap.mem_ker, mulEps_apply]
  constructor
  · intro h
    have := congrArg TrivSqZeroExt.snd h
    simpa using this
  · intro h
    rw [h, TrivSqZeroExt.inr_zero]

theorem ker_mulEps_eq : LinearMap.ker (mulEps k) = maximalIdeal (DualNumber k) := by
  ext x; rw [mem_ker_mulEps_iff, mem_maximalIdeal_iff]

theorem mem_range_mulEps_iff (x : DualNumber k) :
    x ∈ LinearMap.range (mulEps k) ↔ x.fst = 0 := by
  rw [LinearMap.mem_range]
  constructor
  · rintro ⟨y, rfl⟩
    rw [mulEps_apply, TrivSqZeroExt.fst_inr]
  · intro hx
    refine ⟨TrivSqZeroExt.inl x.snd, ?_⟩
    rw [mulEps_apply, TrivSqZeroExt.fst_inl, eq_inr_of_fst_eq_zero k x hx, TrivSqZeroExt.snd_inr]

noncomputable def iota : ResidueField (DualNumber k) →ₗ[DualNumber k] DualNumber k :=
  (maximalIdeal (DualNumber k)).liftQ (mulEps k) (ker_mulEps_eq k).ge

theorem iota_injective : Function.Injective (iota k) := by
  rw [← LinearMap.ker_eq_bot]
  exact Submodule.ker_liftQ_eq_bot _ _ _ (ker_mulEps_eq k).le

theorem range_iota :
    LinearMap.range (iota k) =
      Submodule.restrictScalars (DualNumber k)
        (RingHom.ker (TrivSqZeroExt.fstHom k k k).toRingHom) := by
  have h : LinearMap.range (iota k) = LinearMap.range (mulEps k) :=
    Submodule.range_liftQ (maximalIdeal (DualNumber k)) (mulEps k) (ker_mulEps_eq k).ge
  rw [h]
  ext x
  rw [mem_range_mulEps_iff, Submodule.restrictScalars_mem, mem_ker_fstHom_iff]

theorem residue_comp_algebraMap_bijective :
    Function.Bijective ((residue (DualNumber k)).comp (algebraMap k (DualNumber k))) := by
  refine ⟨RingHom.injective _, ?_⟩
  intro q
  obtain ⟨x, rfl⟩ := Ideal.Quotient.mk_surjective q
  refine ⟨x.fst, ?_⟩
  change residue (DualNumber k) (algebraMap k (DualNumber k) x.fst) = residue (DualNumber k) x
  rw [← sub_eq_zero, ← map_sub, IsLocalRing.residue_eq_zero_iff, mem_maximalIdeal_iff,
    TrivSqZeroExt.algebraMap_eq_inl]
  simp

end DualNumberSmall28
p2m_reactivate "P2MW.S_TrivSqZeroExt_isArtinianRing_and_exists_linearMap_range_eq_ker_fstHom_dualNumber.DualNumberSmall28"

open DualNumberSmall28 in
theorem solution
    (k : Type) [Field k] :
    letI : Algebra (DualNumber k) k := (TrivSqZeroExt.fstHom k k k).toRingHom.toAlgebra
    IsArtinianRing (DualNumber k) ∧
    Function.Surjective (algebraMap (DualNumber k) k) ∧
    IsNilpotent (RingHom.ker (algebraMap (DualNumber k) k)) ∧
    RingHom.ker (algebraMap (DualNumber k) k) * maximalIdeal (DualNumber k) = ⊥ ∧
    RingHom.ker (algebraMap (DualNumber k) k) ≤ maximalIdeal (DualNumber k) ∧
    (∃ ι : ResidueField (DualNumber k) →ₗ[DualNumber k] DualNumber k,
      Function.Injective ι ∧
      LinearMap.range ι = Submodule.restrictScalars (DualNumber k) (RingHom.ker (algebraMap (DualNumber k) k))) ∧
    Function.Bijective ((residue (DualNumber k)).comp (algebraMap k (DualNumber k))) ∧
    (IsAlgClosed k → IsAlgClosed (ResidueField (DualNumber k))) := by
  letI : Algebra (DualNumber k) k := (TrivSqZeroExt.fstHom k k k).toRingHom.toAlgebra
  have halg : algebraMap (DualNumber k) k = (TrivSqZeroExt.fstHom k k k).toRingHom := rfl
  rw [halg]
  refine ⟨isArtinianRing k, ?_, ?_, ?_, ?_, ⟨iota k, iota_injective k, range_iota k⟩,
    residue_comp_algebraMap_bijective k, ?_⟩
  · intro a; exact ⟨TrivSqZeroExt.inl a, TrivSqZeroExt.fst_inl k a⟩
  · rw [ker_fstHom_eq]
    refine ⟨2, ?_⟩
    calc maximalIdeal (DualNumber k) ^ 2
        = maximalIdeal (DualNumber k) * maximalIdeal (DualNumber k) := pow_two _
      _ = ⊥ := maximalIdeal_mul_maximalIdeal k
      _ = 0 := Submodule.zero_eq_bot.symm
  · rw [ker_fstHom_eq, maximalIdeal_mul_maximalIdeal]
  · rw [ker_fstHom_eq]
  · intro hk
    exact IsAlgClosed.of_ringEquiv k (ResidueField (DualNumber k))
      (RingEquiv.ofBijective _ (residue_comp_algebraMap_bijective k))

end S_TrivSqZeroExt_isArtinianRing_and_exists_linearMap_range_eq_ker_fstHom_dualNumber
end P2MW

-- merged from Theorems/Thm_TrivSqZeroExt_isArtinianRing_and_exists_linearMap_range_eq_ker_fstHom_dualNumber.lean
section
set_option autoImplicit false

open IsLocalRing

theorem TrivSqZeroExt.isArtinianRing_and_exists_linearMap_range_eq_ker_fstHom_dualNumber
    (k : Type) [Field k] :
    letI : Algebra (DualNumber k) k := (TrivSqZeroExt.fstHom k k k).toRingHom.toAlgebra
    IsArtinianRing (DualNumber k) ∧
    Function.Surjective (algebraMap (DualNumber k) k) ∧
    IsNilpotent (RingHom.ker (algebraMap (DualNumber k) k)) ∧
    RingHom.ker (algebraMap (DualNumber k) k) * maximalIdeal (DualNumber k) = ⊥ ∧
    RingHom.ker (algebraMap (DualNumber k) k) ≤ maximalIdeal (DualNumber k) ∧
    (∃ ι : ResidueField (DualNumber k) →ₗ[DualNumber k] DualNumber k,
      Function.Injective ι ∧
      LinearMap.range ι = Submodule.restrictScalars (DualNumber k) (RingHom.ker (algebraMap (DualNumber k) k))) ∧
    Function.Bijective ((residue (DualNumber k)).comp (algebraMap k (DualNumber k))) ∧
    (IsAlgClosed k → IsAlgClosed (ResidueField (DualNumber k))) := by p2m_exact_reverting @_root_.P2MW.S_TrivSqZeroExt_isArtinianRing_and_exists_linearMap_range_eq_ker_fstHom_dualNumber.solution

end
