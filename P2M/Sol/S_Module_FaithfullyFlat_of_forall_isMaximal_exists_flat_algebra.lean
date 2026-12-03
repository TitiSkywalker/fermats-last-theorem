import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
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
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_FaithfullyFlat_of_forall_isMaximal_exists_flat_algebra

set_option maxHeartbeats 1600000

universe u v

namespace Module
p2m_export "Module" "Flat Injective mem_annihilator annihilator FaithfullyFlat Flat.lTensor_preserves_injective_linearMap FaithfullyFlat.iff_flat_and_proper_ideal Flat.rTensor_preserves_injective_linearMap Flat.iff_rTensor_injective'"
namespace FaithfullyFlat
p2m_export "Module.FaithfullyFlat" "trans toFlat iff_flat_and_proper_ideal"
namespace LocalAlg
p2m_open "Module.FaithfullyFlat Module"

open scoped TensorProduct

variable {B : Type u} [CommRing B]

theorem subsingleton_of_forall (Q : Type*) [AddCommGroup Q] [Module B Q]
    (h : ∀ (M : Ideal B), M.IsMaximal →
      ∃ (C : Type u) (_ : CommRing C) (_ : Algebra B C) (_ : Module.Flat B C),
        M.map (algebraMap B C) ≠ ⊤ ∧ Subsingleton (C ⊗[B] Q)) :
    Subsingleton Q := by
  refine ⟨fun q q' => ?_⟩
  rw [← sub_eq_zero]
  set x := q - q'
  by_contra hx
  let I : Ideal B := (Submodule.span B {x}).annihilator
  have hI : I ≠ ⊤ := by
    intro hI
    have h1 : (1 : B) ∈ I := by rw [hI]; trivial
    have := Submodule.mem_annihilator.1 h1 x (Submodule.mem_span_singleton_self x)
    rw [one_smul] at this
    exact hx this
  obtain ⟨M, hM, hIM⟩ := Ideal.exists_le_maximal I hI
  obtain ⟨C, _, _, _, hMC, hsub⟩ := h M hM
  let φ : (B ⧸ I) →ₗ[B] Q :=
    Submodule.liftQ I (LinearMap.toSpanSingleton B Q x) (by
      intro r hr
      rw [LinearMap.mem_ker, LinearMap.toSpanSingleton_apply]
      exact Submodule.mem_annihilator.1 hr x (Submodule.mem_span_singleton_self x))
  have hφ : Function.Injective φ := by
    rw [← LinearMap.ker_eq_bot, eq_bot_iff]
    intro r hr
    induction r using Submodule.Quotient.induction_on with
    | H r =>
      rw [LinearMap.mem_ker, Submodule.liftQ_apply, LinearMap.toSpanSingleton_apply] at hr
      rw [Submodule.mem_bot, Submodule.Quotient.mk_eq_zero, Submodule.mem_annihilator]
      intro y hy
      obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 hy
      rw [smul_comm, hr, smul_zero]
  have hφ1 : Function.Injective (LinearMap.lTensor C φ) := Module.Flat.lTensor_preserves_injective_linearMap φ hφ
  haveI : Subsingleton (C ⊗[B] (B ⧸ I)) := hφ1.subsingleton
  let ψ := Algebra.TensorProduct.quotIdealMapEquivTensorQuot C I
  haveI : Subsingleton (C ⧸ I.map (algebraMap B C)) := ψ.toEquiv.subsingleton
  have htop : I.map (algebraMap B C) = ⊤ := by
    rw [← Ideal.Quotient.subsingleton_iff]
    infer_instance
  exact hMC (top_le_iff.1 (htop ▸ Ideal.map_mono hIM))

