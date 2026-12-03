import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.RingHom.FaithfullyFlat
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.Isocrystal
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_RingHom_finite_and_faithfullyFlat_of_maximalIdeal_eq_span_natCast_of_mem_jacobson

set_option autoImplicit false

universe u v w

theorem solution
    {𝓞 : Type u} [CommRing 𝓞] (p : ℕ) (hpJ : (p : 𝓞) ∈ (⊥ : Ideal 𝓞).jacobson)
    (E : Type v) [CommRing E] [Algebra 𝓞 E] [Module.Free 𝓞 E] [Module.Finite 𝓞 E] [IsLocalRing E]
    (hE : IsLocalRing.maximalIdeal E = Ideal.span {(p : E)})
    (T : Type w) [CommRing T] [Algebra 𝓞 T] [Module.Free 𝓞 T] [Module.Finite 𝓞 T] [Nontrivial T]
    (ι : E →ₐ[𝓞] T) :
    ι.toRingHom.Finite ∧ ι.toRingHom.FaithfullyFlat := by
  classical
  letI : Algebra E T := ι.toRingHom.toAlgebra
  haveI : IsScalarTower 𝓞 E T := IsScalarTower.of_algebraMap_eq fun r => (ι.commutes r).symm
  haveI hfinET : Module.Finite E T := Module.Finite.of_restrictScalars_finite 𝓞 E T
  refine ⟨hfinET, ?_⟩
  change Module.FaithfullyFlat E T

  let k := IsLocalRing.ResidueField E
  let b := Module.finBasis k (TensorProduct E k T)
  have hlift : ∀ i, ∃ t : T, (1 : k) ⊗ₜ[E] t = b i := fun i =>
    TensorProduct.mk_surjective E T k IsLocalRing.residue_surjective (b i)
  choose f hf using hlift
  have hspan : Submodule.span E (Set.range f) = ⊤ :=
    IsLocalRing.span_eq_top_of_tmul_eq_basis f b hf
  let φ : (Fin (Module.finrank k (TensorProduct E k T)) → E) →ₗ[E] T :=
    Fintype.linearCombination E f
  have hφsurj : Function.Surjective φ := by
    rw [← LinearMap.range_eq_top, Fintype.range_linearCombination, hspan]

  obtain ⟨s, hs⟩ := Module.projective_lifting_property (φ.restrictScalars 𝓞) LinearMap.id hφsurj
  have hφs : ∀ t : T, φ (s t) = t := fun t => by
    have h := LinearMap.congr_fun hs t
    rw [LinearMap.comp_apply, LinearMap.restrictScalars_apply, LinearMap.id_apply] at h
    exact h

  let K : Submodule 𝓞 (Fin (Module.finrank k (TensorProduct E k T)) → E) :=
    LinearMap.ker (φ.restrictScalars 𝓞)
  have hKfg : K.FG := by
    have hK : K = LinearMap.range (LinearMap.id - s ∘ₗ φ.restrictScalars 𝓞) := by
      apply le_antisymm
      · intro x hx
        have hx0 : φ x = 0 := hx
        refine ⟨x, ?_⟩
        rw [LinearMap.sub_apply, LinearMap.id_apply, LinearMap.comp_apply,
          LinearMap.restrictScalars_apply, hx0, map_zero, sub_zero]
      · rintro _ ⟨x, rfl⟩
        rw [LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.id_apply, LinearMap.comp_apply,
          LinearMap.restrictScalars_apply, LinearMap.restrictScalars_apply, map_sub, hφs, sub_self]
    rw [hK, LinearMap.range_eq_map]
    exact Module.Finite.fg_top.map _

  have hcoord : ∀ x : Fin (Module.finrank k (TensorProduct E k T)) → E, φ x = 0 →
      ∀ i, x i ∈ IsLocalRing.maximalIdeal E := by
    intro x hx
    have h1 : ∑ i, (IsLocalRing.residue E (x i)) • b i = 0 := by
      have h := congrArg (TensorProduct.mk E k T 1) hx
      rw [map_zero] at h
      rw [← h, Fintype.linearCombination_apply, map_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [TensorProduct.mk_apply, TensorProduct.tmul_smul, hf i,
        ← IsLocalRing.ResidueField.algebraMap_eq, algebraMap_smul]
    intro i
    have h2 := Fintype.linearIndependent_iff.mp b.linearIndependent _ h1 i
    exact Ideal.Quotient.eq_zero_iff_mem.mp h2

  have hKle : K ≤ (Ideal.span {(p : 𝓞)}) • K := by
    intro x hx
    have hx0 : φ x = 0 := hx
    have hmem : ∀ i, ∃ e : E, e * (p : E) = x i := fun i =>
      Ideal.mem_span_singleton'.mp (hE ▸ hcoord x hx0 i)
    choose z hz using hmem
    have hpz : ((p : 𝓞) • z : Fin _ → E) = x := by
      funext i
      rw [Pi.smul_apply, Algebra.smul_def, map_natCast, mul_comm]
      exact hz i
    have hy : z - s (φ z) ∈ K := by
      change φ (z - s (φ z)) = 0
      rw [map_sub, hφs, sub_self]
    have h3 : (p : 𝓞) • s (φ z) = 0 := by
      rw [← map_smul, ← LinearMap.map_smul_of_tower, hpz, hx0, map_zero]
    have hxy : x = (p : 𝓞) • (z - s (φ z)) := by
      rw [smul_sub, h3, sub_zero, hpz]
    rw [hxy]
    exact Submodule.smul_mem_smul (Ideal.mem_span_singleton_self _) hy
  have hK : K = ⊥ :=
    Submodule.eq_bot_of_le_smul_of_le_jacobson_bot _ _ hKfg hKle (by
      rw [Ideal.span_le, Set.singleton_subset_iff]
      exact hpJ)
  have hφinj : Function.Injective φ := by
    rw [← LinearMap.ker_eq_bot, eq_bot_iff]
    intro x hx
    have hxK : x ∈ K := hx
    rw [hK] at hxK
    exact hxK

  haveI : Module.Free E T := Module.Free.of_equiv (LinearEquiv.ofBijective φ ⟨hφinj, hφsurj⟩)
  infer_instance

end S_RingHom_finite_and_faithfullyFlat_of_maximalIdeal_eq_span_natCast_of_mem_jacobson
end P2MW

-- merged from Theorems/Thm_RingHom_finite_and_faithfullyFlat_of_maximalIdeal_eq_span_natCast_of_mem_jacobson.lean
section
universe u v w

theorem RingHom.finite_and_faithfullyFlat_of_maximalIdeal_eq_span_natCast_of_mem_jacobson
    {𝓞 : Type u} [CommRing 𝓞] (p : ℕ) (hpJ : (p : 𝓞) ∈ (⊥ : Ideal 𝓞).jacobson)
    (E : Type v) [CommRing E] [Algebra 𝓞 E] [Module.Free 𝓞 E] [Module.Finite 𝓞 E] [IsLocalRing E]
    (hE : IsLocalRing.maximalIdeal E = Ideal.span {(p : E)})
    (T : Type w) [CommRing T] [Algebra 𝓞 T] [Module.Free 𝓞 T] [Module.Finite 𝓞 T] [Nontrivial T]
    (ι : E →ₐ[𝓞] T) :
    ι.toRingHom.Finite ∧ ι.toRingHom.FaithfullyFlat := by p2m_exact_reverting @_root_.P2MW.S_RingHom_finite_and_faithfullyFlat_of_maximalIdeal_eq_span_natCast_of_mem_jacobson.solution

end
