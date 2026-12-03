import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.FlatRank
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_RelCartier
import Lean.Compiler.LCNF.Main
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinDo.For
import Lean.Elab.BuiltinDo.If
import Lean.Elab.BuiltinDo.Jump
import Lean.Elab.BuiltinDo.Let
import Lean.Elab.BuiltinDo.Match
import Lean.Elab.BuiltinDo.MatchExpr
import Lean.Elab.BuiltinDo.Misc
import Lean.Elab.BuiltinDo.Repeat
import Lean.Elab.BuiltinDo.TryCatch
import Lean.Elab.BuiltinEvalCommand
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.DocString
import Lean.Elab.ErrorExplanation
import Lean.Elab.Extra
import Lean.Elab.GenInjective
import Lean.Elab.GuardMsgs
import Lean.Elab.Idbg
import Lean.Elab.Inductive
import Lean.Elab.InfoTrees
import Lean.Elab.InheritDoc
import Lean.Elab.LetRec
import Lean.Elab.Macro
import Lean.Elab.MacroRules
import Lean.Elab.MatchExpr
import Lean.Elab.Mixfix
import Lean.Elab.Print
import Lean.Elab.Quotation
import Lean.Elab.RecommendedSpelling
import Lean.Elab.StructInst
import Lean.Elab.Structure
import Lean.Elab.Tactic.AsAuxLemma
import Lean.Elab.Tactic.BVDecide.BVTrace
import Lean.Elab.Tactic.BVDecide.Normalize
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Rewrite
import Lean.Elab.Tactic.Conv.Unfold
import Lean.Elab.Tactic.Decide
import Lean.Elab.Tactic.DiscrTreeKey
import Lean.Elab.Tactic.Do.Internal.VCGen.Frontend
import Lean.Elab.Tactic.Do.ProofMode.Cases
import Lean.Elab.Tactic.Do.ProofMode.Clear
import Lean.Elab.Tactic.Do.ProofMode.Constructor
import Lean.Elab.Tactic.Do.ProofMode.Delab
import Lean.Elab.Tactic.Do.ProofMode.Exfalso
import Lean.Elab.Tactic.Do.ProofMode.Have
import Lean.Elab.Tactic.Do.ProofMode.LeftRight
import Lean.Elab.Tactic.Do.ProofMode.Refine
import Lean.Elab.Tactic.Do.ProofMode.RenameI
import Lean.Elab.Tactic.Do.ProofMode.Revert
import Lean.Elab.Tactic.Do.ProofMode.Specialize
import Lean.Elab.Tactic.Do.Spec
import Lean.Elab.Tactic.Do.Syntax
import Lean.Elab.Tactic.ExposeNames
import Lean.Elab.Tactic.Generalize
import Lean.Elab.Tactic.Grind.BuiltinTactic
import Lean.Elab.Tactic.Grind.Cbv
import Lean.Elab.Tactic.Grind.DSimp
import Lean.Elab.Tactic.Grind.DSimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Have
import Lean.Elab.Tactic.Grind.Lint
import Lean.Elab.Tactic.Grind.RegisterSymDSimp
import Lean.Elab.Tactic.Grind.RegisterSymSimp
import Lean.Elab.Tactic.Grind.Rewrite
import Lean.Elab.Tactic.Grind.ShowState
import Lean.Elab.Tactic.Grind.SimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Sym
import Lean.Elab.Tactic.Grind.Trace
import Lean.Elab.Tactic.Guard
import Lean.Elab.Tactic.Impossible
import Lean.Elab.Tactic.Injection
import Lean.Elab.Tactic.Match
import Lean.Elab.Tactic.NormCast
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Delta
import Lean.Elab.Tactic.Do.Internal.VCGen.Driver
import Lean.Elab.Tactic.Do.Internal.VCGen.FrameProcAttr
import Lean.Elab.Tactic.Do.ProofMode.Assumption
import Lean.Elab.Tactic.Do.ProofMode.Frame
import Lean.Elab.Tactic.Do.ProofMode.Intro
import Lean.Elab.Tactic.Do.ProofMode.Pure
import Lean.Elab.Tactic.Do.VCGen
import Lean.Elab.Tactic.Do.VCGen.SuggestInvariant
import Lean.Elab.Tactic.Grind.Filter
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
namespace P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_isInvertible_of_forall_exists_map_ideal_eq_span_singleton_of_mem_nonZeroDivisors

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