theorem flat_of_forall (H : Type*) [AddCommGroup H] [Module B H]
    (h : ∀ (M : Ideal B), M.IsMaximal →
      ∃ (C : Type u) (_ : CommRing C) (_ : Algebra B C) (_ : Module.Flat B C),
        M.map (algebraMap B C) ≠ ⊤ ∧ Module.Flat C (C ⊗[B] H)) :
    Module.Flat B H := by
  rw [Module.Flat.iff_rTensor_injective']
  intro I
  set f : ↥I ⊗[B] H →ₗ[B] B ⊗[B] H := LinearMap.rTensor H I.subtype
  rw [← LinearMap.ker_eq_bot]
  suffices hK : Subsingleton (LinearMap.ker f) by
    rw [eq_bot_iff]
    intro z hz
    have : (⟨z, hz⟩ : LinearMap.ker f) = 0 := Subsingleton.elim _ _
    exact congrArg Subtype.val this
  refine subsingleton_of_forall (B := B) (LinearMap.ker f) fun M hM => ?_
  obtain ⟨C, _, _, _, hMC, hflat⟩ := h M hM
  refine ⟨C, inferInstance, inferInstance, inferInstance, hMC, ?_⟩
  have hfp : Function.Injective (f.baseChange C) := by
    let θ₁ := TensorProduct.AlgebraTensorModule.distribBaseChange B C (↥I) H
    let θ₂ := TensorProduct.AlgebraTensorModule.distribBaseChange B C B H
    have hj : Function.Injective ((Submodule.subtype I).baseChange C) :=
      Module.Flat.lTensor_preserves_injective_linearMap _ I.injective_subtype
    have hg : Function.Injective (LinearMap.rTensor (C ⊗[B] H) ((Submodule.subtype I).baseChange C)) :=
      Module.Flat.rTensor_preserves_injective_linearMap _ hj
    have hsq : ∀ z, θ₂ (f.baseChange C z) = LinearMap.rTensor (C ⊗[B] H) ((Submodule.subtype I).baseChange C) (θ₁ z) := by
      intro z
      induction z using TensorProduct.induction_on with
      | zero => simp only [map_zero]
      | tmul b w =>
          induction w using TensorProduct.induction_on with
          | zero => simp only [TensorProduct.tmul_zero, map_zero]
          | tmul i x => rfl
          | add u v hu hv => simp only [TensorProduct.tmul_add, map_add, hu, hv]
      | add u v hu hv => simp only [map_add, hu, hv]
    intro z₁ z₂ hz
    apply θ₁.injective
    apply hg
    rw [← hsq, ← hsq, hz]
  have hinj : Function.Injective ((LinearMap.ker f).subtype.baseChange C) :=
    Module.Flat.lTensor_preserves_injective_linearMap _ (LinearMap.ker f).injective_subtype
  refine ⟨fun a b => hinj (hfp ?_)⟩
  have hz : ∀ t, f.baseChange C (((LinearMap.ker f).subtype.baseChange C) t) = 0 := by
    intro t
    rw [← LinearMap.comp_apply, ← LinearMap.baseChange_comp]
    have : f ∘ₗ (LinearMap.ker f).subtype = 0 := by ext ⟨z, hz⟩; exact hz
    rw [this, LinearMap.baseChange_zero, LinearMap.zero_apply]
  rw [hz, hz]

set_option maxHeartbeats 3200000 in
set_option synthInstance.maxHeartbeats 400000 in

theorem smul_top_ne_top (H : Type*) [AddCommGroup H] [Module B H]
    (M : Ideal B) (C : Type u) [CommRing C] [Algebra B C]
    (hMC : M.map (algebraMap B C) ≠ ⊤) (hff : Module.FaithfullyFlat C (C ⊗[B] H)) :
    M • (⊤ : Submodule B H) ≠ ⊤ := by
  intro hMH
  apply ((Module.FaithfullyFlat.iff_flat_and_proper_ideal C (C ⊗[B] H)).1 hff).2 _ hMC
  rw [eq_top_iff]
  rintro z -
  induction z using TensorProduct.induction_on with
  | zero => exact Submodule.zero_mem _
  | tmul b x =>
      have hx : x ∈ M • (⊤ : Submodule B H) := by rw [hMH]; trivial
      induction hx using Submodule.smul_induction_on' with
      | smul a ha y _ =>
          rw [TensorProduct.tmul_smul, ← algebraMap_smul C a (b ⊗ₜ[B] y)]
          exact Submodule.smul_mem_smul (Ideal.mem_map_of_mem _ ha) Submodule.mem_top
      | add u _ v _ hu hv =>
          rw [TensorProduct.tmul_add]
          exact Submodule.add_mem _ hu hv
  | add u v hu hv => exact Submodule.add_mem _ hu hv

end Module.FaithfullyFlat.LocalAlg

theorem solution
    (B : Type u) [CommRing B] (H : Type v) [AddCommGroup H] [Module B H]
    (h : ∀ (M : Ideal B), M.IsMaximal →
      ∃ (C : Type u) (_ : CommRing C) (_ : Algebra B C) (_ : Module.Flat B C),
        M.map (algebraMap B C) ≠ ⊤ ∧ Module.FaithfullyFlat C (TensorProduct B C H)) :
    Module.FaithfullyFlat B H := by
  have hflat : Module.Flat B H :=
    Module.FaithfullyFlat.LocalAlg.flat_of_forall (B := B) H (fun M hM => by
      obtain ⟨C, _, _, _, hMC, hff⟩ := h M hM
      exact ⟨C, inferInstance, inferInstance, inferInstance, hMC, hff.toFlat⟩)
  have key : ∀ (M : Ideal B), M.IsMaximal → M • (⊤ : Submodule B H) ≠ ⊤ := fun M hM => by
    obtain ⟨C, _, _, _, hMC, hff⟩ := h M hM
    exact Module.FaithfullyFlat.LocalAlg.smul_top_ne_top (B := B) H M C hMC hff
  exact (Module.FaithfullyFlat.iff_flat_and_proper_ideal B H).2
    ⟨hflat, fun I hI hIH => by
      obtain ⟨M, hM, hIM⟩ := Ideal.exists_le_maximal I hI
      exact key M hM (eq_top_iff.2 (hIH.symm.le.trans (Submodule.smul_mono_left hIM)))⟩

end S_Module_FaithfullyFlat_of_forall_isMaximal_exists_flat_algebra
end P2MW

-- merged from Theorems/Thm_Module_FaithfullyFlat_of_forall_isMaximal_exists_flat_algebra.lean
section
universe u v

theorem Module.FaithfullyFlat.of_forall_isMaximal_exists_flat_algebra
    (B : Type u) [CommRing B] (H : Type v) [AddCommGroup H] [Module B H]
    (h : ∀ (M : Ideal B), M.IsMaximal →
      ∃ (C : Type u) (_ : CommRing C) (_ : Algebra B C) (_ : Module.Flat B C),
        M.map (algebraMap B C) ≠ ⊤ ∧ Module.FaithfullyFlat C (TensorProduct B C H)) :
    Module.FaithfullyFlat B H := by p2m_exact_reverting @_root_.P2MW.S_Module_FaithfullyFlat_of_forall_isMaximal_exists_flat_algebra.solution

end
