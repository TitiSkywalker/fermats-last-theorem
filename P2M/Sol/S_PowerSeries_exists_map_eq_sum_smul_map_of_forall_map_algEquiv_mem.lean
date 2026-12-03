import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.PowerSeries.Basic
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Satisfiability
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.MoveAdd
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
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

namespace P2MW.S_PowerSeries_exists_map_eq_sum_smul_map_of_forall_map_algEquiv_mem

set_option autoImplicit false

noncomputable section

namespace A2GaloisDescentPS

local notation "Qb" => AlgebraicClosure ℚ

scoped instance isAlgebraicQbar : Algebra.IsAlgebraic ℚ (AlgebraicClosure ℚ) :=
  AlgebraicClosure.isAlgebraic ℚ

scoped instance isAlgClosureQbar : IsAlgClosure ℚ (AlgebraicClosure ℚ) := ⟨inferInstance, inferInstance⟩

scoped instance normalQbar : Normal ℚ (AlgebraicClosure ℚ) := IsAlgClosure.normal ℚ (AlgebraicClosure ℚ)

open PowerSeries

variable {E : Type*} [Field E] [CharZero E]

theorem comp_algebraMap_rat (ι : Qb →+* E) : ι.comp (algebraMap ℚ Qb) = algebraMap ℚ E :=
  Subsingleton.elim _ _

theorem apply_algebraMap_rat (ι : Qb →+* E) (q : ℚ) : ι (algebraMap ℚ Qb q) = algebraMap ℚ E q :=
  RingHom.congr_fun (comp_algebraMap_rat ι) q

section Dedekind

variable (N : Type*) [Field N] [Algebra ℚ N] [FiniteDimensional ℚ N] [IsGalois ℚ N]

theorem eq_sum_dualBasis_mul {r : Type*} [Fintype r] [DecidableEq r] (b : Module.Basis r ℚ N)
    (x : N) :
    x = ∑ τ : N ≃ₐ[ℚ] N,
      (∑ i, ((Algebra.traceForm ℚ N).dualBasis (traceForm_nondegenerate ℚ N) b i) * τ (b i)) * τ x := by
  set bd := (Algebra.traceForm ℚ N).dualBasis (traceForm_nondegenerate ℚ N) b with hbd
  have h1 := bd.sum_repr x
  have h2 : ∀ i, (bd.repr x i) • bd i = (∑ τ : N ≃ₐ[ℚ] N, τ x * τ (b i)) * bd i := by
    intro i
    rw [hbd, LinearMap.BilinForm.dualBasis_repr_apply, Algebra.traceForm_apply, Algebra.smul_def,
      trace_eq_sum_automorphisms, ← hbd]
    congr 1
    exact Finset.sum_congr rfl fun τ _ => map_mul τ x (b i)
  have h3 : x = ∑ i, (∑ τ : N ≃ₐ[ℚ] N, τ x * τ (b i)) * bd i := by
    conv_lhs => rw [← h1]
    exact Finset.sum_congr rfl fun i _ => h2 i
  have h4 : ∀ τ : N ≃ₐ[ℚ] N, (∑ i, bd i * τ (b i)) * τ x = ∑ i, τ x * τ (b i) * bd i := by
    intro τ
    rw [Finset.sum_mul]
    exact Finset.sum_congr rfl fun i _ => by ring
  calc x = ∑ i, (∑ τ : N ≃ₐ[ℚ] N, τ x * τ (b i)) * bd i := h3
    _ = ∑ i, ∑ τ : N ≃ₐ[ℚ] N, τ x * τ (b i) * bd i :=
        Finset.sum_congr rfl fun i _ => by rw [Finset.sum_mul]
    _ = ∑ τ : N ≃ₐ[ℚ] N, ∑ i, τ x * τ (b i) * bd i := Finset.sum_comm
    _ = ∑ τ : N ≃ₐ[ℚ] N, (∑ i, bd i * τ (b i)) * τ x :=
        Finset.sum_congr rfl fun τ _ => (h4 τ).symm

open Classical in