namespace DICT

theorem exists_not_mem_forall_map_eq_span
    {A : Type*} [CommRing A] (J : Ideal A) (hJ : J.FG) (𝔭 : Ideal A) [𝔭.IsPrime] (g : A) (hg : g ∈ J)
    (hloc : J.map (algebraMap A (Localization.AtPrime 𝔭)) = Ideal.span {algebraMap A (Localization.AtPrime 𝔭) g}) :
    ∃ f : A, f ∉ 𝔭 ∧ ∀ (S : Type*) [CommRing S] [Algebra A S], IsUnit (algebraMap A S f) →
      J.map (algebraMap A S) = Ideal.span {algebraMap A S g} := by
  classical
  obtain ⟨s, hs⟩ := hJ
  have hx : ∀ x ∈ s, ∃ u : A, u ∉ 𝔭 ∧ ∃ c : A, u * x = c * g := by
    intro x hxs
    have hxJ : x ∈ J := hs ▸ Ideal.subset_span hxs
    have : algebraMap A (Localization.AtPrime 𝔭) x ∈ Ideal.span {algebraMap A (Localization.AtPrime 𝔭) g} :=
      hloc ▸ Ideal.mem_map_of_mem _ hxJ
    obtain ⟨q, hq⟩ := Ideal.mem_span_singleton'.1 this
    obtain ⟨⟨c, u⟩, hcu⟩ := IsLocalization.surj 𝔭.primeCompl q
    have h1 : algebraMap A (Localization.AtPrime 𝔭) (u * x) = algebraMap A (Localization.AtPrime 𝔭) (c * g) := by
      rw [map_mul, map_mul, ← hq, ← hcu]; ring
    obtain ⟨⟨v, hv⟩, hvx⟩ := (IsLocalization.eq_iff_exists 𝔭.primeCompl (Localization.AtPrime 𝔭)).1 h1
    refine ⟨v * u, 𝔭.primeCompl.mul_mem hv u.2, v * c, by simpa [mul_assoc, mul_comm, mul_left_comm] using hvx⟩
  choose! u hu c hc using hx
  refine ⟨∏ x ∈ s, u x, fun hmem => ?_, fun S _ _ hunit => ?_⟩
  · obtain ⟨x, hxs, hxp⟩ := Ideal.IsPrime.prod_mem_iff.1 hmem
    exact hu x hxs hxp
  · apply le_antisymm
    · rw [← hs, Ideal.map_span, Ideal.span_le]
      rintro _ ⟨x, hxs, rfl⟩
      have hux : IsUnit (algebraMap A S (u x)) :=
        isUnit_of_dvd_unit (map_dvd (algebraMap A S) (Finset.dvd_prod_of_mem u hxs)) hunit
      obtain ⟨w, hw⟩ := hux
      have : algebraMap A S x = (↑w⁻¹ * algebraMap A S (c x)) * algebraMap A S g := by
        have h := congrArg (algebraMap A S) (hc x hxs)
        rw [map_mul, map_mul, ← hw] at h
        rw [mul_assoc, ← h, ← mul_assoc, Units.inv_mul, one_mul]
      rw [SetLike.mem_coe, this]
      exact Ideal.mul_mem_left _ _ (Ideal.subset_span rfl)
    · rw [Ideal.span_le, Set.singleton_subset_iff]
      exact Ideal.mem_map_of_mem _ hg

