import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.Kaehler.TensorProduct
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.RingHom.Unramified
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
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
import Mathlib.CategoryTheory.Monoidal.Skeleton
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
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

namespace P2MW.S_Algebra_FormallyUnramified_of_forall_isAlgClosed_formallyUnramified_tensorProduct_map

set_option autoImplicit false

universe u

open TensorProduct

namespace Alpha1rSol

theorem subsingleton_baseChange_kaehler
    {S : Type u} [CommRing S] {A B : Type u} [CommRing A] [CommRing B]
    [Algebra S A] [Algebra S B] [Algebra A B] [IsScalarTower S A B]
    (k : Type u) [Field k] [Algebra S k]
    (h : (Algebra.TensorProduct.map (IsScalarTower.toAlgHom S A B) (AlgHom.id S k)).toRingHom.FormallyUnramified) :
    Subsingleton ((B ⊗[S] k) ⊗[B] Ω[B⁄A]) := by
  let f := Algebra.TensorProduct.map (IsScalarTower.toAlgHom S A B) (AlgHom.id S k)
  letI : Algebra (A ⊗[S] k) (B ⊗[S] k) := f.toRingHom.toAlgebra
  haveI : IsScalarTower A (A ⊗[S] k) (B ⊗[S] k) :=
    IsScalarTower.of_algebraMap_eq (R := A) (S := A ⊗[S] k) (A := B ⊗[S] k) (fun a => by
    rw [RingHom.algebraMap_toAlgebra]
    show algebraMap A (B ⊗[S] k) a = f (algebraMap A (A ⊗[S] k) a)
    rw [Algebra.TensorProduct.algebraMap_apply, Algebra.TensorProduct.algebraMap_apply, Algebra.algebraMap_self,
      RingHom.id_apply]
    show algebraMap A B a ⊗ₜ[S] (1 : k) = f (a ⊗ₜ 1)
    rw [Algebra.TensorProduct.map_tmul]
    rfl)
  haveI : Algebra.IsPushout A (A ⊗[S] k) B (B ⊗[S] k) := by
    refine (Algebra.IsPushout.tensorProduct_tensorProduct S k A B ?_).symm
    ext x
    show f ((1 : A) ⊗ₜ[S] x) = (1 : B) ⊗ₜ[S] x
    rw [Algebra.TensorProduct.map_tmul, map_one]
    rfl
  haveI : Algebra.FormallyUnramified (A ⊗[S] k) (B ⊗[S] k) := h
  haveI : Subsingleton Ω[(B ⊗[S] k)⁄(A ⊗[S] k)] := Algebra.FormallyUnramified.subsingleton_kaehlerDifferential
  exact (KaehlerDifferential.tensorKaehlerEquiv A (A ⊗[S] k) B (B ⊗[S] k)).toEquiv.subsingleton

theorem subsingleton_tensor_of_subsingleton_baseChange
    {S : Type u} [CommRing S] {B : Type u} [CommRing B] [Algebra S B]
    (k : Type u) [Field k] [Algebra S k] [Algebra B k] [IsScalarTower S B k]
    (M : Type*) [AddCommGroup M] [Module B M] [h : Subsingleton ((B ⊗[S] k) ⊗[B] M)] :
    Subsingleton (k ⊗[B] M) := by
  let ψ : B ⊗[S] k →ₐ[S] k := Algebra.TensorProduct.lift (IsScalarTower.toAlgHom S B k) (AlgHom.id S k)
    (fun _ _ => Commute.all _ _)
  letI : Algebra (B ⊗[S] k) k := ψ.toRingHom.toAlgebra
  haveI : IsScalarTower B (B ⊗[S] k) k :=
    IsScalarTower.of_algebraMap_eq (R := B) (S := B ⊗[S] k) (A := k) (fun b => by
    rw [RingHom.algebraMap_toAlgebra]
    show algebraMap B k b = ψ (b ⊗ₜ 1)
    rw [Algebra.TensorProduct.lift_tmul, map_one, mul_one]
    rfl)
  exact (TensorProduct.AlgebraTensorModule.cancelBaseChange B (B ⊗[S] k) k k M).symm.toEquiv.subsingleton

theorem subsingleton_tensor_of_field_ext
    {B : Type u} [CommRing B] (κ : Type u) [Field κ] [Algebra B κ] (k : Type u) [Field k] [Algebra κ k] [Algebra B k]
    [IsScalarTower B κ k] (M : Type*) [AddCommGroup M] [Module B M] [h : Subsingleton (k ⊗[B] M)] :
    Subsingleton (κ ⊗[B] M) := by
  haveI : Subsingleton (k ⊗[κ] (κ ⊗[B] M)) :=
    (TensorProduct.AlgebraTensorModule.cancelBaseChange B κ k k M).toEquiv.subsingleton
  exact (Module.FaithfullyFlat.subsingleton_tensorProduct_iff_right κ k).mp this

