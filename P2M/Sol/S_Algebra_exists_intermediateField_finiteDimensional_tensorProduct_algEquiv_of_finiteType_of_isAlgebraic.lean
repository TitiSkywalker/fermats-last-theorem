import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Algebra.Basic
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
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.HopfAlgebra.Quotient
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Morphisms.FinitePresentation
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.WeakDual
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.ModelTheory.Satisfiability
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.RingTheory.Bialgebra.Quotient
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_exists_intermediateField_finiteDimensional_tensorProduct_algEquiv_of_finiteType_of_isAlgebraic

set_option autoImplicit false

open scoped TensorProduct

universe u v w

namespace AlgSpreadDirect

open MvPolynomial

theorem exists_map_eq_of_coeffs_subset {k : Type u} {K : Type v} [Field k] [Field K] [Algebra k K]
    {n : ℕ} (L : IntermediateField k K) (p : MvPolynomial (Fin n) K)
    (hp : (↑p.coeffs : Set K) ⊆ (L : Set K)) :
    ∃ q : MvPolynomial (Fin n) L, MvPolynomial.map (algebraMap L K) q = p := by
  have : p ∈ Set.range (MvPolynomial.map (algebraMap L K)) := by
    rw [MvPolynomial.mem_range_map_iff_coeffs_subset]
    intro c hc
    exact ⟨⟨c, hp hc⟩, rfl⟩
  exact this

