import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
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
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.FiniteType
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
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
import Mathlib.GroupTheory.Commutator.Finite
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

namespace P2MW.S_HopfAlgebra_formallyUnramified_of_ker_counit_eq_sq

universe u v

set_option autoImplicit false

open TensorProduct

namespace HopfAlgebra
p2m_export "HopfAlgebra" "sum_mul_antipode_eq_algebraMap_counit antipode_one antipode_mul sum_antipode_mul_eq_algebraMap_counit"
p2m_open "HopfAlgebra"

variable {R : Type u} [CommRing R] {H : Type v} [CommRing H] [HopfAlgebra R H]

noncomputable def antipodeAlgHom : H →ₐ[R] H :=
  AlgHom.ofLinearMap (antipode R (A := H)) antipode_one (fun a b => by rw [antipode_mul, mul_comm])

@[scoped simp] theorem antipodeAlgHom_apply (a : H) : antipodeAlgHom (R := R) a = antipode R a := rfl

noncomputable def shearRight : H →ₐ[R] H ⊗[R] H :=
  (Algebra.TensorProduct.map (antipodeAlgHom (R := R) (H := H)) (AlgHom.id R H)).comp
    (Bialgebra.comulAlgHom R H)

theorem shearRight_apply (b : H) {ιr : Type*} (r : Coalgebra.Repr R b ιr) :
    shearRight (R := R) b = ∑ i ∈ r.index, antipode R (r.left i) ⊗ₜ[R] r.right i := by
  change Algebra.TensorProduct.map (antipodeAlgHom (R := R) (H := H)) (AlgHom.id R H)
    (Coalgebra.comul (R := R) b) = _
  rw [← r.eq, map_sum]
  simp only [Algebra.TensorProduct.map_tmul, antipodeAlgHom_apply, AlgHom.id_apply]

noncomputable def shear : H ⊗[R] H →ₐ[R] H ⊗[R] H :=
  Algebra.TensorProduct.lift (Algebra.TensorProduct.includeLeft (S := R)) (shearRight (R := R))
    (fun _ _ => .all _ _)

theorem shear_tmul (a b : H) {ιr : Type*} (r : Coalgebra.Repr R b ιr) :
    shear (R := R) (a ⊗ₜ[R] b) = ∑ i ∈ r.index, (a * antipode R (r.left i)) ⊗ₜ[R] r.right i := by
  rw [shear, Algebra.TensorProduct.lift_tmul, shearRight_apply b r, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Algebra.TensorProduct.includeLeft_apply, Algebra.TensorProduct.tmul_mul_tmul, one_mul]

