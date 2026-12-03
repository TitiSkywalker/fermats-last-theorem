import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.InfiniteAdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.Module.Defs
import Mathlib.Analysis.CStarAlgebra.Module.Synonym
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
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
import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.Basic
import Mathlib.NumberTheory.NumberField.Completion.InfinitePlace
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.MetricSpace.Bilipschitz
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_NumberField_mixedEmbedding_contDiff_comp_ringInverse_and_contDiff_mul_twist_of_tsupport_subset_units

set_option autoImplicit false

open NumberField NumberField.InfinitePlace NumberField.mixedEmbedding

open scoped Classical in

theorem solution
    (K : Type) [Field K] [NumberField K] :
    (∀ (F : mixedSpace K → ℂ), ContDiff ℝ (⊤ : ℕ∞) F →
      ∀ (C₀ : Set (mixedSpace K)), IsCompact C₀ → (∀ y ∈ C₀, IsUnit y) → (∀ y, F y ≠ 0 → y ∈ C₀) →
        ContDiff ℝ (⊤ : ℕ∞) (fun y : mixedSpace K => F (Ring.inverse y)) ∧
        IsCompact (Ring.inverse '' C₀) ∧ (∀ y ∈ Ring.inverse '' C₀, IsUnit y) ∧
        ∀ y : mixedSpace K, F (Ring.inverse y) ≠ 0 → y ∈ Ring.inverse '' C₀) ∧
    (∀ (g : mixedSpace K → ℂ), ContDiffOn ℝ (⊤ : ℕ∞) g {y : mixedSpace K | IsUnit y} →
      ∀ (B : (Fin 2 → mixedSpace K) → ℂ), ContDiff ℝ (⊤ : ℕ∞) B → HasCompactSupport B →
      ∀ (Cp : Set ((InfiniteAdeleRing K)ˣ × (InfiniteAdeleRing K)ˣ)), IsCompact Cp →
        (∀ p ∈ tsupport B, ∃ q ∈ Cp,
          p = ![InfiniteAdeleRing.ringEquiv_mixedSpace K ((q.1 : (InfiniteAdeleRing K)ˣ) : InfiniteAdeleRing K),
                InfiniteAdeleRing.ringEquiv_mixedSpace K ((q.2 : (InfiniteAdeleRing K)ˣ) : InfiniteAdeleRing K)]) →
        ContDiff ℝ (⊤ : ℕ∞) (fun p : Fin 2 → mixedSpace K => g (p 0) * B ![p 0, p 1 * Ring.inverse (p 0)]) ∧
        HasCompactSupport (fun p : Fin 2 → mixedSpace K => g (p 0) * B ![p 0, p 1 * Ring.inverse (p 0)]) ∧
        ∀ p ∈ tsupport (fun p : Fin 2 → mixedSpace K => g (p 0) * B ![p 0, p 1 * Ring.inverse (p 0)]),
          ∃ q ∈ (fun q : (InfiniteAdeleRing K)ˣ × (InfiniteAdeleRing K)ˣ => (q.1, q.2 * q.1)) '' Cp,
            p = ![InfiniteAdeleRing.ringEquiv_mixedSpace K ((q.1 : (InfiniteAdeleRing K)ˣ) : InfiniteAdeleRing K),
                  InfiniteAdeleRing.ringEquiv_mixedSpace K ((q.2 : (InfiniteAdeleRing K)ˣ) : InfiniteAdeleRing K)]) := by
  have hUopen : IsOpen {y : mixedSpace K | IsUnit y} := Units.isOpen
  refine ⟨fun F hF C₀ hC₀ hC₀u hF0 => ?_, fun g hg B hB hBcs Cp hCp hBCp => ?_⟩
  ·
    have hcont : ContinuousOn (Ring.inverse : mixedSpace K → mixedSpace K) C₀ := by
      intro y hy
      obtain ⟨u, hu⟩ := hC₀u y hy
      rw [← hu]
      exact (NormedRing.inverse_continuousAt u).continuousWithinAt
    have hKc : IsCompact (Ring.inverse '' C₀) := hC₀.image_of_continuousOn hcont
    have hKu : ∀ y ∈ Ring.inverse '' C₀, IsUnit y := by
      rintro _ ⟨c, hc, rfl⟩
      obtain ⟨u, hu⟩ := hC₀u c hc
      rw [← hu, Ring.inverse_unit]
      exact Units.isUnit _
    have hvan : ∀ y : mixedSpace K, F (Ring.inverse y) ≠ 0 → y ∈ Ring.inverse '' C₀ := by
      intro y hy
      have hc := hF0 _ hy
      have hyu : IsUnit y := by
        by_contra h
        rw [Ring.inverse_non_unit _ h] at hc
        obtain ⟨u, hu⟩ := hC₀u _ hc
        exact not_isUnit_zero (hu ▸ Units.isUnit u)
      obtain ⟨w, rfl⟩ := hyu
      refine ⟨Ring.inverse (w : mixedSpace K), hc, ?_⟩
      rw [Ring.inverse_unit, Ring.inverse_unit, inv_inv]
    refine ⟨?_, hKc, hKu, hvan⟩
    rw [contDiff_iff_contDiffAt]
    intro y
    by_cases hy : IsUnit y
    · obtain ⟨u, rfl⟩ := hy
      exact hF.contDiffAt.comp _ (contDiffAt_ringInverse ℝ u)
    · have hcl : IsClosed (Ring.inverse '' C₀) := hKc.isClosed
      have hy' : y ∉ Ring.inverse '' C₀ := fun h => hy (hKu y h)
      have hev : (fun y : mixedSpace K => F (Ring.inverse y)) =ᶠ[nhds y] fun _ => 0 := by
        filter_upwards [hcl.isOpen_compl.mem_nhds hy'] with y' hy'
        by_contra h
        exact hy' (hvan y' h)
      exact (contDiffAt_const.congr_of_eventuallyEq hev)
  ·
    let ι : (InfiniteAdeleRing K)ˣ → mixedSpace K := fun q =>
      InfiniteAdeleRing.ringEquiv_mixedSpace K ((q : (InfiniteAdeleRing K)ˣ) : InfiniteAdeleRing K)
    have hιc : Continuous ι := by
      have h : (fun x : InfiniteAdeleRing K => InfiniteAdeleRing.ringEquiv_mixedSpace K x) =
          fun x => ((fun (v : {w : InfinitePlace K // IsReal w}) => Completion.extensionEmbeddingOfIsReal v.2 (x v)),
            (fun (v : {w : InfinitePlace K // IsComplex w}) => Completion.extensionEmbedding v.1 (x v))) := by
        funext x; exact InfiniteAdeleRing.ringEquiv_mixedSpace_apply K x
      have hc : Continuous fun x : InfiniteAdeleRing K => InfiniteAdeleRing.ringEquiv_mixedSpace K x := by
        rw [h]
        exact (continuous_pi fun v => (Completion.isometry_extensionEmbeddingOfIsReal v.2).continuous.comp
            (continuous_apply v.1)).prodMk
          (continuous_pi fun v => (Completion.isometry_extensionEmbedding v.1).continuous.comp (continuous_apply v.1))
      exact hc.comp Units.continuous_val
    have hιmul : ∀ a b : (InfiniteAdeleRing K)ˣ, ι (a * b) = ι a * ι b := fun a b => by
      simp only [ι, Units.val_mul, map_mul]
    have hιu : ∀ a : (InfiniteAdeleRing K)ˣ, IsUnit (ι a) := fun a => a.isUnit.map _
    let S : Set (Fin 2 → mixedSpace K) :=
      (fun q : (InfiniteAdeleRing K)ˣ × (InfiniteAdeleRing K)ˣ => ![ι q.1, ι (q.2 * q.1)]) '' Cp
    have hS : IsCompact S := by
      refine hCp.image ?_
      refine continuous_pi fun i => ?_
      fin_cases i
      · exact hιc.comp continuous_fst
      · exact hιc.comp (continuous_snd.mul continuous_fst)

    have hsupp : ∀ p : Fin 2 → mixedSpace K, g (p 0) * B ![p 0, p 1 * Ring.inverse (p 0)] ≠ 0 → p ∈ S := by
      intro p hp
      have hBne : B ![p 0, p 1 * Ring.inverse (p 0)] ≠ 0 := fun h => hp (by rw [h, mul_zero])
      obtain ⟨q, hq, hpq⟩ := hBCp _ (subset_tsupport _ (Function.mem_support.2 hBne))
      have h0 : p 0 = ι q.1 := by have := congr_fun hpq 0; (simp at this; exact this)
      have h1 : p 1 * Ring.inverse (p 0) = ι q.2 := by have := congr_fun hpq 1; (simp at this; exact this)
      refine ⟨q, hq, ?_⟩
      have hu0 : IsUnit (p 0) := by rw [h0]; exact hιu q.1
      have hp1 : p 1 = ι (q.2 * q.1) := by
        rw [hιmul, ← h1, ← h0, mul_assoc, Ring.inverse_mul_cancel _ hu0, mul_one]
      funext i
      fin_cases i
      · simpa using h0.symm
      · simpa using hp1.symm
    have hSu : ∀ p ∈ S, IsUnit (p 0) := by
      rintro _ ⟨q, -, rfl⟩
      simpa using hιu q.1
    refine ⟨?_, ?_, ?_⟩
    · rw [contDiff_iff_contDiffAt]
      intro p
      by_cases hp : IsUnit (p 0)
      · obtain ⟨u, hu⟩ := hp
        have hinv : ContDiffAt ℝ (⊤ : ℕ∞) (fun p : Fin 2 → mixedSpace K => Ring.inverse (p 0)) p := by
          have h := contDiffAt_ringInverse ℝ (n := (⊤ : ℕ∞)) u
          rw [hu] at h
          exact h.comp p (contDiffAt_apply (n := (⊤ : ℕ∞)) ℝ (mixedSpace K) (0 : Fin 2) p)
        have hg' : ContDiffAt ℝ (⊤ : ℕ∞) (fun p : Fin 2 → mixedSpace K => g (p 0)) p :=
          (hg.contDiffAt (hUopen.mem_nhds (hu ▸ u.isUnit))).comp p (contDiffAt_apply (n := (⊤ : ℕ∞)) ℝ (mixedSpace K) (0 : Fin 2) p)
        refine hg'.mul (hB.contDiffAt.comp p ?_)
        refine contDiffAt_pi' fun i => ?_
        fin_cases i
        · simpa using contDiffAt_apply (n := (⊤ : ℕ∞)) ℝ (mixedSpace K) (0 : Fin 2) p
        · simpa using (contDiffAt_apply (n := (⊤ : ℕ∞)) ℝ (mixedSpace K) (1 : Fin 2) p).mul hinv
      · have hcl : IsClosed S := hS.isClosed
        have hpS : p ∉ S := fun h => hp (hSu p h)
        have hev : (fun p : Fin 2 → mixedSpace K => g (p 0) * B ![p 0, p 1 * Ring.inverse (p 0)]) =ᶠ[nhds p]
            fun _ => 0 := by
          filter_upwards [hcl.isOpen_compl.mem_nhds hpS] with p' hp'
          by_contra h
          exact hp' (hsupp p' h)
        exact contDiffAt_const.congr_of_eventuallyEq hev
    · exact HasCompactSupport.intro hS fun p hp => by_contra fun h => hp (hsupp p h)
    · intro p hp
      have hsub : tsupport (fun p : Fin 2 → mixedSpace K => g (p 0) * B ![p 0, p 1 * Ring.inverse (p 0)]) ⊆ S :=
        closure_minimal (fun p hp => hsupp p (Function.mem_support.1 hp)) hS.isClosed
      obtain ⟨q, hq, hpq⟩ := hsub hp
      refine ⟨(q.1, q.2 * q.1), ⟨q, hq, rfl⟩, ?_⟩
      rw [← hpq]

end S_NumberField_mixedEmbedding_contDiff_comp_ringInverse_and_contDiff_mul_twist_of_tsupport_subset_units
end P2MW

-- merged from Theorems/Thm_NumberField_mixedEmbedding_contDiff_comp_ringInverse_and_contDiff_mul_twist_of_tsupport_subset_units.lean
section
set_option autoImplicit false

open NumberField NumberField.InfinitePlace NumberField.mixedEmbedding
open scoped Classical in

theorem NumberField.mixedEmbedding.contDiff_comp_ringInverse_and_contDiff_mul_twist_of_tsupport_subset_units
    (K : Type) [Field K] [NumberField K] :
    (∀ (F : mixedSpace K → ℂ), ContDiff ℝ (⊤ : ℕ∞) F →
      ∀ (C₀ : Set (mixedSpace K)), IsCompact C₀ → (∀ y ∈ C₀, IsUnit y) → (∀ y, F y ≠ 0 → y ∈ C₀) →
        ContDiff ℝ (⊤ : ℕ∞) (fun y : mixedSpace K => F (Ring.inverse y)) ∧
        IsCompact (Ring.inverse '' C₀) ∧ (∀ y ∈ Ring.inverse '' C₀, IsUnit y) ∧
        ∀ y : mixedSpace K, F (Ring.inverse y) ≠ 0 → y ∈ Ring.inverse '' C₀) ∧
    (∀ (g : mixedSpace K → ℂ), ContDiffOn ℝ (⊤ : ℕ∞) g {y : mixedSpace K | IsUnit y} →
      ∀ (B : (Fin 2 → mixedSpace K) → ℂ), ContDiff ℝ (⊤ : ℕ∞) B → HasCompactSupport B →
      ∀ (Cp : Set ((InfiniteAdeleRing K)ˣ × (InfiniteAdeleRing K)ˣ)), IsCompact Cp →
        (∀ p ∈ tsupport B, ∃ q ∈ Cp,
          p = ![InfiniteAdeleRing.ringEquiv_mixedSpace K ((q.1 : (InfiniteAdeleRing K)ˣ) : InfiniteAdeleRing K),
                InfiniteAdeleRing.ringEquiv_mixedSpace K ((q.2 : (InfiniteAdeleRing K)ˣ) : InfiniteAdeleRing K)]) →
        ContDiff ℝ (⊤ : ℕ∞) (fun p : Fin 2 → mixedSpace K => g (p 0) * B ![p 0, p 1 * Ring.inverse (p 0)]) ∧
        HasCompactSupport (fun p : Fin 2 → mixedSpace K => g (p 0) * B ![p 0, p 1 * Ring.inverse (p 0)]) ∧
        ∀ p ∈ tsupport (fun p : Fin 2 → mixedSpace K => g (p 0) * B ![p 0, p 1 * Ring.inverse (p 0)]),
          ∃ q ∈ (fun q : (InfiniteAdeleRing K)ˣ × (InfiniteAdeleRing K)ˣ => (q.1, q.2 * q.1)) '' Cp,
            p = ![InfiniteAdeleRing.ringEquiv_mixedSpace K ((q.1 : (InfiniteAdeleRing K)ˣ) : InfiniteAdeleRing K),
                  InfiniteAdeleRing.ringEquiv_mixedSpace K ((q.2 : (InfiniteAdeleRing K)ˣ) : InfiniteAdeleRing K)]) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_mixedEmbedding_contDiff_comp_ringInverse_and_contDiff_mul_twist_of_tsupport_subset_units.solution

end