theorem sum_dualBasis_mul_apply {r : Type*} [Fintype r] [DecidableEq r] (b : Module.Basis r ℚ N)
    (τ : N ≃ₐ[ℚ] N) :
    ∑ i, ((Algebra.traceForm ℚ N).dualBasis (traceForm_nondegenerate ℚ N) b i) * τ (b i) =
      if τ = 1 then 1 else 0 := by
  set bd := (Algebra.traceForm ℚ N).dualBasis (traceForm_nondegenerate ℚ N) b with hbd

  have hind : LinearIndependent N (fun τ : N ≃ₐ[ℚ] N => ((τ : N →* N) : N → N)) := by
    have h := linearIndependent_monoidHom N N
    have hinj : Function.Injective (fun τ : N ≃ₐ[ℚ] N => (τ : N →* N)) := by
      intro τ₁ τ₂ h12
      apply AlgEquiv.ext
      intro x
      exact DFunLike.congr_fun h12 x
    exact h.comp _ hinj

  set g : (N ≃ₐ[ℚ] N) → N := fun τ => (∑ i, bd i * τ (b i)) - if τ = 1 then 1 else 0 with hg
  have hsum : ∑ τ ∈ (Finset.univ : Finset (N ≃ₐ[ℚ] N)), g τ • ((τ : N →* N) : N → N) = 0 := by
    funext x
    rw [Finset.sum_apply, Pi.zero_apply]
    have e0 : ∀ τ : N ≃ₐ[ℚ] N, (g τ • ((τ : N →* N) : N → N)) x =
        (∑ i, bd i * τ (b i)) * τ x - (if τ = 1 then 1 else 0) * τ x := fun τ => by
      rw [hg]; exact sub_mul _ _ _
    simp only [e0, Finset.sum_sub_distrib]
    rw [sub_eq_zero, ← eq_sum_dualBasis_mul N b x, Finset.sum_eq_single (1 : N ≃ₐ[ℚ] N)]
    · simp
    · intro τ _ hτ; rw [if_neg hτ, zero_mul]
    · intro h; exact absurd (Finset.mem_univ _) h
  have hzero := (linearIndependent_iff'.mp hind) Finset.univ g hsum τ (Finset.mem_univ τ)
  rw [hg] at hzero
  exact sub_eq_zero.mp hzero

end Dedekind

theorem descent (ι : Qb →+* E) (V : Submodule E (PowerSeries E))
    (K : IntermediateField ℚ Qb) [FiniteDimensional ℚ K]
    (A : PowerSeries Qb) (hA : ∀ n : ℕ, PowerSeries.coeff n A ∈ K)
    (hV : ∀ σ : Qb ≃ₐ[ℚ] Qb, A.map (ι.comp (σ : Qb →+* Qb)) ∈ V) :
    ∃ (n : ℕ) (c : Fin n → Qb) (r : Fin n → PowerSeries ℚ),
      (∀ i, (r i).map (algebraMap ℚ E) ∈ V) ∧
        A.map ι = ∑ i, ι (c i) • (r i).map (algebraMap ℚ E) := by
  classical

  set N : IntermediateField ℚ Qb := IntermediateField.normalClosure ℚ K Qb with hN
  haveI : FiniteDimensional ℚ N := normalClosure.is_finiteDimensional ℚ K Qb
  haveI : IsGalois ℚ N := IsGalois.normalClosure ℚ K Qb
  have hAN : ∀ n, PowerSeries.coeff n A ∈ N := fun n => IntermediateField.le_normalClosure K (hA n)

  set a : ℕ → N := fun n => ⟨PowerSeries.coeff n A, hAN n⟩ with ha
  have hcoeff : ∀ n, PowerSeries.coeff n A = ((a n : N) : Qb) := fun n => rfl

  set b : Module.Basis (Fin (Module.finrank ℚ N)) ℚ N := Module.finBasis ℚ N with hb
  set bd := (Algebra.traceForm ℚ N).dualBasis (traceForm_nondegenerate ℚ N) b with hbd

  set lift : (N ≃ₐ[ℚ] N) → (Qb ≃ₐ[ℚ] Qb) := fun τ => τ.liftNormal Qb with hlift
  have hlift_apply : ∀ (τ : N ≃ₐ[ℚ] N) (x : N), lift τ (x : Qb) = ((τ x : N) : Qb) := fun τ x =>
    AlgEquiv.liftNormal_commutes τ Qb x

  have hconj : ∀ (τ : N ≃ₐ[ℚ] N) (n : ℕ),
      PowerSeries.coeff n (A.map (ι.comp (lift τ : Qb →+* Qb))) = ι ((τ (a n) : N) : Qb) := by
    intro τ n
    rw [PowerSeries.coeff_map, RingHom.comp_apply, hcoeff n, RingHom.coe_coe, hlift_apply]

  set r : Fin (Module.finrank ℚ N) → PowerSeries ℚ := fun i =>
    PowerSeries.mk fun n => Algebra.trace ℚ N (b i * a n) with hr
  set R : Fin (Module.finrank ℚ N) → PowerSeries E := fun i =>
    ∑ τ : N ≃ₐ[ℚ] N, ι ((τ (b i) : N) : Qb) • A.map (ι.comp (lift τ : Qb →+* Qb)) with hR
  have hRV : ∀ i, R i ∈ V := fun i =>
    V.sum_mem fun τ _ => V.smul_mem _ (hV (lift τ))
  have hRcoeff : ∀ i n, PowerSeries.coeff n (R i) =
      ι ((∑ τ : N ≃ₐ[ℚ] N, τ (b i) * τ (a n) : N) : Qb) := by
    intro i n
    rw [hR]
    simp only [map_sum, PowerSeries.coeff_smul, smul_eq_mul, IntermediateField.coe_sum,
      IntermediateField.coe_mul]
    refine Finset.sum_congr rfl fun τ _ => ?_
    rw [hconj, ← map_mul]
  have hRr : ∀ i, (r i).map (algebraMap ℚ E) = R i := by
    intro i
    ext n
    rw [PowerSeries.coeff_map, hr, PowerSeries.coeff_mk, ← apply_algebraMap_rat ι,
      IsScalarTower.algebraMap_apply ℚ N Qb, IntermediateField.algebraMap_apply,
      trace_eq_sum_automorphisms, hRcoeff]
    congr 2
    exact Finset.sum_congr rfl fun τ _ => map_mul τ _ _
  refine ⟨Module.finrank ℚ N, fun i => ((bd i : N) : Qb), r, fun i => (hRr i).symm ▸ hRV i, ?_⟩

  ext n
  simp only [map_sum, PowerSeries.coeff_smul, smul_eq_mul, hRr, hRcoeff, PowerSeries.coeff_map,
    hcoeff]
  simp_rw [← map_mul, ← IntermediateField.coe_mul]
  rw [← map_sum, ← IntermediateField.coe_sum]
  congr 2

  symm
  calc ∑ i, bd i * ∑ τ : N ≃ₐ[ℚ] N, τ (b i * a n)
      = ∑ τ : N ≃ₐ[ℚ] N, (∑ i, bd i * τ (b i)) * τ (a n) := by
        simp_rw [map_mul, Finset.mul_sum, Finset.sum_mul]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun τ _ => Finset.sum_congr rfl fun i _ => by ring
    _ = ∑ τ : N ≃ₐ[ℚ] N, (if τ = 1 then 1 else 0) * τ (a n) := by
        refine Finset.sum_congr rfl fun τ _ => ?_
        rw [hbd, sum_dualBasis_mul_apply N b τ]
    _ = a n := by
        rw [Finset.sum_eq_single (1 : N ≃ₐ[ℚ] N)]
        · simp
        · intro τ _ hτ; rw [if_neg hτ, zero_mul]
        · intro h; exact absurd (Finset.mem_univ _) h

end A2GaloisDescentPS
p2m_reactivate "P2MW.S_PowerSeries_exists_map_eq_sum_smul_map_of_forall_map_algEquiv_mem.A2GaloisDescentPS"

theorem solution
    {E : Type*} [Field E] [CharZero E] (ι : AlgebraicClosure ℚ →+* E)
    (V : Submodule E (PowerSeries E))
    (K : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ K]
    (A : PowerSeries (AlgebraicClosure ℚ)) (hA : ∀ n : ℕ, PowerSeries.coeff n A ∈ K)
    (hV : ∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ,
      A.map (ι.comp (σ : AlgebraicClosure ℚ →+* AlgebraicClosure ℚ)) ∈ V) :
    ∃ (n : ℕ) (c : Fin n → AlgebraicClosure ℚ) (r : Fin n → PowerSeries ℚ),
      (∀ i, (r i).map (algebraMap ℚ E) ∈ V) ∧
        A.map ι = ∑ i, ι (c i) • (r i).map (algebraMap ℚ E) :=
  A2GaloisDescentPS.descent ι V K A hA hV

end
p2m_reactivate "P2MW.S_PowerSeries_exists_map_eq_sum_smul_map_of_forall_map_algEquiv_mem.A2GaloisDescentPS"

end S_PowerSeries_exists_map_eq_sum_smul_map_of_forall_map_algEquiv_mem
end P2MW

-- merged from Theorems/Thm_PowerSeries_exists_map_eq_sum_smul_map_of_forall_map_algEquiv_mem.lean
section
theorem PowerSeries.exists_map_eq_sum_smul_map_of_forall_map_algEquiv_mem
    {E : Type*} [Field E] [CharZero E] (ι : AlgebraicClosure ℚ →+* E)
    (V : Submodule E (PowerSeries E))
    (K : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ K]
    (A : PowerSeries (AlgebraicClosure ℚ)) (hA : ∀ n : ℕ, PowerSeries.coeff n A ∈ K)
    (hV : ∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ,
      A.map (ι.comp (σ : AlgebraicClosure ℚ →+* AlgebraicClosure ℚ)) ∈ V) :
    ∃ (n : ℕ) (c : Fin n → AlgebraicClosure ℚ) (r : Fin n → PowerSeries ℚ),
      (∀ i, (r i).map (algebraMap ℚ E) ∈ V) ∧
        A.map ι = ∑ i, ι (c i) • (r i).map (algebraMap ℚ E) := by p2m_exact_reverting @_root_.P2MW.S_PowerSeries_exists_map_eq_sum_smul_map_of_forall_map_algEquiv_mem.solution

end
