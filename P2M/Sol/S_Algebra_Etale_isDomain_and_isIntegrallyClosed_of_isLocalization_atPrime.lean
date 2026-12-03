import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Algebra.Subalgebra.Unitization
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup
import Mathlib.LinearAlgebra.Matrix.Nonsingular
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Smooth.IntegralClosure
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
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
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Unramified.LocalStructure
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

namespace P2MW.S_Algebra_Etale_isDomain_and_isIntegrallyClosed_of_isLocalization_atPrime
set_option autoImplicit false
universe u
open scoped TensorProduct

namespace EtaleLocNormalAux

theorem isIntegral_of_isIdempotentElem {T B : Type*} [CommRing T] [CommRing B] [Algebra T B]
    {e : B} (he : IsIdempotentElem e) : IsIntegral T e := by
  refine ⟨Polynomial.X * (Polynomial.X - Polynomial.C 1),
    Polynomial.monic_X.mul (Polynomial.monic_X_sub_C 1), ?_⟩
  rw [Polynomial.eval₂_mul, Polynomial.eval₂_sub, Polynomial.eval₂_X, Polynomial.eval₂_C,
    map_one, mul_sub, mul_one, he.eq, sub_self]

section Core
variable (R K : Type u) [CommRing R] [IsDomain R] [IsIntegrallyClosed R]
  [Field K] [Algebra R K] [IsFractionRing R K]
variable (S : Type u) [CommRing S] [Algebra R S]

theorem tensorMap_integralClosure_mem_bot (y : S ⊗[R] (integralClosure R K)) :
    (Algebra.TensorProduct.map (AlgHom.id S S) (integralClosure R K).val) y
      ∈ (⊥ : Subalgebra S (S ⊗[R] K)) := by
  induction y using TensorProduct.induction_on with
  | zero => simp
  | tmul s k =>
    obtain ⟨r, hr⟩ := IsIntegrallyClosed.isIntegral_iff.mp
      ((mem_integralClosure_iff R K).mp k.2)
    rw [Algebra.TensorProduct.map_tmul, Algebra.mem_bot]
    refine ⟨r • s, ?_⟩
    calc algebraMap S (S ⊗[R] K) (r • s)
        = (r • s) ⊗ₜ[R] (1 : K) := by
          rw [Algebra.TensorProduct.algebraMap_apply, Algebra.algebraMap_self,
            RingHom.id_apply]
      _ = s ⊗ₜ[R] (r • (1 : K)) := TensorProduct.smul_tmul r s 1
      _ = s ⊗ₜ[R] (algebraMap R K r) := by rw [Algebra.algebraMap_eq_smul_one]
      _ = (AlgHom.id S S) s ⊗ₜ[R] ((integralClosure R K).val k) := by rw [hr]; simp
  | add a b ha hb =>
    rw [map_add]
    exact add_mem ha hb

