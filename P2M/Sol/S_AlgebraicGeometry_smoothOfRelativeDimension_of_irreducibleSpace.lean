import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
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
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.LocallyStandardSmooth
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_smoothOfRelativeDimension_of_irreducibleSpace

universe u

open CategoryTheory AlgebraicGeometry TopologicalSpace

noncomputable section

namespace RelativeDimensionAgreement

theorem eq_of_isStandardSmoothOfRelativeDimension {R S : Type u} [CommRing R] [CommRing S]
    [Nontrivial S] {m n : ℕ} (f : R →+* S) (hm : f.IsStandardSmoothOfRelativeDimension m)
    (hn : f.IsStandardSmoothOfRelativeDimension n) : m = n := by
  algebraize [f]
  have h₁ := Algebra.IsStandardSmoothOfRelativeDimension.rank_kaehlerDifferential
    (R := R) (S := S) m
  have h₂ := Algebra.IsStandardSmoothOfRelativeDimension.rank_kaehlerDifferential
    (R := R) (S := S) n
  exact_mod_cast h₁.symm.trans h₂

theorem nontrivial_localization_away {S : Type u} [CommRing S] {t : S} (ht : ¬IsNilpotent t) :
    Nontrivial (Localization.Away t) := by
  refine not_subsingleton_iff_nontrivial.mp fun hsub => ht ?_
  obtain ⟨k, hk⟩ := (Submonoid.mem_powers_iff _ _).mp
    ((IsLocalization.subsingleton_iff (M := Submonoid.powers t) (S := Localization.Away t)).mp
      hsub)
  exact ⟨k, hk⟩

theorem exists_not_isNilpotent {S : Type u} [CommRing S] [Nontrivial S] {s : Set S}
    (hs : Ideal.span s = ⊤) : ∃ t ∈ s, ¬IsNilpotent t := by
  by_contra hall
  simp only [not_exists, not_and, not_not] at hall
  have hle : Ideal.span s ≤ nilradical S := Ideal.span_le.mpr fun t ht => mem_nilradical.mpr (hall t ht)
  rw [hs, top_le_iff] at hle
  obtain ⟨k, hk⟩ := mem_nilradical.mp (hle ▸ Submodule.mem_top : (1 : S) ∈ nilradical S)
  exact one_ne_zero ((one_pow k).symm.trans hk)

end RelativeDimensionAgreement

open RelativeDimensionAgreement in
theorem solution (n : ℕ) {X Y : Scheme.{u}} (f : X ⟶ Y) [IrreducibleSpace X] [Smooth f]
    (V : X.Opens) (hV : (V : Set X).Nonempty) [SmoothOfRelativeDimension n (V.ι ≫ f)] :
    SmoothOfRelativeDimension n f := by
  refine ⟨fun x => ?_⟩

  obtain ⟨U₁, hU₁, V₁, hV₁, hxV₁, e₁, hA⟩ := Smooth.exists_isStandardSmooth f x
  obtain ⟨m, hm⟩ : ∃ m, (f.appLE U₁ V₁ e₁).hom.IsStandardSmoothOfRelativeDimension m := by
    algebraize [(f.appLE U₁ V₁ e₁).hom]
    obtain ⟨_, _, _, _, ⟨P⟩⟩ := hA
    exact ⟨_, _, _, _, ‹_›, P, rfl⟩

  obtain ⟨w, hwV₁, hwV⟩ := nonempty_preirreducible_inter V₁.isOpen V.isOpen ⟨x, hxV₁⟩ hV
  obtain ⟨a, haV, hwa⟩ := hV₁.exists_basicOpen_le ⟨w, hwV⟩ hwV₁
  have hV₂ : IsAffineOpen (X.basicOpen a) := hV₁.basicOpen a
  have e₂ : X.basicOpen a ≤ f ⁻¹ᵁ U₁ := (X.basicOpen_le a).trans e₁
  haveI : Nonempty ↥(X.basicOpen a) := ⟨⟨w, hwa⟩⟩
  haveI := hV₁.isLocalization_basicOpen a

  have hm₂ : (f.appLE U₁ (X.basicOpen a) e₂).hom.IsStandardSmoothOfRelativeDimension (0 + m) := by
    have heq : (f.appLE U₁ (X.basicOpen a) e₂).hom =
        (algebraMap Γ(X, V₁) Γ(X, X.basicOpen a)).comp (f.appLE U₁ V₁ e₁).hom := by
      change _ = (X.presheaf.map (homOfLE (X.basicOpen_le a)).op).hom.comp (f.appLE U₁ V₁ e₁).hom
      rw [← CommRingCat.hom_comp, Scheme.Hom.appLE_map]
    rw [heq]
    exact (RingHom.IsStandardSmoothOfRelativeDimension.algebraMap_isLocalizationAway a).comp hm

  have hn₂ : RingHom.Locally (RingHom.IsStandardSmoothOfRelativeDimension n)
      (f.appLE U₁ (X.basicOpen a) e₂).hom := by
    have hle : X.basicOpen a ≤ V.ι.opensRange := by rwa [Scheme.Opens.opensRange_ι]
    have haff : IsAffineOpen (V.ι ⁻¹ᵁ X.basicOpen a) := hV₂.preimage_of_isOpenImmersion V.ι hle
    have e₃ : V.ι ⁻¹ᵁ X.basicOpen a ≤ (V.ι ≫ f) ⁻¹ᵁ U₁ := by
      rw [Scheme.Hom.comp_preimage]
      exact fun v hv => e₂ hv
    have HL := HasRingHomProperty.appLE (P := @SmoothOfRelativeDimension n) (V.ι ≫ f)
      inferInstance ⟨U₁, hU₁⟩ ⟨_, haff⟩ e₃
    have key : (V.ι ≫ f).appLE U₁ (V.ι ⁻¹ᵁ X.basicOpen a) e₃ =
        f.appLE U₁ (X.basicOpen a) e₂ ≫ V.ι.app (X.basicOpen a) := by
      rw [Scheme.Hom.app_eq_appLE, Scheme.Hom.appLE_comp_appLE]
    rw [key] at HL
    haveI := V.ι.isIso_app (X.basicOpen a) hle
    exact (RingHom.RespectsIso.cancel_right_isIso (RingHom.locally_respectsIso
      RingHom.isStandardSmoothOfRelativeDimension_respectsIso) _ _).mp HL

  obtain ⟨s, hs, hQ⟩ := hn₂
  obtain ⟨t, hts, ht⟩ := exists_not_isNilpotent hs
  haveI := nontrivial_localization_away ht
  have hψn := hQ t hts
  have hψm := (RingHom.IsStandardSmoothOfRelativeDimension.algebraMap_isLocalizationAway
    (Rᵣ := Localization.Away t) t).comp hm₂
  have hmn : m = n := by
    simpa using eq_of_isStandardSmoothOfRelativeDimension _ hψm hψn
  exact ⟨U₁, hU₁, V₁, hV₁, hxV₁, e₁, hmn ▸ hm⟩

end

end S_AlgebraicGeometry_smoothOfRelativeDimension_of_irreducibleSpace
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_smoothOfRelativeDimension_of_irreducibleSpace.lean
section
universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.smoothOfRelativeDimension_of_irreducibleSpace
    (n : ℕ) {X Y : Scheme.{u}} (f : X ⟶ Y) [IrreducibleSpace X] [Smooth f]
    (V : X.Opens) (hV : (V : Set X).Nonempty) [SmoothOfRelativeDimension n (V.ι ≫ f)] :
    SmoothOfRelativeDimension n f := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_smoothOfRelativeDimension_of_irreducibleSpace.solution

end
