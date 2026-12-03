import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Pi.Monoidal
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.LinearAlgebra.CliffordAlgebra.BaseChange
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RepresentationTheory.Induced
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.CoassocSimps
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.CliffordAlgebra.Conjugation
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.QuadraticForm.TensorProduct
import Mathlib.LinearAlgebra.TensorProduct.Opposite
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util
import Definitions.Def_Compat_Mathlib430
namespace P2MW.S_Rep_nonempty_ind_res_iso_tensor_ofMulAction_quotient
set_option maxHeartbeats 200000

set_option autoImplicit false
set_option maxHeartbeats 200000
set_option synthInstance.maxHeartbeats 20000
set_option Elab.async false

p2m_open "CategoryTheory CategoryTheory.MonoidalCategory Module"
open scoped Classical

set_option linter.unusedSimpArgs false

namespace PermInd

open Representation

variable {k : Type} [CommRing k] {G : Type} [Group G] (D : Subgroup G) (M : Rep.{0} k G)

lemma rho_inv_self (g : G) (m : M) : M.ρ g⁻¹ (M.ρ g m) = m := by
  rw [← Module.End.mul_apply, ← map_mul, inv_mul_cancel, map_one, Module.End.one_apply]

lemma rho_self_inv (g : G) (m : M) : M.ρ g (M.ρ g⁻¹ m) = m := by
  rw [← Module.End.mul_apply, ← map_mul, mul_inv_cancel, map_one, Module.End.one_apply]

abbrev ρD : Representation k D M := M.ρ.comp D.subtype

noncomputable def fwdAux : TensorProduct k (MonoidAlgebra k G) M →ₗ[k] TensorProduct k M ((G ⧸ D) →₀ k) :=
  TensorProduct.lift ((Finsupp.lift (M →ₗ[k] TensorProduct k M ((G ⧸ D) →₀ k)) k G fun g =>
    (TensorProduct.mk k M ((G ⧸ D) →₀ k)).flip (Finsupp.single ((g⁻¹ : G) : G ⧸ D) 1) ∘ₗ M.ρ g⁻¹) ∘ₗ
      (MonoidAlgebra.coeffLinearEquiv k).toLinearMap)

@[scoped simp]
lemma fwdAux_single_tmul (g : G) (r : k) (m : M) :
    fwdAux D M (MonoidAlgebra.single g r ⊗ₜ m) =
      r • (M.ρ g⁻¹ m ⊗ₜ Finsupp.single ((g⁻¹ : G) : G ⧸ D) (1 : k)) := by
  simp [fwdAux]

noncomputable def fwd : IndV D.subtype (ρD D M) →ₗ[k] TensorProduct k M ((G ⧸ D) →₀ k) :=
  Coinvariants.lift _ (fwdAux D M) fun d => by
    refine TensorProduct.ext ?_
    refine MonoidAlgebra.lhom_ext' fun g => LinearMap.ext_ring (LinearMap.ext fun m => ?_)
    have hq : (((g⁻¹ * (d : G)⁻¹ : G)) : G ⧸ D) = ((g⁻¹ : G) : G ⧸ D) := by
      rw [QuotientGroup.eq]; simp
    simp [Representation.tprod_apply, mul_inv_rev, rho_inv_self, hq]

@[scoped simp]
lemma fwd_mk_single_tmul (g : G) (r : k) (m : M) :
    fwd D M (Coinvariants.mk _ (MonoidAlgebra.single g r ⊗ₜ m)) =
      r • (M.ρ g⁻¹ m ⊗ₜ Finsupp.single ((g⁻¹ : G) : G ⧸ D) (1 : k)) := by
  simp [fwd]

