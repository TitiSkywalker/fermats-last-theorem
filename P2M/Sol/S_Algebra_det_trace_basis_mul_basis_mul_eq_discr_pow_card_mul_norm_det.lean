import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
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
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_det_trace_basis_mul_basis_mul_eq_discr_pow_card_mul_norm_det

set_option autoImplicit false
set_option linter.unusedSectionVars false

p2m_open "Matrix Module Matrix.Module"

namespace DiscTower

variable {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
variable {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]

noncomputable def traceDot (R S : Type*) [CommRing R] [CommRing S] [Algebra R S] (κ : Type*) [Fintype κ] :
    LinearMap.BilinForm R (κ → S) :=
  LinearMap.mk₂ R (fun x y : κ → S => Algebra.trace R S (∑ i, x i * y i))
    (fun x x' y => by
      simp only [Pi.add_apply, add_mul, Finset.sum_add_distrib, map_add])
    (fun r x y => by
      simp only [Pi.smul_apply, smul_mul_assoc, ← Finset.smul_sum, map_smul])
    (fun x y y' => by
      simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib, map_add])
    (fun r x y => by
      simp only [Pi.smul_apply, mul_smul_comm, ← Finset.smul_sum, map_smul])

@[scoped simp] theorem traceDot_apply (x y : κ → S) :
    traceDot R S κ x y = Algebra.trace R S (∑ i, x i * y i) := rfl

noncomputable def β (b : Basis ι R S) : Basis (ι × κ) R (κ → S) :=
  b.smulTower (Pi.basisFun S κ)

theorem β_apply (b : Basis ι R S) (p : ι × κ) : β (κ := κ) b p = Pi.single p.2 (b p.1) := by
  ext k
  rw [β, Basis.smulTower_apply, Pi.basisFun_apply, Pi.smul_apply, Pi.single_apply, Pi.single_apply]
  split_ifs <;> simp

