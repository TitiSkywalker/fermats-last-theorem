import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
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
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.FieldTheory.SeparablyGenerated
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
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
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HopfAlgebra.Basic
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

namespace P2MW.S_Algebra_isReduced_tensorProduct_of_perfectField

open scoped TensorProduct

namespace GredPerfect

section PurelyTranscendental

variable {k : Type*} [Field k] {P E L : Type*} [CommRing P] [Algebra k P] [Field E] [Algebra k E]
  [Algebra P E] [IsScalarTower k P E] [IsFractionRing P E] [Field L] [Algebra k L]

theorem isDomain_tensorProduct_of_isFractionRing [IsDomain (P ⊗[k] L)] :
    IsDomain (E ⊗[k] L) := by

  let f : P ⊗[k] L →ₐ[k] E ⊗[k] L :=
    Algebra.TensorProduct.map (IsScalarTower.toAlgHom k P E) (AlgHom.id k L)
  letI : Algebra (P ⊗[k] L) (E ⊗[k] L) := f.toRingHom.toAlgebra
  have hf : ∀ x : P ⊗[k] L, algebraMap (P ⊗[k] L) (E ⊗[k] L) x = f x := fun _ => rfl
  haveI : IsScalarTower P (P ⊗[k] L) (E ⊗[k] L) := by
    refine IsScalarTower.of_algebraMap_eq (R := P) (S := P ⊗[k] L) (A := E ⊗[k] L) fun x => ?_
    rw [hf, Algebra.TensorProduct.algebraMap_apply, Algebra.TensorProduct.algebraMap_apply]
    simp [f]
  have H : (algebraMap (P ⊗[k] L) (E ⊗[k] L)).comp
      Algebra.TensorProduct.includeRight.toRingHom =
      Algebra.TensorProduct.includeRight.toRingHom := by
    ext x
    simp [hf, f]
  haveI : IsLocalization (Algebra.algebraMapSubmonoid (P ⊗[k] L) (nonZeroDivisors P))
      (E ⊗[k] L) :=
    IsLocalization.tensorProduct_tensorProduct k L (nonZeroDivisors P) E H
  have hinj : Function.Injective
      (Algebra.TensorProduct.includeLeft : P →ₐ[k] P ⊗[k] L) :=
    Algebra.TensorProduct.includeLeft_injective (S := k) (algebraMap k L).injective
  haveI : IsDomain P := hinj.isDomain _
  refine IsLocalization.isDomain_of_le_nonZeroDivisors (E ⊗[k] L)
    (M := Algebra.algebraMapSubmonoid (P ⊗[k] L) (nonZeroDivisors P)) ?_
  rintro _ ⟨x, hx, rfl⟩
  refine mem_nonZeroDivisors_of_ne_zero ?_
  have hx0 : x ≠ 0 := nonZeroDivisors.ne_zero hx
  intro h
  apply hx0
  apply hinj
  rw [map_zero]
  simpa [Algebra.TensorProduct.algebraMap_apply] using h

end PurelyTranscendental

theorem isDomain_adjoin_tensorProduct {k K L : Type*} [Field k] [Field K] [Algebra k K]
    [Field L] [Algebra k L] {ι : Type*} {v : ι → K} (hv : AlgebraicIndependent k v) :
    IsDomain ((IntermediateField.adjoin k (Set.range v)) ⊗[k] L) := by
  classical
  open scoped IntermediateField.algebraAdjoinAdjoin in
  haveI : IsDomain ((Algebra.adjoin k (Set.range v)) ⊗[k] L) := by
    let e : (Algebra.adjoin k (Set.range v)) ⊗[k] L ≃ₐ[k] MvPolynomial ι L :=
      (Algebra.TensorProduct.congr hv.aevalEquiv.symm AlgEquiv.refl).trans
        ((Algebra.TensorProduct.comm k _ _).trans
          ((MvPolynomial.scalarRTensorAlgEquiv (R := k) (σ := ι) (N := L)).restrictScalars k))
    exact e.toMulEquiv.isDomain (MvPolynomial ι L)
  open scoped IntermediateField.algebraAdjoinAdjoin in
  exact isDomain_tensorProduct_of_isFractionRing (k := k) (P := Algebra.adjoin k (Set.range v))

