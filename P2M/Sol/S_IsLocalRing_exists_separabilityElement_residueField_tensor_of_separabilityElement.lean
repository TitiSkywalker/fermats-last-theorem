import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_exists_separabilityElement_residueField_tensor_of_separabilityElement

set_option autoImplicit false

open scoped TensorProduct

namespace PoleCore

section sepBC

variable {S T : Type} [CommRing S] [CommRing T] (σ : S →+* T) {Λ : Type} [Ring Λ]

theorem exists_sepElt_baseChange_of_surjective (hσ : Function.Surjective σ)
    (e : (S ⊗[ℤ] Λ) ⊗[S] (S ⊗[ℤ] Λ)) (he₁ : LinearMap.mul' S (S ⊗[ℤ] Λ) e = 1)
    (he₂ : ∀ x : S ⊗[ℤ] Λ, TensorProduct.map (LinearMap.mulLeft S x) LinearMap.id e =
      TensorProduct.map LinearMap.id (LinearMap.mulRight S x) e) :
    ∃ eT : (T ⊗[ℤ] Λ) ⊗[T] (T ⊗[ℤ] Λ),
      LinearMap.mul' T (T ⊗[ℤ] Λ) eT = 1 ∧
      ∀ x : T ⊗[ℤ] Λ, TensorProduct.map (LinearMap.mulLeft T x) LinearMap.id eT =
        TensorProduct.map LinearMap.id (LinearMap.mulRight T x) eT := by
  classical
  letI : Algebra S T := σ.toAlgebra

  let r : S ⊗[ℤ] Λ →ₐ[S] T ⊗[ℤ] Λ :=
    Algebra.TensorProduct.lift (Algebra.ofId S (T ⊗[ℤ] Λ)) (Algebra.TensorProduct.includeRight (R := ℤ) (A := T) (B := Λ))
      (fun s l => by
        show algebraMap S (T ⊗[ℤ] Λ) s * _ = _ * algebraMap S (T ⊗[ℤ] Λ) s
        exact (Algebra.commutes s _))
  have hr : ∀ (s : S) (l : Λ), r (s ⊗ₜ l) = σ s ⊗ₜ l := by
    intro s l
    rw [Algebra.TensorProduct.lift_tmul]
    show algebraMap S (T ⊗[ℤ] Λ) s * ((1 : T) ⊗ₜ[ℤ] l) = σ s ⊗ₜ l
    rw [Algebra.TensorProduct.algebraMap_apply, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
    rfl
  have hrsurj : Function.Surjective r := by
    intro y
    induction y using TensorProduct.induction_on with
    | zero => exact ⟨0, map_zero r⟩
    | tmul t l => obtain ⟨s, rfl⟩ := hσ t; exact ⟨s ⊗ₜ l, hr s l⟩
    | add y₁ y₂ h₁ h₂ => obtain ⟨z₁, rfl⟩ := h₁; obtain ⟨z₂, rfl⟩ := h₂; exact ⟨z₁ + z₂, map_add r z₁ z₂⟩

  let F : (S ⊗[ℤ] Λ) ⊗[S] (S ⊗[ℤ] Λ) →ₗ[S] (T ⊗[ℤ] Λ) ⊗[T] (T ⊗[ℤ] Λ) :=
    TensorProduct.lift
      (LinearMap.mk₂ S (fun a a' => r a ⊗ₜ[T] r a')
        (fun a₁ a₂ a' => by
          show r (a₁ + a₂) ⊗ₜ[T] r a' = r a₁ ⊗ₜ[T] r a' + r a₂ ⊗ₜ[T] r a'
          rw [map_add, TensorProduct.add_tmul])
        (fun s a a' => by
          show r (s • a) ⊗ₜ[T] r a' = s • (r a ⊗ₜ[T] r a')
          rw [map_smul, TensorProduct.smul_tmul'])
        (fun a a₁ a₂ => by
          show r a ⊗ₜ[T] r (a₁ + a₂) = r a ⊗ₜ[T] r a₁ + r a ⊗ₜ[T] r a₂
          rw [map_add, TensorProduct.tmul_add])
        (fun s a a' => by
          show r a ⊗ₜ[T] r (s • a') = s • (r a ⊗ₜ[T] r a')
          rw [map_smul, TensorProduct.tmul_smul]))
  have hF : ∀ a a', F (a ⊗ₜ a') = r a ⊗ₜ[T] r a' := fun a a' => by
    show TensorProduct.lift _ (a ⊗ₜ a') = _
    rw [TensorProduct.lift.tmul]; rfl

  have hmul : ∀ z, LinearMap.mul' T (T ⊗[ℤ] Λ) (F z) = r (LinearMap.mul' S (S ⊗[ℤ] Λ) z) := by
    intro z
    induction z using TensorProduct.induction_on with
    | zero => rw [LinearMap.map_zero, LinearMap.map_zero, LinearMap.map_zero, map_zero]
    | tmul a a' => rw [hF, LinearMap.mul'_apply, LinearMap.mul'_apply]; exact (map_mul r a a').symm
    | add z₁ z₂ h₁ h₂ => rw [LinearMap.map_add, LinearMap.map_add, LinearMap.map_add, map_add, h₁, h₂]

  have hleft : ∀ y z, TensorProduct.map (LinearMap.mulLeft T (r y)) LinearMap.id (F z) =
      F (TensorProduct.map (LinearMap.mulLeft S y) LinearMap.id z) := by
    intro y z
    induction z using TensorProduct.induction_on with
    | zero => rw [LinearMap.map_zero, LinearMap.map_zero, LinearMap.map_zero, LinearMap.map_zero]
    | tmul a a' =>
      rw [hF, TensorProduct.map_tmul, TensorProduct.map_tmul, hF, LinearMap.mulLeft_apply, LinearMap.mulLeft_apply,
        LinearMap.id_apply, LinearMap.id_apply, map_mul r y a]
    | add z₁ z₂ h₁ h₂ => rw [LinearMap.map_add, LinearMap.map_add, LinearMap.map_add, LinearMap.map_add, h₁, h₂]
  have hright : ∀ y z, TensorProduct.map LinearMap.id (LinearMap.mulRight T (r y)) (F z) =
      F (TensorProduct.map LinearMap.id (LinearMap.mulRight S y) z) := by
    intro y z
    induction z using TensorProduct.induction_on with
    | zero => rw [LinearMap.map_zero, LinearMap.map_zero, LinearMap.map_zero, LinearMap.map_zero]
    | tmul a a' =>
      rw [hF, TensorProduct.map_tmul, TensorProduct.map_tmul, hF, LinearMap.mulRight_apply, LinearMap.mulRight_apply,
        LinearMap.id_apply, LinearMap.id_apply, map_mul r a' y]
    | add z₁ z₂ h₁ h₂ => rw [LinearMap.map_add, LinearMap.map_add, LinearMap.map_add, LinearMap.map_add, h₁, h₂]
  refine ⟨F e, ?_, ?_⟩
  · rw [hmul, he₁, map_one]
  · intro x
    obtain ⟨y, rfl⟩ := hrsurj x
    rw [hleft, hright, he₂]

end sepBC

end PoleCore

theorem solution
    (S : Type) [CommRing S] [IsLocalRing S] {Λ : Type} [Ring Λ]
    (e : (S ⊗[ℤ] Λ) ⊗[S] (S ⊗[ℤ] Λ)) (he₁ : LinearMap.mul' S (S ⊗[ℤ] Λ) e = 1)
    (he₂ : ∀ x : S ⊗[ℤ] Λ, TensorProduct.map (LinearMap.mulLeft S x) LinearMap.id e =
      TensorProduct.map LinearMap.id (LinearMap.mulRight S x) e) :
    ∃ eΛ : ((IsLocalRing.ResidueField S) ⊗[ℤ] Λ) ⊗[(IsLocalRing.ResidueField S)] ((IsLocalRing.ResidueField S) ⊗[ℤ] Λ),
      LinearMap.mul' (IsLocalRing.ResidueField S) ((IsLocalRing.ResidueField S) ⊗[ℤ] Λ) eΛ = 1 ∧
      ∀ x : (IsLocalRing.ResidueField S) ⊗[ℤ] Λ,
        TensorProduct.map (LinearMap.mulLeft (IsLocalRing.ResidueField S) x) LinearMap.id eΛ =
          TensorProduct.map LinearMap.id (LinearMap.mulRight (IsLocalRing.ResidueField S) x) eΛ :=
  PoleCore.exists_sepElt_baseChange_of_surjective (IsLocalRing.residue S) IsLocalRing.residue_surjective e he₁ he₂

end S_IsLocalRing_exists_separabilityElement_residueField_tensor_of_separabilityElement
end P2MW

-- merged from Theorems/Thm_IsLocalRing_exists_separabilityElement_residueField_tensor_of_separabilityElement.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem IsLocalRing.exists_separabilityElement_residueField_tensor_of_separabilityElement
    (S : Type) [CommRing S] [IsLocalRing S] {Λ : Type} [Ring Λ]
    (e : (S ⊗[ℤ] Λ) ⊗[S] (S ⊗[ℤ] Λ)) (he₁ : LinearMap.mul' S (S ⊗[ℤ] Λ) e = 1)
    (he₂ : ∀ x : S ⊗[ℤ] Λ, TensorProduct.map (LinearMap.mulLeft S x) LinearMap.id e =
      TensorProduct.map LinearMap.id (LinearMap.mulRight S x) e) :
    ∃ eΛ : ((IsLocalRing.ResidueField S) ⊗[ℤ] Λ) ⊗[(IsLocalRing.ResidueField S)] ((IsLocalRing.ResidueField S) ⊗[ℤ] Λ),
      LinearMap.mul' (IsLocalRing.ResidueField S) ((IsLocalRing.ResidueField S) ⊗[ℤ] Λ) eΛ = 1 ∧
      ∀ x : (IsLocalRing.ResidueField S) ⊗[ℤ] Λ,
        TensorProduct.map (LinearMap.mulLeft (IsLocalRing.ResidueField S) x) LinearMap.id eΛ =
          TensorProduct.map LinearMap.id (LinearMap.mulRight (IsLocalRing.ResidueField S) x) eΛ := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_exists_separabilityElement_residueField_tensor_of_separabilityElement.solution

end
