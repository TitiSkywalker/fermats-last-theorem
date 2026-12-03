import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.BallSphere
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Subalgebra_algebraMap_norm_eq_and_residue_norm_eq_mul

set_option autoImplicit false

open scoped nonZeroDivisors TensorProduct

theorem Ws14Port.free_of_finite_of_torsion_eq_bot_of_valuationRing {R M : Type*} [CommRing R]
    [IsDomain R] [ValuationRing R] [AddCommGroup M] [Module R M] [Module.Finite R M]
    (h : Submodule.torsion R M = ⊥) : Module.Free R M := by
  have : Module.Flat R M := Module.Flat.flat_iff_torsion_eq_bot_of_isBezout.mpr h
  exact Module.free_of_flat_of_isLocalRing

theorem Ws14Port.free_of_finite_of_isTorsionFree_of_valuationRing {R M : Type*} [CommRing R]
    [IsDomain R] [ValuationRing R] [AddCommGroup M] [Module R M] [Module.Finite R M]
    [Module.IsTorsionFree R M] : Module.Free R M :=
  Ws14Port.free_of_finite_of_torsion_eq_bot_of_valuationRing
    (Submodule.isTorsionFree_iff_torsion_eq_bot.mp ‹_›)

namespace Ws14Port

theorem algebraMap_injective_of_tower (V K F : Type*) [CommRing V] [IsDomain V] [Field K]
    [Algebra V K] [IsFractionRing V K] [Field F] [Algebra K F] [Algebra V F]
    [IsScalarTower V K F] : Function.Injective (algebraMap V F) := by
  rw [IsScalarTower.algebraMap_eq V K F]
  exact (algebraMap K F).injective.comp (IsFractionRing.injective V K)

theorem isTorsionFree_subalgebra {V F : Type*} [CommRing V] [IsDomain V] [Field F] [Algebra V F]
    (hinj : Function.Injective (algebraMap V F)) (S : Subalgebra V F) :
    Module.IsTorsionFree V S :=
  haveI : Module.IsTorsionFree V F := Module.isTorsionFree_iff_algebraMap_injective.mpr hinj
  Function.Injective.moduleIsTorsionFree (Subtype.val : S → F) Subtype.val_injective
    (fun _ _ => rfl)

theorem free_subalgebra {V F : Type*} [CommRing V] [IsDomain V] [ValuationRing V] [Field F]
    [Algebra V F] (hinj : Function.Injective (algebraMap V F)) (S : Subalgebra V F)
    [Module.Finite V S] : Module.Free V S :=
  haveI := isTorsionFree_subalgebra hinj S
  Ws14Port.free_of_finite_of_isTorsionFree_of_valuationRing

theorem isLocalization_of_span_eq_top {V K F : Type*} [CommRing V] [IsDomain V] [Field K]
    [Algebra V K] [IsFractionRing V K] [Field F] [Algebra K F] [Algebra V F]
    [IsScalarTower V K F] (S : Subalgebra V F) (hspan : Submodule.span K (S : Set F) = ⊤) :
    IsLocalization (Algebra.algebraMapSubmonoid S V⁰) F := by
  have hinj := algebraMap_injective_of_tower V K F
  rw [isLocalization_iff]
  refine ⟨?_, ?_, ?_⟩
  · rintro ⟨_, v, hv, rfl⟩
    refine isUnit_iff_ne_zero.mpr ?_
    rw [← IsScalarTower.algebraMap_apply V S F v]
    exact (map_ne_zero_iff _ hinj).mpr (nonZeroDivisors.ne_zero hv)
  · intro z
    have hz : z ∈ Submodule.span K (S : Set F) := hspan ▸ Submodule.mem_top
    induction hz using Submodule.span_induction with
    | mem x hx => exact ⟨(⟨x, hx⟩, 1), by simp⟩
    | zero => exact ⟨(0, 1), by simp⟩
    | add x y _ _ hx hy =>
      obtain ⟨⟨a, m⟩, ha⟩ := hx
      obtain ⟨⟨b, n⟩, hb⟩ := hy
      refine ⟨(a * n + b * m, m * n), ?_⟩
      simp only [Submonoid.coe_mul, map_mul, map_add] at ha hb ⊢
      rw [add_mul, ← mul_assoc, ha, mul_comm (algebraMap S F (m : S)) (algebraMap S F (n : S)),
        ← mul_assoc, hb]
    | smul k x _ hx =>
      obtain ⟨⟨a, m⟩, ha⟩ := hx
      obtain ⟨c, d, hd, rfl⟩ := IsFractionRing.div_surjective (A := V) k
      have hdS : algebraMap V S d ∈ Algebra.algebraMapSubmonoid S V⁰ := ⟨d, hd, rfl⟩
      refine ⟨(algebraMap V S c * a, m * ⟨algebraMap V S d, hdS⟩), ?_⟩
      have hd0 : algebraMap V F d ≠ 0 :=
        (map_ne_zero_iff _ hinj).mpr (nonZeroDivisors.ne_zero hd)
      simp only [Submonoid.coe_mul, map_mul] at ha ⊢
      rw [← IsScalarTower.algebraMap_apply V S F d, ← IsScalarTower.algebraMap_apply V S F c,
        Algebra.smul_def, map_div₀, ← IsScalarTower.algebraMap_apply V K F,
        ← IsScalarTower.algebraMap_apply V K F, ← ha]
      field_simp
  · intro x y h
    exact ⟨1, by rw [Subtype.ext h]⟩