theorem exists_model_of_lifts
    (L₀ K : Type v) [CommRing L₀] [CommRing K] [Algebra L₀ K]
    (A : Type w) [CommRing A] [Algebra K A] [Algebra L₀ A] [IsScalarTower L₀ K A]
    {n : ℕ} (f : MvPolynomial (Fin n) K →ₐ[K] A) (hf : Function.Surjective f)
    (s : Finset (MvPolynomial (Fin n) K)) (hs : Ideal.span (↑s : Set (MvPolynomial (Fin n) K)) = RingHom.ker f)
    (q : ∀ p ∈ s, MvPolynomial (Fin n) L₀) (hq : ∀ p (hp : p ∈ s), MvPolynomial.map (algebraMap L₀ K) (q p hp) = p) :
    ∃ (A₀ : Type v) (_ : CommRing A₀) (_ : Algebra L₀ A₀) (_ : Algebra.FiniteType L₀ A₀),
      Nonempty ((K ⊗[L₀] A₀) ≃ₐ[K] A) := by
  classical
  let I : Ideal (MvPolynomial (Fin n) L₀) := Ideal.span (Set.range fun p : s => q p.1 p.2)
  let A₀ : Type v := MvPolynomial (Fin n) L₀ ⧸ I

  let φ₀ : MvPolynomial (Fin n) L₀ →ₐ[L₀] A := MvPolynomial.aeval fun i => f (X i)
  have hfae : ∀ p : MvPolynomial (Fin n) K, f p = MvPolynomial.aeval (fun i => f (X i)) p := fun p => by
    conv_lhs => rw [show f = MvPolynomial.aeval (fun i => f (X i)) from MvPolynomial.algHom_ext (fun i => by simp)]
  have hφ₀ : ∀ p : MvPolynomial (Fin n) L₀, φ₀ p = f (MvPolynomial.map (algebraMap L₀ K) p) := fun p => by
    rw [hfae, MvPolynomial.aeval_map_algebraMap]
  have hφ₀I : ∀ a ∈ I, φ₀ a = 0 := by
    have hle : I ≤ RingHom.ker (φ₀ : MvPolynomial (Fin n) L₀ →+* A) := by
      refine Ideal.span_le.mpr ?_
      rintro _ ⟨⟨p, hp⟩, rfl⟩
      rw [SetLike.mem_coe, RingHom.mem_ker]
      show φ₀ (q p hp) = 0
      rw [hφ₀, hq p hp]
      have hpJ : p ∈ RingHom.ker f := hs ▸ Ideal.subset_span hp
      exact RingHom.mem_ker.mp hpJ
    intro a ha
    exact hle ha
  let g : A₀ →ₐ[L₀] A := Ideal.Quotient.liftₐ I φ₀ hφ₀I
  let Φ : K ⊗[L₀] A₀ →ₐ[K] A := AlgHom.liftEquiv L₀ K A₀ A g

  let ψ₀ : MvPolynomial (Fin n) K →ₐ[K] K ⊗[L₀] A₀ :=
    MvPolynomial.aeval fun i => (1 : K) ⊗ₜ[L₀] (Ideal.Quotient.mk I (X i) : A₀)
  have hψ₀map : ∀ p : MvPolynomial (Fin n) L₀,
      ψ₀ (MvPolynomial.map (algebraMap L₀ K) p) = (1 : K) ⊗ₜ[L₀] (Ideal.Quotient.mk I p : A₀) := fun p => by
    change (MvPolynomial.aeval fun i => (1 : K) ⊗ₜ[L₀] (Ideal.Quotient.mk I (X i) : A₀))
      (MvPolynomial.map (algebraMap L₀ K) p) = _
    rw [MvPolynomial.aeval_map_algebraMap]
    have : (MvPolynomial.aeval (R := L₀) (S₁ := K ⊗[L₀] A₀) fun i => (1 : K) ⊗ₜ[L₀] (Ideal.Quotient.mk I (X i) : A₀)) =
        ((Algebra.TensorProduct.includeRight (R := L₀) (A := K) (B := A₀)).comp (Ideal.Quotient.mkₐ L₀ I)) :=
      MvPolynomial.algHom_ext fun i => by
        rw [AlgHom.comp_apply, MvPolynomial.aeval_X]
        rfl
    rw [this]
    rfl
  have hψ₀J : ∀ a ∈ RingHom.ker f, ψ₀ a = 0 := by
    have hle : RingHom.ker f ≤ RingHom.ker (ψ₀ : MvPolynomial (Fin n) K →ₐ[K] K ⊗[L₀] A₀).toRingHom := by
      rw [← hs]
      refine Ideal.span_le.mpr fun p hp => ?_
      rw [SetLike.mem_coe, RingHom.mem_ker]
      show ψ₀ p = 0
      rw [← hq p hp, hψ₀map]
      have : (Ideal.Quotient.mk I (q p hp) : A₀) = 0 :=
        Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.subset_span ⟨⟨p, hp⟩, rfl⟩)
      rw [this, TensorProduct.tmul_zero]
    intro a ha
    exact hle ha
  let e : (MvPolynomial (Fin n) K ⧸ RingHom.ker f) ≃ₐ[K] A := Ideal.quotientKerAlgEquivOfSurjective hf
  let Ψ : A →ₐ[K] K ⊗[L₀] A₀ := (Ideal.Quotient.liftₐ (RingHom.ker f) ψ₀ hψ₀J).comp (e.symm : A →ₐ[K] _)

  have hΦ : ∀ p : MvPolynomial (Fin n) L₀,
      Φ ((1 : K) ⊗ₜ[L₀] (Ideal.Quotient.mk I p : A₀)) = f (MvPolynomial.map (algebraMap L₀ K) p) := by
    intro p
    change (AlgHom.liftEquiv L₀ K A₀ A g) ((1 : K) ⊗ₜ[L₀] (Ideal.Quotient.mk I p : A₀)) = _
    rw [AlgHom.liftEquiv_tmul, one_smul]
    change Ideal.Quotient.liftₐ I φ₀ hφ₀I (Ideal.Quotient.mk I p) = _
    rw [Ideal.Quotient.liftₐ_apply, Ideal.Quotient.lift_mk]
    exact hφ₀ p
  have hΨ : ∀ p : MvPolynomial (Fin n) K, Ψ (f p) = ψ₀ p := by
    intro p
    change Ideal.Quotient.liftₐ (RingHom.ker f) ψ₀ hψ₀J (e.symm (f p)) = ψ₀ p
    rw [Ideal.quotientKerAlgEquivOfSurjective_symm_apply hf p]
    rw [Ideal.Quotient.liftₐ_apply, Ideal.Quotient.lift_mk]
    rfl

  have h₁ : Φ.comp Ψ = AlgHom.id K A := by
    apply AlgHom.ext
    intro a
    obtain ⟨p, rfl⟩ := hf a
    rw [AlgHom.comp_apply, hΨ, AlgHom.id_apply]
    have : (Φ.comp ψ₀) = f := MvPolynomial.algHom_ext fun i => by
      rw [AlgHom.comp_apply]
      change Φ (MvPolynomial.aeval (fun i => (1 : K) ⊗ₜ[L₀] (Ideal.Quotient.mk I (X i) : A₀)) (X i)) = f (X i)
      rw [MvPolynomial.aeval_X, hΦ, MvPolynomial.map_X]
    exact AlgHom.congr_fun this p
  have h₂ : Ψ.comp Φ = AlgHom.id K (K ⊗[L₀] A₀) := by
    apply Algebra.TensorProduct.ext
    · exact Subsingleton.elim _ _
    · apply Ideal.Quotient.algHom_ext
      apply MvPolynomial.algHom_ext
      intro i
      change Ψ (Φ ((1 : K) ⊗ₜ[L₀] (Ideal.Quotient.mk I (X i) : A₀))) = (1 : K) ⊗ₜ[L₀] (Ideal.Quotient.mk I (X i) : A₀)
      rw [hΦ, hΨ, hψ₀map]
  haveI : Algebra.FiniteType L₀ A₀ := inferInstance
  exact ⟨A₀, inferInstance, inferInstance, inferInstance, ⟨AlgEquiv.ofAlgHom Φ Ψ h₁ h₂⟩⟩

