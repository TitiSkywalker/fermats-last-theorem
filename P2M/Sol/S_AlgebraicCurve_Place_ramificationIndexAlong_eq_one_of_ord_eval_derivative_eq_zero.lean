import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.GradedAlgebra.Noetherian
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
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
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_Correspondence
import P2M.Util
namespace P2MW.S_AlgebraicCurve_Place_ramificationIndexAlong_eq_one_of_ord_eval_derivative_eq_zero

set_option autoImplicit false

open Polynomial

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "algebraAlong isScalarTower_along isIntegral_along Place.ramificationIndexAlong Place.ramificationIndex Place.restrictInclusion Place.restrictResidueMap_residue Place.algebraMap_residueField_eq Place"
namespace Place
p2m_export "AlgebraicCurve.Place" "restrictAlong ramificationIndexAlong ramificationIndex ramificationIndex_pos restrict ord_restrict restrictInclusion restrictResidueMap_residue algebraMap_residueField_eq ext ResidueField ord ord_mul ord_coe_unit ord_coe_irreducible ord_unit_smul_zpow exists_unit_mul_zpow toValuationSubring"
namespace SimpleRootEngineAux
p2m_open "AlgebraicCurve.Place AlgebraicCurve"

variable {K F : Type*} [Field K] [Field F] [Algebra K F] (v : AlgebraicCurve.Place K F)

theorem ord_nonneg_of_mem {f : F} (hf : f ∈ v.toValuationSubring) : 0 ≤ v.ord f := by
  rcases eq_or_ne f 0 with rfl | hf0
  · simp
  obtain ⟨π, hπ⟩ := IsDiscreteValuationRing.exists_irreducible v.toValuationSubring
  obtain ⟨n, u, hu⟩ :=
    IsDiscreteValuationRing.eq_unit_mul_pow_irreducible
      (x := (⟨f, hf⟩ : v.toValuationSubring)) (by simpa [Subtype.ext_iff] using hf0) hπ
  have hcoe : f = ((u : v.toValuationSubring) : F) * ((π : F) ^ (n : ℤ)) := by
    have h := congrArg (Subtype.val) hu
    push_cast at h
    rw [zpow_natCast]
    exact h
  rw [hcoe, v.ord_unit_smul_zpow u hπ (n : ℤ)]
  exact Int.natCast_nonneg n

theorem mem_of_ord_nonneg {f : F} (hf : f ≠ 0) (h : 0 ≤ v.ord f) :
    f ∈ v.toValuationSubring := by
  obtain ⟨π, hπ⟩ := IsDiscreteValuationRing.exists_irreducible v.toValuationSubring
  obtain ⟨u, hu⟩ := v.exists_unit_mul_zpow hf hπ
  rw [hu, show v.ord f = (((v.ord f).toNat : ℕ) : ℤ) from (Int.toNat_of_nonneg h).symm,
    zpow_natCast]
  exact mul_mem (u : v.toValuationSubring).2 (pow_mem (π : v.toValuationSubring).2 _)

theorem isUnit_of_ord_eq_zero (y : v.toValuationSubring) (hy0 : y ≠ 0) (h : v.ord (y : F) = 0) :
    IsUnit y := by
  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible v.toValuationSubring
  obtain ⟨n, u, hu⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible hy0 hϖ
  have hcoe : (y : F) = ((u : v.toValuationSubring) : F) * ((ϖ : F) ^ (n : ℤ)) := by
    have h' := congrArg (Subtype.val) hu
    push_cast at h'
    rw [zpow_natCast]
    exact h'
  have hn : (n : ℤ) = 0 := by
    rw [hcoe, v.ord_unit_smul_zpow u hϖ (n : ℤ)] at h
    exact h
  have hn0 : n = 0 := by exact_mod_cast hn
  rw [hu, hn0, pow_zero, mul_one]
  exact Units.isUnit u

theorem residue_eq_zero_of_ord_pos (y : v.toValuationSubring) (h : 0 < v.ord (y : F)) :
    IsLocalRing.residue v.toValuationSubring y = 0 := by
  by_contra hne
  have hu := (IsLocalRing.residue_ne_zero_iff_isUnit _).mp hne
  have h0 := v.ord_coe_unit hu.unit
  rw [IsUnit.unit_spec] at h0
  omega

