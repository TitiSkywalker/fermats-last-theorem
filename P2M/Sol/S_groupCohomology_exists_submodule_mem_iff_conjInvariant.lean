import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_groupCohomology_exists_submodule_mem_iff_conjInvariant

set_option autoImplicit false

universe u

open CategoryTheory groupCohomology

theorem solution
    {k G : Type u} [CommRing k] [Group G] (A : Rep.{u} k G) (S : Subgroup G) :
    ∃ V : Submodule k (H1 (Rep.res S.subtype A)), ∀ x, x ∈ V ↔
      ∃ c : cocycles₁ (Rep.res S.subtype A), H1π _ c = x ∧
        ∀ g : G, ∃ a : A, ∀ s t : S, (g⁻¹ * s * g : G) = t →
          A.ρ g (c t) - c s = A.ρ (s : G) a - a := by
  classical
  let P : cocycles₁ (Rep.res S.subtype A) → Prop := fun c =>
    ∀ g : G, ∃ a : A, ∀ s t : S, (g⁻¹ * s * g : G) = t → A.ρ g (c t) - c s = A.ρ (s : G) a - a
  have hP0 : P 0 := fun g => ⟨0, fun s t _ => by
    rw [show (0 : cocycles₁ (Rep.res S.subtype A)) t = 0 from rfl,
      show (0 : cocycles₁ (Rep.res S.subtype A)) s = 0 from rfl, map_zero, map_zero, sub_zero]⟩
  have hPadd : ∀ c c', P c → P c' → P (c + c') := by
    intro c c' hc hc' g
    obtain ⟨a, ha⟩ := hc g
    obtain ⟨a', ha'⟩ := hc' g
    refine ⟨a + a', fun s t hst => ?_⟩
    have e1 := ha s t hst
    have e2 := ha' s t hst
    have hadd : ∀ u : S, (c + c') u = c u + c' u := fun u => rfl
    rw [hadd, hadd, map_add]
    calc A.ρ g (c t) + A.ρ g (c' t) - (c s + c' s)
        = (A.ρ g (c t) - c s) + (A.ρ g (c' t) - c' s) := by abel
      _ = (A.ρ (s : G) a - a) + (A.ρ (s : G) a' - a') := by rw [e1, e2]
      _ = A.ρ (s : G) (a + a') - (a + a') := by rw [map_add]; abel
  have hPsmul : ∀ (r : k) c, P c → P (r • c) := by
    intro r c hc g
    obtain ⟨a, ha⟩ := hc g
    refine ⟨r • a, fun s t hst => ?_⟩
    have hsm : ∀ u : S, (r • c) u = r • c u := fun u => rfl
    rw [hsm, hsm, map_smul, map_smul, ← smul_sub, ha s t hst, smul_sub]
  refine ⟨{ carrier := {x | ∃ c, H1π _ c = x ∧ P c}
            zero_mem' := ⟨0, map_zero _, hP0⟩
            add_mem' := ?_
            smul_mem' := ?_ }, fun x => Iff.rfl⟩
  · rintro x y ⟨c, rfl, hc⟩ ⟨c', rfl, hc'⟩
    exact ⟨c + c', map_add _ _ _, hPadd c c' hc hc'⟩
  · rintro r x ⟨c, rfl, hc⟩
    exact ⟨r • c, map_smul _ _ _, hPsmul r c hc⟩

end S_groupCohomology_exists_submodule_mem_iff_conjInvariant
end P2MW

-- merged from Theorems/Thm_groupCohomology_exists_submodule_mem_iff_conjInvariant.lean
section
set_option autoImplicit false

universe u

open CategoryTheory groupCohomology
theorem groupCohomology.exists_submodule_mem_iff_conjInvariant
    {k G : Type u} [CommRing k] [Group G] (A : Rep.{u} k G) (S : Subgroup G) :
    ∃ V : Submodule k (H1 (Rep.res S.subtype A)), ∀ x, x ∈ V ↔
      ∃ c : cocycles₁ (Rep.res S.subtype A), H1π _ c = x ∧
        ∀ g : G, ∃ a : A, ∀ s t : S, (g⁻¹ * s * g : G) = t →
          A.ρ g (c t) - c s = A.ρ (s : G) a - a := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_exists_submodule_mem_iff_conjInvariant.solution

end
