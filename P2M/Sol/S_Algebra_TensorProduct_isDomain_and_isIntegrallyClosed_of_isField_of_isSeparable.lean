import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.BaseChange
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.TensorProduct
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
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
import Mathlib.Algebra.Lie.TensorProduct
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
import Mathlib.Analysis.Normed.Field.Dense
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
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.TensorProduct
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_TensorProduct_isDomain_and_isIntegrallyClosed_of_isField_of_isSeparable

open scoped TensorProduct

universe u

set_option maxHeartbeats 3200000
set_option synthInstance.maxHeartbeats 400000

namespace Algebra p2m_export "Algebra" "coe_lmul_eq_mul trace self_mem_adjoin_singleton TensorProduct.basis_apply trace_apply TensorProduct.includeRight TensorProduct.tmul_mul_tmul algebraMap discr_def FormallyUnramified.isSeparable FormallyUnramified traceMatrix_apply adjoin_le traceForm_apply discr_mul_isIntegral_mem_adjoin TensorProduct.comm IsIntegral.isIntegral TensorProduct.algebraMap_apply TensorProduct.tmul_pow algebraMap_self TensorProduct.basis FormallyUnramified.of_isSeparable discr_not_zero_of_basis smul_def adjoin discr id lmul restrictScalars TensorProduct.map TensorProduct.one_def commutes'" end Algebra
p2m_open_scoped "Algebra" in

theorem Algebra.trace_one_tmul_eq_algebraMap_trace {R A B : Type*} [CommRing R] [CommRing A] [Algebra R A]
    [CommRing B] [Algebra R B] [Module.Free R B] [Module.Finite R B] (x : B) :
    Algebra.trace A (A ⊗[R] B) ((1 : A) ⊗ₜ[R] x) = algebraMap R A (Algebra.trace R B x) := by
  rw [Algebra.trace_apply, Algebra.trace_apply, ← LinearMap.trace_baseChange ((Algebra.lmul R B) x) A]
  congr 1
  refine LinearMap.ext fun z => ?_
  induction z using TensorProduct.induction_on with
  | zero => simp
  | tmul a b =>
    simp only [LinearMap.baseChange_tmul, Algebra.coe_lmul_eq_mul, LinearMap.mul_apply',
      Algebra.TensorProduct.tmul_mul_tmul, one_mul]
  | add x y hx hy => simp only [map_add, hx, hy]

namespace Algebra p2m_export "Algebra" "coe_lmul_eq_mul trace self_mem_adjoin_singleton TensorProduct.basis_apply trace_apply TensorProduct.includeRight TensorProduct.tmul_mul_tmul algebraMap discr_def FormallyUnramified.isSeparable FormallyUnramified traceMatrix_apply adjoin_le traceForm_apply discr_mul_isIntegral_mem_adjoin TensorProduct.comm IsIntegral.isIntegral TensorProduct.algebraMap_apply TensorProduct.tmul_pow algebraMap_self TensorProduct.basis FormallyUnramified.of_isSeparable discr_not_zero_of_basis smul_def adjoin discr id lmul restrictScalars TensorProduct.map TensorProduct.one_def commutes'" namespace TensorProduct p2m_export "Algebra.TensorProduct" "basis_apply includeRight tmul_mul_tmul congr lift rTensor algebraMap_apply tmul_pow basis map ext one_def" end Algebra.TensorProduct
p2m_open_scoped "Algebra Algebra.TensorProduct" in

