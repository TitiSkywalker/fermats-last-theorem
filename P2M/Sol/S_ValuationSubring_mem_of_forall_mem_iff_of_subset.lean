import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.LocalSubring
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Geometry.Manifold.Sheaf.Smooth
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.LocalSubring
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Integral
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationSubring_mem_of_forall_mem_iff_of_subset

set_option autoImplicit false
set_option maxHeartbeats 8000000

open IsLocalRing

theorem solution
    {F : Type*} [Field F] (K : Subfield F) (O V : ValuationSubring F)
    (hKV : ∀ e ∈ K, e ∈ O → e ∈ V) (g : F)
    (hg : ∀ V' : ValuationSubring F, (∀ e ∈ K, e ∈ V' ↔ e ∈ O) → g ∈ V') :
    g ∈ V := by
  classical

  set W : ValuationSubring K := O.comap K.subtype with hW
  let ιWV : ↥W →+* ↥V :=
    { toFun := fun w => ⟨(w : K), hKV _ w.1.2 w.2⟩
      map_one' := rfl, map_mul' := fun _ _ => rfl
      map_zero' := rfl, map_add' := fun _ _ => rfl }

  let ρ : ↥W →+* ResidueField ↥V := (residue ↥V).comp ιWV
  let S : LocalSubring (ResidueField ↥V) := LocalSubring.range ρ

  obtain ⟨Vt, hVt⟩ := S.exists_le_valuationSubring
  obtain ⟨hSle, hSloc⟩ := hVt

  have hρloc : IsLocalHom ρ.rangeRestrict :=
    IsLocalHom.of_surjective ρ.rangeRestrict ρ.rangeRestrict_surjective

  have hunit_inv : ∀ f (hfV : f ∈ V), IsUnit (⟨f, hfV⟩ : ↥V) → f ≠ 0 →
      ∃ hfiV : f⁻¹ ∈ V, residue ↥V ⟨f⁻¹, hfiV⟩ = (residue ↥V ⟨f, hfV⟩)⁻¹ := by
    intro f hfV hfu hf0
    have hfiV : f⁻¹ ∈ V := by
      have h1 : ((hfu.unit⁻¹ : (↥V)ˣ) : ↥V).1 = f⁻¹ := by
        have h2 : f * ((hfu.unit⁻¹ : (↥V)ˣ) : ↥V).1 = 1 :=
          congrArg Subtype.val (hfu.unit_spec ▸ hfu.unit.mul_inv)
        exact eq_inv_of_mul_eq_one_right h2
      exact h1 ▸ ((hfu.unit⁻¹ : (↥V)ˣ) : ↥V).2
    refine ⟨hfiV, ?_⟩
    apply eq_inv_of_mul_eq_one_left
    rw [← map_mul, show (⟨f⁻¹, hfiV⟩ : ↥V) * ⟨f, hfV⟩ = 1 from
      Subtype.ext (inv_mul_cancel₀ hf0), map_one]

  let V₀ : ValuationSubring F :=
    { carrier := {f | ∃ hf : f ∈ V, residue ↥V ⟨f, hf⟩ ∈ Vt}
      one_mem' := ⟨V.one_mem, by rw [show (⟨1,_⟩:↥V)=1 from rfl, map_one]; exact Vt.one_mem⟩
      mul_mem' := fun ⟨ha, hra⟩ ⟨hb, hrb⟩ => ⟨mul_mem ha hb, by
        rw [show (⟨_,_⟩:↥V)=⟨_,ha⟩*⟨_,hb⟩ from rfl, map_mul]; exact mul_mem hra hrb⟩
      zero_mem' := ⟨V.zero_mem, by rw [show (⟨0,_⟩:↥V)=0 from rfl, map_zero]; exact Vt.zero_mem⟩
      add_mem' := fun ⟨ha, hra⟩ ⟨hb, hrb⟩ => ⟨add_mem ha hb, by
        rw [show (⟨_,_⟩:↥V)=⟨_,ha⟩+⟨_,hb⟩ from rfl, map_add]; exact add_mem hra hrb⟩
      neg_mem' := fun ⟨ha, hra⟩ => ⟨neg_mem ha, by
        rw [show (⟨_,_⟩:↥V)=-⟨_,ha⟩ from rfl, map_neg]; exact neg_mem hra⟩
      mem_or_inv_mem' := by
        intro f
        rcases V.mem_or_inv_mem f with hfV | hfiV
        · by_cases hfu : IsUnit (⟨f, hfV⟩ : ↥V)
          · by_cases hf0 : f = 0
            · exact Or.inl ⟨hf0 ▸ V.zero_mem, by
                simp only [hf0, show (⟨0,_⟩:↥V)=0 from rfl, map_zero]; exact Vt.zero_mem⟩
            obtain ⟨hfiV, hres⟩ := hunit_inv f hfV hfu hf0
            rcases Vt.mem_or_inv_mem (residue ↥V ⟨f, hfV⟩) with hr | hr
            · exact Or.inl ⟨hfV, hr⟩
            · exact Or.inr ⟨hfiV, hres ▸ hr⟩
          · exact Or.inl ⟨hfV, by
              rw [show residue ↥V ⟨f,hfV⟩ = 0 from
                (residue_eq_zero_iff _).mpr ((mem_maximalIdeal _).mpr hfu)]
              exact Vt.zero_mem⟩
        · by_cases hfiu : IsUnit (⟨f⁻¹, hfiV⟩ : ↥V)
          · by_cases hf0 : f = 0
            · exact Or.inl ⟨hf0 ▸ V.zero_mem, by
                simp only [hf0, show (⟨0,_⟩:↥V)=0 from rfl, map_zero]; exact Vt.zero_mem⟩
            have hfi0 : f⁻¹ ≠ 0 := inv_ne_zero hf0
            obtain ⟨hfV', hres⟩ := hunit_inv f⁻¹ hfiV hfiu hfi0
            simp only [inv_inv] at hfV' hres
            rcases Vt.mem_or_inv_mem (residue ↥V ⟨f⁻¹, hfiV⟩) with hr | hr
            · exact Or.inr ⟨hfiV, hr⟩
            · exact Or.inl ⟨hfV', hres ▸ hr⟩
          · exact Or.inr ⟨hfiV, by
              rw [show residue ↥V ⟨f⁻¹,hfiV⟩ = 0 from
                (residue_eq_zero_iff _).mpr ((mem_maximalIdeal _).mpr hfiu)]
              exact Vt.zero_mem⟩ }
  have hV₀V : V₀ ≤ V := fun f ⟨hf, _⟩ => hf

  have hV₀K : ∀ e ∈ K, e ∈ V₀ ↔ e ∈ O := by
    intro e heK
    constructor
    · rintro ⟨heV, hre⟩
      by_contra heO
      have he0 : e ≠ 0 := fun h => heO (h ▸ O.zero_mem)
      have heW : (⟨e, heK⟩ : K) ∉ W := heO
      have heiNon : (⟨e, heK⟩ : K)⁻¹ ∈ W.nonunits :=
        W.inv_mem_nonunits_iff.mpr (Or.inr heW)
      have heiW : (⟨e, heK⟩ : K)⁻¹ ∈ W :=
        (W.valuation_le_one_iff _).mp (W.mem_nonunits_iff.mp heiNon).le
      have heimax : (⟨_, heiW⟩ : ↥W) ∈ maximalIdeal ↥W :=
        W.coe_mem_nonunits_iff.mp heiNon

      have hρei_nonunitS : ¬ IsUnit (ρ.rangeRestrict ⟨_, heiW⟩) :=
        fun hu => (mem_maximalIdeal _).mp heimax (hρloc.1 _ hu)
      have hρei_nonunitVt : ¬ IsUnit
          (⟨ρ ⟨_, heiW⟩, hSle (RingHom.mem_range_self _ _)⟩ : ↥Vt) :=
        fun hu => hρei_nonunitS (hSloc.1 _ hu)

      have heiF : ((⟨e, heK⟩ : K)⁻¹ : K) = e⁻¹ := by
        rw [Subfield.coe_inv]
      have heiV : e⁻¹ ∈ V := heiF ▸ hKV _ (K.inv_mem heK) heiW
      have hprod : (⟨residue ↥V ⟨e, heV⟩, hre⟩ : ↥Vt) *
          ⟨ρ ⟨_, heiW⟩, hSle (RingHom.mem_range_self _ _)⟩ = 1 := by
        apply Subtype.ext
        show residue ↥V ⟨e, heV⟩ * ρ ⟨_, heiW⟩ = 1
        have hρeq : ρ ⟨_, heiW⟩ = residue ↥V ⟨e⁻¹, heiV⟩ :=
          congrArg (residue ↥V) (Subtype.ext heiF)
        rw [hρeq, ← map_mul,
          show (⟨e,heV⟩:↥V)*⟨e⁻¹,heiV⟩ = 1 from Subtype.ext (mul_inv_cancel₀ he0), map_one]
      refine hρei_nonunitVt ⟨⟨_, ⟨residue ↥V ⟨e, heV⟩, hre⟩, ?_, hprod⟩, rfl⟩
      rw [mul_comm]; exact hprod
    · intro heO
      have heW : (⟨e, heK⟩ : K) ∈ W := heO
      refine ⟨hKV e heK heO, ?_⟩
      have hρeq2 : residue ↥V ⟨e, hKV e heK heO⟩ = ρ ⟨_, heW⟩ := rfl
      rw [hρeq2]; exact hSle (RingHom.mem_range_self _ _)

  exact hV₀V (hg V₀ hV₀K)

end S_ValuationSubring_mem_of_forall_mem_iff_of_subset
end P2MW

-- merged from Theorems/Thm_ValuationSubring_mem_of_forall_mem_iff_of_subset.lean
section
theorem ValuationSubring.mem_of_forall_mem_iff_of_subset
    {F : Type*} [Field F] (K : Subfield F) (O V : ValuationSubring F)
    (hKV : ∀ e ∈ K, e ∈ O → e ∈ V) (g : F)
    (hg : ∀ V' : ValuationSubring F, (∀ e ∈ K, e ∈ V' ↔ e ∈ O) → g ∈ V') :
    g ∈ V := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_mem_of_forall_mem_iff_of_subset.solution

end
