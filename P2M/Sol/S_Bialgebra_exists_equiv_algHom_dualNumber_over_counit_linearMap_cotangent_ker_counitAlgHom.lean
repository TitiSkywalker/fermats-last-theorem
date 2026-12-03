import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.GroupLike
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Domain
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Bialgebra_exists_equiv_algHom_dualNumber_over_counit_linearMap_cotangent_ker_counitAlgHom

set_option autoImplicit false

namespace B2TangentDictionary

open TrivSqZeroExt

section

variable (k : Type*) [CommRing k] (B : Type*) [CommRing B] [Bialgebra k B]

abbrev augIdeal : Ideal B := RingHom.ker (Bialgebra.counitAlgHom k B)

abbrev Tan : Type _ :=
  {D : B →ₐ[k] DualNumber k // ∀ b : B, TrivSqZeroExt.fst (D b) = Bialgebra.counitAlgHom k B b}

variable {k B}

lemma mem_augIdeal {b : B} : b ∈ augIdeal k B ↔ Bialgebra.counitAlgHom k B b = 0 := RingHom.mem_ker

def dLin (D : B →ₐ[k] DualNumber k) : B →ₗ[k] k :=
  (TrivSqZeroExt.sndHom k k).comp D.toLinearMap

@[scoped simp] lemma dLin_apply (D : B →ₐ[k] DualNumber k) (b : B) : dLin D b = TrivSqZeroExt.snd (D b) := rfl

def dI (D : B →ₐ[k] DualNumber k) : ↥(augIdeal k B) →ₗ[k] k :=
  (dLin D).comp ((augIdeal k B).subtype.restrictScalars k)

@[scoped simp] lemma dI_apply (D : B →ₐ[k] DualNumber k) (x : ↥(augIdeal k B)) :
    dI D x = TrivSqZeroExt.snd (D (x : B)) := rfl

lemma dI_mul (D : Tan k B) (x y : ↥(augIdeal k B)) : dI D.1 (x * y) = 0 := by
  have hx : Bialgebra.counitAlgHom k B (x : B) = 0 := mem_augIdeal.mp x.2
  have hy : Bialgebra.counitAlgHom k B (y : B) = 0 := mem_augIdeal.mp y.2
  rw [dI_apply]
  have : ((x * y : ↥(augIdeal k B)) : B) = (x : B) * (y : B) := rfl
  rw [this, map_mul, DualNumber.snd_mul, D.2, D.2, hx, hy, zero_mul, mul_zero, add_zero]

def gamma (D : Tan k B) : (augIdeal k B).Cotangent →ₗ[k] k :=
  Ideal.Cotangent.lift (dI D.1) (dI_mul D)

@[scoped simp] lemma gamma_toCotangent (D : Tan k B) (x : ↥(augIdeal k B)) :
    gamma D ((augIdeal k B).toCotangent x) = TrivSqZeroExt.snd (D.1 (x : B)) := by
  simp [gamma]

def proj : B →ₗ[k] ↥(augIdeal k B) where
  toFun b := ⟨b - algebraMap k B (Bialgebra.counitAlgHom k B b), by
    rw [mem_augIdeal, map_sub, AlgHom.commutes, Algebra.algebraMap_self_apply, sub_self]⟩
  map_add' a b := by
    ext
    simp only [map_add, Submodule.coe_add]
    ring
  map_smul' r b := by
    ext
    simp only [RingHom.id_apply, Submodule.coe_smul_of_tower, map_mul, Algebra.smul_def,
      AlgHom.commutes, Algebra.algebraMap_self_apply]
    ring

@[scoped simp] lemma coe_proj (b : B) :
    (proj (k := k) b : B) = b - algebraMap k B (Bialgebra.counitAlgHom k B b) := rfl

lemma proj_of_mem (x : ↥(augIdeal k B)) : proj (k := k) (x : B) = x := by
  ext
  rw [coe_proj, mem_augIdeal.mp x.2, map_zero, sub_zero]

lemma proj_one : proj (k := k) (B := B) 1 = 0 := by
  ext
  simp

lemma toCotangent_proj_mul (a b : B) :
    (augIdeal k B).toCotangent (proj (a * b)) =
      Bialgebra.counitAlgHom k B a • (augIdeal k B).toCotangent (proj b) +
        Bialgebra.counitAlgHom k B b • (augIdeal k B).toCotangent (proj a) := by
  rw [← (augIdeal k B).toCotangent.map_smul_of_tower (Bialgebra.counitAlgHom k B a) (proj b),
    ← (augIdeal k B).toCotangent.map_smul_of_tower (Bialgebra.counitAlgHom k B b) (proj a), ← map_add,
    Ideal.toCotangent_eq, pow_two]
  have ha : a - algebraMap k B (Bialgebra.counitAlgHom k B a) ∈ augIdeal k B := (proj (k := k) a).2
  have hb : b - algebraMap k B (Bialgebra.counitAlgHom k B b) ∈ augIdeal k B := (proj (k := k) b).2
  convert Ideal.mul_mem_mul ha hb using 1
  simp only [Submodule.coe_add, Submodule.coe_smul_of_tower, coe_proj, map_mul, Algebra.smul_def]
  ring

def delta (ℓ : (augIdeal k B).Cotangent →ₗ[k] k) : B →ₗ[k] k :=
  ℓ ∘ₗ ((augIdeal k B).toCotangent.restrictScalars k) ∘ₗ proj

@[scoped simp] lemma delta_apply (ℓ : (augIdeal k B).Cotangent →ₗ[k] k) (b : B) :
    delta ℓ b = ℓ ((augIdeal k B).toCotangent (proj b)) := rfl

def DLin (ℓ : (augIdeal k B).Cotangent →ₗ[k] k) : B →ₗ[k] DualNumber k :=
  (Algebra.linearMap k (DualNumber k)) ∘ₗ (Bialgebra.counitAlgHom k B).toLinearMap +
    (TrivSqZeroExt.inrHom k k) ∘ₗ delta ℓ

@[scoped simp] lemma fst_DLin (ℓ : (augIdeal k B).Cotangent →ₗ[k] k) (b : B) :
    TrivSqZeroExt.fst (DLin ℓ b) = Bialgebra.counitAlgHom k B b := by
  simp [DLin, Algebra.linearMap_apply, TrivSqZeroExt.algebraMap_eq_inl]

@[scoped simp] lemma snd_DLin (ℓ : (augIdeal k B).Cotangent →ₗ[k] k) (b : B) :
    TrivSqZeroExt.snd (DLin ℓ b) = delta ℓ b := by
  simp [DLin, Algebra.linearMap_apply, TrivSqZeroExt.algebraMap_eq_inl]

def DAlg (ℓ : (augIdeal k B).Cotangent →ₗ[k] k) : B →ₐ[k] DualNumber k :=
  AlgHom.ofLinearMap (DLin ℓ)
    (by
      refine TrivSqZeroExt.ext ?_ ?_
      · rw [fst_DLin, map_one, TrivSqZeroExt.fst_one]
      · rw [snd_DLin, TrivSqZeroExt.snd_one, delta_apply, proj_one, map_zero, map_zero])
    (by
      intro a b
      refine TrivSqZeroExt.ext ?_ ?_
      · rw [fst_DLin, TrivSqZeroExt.fst_mul, fst_DLin, fst_DLin, map_mul]
      · rw [snd_DLin, DualNumber.snd_mul, fst_DLin, fst_DLin, snd_DLin, snd_DLin, delta_apply,
          toCotangent_proj_mul, map_add, LinearMap.map_smul, LinearMap.map_smul, delta_apply,
          delta_apply, smul_eq_mul, smul_eq_mul]
        ring)

@[scoped simp] lemma DAlg_apply (ℓ : (augIdeal k B).Cotangent →ₗ[k] k) (b : B) : DAlg ℓ b = DLin ℓ b := rfl

def DTan (ℓ : (augIdeal k B).Cotangent →ₗ[k] k) : Tan k B := ⟨DAlg ℓ, fun b => by simp⟩

def gammaEquiv : Tan k B ≃ ((augIdeal k B).Cotangent →ₗ[k] k) where
  toFun := gamma
  invFun := DTan
  left_inv D := by
    apply Subtype.ext
    apply AlgHom.ext
    intro b
    refine TrivSqZeroExt.ext ?_ ?_
    · simp only [DTan, DAlg_apply, fst_DLin]
      exact (D.2 b).symm
    · simp only [DTan, DAlg_apply, snd_DLin, delta_apply, gamma_toCotangent, coe_proj, map_sub,
        TrivSqZeroExt.snd_sub, AlgHom.commutes]
      rw [TrivSqZeroExt.algebraMap_eq_inl]
      simp
  right_inv ℓ := by
    refine LinearMap.ext fun v => ?_
    obtain ⟨x, rfl⟩ := (augIdeal k B).toCotangent_surjective v
    rw [gamma_toCotangent]
    simp only [DTan, DAlg_apply, snd_DLin, delta_apply, proj_of_mem]

lemma gammaEquiv_apply (D : Tan k B) : gammaEquiv D = gamma D := rfl

end

end B2TangentDictionary
p2m_reactivate "P2MW.S_Bialgebra_exists_equiv_algHom_dualNumber_over_counit_linearMap_cotangent_ker_counitAlgHom.B2TangentDictionary"

open B2TangentDictionary in
theorem solution
    (k : Type*) [CommRing k] (B : Type*) [CommRing B] [Bialgebra k B] :
    ∃ γ : {D : B →ₐ[k] DualNumber k //
            ∀ b : B, TrivSqZeroExt.fst (D b) = Bialgebra.counitAlgHom k B b} ≃
        ((RingHom.ker (Bialgebra.counitAlgHom k B)).Cotangent →ₗ[k] k),
      (∀ (D : {D : B →ₐ[k] DualNumber k //
            ∀ b : B, TrivSqZeroExt.fst (D b) = Bialgebra.counitAlgHom k B b})
          (x : ↥(RingHom.ker (Bialgebra.counitAlgHom k B))),
          γ D ((RingHom.ker (Bialgebra.counitAlgHom k B)).toCotangent x) =
            TrivSqZeroExt.snd (D.1 (x : B))) ∧
      (∀ (q : B →ₐ[k] B)
          (hq : RingHom.ker (Bialgebra.counitAlgHom k B) ≤
            (RingHom.ker (Bialgebra.counitAlgHom k B)).comap q)
          (D D' : {D : B →ₐ[k] DualNumber k //
            ∀ b : B, TrivSqZeroExt.fst (D b) = Bialgebra.counitAlgHom k B b}),
          (∀ b : B, D'.1 b = D.1 (q b)) →
          γ D' = γ D ∘ₗ
            (RingHom.ker (Bialgebra.counitAlgHom k B)).mapCotangent
              (RingHom.ker (Bialgebra.counitAlgHom k B)) q hq) := by
  refine ⟨gammaEquiv, fun D x => gamma_toCotangent D x, ?_⟩
  intro q hq D D' h
  refine LinearMap.ext fun v => ?_
  obtain ⟨x, rfl⟩ := (RingHom.ker (Bialgebra.counitAlgHom k B)).toCotangent_surjective v
  rw [LinearMap.comp_apply, Ideal.mapCotangent_toCotangent, gammaEquiv_apply, gammaEquiv_apply,
    gamma_toCotangent, gamma_toCotangent, h]

end S_Bialgebra_exists_equiv_algHom_dualNumber_over_counit_linearMap_cotangent_ker_counitAlgHom
end P2MW

-- merged from Theorems/Thm_Bialgebra_exists_equiv_algHom_dualNumber_over_counit_linearMap_cotangent_ker_counitAlgHom.lean
section
set_option autoImplicit false

theorem Bialgebra.exists_equiv_algHom_dualNumber_over_counit_linearMap_cotangent_ker_counitAlgHom
    (k : Type*) [CommRing k] (B : Type*) [CommRing B] [Bialgebra k B] :
    ∃ γ : {D : B →ₐ[k] DualNumber k //
            ∀ b : B, TrivSqZeroExt.fst (D b) = Bialgebra.counitAlgHom k B b} ≃
        ((RingHom.ker (Bialgebra.counitAlgHom k B)).Cotangent →ₗ[k] k),
      (∀ (D : {D : B →ₐ[k] DualNumber k //
            ∀ b : B, TrivSqZeroExt.fst (D b) = Bialgebra.counitAlgHom k B b})
          (x : ↥(RingHom.ker (Bialgebra.counitAlgHom k B))),
          γ D ((RingHom.ker (Bialgebra.counitAlgHom k B)).toCotangent x) =
            TrivSqZeroExt.snd (D.1 (x : B))) ∧
      (∀ (q : B →ₐ[k] B)
          (hq : RingHom.ker (Bialgebra.counitAlgHom k B) ≤
            (RingHom.ker (Bialgebra.counitAlgHom k B)).comap q)
          (D D' : {D : B →ₐ[k] DualNumber k //
            ∀ b : B, TrivSqZeroExt.fst (D b) = Bialgebra.counitAlgHom k B b}),
          (∀ b : B, D'.1 b = D.1 (q b)) →
          γ D' = γ D ∘ₗ
            (RingHom.ker (Bialgebra.counitAlgHom k B)).mapCotangent
              (RingHom.ker (Bialgebra.counitAlgHom k B)) q hq) := by p2m_exact_reverting @_root_.P2MW.S_Bialgebra_exists_equiv_algHom_dualNumber_over_counit_linearMap_cotangent_ker_counitAlgHom.solution

end
