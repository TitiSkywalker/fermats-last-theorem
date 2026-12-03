import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.Module.ZLattice.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.IsManifold.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.Hom.Open
import Mathlib.Topology.Homotopy.Basic
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Hom.Esakia
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Distribution.TemperateGrowth
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.ZeroAtInfty
import Mathlib.Analysis.RCLike.TangentCone
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Bundle
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.HasGroupoid
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Countable
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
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
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Profinite
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AddSubgroup_exists_continuousLinearEquiv_prod_mem_iff_of_discreteTopology

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

open Module

namespace DiscreteSubgroupCoordinates

theorem main
    {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
    (L : AddSubgroup V) [hL : DiscreteTopology L] :
    ∃ (a b : ℕ) (T : ((Fin a → ℝ) × (Fin b → ℝ)) ≃L[ℝ] V),
      ∀ x : V, x ∈ L ↔ ∃ k : Fin a → ℤ, T (fun i => (k i : ℝ), 0) = x := by
  classical

  set L₁ : Submodule ℤ V := AddSubgroup.toIntSubmodule L with hL₁
  have hmemL₁ : ∀ x, x ∈ L₁ ↔ x ∈ L := fun x => Iff.rfl
  haveI : DiscreteTopology L₁ := hL

  set W : Submodule ℝ V := Submodule.span ℝ (L₁ : Set V) with hW
  set L₂ : Submodule ℤ W := ZLattice.comap ℝ L₁ W.subtype with hL₂
  have hmemL₂ : ∀ x : W, x ∈ L₂ ↔ (x : V) ∈ L := by
    intro x
    rw [hL₂, ← SetLike.mem_coe, ZLattice.coe_comap]
    rfl
  haveI hdisc : DiscreteTopology L₂ :=
    ZLattice.comap_discreteTopology ℝ L₁ (by fun_prop) Subtype.val_injective
  haveI hlat : IsZLattice ℝ L₂ := by
    refine ⟨?_⟩
    apply Submodule.map_injective_of_injective W.injective_subtype
    rw [Submodule.map_span, Submodule.map_top, Submodule.range_subtype]
    apply le_antisymm
    · exact Submodule.span_le.mpr (by
        rintro _ ⟨x, hx, rfl⟩
        exact Submodule.subset_span ((hmemL₂ x).mp hx))
    · have hsub : (L₁ : Set V) ⊆ ⇑W.subtype '' (L₂ : Set W) := by
        intro v hv
        have hvW : v ∈ W := Submodule.subset_span hv
        exact ⟨⟨v, hvW⟩, (hmemL₂ _).mpr hv, rfl⟩
      intro v hv
      exact Submodule.span_mono hsub hv
  haveI : Module.Free ℤ L₂ := ZLattice.module_free ℝ L₂
  haveI : Module.Finite ℤ L₂ := ZLattice.module_finite ℝ L₂
  set a : ℕ := Module.finrank ℤ L₂ with ha
  set bZ : Basis (Fin a) ℤ L₂ := Module.finBasis ℤ L₂ with hbZ
  set BW : Basis (Fin a) ℝ W := Basis.ofZLatticeBasis ℝ L₂ bZ with hBW
  have hBW : ∀ i, BW i = (bZ i : W) := fun i => Basis.ofZLatticeBasis_apply ℝ L₂ bZ i

  obtain ⟨W', hWW'⟩ := Submodule.exists_isCompl W
  set b : ℕ := Module.finrank ℝ W' with hb
  set BW' : Basis (Fin b) ℝ W' := Module.finBasis ℝ W' with hBW'

  set e₁ : ((Fin a → ℝ) × (Fin b → ℝ)) ≃ₗ[ℝ] (W × W') :=
    LinearEquiv.prodCongr BW.equivFun.symm BW'.equivFun.symm with he₁
  set e₂ : (W × W') ≃ₗ[ℝ] V := Submodule.prodEquivOfIsCompl W W' hWW' with he₂
  set T : ((Fin a → ℝ) × (Fin b → ℝ)) ≃L[ℝ] V := (e₁.trans e₂).toContinuousLinearEquiv with hT
  have hTapply : ∀ (w : Fin a → ℝ) (z : Fin b → ℝ),
      T (w, z) = ((BW.equivFun.symm w : W) : V) + ((BW'.equivFun.symm z : W') : V) := by
    intro w z
    rfl
  have hT0 : ∀ k : Fin a → ℤ, T ((fun i => (k i : ℝ)), 0) = ∑ i, (k i) • ((bZ i : W) : V) := by
    intro k
    rw [hTapply, map_zero, ZeroMemClass.coe_zero, add_zero, Basis.equivFun_symm_apply,
      Submodule.coe_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Submodule.coe_smul, hBW, Int.cast_smul_eq_zsmul]
  refine ⟨a, b, T, fun x => ⟨fun hx => ?_, ?_⟩⟩
  ·
    have hxW : x ∈ W := Submodule.subset_span ((hmemL₁ x).mpr hx)
    have hxL₂ : (⟨x, hxW⟩ : W) ∈ L₂ := (hmemL₂ _).mpr hx
    set k : Fin a → ℤ := bZ.equivFun ⟨⟨x, hxW⟩, hxL₂⟩ with hk
    refine ⟨k, ?_⟩
    rw [hT0]
    have h := bZ.sum_equivFun ⟨⟨x, hxW⟩, hxL₂⟩
    have h' := congrArg (fun z : L₂ => ((z : W) : V)) h
    simp only [Submodule.coe_sum, Submodule.coe_smul_of_tower] at h'
    exact h'
  · rintro ⟨k, rfl⟩
    rw [hT0]
    refine L.sum_mem fun i _ => L.zsmul_mem ?_ _
    exact (hmemL₂ _).mp (bZ i).2

end DiscreteSubgroupCoordinates

theorem solution
    {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
    (L : AddSubgroup V) [DiscreteTopology L] :
    ∃ (a b : ℕ) (T : ((Fin a → ℝ) × (Fin b → ℝ)) ≃L[ℝ] V),
      ∀ x : V, x ∈ L ↔ ∃ k : Fin a → ℤ, T (fun i => (k i : ℝ), 0) = x :=
  DiscreteSubgroupCoordinates.main L

end S_AddSubgroup_exists_continuousLinearEquiv_prod_mem_iff_of_discreteTopology
end P2MW

-- merged from Theorems/Thm_AddSubgroup_exists_continuousLinearEquiv_prod_mem_iff_of_discreteTopology.lean
section
set_option autoImplicit false

theorem AddSubgroup.exists_continuousLinearEquiv_prod_mem_iff_of_discreteTopology
    {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
    (L : AddSubgroup V) [DiscreteTopology L] :
    ∃ (a b : ℕ) (T : ((Fin a → ℝ) × (Fin b → ℝ)) ≃L[ℝ] V),
      ∀ x : V, x ∈ L ↔ ∃ k : Fin a → ℤ, T (fun i => (k i : ℝ), 0) = x := by p2m_exact_reverting @_root_.P2MW.S_AddSubgroup_exists_continuousLinearEquiv_prod_mem_iff_of_discreteTopology.solution

end
