import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.ModuleCat.ChangeOfRings
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Sheaves.Presheaf
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Adjunction.Unique
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Category.TopCat.Opens
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Sheaves.Init
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AutomorphicForm_LocalFunctionSpace_exists_smul_eq_of_irreducible_of_admissible

set_option autoImplicit false

private def fixedMembers {G : Type*} [Group G] (S : Submodule ℂ (G → ℂ)) (K : Subgroup G) : Submodule ℂ (G → ℂ) where
  carrier := {W | W ∈ S ∧ ∀ k ∈ K, (fun g => W (g * k)) = W}
  add_mem' := by
    rintro a b ⟨haS, ha⟩ ⟨hbS, hb⟩
    refine ⟨S.add_mem haS hbS, fun k hk => ?_⟩
    funext g
    show a (g * k) + b (g * k) = a g + b g
    rw [congrFun (ha k hk) g, congrFun (hb k hk) g]
  zero_mem' := ⟨S.zero_mem, fun _ _ => rfl⟩
  smul_mem' := by
    rintro c a ⟨haS, ha⟩
    refine ⟨S.smul_mem c haS, fun k hk => ?_⟩
    funext g
    show c * a (g * k) = c * a g
    rw [congrFun (ha k hk) g]

theorem solution
    (p : IsDedekindDomain.HeightOneSpectrum (NumberField.RingOfIntegers ℚ))
    (S : Submodule ℂ (GL (Fin 2) (p.adicCompletion ℚ) → ℂ))
    (hstab : ∀ W ∈ S, ∀ k : GL (Fin 2) (p.adicCompletion ℚ), (fun g => W (g * k)) ∈ S)
    (hsm : ∀ W ∈ S, ∃ K : Subgroup (GL (Fin 2) (p.adicCompletion ℚ)),
      IsOpen (K : Set (GL (Fin 2) (p.adicCompletion ℚ))) ∧ ∀ k ∈ K, (fun g => W (g * k)) = W)
    (hirr : ∀ T : Submodule ℂ (GL (Fin 2) (p.adicCompletion ℚ) → ℂ), T ≤ S →
      (∀ W ∈ T, ∀ k : GL (Fin 2) (p.adicCompletion ℚ), (fun g => W (g * k)) ∈ T) → T = ⊥ ∨ T = S)
    (hadm : ∀ K : Subgroup (GL (Fin 2) (p.adicCompletion ℚ)), IsOpen (K : Set (GL (Fin 2) (p.adicCompletion ℚ))) →
      ∀ T : Submodule ℂ (GL (Fin 2) (p.adicCompletion ℚ) → ℂ), T ≤ S →
        (∀ W ∈ T, ∀ k ∈ K, (fun g => W (g * k)) = W) → FiniteDimensional ℂ T)
    (Φ : (GL (Fin 2) (p.adicCompletion ℚ) → ℂ) →ₗ[ℂ] (GL (Fin 2) (p.adicCompletion ℚ) → ℂ))
    (hΦS : ∀ W ∈ S, Φ W ∈ S)
    (hΦρ : ∀ W ∈ S, ∀ k : GL (Fin 2) (p.adicCompletion ℚ), Φ (fun g => W (g * k)) = fun g => Φ W (g * k)) :
    ∃ c : ℂ, ∀ W ∈ S, Φ W = c • W := by
  by_cases hne : S = ⊥
  · refine ⟨0, fun W hW => ?_⟩
    rw [hne, Submodule.mem_bot] at hW
    rw [hW, map_zero, zero_smul]
  obtain ⟨W₀, hW₀S, hW₀⟩ := (Submodule.ne_bot_iff S).mp hne
  obtain ⟨K, hKopen, hKfix⟩ := hsm W₀ hW₀S

  have hTS : fixedMembers S K ≤ S := fun _ hW => hW.1
  haveI : FiniteDimensional ℂ (fixedMembers S K) := hadm K hKopen _ hTS fun _ hW => hW.2
  have hW₀T : W₀ ∈ fixedMembers S K := ⟨hW₀S, hKfix⟩
  haveI : Nontrivial (fixedMembers S K) :=
    ⟨⟨⟨W₀, hW₀T⟩, 0, fun h => hW₀ (by simpa using congrArg Subtype.val h)⟩⟩
  have hΦT : ∀ W ∈ fixedMembers S K, Φ W ∈ fixedMembers S K := by
    intro W hW
    refine ⟨hΦS W hW.1, fun k hk => ?_⟩
    have h := hΦρ W hW.1 k
    rw [hW.2 k hk] at h
    exact h.symm

  obtain ⟨c, hc⟩ := Module.End.exists_eigenvalue (Φ.restrict hΦT)
  obtain ⟨v, hv⟩ := hc.exists_hasEigenvector
  have hv1 : Φ (v : GL (Fin 2) (p.adicCompletion ℚ) → ℂ) = c • (v : GL (Fin 2) (p.adicCompletion ℚ) → ℂ) := by
    have h := congrArg Subtype.val (Module.End.mem_eigenspace_iff.mp hv.1)
    simpa using h
  refine ⟨c, ?_⟩

  have hUS : S ⊓ LinearMap.ker (Φ - c • LinearMap.id) ≤ S := inf_le_left
  have hmem : ∀ W, W ∈ S ⊓ LinearMap.ker (Φ - c • LinearMap.id) ↔ W ∈ S ∧ Φ W = c • W := by
    intro W
    rw [Submodule.mem_inf, LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply,
      sub_eq_zero]
  have hUstab : ∀ W ∈ S ⊓ LinearMap.ker (Φ - c • LinearMap.id), ∀ k : GL (Fin 2) (p.adicCompletion ℚ),
      (fun g => W (g * k)) ∈ S ⊓ LinearMap.ker (Φ - c • LinearMap.id) := by
    intro W hW k
    obtain ⟨hWS, hWc⟩ := (hmem W).mp hW
    refine (hmem _).mpr ⟨hstab W hWS k, ?_⟩
    rw [hΦρ W hWS k, hWc]
    rfl
  have hUne : S ⊓ LinearMap.ker (Φ - c • LinearMap.id) ≠ ⊥ := by
    intro hU
    apply hv.2
    apply Subtype.ext
    have hvU : (v : GL (Fin 2) (p.adicCompletion ℚ) → ℂ) ∈ S ⊓ LinearMap.ker (Φ - c • LinearMap.id) :=
      (hmem _).mpr ⟨v.2.1, hv1⟩
    rw [hU] at hvU
    exact (Submodule.mem_bot ℂ).mp hvU
  rcases hirr _ hUS hUstab with h | h
  · exact absurd h hUne
  · intro W hW
    rw [← h] at hW
    exact ((hmem W).mp hW).2