theorem finrank_subalgebra_eq {V K F : Type*} [CommRing V] [IsDomain V] [ValuationRing V]
    [Field K] [Algebra V K] [IsFractionRing V K] [Field F] [Algebra K F] [Algebra V F]
    [IsScalarTower V K F] (S : Subalgebra V F) [Module.Finite V S]
    (hspan : Submodule.span K (S : Set F) = ⊤) :
    Module.finrank V S = Module.finrank K F := by
  haveI := free_subalgebra (algebraMap_injective_of_tower V K F) S
  haveI := isLocalization_of_span_eq_top S hspan
  let b := Module.Free.chooseBasis V S
  rw [Module.finrank_eq_card_chooseBasisIndex,
    Module.finrank_eq_card_basis (b.localizationLocalization K V⁰ F)]

theorem algebraMap_norm_subalgebra_eq {V K F : Type*} [CommRing V] [IsDomain V] [ValuationRing V]
    [Field K] [Algebra V K] [IsFractionRing V K] [Field F] [Algebra K F] [Algebra V F]
    [IsScalarTower V K F] (S : Subalgebra V F) [Module.Finite V S]
    (hspan : Submodule.span K (S : Set F) = ⊤) (s : S) :
    algebraMap V K (Algebra.norm V s) = Algebra.norm K (s : F) := by
  haveI := free_subalgebra (algebraMap_injective_of_tower V K F) S
  haveI := isLocalization_of_span_eq_top S hspan
  exact (Algebra.norm_localization V V⁰ (Rₘ := K) (Sₘ := F) s).symm

end Ws14Port

namespace Ws14Port

theorem norm_one_tmul {A B : Type*} [CommRing A] [CommRing B] [Algebra A B]
    [Module.Free A B] [Module.Finite A B] (A' : Type*) [CommRing A'] [Algebra A A'] (b : B) :
    Algebra.norm A' ((1 : A') ⊗ₜ[A] b) = algebraMap A A' (Algebra.norm A b) := by
  rw [Algebra.norm_apply, Algebra.norm_apply, ← Algebra.baseChange_lmul, LinearMap.det_baseChange]

theorem norm_prod_apply {R S T : Type*} [CommRing R] [CommRing S] [CommRing T]
    [Algebra R S] [Algebra R T] [Module.Free R S] [Module.Finite R S] [Module.Free R T]
    [Module.Finite R T] (x : S × T) :
    Algebra.norm R x = Algebra.norm R x.1 * Algebra.norm R x.2 := by
  have h : Algebra.lmul R (S × T) x
      = LinearMap.prodMap (Algebra.lmul R S x.1) (Algebra.lmul R T x.2) :=
    LinearMap.ext fun _ => rfl
  rw [Algebra.norm_apply, h, LinearMap.det_prodMap, ← Algebra.norm_apply, ← Algebra.norm_apply]

