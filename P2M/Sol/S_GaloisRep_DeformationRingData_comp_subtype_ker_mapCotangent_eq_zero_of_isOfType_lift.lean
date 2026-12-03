import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.ModCases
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
import Definitions.Def_GaloisRep_DeformationRingData
import Theorems.Thm_GaloisRep_DeformationRingData_exists_algHom_comp_eq_of_isOfType
namespace P2MW.S_GaloisRep_DeformationRingData_comp_subtype_ker_mapCotangent_eq_zero_of_isOfType_lift

set_option autoImplicit false

theorem solution
    {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪]
    [IsAdicComplete (IsLocalRing.maximalIdeal 𝒪) 𝒪]
    {ρbar : ResidualGaloisRep (IsLocalRing.ResidueField 𝒪)}
    {𝒟₀ 𝒟' : ∀ ⦃A : Type⦄ [CommRing A] [IsLocalRing A] [Algebra 𝒪 A], GaloisRepAdic A → Prop}
    (D₀ : GaloisRep.DeformationRingData 𝒪 ρbar 𝒟₀) (D' : GaloisRep.DeformationRingData 𝒪 ρbar 𝒟')
    (θ : D'.R →ₐ[𝒪] D₀.R) (hθ : IsLocalHom (θ : D'.R →+* D₀.R))
    (hθρ : (D'.ρ.baseChangeAlong (θ : D'.R →+* D₀.R) hθ).IsEquiv D₀.ρ)
    (hθsurj : Function.Surjective θ) (x₀ : D₀.R →ₐ[𝒪] 𝒪)
    (S : Type) [CommRing S] [Algebra 𝒪 S] [IsLocalRing (TrivSqZeroExt S S)]
    [IsNoetherianRing (TrivSqZeroExt S S)]
    [IsAdicComplete (IsLocalRing.maximalIdeal (TrivSqZeroExt S S)) (TrivSqZeroExt S S)]
    [IsLocalHom (algebraMap 𝒪 (TrivSqZeroExt S S))]
    (hres : Function.Surjective
      (IsLocalRing.residue (TrivSqZeroExt S S) ∘ algebraMap 𝒪 (TrivSqZeroExt S S)))
    (φ : (RingHom.ker (x₀.comp θ : D'.R →ₐ[𝒪] 𝒪)).Cotangent →ₗ[𝒪] S)
    (ψ : D'.R →ₐ[𝒪] TrivSqZeroExt S S) (hψ : IsLocalHom (ψ : D'.R →+* TrivSqZeroExt S S))
    (hsnd : ∀ (r : D'.R) (hr : r ∈ RingHom.ker (x₀.comp θ : D'.R →ₐ[𝒪] 𝒪)),
      (ψ r).snd = φ ((RingHom.ker (x₀.comp θ : D'.R →ₐ[𝒪] 𝒪)).toCotangent ⟨r, hr⟩))
    (h𝒟' : 𝒟' (D'.ρ.baseChangeAlong (ψ : D'.R →+* TrivSqZeroExt S S) hψ))
    (h𝒟₀ : 𝒟₀ (D'.ρ.baseChangeAlong (ψ : D'.R →+* TrivSqZeroExt S S) hψ)) :
    φ ∘ₗ (LinearMap.ker (Ideal.mapCotangent (RingHom.ker (x₀.comp θ : D'.R →ₐ[𝒪] 𝒪))
        (RingHom.ker x₀) θ (fun _ hr => hr))).subtype = 0 := by

  obtain ⟨ψ₀, -, hψ₀⟩ := GaloisRep.DeformationRingData.exists_algHom_comp_eq_of_isOfType D₀ D' θ hθ
    hθρ (TrivSqZeroExt S S) hres ψ hψ h𝒟' h𝒟₀
  have hkerθ : ∀ r : D'.R, θ r = 0 → ψ r = 0 := fun r hr => by
    rw [← hψ₀, AlgHom.comp_apply, hr, map_zero]

  have hI : RingHom.ker x₀ = Ideal.map θ (RingHom.ker (x₀.comp θ : D'.R →ₐ[𝒪] 𝒪)) := by
    refine le_antisymm (fun y hy => ?_) (Ideal.map_le_iff_le_comap.mpr fun r hr => ?_)
    · obtain ⟨r, rfl⟩ := hθsurj y
      exact Ideal.mem_map_of_mem θ (show r ∈ (RingHom.ker (x₀.comp θ : D'.R →ₐ[𝒪] 𝒪)) from hy)
    · exact hr
  have h2 : RingHom.ker x₀ ^ 2 = Ideal.map θ ((RingHom.ker (x₀.comp θ : D'.R →ₐ[𝒪] 𝒪)) ^ 2) := by
    rw [Ideal.map_pow, hI]

  refine LinearMap.ext fun v => ?_
  obtain ⟨v, hv⟩ := v
  show φ v = 0
  obtain ⟨⟨r, hr⟩, rfl⟩ := Ideal.toCotangent_surjective _ v
  rw [LinearMap.mem_ker, Ideal.mapCotangent_toCotangent, Ideal.toCotangent_eq_zero, h2] at hv
  obtain ⟨s, hs, hθs⟩ := (Ideal.mem_map_iff_of_surjective θ hθsurj).mp hv
  have hsK : s ∈ (RingHom.ker (x₀.comp θ : D'.R →ₐ[𝒪] 𝒪)) := Ideal.pow_le_self two_ne_zero hs
  have hrs : θ (r - s) = 0 := by rw [map_sub, hθs, sub_self]
  have hsplit : (RingHom.ker (x₀.comp θ : D'.R →ₐ[𝒪] 𝒪)).toCotangent ⟨r, hr⟩ =
      (RingHom.ker (x₀.comp θ : D'.R →ₐ[𝒪] 𝒪)).toCotangent ⟨r - s, sub_mem hr hsK⟩ := by
    have e : (⟨r, hr⟩ : (RingHom.ker (x₀.comp θ : D'.R →ₐ[𝒪] 𝒪))) =
        ⟨r - s, sub_mem hr hsK⟩ + ⟨s, hsK⟩ := by
      ext; simp
    rw [e, map_add, (Ideal.toCotangent_eq_zero _ ⟨s, hsK⟩).mpr hs, add_zero]
  rw [hsplit, ← hsnd (r - s) (sub_mem hr hsK), hkerθ (r - s) hrs, TrivSqZeroExt.snd_zero]