theorem not_mem_support_of_subsingleton_quotient_tensor
    {B : Type u} [CommRing B] (M : Type*) [AddCommGroup M] [Module B M] [Module.Finite B M]
    (m : Ideal B) [hm : m.IsMaximal] [h : Subsingleton ((B ⧸ m) ⊗[B] M)] :
    (⟨m, hm.isPrime⟩ : PrimeSpectrum B) ∉ Module.support B M := by
  have hsub : Subsingleton (M ⧸ (m • (⊤ : Submodule B M))) :=
    (TensorProduct.quotTensorEquivQuotSMul M m).symm.toEquiv.subsingleton
  have htop : m • (⊤ : Submodule B M) = ⊤ := by
    rw [eq_top_iff]
    intro x _
    exact (Submodule.Quotient.mk_eq_zero _).mp (Subsingleton.elim _ _)
  obtain ⟨r, hr1, hr⟩ := Submodule.exists_sub_one_mem_and_smul_eq_zero_of_fg_of_le_smul m (⊤ : Submodule B M)
    Module.Finite.fg_top (by rw [htop])
  rw [Module.mem_support_iff_of_finite]
  intro hle
  have hrann : r ∈ Module.annihilator B M := by
    rw [Module.mem_annihilator]
    intro x; exact hr x trivial
  have hrm : r ∈ m := hle hrann
  have : (1 : B) ∈ m := by
    have := m.sub_mem hrm hr1
    rwa [sub_sub_cancel] at this
  exact hm.ne_top ((Ideal.eq_top_iff_one _).mpr this)

end Alpha1rSol

open Alpha1rSol in
theorem solution
    {S : Type u} [CommRing S] {A B : Type u} [CommRing A] [CommRing B]
    [Algebra S A] [Algebra S B] [Algebra A B] [IsScalarTower S A B] [Algebra.FiniteType S B]
    (h : ∀ (k : Type u) [Field k] [IsAlgClosed k] [Algebra S k],
      (Algebra.TensorProduct.map (IsScalarTower.toAlgHom S A B) (AlgHom.id S k)).toRingHom.FormallyUnramified) :
    Algebra.FormallyUnramified A B := by
  classical
  haveI : Algebra.FiniteType A B := Algebra.FiniteType.of_restrictScalars_finiteType S A B
  haveI : Module.Finite B Ω[B⁄A] := inferInstance
  suffices hs : Subsingleton Ω[B⁄A] from ⟨hs⟩
  rw [← Module.support_eq_empty_iff (R := B), Set.eq_empty_iff_forall_notMem]
  intro p hp
  obtain ⟨m, hm, hpm⟩ := Ideal.exists_le_maximal p.asIdeal p.isPrime.ne_top
  haveI := hm
  have hmsupp : (⟨m, hm.isPrime⟩ : PrimeSpectrum B) ∈ Module.support B Ω[B⁄A] := Module.mem_support_mono hpm hp

  letI : Field (B ⧸ m) := Ideal.Quotient.field m
  haveI : Subsingleton ((B ⊗[S] AlgebraicClosure (B ⧸ m)) ⊗[B] Ω[B⁄A]) :=
    subsingleton_baseChange_kaehler (AlgebraicClosure (B ⧸ m)) (h (AlgebraicClosure (B ⧸ m)))
  haveI : Subsingleton (AlgebraicClosure (B ⧸ m) ⊗[B] Ω[B⁄A]) :=
    subsingleton_tensor_of_subsingleton_baseChange (S := S) (AlgebraicClosure (B ⧸ m)) Ω[B⁄A]
  haveI : Subsingleton ((B ⧸ m) ⊗[B] Ω[B⁄A]) := subsingleton_tensor_of_field_ext (B ⧸ m) (AlgebraicClosure (B ⧸ m)) Ω[B⁄A]
  exact not_mem_support_of_subsingleton_quotient_tensor Ω[B⁄A] m hmsupp

end S_Algebra_FormallyUnramified_of_forall_isAlgClosed_formallyUnramified_tensorProduct_map
end P2MW

-- merged from Theorems/Thm_Algebra_FormallyUnramified_of_forall_isAlgClosed_formallyUnramified_tensorProduct_map.lean
section
set_option autoImplicit false

universe u

open TensorProduct

theorem Algebra.FormallyUnramified.of_forall_isAlgClosed_formallyUnramified_tensorProduct_map
    {S : Type u} [CommRing S] {A B : Type u} [CommRing A] [CommRing B]
    [Algebra S A] [Algebra S B] [Algebra A B] [IsScalarTower S A B] [Algebra.FiniteType S B]
    (h : ∀ (k : Type u) [Field k] [IsAlgClosed k] [Algebra S k],
      (Algebra.TensorProduct.map (IsScalarTower.toAlgHom S A B) (AlgHom.id S k)).toRingHom.FormallyUnramified) :
    Algebra.FormallyUnramified A B := by p2m_exact_reverting @_root_.P2MW.S_Algebra_FormallyUnramified_of_forall_isAlgClosed_formallyUnramified_tensorProduct_map.solution

end