theorem exists_not_mem_forall_mem_nonZeroDivisors
    {A : Type*} [CommRing A] [IsNoetherianRing A] (𝔭 : Ideal A) [𝔭.IsPrime] (g : A)
    (hreg : algebraMap A (Localization.AtPrime 𝔭) g ∈ nonZeroDivisors (Localization.AtPrime 𝔭)) :
    ∃ f : A, f ∉ 𝔭 ∧ ∀ (S : Type*) [CommRing S] [Algebra A S] (M : Submonoid A) [IsLocalization M S],
      (∃ m ∈ M, f ∣ m) → algebraMap A S g ∈ nonZeroDivisors S := by
  classical

  set N : Ideal A := (Submodule.span A {g}).annihilator with hN
  obtain ⟨s, hs⟩ := Ideal.fg_of_isNoetherianRing N
  have hx : ∀ a ∈ s, ∃ u : A, u ∉ 𝔭 ∧ u * a = 0 := by
    intro a has
    have haN : a ∈ N := hs ▸ Ideal.subset_span has
    have hag : a * g = 0 := by
      have := (Submodule.mem_annihilator_span_singleton g a).1 haN
      simpa [smul_eq_mul] using this

    have h0 : algebraMap A (Localization.AtPrime 𝔭) a = 0 := by
      have : algebraMap A (Localization.AtPrime 𝔭) a * algebraMap A (Localization.AtPrime 𝔭) g = 0 := by
        rw [← map_mul, hag, map_zero]
      exact (mem_nonZeroDivisors_iff_right.1 hreg) _ this
    obtain ⟨⟨u, hu⟩, hua⟩ := (IsLocalization.map_eq_zero_iff 𝔭.primeCompl (Localization.AtPrime 𝔭) a).1 h0
    exact ⟨u, hu, hua⟩
  choose! u hu hua using hx
  refine ⟨∏ a ∈ s, u a, fun hmem => ?_, fun S _ _ M _ ⟨m, hmM, hfm⟩ => ?_⟩
  · obtain ⟨a, has, hap⟩ := Ideal.IsPrime.prod_mem_iff.1 hmem
    exact hu a has hap
  ·
    have hgen : ∀ a ∈ s, m * a = 0 := by
      intro a has
      obtain ⟨d, hd⟩ := hfm
      obtain ⟨e, he⟩ : u a ∣ ∏ a ∈ s, u a := Finset.dvd_prod_of_mem u has
      rw [hd, he]
      calc u a * e * d * a = (e * d) * (u a * a) := by ring
        _ = 0 := by rw [hua a has, mul_zero]
    have hmN : ∀ b ∈ N, m * b = 0 := by
      intro b hb
      rw [← hs] at hb
      induction hb using Submodule.span_induction with
      | mem a has => exact hgen a has
      | zero => simp
      | add x y _ _ hx hy => rw [mul_add, hx, hy, add_zero]
      | smul r x _ hx => rw [smul_eq_mul, mul_left_comm, hx, mul_zero]
    rw [mem_nonZeroDivisors_iff_right]
    intro z hz
    obtain ⟨⟨b, n⟩, hbn⟩ := IsLocalization.surj M z

    have hgb : algebraMap A S (b * g) = 0 := by
      rw [map_mul, ← hbn, mul_comm z, mul_assoc, hz, mul_zero]
    obtain ⟨⟨c, hc⟩, hcb⟩ := (IsLocalization.map_eq_zero_iff M S (b * g)).1 hgb
    have hcbN : c * b ∈ N := by
      refine (Submodule.mem_annihilator_span_singleton g (c * b)).2 ?_
      simp only [smul_eq_mul]
      rw [mul_assoc]; exact hcb
    have hmcb : (m * c) * b = 0 := by rw [mul_assoc]; exact hmN _ hcbN
    have hb0 : algebraMap A S b = 0 :=
      (IsLocalization.map_eq_zero_iff M S b).2 ⟨⟨m * c, M.mul_mem hmM hc⟩, hmcb⟩
    have : z * algebraMap A S n = 0 := by rw [hbn, hb0]
    exact (IsLocalization.map_units S n).mul_left_eq_zero.1 this