theorem residue_norm_eq_prod_norm_of_surjective {V B : Type*} [CommRing V] [IsLocalRing V]
    [CommRing B] [Algebra V B] [Module.Free V B] [Module.Finite V B]
    {κ₁ κ₂ : Type*} [Field κ₁] [Field κ₂]
    [Algebra (IsLocalRing.ResidueField V) κ₁] [Algebra (IsLocalRing.ResidueField V) κ₂]
    [Algebra V κ₁] [Algebra V κ₂] [IsScalarTower V (IsLocalRing.ResidueField V) κ₁]
    [IsScalarTower V (IsLocalRing.ResidueField V) κ₂]
    [FiniteDimensional (IsLocalRing.ResidueField V) κ₁]
    [FiniteDimensional (IsLocalRing.ResidueField V) κ₂]
    (ρ₁ : B →ₐ[V] κ₁) (ρ₂ : B →ₐ[V] κ₂)
    (hsurj : Function.Surjective fun b : B => (ρ₁ b, ρ₂ b))
    (hdim : Module.finrank (IsLocalRing.ResidueField V) κ₁
      + Module.finrank (IsLocalRing.ResidueField V) κ₂ = Module.finrank V B) (b : B) :
    IsLocalRing.residue V (Algebra.norm V b)
      = Algebra.norm (IsLocalRing.ResidueField V) (ρ₁ b)
          * Algebra.norm (IsLocalRing.ResidueField V) (ρ₂ b) := by
  set κ := IsLocalRing.ResidueField V

  let Φ : κ ⊗[V] B →ₐ[κ] κ₁ × κ₂ :=
    Algebra.TensorProduct.lift (Algebra.ofId κ (κ₁ × κ₂)) (ρ₁.prod ρ₂) fun _ _ => Commute.all _ _
  have hΦ : ∀ x : B, Φ ((1 : κ) ⊗ₜ[V] x) = (ρ₁ x, ρ₂ x) := fun x => by
    simp [Φ, Algebra.TensorProduct.lift_tmul]
  have hΦsurj : Function.Surjective Φ := fun c => by
    obtain ⟨x, hx⟩ := hsurj c
    exact ⟨1 ⊗ₜ x, by rw [hΦ]; exact hx⟩
  have hdim' : Module.finrank κ (κ ⊗[V] B) = Module.finrank κ (κ₁ × κ₂) := by
    rw [Module.finrank_baseChange, Module.finrank_prod, hdim]
  have hΦinj : Function.Injective Φ :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim' (f := Φ.toLinearMap)).mpr
      hΦsurj
  let e : κ ⊗[V] B ≃ₐ[κ] κ₁ × κ₂ := AlgEquiv.ofBijective Φ ⟨hΦinj, hΦsurj⟩
  calc IsLocalRing.residue V (Algebra.norm V b)
      = algebraMap V κ (Algebra.norm V b) := rfl
    _ = Algebra.norm κ ((1 : κ) ⊗ₜ[V] b) := (norm_one_tmul κ b).symm
    _ = Algebra.norm κ (e ((1 : κ) ⊗ₜ[V] b)) := (Algebra.norm_eq_of_algEquiv e _).symm
    _ = Algebra.norm κ (ρ₁ b, ρ₂ b) := by rw [AlgEquiv.ofBijective_apply, hΦ]
    _ = Algebra.norm κ (ρ₁ b) * Algebra.norm κ (ρ₂ b) := norm_prod_apply _

end Ws14Port

namespace Ws14Port

theorem residue_norm_subalgebra_eq_prod {V K F : Type*} [CommRing V] [IsDomain V] [ValuationRing V]
    [Field K] [Algebra V K] [IsFractionRing V K] [Field F] [Algebra K F] [Algebra V F]
    [IsScalarTower V K F] (S : Subalgebra V F) [Module.Finite V S]
    (hspan : Submodule.span K (S : Set F) = ⊤)
    {κ₁ κ₂ : Type*} [Field κ₁] [Field κ₂]
    [Algebra (IsLocalRing.ResidueField V) κ₁] [Algebra (IsLocalRing.ResidueField V) κ₂]
    [Algebra V κ₁] [Algebra V κ₂] [IsScalarTower V (IsLocalRing.ResidueField V) κ₁]
    [IsScalarTower V (IsLocalRing.ResidueField V) κ₂]
    [FiniteDimensional (IsLocalRing.ResidueField V) κ₁]
    [FiniteDimensional (IsLocalRing.ResidueField V) κ₂]
    (ρ₁ : S →ₐ[V] κ₁) (ρ₂ : S →ₐ[V] κ₂)
    (hsurj : Function.Surjective fun s : S => (ρ₁ s, ρ₂ s))
    (hdim : Module.finrank (IsLocalRing.ResidueField V) κ₁
      + Module.finrank (IsLocalRing.ResidueField V) κ₂ = Module.finrank K F) (s : S) :
    IsLocalRing.residue V (Algebra.norm V s)
      = Algebra.norm (IsLocalRing.ResidueField V) (ρ₁ s)
          * Algebra.norm (IsLocalRing.ResidueField V) (ρ₂ s) := by
  haveI := free_subalgebra (algebraMap_injective_of_tower V K F) S
  exact residue_norm_eq_prod_norm_of_surjective ρ₁ ρ₂ hsurj
    (hdim.trans (finrank_subalgebra_eq S hspan).symm) s

