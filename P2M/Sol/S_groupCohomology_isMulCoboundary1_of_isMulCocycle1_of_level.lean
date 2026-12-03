import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Functoriality
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Hilbert90
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.RepresentationTheory.Homological.GroupCohomology.FiniteCyclic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.IntegralClosure.IntegralRestrict
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.LinearMapCompletion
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

namespace P2MW.S_groupCohomology_isMulCoboundary1_of_isMulCocycle1_of_level

set_option autoImplicit false

universe u v

p2m_open "groupCohomology P2MW.S_groupCohomology_isMulCoboundary1_of_isMulCocycle1_of_level.groupCohomology"

namespace groupCohomology
p2m_export "groupCohomology" "IsMulCoboundary₁ isMulCoboundary₁_of_isMulCocycle₁_of_aut_to_units map IsMulCocycle₁"
p2m_open "groupCohomology"

private theorem finiteIndex_fixingSubgroup_of_finiteDimensional {K : Type u} {L : Type v} [Field K] [Field L]
    [Algebra K L] (E : IntermediateField K L) [FiniteDimensional K E] : E.fixingSubgroup.FiniteIndex := by
  let φ : (L ≃ₐ[K] L) ⧸ E.fixingSubgroup → E →ₐ[K] L := Quotient.lift
    (fun f ↦ f.toAlgHom.comp E.val)
    (by rintro _ τ ⟨σ, rfl⟩; ext x; exact DFunLike.congr_arg τ (σ.2 x))
  have hφ : Function.Injective φ := by
    rintro ⟨σ⟩ ⟨τ⟩ (H : σ.toAlgHom.comp E.val = τ.toAlgHom.comp E.val)
    refine Quotient.sound ⟨⟨.op (τ⁻¹ * σ), fun x ↦ ?_⟩, by simp⟩
    simpa [AlgEquiv.aut_inv, AlgEquiv.symm_apply_eq] using DFunLike.congr_fun H x
  have := Finite.of_injective _ hφ
  exact Subgroup.finiteIndex_of_finite_quotient

end groupCohomology

