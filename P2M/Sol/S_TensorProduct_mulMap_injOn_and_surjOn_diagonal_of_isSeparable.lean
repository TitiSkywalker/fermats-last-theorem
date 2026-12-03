import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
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
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Kaehler.TensorProduct
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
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
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_TensorProduct_mulMap_injOn_and_surjOn_diagonal_of_isSeparable

set_option autoImplicit false

p2m_open_scoped "TensorProduct P2MW.S_TensorProduct_mulMap_injOn_and_surjOn_diagonal_of_isSeparable.TensorProduct"

namespace TensorProduct
p2m_export "TensorProduct" "tmul_zero smul_tmul' lift ext tmul map tmul_add tmul_smul"
namespace DiagEigenAux
p2m_open "TensorProduct"

variable {F K P : Type*} [Field F] [Field K] [Algebra F K]
  [AddCommGroup P] [Module K P] [Module F P] [IsScalarTower F K P]

noncomputable abbrev ρ (k : K) : K ⊗[F] P →ₗ[K] K ⊗[F] P :=
  LinearMap.baseChange K ((LinearMap.lsmul K P k).restrictScalars F)

variable (F) in
theorem ρ_tmul (k x : K) (v : P) : ρ (F := F) k (x ⊗ₜ[F] v) = x ⊗ₜ[F] (k • v) := by
  simp [ρ, LinearMap.baseChange_tmul]

theorem ρ_add_apply (b₁ b₂ : K) (m : K ⊗[F] P) : ρ (b₁ + b₂) m = ρ b₁ m + ρ b₂ m := by
  induction m using TensorProduct.induction_on with
  | zero => simp
  | tmul x v => rw [ρ_tmul, ρ_tmul, ρ_tmul, add_smul, TensorProduct.tmul_add]
  | add m₁ m₂ h₁ h₂ => rw [map_add, map_add, map_add, h₁, h₂]; abel

theorem ρ_smul_apply (c : F) (b : K) (m : K ⊗[F] P) : ρ (c • b) m = c • ρ b m := by
  induction m using TensorProduct.induction_on with
  | zero => simp
  | tmul x v => rw [ρ_tmul, ρ_tmul, smul_assoc, TensorProduct.tmul_smul]
  | add m₁ m₂ h₁ h₂ => rw [map_add, map_add, h₁, h₂, smul_add]

theorem ρ_mul_apply (b x : K) (m : K ⊗[F] P) : ρ (b * x) m = ρ b (ρ x m) := by
  induction m using TensorProduct.induction_on with
  | zero => simp
  | tmul y v => rw [ρ_tmul, ρ_tmul, ρ_tmul, mul_smul]
  | add m₁ m₂ h₁ h₂ => rw [map_add, map_add, map_add, h₁, h₂]

theorem ρ_comm_apply (b x : K) (m : K ⊗[F] P) : ρ b (ρ x m) = ρ x (ρ b m) := by
  rw [← ρ_mul_apply, ← ρ_mul_apply, mul_comm]

noncomputable def actBil : K →ₗ[F] K →ₗ[F] (K ⊗[F] P →ₗ[F] K ⊗[F] P) :=
  LinearMap.mk₂ F (fun a b => (a • ρ (F := F) b).restrictScalars F)
    (fun a₁ a₂ b => LinearMap.ext fun m => by
      simp only [LinearMap.restrictScalars_apply, LinearMap.smul_apply, LinearMap.add_apply, add_smul])
    (fun c a b => LinearMap.ext fun m => by
      simp only [LinearMap.restrictScalars_apply, LinearMap.smul_apply, smul_assoc])
    (fun a b₁ b₂ => LinearMap.ext fun m => by
      simp only [LinearMap.restrictScalars_apply, LinearMap.smul_apply, LinearMap.add_apply, ρ_add_apply, smul_add])
    (fun c a b => LinearMap.ext fun m => by
      simp only [LinearMap.restrictScalars_apply, LinearMap.smul_apply, ρ_smul_apply]
      rw [smul_comm])

noncomputable def act : K ⊗[F] K →ₗ[F] (K ⊗[F] P →ₗ[F] K ⊗[F] P) :=
  TensorProduct.lift actBil

