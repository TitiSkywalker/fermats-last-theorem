import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Lie.BaseChange
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Morphisms.FlatDescent
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.Descent
import Mathlib.RingTheory.HopfAlgebra.TensorProduct
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.TensorProduct
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Morphisms.Descent
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyClosed
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyInjective
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyOpen
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Normed.Group.BallSphere
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.TensorProduct
import Mathlib.RingTheory.Extension.Cotangent.BaseChange
import Mathlib.RingTheory.Finiteness.Descent
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.FaithfullyFlat.Descent
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.LocallyStandardSmooth
import Mathlib.RingTheory.Smooth.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_SmoothOfRelativeDimension_of_isPullback_of_flat_of_surjective

set_option autoImplicit false

universe u

open TensorProduct

namespace RelDimDescent

theorem rank_baseChange_eq {A : Type u} (B : Type u) [CommRing A] [CommRing B] [Algebra A B]
    [Nontrivial B] (N : Type u) [AddCommGroup N] [Module A N] [Module.Free A N] :
    Module.rank B (B ⊗[A] N) = Module.rank A N := by
  haveI : Nontrivial A := (algebraMap A B).domain_nontrivial
  let b := Module.Free.chooseBasis A N
  let b' := Algebra.TensorProduct.basis B b
  rw [← b.mk_eq_rank'', ← b'.mk_eq_rank'']

section Key

variable {R S T : Type u} [CommRing R] [CommRing S] [CommRing T] [Algebra R S] [Algebra R T]

noncomputable def omegaLocEquiv (T' : Type u) [CommRing T'] [Algebra T T'] [Algebra R T'] [IsScalarTower R T T']
    (M : Submonoid T) [IsLocalization M T'] :
    Ω[T'⁄R] ≃ₗ[T'] T' ⊗[T] Ω[T⁄R] :=
  haveI : Algebra.FormallyEtale T T' := Algebra.FormallyEtale.of_isLocalization M
  (KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale R T T').symm

end Key

theorem isStandardSmoothOfRelativeDimension_of_faithfullyFlat
    {R S T : Type u} [CommRing R] [CommRing S] [CommRing T] [Algebra R S] [Algebra R T]
    [Module.FaithfullyFlat R S] (n : ℕ)
    (hloc : RingHom.Locally (RingHom.IsStandardSmoothOfRelativeDimension n) (algebraMap S (S ⊗[R] T)))
    (Tt : Type u) [CommRing Tt] [Algebra T Tt] [Algebra R Tt] [IsScalarTower R T Tt] (t : T)
    [IsLocalization.Away t Tt] [Nontrivial Tt] [Algebra.IsStandardSmooth R Tt] :
    Algebra.IsStandardSmoothOfRelativeDimension n R Tt := by
  classical
  rw [Algebra.IsStandardSmoothOfRelativeDimension.iff_of_isStandardSmooth]

  letI : Algebra T (S ⊗[R] T) := Algebra.TensorProduct.rightAlgebra

  haveI : Nontrivial (S ⊗[R] Tt) := by
    rw [Module.FaithfullyFlat.nontrivial_tensorProduct_iff_right]; infer_instance
  obtain ⟨𝔪, h𝔪⟩ := Ideal.exists_maximal (S ⊗[R] Tt)
  let φ : S ⊗[R] T →ₐ[S] S ⊗[R] Tt :=
    Algebra.TensorProduct.map (AlgHom.id S S) (IsScalarTower.toAlgHom R T Tt)
  let 𝔮 : Ideal (S ⊗[R] T) := 𝔪.comap φ
  haveI h𝔮 : 𝔮.IsPrime := Ideal.comap_isPrime φ 𝔪

  have ha : ((1 : S) ⊗ₜ[R] t : S ⊗[R] T) ∉ 𝔮 := by
    intro h
    have hu : IsUnit (φ ((1 : S) ⊗ₜ[R] t)) := by
      rw [Algebra.TensorProduct.map_tmul, AlgHom.id_apply, IsScalarTower.coe_toAlgHom']
      exact ((IsLocalization.Away.algebraMap_isUnit t).map
        (Algebra.TensorProduct.includeRight : Tt →ₐ[R] S ⊗[R] Tt))
    exact h𝔪.ne_top (Ideal.eq_top_of_isUnit_mem _ h hu)

  obtain ⟨sA, hsA, hP⟩ := hloc
  obtain ⟨u, hu, hu𝔮⟩ : ∃ u ∈ sA, u ∉ 𝔮 := by
    by_contra hcon
    push Not at hcon
    have : Ideal.span sA ≤ 𝔮 := Ideal.span_le.mpr hcon
    rw [hsA, top_le_iff] at this
    exact h𝔮.ne_top this

  let Au := Localization.Away u
  let C := Localization.AtPrime 𝔮

  have hAu : Algebra.IsStandardSmoothOfRelativeDimension n S Au := by
    have := hP u hu
    rwa [← IsScalarTower.algebraMap_eq (R := S) (S := S ⊗[R] T) (A := Au),
      RingHom.isStandardSmoothOfRelativeDimension_algebraMap] at this
  haveI : Algebra.IsStandardSmooth S Au := hAu.isStandardSmooth

  have hCt : IsUnit (algebraMap T C t) := by
    rw [IsScalarTower.algebraMap_apply T (S ⊗[R] T) C]
    exact IsLocalization.map_units C (⟨(1 : S) ⊗ₜ[R] t, ha⟩ : 𝔮.primeCompl)
  have hCu : IsUnit (algebraMap (S ⊗[R] T) C u) := IsLocalization.map_units C (⟨u, hu𝔮⟩ : 𝔮.primeCompl)
  letI algTtC : Algebra Tt C := (IsLocalization.Away.lift t hCt).toAlgebra
  haveI : IsScalarTower T Tt C := IsScalarTower.of_algebraMap_eq fun x =>
    (IsLocalization.Away.lift_eq t hCt x).symm
  letI algAuC : Algebra Au C := (IsLocalization.Away.lift u hCu).toAlgebra
  haveI : IsScalarTower (S ⊗[R] T) Au C := IsScalarTower.of_algebraMap_eq fun x =>
    (IsLocalization.Away.lift_eq u hCu x).symm
  haveI : IsScalarTower T Au C := IsScalarTower.of_algebraMap_eq fun x => by
    rw [IsScalarTower.algebraMap_apply T (S ⊗[R] T) Au, IsScalarTower.algebraMap_apply T (S ⊗[R] T) C,
      ← IsScalarTower.algebraMap_apply (S ⊗[R] T) Au C]
  haveI : Nontrivial Au := (algebraMap Au C).domain_nontrivial

  have eT : Ω[Tt⁄R] ≃ₗ[Tt] Tt ⊗[T] Ω[T⁄R] := omegaLocEquiv (R := R) Tt (Submonoid.powers t)
  have eA : Ω[(S ⊗[R] T)⁄S] ≃ₗ[S ⊗[R] T] (S ⊗[R] T) ⊗[T] Ω[T⁄R] :=
    (KaehlerDifferential.tensorKaehlerEquiv R S T (S ⊗[R] T)).symm
  haveI : Algebra.FormallyEtale (S ⊗[R] T) Au := Algebra.FormallyEtale.of_isLocalization (Submonoid.powers u)
  have eAu : Ω[Au⁄S] ≃ₗ[Au] Au ⊗[T] Ω[T⁄R] :=
    (KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale S (S ⊗[R] T) Au).symm
      ≪≫ₗ TensorProduct.AlgebraTensorModule.congr (LinearEquiv.refl Au Au) eA
      ≪≫ₗ TensorProduct.AlgebraTensorModule.cancelBaseChange T (S ⊗[R] T) Au Au Ω[T⁄R]

  have e1 : C ⊗[T] Ω[T⁄R] ≃ₗ[C] C ⊗[Tt] Ω[Tt⁄R] :=
    (TensorProduct.AlgebraTensorModule.cancelBaseChange T Tt C C Ω[T⁄R]).symm
      ≪≫ₗ TensorProduct.AlgebraTensorModule.congr (LinearEquiv.refl C C) eT.symm
  have e2 : C ⊗[T] Ω[T⁄R] ≃ₗ[C] C ⊗[Au] Ω[Au⁄S] :=
    (TensorProduct.AlgebraTensorModule.cancelBaseChange T Au C C Ω[T⁄R]).symm
      ≪≫ₗ TensorProduct.AlgebraTensorModule.congr (LinearEquiv.refl C C) eAu.symm
  have h1 : Module.rank C (C ⊗[Tt] Ω[Tt⁄R]) = Module.rank Tt Ω[Tt⁄R] := rank_baseChange_eq C Ω[Tt⁄R]
  have h2 : Module.rank C (C ⊗[Au] Ω[Au⁄S]) = Module.rank Au Ω[Au⁄S] := rank_baseChange_eq C Ω[Au⁄S]
  have h3 : Module.rank Au Ω[Au⁄S] = n := Algebra.IsStandardSmoothOfRelativeDimension.rank_kaehlerDifferential n
  rw [← h1, ← e1.rank_eq, e2.rank_eq, h2, h3]

theorem nontrivial_localization_away {T : Type u} [CommRing T] {t : T} (ht : ¬ IsNilpotent t) :
    Nontrivial (Localization.Away t) := by
  by_contra h
  have hs : Subsingleton (Localization.Away t) := not_nontrivial_iff_subsingleton.mp h
  have h01 : algebraMap T (Localization.Away t) 1 = algebraMap T (Localization.Away t) 0 := hs.elim _ _
  obtain ⟨c, hc⟩ := (IsLocalization.eq_iff_exists (Submonoid.powers t) _).mp h01
  obtain ⟨m, hm⟩ := c.2
  apply ht
  refine ⟨m, ?_⟩
  have hm' : t ^ m = (c : T) := hm
  rw [hm']
  simpa using hc

theorem span_not_isNilpotent_eq_top {T : Type u} [CommRing T] {s : Set T} (hs : Ideal.span s = ⊤) :
    Ideal.span {t ∈ s | ¬ IsNilpotent t} = ⊤ := by
  rw [← Ideal.radical_eq_top, eq_top_iff, ← hs]
  refine Ideal.span_le.mpr fun t ht => ?_
  by_cases hn : IsNilpotent t
  · obtain ⟨m, hm⟩ := hn
    exact ⟨m, by rw [hm]; exact Ideal.zero_mem _⟩
  · exact Ideal.le_radical (Ideal.subset_span ⟨ht, hn⟩)

theorem codescendsAlong (n : ℕ) :
    RingHom.CodescendsAlong (fun {R S : Type u} [CommRing R] [CommRing S] (f : R →+* S) =>
        RingHom.Locally (RingHom.IsStandardSmoothOfRelativeDimension n) f)
      (fun {R S : Type u} [CommRing R] [CommRing S] (f : R →+* S) => RingHom.FaithfullyFlat f) := by
  refine RingHom.CodescendsAlong.mk _
    (RingHom.locally_respectsIso RingHom.isStandardSmoothOfRelativeDimension_respectsIso) ?_
  intro R S T _ _ _ _ _ h h'
  haveI : Module.FaithfullyFlat R S := (RingHom.faithfullyFlat_algebraMap_iff).mp h

  have hsm : Algebra.Smooth R T := by
    have hST : (algebraMap S (S ⊗[R] T)).Smooth := by
      rw [RingHom.smooth_iff_locally_isStandardSmooth]
      exact RingHom.locally_of_locally
        (fun {R' S' : Type u} [CommRing R'] [CommRing S'] (f : R' →+* S')
          (hf : RingHom.IsStandardSmoothOfRelativeDimension n f) =>
          RingHom.IsStandardSmoothOfRelativeDimension.isStandardSmooth n f hf) h'
    rw [RingHom.smooth_algebraMap] at hST
    exact Algebra.Smooth.of_smooth_tensorProduct_of_faithfullyFlat S

  have hls : RingHom.Locally RingHom.IsStandardSmooth (algebraMap R T) := by
    rw [← RingHom.smooth_iff_locally_isStandardSmooth, RingHom.smooth_algebraMap]; exact hsm
  obtain ⟨s, hs, hstd⟩ := hls
  refine ⟨{t ∈ s | ¬ IsNilpotent t}, span_not_isNilpotent_eq_top hs, ?_⟩
  intro t ht
  haveI : Nontrivial (Localization.Away t) := nontrivial_localization_away ht.2
  have h1 := hstd t ht.1
  rw [← IsScalarTower.algebraMap_eq (R := R) (S := T) (A := Localization.Away t)] at h1 ⊢
  rw [RingHom.isStandardSmoothOfRelativeDimension_algebraMap]
  haveI : Algebra.IsStandardSmooth R (Localization.Away t) := (RingHom.isStandardSmooth_algebraMap).mp h1
  exact isStandardSmoothOfRelativeDimension_of_faithfullyFlat n h' (Localization.Away t) t

end RelDimDescent

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution (n : ℕ)
    {P X Y Z : Scheme.{u}} {fst : P ⟶ X} {snd : P ⟶ Y} {f : X ⟶ Z} {g : Y ⟶ Z}
    (H : IsPullback fst snd f g) [Flat f] [Surjective f] [QuasiCompact f]
    [SmoothOfRelativeDimension n fst] : SmoothOfRelativeDimension n g := by
  haveI : MorphismProperty.IsStableUnderBaseChange (@SmoothOfRelativeDimension n) :=
    smoothOfRelativeDimension_isStableUnderBaseChange n
  haveI : MorphismProperty.DescendsAlong (@SmoothOfRelativeDimension n) (@Surjective ⊓ @Flat ⊓ @QuasiCompact) :=
    HasRingHomProperty.descendsAlong_flat (RelDimDescent.codescendsAlong n)
  exact MorphismProperty.of_isPullback_of_descendsAlong (P := @SmoothOfRelativeDimension n)
    (Q := @Surjective ⊓ @Flat ⊓ @QuasiCompact) H ⟨⟨‹_›, ‹_›⟩, ‹_›⟩ ‹_›

end S_AlgebraicGeometry_SmoothOfRelativeDimension_of_isPullback_of_flat_of_surjective
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_SmoothOfRelativeDimension_of_isPullback_of_flat_of_surjective.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.SmoothOfRelativeDimension.of_isPullback_of_flat_of_surjective (n : ℕ)
    {P X Y Z : Scheme.{u}} {fst : P ⟶ X} {snd : P ⟶ Y} {f : X ⟶ Z} {g : Y ⟶ Z}
    (H : IsPullback fst snd f g) [Flat f] [Surjective f] [QuasiCompact f]
    [SmoothOfRelativeDimension n fst] : SmoothOfRelativeDimension n g := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_SmoothOfRelativeDimension_of_isPullback_of_flat_of_surjective.solution

end