theorem isReduced_tensorProduct_of_formallyUnramified_of_isDomain
    (E K D : Type*) [Field E] [Field K] [Algebra E K] [Algebra.FormallyUnramified E K]
    [Algebra.EssFiniteType E K] [CommRing D] [Algebra E D] [IsDomain D] :
    IsReduced (K ⊗[E] D) := by
  let F := FractionRing D
  haveI : IsReduced (F ⊗[E] K) := Algebra.FormallyUnramified.isReduced_of_field F (F ⊗[E] K)
  haveI : IsReduced (K ⊗[E] F) :=
    isReduced_of_injective (Algebra.TensorProduct.comm E K F)
      (Algebra.TensorProduct.comm E K F).injective
  have hinj : Function.Injective
      (Algebra.TensorProduct.map (AlgHom.id E K) (IsScalarTower.toAlgHom E D F)) :=
    Module.Flat.lTensor_preserves_injective_linearMap (M := K)
      (IsScalarTower.toAlgHom E D F).toLinearMap (IsFractionRing.injective D F)
  exact isReduced_of_injective _ hinj

theorem isReduced_tensorProduct_of_isSeparable_of_isDomain
    (k E K L : Type*) [Field k] [Field E] [Field K] [Field L] [Algebra k E] [Algebra k K]
    [Algebra E K] [IsScalarTower k E K] [Algebra k L] [Algebra.IsSeparable E K]
    [Algebra.EssFiniteType E K] [IsDomain (E ⊗[k] L)] :
    IsReduced (L ⊗[k] K) := by
  haveI : Algebra.FormallyUnramified E K := .of_isSeparable E K
  haveI : IsReduced (K ⊗[E] (E ⊗[k] L)) :=
    isReduced_tensorProduct_of_formallyUnramified_of_isDomain E K (E ⊗[k] L)
  let e₁ : K ⊗[E] (E ⊗[k] L) ≃ₐ[E] K ⊗[k] L :=
    Algebra.TensorProduct.cancelBaseChange k E E K L
  let e₂ : K ⊗[k] L ≃ₐ[k] L ⊗[k] K := Algebra.TensorProduct.comm k K L
  haveI : IsReduced (K ⊗[k] L) := isReduced_of_injective e₁.symm e₁.symm.injective
  exact isReduced_of_injective e₂.symm e₂.symm.injective

theorem isReduced_tensorProduct_field_of_essFiniteType
    (k K L : Type*) [Field k] [PerfectField k] [Field K] [Algebra k K]
    [Algebra.EssFiniteType k K] [Field L] [Algebra k L] :
    IsReduced (L ⊗[k] K) := by
  classical
  obtain ⟨s, hs, hsep⟩ := exists_isTranscendenceBasis_and_isSeparable_of_perfectField k K
  have hrange : Set.range ((↑) : s → K) = (s : Set K) := by simp
  haveI : IsDomain ((IntermediateField.adjoin k (s : Set K)) ⊗[k] L) := by
    have := isDomain_adjoin_tensorProduct (L := L) hs.1
    rwa [hrange] at this
  haveI : Algebra.EssFiniteType (IntermediateField.adjoin k (s : Set K)) K := .of_comp k _ K
  exact isReduced_tensorProduct_of_isSeparable_of_isDomain k
    (IntermediateField.adjoin k (s : Set K)) K L