theorem act_tmul (a b : K) (m : K ⊗[F] P) : act (a ⊗ₜ[F] b) m = a • ρ b m := by
  simp [act, actBil]

theorem act_smul_left (r : K ⊗[F] K) (x : K) (m : K ⊗[F] P) : act r (x • m) = x • act r m := by
  induction r using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => rw [act_tmul, act_tmul, map_smul, smul_comm]
  | add r₁ r₂ h₁ h₂ => rw [map_add, LinearMap.add_apply, LinearMap.add_apply, h₁, h₂, smul_add]

theorem act_ρ (r : K ⊗[F] K) (x : K) (m : K ⊗[F] P) : act r (ρ x m) = ρ x (act r m) := by
  induction r using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => rw [act_tmul, act_tmul, map_smul, ρ_comm_apply]
  | add r₁ r₂ h₁ h₂ => rw [map_add, LinearMap.add_apply, LinearMap.add_apply, h₁, h₂, map_add]

theorem act_tmul_one_mul (x : K) (r : K ⊗[F] K) (m : K ⊗[F] P) :
    act ((x ⊗ₜ[F] (1 : K)) * r) m = x • act r m := by
  induction r using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => rw [Algebra.TensorProduct.tmul_mul_tmul, one_mul, act_tmul, act_tmul, mul_smul]
  | add r₁ r₂ h₁ h₂ => rw [mul_add, map_add, LinearMap.add_apply, h₁, h₂, map_add, LinearMap.add_apply, smul_add]

theorem act_one_tmul_mul (x : K) (r : K ⊗[F] K) (m : K ⊗[F] P) :
    act (((1 : K) ⊗ₜ[F] x) * r) m = ρ x (act r m) := by
  induction r using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => rw [Algebra.TensorProduct.tmul_mul_tmul, one_mul, act_tmul, act_tmul, ρ_mul_apply, map_smul]
  | add r₁ r₂ h₁ h₂ => rw [mul_add, map_add, LinearMap.add_apply, h₁, h₂, map_add, LinearMap.add_apply, map_add]

