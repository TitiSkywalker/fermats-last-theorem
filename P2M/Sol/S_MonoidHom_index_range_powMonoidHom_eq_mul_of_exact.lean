import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Semilat
import Mathlib.RingTheory.Bialgebra.Hom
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
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Sheaves.Presheaf
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Adjunction.Unique
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Hom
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

namespace P2MW.S_MonoidHom_index_range_powMonoidHom_eq_mul_of_exact

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 3200000

theorem solution {G U F : Type*} [CommGroup G] [CommGroup U]
    [CommGroup F] (ι : U →* G) (φ : G →* F) (hι : Function.Injective ι) (hφ : Function.Surjective φ)
    (hexact : ι.range = φ.ker) {n : ℕ} (hF : ∀ x : F, x ^ n = 1 → x = 1) :
    (powMonoidHom n : G →* G).range.index
      = (powMonoidHom n : F →* F).range.index * (powMonoidHom n : U →* U).range.index := by
  classical

  have h1 : φ.ker ⊔ (powMonoidHom n : G →* G).range = ((powMonoidHom n : F →* F).range).comap φ := by
    apply le_antisymm
    · refine sup_le ?_ ?_
      · intro g hg
        rw [Subgroup.mem_comap, MonoidHom.mem_ker.1 hg]; exact one_mem _
      · rintro _ ⟨g, rfl⟩
        rw [Subgroup.mem_comap, powMonoidHom_apply, map_pow]; exact ⟨φ g, rfl⟩
    · intro g hg
      rw [Subgroup.mem_comap] at hg
      obtain ⟨z, hz⟩ := hg
      obtain ⟨g', rfl⟩ := hφ z
      rw [powMonoidHom_apply, ← map_pow] at hz
      refine Subgroup.mem_sup.2 ⟨g * (g' ^ n)⁻¹, ?_, g' ^ n, ⟨g', rfl⟩, inv_mul_cancel_right g (g' ^ n)⟩
      rw [MonoidHom.mem_ker, map_mul, map_inv, hz, mul_inv_cancel]

  have h3 : ((powMonoidHom n : G →* G).range).relIndex (φ.ker ⊔ (powMonoidHom n : G →* G).range)
      = ((powMonoidHom n : G →* G).range ⊓ φ.ker).relIndex φ.ker := by
    rw [Subgroup.relIndex_sup_right, Subgroup.inf_relIndex_right]

  have h4 : (powMonoidHom n : G →* G).range ⊓ φ.ker = ((powMonoidHom n : U →* U).range).map ι := by
    apply le_antisymm
    · intro x hx'
      obtain ⟨⟨g, rfl⟩, hx⟩ := Subgroup.mem_inf.1 hx'
      rw [MonoidHom.mem_ker, powMonoidHom_apply, map_pow] at hx
      have hg' : g ∈ ι.range := by rw [hexact]; exact hF _ hx
      obtain ⟨u, rfl⟩ := hg'
      exact ⟨u ^ n, ⟨u, rfl⟩, by rw [map_pow, powMonoidHom_apply]⟩
    · rintro _ ⟨_, ⟨u, rfl⟩, rfl⟩
      refine ⟨⟨ι u, by rw [powMonoidHom_apply, powMonoidHom_apply, map_pow]⟩, ?_⟩
      rw [← hexact]; exact ⟨u ^ n, by rw [powMonoidHom_apply, map_pow]⟩

  have h5 : (((powMonoidHom n : U →* U).range).map ι).relIndex φ.ker = ((powMonoidHom n : U →* U).range).index := by
    rw [← hexact, MonoidHom.range_eq_map ι, ← Subgroup.relIndex_comap,
      Subgroup.comap_map_eq_self_of_injective hι, Subgroup.relIndex_top_right]
  calc ((powMonoidHom n : G →* G).range).index
      = ((powMonoidHom n : G →* G).range).relIndex (φ.ker ⊔ (powMonoidHom n : G →* G).range)
          * (φ.ker ⊔ (powMonoidHom n : G →* G).range).index := (Subgroup.relIndex_mul_index le_sup_right).symm
    _ = ((powMonoidHom n : G →* G).range ⊓ φ.ker).relIndex φ.ker * ((powMonoidHom n : F →* F).range).index := by
          rw [h3, h1, Subgroup.index_comap_of_surjective _ hφ]
    _ = _ := by rw [h4, h5, mul_comm]

end S_MonoidHom_index_range_powMonoidHom_eq_mul_of_exact
end P2MW

-- merged from Theorems/Thm_MonoidHom_index_range_powMonoidHom_eq_mul_of_exact.lean
section
set_option autoImplicit false
theorem MonoidHom.index_range_powMonoidHom_eq_mul_of_exact {G U F : Type*} [CommGroup G] [CommGroup U]
    [CommGroup F] (ι : U →* G) (φ : G →* F) (hι : Function.Injective ι) (hφ : Function.Surjective φ)
    (hexact : ι.range = φ.ker) {n : ℕ} (hF : ∀ x : F, x ^ n = 1 → x = 1) :
    (powMonoidHom n : G →* G).range.index
      = (powMonoidHom n : F →* F).range.index * (powMonoidHom n : U →* U).range.index := by p2m_exact_reverting @_root_.P2MW.S_MonoidHom_index_range_powMonoidHom_eq_mul_of_exact.solution

end
