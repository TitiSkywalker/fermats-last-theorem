import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Category.Quiv
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.PathCategory.MorphismProperty
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.SemidirectProduct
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Rep_shortExact_coind_ker_trace

set_option autoImplicit false
set_option maxHeartbeats 1600000

universe u

open CategoryTheory

namespace P2mS26R5b

open CategoryTheory

variable {k G : Type u} [CommRing k] [Group G] (U : Subgroup G)

variable [U.FiniteIndex]

lemma trace_post {X X' : Rep.{u} k G} (f : X ⟶ X')
    (τ : Rep.coind U.subtype (Rep.res U.subtype X) ⟶ X) (τ' : Rep.coind U.subtype (Rep.res U.subtype X') ⟶ X')
    (hτ : ∀ y : Rep.coind U.subtype (Rep.res U.subtype X), τ.hom y = ∑ᶠ c : G ⧸ U, X.ρ c.out ((y : G → X) (c.out)⁻¹))
    (hτ' : ∀ y : Rep.coind U.subtype (Rep.res U.subtype X'), τ'.hom y = ∑ᶠ c : G ⧸ U, X'.ρ c.out ((y : G → X') (c.out)⁻¹))
    (Yf : Rep.coind U.subtype (Rep.res U.subtype X) ⟶ Rep.coind U.subtype (Rep.res U.subtype X'))
    (hYf : ∀ (y : Rep.coind U.subtype (Rep.res U.subtype X)) (g : G), ((Yf.hom y : Rep.coind U.subtype (Rep.res U.subtype X')) : G → X') g = f.hom ((y : G → X) g))
    (y : Rep.coind U.subtype (Rep.res U.subtype X)) :
    τ'.hom (Yf.hom y) = f.hom (τ.hom y) := by
  classical
  haveI : Fintype (G ⧸ U) := Fintype.ofFinite _
  rw [hτ', hτ, finsum_eq_sum_of_fintype, finsum_eq_sum_of_fintype, map_sum]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [hYf, Rep.hom_comm_apply]

omit [U.FiniteIndex] in

lemma trace_surjective (X : Rep.{u} k G) (τ : Rep.coind U.subtype (Rep.res U.subtype X) ⟶ X)
    (hτ : ∀ y : Rep.coind U.subtype (Rep.res U.subtype X), τ.hom y = ∑ᶠ c : G ⧸ U, X.ρ c.out ((y : G → X) (c.out)⁻¹)) :
    Function.Surjective τ.hom := by
  classical
  intro x
  let y : Rep.coind U.subtype (Rep.res U.subtype X) :=
    ⟨fun g => if g ∈ U then X.ρ g x else 0, fun u g => by
      show (if U.subtype u * g ∈ U then X.ρ (U.subtype u * g) x else 0)
        = X.ρ (U.subtype u) (if g ∈ U then X.ρ g x else 0)
      by_cases hg : g ∈ U
      · have hug : U.subtype u * g ∈ U := U.mul_mem u.2 hg
        rw [if_pos hg, if_pos hug, map_mul, Module.End.mul_apply]
      · have hug : U.subtype u * g ∉ U := fun h => hg (by simpa using U.mul_mem (U.inv_mem u.2) h)
        rw [if_neg hg, if_neg hug, map_zero]⟩
  refine ⟨y, ?_⟩
  rw [hτ]
  have h1 : ∀ c : G ⧸ U, c ≠ (QuotientGroup.mk 1 : G ⧸ U) → X.ρ c.out ((y : G → X) (c.out)⁻¹) = 0 := by
    intro c hc
    have hout : c.out ∉ U := fun h => hc (by
      rw [← QuotientGroup.out_eq' c, QuotientGroup.eq]
      simpa using U.inv_mem h)
    have hout' : (c.out)⁻¹ ∉ U := fun h => hout (by simpa using U.inv_mem h)
    show X.ρ c.out (if (c.out)⁻¹ ∈ U then X.ρ (c.out)⁻¹ x else 0) = 0
    rw [if_neg hout', map_zero]
  rw [finsum_eq_single _ (QuotientGroup.mk 1 : G ⧸ U) h1]
  have hone : ((QuotientGroup.mk 1 : G ⧸ U).out) ∈ U := by
    have h := QuotientGroup.out_eq' (QuotientGroup.mk (1 : G) : G ⧸ U)
    rw [QuotientGroup.eq, mul_one] at h
    simpa using U.inv_mem h
  have hone' : ((QuotientGroup.mk 1 : G ⧸ U).out)⁻¹ ∈ U := U.inv_mem hone
  show X.ρ (QuotientGroup.mk 1 : G ⧸ U).out
      (if ((QuotientGroup.mk 1 : G ⧸ U).out)⁻¹ ∈ U then X.ρ ((QuotientGroup.mk 1 : G ⧸ U).out)⁻¹ x else 0) = x
  rw [if_pos hone', ← Module.End.mul_apply, ← map_mul, mul_inv_cancel, map_one, Module.End.one_apply]

end P2mS26R5b

theorem solution {k G : Type u} [Field k] [Group G]
    (U : Subgroup G) [U.FiniteIndex]
    {A B C : Rep.{u} k G} (α : A ⟶ B) (β : B ⟶ C)
    (hα : Function.Injective α.hom) (hβ : Function.Surjective β.hom) (hex : ∀ b : B, β.hom b = 0 ↔ ∃ a : A, α.hom a = b)
    (τA : Rep.coind U.subtype (Rep.res U.subtype A) ⟶ A) (τB : Rep.coind U.subtype (Rep.res U.subtype B) ⟶ B) (τC : Rep.coind U.subtype (Rep.res U.subtype C) ⟶ C)
    (hτA : ∀ y : Rep.coind U.subtype (Rep.res U.subtype A), τA.hom y = ∑ᶠ c : G ⧸ U, A.ρ c.out ((y : G → A) (c.out)⁻¹))
    (hτB : ∀ y : Rep.coind U.subtype (Rep.res U.subtype B), τB.hom y = ∑ᶠ c : G ⧸ U, B.ρ c.out ((y : G → B) (c.out)⁻¹))
    (hτC : ∀ y : Rep.coind U.subtype (Rep.res U.subtype C), τC.hom y = ∑ᶠ c : G ⧸ U, C.ρ c.out ((y : G → C) (c.out)⁻¹))
    {KA KB KC : Rep.{u} k G} (iA : KA ⟶ Rep.coind U.subtype (Rep.res U.subtype A)) (iB : KB ⟶ Rep.coind U.subtype (Rep.res U.subtype B)) (iC : KC ⟶ Rep.coind U.subtype (Rep.res U.subtype C))
    (hiA : Function.Injective iA.hom) (hτiA : ∀ y : Rep.coind U.subtype (Rep.res U.subtype A), τA.hom y = 0 ↔ ∃ κ : KA, iA.hom κ = y)
    (hiB : Function.Injective iB.hom) (hτiB : ∀ y : Rep.coind U.subtype (Rep.res U.subtype B), τB.hom y = 0 ↔ ∃ κ : KB, iB.hom κ = y)
    (hiC : Function.Injective iC.hom) (hτiC : ∀ y : Rep.coind U.subtype (Rep.res U.subtype C), τC.hom y = 0 ↔ ∃ κ : KC, iC.hom κ = y)
    (Yα : Rep.coind U.subtype (Rep.res U.subtype A) ⟶ Rep.coind U.subtype (Rep.res U.subtype B)) (Yβ : Rep.coind U.subtype (Rep.res U.subtype B) ⟶ Rep.coind U.subtype (Rep.res U.subtype C))
    (hYα : ∀ (y : Rep.coind U.subtype (Rep.res U.subtype A)) (g : G), ((Yα.hom y : Rep.coind U.subtype (Rep.res U.subtype B)) : G → B) g = α.hom ((y : G → A) g))
    (hYβ : ∀ (y : Rep.coind U.subtype (Rep.res U.subtype B)) (g : G), ((Yβ.hom y : Rep.coind U.subtype (Rep.res U.subtype C)) : G → C) g = β.hom ((y : G → B) g))
    (Kα : KA ⟶ KB) (Kβ : KB ⟶ KC) (hKα : Kα ≫ iB = iA ≫ Yα) (hKβ : Kβ ≫ iC = iB ≫ Yβ) :
    (Function.Injective Yα.hom ∧ Function.Surjective Yβ.hom ∧ ∀ y : Rep.coind U.subtype (Rep.res U.subtype B), Yβ.hom y = 0 ↔ ∃ x : Rep.coind U.subtype (Rep.res U.subtype A), Yα.hom x = y) ∧
    (Function.Injective Kα.hom ∧ Function.Surjective Kβ.hom ∧ ∀ y : KB, Kβ.hom y = 0 ↔ ∃ x : KA, Kα.hom x = y) := by
  classical
  have hcompB : ∀ (κ : KA), iB.hom (Kα.hom κ) = Yα.hom (iA.hom κ) := fun κ => by
    have := congrArg (fun φ => φ.hom κ) hKα
    exact this
  have hcompC : ∀ (κ : KB), iC.hom (Kβ.hom κ) = Yβ.hom (iB.hom κ) := fun κ => by
    have := congrArg (fun φ => φ.hom κ) hKβ
    exact this
  have hβα : ∀ a : A, β.hom (α.hom a) = 0 := fun a => (hex _).2 ⟨a, rfl⟩

  have hYinj : Function.Injective Yα.hom := by
    intro y y' h
    apply Subtype.ext; funext g
    apply hα
    rw [← hYα y g, ← hYα y' g, h]
  have hYsurj : Function.Surjective Yβ.hom := by
    intro y
    obtain ⟨σ, hσ⟩ := β.hom.toLinearMap.exists_rightInverse_of_surjective (LinearMap.range_eq_top.2 hβ)
    have hσ' : ∀ c : C, β.hom (σ c) = c := fun c => LinearMap.congr_fun hσ c

    let s : G → G := fun g => ((QuotientGroup.mk (g⁻¹) : G ⧸ U)).out
    have hsU : ∀ g : G, g * s g ∈ U := by
      intro g
      have h := (QuotientGroup.out_eq' (QuotientGroup.mk (g⁻¹) : G ⧸ U))
      rw [QuotientGroup.eq] at h
      have := U.inv_mem h
      simpa [mul_inv_rev] using this
    have hsmul : ∀ (u : U) (g : G), s (U.subtype u * g) = s g := by
      intro u g
      show ((QuotientGroup.mk ((U.subtype u * g)⁻¹) : G ⧸ U)).out = ((QuotientGroup.mk (g⁻¹) : G ⧸ U)).out
      congr 1
      rw [mul_inv_rev]
      exact QuotientGroup.mk_mul_of_mem _ (U.inv_mem u.2)
    let yB : Rep.coind U.subtype (Rep.res U.subtype B) :=
      ⟨fun g => B.ρ (g * s g) (σ ((y : G → C) ((s g)⁻¹))), fun u g => by
        show B.ρ (U.subtype u * g * s (U.subtype u * g)) (σ ((y : G → C) ((s (U.subtype u * g))⁻¹)))
          = B.ρ (U.subtype u) (B.ρ (g * s g) (σ ((y : G → C) ((s g)⁻¹))))
        rw [hsmul, mul_assoc, map_mul, Module.End.mul_apply]⟩
    refine ⟨yB, Subtype.ext (funext fun g => ?_)⟩
    rw [hYβ]
    show β.hom (B.ρ (g * s g) (σ ((y : G → C) ((s g)⁻¹)))) = (y : G → C) g
    rw [Rep.hom_comm_apply, hσ']
    have := y.2 ⟨g * s g, hsU g⟩ ((s g)⁻¹)
    have e : (U.subtype ⟨g * s g, hsU g⟩) * (s g)⁻¹ = g := by simp [mul_assoc]
    rw [e] at this
    exact this.symm
  have hYex : ∀ y : Rep.coind U.subtype (Rep.res U.subtype B),
      Yβ.hom y = 0 ↔ ∃ x : Rep.coind U.subtype (Rep.res U.subtype A), Yα.hom x = y := by
    intro y
    constructor
    · intro hy
      have hpt : ∀ g : G, ∃ a : A, α.hom a = (y : G → B) g := fun g =>
        (hex _).1 (by rw [← hYβ y g, hy]; rfl)
      choose x hx using hpt
      refine ⟨⟨x, fun u g => hα ?_⟩, Subtype.ext (funext fun g => by rw [hYα]; exact hx g)⟩
      show α.hom (x (U.subtype u * g)) = α.hom (A.ρ (U.subtype u) (x g))
      rw [hx, Rep.hom_comm_apply, hx]
      exact y.2 u g
    · rintro ⟨x, rfl⟩
      apply Subtype.ext; funext g
      rw [hYβ, hYα, hβα]
      rfl

  have hτBA : ∀ x, τB.hom (Yα.hom x) = α.hom (τA.hom x) :=
    P2mS26R5b.trace_post U α τA τB hτA hτB Yα hYα
  have hτCB : ∀ y, τC.hom (Yβ.hom y) = β.hom (τB.hom y) :=
    P2mS26R5b.trace_post U β τB τC hτB hτC Yβ hYβ
  have hτAsurj := P2mS26R5b.trace_surjective U A τA hτA
  have hτiB0 : ∀ κ : KB, τB.hom (iB.hom κ) = 0 := fun κ => (hτiB _).2 ⟨κ, rfl⟩
  refine ⟨⟨hYinj, hYsurj, hYex⟩, ?_, ?_, ?_⟩
  ·
    intro κ κ' h
    apply hiA
    apply hYinj
    rw [← hcompB, ← hcompB, h]
  ·
    intro κC
    obtain ⟨yB, hyB⟩ := hYsurj (iC.hom κC)
    have h1 : β.hom (τB.hom yB) = 0 := by
      rw [← hτCB, hyB]
      exact (hτiC _).2 ⟨κC, rfl⟩
    obtain ⟨a, ha⟩ := (hex _).1 h1
    obtain ⟨yA, hyA⟩ := hτAsurj a
    have h2 : τB.hom (yB - Yα.hom yA) = 0 := by
      rw [map_sub, hτBA, hyA, ha, sub_self]
    obtain ⟨κB, hκB⟩ := (hτiB _).1 h2
    refine ⟨κB, hiC ?_⟩
    rw [hcompC, hκB, map_sub, hyB, (hYex _).2 ⟨yA, rfl⟩, sub_zero]
  ·
    intro κ
    constructor
    · intro hκ
      have h1 : Yβ.hom (iB.hom κ) = 0 := by rw [← hcompC, hκ, map_zero]
      obtain ⟨x, hx⟩ := (hYex _).1 h1
      have h2 : τA.hom x = 0 := by
        apply hα
        rw [← hτBA, hx, hτiB0, map_zero]
      obtain ⟨κA, hκA⟩ := (hτiA _).1 h2
      refine ⟨κA, hiB ?_⟩
      rw [hcompB, hκA, hx]
    · rintro ⟨κA, rfl⟩
      apply hiC
      rw [hcompC, hcompB, (hYex _).2 ⟨iA.hom κA, rfl⟩, map_zero]

end S_Rep_shortExact_coind_ker_trace
end P2MW

-- merged from Theorems/Thm_Rep_shortExact_coind_ker_trace.lean
section
set_option autoImplicit false
universe u
open CategoryTheory
theorem Rep.shortExact_coind_ker_trace {k G : Type u} [Field k] [Group G]
    (U : Subgroup G) [U.FiniteIndex]
    {A B C : Rep.{u} k G} (α : A ⟶ B) (β : B ⟶ C)
    (hα : Function.Injective α.hom) (hβ : Function.Surjective β.hom) (hex : ∀ b : B, β.hom b = 0 ↔ ∃ a : A, α.hom a = b)
    (τA : Rep.coind U.subtype (Rep.res U.subtype A) ⟶ A) (τB : Rep.coind U.subtype (Rep.res U.subtype B) ⟶ B) (τC : Rep.coind U.subtype (Rep.res U.subtype C) ⟶ C)
    (hτA : ∀ y : Rep.coind U.subtype (Rep.res U.subtype A), τA.hom y = ∑ᶠ c : G ⧸ U, A.ρ c.out ((y : G → A) (c.out)⁻¹))
    (hτB : ∀ y : Rep.coind U.subtype (Rep.res U.subtype B), τB.hom y = ∑ᶠ c : G ⧸ U, B.ρ c.out ((y : G → B) (c.out)⁻¹))
    (hτC : ∀ y : Rep.coind U.subtype (Rep.res U.subtype C), τC.hom y = ∑ᶠ c : G ⧸ U, C.ρ c.out ((y : G → C) (c.out)⁻¹))
    {KA KB KC : Rep.{u} k G} (iA : KA ⟶ Rep.coind U.subtype (Rep.res U.subtype A)) (iB : KB ⟶ Rep.coind U.subtype (Rep.res U.subtype B)) (iC : KC ⟶ Rep.coind U.subtype (Rep.res U.subtype C))
    (hiA : Function.Injective iA.hom) (hτiA : ∀ y : Rep.coind U.subtype (Rep.res U.subtype A), τA.hom y = 0 ↔ ∃ κ : KA, iA.hom κ = y)
    (hiB : Function.Injective iB.hom) (hτiB : ∀ y : Rep.coind U.subtype (Rep.res U.subtype B), τB.hom y = 0 ↔ ∃ κ : KB, iB.hom κ = y)
    (hiC : Function.Injective iC.hom) (hτiC : ∀ y : Rep.coind U.subtype (Rep.res U.subtype C), τC.hom y = 0 ↔ ∃ κ : KC, iC.hom κ = y)
    (Yα : Rep.coind U.subtype (Rep.res U.subtype A) ⟶ Rep.coind U.subtype (Rep.res U.subtype B)) (Yβ : Rep.coind U.subtype (Rep.res U.subtype B) ⟶ Rep.coind U.subtype (Rep.res U.subtype C))
    (hYα : ∀ (y : Rep.coind U.subtype (Rep.res U.subtype A)) (g : G), ((Yα.hom y : Rep.coind U.subtype (Rep.res U.subtype B)) : G → B) g = α.hom ((y : G → A) g))
    (hYβ : ∀ (y : Rep.coind U.subtype (Rep.res U.subtype B)) (g : G), ((Yβ.hom y : Rep.coind U.subtype (Rep.res U.subtype C)) : G → C) g = β.hom ((y : G → B) g))
    (Kα : KA ⟶ KB) (Kβ : KB ⟶ KC) (hKα : Kα ≫ iB = iA ≫ Yα) (hKβ : Kβ ≫ iC = iB ≫ Yβ) :
    (Function.Injective Yα.hom ∧ Function.Surjective Yβ.hom ∧ ∀ y : Rep.coind U.subtype (Rep.res U.subtype B), Yβ.hom y = 0 ↔ ∃ x : Rep.coind U.subtype (Rep.res U.subtype A), Yα.hom x = y) ∧
    (Function.Injective Kα.hom ∧ Function.Surjective Kβ.hom ∧ ∀ y : KB, Kβ.hom y = 0 ↔ ∃ x : KA, Kα.hom x = y) := by p2m_exact_reverting @_root_.P2MW.S_Rep_shortExact_coind_ker_trace.solution

end