theorem lmul'_shear_one_tmul (b : H) :
    Algebra.TensorProduct.lmul' (S := H) R (shear (R := R) ((1 : H) ⊗ₜ[R] b)) =
      algebraMap R H (Coalgebra.counit b) := by
  rw [shear_tmul 1 b (Coalgebra.Repr.arbitrary R b), map_sum]
  simp only [one_mul, Algebra.TensorProduct.lmul'_apply_tmul]
  exact sum_antipode_mul_eq_algebraMap_counit _

theorem shear_comul (b : H) {ιr : Type*} (r : Coalgebra.Repr R b ιr) :
    ∑ i ∈ r.index, shear (R := R) (r.left i ⊗ₜ[R] r.right i) = (1 : H) ⊗ₜ[R] b := by

  let T : H ⊗[R] (H ⊗[R] H) →ₗ[R] H ⊗[R] H :=
    LinearMap.rTensor H (LinearMap.mul' R H ∘ₗ LinearMap.lTensor H (antipode R)) ∘ₗ
      (TensorProduct.assoc R H H H).symm.toLinearMap
  have hT : ∀ x y z : H, T (x ⊗ₜ[R] (y ⊗ₜ[R] z)) = (x * antipode R y) ⊗ₜ[R] z := fun x y z => by
    simp only [T, LinearMap.comp_apply, LinearEquiv.coe_coe, TensorProduct.assoc_symm_tmul,
      LinearMap.rTensor_tmul, LinearMap.lTensor_tmul, LinearMap.mul'_apply]
  let a₁ : ∀ i : ιr, Coalgebra.Repr R (r.left i) (H × H) := fun i => Coalgebra.Repr.arbitrary R _
  let a₂ : ∀ i : ιr, Coalgebra.Repr R (r.right i) (H × H) := fun i => Coalgebra.Repr.arbitrary R _
  have hco := congrArg T (Coalgebra.sum_tmul_tmul_eq r a₁ a₂)
  simp only [map_sum, hT] at hco

  have hleft : ∑ i ∈ r.index, ∑ j ∈ (a₁ i).index,
      ((a₁ i).left j * antipode R ((a₁ i).right j)) ⊗ₜ[R] r.right i = (1 : H) ⊗ₜ[R] b := by
    have h2 : ∑ i ∈ r.index, algebraMap R H (Coalgebra.counit (r.left i)) ⊗ₜ[R] r.right i
        = (1 : H) ⊗ₜ[R] b := by
      have h := congrArg (LinearMap.rTensor H (Algebra.linearMap R H)) (Coalgebra.sum_counit_tmul_eq r)
      simpa only [map_sum, LinearMap.rTensor_tmul, Algebra.linearMap_apply, map_one] using h
    rw [← h2]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← sum_tmul, sum_mul_antipode_eq_algebraMap_counit (a₁ i)]

  have hright : ∑ i ∈ r.index, ∑ j ∈ (a₂ i).index,
      (r.left i * antipode R ((a₂ i).left j)) ⊗ₜ[R] (a₂ i).right j =
        ∑ i ∈ r.index, shear (R := R) (r.left i ⊗ₜ[R] r.right i) := by
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [shear_tmul (r.left i) (r.right i) (a₂ i)]
  rw [← hright, ← hco, hleft]

theorem kaehlerDifferential_ideal_le_sq
    (hI : RingHom.ker (Bialgebra.counitAlgHom R H) = RingHom.ker (Bialgebra.counitAlgHom R H) ^ 2) :
    KaehlerDifferential.ideal R H ≤ KaehlerDifferential.ideal R H ^ 2 := by
  set I : Ideal H := RingHom.ker (Bialgebra.counitAlgHom R H) with hIdef

  set K : Ideal (H ⊗[R] H) := I.map (Algebra.TensorProduct.includeRight (R := R) (A := H) (B := H))
    with hK
  have hKsq : K = K ^ 2 := by
    rw [hK, ← Ideal.map_pow, ← hI]

  have hKJ : K.map (shear (R := R) (H := H)) ≤ KaehlerDifferential.ideal R H := by
    rw [Ideal.map_le_iff_le_comap, hK, Ideal.map_le_iff_le_comap]
    intro i hi
    rw [Ideal.mem_comap, Ideal.mem_comap, KaehlerDifferential.ideal, RingHom.mem_ker]
    change Algebra.TensorProduct.lmul' (S := H) R (shear (R := R) ((1 : H) ⊗ₜ[R] i)) = 0
    rw [lmul'_shear_one_tmul]
    have : Coalgebra.counit (R := R) i = 0 := by
      rwa [hIdef, RingHom.mem_ker, Bialgebra.counitAlgHom_apply] at hi
    rw [this, map_zero]

  have hgen : ∀ b : H, (1 : H) ⊗ₜ[R] b - b ⊗ₜ[R] 1 ∈ K.map (shear (R := R) (H := H)) := by
    intro b
    have r := Coalgebra.Repr.arbitrary R b

    have hpre : ∑ i ∈ r.index, r.left i ⊗ₜ[R] r.right i - b ⊗ₜ[R] (1 : H) ∈ K := by
      have h3 : ∑ i ∈ r.index, r.left i ⊗ₜ[R] algebraMap R H (Coalgebra.counit (r.right i))
          = b ⊗ₜ[R] (1 : H) := by
        have h := congrArg (LinearMap.lTensor H (Algebra.linearMap R H)) (Coalgebra.sum_tmul_counit_eq r)
        simpa only [map_sum, LinearMap.lTensor_tmul, Algebra.linearMap_apply, map_one] using h
      rw [← h3, ← Finset.sum_sub_distrib]
      refine Ideal.sum_mem _ fun i _ => ?_
      rw [← tmul_sub, show r.left i ⊗ₜ[R] (r.right i - algebraMap R H (Coalgebra.counit (r.right i)))
          = (r.left i ⊗ₜ[R] (1 : H)) * ((1 : H) ⊗ₜ[R] (r.right i - algebraMap R H (Coalgebra.counit (r.right i)))) by
            rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]]
      refine Ideal.mul_mem_left _ _ (Ideal.mem_map_of_mem _ ?_)
      rw [hIdef, RingHom.mem_ker, Bialgebra.counitAlgHom_apply, map_sub, Bialgebra.counit_algebraMap,
        sub_self]
    have himg := Ideal.mem_map_of_mem (shear (R := R) (H := H)) hpre
    rw [map_sub, map_sum, shear_comul b r, shear_tmul b 1 (Coalgebra.Repr.arbitrary R (1 : H))] at himg

    have hone : ∑ i ∈ (Coalgebra.Repr.arbitrary R (1 : H)).index,
        (b * antipode R ((Coalgebra.Repr.arbitrary R (1 : H)).left i)) ⊗ₜ[R]
          (Coalgebra.Repr.arbitrary R (1 : H)).right i = b ⊗ₜ[R] (1 : H) := by
      have := shear_tmul (R := R) b 1 (Coalgebra.Repr.arbitrary R (1 : H))
      rw [← this, shear, Algebra.TensorProduct.lift_tmul, map_one, mul_one,
        Algebra.TensorProduct.includeLeft_apply]
    rwa [hone] at himg

  have hJle : KaehlerDifferential.ideal R H ≤ K.map (shear (R := R) (H := H)) := by
    rw [← KaehlerDifferential.span_range_eq_ideal, Ideal.span_le]
    rintro _ ⟨b, rfl⟩
    exact hgen b
  calc KaehlerDifferential.ideal R H ≤ K.map (shear (R := R) (H := H)) := hJle
    _ = (K.map (shear (R := R) (H := H))) ^ 2 := by rw [← Ideal.map_pow, ← hKsq]
    _ ≤ KaehlerDifferential.ideal R H ^ 2 := Ideal.pow_right_mono hKJ 2

theorem subsingleton_kaehlerDifferential
    (hI : RingHom.ker (Bialgebra.counitAlgHom R H) = RingHom.ker (Bialgebra.counitAlgHom R H) ^ 2) :
    Subsingleton (Ω[H⁄R]) := by
  have hle := kaehlerDifferential_ideal_le_sq (R := R) (H := H) hI
  refine ⟨fun x y => ?_⟩
  obtain ⟨x, rfl⟩ := (KaehlerDifferential.ideal R H).toCotangent_surjective x
  obtain ⟨y, rfl⟩ := (KaehlerDifferential.ideal R H).toCotangent_surjective y
  rw [(Ideal.toCotangent_eq_zero _ _).2 (hle x.2), (Ideal.toCotangent_eq_zero _ _).2 (hle y.2)]

end HopfAlgebra
p2m_reactivate "P2MW.S_HopfAlgebra_formallyUnramified_of_ker_counit_eq_sq.HopfAlgebra"

theorem solution
    {R : Type u} [CommRing R] {H : Type v} [CommRing H] [HopfAlgebra R H]
    (hI : RingHom.ker (Bialgebra.counitAlgHom R H) = RingHom.ker (Bialgebra.counitAlgHom R H) ^ 2) :
    Algebra.FormallyUnramified R H := by
  haveI := HopfAlgebra.subsingleton_kaehlerDifferential (R := R) (H := H) hI
  exact (Algebra.formallyUnramified_iff R H).mpr ‹_›

end S_HopfAlgebra_formallyUnramified_of_ker_counit_eq_sq
end P2MW

-- merged from Theorems/Thm_HopfAlgebra_formallyUnramified_of_ker_counit_eq_sq.lean
section
set_option autoImplicit false

universe u v

theorem HopfAlgebra.formallyUnramified_of_ker_counit_eq_sq
    {R : Type u} [CommRing R] {H : Type v} [CommRing H] [HopfAlgebra R H]
    (hI : RingHom.ker (Bialgebra.counitAlgHom R H) = RingHom.ker (Bialgebra.counitAlgHom R H) ^ 2) :
    Algebra.FormallyUnramified R H := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_formallyUnramified_of_ker_counit_eq_sq.solution

end
