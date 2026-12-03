import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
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
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Morphisms.FiniteType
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
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_HopfAlgebra_antipode_finitePartIdempotent
set_option maxHeartbeats 1600000

open scoped TensorProduct

open IsLocalRing

namespace FinitePart

section Away
variable {H : Type*} [CommRing H]

theorem algebraMap_eq_one_of_isIdempotentElem {e : H} (he : IsIdempotentElem e)
    (L : Type*) [CommRing L] [Algebra H L] [IsLocalization.Away e L] : algebraMap H L e = 1 := by
  have hu : IsUnit (algebraMap H L e) := IsLocalization.Away.algebraMap_isUnit e
  apply hu.mul_left_cancel
  rw [← map_mul, he.eq, mul_one]

theorem algebraMap_surjective_of_isIdempotentElem {e : H} (he : IsIdempotentElem e)
    (L : Type*) [CommRing L] [Algebra H L] [IsLocalization.Away e L] : Function.Surjective (algebraMap H L) := by
  intro x
  obtain ⟨⟨r, s⟩, rfl⟩ := IsLocalization.mk'_surjective (Submonoid.powers e) x
  refine ⟨r, ?_⟩
  obtain ⟨n, hn⟩ := s.2
  symm
  rw [IsLocalization.mk'_eq_iff_eq_mul, ← hn, map_pow, algebraMap_eq_one_of_isIdempotentElem he L, one_pow, mul_one]

theorem eq_zero_of_subsingleton_away {g : H} (hg : IsIdempotentElem g)
    (L : Type*) [CommRing L] [Algebra H L] [IsLocalization.Away g L] [Subsingleton L] : g = 0 := by
  have h : algebraMap H L 1 = algebraMap H L 0 := Subsingleton.elim _ _
  obtain ⟨⟨c, n, rfl⟩, hc⟩ := (IsLocalization.eq_iff_exists (Submonoid.powers g) L).1 h
  simp only [mul_one, mul_zero] at hc

  rcases n with _ | n
  · rw [pow_zero] at hc
    rw [← mul_one g, hc, mul_zero]
  · rw [← hg.pow_succ_eq n, hc]

end Away

section Local
variable {R : Type*} [CommRing R] [IsLocalRing R] {H : Type*} [CommRing H] [Algebra R H]

theorem mul_eq_zero_of_finite_away_of_map_maximalIdeal_eq_top {e f : H}
    (he : IsIdempotentElem e) (hf : IsIdempotentElem f)
    (hfin : Module.Finite R (Localization.Away e))
    (hgen : Ideal.map (algebraMap R (Localization.Away f)) (maximalIdeal R) = ⊤) : e * f = 0 := by
  have hg : IsIdempotentElem (e * f) := he.mul hf
  let L := Localization.Away (e * f)

  have hue : IsUnit (algebraMap H L e) := by
    have h := IsLocalization.Away.algebraMap_isUnit (S := L) (e * f)
    rw [map_mul] at h
    exact isUnit_of_mul_isUnit_left h
  have huf : IsUnit (algebraMap H L f) := by
    have h := IsLocalization.Away.algebraMap_isUnit (S := L) (e * f)
    rw [map_mul] at h
    exact isUnit_of_mul_isUnit_right h

  let φe : Localization.Away e →+* L := IsLocalization.Away.lift e hue
  let φf : Localization.Away f →+* L := IsLocalization.Away.lift f huf
  have hφe : ∀ h : H, φe (algebraMap H _ h) = algebraMap H L h := fun h => IsLocalization.Away.lift_eq e hue h
  have hφf : ∀ h : H, φf (algebraMap H _ h) = algebraMap H L h := fun h => IsLocalization.Away.lift_eq f huf h
  have hφeR : ∀ r : R, φe (algebraMap R _ r) = algebraMap R L r := fun r => by
    rw [IsScalarTower.algebraMap_apply R H (Localization.Away e), hφe, ← IsScalarTower.algebraMap_apply]
  have hφfR : ∀ r : R, φf (algebraMap R _ r) = algebraMap R L r := fun r => by
    rw [IsScalarTower.algebraMap_apply R H (Localization.Away f), hφf, ← IsScalarTower.algebraMap_apply]

  let ψ : Localization.Away e →ₗ[R] L :=
    { toFun := φe
      map_add' := fun x y => map_add φe x y
      map_smul' := fun r x => by
        simp only [Algebra.smul_def, map_mul, hφeR, RingHom.id_apply] }
  have hψ : Function.Surjective ψ := by
    intro x
    obtain ⟨h, rfl⟩ := algebraMap_surjective_of_isIdempotentElem hg L x
    exact ⟨algebraMap H _ h, hφe h⟩
  haveI : Module.Finite R L := Module.Finite.of_surjective ψ hψ

  have hgenL : Ideal.map (algebraMap R L) (maximalIdeal R) = ⊤ := by
    have h1 : Ideal.map φf (Ideal.map (algebraMap R (Localization.Away f)) (maximalIdeal R)) = ⊤ := by
      rw [hgen, Ideal.map_top]
    rw [Ideal.map_map] at h1
    have h2 : φf.comp (algebraMap R (Localization.Away f)) = algebraMap R L := RingHom.ext hφfR
    rwa [h2] at h1
  have htop : (⊤ : Submodule R L) ≤ maximalIdeal R • (⊤ : Submodule R L) := by
    rw [Ideal.smul_top_eq_map, hgenL]
    intro x _
    trivial

  have hbot : (⊤ : Submodule R L) = ⊥ :=
    Submodule.eq_bot_of_le_smul_of_le_jacobson_bot (maximalIdeal R) ⊤ Module.Finite.fg_top htop
      (maximalIdeal_le_jacobson ⊥)
  haveI : Subsingleton L := by
    refine ⟨fun x y => ?_⟩
    have hx : x ∈ (⊤ : Submodule R L) := trivial
    have hy : y ∈ (⊤ : Submodule R L) := trivial
    rw [hbot, Submodule.mem_bot] at hx hy
    rw [hx, hy]
  exact eq_zero_of_subsingleton_away hg L

theorem finitePartIdempotent_unique (e e' : H) (he : IsIdempotentElem e) (he' : IsIdempotentElem e')
    (hfin : Module.Finite R (Localization.Away e)) (hfin' : Module.Finite R (Localization.Away e'))
    (hgen : Ideal.map (algebraMap R (Localization.Away (1 - e))) (maximalIdeal R) = ⊤)
    (hgen' : Ideal.map (algebraMap R (Localization.Away (1 - e'))) (maximalIdeal R) = ⊤) :
    e = e' := by
  have h1 : e * (1 - e') = 0 :=
    mul_eq_zero_of_finite_away_of_map_maximalIdeal_eq_top he he'.one_sub hfin hgen'
  have h2 : e' * (1 - e) = 0 :=
    mul_eq_zero_of_finite_away_of_map_maximalIdeal_eq_top he' he.one_sub hfin' hgen
  have h1' : e = e * e' := by
    have := h1; rw [mul_sub, mul_one, sub_eq_zero] at this; exact this
  have h2' : e' = e' * e := by
    have := h2; rw [mul_sub, mul_one, sub_eq_zero] at this; exact this
  rw [h1', mul_comm, ← h2']

end Local

end FinitePart

section Counit
open IsLocalRing
variable {R : Type*} [CommRing R] [IsLocalRing R] {H : Type*} [CommRing H] [HopfAlgebra R H]

end Counit

section MapAlong
open IsLocalRing
variable {R : Type*} [CommRing R] {H H' : Type*} [CommRing H] [CommRing H'] [Algebra R H] [Algebra R H']

noncomputable def FinitePart.awayMapAlong (φ : H →ₐ[R] H') (g : H) :
    Localization.Away g →+* Localization.Away (φ g) :=
  IsLocalization.Away.lift g
    (g := ((algebraMap H' (Localization.Away (φ g))).comp (φ : H →+* H')))
    (by
      rw [RingHom.comp_apply]
      exact IsLocalization.Away.algebraMap_isUnit (φ g))

theorem FinitePart.awayMapAlong_algebraMap (φ : H →ₐ[R] H') (g : H) (h : H) :
    FinitePart.awayMapAlong φ g (algebraMap H _ h) = algebraMap H' _ (φ h) :=
  IsLocalization.Away.lift_eq g _ h

theorem FinitePart.awayMapAlong_algebraMap_base (φ : H →ₐ[R] H') (g : H) (r : R) :
    FinitePart.awayMapAlong φ g (algebraMap R _ r) = algebraMap R _ r := by
  rw [IsScalarTower.algebraMap_apply R H (Localization.Away g), FinitePart.awayMapAlong_algebraMap, AlgHom.commutes,
    ← IsScalarTower.algebraMap_apply]

theorem FinitePart.finite_away_map (φ : H →ₐ[R] H') (hφ : Function.Surjective φ) {g : H}
    (hg : IsIdempotentElem g) (hfin : Module.Finite R (Localization.Away g)) :
    Module.Finite R (Localization.Away (φ g)) := by
  let ψ : Localization.Away g →ₗ[R] Localization.Away (φ g) :=
    { toFun := FinitePart.awayMapAlong φ g
      map_add' := fun x y => map_add _ x y
      map_smul' := fun r x => by
        simp only [Algebra.smul_def, map_mul, FinitePart.awayMapAlong_algebraMap_base, RingHom.id_apply] }
  refine Module.Finite.of_surjective ψ fun x => ?_
  obtain ⟨h', rfl⟩ := FinitePart.algebraMap_surjective_of_isIdempotentElem (hg.map φ) (Localization.Away (φ g)) x
  obtain ⟨h, rfl⟩ := hφ h'
  exact ⟨algebraMap H _ h, FinitePart.awayMapAlong_algebraMap φ g h⟩

theorem FinitePart.map_maximalIdeal_away_map [IsLocalRing R] (φ : H →ₐ[R] H') (g : H)
    (hgen : Ideal.map (algebraMap R (Localization.Away g)) (maximalIdeal R) = ⊤) :
    Ideal.map (algebraMap R (Localization.Away (φ g))) (maximalIdeal R) = ⊤ := by
  have h1 : Ideal.map (FinitePart.awayMapAlong φ g) (Ideal.map (algebraMap R (Localization.Away g)) (maximalIdeal R)) = ⊤ := by
    rw [hgen, Ideal.map_top]
  rwa [Ideal.map_map, show (FinitePart.awayMapAlong φ g).comp (algebraMap R (Localization.Away g))
      = algebraMap R (Localization.Away (φ g)) from RingHom.ext (FinitePart.awayMapAlong_algebraMap_base φ g)] at h1

end MapAlong

section Antipode
open IsLocalRing HopfAlgebra

variable {R : Type*} [CommRing R] {H : Type*} [CommRing H] [HopfAlgebra R H]

noncomputable def FinitePart.antipodeAlgHom : H →ₐ[R] H :=
  AlgHom.ofLinearMap (HopfAlgebraStruct.antipode R) antipode_one (fun a b => by rw [antipode_mul, mul_comm])

@[scoped simp] theorem FinitePart.antipodeAlgHom_apply (a : H) :
    FinitePart.antipodeAlgHom (R := R) a = HopfAlgebraStruct.antipode R a := rfl

p2m_reactivate "P2MW.S_HopfAlgebra_antipode_finitePartIdempotent.FinitePart"

theorem FinitePart.lift_eq_mul'_map (f g : H →ₐ[R] H) (z : H ⊗[R] H) :
    Algebra.TensorProduct.lift f g (fun _ _ => Commute.all _ _) z
      = LinearMap.mul' R H (TensorProduct.map f.toLinearMap g.toLinearMap z) := by
  induction z using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | tmul x y => rw [Algebra.TensorProduct.lift_tmul, TensorProduct.map_tmul, LinearMap.mul'_apply]; rfl
  | add x y hx hy => rw [map_add, map_add, map_add, hx, hy]

theorem FinitePart.toConv_id_mul_toConv_antipode :
    WithConv.toConv (AlgHom.id R H) * WithConv.toConv (FinitePart.antipodeAlgHom (R := R) (H := H)) = 1 := by
  apply WithConv.ext
  apply AlgHom.ext
  intro a
  rw [AlgHom.convMul_apply, WithConv.ofConv_toConv, WithConv.ofConv_toConv, AlgHom.convOne_apply,
    FinitePart.lift_eq_mul'_map]
  have : TensorProduct.map (AlgHom.id R H).toLinearMap (FinitePart.antipodeAlgHom (R := R) (H := H)).toLinearMap
      = LinearMap.lTensor H (HopfAlgebraStruct.antipode R) := by
    apply TensorProduct.ext'
    intro x y
    rfl
  rw [this]
  exact HopfAlgebra.mul_antipode_lTensor_comul_apply (R := R) a

theorem FinitePart.toConv_antipode_mul_toConv_antipode_comp :
    WithConv.toConv (FinitePart.antipodeAlgHom (R := R) (H := H))
      * WithConv.toConv ((FinitePart.antipodeAlgHom (R := R) (H := H)).comp FinitePart.antipodeAlgHom) = 1 := by
  apply WithConv.ext
  apply AlgHom.ext
  intro a
  rw [AlgHom.convMul_apply, WithConv.ofConv_toConv, WithConv.ofConv_toConv, AlgHom.convOne_apply]
  have key : ∀ z : H ⊗[R] H,
      Algebra.TensorProduct.lift (FinitePart.antipodeAlgHom (R := R) (H := H))
          ((FinitePart.antipodeAlgHom (R := R) (H := H)).comp FinitePart.antipodeAlgHom) (fun _ _ => Commute.all _ _) z
        = FinitePart.antipodeAlgHom (R := R)
          (Algebra.TensorProduct.lift (AlgHom.id R H) FinitePart.antipodeAlgHom (fun _ _ => Commute.all _ _) z) := by
    intro z
    induction z using TensorProduct.induction_on with
    | zero => simp only [map_zero]
    | tmul x y => rw [Algebra.TensorProduct.lift_tmul, Algebra.TensorProduct.lift_tmul, map_mul]; rfl
    | add x y hx hy => rw [map_add, map_add, map_add, hx, hy]
  rw [key]
  have h1 := FinitePart.toConv_id_mul_toConv_antipode (R := R) (H := H)
  have h1a := congrArg (fun ψ : WithConv (H →ₐ[R] H) => ψ.ofConv a) h1
  rw [AlgHom.convMul_apply, WithConv.ofConv_toConv, WithConv.ofConv_toConv, AlgHom.convOne_apply] at h1a
  rw [h1a, AlgHom.commutes]

theorem FinitePart.antipode_antipode (a : H) :
    HopfAlgebraStruct.antipode R (HopfAlgebraStruct.antipode R a) = a := by
  have h1 := FinitePart.toConv_id_mul_toConv_antipode (R := R) (H := H)
  have h2 := FinitePart.toConv_antipode_mul_toConv_antipode_comp (R := R) (H := H)
  have h3 : WithConv.toConv ((FinitePart.antipodeAlgHom (R := R) (H := H)).comp FinitePart.antipodeAlgHom)
      = WithConv.toConv (AlgHom.id R H) := by
    calc WithConv.toConv ((FinitePart.antipodeAlgHom (R := R) (H := H)).comp FinitePart.antipodeAlgHom)
        = (WithConv.toConv (AlgHom.id R H) * WithConv.toConv (FinitePart.antipodeAlgHom (R := R) (H := H)))
            * WithConv.toConv ((FinitePart.antipodeAlgHom (R := R) (H := H)).comp FinitePart.antipodeAlgHom) := by
          rw [h1, one_mul]
      _ = WithConv.toConv (AlgHom.id R H) := by rw [mul_assoc, h2, mul_one]
  have h4 := congrArg (fun ψ : WithConv (H →ₐ[R] H) => ψ.ofConv a) h3
  simpa using h4

theorem FinitePart.antipode_surjective : Function.Surjective (HopfAlgebraStruct.antipode R (A := H)) :=
  fun a => ⟨HopfAlgebraStruct.antipode R a, FinitePart.antipode_antipode a⟩

variable [IsLocalRing R]

theorem FinitePart.antipode_eq_self {e : H} (he : IsIdempotentElem e)
    (hfin : Module.Finite R (Localization.Away e))
    (hgen : Ideal.map (algebraMap R (Localization.Away (1 - e))) (maximalIdeal R) = ⊤) :
    HopfAlgebraStruct.antipode R e = e := by
  let S : H →ₐ[R] H := FinitePart.antipodeAlgHom
  have hS : Function.Surjective S := FinitePart.antipode_surjective
  have h1 : Module.Finite R (Localization.Away (S e)) := FinitePart.finite_away_map S hS he hfin
  have h2 : Ideal.map (algebraMap R (Localization.Away (1 - S e))) (maximalIdeal R) = ⊤ := by
    have := FinitePart.map_maximalIdeal_away_map S (1 - e) hgen
    rwa [map_sub, map_one] at this
  exact FinitePart.finitePartIdempotent_unique _ _ (he.map S) he h1 hfin h2 hgen

end Antipode
p2m_reactivate "P2MW.S_HopfAlgebra_antipode_finitePartIdempotent.FinitePart"

section Galois
open HopfAlgebra

variable {R : Type*} [CommRing R] {H : Type*} [CommRing H] [HopfAlgebra R H]

namespace FinitePart

local notation "L" => (Algebra.TensorProduct.includeLeft : H →ₐ[R] H ⊗[R] H)
local notation "Rg" => (Algebra.TensorProduct.includeRight : H →ₐ[R] H ⊗[R] H)
local notation "Sₐ" => (FinitePart.antipodeAlgHom (R := R) (H := H))

end FinitePart
p2m_reactivate "P2MW.S_HopfAlgebra_antipode_finitePartIdempotent.FinitePart"
end Galois
p2m_reactivate "P2MW.S_HopfAlgebra_antipode_finitePartIdempotent.FinitePart"

section DeltaMain
open IsLocalRing HopfAlgebra

namespace FinitePart

variable {R : Type*} [CommRing R]

variable {H : Type*} [CommRing H]

end FinitePart
p2m_reactivate "P2MW.S_HopfAlgebra_antipode_finitePartIdempotent.FinitePart"
end DeltaMain
p2m_reactivate "P2MW.S_HopfAlgebra_antipode_finitePartIdempotent.FinitePart"

section DeltaCard
open IsLocalRing HopfAlgebra

namespace FinitePart
variable {R : Type*} [CommRing R] [IsLocalRing R] {H : Type*} [CommRing H] [HopfAlgebra R H]

local notation "L" => (Algebra.TensorProduct.includeLeft : H →ₐ[R] H ⊗[R] H)
local notation "Rg" => (Algebra.TensorProduct.includeRight : H →ₐ[R] H ⊗[R] H)

end FinitePart
p2m_reactivate "P2MW.S_HopfAlgebra_antipode_finitePartIdempotent.FinitePart"
end DeltaCard
p2m_reactivate "P2MW.S_HopfAlgebra_antipode_finitePartIdempotent.FinitePart"

theorem solution
    (R : Type*) [CommRing R] [IsLocalRing R] (H : Type*) [CommRing H] [HopfAlgebra R H]
    (e : H) (he : IsIdempotentElem e)
    (hfin : Module.Finite R (Localization.Away e))
    (hgen : Ideal.map (algebraMap R (Localization.Away (1 - e))) (IsLocalRing.maximalIdeal R) = ⊤) :
    HopfAlgebra.antipode R e = e :=
  FinitePart.antipode_eq_self he hfin hgen

end S_HopfAlgebra_antipode_finitePartIdempotent
end P2MW

-- merged from Theorems/Thm_HopfAlgebra_antipode_finitePartIdempotent.lean
section
open scoped TensorProduct

theorem HopfAlgebra.antipode_finitePartIdempotent
    (R : Type*) [CommRing R] [IsLocalRing R] (H : Type*) [CommRing H] [HopfAlgebra R H]
    (e : H) (he : IsIdempotentElem e)
    (hfin : Module.Finite R (Localization.Away e))
    (hgen : Ideal.map (algebraMap R (Localization.Away (1 - e))) (IsLocalRing.maximalIdeal R) = ⊤) :
    HopfAlgebra.antipode R e = e := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_antipode_finitePartIdempotent.solution

end
