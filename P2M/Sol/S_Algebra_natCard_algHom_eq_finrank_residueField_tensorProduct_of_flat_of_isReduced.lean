import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Sifted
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
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Quotient
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Spectrum.Maximal.Topology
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Products.Associator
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Quotient
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicGeometry_TwoChartCech
import Definitions.Def_AlgebraicGeometry_CoherentBaseChange
import P2M.Util

namespace P2MW.S_Algebra_natCard_algHom_eq_finrank_residueField_tensorProduct_of_flat_of_isReduced

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

namespace Algebra p2m_export "Algebra" "ofId commutes mk algebraMap IsIntegral.of_finite restrictScalars" end Algebra
p2m_open_scoped "Algebra" in
open TensorProduct in

theorem Algebra.natCard_algHom_eq_finrank_of_isReduced_of_isAlgClosed
    (K : Type u) [Field K] [IsAlgClosed K] (L : Type u) [CommRing L] [Algebra K L]
    [Module.Finite K L] [IsReduced L] :
    Nat.card (L →ₐ[K] K) = Module.finrank K L := by
  classical
  haveI : IsArtinianRing L := IsArtinianRing.of_finite K L
  haveI : Fintype (MaximalSpectrum L) := Fintype.ofFinite _

  let e : L ≃ₐ[K] ∀ I : MaximalSpectrum L, L ⧸ I.asIdeal := (IsArtinianRing.equivPi L).restrictScalars K

  have hbij : ∀ I : MaximalSpectrum L, Function.Bijective (algebraMap K (L ⧸ I.asIdeal)) := by
    intro I
    haveI : Algebra.IsIntegral K (L ⧸ I.asIdeal) := Algebra.IsIntegral.of_finite K _
    exact IsAlgClosed.algebraMap_bijective_of_isIntegral

  have hrank : Module.finrank K L = Fintype.card (MaximalSpectrum L) := by
    rw [e.toLinearEquiv.finrank_eq, Module.finrank_pi_fintype]
    have : ∀ I : MaximalSpectrum L, Module.finrank K (L ⧸ I.asIdeal) = 1 := by
      intro I
      have := (LinearEquiv.ofBijective (Algebra.linearMap K (L ⧸ I.asIdeal)) (hbij I)).finrank_eq
      rw [Module.finrank_self] at this
      exact this.symm
    simp [this]

  let ρ : ∀ I : MaximalSpectrum L, (L ⧸ I.asIdeal) ≃ₐ[K] K := fun I =>
    (AlgEquiv.ofBijective (Algebra.ofId K (L ⧸ I.asIdeal)) (hbij I)).symm
  let toHom : MaximalSpectrum L → (L →ₐ[K] K) := fun I =>
    ((ρ I : (L ⧸ I.asIdeal) →ₐ[K] K)).comp (Ideal.Quotient.mkₐ K I.asIdeal)
  have hker : ∀ I : MaximalSpectrum L, RingHom.ker (toHom I) = I.asIdeal := by
    intro I
    ext x
    simp only [toHom, RingHom.mem_ker, AlgHom.coe_comp, Function.comp_apply, Ideal.Quotient.mkₐ_eq_mk,
      EmbeddingLike.map_eq_zero_iff, AlgEquiv.coe_algHom]
    exact Ideal.Quotient.eq_zero_iff_mem
  have hinj : Function.Injective toHom := by
    intro I J h
    apply MaximalSpectrum.ext
    rw [← hker I, ← hker J, h]
  have hsurj : Function.Surjective toHom := by
    intro φ
    have hmax : (RingHom.ker φ).IsMaximal := by
      apply RingHom.ker_isMaximal_of_surjective
      intro k
      exact ⟨algebraMap K L k, φ.commutes k⟩
    refine ⟨⟨RingHom.ker φ, hmax⟩, ?_⟩

    apply AlgHom.ext
    intro x
    set I : MaximalSpectrum L := ⟨RingHom.ker φ, hmax⟩

    obtain ⟨k, hk⟩ := (hbij I).2 (Ideal.Quotient.mk I.asIdeal x)
    have hx : x - algebraMap K L k ∈ RingHom.ker φ := by
      change x - algebraMap K L k ∈ I.asIdeal
      rw [← Ideal.Quotient.eq, ← hk]
      rfl
    have h1 : φ x = k := by
      have := hx
      rw [RingHom.mem_ker, map_sub, AlgHom.commutes, sub_eq_zero] at this
      exact this
    have h2 : toHom I x = k := by
      have hx' : x - algebraMap K L k ∈ RingHom.ker (toHom I) := by rw [hker]; exact hx
      rw [RingHom.mem_ker, map_sub, AlgHom.commutes, sub_eq_zero] at hx'
      exact hx'
    rw [h2, h1]
  rw [hrank, ← Nat.card_eq_fintype_card]
  exact (Nat.card_congr (Equiv.ofBijective toHom ⟨hinj, hsurj⟩)).symm

open TensorProduct in

theorem solution
    {R : Type u} [CommRing R] [IsDomain R] [ValuationRing R]
    (K : Type u) [Field K] [Algebra R K] [IsFractionRing R K] [IsAlgClosed K]
    (B : Type u) [CommRing B] [Algebra R B] [Module.Finite R B] [Module.Flat R B]
    [IsReduced (TensorProduct R K B)] :
    Nat.card (B →ₐ[R] K) = Module.finrank (IsLocalRing.ResidueField R) (TensorProduct R (IsLocalRing.ResidueField R) B) := by
  classical
  haveI : Module.Free R B := Module.free_of_flat_of_isLocalRing
  rw [Module.finrank_baseChange, ← Module.finrank_baseChange (R := K),
    Nat.card_congr (AlgHom.liftEquiv R K B K)]
  exact Algebra.natCard_algHom_eq_finrank_of_isReduced_of_isAlgClosed K (K ⊗[R] B)

end S_Algebra_natCard_algHom_eq_finrank_residueField_tensorProduct_of_flat_of_isReduced
end P2MW

-- merged from Theorems/Thm_Algebra_natCard_algHom_eq_finrank_residueField_tensorProduct_of_flat_of_isReduced.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem Algebra.natCard_algHom_eq_finrank_residueField_tensorProduct_of_flat_of_isReduced
    {R : Type u} [CommRing R] [IsDomain R] [ValuationRing R]
    (K : Type u) [Field K] [Algebra R K] [IsFractionRing R K] [IsAlgClosed K]
    (B : Type u) [CommRing B] [Algebra R B] [Module.Finite R B] [Module.Flat R B]
    [IsReduced (TensorProduct R K B)] :
    Nat.card (B →ₐ[R] K) = Module.finrank (IsLocalRing.ResidueField R) (TensorProduct R (IsLocalRing.ResidueField R) B) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_natCard_algHom_eq_finrank_residueField_tensorProduct_of_flat_of_isReduced.solution

end