end S_AutomorphicForm_LocalFunctionSpace_exists_smul_eq_of_irreducible_of_admissible
end P2MW

-- merged from Theorems/Thm_AutomorphicForm_LocalFunctionSpace_exists_smul_eq_of_irreducible_of_admissible.lean
section
set_option autoImplicit false

theorem AutomorphicForm.LocalFunctionSpace.exists_smul_eq_of_irreducible_of_admissible
    (p : IsDedekindDomain.HeightOneSpectrum (NumberField.RingOfIntegers ℚ))
    (S : Submodule ℂ (GL (Fin 2) (p.adicCompletion ℚ) → ℂ))
    (hstab : ∀ W ∈ S, ∀ k : GL (Fin 2) (p.adicCompletion ℚ), (fun g => W (g * k)) ∈ S)
    (hsm : ∀ W ∈ S, ∃ K : Subgroup (GL (Fin 2) (p.adicCompletion ℚ)),
      IsOpen (K : Set (GL (Fin 2) (p.adicCompletion ℚ))) ∧ ∀ k ∈ K, (fun g => W (g * k)) = W)
    (hirr : ∀ T : Submodule ℂ (GL (Fin 2) (p.adicCompletion ℚ) → ℂ), T ≤ S →
      (∀ W ∈ T, ∀ k : GL (Fin 2) (p.adicCompletion ℚ), (fun g => W (g * k)) ∈ T) → T = ⊥ ∨ T = S)
    (hadm : ∀ K : Subgroup (GL (Fin 2) (p.adicCompletion ℚ)), IsOpen (K : Set (GL (Fin 2) (p.adicCompletion ℚ))) →
      ∀ T : Submodule ℂ (GL (Fin 2) (p.adicCompletion ℚ) → ℂ), T ≤ S →
        (∀ W ∈ T, ∀ k ∈ K, (fun g => W (g * k)) = W) → FiniteDimensional ℂ T)
    (Φ : (GL (Fin 2) (p.adicCompletion ℚ) → ℂ) →ₗ[ℂ] (GL (Fin 2) (p.adicCompletion ℚ) → ℂ))
    (hΦS : ∀ W ∈ S, Φ W ∈ S)
    (hΦρ : ∀ W ∈ S, ∀ k : GL (Fin 2) (p.adicCompletion ℚ), Φ (fun g => W (g * k)) = fun g => Φ W (g * k)) :
    ∃ c : ℂ, ∀ W ∈ S, Φ W = c • W := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_LocalFunctionSpace_exists_smul_eq_of_irreducible_of_admissible.solution

end
