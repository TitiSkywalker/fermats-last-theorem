import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Morphisms.FinitePresentation
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsDiscreteValuationRing_length_ker_lsmul_quotient_maximalIdeal_pow_le

set_option autoImplicit false

theorem solution
    {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] (a : 𝒪) (n : ℕ) :
    Module.length 𝒪 (LinearMap.ker
        (LinearMap.lsmul 𝒪 (𝒪 ⧸ IsLocalRing.maximalIdeal 𝒪 ^ (n + 1)) a)) ≤
      Module.length 𝒪 (𝒪 ⧸ Ideal.span {a}) := by
  classical
  set I : Ideal 𝒪 := IsLocalRing.maximalIdeal 𝒪 ^ (n + 1) with hI
  set f := LinearMap.lsmul 𝒪 (𝒪 ⧸ I) a with hf

  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible 𝒪
  have hϖI : ϖ ^ (n + 1) ∈ I := by
    rw [hI, hϖ.maximalIdeal_eq]
    exact Ideal.pow_mem_pow (Ideal.mem_span_singleton_self ϖ) (n + 1)
  have hIci : (Set.Ici (I : Submodule 𝒪 𝒪)).Finite := by
    refine (Set.finite_range fun k : Fin (n + 2) =>
      (Ideal.span {ϖ ^ (k : ℕ)} : Submodule 𝒪 𝒪)).subset ?_
    intro J hJ
    have hmem : ϖ ^ (n + 1) ∈ J := hJ hϖI
    have hJ0 : (J : Ideal 𝒪) ≠ ⊥ := fun h => by
      rw [h] at hmem
      exact pow_ne_zero _ hϖ.ne_zero ((Submodule.mem_bot 𝒪).mp hmem)
    obtain ⟨k, hk⟩ := IsDiscreteValuationRing.ideal_eq_span_pow_irreducible hJ0 hϖ
    have hkn : k ≤ n + 1 := by
      rw [hk, Ideal.mem_span_singleton] at hmem
      exact (pow_dvd_pow_iff hϖ.ne_zero hϖ.not_isUnit).mp hmem
    exact ⟨⟨k, by omega⟩, hk.symm⟩
  haveI : Finite (Set.Ici (I : Submodule 𝒪 𝒪)) := hIci.to_subtype
  haveI : IsArtinian 𝒪 (𝒪 ⧸ I) :=
    (Submodule.comapMkQRelIso (I : Submodule 𝒪 𝒪)).strictMono.wellFoundedLT
  have hfin : Module.length 𝒪 (𝒪 ⧸ I) ≠ ⊤ := Module.length_ne_top

  have h1 : Module.length 𝒪 (𝒪 ⧸ I) =
      Module.length 𝒪 (LinearMap.ker f) + Module.length 𝒪 (LinearMap.range f) := by
    have := Module.length_eq_add_of_exact (LinearMap.ker f.rangeRestrict).subtype f.rangeRestrict
      (Submodule.subtype_injective _) (LinearMap.surjective_rangeRestrict f)
      (LinearMap.exact_subtype_ker_map _)
    rwa [LinearMap.ker_rangeRestrict] at this
  have h2 : Module.length 𝒪 (𝒪 ⧸ I) =
      Module.length 𝒪 (LinearMap.range f) + Module.length 𝒪 ((𝒪 ⧸ I) ⧸ LinearMap.range f) :=
    Module.length_eq_add_of_exact (LinearMap.range f).subtype (LinearMap.range f).mkQ
      (Submodule.subtype_injective _) (Submodule.mkQ_surjective _) (LinearMap.exact_subtype_mkQ _)
  have hrange : Module.length 𝒪 (LinearMap.range f) ≠ ⊤ :=
    ne_top_of_le_ne_top hfin
      (Module.length_le_of_injective (LinearMap.range f).subtype (Submodule.subtype_injective _))
  have hker : Module.length 𝒪 (LinearMap.ker f) =
      Module.length 𝒪 ((𝒪 ⧸ I) ⧸ LinearMap.range f) := by
    apply (ENat.addLECancellable_of_ne_top hrange).inj.mp
    rw [add_comm, ← h1, h2]

  have hle : (Ideal.span {a} : Submodule 𝒪 𝒪) ≤
      LinearMap.ker ((LinearMap.range f).mkQ ∘ₗ (I : Submodule 𝒪 𝒪).mkQ) := by
    rw [Ideal.span, Submodule.span_le, Set.singleton_subset_iff, SetLike.mem_coe, LinearMap.mem_ker,
      LinearMap.comp_apply, Submodule.mkQ_apply, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
    refine ⟨Submodule.Quotient.mk 1, ?_⟩
    rw [hf, LinearMap.lsmul_apply, ← Submodule.Quotient.mk_smul, smul_eq_mul, mul_one]
  have hsurj : Function.Surjective ((Ideal.span {a} : Submodule 𝒪 𝒪).liftQ _ hle) := by
    rw [← LinearMap.range_eq_top, Submodule.range_liftQ, LinearMap.range_eq_top]
    exact (Submodule.mkQ_surjective _).comp (Submodule.mkQ_surjective _)
  rw [hker]
  exact Module.length_le_of_surjective _ hsurj

end S_IsDiscreteValuationRing_length_ker_lsmul_quotient_maximalIdeal_pow_le
end P2MW

-- merged from Theorems/Thm_IsDiscreteValuationRing_length_ker_lsmul_quotient_maximalIdeal_pow_le.lean
section
set_option autoImplicit false
theorem IsDiscreteValuationRing.length_ker_lsmul_quotient_maximalIdeal_pow_le
    {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] (a : 𝒪) (n : ℕ) :
    Module.length 𝒪 (LinearMap.ker
        (LinearMap.lsmul 𝒪 (𝒪 ⧸ IsLocalRing.maximalIdeal 𝒪 ^ (n + 1)) a)) ≤
      Module.length 𝒪 (𝒪 ⧸ Ideal.span {a}) := by p2m_exact_reverting @_root_.P2MW.S_IsDiscreteValuationRing_length_ker_lsmul_quotient_maximalIdeal_pow_le.solution

end
