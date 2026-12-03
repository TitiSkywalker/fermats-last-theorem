import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocallyConstant_exists_isOpen_one_mem_forall_mul_eq_of_hasCompactSupport

set_option autoImplicit false

namespace UnifLC

open Topology Filter Set
open scoped Pointwise

variable {G M : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [Zero M]

theorem right (Φ : G → M) (hlc : IsLocallyConstant Φ) (hcs : HasCompactSupport Φ) :
    ∃ W : Set G, IsOpen W ∧ (1 : G) ∈ W ∧ ∀ g : G, ∀ w ∈ W, Φ (g * w) = Φ g := by
  classical

  have hO : ∀ g : G, IsOpen (Φ ⁻¹' {Φ g}) := fun g => hlc {Φ g}
  have hV : ∀ g : G, ∃ V : Set G, IsOpen V ∧ (1 : G) ∈ V ∧ V * V ⊆ (fun w => g * w) ⁻¹' (Φ ⁻¹' {Φ g}) := by
    intro g
    have hU : (fun w => g * w) ⁻¹' (Φ ⁻¹' {Φ g}) ∈ 𝓝 (1 : G) := by
      refine ((hO g).preimage (continuous_const_mul g)).mem_nhds ?_
      simp
    obtain ⟨V, hVo, hV1, hVV⟩ := exists_open_nhds_one_mul_subset hU
    exact ⟨V, hVo, hV1, hVV⟩
  choose V hVo hV1 hVV using hV

  set K := tsupport Φ with hK
  have hKc : IsCompact K := hcs
  obtain ⟨t, htK, hcover⟩ := hKc.elim_nhds_subcover (fun g => (fun h => g⁻¹ * h) ⁻¹' V g) (by
    intro g _
    refine ((hVo g).preimage (continuous_const_mul g⁻¹)).mem_nhds ?_
    simp [hV1 g])

  refine ⟨⋂ g ∈ t, (V g ∩ (fun w => w⁻¹) ⁻¹' V g), ?_, ?_, ?_⟩
  · refine isOpen_biInter_finset fun g _ => (hVo g).inter ((hVo g).preimage continuous_inv)
  · simp only [mem_iInter, mem_inter_iff, mem_preimage, inv_one]
    exact fun g _ => ⟨hV1 g, hV1 g⟩
  intro h w hw
  simp only [mem_iInter, mem_inter_iff, mem_preimage] at hw

  have key : ∀ g ∈ t, ∀ x v : G, g⁻¹ * x ∈ V g → v ∈ V g → Φ (x * v) = Φ g := by
    intro g hg x v hx hv
    have hmem : g⁻¹ * x * v ∈ V g * V g := Set.mul_mem_mul hx hv
    have := hVV g hmem
    simp only [mem_preimage, mem_singleton_iff] at this
    rw [← this]
    congr 1
    group
  by_cases h1 : h ∈ K
  · obtain ⟨g, hg, hgh⟩ : ∃ g ∈ t, h ∈ (fun h' => g⁻¹ * h') ⁻¹' V g := by
      simpa only [mem_iUnion, exists_prop] using hcover h1
    rw [key g hg h w hgh (hw g hg).1, ← mul_one h, key g hg h 1 hgh (hV1 g)]
  · by_cases h2 : h * w ∈ K
    · obtain ⟨g, hg, hgh⟩ : ∃ g ∈ t, h * w ∈ (fun h' => g⁻¹ * h') ⁻¹' V g := by
        simpa only [mem_iUnion, exists_prop] using hcover h2
      have e1 : Φ (h * w * 1) = Φ g := key g hg (h * w) 1 hgh (hV1 g)
      have e2 : Φ (h * w * w⁻¹) = Φ g := key g hg (h * w) w⁻¹ hgh (hw g hg).2
      rw [mul_one] at e1
      rw [mul_inv_cancel_right] at e2
      rw [e1, e2]
    · have z1 : Φ h = 0 := image_eq_zero_of_notMem_tsupport h1
      have z2 : Φ (h * w) = 0 := image_eq_zero_of_notMem_tsupport h2
      rw [z1, z2]

theorem both (Φ : G → M) (hlc : IsLocallyConstant Φ) (hcs : HasCompactSupport Φ) :
    ∃ W : Set G, IsOpen W ∧ (1 : G) ∈ W ∧
      ∀ g : G, ∀ w ∈ W, Φ (g * w) = Φ g ∧ Φ (w * g) = Φ g := by
  obtain ⟨W₁, hW₁o, hW₁1, hW₁⟩ := right Φ hlc hcs

  let Ψ : Gᵐᵒᵖ → M := fun x => Φ (MulOpposite.unop x)
  have hΨlc : IsLocallyConstant Ψ := hlc.comp_continuous MulOpposite.continuous_unop
  have hΨcs : HasCompactSupport Ψ := hcs.comp_homeomorph MulOpposite.opHomeomorph.symm
  obtain ⟨W₂, hW₂o, hW₂1, hW₂⟩ := right Ψ hΨlc hΨcs
  refine ⟨W₁ ∩ MulOpposite.op ⁻¹' W₂, hW₁o.inter (hW₂o.preimage MulOpposite.continuous_op),
    ⟨hW₁1, by simpa using hW₂1⟩, fun g w hw => ⟨hW₁ g w hw.1, ?_⟩⟩
  have := hW₂ (MulOpposite.op g) (MulOpposite.op w) hw.2
  simpa [Ψ] using this

end UnifLC

theorem solution
    {G M : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [Zero M]
    (Φ : G → M) (hlc : IsLocallyConstant Φ) (hcs : HasCompactSupport Φ) :
    ∃ W : Set G, IsOpen W ∧ (1 : G) ∈ W ∧
      ∀ g : G, ∀ w ∈ W, Φ (g * w) = Φ g ∧ Φ (w * g) = Φ g :=
  UnifLC.both Φ hlc hcs

end S_IsLocallyConstant_exists_isOpen_one_mem_forall_mul_eq_of_hasCompactSupport
end P2MW

-- merged from Theorems/Thm_IsLocallyConstant_exists_isOpen_one_mem_forall_mul_eq_of_hasCompactSupport.lean
section
set_option autoImplicit false
theorem IsLocallyConstant.exists_isOpen_one_mem_forall_mul_eq_of_hasCompactSupport
    {G M : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [Zero M]
    (Φ : G → M) (hlc : IsLocallyConstant Φ) (hcs : HasCompactSupport Φ) :
    ∃ W : Set G, IsOpen W ∧ (1 : G) ∈ W ∧
      ∀ g : G, ∀ w ∈ W, Φ (g * w) = Φ g ∧ Φ (w * g) = Φ g := by p2m_exact_reverting @_root_.P2MW.S_IsLocallyConstant_exists_isOpen_one_mem_forall_mul_eq_of_hasCompactSupport.solution

end