theorem Algebra.TensorProduct.isDomain_and_isIntegrallyClosed_of_isField_of_isSeparable
    {k₀ S F L : Type u} [Field k₀] [CommRing S] [IsDomain S] [IsIntegrallyClosed S] [Algebra k₀ S]
    [Field F] [Algebra k₀ F] [Algebra S F] [IsScalarTower k₀ S F] [IsFractionRing S F]
    [Field L] [Algebra k₀ L] [FiniteDimensional k₀ L] [Algebra.IsSeparable k₀ L]
    (hF : IsField (F ⊗[k₀] L)) :
    IsDomain (L ⊗[k₀] S) ∧ IsIntegrallyClosed (L ⊗[k₀] S) := by
  classical
  let pb := Field.powerBasisOfFiniteOfSeparable k₀ L
  have hd0 : Algebra.discr k₀ ⇑pb.basis ≠ 0 := Algebra.discr_not_zero_of_basis k₀ pb.basis
  have hint : IsIntegral S ((1 : F) ⊗ₜ[k₀] pb.gen) := by
    have h1 : IsIntegral k₀ ((1 : F) ⊗ₜ[k₀] pb.gen) :=
      (Algebra.IsIntegral.isIntegral (R := k₀) pb.gen).map
        (Algebra.TensorProduct.includeRight : L →ₐ[k₀] F ⊗[k₀] L)
    exact h1.tower_top

  have hclos : ∀ z : F ⊗[k₀] L, IsIntegral S z →
      z ∈ Algebra.adjoin S {(1 : F) ⊗ₜ[k₀] pb.gen} := by
    letI : Field (F ⊗[k₀] L) := hF.toField
    haveI : Algebra.FormallyUnramified k₀ L := Algebra.FormallyUnramified.of_isSeparable k₀ L
    haveI : Algebra.IsSeparable F (F ⊗[k₀] L) :=
      Algebra.FormallyUnramified.isSeparable F (F ⊗[k₀] L)

    let bE := Algebra.TensorProduct.basis F pb.basis
    have hb : ∀ i, bE i = (1 : F) ⊗ₜ[k₀] pb.basis i := fun i => Algebra.TensorProduct.basis_apply _ _
    let pbE : PowerBasis F (F ⊗[k₀] L) :=
      { gen := (1 : F) ⊗ₜ pb.gen, dim := pb.dim, basis := bE,
        basis_eq_pow := fun i => by
          rw [hb, pb.basis_eq_pow, Algebra.TensorProduct.tmul_pow, one_pow] }
    have hgen : pbE.gen = (1 : F) ⊗ₜ[k₀] pb.gen := rfl
    have hint' : IsIntegral S pbE.gen := hint
    have key : ∀ z : F ⊗[k₀] L, IsIntegral S z →
        Algebra.discr F (⇑pbE.basis) • z ∈ Algebra.adjoin S {pbE.gen} :=
      fun z hz => Algebra.discr_mul_isIntegral_mem_adjoin F hint' hz

    have hdisc : Algebra.discr F (⇑pbE.basis) = algebraMap k₀ F (Algebra.discr k₀ ⇑pb.basis) := by
      rw [Algebra.discr_def, Algebra.discr_def, RingHom.map_det]
      congr 1
      ext i j
      rw [RingHom.mapMatrix_apply, Matrix.map_apply, Algebra.traceMatrix_apply,
        Algebra.traceMatrix_apply, Algebra.traceForm_apply, Algebra.traceForm_apply]
      have hbb : pbE.basis i * pbE.basis j = (1 : F) ⊗ₜ[k₀] (pb.basis i * pb.basis j) := by
        show bE i * bE j = _
        rw [hb, hb, Algebra.TensorProduct.tmul_mul_tmul, one_mul]
      rw [hbb]
      exact Algebra.trace_one_tmul_eq_algebraMap_trace _
    intro z hz
    have h1 := key z hz
    rw [hdisc, Algebra.smul_def, hgen] at h1
    have h2 : algebraMap F (F ⊗[k₀] L) (algebraMap k₀ F (Algebra.discr k₀ ⇑pb.basis)) =
        algebraMap S (F ⊗[k₀] L) (algebraMap k₀ S (Algebra.discr k₀ ⇑pb.basis)) := by
      rw [← IsScalarTower.algebraMap_apply, ← IsScalarTower.algebraMap_apply]
    have h3 : z = algebraMap S (F ⊗[k₀] L) (algebraMap k₀ S (Algebra.discr k₀ ⇑pb.basis)⁻¹) *
        (algebraMap F (F ⊗[k₀] L) (algebraMap k₀ F (Algebra.discr k₀ ⇑pb.basis)) * z) := by
      rw [h2, ← mul_assoc, ← map_mul, ← map_mul, inv_mul_cancel₀ hd0, map_one, map_one, one_mul]
    rw [h3]
    exact Subalgebra.mul_mem _ (Subalgebra.algebraMap_mem _ _) h1

  haveI : IsDomain (F ⊗[k₀] L) := by
    letI : Field (F ⊗[k₀] L) := hF.toField
    infer_instance
  set C : Subalgebra S (F ⊗[k₀] L) := Algebra.adjoin S {(1 : F) ⊗ₜ[k₀] pb.gen} with hCdef

  have hCfg : (Subalgebra.toSubmodule C).FG :=
    fg_adjoin_of_finite (Set.finite_singleton _) (fun x hx => by
      rw [Set.mem_singleton_iff] at hx
      rw [hx]
      exact hint)
  haveI : Algebra.IsIntegral S C := ⟨fun c =>
    (isIntegral_algHom_iff C.val Subtype.val_injective).mp (IsIntegral.of_mem_of_fg C hCfg _ c.2)⟩

  have hIC : IsIntegrallyClosed C := by
    rw [isIntegrallyClosed_iff (FractionRing C)]
    intro x hx
    have hunit : ∀ y : nonZeroDivisors C, IsUnit (algebraMap C (F ⊗[k₀] L) y) := by
      intro y
      have hy0 : (algebraMap C (F ⊗[k₀] L) y) ≠ 0 := by
        intro h
        exact nonZeroDivisors.ne_zero y.2 (Subtype.ext h)
      obtain ⟨b, hb⟩ := hF.mul_inv_cancel hy0
      exact IsUnit.of_mul_eq_one b hb
    let φ : FractionRing C →ₐ[C] F ⊗[k₀] L :=
      { toRingHom := IsLocalization.lift (M := nonZeroDivisors C) hunit
        commutes' := fun a => IsLocalization.lift_eq hunit a }
    have hφ : ∀ a : C, φ (algebraMap C (FractionRing C) a) = (a : F ⊗[k₀] L) :=
      fun a => IsLocalization.lift_eq hunit a
    have hx' : IsIntegral C (φ x) := hx.map φ
    have hxS : IsIntegral S (φ x) := isIntegral_trans _ hx'
    have hmem : φ x ∈ C := hclos _ hxS
    refine ⟨⟨φ x, hmem⟩, ?_⟩
    apply (φ : FractionRing C →+* F ⊗[k₀] L).injective
    exact hφ _

  let f₀ : S →ₐ[k₀] F := IsScalarTower.toAlgHom k₀ S F
  let ψ₀ : S ⊗[k₀] L →ₐ[k₀] F ⊗[k₀] L := Algebra.TensorProduct.map f₀ (AlgHom.id k₀ L)
  have hinjSF : Function.Injective (algebraMap S F) := IsFractionRing.injective S F
  have hψ₀ : Function.Injective ψ₀ := by
    have h1 := Module.Flat.rTensor_preserves_injective_linearMap (M := L) f₀.toLinearMap hinjSF
    have h2 : ∀ x, ψ₀ x = LinearMap.rTensor L f₀.toLinearMap x := by
      intro x
      induction x using TensorProduct.induction_on with
      | zero => simp [ψ₀]
      | tmul a b => simp [ψ₀]
      | add x y hx hy => simp only [map_add, hx, hy]
    intro x y hxy
    apply h1
    rw [← h2, ← h2, hxy]
  let ψ : L ⊗[k₀] S →ₐ[k₀] F ⊗[k₀] L :=
    ψ₀.comp (Algebra.TensorProduct.comm k₀ L S : L ⊗[k₀] S →ₐ[k₀] S ⊗[k₀] L)
  have hψ : Function.Injective ψ := hψ₀.comp (Algebra.TensorProduct.comm k₀ L S).injective
  have hψt : ∀ (l : L) (s : S), ψ (l ⊗ₜ s) = algebraMap S F s ⊗ₜ l := by
    intro l s
    simp [ψ, ψ₀, f₀]
  have hψt' : ∀ (l : L) (s : S), ψ (l ⊗ₜ s) =
      algebraMap S (F ⊗[k₀] L) s * ((1 : F) ⊗ₜ[k₀] l) := by
    intro l s
    rw [hψt, IsScalarTower.algebraMap_apply S F (F ⊗[k₀] L), Algebra.TensorProduct.algebraMap_apply,
      Algebra.algebraMap_self, RingHom.id_apply, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]

  have h1L : ∀ l : L, (1 : F) ⊗ₜ[k₀] l ∈ C := by
    intro l
    obtain ⟨q, hq⟩ := pb.exists_eq_aeval' l
    have : (1 : F) ⊗ₜ[k₀] l = Polynomial.aeval ((1 : F) ⊗ₜ[k₀] pb.gen) q := by
      rw [hq]
      exact (Polynomial.aeval_algHom_apply
        (Algebra.TensorProduct.includeRight : L →ₐ[k₀] F ⊗[k₀] L) pb.gen q).symm
    rw [this]
    have hθC : (1 : F) ⊗ₜ[k₀] pb.gen ∈ C.restrictScalars k₀ :=
      (Subalgebra.mem_restrictScalars k₀).mpr (Algebra.self_mem_adjoin_singleton S _)
    have hle : Algebra.adjoin k₀ {(1 : F) ⊗ₜ[k₀] pb.gen} ≤ C.restrictScalars k₀ :=
      Algebra.adjoin_le (Set.singleton_subset_iff.mpr hθC)
    exact (Subalgebra.mem_restrictScalars k₀).mp (hle (Polynomial.aeval_mem_adjoin_singleton k₀ _))
  have hψC : ∀ y, ψ y ∈ C := by
    intro y
    induction y using TensorProduct.induction_on with
    | zero => rw [map_zero]; exact C.zero_mem
    | tmul l s => rw [hψt']; exact C.mul_mem (C.algebraMap_mem s) (h1L l)
    | add x y hx hy => rw [map_add]; exact C.add_mem hx hy

  let Rψ : Subalgebra S (F ⊗[k₀] L) :=
    { carrier := Set.range ψ
      mul_mem' := by
        rintro _ _ ⟨x, rfl⟩ ⟨y, rfl⟩
        exact ⟨x * y, map_mul ψ x y⟩
      one_mem' := ⟨1, map_one ψ⟩
      add_mem' := by
        rintro _ _ ⟨x, rfl⟩ ⟨y, rfl⟩
        exact ⟨x + y, map_add ψ x y⟩
      zero_mem' := ⟨0, map_zero ψ⟩
      algebraMap_mem' := fun s => ⟨(1 : L) ⊗ₜ s, by
        rw [hψt', ← Algebra.TensorProduct.one_def, mul_one]⟩ }
  have hCψ : C ≤ Rψ := by
    refine Algebra.adjoin_le (Set.singleton_subset_iff.mpr ?_)
    refine ⟨pb.gen ⊗ₜ (1 : S), ?_⟩
    rw [hψt', map_one, one_mul]

  let ψC : L ⊗[k₀] S →+* C := (ψ : L ⊗[k₀] S →+* F ⊗[k₀] L).codRestrict C hψC
  have hψCb : Function.Bijective ψC := by
    refine ⟨fun x y hxy => hψ (congrArg Subtype.val hxy), fun c => ?_⟩
    obtain ⟨y, hy⟩ := hCψ c.2
    exact ⟨y, Subtype.ext hy⟩
  let e : L ⊗[k₀] S ≃+* C := RingEquiv.ofBijective ψC hψCb
  haveI : IsIntegrallyClosed C := hIC
  exact ⟨Function.Injective.isDomain (ψ : L ⊗[k₀] S →+* F ⊗[k₀] L) hψ,
    IsIntegrallyClosed.of_equiv e.symm⟩

theorem solution
    {k₀ S F L : Type u} [Field k₀] [CommRing S] [IsDomain S] [IsIntegrallyClosed S] [Algebra k₀ S]
    [Field F] [Algebra k₀ F] [Algebra S F] [IsScalarTower k₀ S F] [IsFractionRing S F]
    [Field L] [Algebra k₀ L] [FiniteDimensional k₀ L] [Algebra.IsSeparable k₀ L]
    (hF : IsField (F ⊗[k₀] L)) :
    IsDomain (L ⊗[k₀] S) ∧ IsIntegrallyClosed (L ⊗[k₀] S) :=
  Algebra.TensorProduct.isDomain_and_isIntegrallyClosed_of_isField_of_isSeparable hF

end S_Algebra_TensorProduct_isDomain_and_isIntegrallyClosed_of_isField_of_isSeparable
end P2MW

-- merged from Theorems/Thm_Algebra_TensorProduct_isDomain_and_isIntegrallyClosed_of_isField_of_isSeparable.lean
section
open scoped TensorProduct

universe u

theorem Algebra.TensorProduct.isDomain_and_isIntegrallyClosed_of_isField_of_isSeparable
    {k₀ S F L : Type u} [Field k₀] [CommRing S] [IsDomain S] [IsIntegrallyClosed S] [Algebra k₀ S]
    [Field F] [Algebra k₀ F] [Algebra S F] [IsScalarTower k₀ S F] [IsFractionRing S F]
    [Field L] [Algebra k₀ L] [FiniteDimensional k₀ L] [Algebra.IsSeparable k₀ L]
    (hF : IsField (F ⊗[k₀] L)) :
    IsDomain (L ⊗[k₀] S) ∧ IsIntegrallyClosed (L ⊗[k₀] S) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_TensorProduct_isDomain_and_isIntegrallyClosed_of_isField_of_isSeparable.solution

end