theorem isReduced_tensorProduct_of_finiteType
    (k B L : Type*) [Field k] [PerfectField k] [CommRing B] [Algebra k B] [IsReduced B]
    [Algebra.FiniteType k B] [Field L] [Algebra k L] :
    IsReduced (L ⊗[k] B) := by
  classical
  haveI : IsNoetherianRing B := Algebra.FiniteType.isNoetherianRing k B
  have hfin : (minimalPrimes B).Finite := minimalPrimes.finite_of_isNoetherianRing B
  haveI : Fintype (minimalPrimes B) := hfin.fintype
  haveI hprime : ∀ p : minimalPrimes B, (p.1).IsPrime := fun p => p.2.1.1
  let K : minimalPrimes B → Type _ := fun p => FractionRing (B ⧸ p.1)

  let φ : B →ₐ[k] (∀ p, K p) :=
    Pi.algHom k K fun p =>
      (IsScalarTower.toAlgHom k (B ⧸ p.1) (K p)).comp (Ideal.Quotient.mkₐ k p.1)
  have hφ : Function.Injective φ := by
    rw [injective_iff_map_eq_zero]
    intro b hb
    have hb' : ∀ p : minimalPrimes B, b ∈ p.1 := by
      intro p
      have h2 : algebraMap (B ⧸ p.1) (K p) (Ideal.Quotient.mk p.1 b) = 0 := congr_fun hb p
      rw [← Ideal.Quotient.eq_zero_iff_mem]
      exact (IsFractionRing.injective (B ⧸ p.1) (K p)) (by rw [h2, map_zero])
    have hmem : b ∈ sInf (minimalPrimes B) := by
      rw [Submodule.mem_sInf]
      exact fun p hp => hb' ⟨p, hp⟩
    have hsInf : sInf (minimalPrimes B) = (⊥ : Ideal B) := by
      change sInf ((⊥ : Ideal B).minimalPrimes) = ⊥
      rw [Ideal.sInf_minimalPrimes]
      exact nilradical_eq_zero B
    rw [hsInf] at hmem
    exact (Submodule.mem_bot B).mp hmem
  have hinj : Function.Injective (Algebra.TensorProduct.map (AlgHom.id L L) φ) :=
    Module.Flat.lTensor_preserves_injective_linearMap (M := L) φ.toLinearMap hφ
  haveI : ∀ p, IsReduced (L ⊗[k] K p) := fun p =>
    isReduced_tensorProduct_field_of_essFiniteType k (K p) L
  haveI : IsReduced (L ⊗[k] (∀ p, K p)) :=
    isReduced_of_injective (Algebra.TensorProduct.piRight k k L K)
      (Algebra.TensorProduct.piRight k k L K).injective
  exact isReduced_of_injective _ hinj

end GredPerfect

open scoped TensorProduct

universe u v w

theorem solution
    (k : Type u) [Field k] [PerfectField k] (A : Type v) [CommRing A] [Algebra k A] [IsReduced A]
    (L : Type w) [Field L] [Algebra k L] :
    IsReduced (L ⊗[k] A) := by
  refine IsReduced.tensorProduct_of_flat_of_forall_fg fun B hB => ?_
  haveI : IsReduced B := isReduced_of_injective B.val Subtype.val_injective
  haveI : Algebra.FiniteType k B := ⟨(Subalgebra.fg_top B).mpr hB⟩
  exact GredPerfect.isReduced_tensorProduct_of_finiteType k B L

end S_Algebra_isReduced_tensorProduct_of_perfectField
end P2MW

-- merged from Theorems/Thm_Algebra_isReduced_tensorProduct_of_perfectField.lean
section
open scoped TensorProduct

universe u v w

theorem Algebra.isReduced_tensorProduct_of_perfectField
    (k : Type u) [Field k] [PerfectField k] (A : Type v) [CommRing A] [Algebra k A] [IsReduced A]
    (L : Type w) [Field L] [Algebra k L] :
    IsReduced (L ⊗[k] A) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_isReduced_tensorProduct_of_perfectField.solution

end