theorem act_eq_lmul_smul_of_diag (w : K ⊗[F] P) (hw : ∀ k : K, k • w = ρ (F := F) k w) (r : K ⊗[F] K) :
    act r w = (Algebra.TensorProduct.lmul' F (S := K) r) • w := by
  induction r using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => rw [act_tmul, ← hw b, ← mul_smul, Algebra.TensorProduct.lmul'_apply_tmul]
  | add r₁ r₂ h₁ h₂ => rw [map_add, LinearMap.add_apply, h₁, h₂, map_add, add_smul]

end TensorProduct.DiagEigenAux

theorem solution
    {F K P : Type*} [Field F] [Field K] [Algebra F K] [FiniteDimensional F K] [Algebra.IsSeparable F K]
    [AddCommGroup P] [Module K P] [Module F P] [IsScalarTower F K P]
    (π : K ⊗[F] P →ₗ[K] P) (hπ : ∀ (a : K) (v : P), π (a ⊗ₜ[F] v) = a • v) :
    (∀ w : K ⊗[F] P,
        (∀ k : K, k • w = LinearMap.baseChange K ((LinearMap.lsmul K P k).restrictScalars F) w) →
          π w = 0 → w = 0) ∧
      ∀ v : P, ∃ w : K ⊗[F] P,
        (∀ k : K, k • w = LinearMap.baseChange K ((LinearMap.lsmul K P k).restrictScalars F) w) ∧ π w = v := by
  open TensorProduct.DiagEigenAux in

  haveI : Algebra.FormallyUnramified F K := Algebra.FormallyUnramified.of_isSeparable F K
  obtain ⟨t, ht1, ht2⟩ := (Algebra.FormallyUnramified.iff_exists_tensorProduct (R := F) (S := K)).mp inferInstance
  have hkey : ∀ x : K, ((x ⊗ₜ[F] (1 : K)) * t) = (((1 : K) ⊗ₜ[F] x) * t) := by
    intro x
    have := ht1 x
    rw [sub_mul, sub_eq_zero] at this
    exact this.symm

  change (∀ w : K ⊗[F] P, (∀ k : K, k • w = ρ (F := F) k w) → π w = 0 → w = 0) ∧
    ∀ v : P, ∃ w : K ⊗[F] P, (∀ k : K, k • w = ρ (F := F) k w) ∧ π w = v

  have hπρ : ∀ (b : K) (m : K ⊗[F] P), π (ρ (F := F) b m) = b • π m := by
    intro b m
    induction m using TensorProduct.induction_on with
    | zero => simp
    | tmul x v => rw [ρ_tmul, hπ, hπ, smul_comm]
    | add m₁ m₂ h₁ h₂ => rw [map_add, map_add, h₁, h₂, map_add, smul_add]
  have hπact : ∀ (r : K ⊗[F] K) (m : K ⊗[F] P), π (act r m) = (Algebra.TensorProduct.lmul' F (S := K) r) • π m := by
    intro r m
    induction r using TensorProduct.induction_on with
    | zero => simp
    | tmul a b => rw [act_tmul, map_smul, hπρ, ← mul_smul, Algebra.TensorProduct.lmul'_apply_tmul]
    | add r₁ r₂ h₁ h₂ => rw [map_add, LinearMap.add_apply, map_add, h₁, h₂, map_add, add_smul]

  have hT : ∀ m : K ⊗[F] P, act t m = act t ((1 : K) ⊗ₜ[F] π m) := by
    intro m
    induction m using TensorProduct.induction_on with
    | zero => simp
    | tmul x v =>
      calc act t (x ⊗ₜ[F] v) = act t (x • ((1 : K) ⊗ₜ[F] v)) := by
              rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one]
        _ = act ((x ⊗ₜ[F] (1 : K)) * t) ((1 : K) ⊗ₜ[F] v) := by rw [act_tmul_one_mul, act_smul_left]
        _ = act (((1 : K) ⊗ₜ[F] x) * t) ((1 : K) ⊗ₜ[F] v) := by rw [hkey]
        _ = act t (ρ (F := F) x ((1 : K) ⊗ₜ[F] v)) := by rw [act_one_tmul_mul, act_ρ]
        _ = act t ((1 : K) ⊗ₜ[F] π (x ⊗ₜ[F] v)) := by rw [ρ_tmul, hπ]
    | add m₁ m₂ h₁ h₂ => rw [map_add, h₁, h₂, ← map_add, ← TensorProduct.tmul_add, ← map_add]
  constructor
  · intro w hw hπw
    have h1 : act t w = w := by rw [act_eq_lmul_smul_of_diag w hw t, ht2, one_smul]
    rw [← h1, hT w, hπw, TensorProduct.tmul_zero, map_zero]
  · intro v
    refine ⟨act t ((1 : K) ⊗ₜ[F] v), fun k => ?_, ?_⟩
    · rw [← act_tmul_one_mul, hkey, act_one_tmul_mul]
    · rw [hπact, ht2, one_smul, hπ, one_smul]

end S_TensorProduct_mulMap_injOn_and_surjOn_diagonal_of_isSeparable
end P2MW

-- merged from Theorems/Thm_TensorProduct_mulMap_injOn_and_surjOn_diagonal_of_isSeparable.lean
section
set_option autoImplicit false
open scoped TensorProduct

theorem TensorProduct.mulMap_injOn_and_surjOn_diagonal_of_isSeparable
    {F K P : Type*} [Field F] [Field K] [Algebra F K] [FiniteDimensional F K] [Algebra.IsSeparable F K]
    [AddCommGroup P] [Module K P] [Module F P] [IsScalarTower F K P]
    (π : K ⊗[F] P →ₗ[K] P) (hπ : ∀ (a : K) (v : P), π (a ⊗ₜ[F] v) = a • v) :
    (∀ w : K ⊗[F] P,
        (∀ k : K, k • w = LinearMap.baseChange K ((LinearMap.lsmul K P k).restrictScalars F) w) →
          π w = 0 → w = 0) ∧
      ∀ v : P, ∃ w : K ⊗[F] P,
        (∀ k : K, k • w = LinearMap.baseChange K ((LinearMap.lsmul K P k).restrictScalars F) w) ∧ π w = v := by p2m_exact_reverting @_root_.P2MW.S_TensorProduct_mulMap_injOn_and_surjOn_diagonal_of_isSeparable.solution

end
