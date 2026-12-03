import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Artinian
import Mathlib.AlgebraicGeometry.Geometrically.Connected
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.SchemeTheoreticallyDominant
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicGeometry.QuasiAffine
import Mathlib.AlgebraicGeometry.Sites.Fpqc
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Continuous
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.ExtremalEpi
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.EffectiveEpi
import Mathlib.AlgebraicGeometry.Geometrically.Basic
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyOpen
import Mathlib.AlgebraicGeometry.Sites.SheafQuasiCompact
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Sites.EffectiveEpimorphic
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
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

namespace P2MW.S_AlgebraicGeometry_Scheme_Hom_eq_of_forall_spec_comp_eq_of_isFinite_of_isArtinianRing

set_option autoImplicit false
open AlgebraicGeometry CategoryTheory

theorem solution
    {T : Type} [CommRing T] [IsArtinianRing T] {Z Y : Scheme} (p : Z ⟶ Spec (CommRingCat.of T)) [IsFinite p]
    (g h : Z ⟶ Y)
    (H : ∀ (B : Type) [CommRing B] [IsArtinianRing B] [IsLocalRing B] (z : Spec (CommRingCat.of B) ⟶ Z), z ≫ g = z ≫ h) :
    g = h := by
  classical

  have hfin := (HasAffineProperty.iff_of_isAffine (P := @IsFinite)).mp ‹IsFinite p›
  haveI : IsAffine Z := hfin.1
  haveI : IsArtinianRing ↑Γ(Spec (CommRingCat.of T), ⊤) :=
    (Scheme.ΓSpecIso (CommRingCat.of T)).commRingCatIsoToRingEquiv.symm.surjective.isArtinianRing
  haveI : IsArtinianRing ↑Γ(Z, ⊤) := by
    letI : Algebra ↑Γ(Spec (CommRingCat.of T), ⊤) ↑Γ(Z, ⊤) := p.appTop.hom.toAlgebra
    haveI : Module.Finite ↑Γ(Spec (CommRingCat.of T), ⊤) ↑Γ(Z, ⊤) := hfin.2
    exact IsArtinianRing.of_finite ↑Γ(Spec (CommRingCat.of T), ⊤) ↑Γ(Z, ⊤)
  haveI : IsLocallyArtinian Z := IsLocallyArtinian.of_isImmersion Z.isoSpec.hom
  apply Scheme.hom_ext_of_forall
  intro z

  haveI : IsLocallyArtinian (Spec Γ(Z, ⊤)) := inferInstance
  have hclopen : IsClopen ({Z.toSpecΓ.base z} : Set ↥(Spec Γ(Z, ⊤))) :=
    ⟨isClosed_discrete _, isOpen_discrete _⟩
  obtain ⟨e, -, he⟩ := PrimeSpectrum.exists_idempotent_basicOpen_eq_of_isClopen hclopen

  have hUset : (Z.basicOpen e : Set Z) = {z} := by
    ext w
    rw [← Scheme.toSpecΓ_preimage_basicOpen]
    show Z.toSpecΓ.base w ∈ (PrimeSpectrum.basicOpen e : TopologicalSpace.Opens (PrimeSpectrum ↑Γ(Z, ⊤))) ↔
      w ∈ ({z} : Set Z)
    have : Z.toSpecΓ.base w ∈ (PrimeSpectrum.basicOpen e : TopologicalSpace.Opens (PrimeSpectrum ↑Γ(Z, ⊤))) ↔
        Z.toSpecΓ.base w ∈ (↑(PrimeSpectrum.basicOpen e) : Set (PrimeSpectrum ↑Γ(Z, ⊤))) := Iff.rfl
    rw [this, ← he]
    constructor
    · intro hw
      exact (Scheme.homeoOfIso Z.isoSpec).injective (Set.eq_of_mem_singleton hw)
    · intro hw
      rw [Set.eq_of_mem_singleton hw]
      exact Set.mem_singleton _
  have hU : IsAffineOpen (Z.basicOpen e) := (isAffineOpen_top Z).basicOpen e
  refine ⟨Z.basicOpen e, by rw [← SetLike.mem_coe, hUset]; rfl, ?_⟩

  haveI : IsArtinianRing ↑Γ(Z, Z.basicOpen e) := by
    haveI : IsArtinianRing ↑Γ(↑(Z.basicOpen e), ⊤) := IsLocallyArtinian.isArtinianRing_of_isAffine
    exact (Z.basicOpen e).topIso.commRingCatIsoToRingEquiv.surjective.isArtinianRing

  haveI : IsLocalRing ↑Γ(Z, Z.basicOpen e) := by
    have hsub : Subsingleton ↥(Spec Γ(Z, Z.basicOpen e)) := by
      refine ⟨fun a b => (Scheme.homeoOfIso hU.isoSpec.symm).injective ?_⟩
      apply Subtype.ext
      have ha := ((Scheme.homeoOfIso hU.isoSpec.symm) a).2
      have hb := ((Scheme.homeoOfIso hU.isoSpec.symm) b).2
      rw [← SetLike.mem_coe, hUset] at ha hb
      exact ha.trans hb.symm
    have hne : Nonempty ↥(Spec Γ(Z, Z.basicOpen e)) :=
      ⟨Scheme.homeoOfIso hU.isoSpec ⟨z, by rw [← SetLike.mem_coe, hUset]; rfl⟩⟩
    haveI : Nontrivial ↑Γ(Z, Z.basicOpen e) := PrimeSpectrum.nonempty_iff_nontrivial.mp hne
    obtain ⟨M, hM⟩ := Ideal.exists_maximal ↑Γ(Z, Z.basicOpen e)
    refine IsLocalRing.of_unique_max_ideal ⟨M, hM, fun J hJ => ?_⟩
    have := hsub.elim (⟨J, hJ.isPrime⟩ : PrimeSpectrum ↑Γ(Z, Z.basicOpen e)) ⟨M, hM.isPrime⟩
    exact congrArg PrimeSpectrum.asIdeal this

  have key := H ↑Γ(Z, Z.basicOpen e) hU.fromSpec
  rw [← hU.isoSpec_inv_ι, Category.assoc, Category.assoc] at key
  exact (cancel_epi hU.isoSpec.inv).1 key

end S_AlgebraicGeometry_Scheme_Hom_eq_of_forall_spec_comp_eq_of_isFinite_of_isArtinianRing
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_Hom_eq_of_forall_spec_comp_eq_of_isFinite_of_isArtinianRing.lean
section
set_option autoImplicit false
open AlgebraicGeometry CategoryTheory

theorem AlgebraicGeometry.Scheme.Hom.eq_of_forall_spec_comp_eq_of_isFinite_of_isArtinianRing
    {T : Type} [CommRing T] [IsArtinianRing T] {Z Y : Scheme} (p : Z ⟶ Spec (CommRingCat.of T)) [IsFinite p]
    (g h : Z ⟶ Y)
    (H : ∀ (B : Type) [CommRing B] [IsArtinianRing B] [IsLocalRing B] (z : Spec (CommRingCat.of B) ⟶ Z), z ≫ g = z ≫ h) :
    g = h := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_Hom_eq_of_forall_spec_comp_eq_of_isFinite_of_isArtinianRing.solution

end
