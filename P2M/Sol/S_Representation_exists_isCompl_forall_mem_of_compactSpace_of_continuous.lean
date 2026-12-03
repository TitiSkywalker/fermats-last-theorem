import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Category.ModuleCat.Colimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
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
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Action
import Mathlib.RepresentationTheory.Equiv
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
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
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Representation_exists_isCompl_forall_mem_of_compactSpace_of_continuous

set_option autoImplicit false

universe u v

open MeasureTheory

theorem solution
    {H : Type u} [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [CompactSpace H]
    {E : Type v} [AddCommGroup E] [Module ℂ E] [FiniteDimensional ℂ E]
    (π : Representation ℂ H E) (hπ : ∀ (ℓ : Module.Dual ℂ E) (v : E), Continuous fun k => ℓ (π k v))
    (P : Submodule ℂ E) (hP : ∀ k : H, ∀ v ∈ P, π k v ∈ P) :
    ∃ Pc : Submodule ℂ E, IsCompl P Pc ∧ ∀ k : H, ∀ v ∈ Pc, π k v ∈ Pc := by
  letI : MeasurableSpace H := borel H
  haveI : BorelSpace H := ⟨rfl⟩
  classical
  let μ : Measure H := Measure.haarMeasure ⊤
  haveI : IsProbabilityMeasure μ :=
    ⟨by rw [← TopologicalSpace.PositiveCompacts.coe_top]; exact Measure.haarMeasure_self⟩

  obtain ⟨P₀, hP₀⟩ := Submodule.exists_isCompl P
  let p₀ : E →ₗ[ℂ] E := P.subtype ∘ₗ Submodule.linearProjOfIsCompl P P₀ hP₀
  have hp₀P : ∀ v, p₀ v ∈ P := fun v => Submodule.coe_mem _
  have hp₀id : ∀ v ∈ P, p₀ v = v := fun v hv => by
    simp only [p₀, LinearMap.comp_apply, Submodule.subtype_apply]
    exact congrArg Subtype.val (Submodule.linearProjOfIsCompl_apply_left hP₀ ⟨v, hv⟩)
  let b := Module.finBasis ℂ E

  let X : E → H → E := fun v k => π k (p₀ (π k⁻¹ v))
  have hXcont : ∀ (v : E) (i : Fin (Module.finrank ℂ E)), Continuous fun k => b.coord i (X v k) := by
    intro v i
    have hexp : ∀ k, b.coord i (X v k) =
        ∑ j, b.coord j (π k⁻¹ v) * b.coord i (π k (p₀ (b j))) := by
      intro k
      simp only [X]
      conv_lhs => rw [← b.sum_repr (π k⁻¹ v)]
      simp only [map_sum, map_smul, smul_eq_mul, Module.Basis.coord_apply]
    simp_rw [hexp]
    refine continuous_finsetSum _ fun j _ => ?_
    exact ((hπ (b.coord j) v).comp continuous_inv).mul (hπ (b.coord i) (p₀ (b j)))
  let c : E → Fin (Module.finrank ℂ E) → ℂ := fun v i => ∫ k, b.coord i (X v k) ∂μ
  have hci : ∀ (v : E) (i : Fin (Module.finrank ℂ E)), Integrable (fun k => b.coord i (X v k)) μ :=
    fun v i => (hXcont v i).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hcadd : ∀ v w i, c (v + w) i = c v i + c w i := fun v w i => by
    simp only [c, X, map_add]
    exact integral_add (hci v i) (hci w i)
  have hcsmul : ∀ (a : ℂ) v i, c (a • v) i = a * c v i := fun a v i => by
    simp only [c, X, map_smul, smul_eq_mul]
    exact integral_const_mul a _
  let p : E →ₗ[ℂ] E :=
    { toFun := fun v => ∑ i, c v i • b i
      map_add' := fun v w => by
        simp only [hcadd, add_smul, Finset.sum_add_distrib]
      map_smul' := fun a v => by
        simp only [hcsmul, RingHom.id_apply, Finset.smul_sum, smul_smul] }

  have hpℓ : ∀ (ℓ : Module.Dual ℂ E) (v : E), ℓ (p v) = ∫ k, ℓ (X v k) ∂μ := by
    intro ℓ v
    have hℓexp : ∀ w : E, ℓ w = ∑ i, b.coord i w * ℓ (b i) := fun w => by
      conv_lhs => rw [← b.sum_repr w]
      simp only [map_sum, map_smul, smul_eq_mul, Module.Basis.coord_apply]
    show ℓ (∑ i, c v i • b i) = _
    simp only [map_sum, map_smul, smul_eq_mul]
    simp_rw [hℓexp (X v _)]
    rw [integral_finsetSum _ fun i _ => (hci v i).mul_const _]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [integral_mul_const]
  have hext : ∀ v w : E, (∀ ℓ : Module.Dual ℂ E, ℓ v = ℓ w) → v = w := fun v w h => by
    rw [← sub_eq_zero, ← Module.forall_dual_apply_eq_zero_iff ℂ (v - w)]
    intro ℓ; rw [map_sub, h ℓ, sub_self]

  have hpP : ∀ v, p v ∈ P := by
    intro v
    rw [← Subspace.dualAnnihilator_dualCoannihilator_eq (W := P), Submodule.mem_dualCoannihilator]
    intro ℓ hℓ
    rw [Submodule.mem_dualAnnihilator] at hℓ
    rw [hpℓ]
    simp [X, hℓ _ (hP _ _ (hp₀P _))]

  have hpid : ∀ v ∈ P, p v = v := by
    intro v hv
    apply hext
    intro ℓ
    rw [hpℓ]
    have : ∀ k, X v k = v := fun k => by
      simp only [X]
      rw [hp₀id _ (hP _ _ hv), ← Module.End.mul_apply, ← map_mul, mul_inv_cancel, map_one,
        Module.End.one_apply]
    simp [this]

  have hpeq : ∀ (h : H) (v : E), p (π h v) = π h (p v) := by
    intro h v
    apply hext
    intro ℓ
    rw [hpℓ, show ℓ (π h (p v)) = (ℓ ∘ₗ π h) (p v) from rfl, hpℓ]
    rw [← integral_mul_left_eq_self (fun k => ℓ (X (π h v) k)) h]
    refine integral_congr_ae (ae_of_all _ fun k => ?_)
    simp only [X, LinearMap.comp_apply]
    rw [mul_inv_rev, map_mul, map_mul, Module.End.mul_apply, Module.End.mul_apply,
      ← Module.End.mul_apply (π h⁻¹) (π h), ← map_mul, inv_mul_cancel, map_one, Module.End.one_apply]

  let p' : E →ₗ[ℂ] P := LinearMap.codRestrict P p hpP
  have hp' : ∀ x : P, p' x = x := fun x => Subtype.ext (hpid x x.2)
  refine ⟨LinearMap.ker p', LinearMap.isCompl_of_proj hp', fun k v hv => ?_⟩
  rw [LinearMap.mem_ker] at hv ⊢
  apply Subtype.ext
  have hv' : p v = 0 := congrArg Subtype.val hv
  show p (π k v) = 0
  rw [hpeq, hv', map_zero]

end S_Representation_exists_isCompl_forall_mem_of_compactSpace_of_continuous
end P2MW

-- merged from Theorems/Thm_Representation_exists_isCompl_forall_mem_of_compactSpace_of_continuous.lean
section
set_option autoImplicit false

universe u v

open MeasureTheory

theorem Representation.exists_isCompl_forall_mem_of_compactSpace_of_continuous
    {H : Type u} [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [CompactSpace H]
    {E : Type v} [AddCommGroup E] [Module ℂ E] [FiniteDimensional ℂ E]
    (π : Representation ℂ H E) (hπ : ∀ (ℓ : Module.Dual ℂ E) (v : E), Continuous fun k => ℓ (π k v))
    (P : Submodule ℂ E) (hP : ∀ k : H, ∀ v ∈ P, π k v ∈ P) :
    ∃ Pc : Submodule ℂ E, IsCompl P Pc ∧ ∀ k : H, ∀ v ∈ Pc, π k v ∈ Pc := by p2m_exact_reverting @_root_.P2MW.S_Representation_exists_isCompl_forall_mem_of_compactSpace_of_continuous.solution

end