theorem ord_eq_zero_of_residue_ne_zero (y : v.toValuationSubring)
    (h : IsLocalRing.residue v.toValuationSubring y ≠ 0) :
    v.ord (y : F) = 0 ∧ (y : F) ≠ 0 := by
  rw [IsLocalRing.residue_ne_zero_iff_isUnit] at h
  refine ⟨?_, ?_⟩
  · have h0 := v.ord_coe_unit h.unit
    rwa [IsUnit.unit_spec] at h0
  · have := h.ne_zero
    simpa [ne_eq, ZeroMemClass.coe_eq_zero] using this

end AlgebraicCurve.Place.SimpleRootEngineAux

open _root_.AlgebraicCurve _root_.P2MW.S_AlgebraicCurve_Place_ramificationIndexAlong_eq_one_of_ord_eval_derivative_eq_zero.AlgebraicCurve _root_.AlgebraicCurve.Place _root_.P2MW.S_AlgebraicCurve_Place_ramificationIndexAlong_eq_one_of_ord_eval_derivative_eq_zero.AlgebraicCurve.Place in

theorem solution
    {K F F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']
    (φ : F →ₐ[K] F') (hφ : φ.toRingHom.IsIntegral)
    (w : AlgebraicCurve.Place K F')

    (z : F') (hgen : ∀ x : F', ∃ p : Polynomial F, Polynomial.eval₂ φ.toRingHom z p = x)

    (g : Polynomial F) (hg : g.Monic)
    (hgO : ∀ i : ℕ, 0 ≤ (w.restrictAlong φ hφ).ord (g.coeff i))
    (hgz : Polynomial.eval₂ φ.toRingHom z g = 0)

    (hne : Polynomial.eval₂ φ.toRingHom z (Polynomial.derivative g) ≠ 0)
    (hsimple : w.ord (Polynomial.eval₂ φ.toRingHom z (Polynomial.derivative g)) = 0) :
    AlgebraicCurve.Place.ramificationIndexAlong φ w = 1 := by
  classical
  letI instAlg : Algebra F F' := algebraAlong φ
  haveI : IsScalarTower K F F' := isScalarTower_along φ
  haveI : Algebra.IsIntegral F F' := isIntegral_along φ hφ

  show Place.ramificationIndex (F := F) w = 1
  change ∀ i : ℕ, 0 ≤ (w.restrict F).ord (g.coeff i) at hgO

  set O : ValuationSubring F := (w.restrict F).toValuationSubring with hO_def
  set V : ValuationSubring F' := w.toValuationSubring with hV_def
  set e : ℕ := Place.ramificationIndex (F := F) w with he_def
  have he_pos : 0 < e := w.ramificationIndex_pos (F := F)
  have hφalg : ∀ f : F, algebraMap F F' f = φ f := fun f => rfl
  have hφne : ∀ {f : F}, f ≠ 0 → φ f ≠ 0 := fun hf => by
    simpa using (map_ne_zero_iff φ.toRingHom φ.toRingHom.injective).mpr hf

  obtain ⟨π, hπ⟩ := IsDiscreteValuationRing.exists_irreducible O
  have hπord : w.ord (φ (π : F)) = e := by
    have h1 := w.ord_restrict (F := F) ((π : O) : F)
    rw [hφalg, (w.restrict F).ord_coe_irreducible hπ, mul_one] at h1
    exact h1
  have hπne : φ ((π : O) : F) ≠ 0 := by
    apply hφne
    simpa [ne_eq, ZeroMemClass.coe_eq_zero] using hπ.ne_zero

  have hlifts : g ∈ Polynomial.lifts (algebraMap O F) := by
    rw [Polynomial.lifts_iff_coeff_lifts]
    intro n
    by_cases h0 : g.coeff n = 0
    · exact ⟨0, by simp [h0]⟩
    · exact ⟨⟨g.coeff n, SimpleRootEngineAux.mem_of_ord_nonneg (w.restrict F) h0 (hgO n)⟩, rfl⟩
  obtain ⟨gO, hgOmap, -, hgOmonic⟩ := Polynomial.lifts_and_degree_eq_and_monic hlifts hg

  set j : O →+* F' := φ.toRingHom.comp (algebraMap O F) with hj_def
  set E : Polynomial O →+* F' := Polynomial.eval₂RingHom j z with hE_def
  have hE : ∀ h : Polynomial O, E h = Polynomial.eval₂ φ.toRingHom z (h.map (algebraMap O F)) := by
    intro h
    rw [Polynomial.eval₂_map]
    rfl
  have hEg : E gO = 0 := by rw [hE, hgOmap]; exact hgz
  have hEg' : E (Polynomial.derivative gO) = Polynomial.eval₂ φ.toRingHom z (Polynomial.derivative g) := by
    rw [hE, ← Polynomial.derivative_map, hgOmap]

  set ι : O →+* V := Place.restrictInclusion F w with hι_def
  have hjι : (algebraMap V F').comp ι = j := by
    ext a
    rfl
  have hzint : IsIntegral V z := by
    refine ⟨gO.map ι, hgOmonic.map _, ?_⟩
    rw [Polynomial.eval₂_map, hjι]
    exact hEg
  obtain ⟨zV, hzV⟩ := (IsIntegrallyClosed.isIntegral_iff (R := V) (K := F')).mp hzint

  set EV : Polynomial O →+* V := Polynomial.eval₂RingHom ι zV with hEV_def
  have hEV : ∀ h : Polynomial O, ((EV h : V) : F') = E h := by
    intro h
    show (algebraMap V F') (Polynomial.eval₂ ι zV h) = Polynomial.eval₂ j z h
    rw [Polynomial.hom_eval₂, hjι, hzV]

  set κ₀ := (w.restrict F).ResidueField with hκ₀
  set κ := w.ResidueField with hκ
  set zbar : κ := IsLocalRing.residue V zV with hzbar
  have hR : ∀ h : Polynomial O,
      IsLocalRing.residue V (EV h) = Polynomial.aeval zbar (h.map (IsLocalRing.residue O)) := by
    intro h
    show IsLocalRing.residue V (Polynomial.eval₂ ι zV h) = _
    have hcomp : (IsLocalRing.residue V).comp ι = (algebraMap κ₀ κ).comp (IsLocalRing.residue O) := by
      ext a
      show IsLocalRing.residue V (ι a) = algebraMap κ₀ κ (IsLocalRing.residue O a)
      rw [Place.algebraMap_residueField_eq, Place.restrictResidueMap_residue]
    rw [Polynomial.hom_eval₂, Polynomial.aeval_def, Polynomial.eval₂_map, hcomp]

  set pbar : Polynomial κ₀ := minpoly κ₀ zbar with hpbar
  have hEVg : EV gO = 0 := by
    apply Subtype.ext
    rw [hEV, hEg]
    rfl
  have hgbar0 : Polynomial.aeval zbar (gO.map (IsLocalRing.residue O)) = 0 := by
    rw [← hR, hEVg, map_zero]
  obtain ⟨rbar, hfac⟩ := minpoly.dvd κ₀ zbar hgbar0

  have hunit' : IsUnit (EV (Polynomial.derivative gO)) := by
    apply SimpleRootEngineAux.isUnit_of_ord_eq_zero w
    · intro h0
      apply hne
      rw [← hEg', ← hEV, h0]
      rfl
    · rw [hEV, hEg']
      exact hsimple
  have hrbar : Polynomial.aeval zbar rbar ≠ 0 := by
    have h1 : IsLocalRing.residue V (EV (Polynomial.derivative gO)) ≠ 0 :=
      (IsLocalRing.residue_ne_zero_iff_isUnit _).mpr hunit'
    rw [hR, ← Polynomial.derivative_map, hfac, Polynomial.derivative_mul, map_add, map_mul, map_mul,
      minpoly.aeval, zero_mul, add_zero] at h1
    exact right_ne_zero_of_mul h1
  obtain ⟨r, hr⟩ := Polynomial.map_surjective (IsLocalRing.residue O) IsLocalRing.residue_surjective rbar
  have hEr : w.ord (E r) = 0 ∧ E r ≠ 0 := by
    rw [← hEV]
    apply SimpleRootEngineAux.ord_eq_zero_of_residue_ne_zero w
    rw [hR, hr]
    exact hrbar

  have key : ∀ h : Polynomial O, IsLocalRing.residue V (EV h) = 0 →
      ∃ t : Polynomial O, E h * E r = φ ((π : O) : F) * E t := by
    intro h hh
    rw [hR] at hh
    obtain ⟨sbar, hs⟩ := minpoly.dvd κ₀ zbar hh
    obtain ⟨s, hs'⟩ := Polynomial.map_surjective (IsLocalRing.residue O) IsLocalRing.residue_surjective sbar
    have hzero : (h * r - s * gO).map (IsLocalRing.residue O) = 0 := by
      rw [Polynomial.map_sub, Polynomial.map_mul, Polynomial.map_mul, hs, hr, hs', hfac]
      ring
    have hdvd : Polynomial.C π ∣ (h * r - s * gO) := by
      rw [Polynomial.C_dvd_iff_dvd_coeff]
      intro i
      have hc : IsLocalRing.residue O ((h * r - s * gO).coeff i) = 0 := by
        rw [← Polynomial.coeff_map, hzero, Polynomial.coeff_zero]
      rw [IsLocalRing.residue_eq_zero_iff, hπ.maximalIdeal_eq, Ideal.mem_span_singleton] at hc
      exact hc
    obtain ⟨t, ht⟩ := hdvd
    refine ⟨t, ?_⟩
    have h2 := congrArg E ht
    rw [map_sub, map_mul, map_mul, hEg, mul_zero, sub_zero, map_mul] at h2
    rw [h2]
    congr 1
    show Polynomial.eval₂ j z (Polynomial.C π) = _
    rw [Polynomial.eval₂_C]
    rfl

  have dvd_ord : ∀ n : ℕ, ∀ h : Polynomial O, E h ≠ 0 → w.ord (E h) = n → (e : ℤ) ∣ (n : ℤ) := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n IH =>
      intro h hEh hn
      rcases Nat.eq_zero_or_pos n with hzero | hnpos
      · rw [hzero]
        simp
      · have hres0 : IsLocalRing.residue V (EV h) = 0 := by
          apply SimpleRootEngineAux.residue_eq_zero_of_ord_pos w
          rw [hEV, hn]
          exact_mod_cast hnpos
        obtain ⟨t, ht⟩ := key h hres0
        have hEt : E t ≠ 0 := by
          intro h0
          rw [h0, mul_zero] at ht
          exact mul_ne_zero hEh hEr.2 ht
        have hord : (n : ℤ) = e + w.ord (E t) := by
          have h3 := congrArg w.ord ht
          rw [w.ord_mul hEh hEr.2, w.ord_mul hπne hEt, hn, hEr.1, hπord] at h3
          simpa using h3
        have ht0 : 0 ≤ w.ord (E t) := by
          rw [← hEV]
          exact SimpleRootEngineAux.ord_nonneg_of_mem w (EV t).2
        have hm := IH (w.ord (E t)).toNat (by omega) t hEt (by omega)
        have : (n : ℤ) = e + ((w.ord (E t)).toNat : ℤ) := by omega
        rw [this]
        exact dvd_add (dvd_refl _) hm

  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible V
  have hϖord : w.ord ((ϖ : V) : F') = 1 := w.ord_coe_irreducible hϖ
  have hϖne : ((ϖ : V) : F') ≠ 0 := by
    simpa [ne_eq, ZeroMemClass.coe_eq_zero] using hϖ.ne_zero
  obtain ⟨p, hp⟩ := hgen ((ϖ : V) : F')
  obtain ⟨b, hbM, hb⟩ := IsLocalization.integerNormalization_spec (nonZeroDivisors O) (S := F) p
  have hb0 : (b : F) ≠ 0 := by
    have := nonZeroDivisors.ne_zero hbM
    simpa [ne_eq, ZeroMemClass.coe_eq_zero] using this
  set h6 := IsLocalization.integerNormalization (nonZeroDivisors O) p with hh6
  have hE6 : E h6 = φ (b : F) * ((ϖ : V) : F') := by
    rw [hE, hb, Algebra.smul_def, Polynomial.algebraMap_apply, Polynomial.eval₂_mul, Polynomial.eval₂_C, hp]
    rfl
  have hE6ne : E h6 ≠ 0 := by
    rw [hE6]
    exact mul_ne_zero (hφne hb0) hϖne
  have hordb : w.ord (φ (b : F)) = e * (w.restrict F).ord (b : F) := by
    rw [← hφalg]
    exact w.ord_restrict (F := F) (b : F)
  have hord6 : w.ord (E h6) = e * (w.restrict F).ord (b : F) + 1 := by
    rw [hE6, w.ord_mul (hφne hb0) hϖne, hordb, hϖord]
  have h6nonneg : 0 ≤ w.ord (E h6) := by
    rw [← hEV]
    exact SimpleRootEngineAux.ord_nonneg_of_mem w (EV h6).2
  have hdvd := dvd_ord (w.ord (E h6)).toNat h6 hE6ne (by omega)
  rw [Int.toNat_of_nonneg h6nonneg, hord6] at hdvd
  have hdvd1 : (e : ℤ) ∣ 1 := by
    have : (e : ℤ) ∣ (e : ℤ) * (w.restrict F).ord (b : F) := dvd_mul_right _ _
    exact (dvd_add_right this).mp hdvd
  have := Int.eq_one_of_dvd_one (by positivity) hdvd1
  exact_mod_cast this
