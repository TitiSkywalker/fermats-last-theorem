module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.PushoutI
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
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
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.Sheaves.Init
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Data.TreeSet.Raw.Basic
import Std.Http.Data.Headers
import Std.Sat.AIG.Basic
import Std.Sat.CNF.Basic
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_Mathlib_RingTheory_Valuation_LowerRamificationGroup
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped Pointwise

namespace Ideal

variable {R : Type*} [CommRing R] {G : Type*} [Group G] [MulSemiringAction G R]

theorem pointwise_smul_span_singleton (g : G) (a : R) :
    g • Ideal.span {a} = Ideal.span {g • a} := by
  rw [Ideal.pointwise_smul_def, Ideal.map_span, Set.image_singleton]
  rfl

end Ideal

namespace IsLocalRing

variable {R : Type*} [CommRing R] [IsLocalRing R]
variable {G : Type*} [Group G] [MulSemiringAction G R]

theorem maximalIdeal_eq_span_smul_of_eq_span {ϖ : R}
    (hϖ : maximalIdeal R = Ideal.span {ϖ}) (σ : G) :
    maximalIdeal R = Ideal.span {σ • ϖ} := by
  conv_lhs => rw [← pointwise_smul_maximalIdeal (G := G) σ, hϖ]
  rw [Ideal.pointwise_smul_span_singleton]

theorem exists_smul_uniformizer_eq_unit_mul [IsDomain R] {ϖ : R}
    (hϖ : maximalIdeal R = Ideal.span {ϖ}) (σ : G) :
    ∃ u : Rˣ, σ • ϖ = (u : R) * ϖ := by
  obtain ⟨u, hu⟩ := Ideal.span_singleton_eq_span_singleton.mp
    (hϖ.symm.trans (maximalIdeal_eq_span_smul_of_eq_span hϖ σ))
  exact ⟨u, by rw [← hu, mul_comm]⟩

omit [IsLocalRing R] in

theorem exists_smul_uniformizer_eq_unit_mul_of_irreducible [IsDomain R]
    [IsDiscreteValuationRing R] {ϖ : R} (hϖ : Irreducible ϖ) (σ : G) :
    ∃ u : Rˣ, σ • ϖ = (u : R) * ϖ :=
  exists_smul_uniformizer_eq_unit_mul hϖ.maximalIdeal_eq σ

omit [IsLocalRing R] in

theorem smul_uniformizer_unit_unique [IsDomain R] {ϖ : R} (hϖ0 : ϖ ≠ 0) {σ : G} {u u' : Rˣ}
    (hu : σ • ϖ = (u : R) * ϖ) (hu' : σ • ϖ = (u' : R) * ϖ) : u = u' :=
  Units.ext (mul_right_cancel₀ hϖ0 (hu.symm.trans hu'))

omit [IsLocalRing R] in

theorem smul_uniformizer_unit_one [IsDomain R] {ϖ : R} (hϖ0 : ϖ ≠ 0) {u : Rˣ}
    (hu : (1 : G) • ϖ = (u : R) * ϖ) : u = 1 := by
  refine smul_uniformizer_unit_unique hϖ0 hu ?_
  rw [one_smul, Units.val_one, one_mul]

theorem smul_uniformizer_unit_sub_one_mem_pow_of_mem_lowerRamificationGroup [IsDomain R]
    {ϖ : R} (hϖ : maximalIdeal R = Ideal.span {ϖ}) (hϖ0 : ϖ ≠ 0) {σ : G} {u : Rˣ}
    (hu : σ • ϖ = (u : R) * ϖ) {i : ℕ} (hσ : σ ∈ lowerRamificationGroup R G i) :
    (u : R) - 1 ∈ maximalIdeal R ^ i := by
  have hmem : σ • ϖ - ϖ ∈ maximalIdeal R ^ (i + 1) := (mem_lowerRamificationGroup.mp hσ) ϖ
  rw [hϖ, Ideal.span_singleton_pow, Ideal.mem_span_singleton] at hmem
  obtain ⟨c, hc⟩ := hmem
  have hkey : ((u : R) - 1) * ϖ = (ϖ ^ i * c) * ϖ := by
    have h1 : (u : R) * ϖ - ϖ = ϖ ^ (i + 1) * c := by rw [← hu]; exact hc
    calc ((u : R) - 1) * ϖ = (u : R) * ϖ - ϖ := by ring
      _ = ϖ ^ (i + 1) * c := h1
      _ = (ϖ ^ i * c) * ϖ := by ring
  rw [hϖ, Ideal.span_singleton_pow, Ideal.mem_span_singleton]
  exact ⟨c, mul_right_cancel₀ hϖ0 hkey⟩

omit [IsLocalRing R] in

theorem smul_uniformizer_unit_cocycle [IsDomain R] {ϖ : R} (hϖ0 : ϖ ≠ 0) {σ τ : G}
    {u v w : Rˣ} (hu : σ • ϖ = (u : R) * ϖ) (hv : τ • ϖ = (v : R) * ϖ)
    (hw : (σ * τ) • ϖ = (w : R) * ϖ) :
    (w : R) = (u : R) * (σ • (v : R)) := by
  have h1 : (σ * τ) • ϖ = (σ • (v : R)) * ((u : R) * ϖ) := by
    rw [mul_smul, hv, smul_mul', hu]
  have h2 : (w : R) * ϖ = ((u : R) * (σ • (v : R))) * ϖ := by
    rw [← hw, h1]; ring
  exact mul_right_cancel₀ hϖ0 h2

theorem mem_lowerRamificationGroup_of_smul_uniformizer_unit_sub_one_mem_pow {ϖ : R}
    (hϖm : ϖ ∈ maximalIdeal R) {σ : G} (hdvd : ∀ x : R, σ • ϖ - ϖ ∣ σ • x - x) {u : Rˣ}
    (hu : σ • ϖ = (u : R) * ϖ) {i : ℕ} (hmem : (u : R) - 1 ∈ maximalIdeal R ^ i) :
    σ ∈ lowerRamificationGroup R G i := by
  have hϖstep : σ • ϖ - ϖ ∈ maximalIdeal R ^ (i + 1) := by
    have hexp : σ • ϖ - ϖ = ((u : R) - 1) * ϖ := by rw [hu]; ring
    rw [hexp, pow_succ]
    exact Ideal.mul_mem_mul hmem hϖm
  rw [mem_lowerRamificationGroup]
  intro x
  obtain ⟨d, hd⟩ := hdvd x
  rw [hd]
  exact Ideal.mul_mem_right _ _ hϖstep

end IsLocalRing

namespace ValuationSubring

variable {K L : Type*} [Field K] [Field L] [Algebra K L] {A : ValuationSubring L}

end ValuationSubring

section Gates

example (σ : ℤ_[3] ≃ₐ[ℤ] ℤ_[3]) :
    ∃ u : ℤ_[3]ˣ, σ • ((3 : ℕ) : ℤ_[3]) = (u : ℤ_[3]) * ((3 : ℕ) : ℤ_[3]) :=
  IsLocalRing.exists_smul_uniformizer_eq_unit_mul PadicInt.maximalIdeal_eq_span_p σ

end Gates