end Ws14Port

theorem solution {V K F : Type*} [CommRing V] [IsDomain V]
    [ValuationRing V] [Field K] [Algebra V K] [IsFractionRing V K] [Field F] [Algebra K F]
    [Algebra V F] [IsScalarTower V K F] (S : Subalgebra V F) [Module.Finite V S]
    (hspan : Submodule.span K (S : Set F) = ⊤)
    {κ₁ κ₂ : Type*} [Field κ₁] [Field κ₂]
    [Algebra (IsLocalRing.ResidueField V) κ₁] [Algebra (IsLocalRing.ResidueField V) κ₂]
    [Algebra V κ₁] [Algebra V κ₂] [IsScalarTower V (IsLocalRing.ResidueField V) κ₁]
    [IsScalarTower V (IsLocalRing.ResidueField V) κ₂]
    [FiniteDimensional (IsLocalRing.ResidueField V) κ₁]
    [FiniteDimensional (IsLocalRing.ResidueField V) κ₂]
    (ρ₁ : S →ₐ[V] κ₁) (ρ₂ : S →ₐ[V] κ₂)
    (hsurj : Function.Surjective fun s : S => (ρ₁ s, ρ₂ s))
    (hdim : Module.finrank (IsLocalRing.ResidueField V) κ₁
      + Module.finrank (IsLocalRing.ResidueField V) κ₂ = Module.finrank K F) (s : S) :
    algebraMap V K (Algebra.norm V s) = Algebra.norm K (s : F) ∧
      IsLocalRing.residue V (Algebra.norm V s)
        = Algebra.norm (IsLocalRing.ResidueField V) (ρ₁ s)
            * Algebra.norm (IsLocalRing.ResidueField V) (ρ₂ s) :=
  ⟨Ws14Port.algebraMap_norm_subalgebra_eq S hspan s,
    Ws14Port.residue_norm_subalgebra_eq_prod S hspan ρ₁ ρ₂ hsurj hdim s⟩

end S_Subalgebra_algebraMap_norm_eq_and_residue_norm_eq_mul
end P2MW

-- merged from Theorems/Thm_Subalgebra_algebraMap_norm_eq_and_residue_norm_eq_mul.lean
section
set_option autoImplicit false

open scoped nonZeroDivisors TensorProduct
theorem Subalgebra.algebraMap_norm_eq_and_residue_norm_eq_mul {V K F : Type*} [CommRing V] [IsDomain V]
    [ValuationRing V] [Field K] [Algebra V K] [IsFractionRing V K] [Field F] [Algebra K F]
    [Algebra V F] [IsScalarTower V K F] (S : Subalgebra V F) [Module.Finite V S]
    (hspan : Submodule.span K (S : Set F) = ⊤)
    {κ₁ κ₂ : Type*} [Field κ₁] [Field κ₂]
    [Algebra (IsLocalRing.ResidueField V) κ₁] [Algebra (IsLocalRing.ResidueField V) κ₂]
    [Algebra V κ₁] [Algebra V κ₂] [IsScalarTower V (IsLocalRing.ResidueField V) κ₁]
    [IsScalarTower V (IsLocalRing.ResidueField V) κ₂]
    [FiniteDimensional (IsLocalRing.ResidueField V) κ₁]
    [FiniteDimensional (IsLocalRing.ResidueField V) κ₂]
    (ρ₁ : S →ₐ[V] κ₁) (ρ₂ : S →ₐ[V] κ₂)
    (hsurj : Function.Surjective fun s : S => (ρ₁ s, ρ₂ s))
    (hdim : Module.finrank (IsLocalRing.ResidueField V) κ₁
      + Module.finrank (IsLocalRing.ResidueField V) κ₂ = Module.finrank K F) (s : S) :
    algebraMap V K (Algebra.norm V s) = Algebra.norm K (s : F) ∧
      IsLocalRing.residue V (Algebra.norm V s)
        = Algebra.norm (IsLocalRing.ResidueField V) (ρ₁ s)
            * Algebra.norm (IsLocalRing.ResidueField V) (ρ₂ s) := by p2m_exact_reverting @_root_.P2MW.S_Subalgebra_algebraMap_norm_eq_and_residue_norm_eq_mul.solution

end
