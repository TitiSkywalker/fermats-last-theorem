import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_TensorProduct_ker_lift_le_jacobson_of_isLocalRing

set_option autoImplicit false

open scoped TensorProduct

universe u v w

namespace E89C2
open IsLocalRing

variable {R : Type u} [CommRing R] [IsLocalRing R]

theorem map_maximalIdeal_le (D : Type w) [CommRing D] [Algebra R D] [Module.Finite R D]
    [IsLocalRing D] : (maximalIdeal R).map (algebraMap R D) ≤ maximalIdeal D := by
  rw [Ideal.map_le_iff_le_comap]
  have : (Ideal.comap (algebraMap R D) (maximalIdeal D)).IsMaximal :=
    Ideal.isMaximal_comap_of_isIntegral_of_isMaximal (R := R) (maximalIdeal D)
  rw [IsLocalRing.eq_maximalIdeal this]

theorem exists_maximalIdeal_pow_le (D : Type w) [CommRing D] [Algebra R D] [Module.Finite R D]
    [IsLocalRing D] : ∃ N : ℕ, (maximalIdeal D) ^ N ≤ (maximalIdeal R).map (algebraMap R D) := by
  set J : Ideal D := (maximalIdeal R).map (algebraMap R D) with hJ
  have hJle : J ≤ maximalIdeal D := map_maximalIdeal_le D
  have hJne : J ≠ ⊤ := fun h => (maximalIdeal.isMaximal D).ne_top (top_le_iff.mp (h ▸ hJle))
  haveI : Nontrivial (D ⧸ J) := Ideal.Quotient.nontrivial_iff.mpr hJne
  haveI : IsLocalRing (D ⧸ J) :=
    IsLocalRing.of_surjective' (Ideal.Quotient.mk J) Ideal.Quotient.mk_surjective
  haveI : Module.Finite (R ⧸ maximalIdeal R) (D ⧸ J) :=
    Module.Finite.of_restrictScalars_finite R (R ⧸ maximalIdeal R) (D ⧸ J)
  letI : Field (R ⧸ maximalIdeal R) := Ideal.Quotient.field (maximalIdeal R)
  haveI : IsArtinianRing (D ⧸ J) := IsArtinianRing.of_finite (R ⧸ maximalIdeal R) (D ⧸ J)
  obtain ⟨N, hN⟩ := IsArtinianRing.isNilpotent_jacobson_bot (R := D ⧸ J)
  rw [IsLocalRing.jacobson_eq_maximalIdeal ⊥ bot_ne_top] at hN
  refine ⟨N, ?_⟩
  have hmap : (maximalIdeal D).map (Ideal.Quotient.mk J) ≤ maximalIdeal (D ⧸ J) := by
    apply IsLocalRing.le_maximalIdeal
    intro htop
    have h1 := Ideal.comap_map_of_surjective (Ideal.Quotient.mk J) Ideal.Quotient.mk_surjective
      (maximalIdeal D)
    rw [htop, Ideal.comap_top] at h1
    have h2 : maximalIdeal D ⊔ Ideal.comap (Ideal.Quotient.mk J) ⊥ ≤ maximalIdeal D :=
      sup_le le_rfl (by rw [← RingHom.ker_eq_comap_bot, Ideal.mk_ker]; exact hJle)
    rw [← h1] at h2
    exact (maximalIdeal.isMaximal D).ne_top (top_le_iff.mp h2)
  have h0 : ((maximalIdeal D) ^ N).map (Ideal.Quotient.mk J) = ⊥ := by
    rw [Ideal.map_pow]
    exact le_bot_iff.mp ((Ideal.pow_right_mono hmap N).trans (le_of_eq hN))
  rwa [Ideal.map_eq_bot_iff_le_ker, Ideal.mk_ker] at h0