theorem sum_single_mul_single (i j : κ) (s t : S) :
    (∑ k, (Pi.single i s : κ → S) k * (Pi.single j t : κ → S) k) = if i = j then s * t else 0 := by
  classical
  have : ∀ k, (Pi.single i s : κ → S) k * (Pi.single j t : κ → S) k =
      if k = i then (if i = j then s * t else 0) else 0 := by
    intro k
    by_cases hki : k = i
    · subst hki
      by_cases hij : k = j
      · subst hij; simp
      · simp [hij]
    · simp [hki]
  rw [Finset.sum_congr rfl fun k _ => this k, Finset.sum_ite_eq' Finset.univ i]
  simp

theorem toMatrix_traceDot (b : Basis ι R S) :
    LinearMap.BilinForm.toMatrix (β b) (traceDot R S κ) =
      Matrix.blockDiagonal fun _ : κ => Algebra.traceMatrix R b := by
  ext p q
  rw [LinearMap.BilinForm.toMatrix_apply, traceDot_apply, β_apply, β_apply, sum_single_mul_single,
    Matrix.blockDiagonal_apply, Algebra.traceMatrix_apply, Algebra.traceForm_apply]
  by_cases h : p.2 = q.2
  · simp [h]
  · simp [h]

theorem det_toMatrix_traceDot (b : Basis ι R S) :
    (LinearMap.BilinForm.toMatrix (β b) (traceDot R S κ)).det = Algebra.discr R b ^ Fintype.card κ := by
  rw [toMatrix_traceDot, Matrix.det_blockDiagonal, Finset.prod_const, Finset.card_univ, Algebra.discr_def]

noncomputable def mulVecR (R : Type*) [CommRing R] [Algebra R S] (G : Matrix κ κ S) : (κ → S) →ₗ[R] (κ → S) :=
  (Matrix.toLin' G).restrictScalars R

theorem mulVecR_apply (G : Matrix κ κ S) (y : κ → S) : mulVecR R G y = G *ᵥ y := by
  simp [mulVecR]

theorem det_mulVecR (b : Basis ι R S) (G : Matrix κ κ S) :
    LinearMap.det (mulVecR R G) = Algebra.norm R G.det := by
  haveI : Module.Free R S := Module.Free.of_basis b
  rw [mulVecR, LinearMap.det_restrictScalars, LinearMap.det_toLin']

theorem toMatrix_compRight_apply (b : Basis ι R S) (G : Matrix κ κ S) (p q : ι × κ) :
    LinearMap.BilinForm.toMatrix (β b) ((traceDot R S κ).compRight (mulVecR R G)) p q =
      Algebra.trace R S (b p.1 * b q.1 * G p.2 q.2) := by
  rw [LinearMap.BilinForm.toMatrix_apply, LinearMap.BilinForm.compRight_apply, traceDot_apply, mulVecR_apply,
    β_apply, β_apply]
  congr 1
  have hG : ∀ k, (G *ᵥ (Pi.single q.2 (b q.1) : κ → S)) k = G k q.2 * b q.1 := by
    intro k
    simp [Matrix.mulVec, dotProduct, Pi.single_apply]
  simp_rw [hG]
  have : ∀ k, (Pi.single p.2 (b p.1) : κ → S) k * (G k q.2 * b q.1) =
      if k = p.2 then b p.1 * b q.1 * G p.2 q.2 else 0 := by
    intro k
    by_cases hk : k = p.2
    · subst hk; simp; ring
    · simp [hk]
  rw [Finset.sum_congr rfl fun k _ => this k, Finset.sum_ite_eq' Finset.univ p.2]
  simp

theorem det_trace_mul_mul_eq (b : Basis ι R S) (G : Matrix κ κ S) :
    (Matrix.of fun p q : ι × κ => Algebra.trace R S (b p.1 * b q.1 * G p.2 q.2)).det =
      Algebra.discr R b ^ Fintype.card κ * Algebra.norm R G.det := by
  have hM : (Matrix.of fun p q : ι × κ => Algebra.trace R S (b p.1 * b q.1 * G p.2 q.2)) =
      LinearMap.BilinForm.toMatrix (β b) ((traceDot R S κ).compRight (mulVecR R G)) := by
    ext p q
    rw [Matrix.of_apply, toMatrix_compRight_apply]
  rw [hM, LinearMap.BilinForm.toMatrix_compRight, Matrix.det_mul, det_toMatrix_traceDot, LinearMap.det_toMatrix,
    det_mulVecR b]

end DiscTower
p2m_reactivate "P2MW.S_Algebra_det_trace_basis_mul_basis_mul_eq_discr_pow_card_mul_norm_det.DiscTower"

theorem solution
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
    (b : Module.Basis ι R S) (G : Matrix κ κ S) :
    (Matrix.of fun p q : ι × κ => Algebra.trace R S (b p.1 * b q.1 * G p.2 q.2)).det =
      Algebra.discr R b ^ Fintype.card κ * Algebra.norm R G.det :=
  DiscTower.det_trace_mul_mul_eq b G

end S_Algebra_det_trace_basis_mul_basis_mul_eq_discr_pow_card_mul_norm_det
end P2MW

-- merged from Theorems/Thm_Algebra_det_trace_basis_mul_basis_mul_eq_discr_pow_card_mul_norm_det.lean
section
set_option autoImplicit false

theorem Algebra.det_trace_basis_mul_basis_mul_eq_discr_pow_card_mul_norm_det
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
    (b : Module.Basis ι R S) (G : Matrix κ κ S) :
    (Matrix.of fun p q : ι × κ => Algebra.trace R S (b p.1 * b q.1 * G p.2 q.2)).det =
      Algebra.discr R b ^ Fintype.card κ * Algebra.norm R G.det := by p2m_exact_reverting @_root_.P2MW.S_Algebra_det_trace_basis_mul_basis_mul_eq_discr_pow_card_mul_norm_det.solution

end
