import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IntermediateField_exists_mulSemiringAction_faithful_smul_eq_iff_coe_mem_of_isGalois_extendScalars

set_option autoImplicit false

universe u v

theorem solution
    {K : Type u} {L : Type v} [Field K] [Field L] [Algebra K L] (F E : IntermediateField K L) (hle : F ≤ E)
    [FiniteDimensional ↥F ↥(IntermediateField.extendScalars hle)]
    [IsGalois ↥F ↥(IntermediateField.extendScalars hle)] :
    ∃ (G : Type v) (_ : Group G) (_ : Fintype G) (_ : MulSemiringAction G ↥E),
      FaithfulSMul G ↥E ∧
      (∀ (g : G) (x : ↥E), (x : L) ∈ F → g • x = x) ∧
      (∀ x : ↥E, (∀ g : G, g • x = x) → (x : L) ∈ F) := by
  classical
  set E' := IntermediateField.extendScalars hle with hE'

  let eKE : ↥E ≃+* ↥E' :=
    { toFun := fun x => ⟨(x : L), (IntermediateField.mem_extendScalars hle).mpr x.2⟩
      invFun := fun x => ⟨(x : L), (IntermediateField.mem_extendScalars hle).mp x.2⟩
      left_inv := fun x => rfl
      right_inv := fun x => rfl
      map_mul' := fun x y => rfl
      map_add' := fun x y => rfl }
  have heKE : ∀ x : ↥E, ((eKE x : ↥E') : L) = (x : L) := fun _ => rfl
  have heKE' : ∀ x : ↥E', ((eKE.symm x : ↥E) : L) = (x : L) := fun _ => rfl
  let G := ↥E' ≃ₐ[↥F] ↥E'

  let φ : G →* (↥E ≃+* ↥E) :=
    { toFun := fun g => (eKE.trans (g : ↥E' ≃+* ↥E')).trans eKE.symm
      map_one' := by
        ext x
        rfl
      map_mul' := fun g h => by
        ext x
        rfl }
  letI act : MulSemiringAction G ↥E := MulSemiringAction.compHom ↥E φ
  have hact : ∀ (g : G) (x : ↥E), ((g • x : ↥E) : L) = ((g (eKE x) : ↥E') : L) := fun g x => rfl
  refine ⟨G, inferInstance, AlgEquiv.fintype ↥F ↥E', act, ?_, ?_, ?_⟩
  ·
    refine ⟨fun {g h} hgh => AlgEquiv.ext fun e => ?_⟩
    have := hgh (eKE.symm e)
    apply Subtype.ext
    have h1 := congrArg Subtype.val this
    rw [hact, hact, RingEquiv.apply_symm_apply] at h1
    exact h1
  ·
    intro g x hx
    apply Subtype.ext
    rw [hact]
    have hc := g.commutes ⟨(x : L), hx⟩
    have : algebraMap ↥F ↥E' ⟨(x : L), hx⟩ = eKE x := Subtype.ext rfl
    rw [this] at hc
    rw [hc]
    exact heKE x
  ·
    intro x hx
    have hmem : eKE x ∈ IntermediateField.fixedField (⊤ : Subgroup G) := by
      rw [IntermediateField.mem_fixedField_iff]
      intro g _
      apply Subtype.ext
      have := congrArg Subtype.val (hx g)
      rw [hact] at this
      exact this
    have htfae := IsGalois.tfae (F := ↥F) (E := ↥E')
    have htop : IntermediateField.fixedField (⊤ : Subgroup G) = ⊥ := (htfae.out 0 1).mp ‹IsGalois ↥F ↥E'›
    rw [htop, IntermediateField.mem_bot] at hmem
    obtain ⟨c, hc⟩ := hmem
    have : (x : L) = ((c : ↥F) : L) := by
      have h1 := congrArg Subtype.val hc
      rw [heKE] at h1
      exact h1.symm
    rw [this]
    exact c.2

end S_IntermediateField_exists_mulSemiringAction_faithful_smul_eq_iff_coe_mem_of_isGalois_extendScalars
end P2MW

-- merged from Theorems/Thm_IntermediateField_exists_mulSemiringAction_faithful_smul_eq_iff_coe_mem_of_isGalois_extendScalars.lean
section
set_option autoImplicit false

universe u v

theorem IntermediateField.exists_mulSemiringAction_faithful_smul_eq_iff_coe_mem_of_isGalois_extendScalars
    {K : Type u} {L : Type v} [Field K] [Field L] [Algebra K L] (F E : IntermediateField K L) (hle : F ≤ E)
    [FiniteDimensional ↥F ↥(IntermediateField.extendScalars hle)]
    [IsGalois ↥F ↥(IntermediateField.extendScalars hle)] :
    ∃ (G : Type v) (_ : Group G) (_ : Fintype G) (_ : MulSemiringAction G ↥E),
      FaithfulSMul G ↥E ∧
      (∀ (g : G) (x : ↥E), (x : L) ∈ F → g • x = x) ∧
      (∀ x : ↥E, (∀ g : G, g • x = x) → (x : L) ∈ F) := by p2m_exact_reverting @_root_.P2MW.S_IntermediateField_exists_mulSemiringAction_faithful_smul_eq_iff_coe_mem_of_isGalois_extendScalars.solution

end
