import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Artinian
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.QuasiAffine
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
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
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Noetherian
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
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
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
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_mem_range_algebraMap_stalk_functionField_of_forall_specializes_isUnit_of_exists_mul_eq

set_option autoImplicit false

universe u

p2m_open "CategoryTheory AlgebraicGeometry P2MW.S_AlgebraicGeometry_Scheme_mem_range_algebraMap_stalk_functionField_of_forall_specializes_isUnit_of_exists_mul_eq.AlgebraicGeometry"

theorem mem_range_algebraMap_of_prime_of_forall_prime_exists_denominator
    {S K : Type*} [CommRing S] [CommRing K] [IsDomain K] [Algebra S K]
    (hinj : Function.Injective (algebraMap S K))
    (ϖ : S) (hϖ : (Ideal.span {ϖ} : Ideal S).IsPrime) (hϖ0 : ϖ ≠ 0) (f : K)
    (h1 : ∃ a b : S, b ∉ Ideal.span {ϖ} ∧ f * algebraMap S K b = algebraMap S K a)
    (h2 : ∀ 𝔮 : Ideal S, 𝔮.IsPrime → ϖ ∉ 𝔮 → ∃ s a : S, s ∉ 𝔮 ∧ f * algebraMap S K s = algebraMap S K a) :
    f ∈ Set.range (algebraMap S K) := by
  classical

  let D : Ideal S :=
    { carrier := {s | ∃ a : S, f * algebraMap S K s = algebraMap S K a}
      add_mem' := by
        rintro s t ⟨a, ha⟩ ⟨a', ha'⟩
        exact ⟨a + a', by rw [map_add, mul_add, ha, ha', map_add]⟩
      zero_mem' := ⟨0, by simp⟩
      smul_mem' := by
        rintro c s ⟨a, ha⟩
        exact ⟨c * a, by rw [smul_eq_mul, map_mul, mul_left_comm, ha, map_mul]⟩ }
  have hD : ∀ s : S, s ∈ D ↔ ∃ a : S, f * algebraMap S K s = algebraMap S K a := fun s => Iff.rfl

  have hrad : ϖ ∈ D.radical := by
    rw [Ideal.radical_eq_sInf, Ideal.mem_sInf]
    rintro J ⟨hDJ, hJ⟩
    by_contra hϖJ
    obtain ⟨s, a, hs, hsa⟩ := h2 J hJ hϖJ
    exact hs (hDJ ((hD s).mpr ⟨a, hsa⟩))
  obtain ⟨n, hn⟩ := (Ideal.mem_radical_iff).mp hrad

  obtain ⟨a₀, b, hb, hab⟩ := h1
  have hϖK : algebraMap S K ϖ ≠ 0 := fun h => hϖ0 (hinj (by rw [h, map_zero]))
  have peel : ∀ m : ℕ, ϖ ^ m ∈ D → (1 : S) ∈ D := by
    intro m
    induction m with
    | zero => intro h; simpa using h
    | succ m ih =>
      rintro ⟨a', ha'⟩

      have h3 : a' * b = ϖ ^ (m + 1) * a₀ := by
        apply hinj
        rw [map_mul, map_mul, ← ha', ← hab]
        ring
      have h4 : a' * b ∈ (Ideal.span {ϖ} : Ideal S) := by
        rw [h3, pow_succ']
        exact Ideal.mul_mem_right _ _ (Ideal.mul_mem_right _ _ (Ideal.mem_span_singleton_self ϖ))
      have h5 : a' ∈ (Ideal.span {ϖ} : Ideal S) := (hϖ.mem_or_mem h4).resolve_right hb
      obtain ⟨a'', ha''⟩ := Ideal.mem_span_singleton'.mp h5
      apply ih
      refine ⟨a'', ?_⟩
      apply mul_left_cancel₀ hϖK
      calc algebraMap S K ϖ * (f * algebraMap S K (ϖ ^ m)) = f * algebraMap S K (ϖ ^ (m + 1)) := by
            rw [map_pow, map_pow, pow_succ]; ring
        _ = algebraMap S K a' := ha'
        _ = algebraMap S K (a'' * ϖ) := by rw [ha'']
        _ = algebraMap S K ϖ * algebraMap S K a'' := by rw [map_mul, mul_comm]
  obtain ⟨a, ha⟩ := peel n hn
  exact ⟨a, by rw [← ha, map_one, mul_one]⟩

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Spec IsIntegral Scheme functionField_isFractionRing_of_isAffineOpen exists_isAffineOpen_mem_and_subset IsAffineOpen IsAffineOpen.fromSpec_primeIdealOf Scheme.ΓSpecIso functionField_isScalarTower"
namespace LocalUnit
p2m_open "AlgebraicGeometry"

theorem primeIdealOf_fromSpec {X : Scheme} {U : X.Opens} (hU : IsAffineOpen U)
    (y : PrimeSpectrum Γ(X, U)) (h : hU.fromSpec.base y ∈ U) :
    hU.primeIdealOf ⟨hU.fromSpec.base y, h⟩ = y := by
  have h1 : (⟨hU.fromSpec.base y, h⟩ : U) = hU.isoSpec.inv.base y := by
    apply Subtype.ext
    change hU.fromSpec.base y = _
    rw [← hU.isoSpec_inv_ι]
    rfl
  change hU.isoSpec.hom.base _ = y
  rw [h1]
  exact congrArg (fun f : Spec Γ(X, U) ⟶ Spec Γ(X, U) => f.base y) hU.isoSpec.inv_hom_id

end AlgebraicGeometry.LocalUnit

theorem solution
    {R : Type u} [CommRing R] {X : Scheme.{u}} [IsIntegral X] (c : X ⟶ Spec (CommRingCat.of R)) (r : R) (x : X)

    (hprime : (Ideal.span {(X.presheaf.germ ⊤ x trivial).hom (c.appTop.hom
        ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r))}).IsPrime)
    (hne : (X.presheaf.germ ⊤ x trivial).hom (c.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r)) ≠ 0)
    (f : X.functionField)

    (h1 : ∃ a b : X.presheaf.stalk x,
      b ∉ Ideal.span {(X.presheaf.germ ⊤ x trivial).hom (c.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r))} ∧
      f * algebraMap (X.presheaf.stalk x) X.functionField b = algebraMap (X.presheaf.stalk x) X.functionField a)

    (h2 : ∀ P : X, P ⤳ x →
      IsUnit ((X.presheaf.germ ⊤ P trivial).hom (c.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r))) →
      f ∈ Set.range (algebraMap (X.presheaf.stalk P) X.functionField)) :
    f ∈ Set.range (algebraMap (X.presheaf.stalk x) X.functionField) := by
  classical
  obtain ⟨U, hU, hxU, -⟩ := exists_isAffineOpen_mem_and_subset (X := X) (x := x) (U := ⊤) trivial

  obtain ⟨xU, rfl⟩ : ∃ xU : U, (xU : X) = x := ⟨⟨x, hxU⟩, rfl⟩
  haveI : Nonempty U := ⟨xU⟩
  haveI : IsFractionRing Γ(X, U) X.functionField := functionField_isFractionRing_of_isAffineOpen X U hU
  haveI hlocx : IsLocalization.AtPrime (X.presheaf.stalk (xU : X)) (hU.primeIdealOf xU).asIdeal :=
    hU.isLocalization_stalk xU
  haveI : IsScalarTower Γ(X, U) (X.presheaf.stalk (xU : X)) X.functionField := functionField_isScalarTower X U xU

  set r' : Γ(X, ⊤) := c.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r) with hr'
  set rA : Γ(X, U) := (X.presheaf.map (homOfLE (le_top : U ≤ ⊤)).op).hom r' with hrA
  have hϖA : algebraMap Γ(X, U) (X.presheaf.stalk (xU : X)) rA = (X.presheaf.germ ⊤ (xU : X) trivial).hom r' :=
    TopCat.Presheaf.germ_res_apply X.presheaf (homOfLE (le_top : U ≤ ⊤)) (xU : X) xU.2 r'
  refine mem_range_algebraMap_of_prime_of_forall_prime_exists_denominator
    (FaithfulSMul.algebraMap_injective _ _) _ hprime hne f h1 ?_
  intro 𝔮 h𝔮 hϖ𝔮

  let 𝔮A : Ideal Γ(X, U) := 𝔮.comap (algebraMap Γ(X, U) (X.presheaf.stalk (xU : X)))
  haveI h𝔮A : 𝔮A.IsPrime := Ideal.comap_isPrime _ 𝔮
  let y : PrimeSpectrum Γ(X, U) := ⟨𝔮A, h𝔮A⟩
  have hPU : hU.fromSpec.base y ∈ U := by
    have : hU.fromSpec.base y ∈ Set.range hU.fromSpec.base := ⟨y, rfl⟩
    rw [hU.range_fromSpec] at this
    exact this
  obtain ⟨PU, hyP⟩ : ∃ PU : U, hU.primeIdealOf PU = y :=
    ⟨⟨hU.fromSpec.base y, hPU⟩, AlgebraicGeometry.LocalUnit.primeIdealOf_fromSpec hU y hPU⟩
  have hPeq : (PU : X) = hU.fromSpec.base y := by
    rw [← hyP, IsAffineOpen.fromSpec_primeIdealOf]
  haveI hlocP : IsLocalization.AtPrime (X.presheaf.stalk (PU : X)) 𝔮A := by
    have h := hU.isLocalization_stalk PU
    rw [hyP] at h
    exact h
  haveI : IsScalarTower Γ(X, U) (X.presheaf.stalk (PU : X)) X.functionField := functionField_isScalarTower X U PU

  have hPx : (PU : X) ⤳ (xU : X) := by
    have h3 : y ⤳ hU.primeIdealOf xU := by
      rw [← PrimeSpectrum.le_iff_specializes]
      intro a ha
      change algebraMap Γ(X, U) (X.presheaf.stalk (xU : X)) a ∈ 𝔮 at ha
      rw [← IsLocalization.AtPrime.to_map_mem_maximal_iff (X.presheaf.stalk (xU : X)) (hU.primeIdealOf xU).asIdeal a]
      exact IsLocalRing.le_maximalIdeal h𝔮.ne_top ha
    have h4 := h3.map hU.fromSpec.base.hom.continuous
    change hU.fromSpec.base y ⤳ hU.fromSpec.base (hU.primeIdealOf xU) at h4
    rwa [IsAffineOpen.fromSpec_primeIdealOf, ← hPeq] at h4

  have hrP : IsUnit ((X.presheaf.germ ⊤ (PU : X) trivial).hom r') := by
    have h5 : (X.presheaf.germ ⊤ (PU : X) trivial).hom r' = algebraMap Γ(X, U) (X.presheaf.stalk (PU : X)) rA :=
      (TopCat.Presheaf.germ_res_apply X.presheaf (homOfLE (le_top : U ≤ ⊤)) (PU : X) PU.2 r').symm
    rw [h5]
    refine IsLocalization.map_units (X.presheaf.stalk (PU : X)) (⟨rA, ?_⟩ : 𝔮A.primeCompl)
    change algebraMap Γ(X, U) (X.presheaf.stalk (xU : X)) rA ∉ 𝔮
    rw [hϖA]
    exact hϖ𝔮

  obtain ⟨g, hg⟩ := h2 (PU : X) hPx hrP
  obtain ⟨⟨t, u⟩, hgu⟩ := IsLocalization.mk'_surjective 𝔮A.primeCompl g
  refine ⟨algebraMap Γ(X, U) (X.presheaf.stalk (xU : X)) u, algebraMap Γ(X, U) (X.presheaf.stalk (xU : X)) t, u.2, ?_⟩
  rw [← IsScalarTower.algebraMap_apply Γ(X, U) (X.presheaf.stalk (xU : X)) X.functionField (u : Γ(X, U)),
    ← IsScalarTower.algebraMap_apply Γ(X, U) (X.presheaf.stalk (xU : X)) X.functionField t,
    IsScalarTower.algebraMap_apply Γ(X, U) (X.presheaf.stalk (PU : X)) X.functionField (u : Γ(X, U)),
    IsScalarTower.algebraMap_apply Γ(X, U) (X.presheaf.stalk (PU : X)) X.functionField t,
    ← hg, ← hgu, ← map_mul, IsLocalization.mk'_spec]

end S_AlgebraicGeometry_Scheme_mem_range_algebraMap_stalk_functionField_of_forall_specializes_isUnit_of_exists_mul_eq
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_mem_range_algebraMap_stalk_functionField_of_forall_specializes_isUnit_of_exists_mul_eq.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.Scheme.mem_range_algebraMap_stalk_functionField_of_forall_specializes_isUnit_of_exists_mul_eq
    {R : Type u} [CommRing R] {X : Scheme.{u}} [IsIntegral X] (c : X ⟶ Spec (CommRingCat.of R)) (r : R) (x : X)

    (hprime : (Ideal.span {(X.presheaf.germ ⊤ x trivial).hom (c.appTop.hom
        ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r))}).IsPrime)
    (hne : (X.presheaf.germ ⊤ x trivial).hom (c.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r)) ≠ 0)
    (f : X.functionField)

    (h1 : ∃ a b : X.presheaf.stalk x,
      b ∉ Ideal.span {(X.presheaf.germ ⊤ x trivial).hom (c.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r))} ∧
      f * algebraMap (X.presheaf.stalk x) X.functionField b = algebraMap (X.presheaf.stalk x) X.functionField a)

    (h2 : ∀ P : X, P ⤳ x →
      IsUnit ((X.presheaf.germ ⊤ P trivial).hom (c.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r))) →
      f ∈ Set.range (algebraMap (X.presheaf.stalk P) X.functionField)) :
    f ∈ Set.range (algebraMap (X.presheaf.stalk x) X.functionField) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_mem_range_algebraMap_stalk_functionField_of_forall_specializes_isUnit_of_exists_mul_eq.solution

end