theorem main {C : Type v} [CommRing C] [Algebra R C] [Module.Finite R C]
    {D : Type w} [CommRing D] [Algebra R D] [Module.Finite R D] [IsLocalRing D]
    (ε : D →ₐ[R] R) :
    RingHom.ker (Algebra.TensorProduct.lift (AlgHom.id R C) ((Algebra.ofId R C).comp ε)
        (fun _ _ => Commute.all _ _) : C ⊗[R] D →ₐ[R] C) ≤ Ideal.jacobson ⊥ := by
  set f : C ⊗[R] D →ₐ[R] C := Algebra.TensorProduct.lift (AlgHom.id R C)
    ((Algebra.ofId R C).comp ε) (fun _ _ => Commute.all _ _) with hfdef
  have hε : Function.Surjective ε := fun r => ⟨algebraMap R D r, AlgHom.commutes ε r⟩

  have hf : ∀ x, f x = Algebra.TensorProduct.rid R R C
      (Algebra.TensorProduct.map (AlgHom.id R C) ε x) := by
    intro x
    induction x using TensorProduct.induction_on with
    | zero => simp
    | tmul c d =>
        simp only [hfdef, Algebra.TensorProduct.lift_tmul, AlgHom.id_apply, AlgHom.comp_apply,
          Algebra.ofId_apply, Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.rid_tmul,
          Algebra.smul_def, mul_comm]
    | add x y hx hy => rw [map_add, hx, hy, map_add, map_add]
  have hker : RingHom.ker f = (RingHom.ker ε).map
      (Algebra.TensorProduct.includeRight : D →ₐ[R] C ⊗[R] D) := by
    rw [← Algebra.TensorProduct.lTensor_ker ε hε]
    ext x
    rw [RingHom.mem_ker, RingHom.mem_ker, hf, map_eq_zero_iff _ (Algebra.TensorProduct.rid R R C).injective]

  have hI : RingHom.ker ε ≤ maximalIdeal D := IsLocalRing.le_maximalIdeal (RingHom.ker_ne_top ε)
  obtain ⟨N, hN⟩ := exists_maximalIdeal_pow_le (R := R) D
  have hK : (RingHom.ker f) ^ N ≤ (maximalIdeal R).map (algebraMap R (C ⊗[R] D)) := by
    rw [hker, ← Ideal.map_pow]
    refine (Ideal.map_mono ((Ideal.pow_right_mono hI N).trans hN)).trans ?_
    rw [Ideal.map_le_iff_le_comap, Ideal.map_le_iff_le_comap]
    intro r hr
    rw [Ideal.mem_comap, Ideal.mem_comap]
    have : (Algebra.TensorProduct.includeRight : D →ₐ[R] C ⊗[R] D) (algebraMap R D r) =
        algebraMap R (C ⊗[R] D) r := AlgHom.commutes _ r
    rw [this]
    exact Ideal.mem_map_of_mem _ hr

  intro x hx
  rw [Ideal.jacobson, Ideal.mem_sInf]
  rintro M ⟨-, hM⟩
  have hcomap : (M.comap (algebraMap R (C ⊗[R] D))).IsMaximal :=
    Ideal.isMaximal_comap_of_isIntegral_of_isMaximal (R := R) M
  have hle : (maximalIdeal R).map (algebraMap R (C ⊗[R] D)) ≤ M := by
    rw [Ideal.map_le_iff_le_comap, IsLocalRing.eq_maximalIdeal hcomap]
  exact hM.isPrime.mem_of_pow_mem N (hle (hK (Ideal.pow_mem_pow hx N)))

end E89C2

theorem solution
    {R : Type u} [CommRing R] [IsLocalRing R]
    {C : Type v} [CommRing C] [Algebra R C] [Module.Finite R C]
    {D : Type w} [CommRing D] [Algebra R D] [Module.Finite R D] [IsLocalRing D]
    (ε : D →ₐ[R] R) :
    RingHom.ker (Algebra.TensorProduct.lift (AlgHom.id R C) ((Algebra.ofId R C).comp ε)
        (fun _ _ => Commute.all _ _) : C ⊗[R] D →ₐ[R] C) ≤ Ideal.jacobson ⊥ :=
  E89C2.main ε

end S_Algebra_TensorProduct_ker_lift_le_jacobson_of_isLocalRing
end P2MW

-- merged from Theorems/Thm_Algebra_TensorProduct_ker_lift_le_jacobson_of_isLocalRing.lean
section
set_option autoImplicit false

open scoped TensorProduct

universe u v w

theorem Algebra.TensorProduct.ker_lift_le_jacobson_of_isLocalRing
    {R : Type u} [CommRing R] [IsLocalRing R]
    {C : Type v} [CommRing C] [Algebra R C] [Module.Finite R C]
    {D : Type w} [CommRing D] [Algebra R D] [Module.Finite R D] [IsLocalRing D]
    (ε : D →ₐ[R] R) :
    RingHom.ker (Algebra.TensorProduct.lift (AlgHom.id R C) ((Algebra.ofId R C).comp ε)
        (fun _ _ => Commute.all _ _) : C ⊗[R] D →ₐ[R] C) ≤ Ideal.jacobson ⊥ := by p2m_exact_reverting @_root_.P2MW.S_Algebra_TensorProduct_ker_lift_le_jacobson_of_isLocalRing.solution

end