noncomputable def bwdFun (q : G ⧸ D) : M →ₗ[k] IndV D.subtype (ρD D M) :=
  Quotient.liftOn' q (fun g : G => IndV.mk D.subtype (ρD D M) g⁻¹ ∘ₗ M.ρ g⁻¹) fun a b hab => by
    rw [QuotientGroup.leftRel_apply] at hab
    refine LinearMap.ext fun m => ?_

    have key := Coinvariants.mk_self_apply
      (tprod ((leftRegular k G).comp D.subtype) (ρD D M)) ⟨(a⁻¹ * b)⁻¹, D.inv_mem hab⟩
      (MonoidAlgebra.single a⁻¹ (1 : k) ⊗ₜ M.ρ a⁻¹ m)
    simp only [Representation.tprod_apply, MonoidHom.coe_comp, Function.comp_apply,
      Subgroup.coe_subtype, TensorProduct.map_tmul, ofMulAction_single, smul_eq_mul] at key
    simp only [LinearMap.coe_comp, Function.comp_apply]
    show Coinvariants.mk _ (MonoidAlgebra.single a⁻¹ (1 : k) ⊗ₜ M.ρ a⁻¹ m) =
      Coinvariants.mk _ (MonoidAlgebra.single b⁻¹ (1 : k) ⊗ₜ M.ρ b⁻¹ m)
    rw [← key, ← Module.End.mul_apply, ← map_mul]
    congr 3
    · group
    · group

@[scoped simp]
lemma bwdFun_mk (g : G) (m : M) :
    bwdFun D M (g : G ⧸ D) m = IndV.mk D.subtype (ρD D M) g⁻¹ (M.ρ g⁻¹ m) := rfl

noncomputable def bwd : TensorProduct k M ((G ⧸ D) →₀ k) →ₗ[k] IndV D.subtype (ρD D M) :=
  TensorProduct.lift (Finsupp.lift (M →ₗ[k] IndV D.subtype (ρD D M)) k (G ⧸ D) (bwdFun D M)) ∘ₗ
    (TensorProduct.comm k M ((G ⧸ D) →₀ k)).toLinearMap

@[scoped simp]
lemma bwd_tmul_single (m : M) (g : G) (r : k) :
    bwd D M (m ⊗ₜ Finsupp.single (g : G ⧸ D) r) =
      r • IndV.mk D.subtype (ρD D M) g⁻¹ (M.ρ g⁻¹ m) := by
  simp [bwd]

lemma bwd_fwd : bwd D M ∘ₗ fwd D M = LinearMap.id := by
  refine IndV.hom_ext _ _ fun g => LinearMap.ext fun m => ?_
  simp [rho_self_inv]

lemma fwd_bwd : fwd D M ∘ₗ bwd D M = LinearMap.id := by
  refine TensorProduct.ext' fun m f => ?_
  induction f using Finsupp.induction_linear with
  | zero => simp
  | add f₁ f₂ h₁ h₂ => simp_all [TensorProduct.tmul_add]
  | single q r =>
    induction q using QuotientGroup.induction_on with
    | H g =>
      simp [rho_self_inv]
      rw [← TensorProduct.tmul_smul, Finsupp.smul_single_one]

noncomputable def lequiv : IndV D.subtype (ρD D M) ≃ₗ[k] TensorProduct k M ((G ⧸ D) →₀ k) :=
  LinearEquiv.ofLinear (fwd D M) (bwd D M) (fwd_bwd D M) (bwd_fwd D M)

lemma fwd_equivariant (h : G) :
    (lequiv D M).toLinearMap ∘ₗ (ind D.subtype (ρD D M)) h =
      (M.ρ.tprod (ofMulActionFinsupp k G (G ⧸ D))) h ∘ₗ (lequiv D M).toLinearMap := by
  refine IndV.hom_ext _ _ fun g => LinearMap.ext fun m => ?_
  simp [lequiv, Representation.tprod_apply, ind_mk, mul_inv_rev, MulAction.Quotient.smul_mk]

noncomputable def iso : Rep.ind D.subtype (Rep.res D.subtype M) ≅ M ⊗ Rep.ofMulActionFinsupp k G (G ⧸ D) :=
  Rep.mkIso (Representation.Equiv.mk (lequiv D M) (fwd_equivariant D M))

end PermInd
p2m_reactivate "P2MW.S_Rep_nonempty_ind_res_iso_tensor_ofMulAction_quotient.PermInd"

theorem solution
    {k : Type} [CommRing k] {G : Type} [Group G] (D : Subgroup G) (M : Rep.{0} k G) :
    Nonempty (Rep.ind D.subtype (Rep.res D.subtype M) ≅ M ⊗ Rep.ofMulActionFinsupp k G (G ⧸ D)) :=
  ⟨PermInd.iso D M⟩