end AlgSpreadDirect

open AlgSpreadDirect MvPolynomial in
theorem solution
    (k : Type u) (K : Type v) [Field k] [Field K] [Algebra k K] [Algebra.IsAlgebraic k K]
    (A : Type w) [CommRing A] [Algebra K A] [Algebra.FiniteType K A] :
    ∃ (L : IntermediateField k K) (_ : FiniteDimensional k L)
      (A₀ : Type v) (_ : CommRing A₀) (_ : Algebra L A₀) (_ : Algebra.FiniteType L A₀),
      Nonempty ((K ⊗[L] A₀) ≃ₐ[K] A) := by
  classical

  obtain ⟨n, f, hf⟩ := (Algebra.FiniteType.iff_quotient_mvPolynomial'' (R := K) (S := A)).mp inferInstance
  obtain ⟨s, hs⟩ : (RingHom.ker f).FG := IsNoetherian.noetherian _

  let C : Finset K := s.biUnion fun p => p.coeffs
  let L : IntermediateField k K := IntermediateField.adjoin k (↑C : Set K)
  have hLfd : FiniteDimensional k L := by
    haveI : Finite (↑(↑C : Set K)) := Finite.of_fintype _
    exact IntermediateField.finiteDimensional_adjoin fun x _ =>
      (Algebra.IsAlgebraic.isAlgebraic (R := k) x).isIntegral

  have hlift : ∀ p ∈ s, ∃ q : MvPolynomial (Fin n) L, MvPolynomial.map (algebraMap L K) q = p := by
    intro p hp
    refine exists_map_eq_of_coeffs_subset L p fun c hc => ?_
    exact IntermediateField.subset_adjoin k _ (Finset.mem_biUnion.mpr ⟨p, hp, hc⟩)
  choose q hq using hlift

  exact ⟨L, hLfd, exists_model_of_lifts L K A f hf s hs q hq⟩

end S_Algebra_exists_intermediateField_finiteDimensional_tensorProduct_algEquiv_of_finiteType_of_isAlgebraic
end P2MW

-- merged from Theorems/Thm_Algebra_exists_intermediateField_finiteDimensional_tensorProduct_algEquiv_of_finiteType_of_isAlgebraic.lean
section
set_option autoImplicit false

open scoped TensorProduct

universe u v w

theorem Algebra.exists_intermediateField_finiteDimensional_tensorProduct_algEquiv_of_finiteType_of_isAlgebraic
    (k : Type u) (K : Type v) [Field k] [Field K] [Algebra k K] [Algebra.IsAlgebraic k K]
    (A : Type w) [CommRing A] [Algebra K A] [Algebra.FiniteType K A] :
    ∃ (L : IntermediateField k K) (_ : FiniteDimensional k L)
      (A₀ : Type v) (_ : CommRing A₀) (_ : Algebra L A₀) (_ : Algebra.FiniteType L A₀),
      Nonempty ((K ⊗[L] A₀) ≃ₐ[K] A) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_exists_intermediateField_finiteDimensional_tensorProduct_algEquiv_of_finiteType_of_isAlgebraic.solution

end