set_option synthInstance.maxHeartbeats 1600000 in
theorem solution
    {K : Type u} {L : Type v} [Field K] [Field L] [Algebra K L] [IsGalois K L]
    {f : (L ≃ₐ[K] L) → Lˣ} (hf : IsMulCocycle₁ f)
    (hlc : ∃ E : IntermediateField K L, FiniteDimensional K E ∧
      ∀ σ τ : L ≃ₐ[K] L, τ ∈ E.fixingSubgroup → f (σ * τ) = f σ) :
    IsMulCoboundary₁ f := by
  classical
  obtain ⟨E, hE, hinv⟩ := hlc
  haveI := hE
  haveI : E.fixingSubgroup.FiniteIndex := finiteIndex_fixingSubgroup_of_finiteDimensional E
  haveI : Finite ((L ≃ₐ[K] L) ⧸ E.fixingSubgroup) := Subgroup.finite_quotient_of_finiteIndex

  let S : Set L := Set.range (fun q : (L ≃ₐ[K] L) ⧸ E.fixingSubgroup => ((f q.out : Lˣ) : L))
  haveI : Finite S := (Set.finite_range _).to_subtype
  haveI : FiniteDimensional K (IntermediateField.adjoin K S) :=
    IntermediateField.finiteDimensional_adjoin fun x _ => Algebra.IsIntegral.isIntegral x
  let E' : IntermediateField K L := E ⊔ IntermediateField.adjoin K S
  let N : IntermediateField K L := IntermediateField.normalClosure K E' L
  haveI : Algebra.IsSeparable K N := Algebra.isSeparable_tower_bot_of_isSeparable K N L
  haveI : IsGalois K N := IsGalois.mk
  letI instN : MulDistribMulAction (N ≃ₐ[K] N) (↥N)ˣ := AlgEquiv.instMulDistribMulActionUnits
  have hEN : E ≤ N := le_sup_left.trans (IntermediateField.le_normalClosure E')
  have hSN : IntermediateField.adjoin K S ≤ N :=
    le_sup_right.trans (IntermediateField.le_normalClosure E')

  have hfN : ∀ σ, (f σ : L) ∈ N := by
    intro σ
    obtain ⟨h, hh⟩ := QuotientGroup.mk_out_eq_mul E.fixingSubgroup σ
    have hval : f ((QuotientGroup.mk σ : (L ≃ₐ[K] L) ⧸ E.fixingSubgroup).out) = f σ := by
      rw [hh, hinv σ h h.2]
    exact hSN (IntermediateField.subset_adjoin K S ⟨QuotientGroup.mk σ, congrArg (fun x : Lˣ => (x : L)) hval⟩)

  have hinvN : ∀ σ τ : L ≃ₐ[K] L, τ ∈ N.fixingSubgroup → f (σ * τ) = f σ := fun σ τ hτ =>
    hinv σ τ (IntermediateField.fixingSubgroup_antitone hEN hτ)
  have key : ∀ {x y : (↥N)ˣ}, algebraMap N L (x : N) = algebraMap N L (y : N) → x = y :=
    fun h => Units.ext ((algebraMap N L).injective h)

  let res : (L ≃ₐ[K] L) →* (N ≃ₐ[K] N) := AlgEquiv.restrictNormalHom N
  have hres : Function.Surjective res := AlgEquiv.restrictNormalHom_surjective L
  let sec : (N ≃ₐ[K] N) → (L ≃ₐ[K] L) := Function.surjInv hres
  have hsec : ∀ τ, res (sec τ) = τ := Function.surjInv_eq hres
  let fN : (L ≃ₐ[K] L) → (↥N)ˣ := fun σ =>
    Units.mk0 ⟨(f σ : L), hfN σ⟩ (fun h => (f σ).ne_zero (congrArg Subtype.val h))
  have hfN_val : ∀ σ, algebraMap N L (fN σ : N) = f σ := fun σ => rfl
  have hfN_res : ∀ σ σ' : L ≃ₐ[K] L, res σ = res σ' → fN σ = fN σ' := by
    intro σ σ' h
    have hker : σ⁻¹ * σ' ∈ N.fixingSubgroup := by
      rw [← IntermediateField.restrictNormalHom_ker N, MonoidHom.mem_ker, map_mul, map_inv, h,
        inv_mul_cancel]
    have hσσ' : f σ' = f σ := by
      have := hinvN σ (σ⁻¹ * σ') hker
      rwa [mul_inv_cancel_left] at this
    apply key
    rw [hfN_val, hfN_val, hσσ']
  let g : (N ≃ₐ[K] N) → (↥N)ˣ := fun τ => fN (sec τ)
  have hg : ∀ σ, g (res σ) = fN σ := fun σ => hfN_res _ _ (hsec (res σ))
  have hact : ∀ (σ : L ≃ₐ[K] L) (x : (↥N)ˣ),
      algebraMap N L ((res σ • x : (↥N)ˣ) : N) = σ (algebraMap N L (x : N)) := fun σ x =>
    AlgEquiv.restrictNormalHom_apply N σ (x : N)

  have hgc : IsMulCocycle₁ g := by
    intro τ₁ τ₂
    obtain ⟨σ₁, rfl⟩ := hres τ₁
    obtain ⟨σ₂, rfl⟩ := hres τ₂
    rw [← map_mul, hg, hg, hg]
    apply key
    rw [hfN_val, Units.val_mul, map_mul, hact, hfN_val, hfN_val, hf σ₁ σ₂, Units.val_mul]
    rfl

  obtain ⟨β, hβ⟩ := isMulCoboundary₁_of_isMulCocycle₁_of_aut_to_units g hgc
  refine ⟨Units.map (algebraMap N L : N →* L) β, fun σ => ?_⟩
  ext
  have hsm : ∀ (τ : L ≃ₐ[K] L) (x : Lˣ), ((τ • x : Lˣ) : L) = τ (x : L) := fun _ _ => rfl
  rw [← hfN_val σ, ← hg, ← hβ (res σ), Units.val_div_eq_div_val, Units.val_div_eq_div_val,
    map_div₀, hact, hsm, Units.coe_map, MonoidHom.coe_coe]

end S_groupCohomology_isMulCoboundary1_of_isMulCocycle1_of_level
end P2MW

-- merged from Theorems/Thm_groupCohomology_isMulCoboundary1_of_isMulCocycle1_of_level.lean
section
set_option autoImplicit false

universe u v

open groupCohomology
theorem groupCohomology.isMulCoboundary1_of_isMulCocycle1_of_level
    {K : Type u} {L : Type v} [Field K] [Field L] [Algebra K L] [IsGalois K L]
    {f : (L ≃ₐ[K] L) → Lˣ} (hf : IsMulCocycle₁ f)
    (hlc : ∃ E : IntermediateField K L, FiniteDimensional K E ∧
      ∀ σ τ : L ≃ₐ[K] L, τ ∈ E.fixingSubgroup → f (σ * τ) = f σ) :
    IsMulCoboundary₁ f := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_isMulCoboundary1_of_isMulCocycle1_of_level.solution

end