theorem smooth_integrallyClosed_in_genericFibre [Algebra.Smooth R S] :
    integralClosure S (S ⊗[R] K) = ⊥ := by
  refine le_antisymm ?_ bot_le
  intro x hx
  obtain ⟨y, hy⟩ :=
    (TensorProduct.toIntegralClosure_bijective_of_smooth (R := R) (S := S) (B := K)).2 ⟨x, hx⟩
  have hy' : (Algebra.TensorProduct.map (AlgHom.id S S) (integralClosure R K).val) y = x := by
    have h := congrArg Subtype.val hy
    simpa only [TensorProduct.toIntegralClosure, AlgHom.coe_codRestrict] using h
  rw [← hy']
  exact tensorMap_integralClosure_mem_bot R K S y

theorem exists_algebraMap_eq_of_isIntegral_genericFibre [Algebra.Smooth R S]
    {x : S ⊗[R] K} (hx : IsIntegral S x) : ∃ s : S, algebraMap S (S ⊗[R] K) s = x := by
  have hmem : x ∈ integralClosure S (S ⊗[R] K) := (mem_integralClosure_iff S (S ⊗[R] K)).mpr hx
  rw [smooth_integrallyClosed_in_genericFibre R K S, Algebra.mem_bot] at hmem
  exact hmem

theorem algebraMap_genericFibre_injective [Module.Flat R S] :
    Function.Injective (algebraMap S (S ⊗[R] K)) := by
  have h := Algebra.TensorProduct.includeLeft_injective (S := S) (A := S) (B := K)
    (IsFractionRing.injective R K)
  intro a b hab
  apply h
  simpa [Algebra.TensorProduct.includeLeft_apply, Algebra.TensorProduct.algebraMap_apply] using hab

end Core

theorem isIntegrallyClosed_of_integralClosure_eq_bot (T A : Type*) [CommRing T]
    [IsDomain T] [CommRing A] [IsDomain A] [Algebra T A] [FaithfulSMul T A]
    [IsIntegrallyClosed A] (h : integralClosure T A = ⊥) :
    IsIntegrallyClosed T := by
  have hg : Function.Injective (algebraMap T (FractionRing A)) := by
    rw [IsScalarTower.algebraMap_eq T A (FractionRing A)]
    exact (IsFractionRing.injective A (FractionRing A)).comp
      (FaithfulSMul.algebraMap_injective T A)
  have hg' : Function.Injective (Algebra.ofId T (FractionRing A)) := fun a b hab =>
    hg (by simpa [Algebra.ofId_apply] using hab)
  let φ : FractionRing T →ₐ[T] FractionRing A :=
    IsFractionRing.liftAlgHom (K := FractionRing T) hg'
  rw [isIntegrallyClosed_iff (FractionRing T)]
  intro x hx
  have h1 : IsIntegral T (φ x) := hx.map φ
  have h2 : IsIntegral A (φ x) := h1.tower_top
  obtain ⟨a, ha⟩ := IsIntegrallyClosed.isIntegral_iff.mp h2
  have h3 : IsIntegral T a := by
    refine IsIntegral.tower_bot (IsFractionRing.injective A (FractionRing A)) ?_
    rw [ha]
    exact h1
  have h4 : a ∈ (⊥ : Subalgebra T A) := by
    rw [← h]
    exact (mem_integralClosure_iff T A).mpr h3
  rw [Algebra.mem_bot] at h4
  obtain ⟨t, ht⟩ := h4
  refine ⟨t, ?_⟩
  have hφinj : Function.Injective φ := RingHom.injective (φ : FractionRing T →+* FractionRing A)
  apply hφinj
  rw [AlgHom.commutes, IsScalarTower.algebraMap_apply T A (FractionRing A), ht]
  exact ha

end EtaleLocNormalAux

open EtaleLocNormalAux in
theorem solution
    (P : Type u) [CommRing P] [IsDomain P] [IsIntegrallyClosed P]
    (A : Type u) [CommRing A] [Algebra P A] [Algebra.Etale P A]
    (q : Ideal A) [q.IsPrime] (A_q : Type u) [CommRing A_q] [Algebra A A_q] [IsLocalization.AtPrime A_q q] :
    IsDomain A_q ∧ IsIntegrallyClosed A_q := by
  classical
  have hq : q.IsPrime := inferInstance
  let L := FractionRing P
  let B₀ := A ⊗[P] L

  obtain ⟨I, hI, F, hF, hFalg, e, -⟩ :=
    (Algebra.FormallyEtale.iff_exists_algEquiv_prod L (L ⊗[P] A)).mp inferInstance
  haveI : Fintype I := Fintype.ofFinite I
  let e₀ : B₀ ≃+* (Π j, F j) := (Algebra.TensorProduct.comm P A L).toRingEquiv.trans e.toRingEquiv

  let θ : A →+* (Π j, F j) := e₀.toRingHom.comp (algebraMap A B₀)
  have hθ : ∀ a, θ a = e₀ (algebraMap A B₀ a) := fun a => rfl
  have hinj : Function.Injective (algebraMap A B₀) := algebraMap_genericFibre_injective P L A
  have hθinj : Function.Injective θ := e₀.injective.comp hinj
  have hIC : ∀ y : B₀, IsIntegral A y → ∃ a, algebraMap A B₀ a = y :=
    fun y hy => exists_algebraMap_eq_of_isIntegral_genericFibre P L A hy

  have hε : ∀ j : I, ∃ ε : A, θ ε = Pi.single j 1 := by
    intro j
    have hid : IsIdempotentElem (e₀.symm (Pi.single j 1) : B₀) := by
      have : IsIdempotentElem (Pi.single j (1 : F j) : Π j, F j) := by
        simp [IsIdempotentElem, ← Pi.single_mul]
      simpa [IsIdempotentElem, map_mul] using congrArg e₀.symm this.eq
    obtain ⟨a, ha⟩ := hIC _ (isIntegral_of_isIdempotentElem hid)
    exact ⟨a, by rw [hθ, ha, RingEquiv.apply_symm_apply]⟩
  choose ε hε using hε

  have hsum : ∑ j, ε j = 1 := by
    apply hθinj
    rw [map_sum, map_one]
    simp only [hε]
    exact Finset.univ_sum_single (1 : Π j, F j) ▸ by simp
  obtain ⟨i, hi⟩ : ∃ i, ε i ∉ q := by
    by_contra h
    push Not at h
    have : (1 : A) ∈ q := hsum ▸ q.sum_mem fun j _ => h j
    exact hq.ne_top ((Ideal.eq_top_iff_one q).mpr this)

  let ρ : A →+* F i := (Pi.evalRingHom F i).comp θ
  have hρ : ∀ a, ρ a = θ a i := fun a => rfl
  have hρε : ∀ a, θ (a * ε i) = Pi.single i (ρ a) := by
    intro a
    rw [map_mul, hε]
    ext j
    by_cases hj : j = i
    · subst hj; simp [hρ]
    · simp [hj]
  have hker : ∀ a, ρ a = 0 → a * ε i = 0 := by
    intro a ha
    apply hθinj
    rw [hρε, ha, Pi.single_zero, map_zero]
  have hunit : ∀ s : q.primeCompl, IsUnit (ρ s) := by
    intro s
    rw [isUnit_iff_ne_zero]
    intro h0
    have := hker s h0
    rcases hq.mem_or_mem (this ▸ q.zero_mem : (s : A) * ε i ∈ q) with h | h
    · exact s.2 h
    · exact hi h

  let ρ' : A_q →+* F i := IsLocalization.lift (M := q.primeCompl) hunit
  have hρ' : ∀ a, ρ' (algebraMap A A_q a) = ρ a := fun a => IsLocalization.lift_eq hunit a
  have hρ'inj : Function.Injective ρ' := by
    rw [injective_iff_map_eq_zero]
    intro x hx
    obtain ⟨⟨a, s⟩, rfl⟩ := IsLocalization.mk'_surjective q.primeCompl x
    rw [IsLocalization.lift_mk'] at hx
    have ha : ρ a = 0 := by simpa using hx
    rw [IsLocalization.mk'_eq_zero_iff]
    exact ⟨⟨ε i, hi⟩, by simpa [mul_comm] using hker a ha⟩
  haveI hdom : IsDomain A_q := Function.Injective.isDomain ρ' hρ'inj
  refine ⟨hdom, ?_⟩

  letI : Algebra A_q (F i) := ρ'.toAlgebra
  letI : Algebra A (F i) := ρ.toAlgebra
  haveI : IsScalarTower A A_q (F i) := IsScalarTower.of_algebraMap_eq fun a => (hρ' a).symm
  haveI : FaithfulSMul A_q (F i) := (faithfulSMul_iff_algebraMap_injective A_q (F i)).mpr hρ'inj
  refine isIntegrallyClosed_of_integralClosure_eq_bot A_q (F i) ?_
  refine le_antisymm ?_ bot_le
  intro z hz
  rw [mem_integralClosure_iff] at hz
  obtain ⟨⟨m, hm⟩, hmz⟩ := IsIntegral.exists_multiple_integral_of_isLocalization q.primeCompl z hz

  set w : F i := (⟨m, hm⟩ : q.primeCompl) • z with hw
  obtain ⟨p, hpm, hpw⟩ := hmz
  let y : B₀ := e₀.symm (Pi.single i w)
  have hy : IsIntegral A y := by
    refine ⟨Polynomial.X * p, Polynomial.monic_X.mul hpm, ?_⟩
    apply e₀.injective
    rw [map_zero]
    change e₀.toRingHom (Polynomial.eval₂ (algebraMap A B₀) y (Polynomial.X * p)) = 0
    rw [Polynomial.hom_eval₂]
    have hy' : e₀.toRingHom y = Pi.single i w := e₀.apply_symm_apply _
    rw [hy']
    funext j
    change (Pi.evalRingHom F j) (Polynomial.eval₂ (e₀.toRingHom.comp (algebraMap A B₀)) (Pi.single i w)
      (Polynomial.X * p)) = 0
    rw [Polynomial.hom_eval₂, Polynomial.eval₂_mul, Polynomial.eval₂_X]
    by_cases hj : j = i
    · rw [hj]
      have : ((Pi.evalRingHom F i).comp (e₀.toRingHom.comp (algebraMap A B₀))) = algebraMap A (F i) := rfl
      rw [this, Pi.evalRingHom_apply, Pi.single_eq_same, hpw, mul_zero]
    · rw [Pi.evalRingHom_apply, Pi.single_eq_of_ne hj, zero_mul]
  obtain ⟨a₀, ha₀⟩ := hIC y hy
  have hρa₀ : ρ a₀ = w := by
    rw [hρ, hθ, ha₀]
    simp [y]

  rw [Algebra.mem_bot]
  refine ⟨IsLocalization.mk' A_q a₀ (⟨m, hm⟩ : q.primeCompl), ?_⟩
  change ρ' _ = z
  have hmu : w = ρ m * z := by rw [hw, Submonoid.smul_def, Algebra.smul_def]; rfl
  rw [IsLocalization.lift_mk'_spec]
  change ρ a₀ = ρ m * z
  rw [hρa₀, hmu]

end S_Algebra_Etale_isDomain_and_isIntegrallyClosed_of_isLocalization_atPrime
end P2MW

-- merged from Theorems/Thm_Algebra_Etale_isDomain_and_isIntegrallyClosed_of_isLocalization_atPrime.lean
section
universe u

theorem Algebra.Etale.isDomain_and_isIntegrallyClosed_of_isLocalization_atPrime
    (P : Type u) [CommRing P] [IsDomain P] [IsIntegrallyClosed P]
    (A : Type u) [CommRing A] [Algebra P A] [Algebra.Etale P A]
    (q : Ideal A) [q.IsPrime] (A_q : Type u) [CommRing A_q] [Algebra A A_q] [IsLocalization.AtPrime A_q q] :
    IsDomain A_q ∧ IsIntegrallyClosed A_q := by p2m_exact_reverting @_root_.P2MW.S_Algebra_Etale_isDomain_and_isIntegrallyClosed_of_isLocalization_atPrime.solution

end
