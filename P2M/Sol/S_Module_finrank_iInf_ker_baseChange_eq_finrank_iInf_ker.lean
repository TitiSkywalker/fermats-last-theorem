import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.BddLat
import Mathlib.Order.CountableDenseLinearOrder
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
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_finrank_iInf_ker_baseChange_eq_finrank_iInf_ker

open scoped TensorProduct

namespace G2Aux

open Submodule

theorem exists_finset_iInf_eq {R M : Type*} [Ring R] [AddCommGroup M] [Module R M] [IsArtinian R M]
    {ι : Type*} (S : ι → Submodule R M) : ∃ s : Finset ι, ⨅ i, S i = ⨅ i ∈ s, S i := by
  classical
  obtain ⟨m, ⟨s₀, rfl⟩, hmin⟩ := IsArtinian.set_has_minimal (R := R) (M := M)
    (Set.range fun s : Finset ι => ⨅ i ∈ s, S i) ⟨_, ∅, rfl⟩
  refine ⟨s₀, le_antisymm (le_iInf₂ fun i _ => iInf_le S i) (le_iInf fun j => ?_)⟩
  have hle : (⨅ i ∈ insert j s₀, S i) ≤ ⨅ i ∈ s₀, S i :=
    biInf_mono fun i hi => Finset.mem_insert_of_mem hi
  have hnlt : ¬ (⨅ i ∈ insert j s₀, S i) < ⨅ i ∈ s₀, S i := hmin _ ⟨insert j s₀, rfl⟩
  have heq : (⨅ i ∈ insert j s₀, S i) = ⨅ i ∈ s₀, S i := (eq_or_lt_of_le hle).resolve_right hnlt
  rw [← heq]
  exact biInf_le _ (Finset.mem_insert_self j s₀)

theorem baseChange_le_ker {F : Type*} [CommRing F] (K : Type*) [CommRing K] [Algebra F K]
    {V W : Type*} [AddCommGroup V] [Module F V] [AddCommGroup W] [Module F W]
    (f : V →ₗ[F] W) : (LinearMap.ker f).baseChange K ≤ LinearMap.ker (f.baseChange K) := by
  rw [Submodule.baseChange_eq_span, Submodule.span_le]
  rintro _ ⟨w, hw, rfl⟩
  simp only [SetLike.mem_coe, LinearMap.mem_ker] at hw ⊢
  rw [TensorProduct.mk_apply, LinearMap.baseChange_tmul, LinearMap.mem_ker.mp hw, TensorProduct.tmul_zero]

end G2Aux

open G2Aux in
theorem solution
    (F : Type) [Field F] (K : Type) [Field K] [Algebra F K]
    (V : Type) [AddCommGroup V] [Module F V] [Module.Finite F V]
    {ι : Type} (T : ι → (V →ₗ[F] V)) :
    Module.finrank K ↥(⨅ i, LinearMap.ker ((T i).baseChange K)) =
      Module.finrank F ↥(⨅ i, LinearMap.ker (T i)) := by
  classical
  set W : Submodule F V := ⨅ i, LinearMap.ker (T i) with hW

  have key : (⨅ i, LinearMap.ker ((T i).baseChange K)) = W.baseChange K := by
    apply le_antisymm
    ·
      haveI : IsArtinian F V := inferInstance
      obtain ⟨s, hs⟩ := exists_finset_iInf_eq (fun i => LinearMap.ker (T i))

      let Φ : V →ₗ[F] (↥s → V) := LinearMap.pi fun i : ↥s => T (i : ι)
      have hkerΦ : LinearMap.ker Φ = W := by
        rw [hW, hs, LinearMap.ker_pi]
        ext v
        simp only [Submodule.mem_iInf]
        exact ⟨fun h i hi => h ⟨i, hi⟩, fun h i => h i i.2⟩

      let Φbar : (V ⧸ W) →ₗ[F] (↥s → V) := W.liftQ Φ hkerΦ.ge
      have hΦbar : LinearMap.ker Φbar = ⊥ := Submodule.ker_liftQ_eq_bot _ _ _ hkerΦ.le
      obtain ⟨Ψ, hΨ⟩ := LinearMap.exists_leftInverse_of_injective Φbar hΦbar
      have hinjK : Function.Injective (Φbar.baseChange K) := by
        intro a b hab
        have := congrArg (Ψ.baseChange K) hab
        rwa [← LinearMap.comp_apply, ← LinearMap.comp_apply, ← LinearMap.baseChange_comp, hΨ,
          LinearMap.baseChange_id, LinearMap.id_apply, LinearMap.id_apply] at this

      have hex : Function.Exact (W.subtype.baseChange K) (W.mkQ.baseChange K) := by
        have h := lTensor_exact K (LinearMap.exact_subtype_mkQ W) (Submodule.mkQ_surjective W)
        intro x
        have hx := h x
        simp only [← LinearMap.baseChange_eq_ltensor] at hx
        rw [hx]
      intro x hx

      have h0 : (W.mkQ.baseChange K) x = 0 := by
        apply hinjK
        rw [map_zero, ← LinearMap.comp_apply, ← LinearMap.baseChange_comp, Submodule.liftQ_mkQ]

        apply (TensorProduct.piRight F K K (fun _ : ↥s => V)).injective
        rw [map_zero]
        funext i
        have hcomp : ∀ y : K ⊗[F] V, TensorProduct.piRight F K K (fun _ : ↥s => V) (Φ.baseChange K y) i
            = (T (i : ι)).baseChange K y := by
          intro y
          induction y using TensorProduct.induction_on with
          | zero => simp
          | tmul k v => simp [Φ]
          | add a b ha hb => simp only [map_add, Pi.add_apply, ha, hb]
        rw [hcomp, Pi.zero_apply]
        exact (Submodule.mem_iInf _).mp hx (i : ι)
      obtain ⟨y, hy⟩ := (hex x).mp h0
      exact ⟨y, hy⟩
    · rw [hW]
      refine le_iInf fun i => (Submodule.baseChange_mono _ (iInf_le _ i)).trans ?_
      exact baseChange_le_ker K (T i)
  rw [key]

  rw [← (Submodule.toBaseChange.toLinearEquiv K W).finrank_eq, Module.finrank_baseChange]

end S_Module_finrank_iInf_ker_baseChange_eq_finrank_iInf_ker
end P2MW

-- merged from Theorems/Thm_Module_finrank_iInf_ker_baseChange_eq_finrank_iInf_ker.lean
section
open scoped TensorProduct

theorem Module.finrank_iInf_ker_baseChange_eq_finrank_iInf_ker
    (F : Type) [Field F] (K : Type) [Field K] [Algebra F K]
    (V : Type) [AddCommGroup V] [Module F V] [Module.Finite F V]
    {ι : Type} (T : ι → (V →ₗ[F] V)) :
    Module.finrank K ↥(⨅ i, LinearMap.ker ((T i).baseChange K)) =
      Module.finrank F ↥(⨅ i, LinearMap.ker (T i)) := by p2m_exact_reverting @_root_.P2MW.S_Module_finrank_iInf_ker_baseChange_eq_finrank_iInf_ker.solution

end