end DICT

theorem solution
    {X : Scheme.{u}} [IsLocallyNoetherian X] (I : X.IdealSheafData)
    (h : ∀ x : X, ∃ (U : X.affineOpens) (hxU : x ∈ (U : X.Opens)) (g : Γ(X, U)), g ∈ I.ideal U ∧
      (I.ideal U).map (algebraMap Γ(X, U) (Localization.AtPrime (U.2.primeIdealOf ⟨x, hxU⟩).asIdeal)) =
        Ideal.span {algebraMap Γ(X, U) (Localization.AtPrime (U.2.primeIdealOf ⟨x, hxU⟩).asIdeal) g} ∧
      algebraMap Γ(X, U) (Localization.AtPrime (U.2.primeIdealOf ⟨x, hxU⟩).asIdeal) g ∈
        nonZeroDivisors (Localization.AtPrime (U.2.primeIdealOf ⟨x, hxU⟩).asIdeal)) :
    I.IsInvertible := by
  classical
  intro x
  obtain ⟨U, hxU, g, hgJ, hloc, hreg⟩ := h x
  haveI : IsNoetherianRing Γ(X, U) := IsLocallyNoetherian.component_noetherian U
  set 𝔭 := U.2.primeIdealOf ⟨x, hxU⟩ with h𝔭
  obtain ⟨f₁, hf₁, hB⟩ := DICT.exists_not_mem_forall_map_eq_span (I.ideal U) (Ideal.fg_of_isNoetherianRing _) 𝔭.asIdeal g hgJ hloc
  obtain ⟨f₂, hf₂, hC⟩ := DICT.exists_not_mem_forall_mem_nonZeroDivisors 𝔭.asIdeal g hreg
  have hf : f₁ * f₂ ∉ 𝔭.asIdeal := fun hm => (𝔭.2.mem_or_mem hm).elim hf₁ hf₂

  have hxD : x ∈ X.basicOpen (f₁ * f₂) := by
    have h1 : 𝔭 ∈ PrimeSpectrum.basicOpen (f₁ * f₂) := hf
    have h2 : U.2.fromSpec 𝔭 ∈ X.basicOpen (f₁ * f₂) := by
      rw [← U.2.fromSpec_image_basicOpen]
      exact ⟨𝔭, h1, rfl⟩
    rwa [h𝔭, U.2.fromSpec_primeIdealOf ⟨x, hxU⟩] at h2
  haveI hAway : IsLocalization.Away (f₁ * f₂) Γ(X, X.basicOpen (f₁ * f₂)) := U.2.isLocalization_basicOpen (f₁ * f₂)
  refine ⟨U, f₁ * f₂, hxD, algebraMap Γ(X, U) Γ(X, X.basicOpen (f₁ * f₂)) g, ?_, ?_⟩
  ·
    exact hC Γ(X, X.basicOpen (f₁ * f₂)) (Submonoid.powers (f₁ * f₂)) ⟨f₁ * f₂, Submonoid.mem_powers _, dvd_mul_left f₂ f₁⟩
  ·
    have hunit : IsUnit (algebraMap Γ(X, U) Γ(X, X.basicOpen (f₁ * f₂)) f₁) :=
      isUnit_of_dvd_unit (map_dvd _ (dvd_mul_right f₁ f₂)) (IsLocalization.Away.algebraMap_isUnit (f₁ * f₂))
    have hB' := hB Γ(X, X.basicOpen (f₁ * f₂)) hunit
    rw [← I.map_ideal_basicOpen U (f₁ * f₂)]
    exact hB'
