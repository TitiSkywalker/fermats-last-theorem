import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Lie.BaseChange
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.TensorProduct
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Linear.LinearFunctor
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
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

namespace P2MW.S_Algebra_TensorProduct_nonempty_ringEquiv_quotient_span_tmul_sub_tmul_of_adjoin_singleton_eq_top

set_option autoImplicit false

open TensorProduct

namespace TensorOverCyclo

variable (Z₀ : Type) [CommRing Z₀] (V : Type) [CommRing V] [Algebra Z₀ V]
  (A : Type) [CommRing A] [Algebra Z₀ A] [Algebra V A] [IsScalarTower Z₀ V A]
  (C : Type) [CommRing C] [Algebra Z₀ C] [Algebra V C] [IsScalarTower Z₀ V C]

noncomputable def J (μ : A) (w : C) : Ideal (A ⊗[Z₀] C) :=
  Ideal.span {(μ ⊗ₜ[Z₀] (1 : C)) - ((1 : A) ⊗ₜ[Z₀] w)}

end TensorOverCyclo

theorem solution
    (Z₀ : Type) [CommRing Z₀] (V : Type) [CommRing V] [Algebra Z₀ V] (ϖ : V) (hgen : Algebra.adjoin Z₀ {ϖ} = ⊤)
    (A : Type) [CommRing A] [Algebra Z₀ A] [Algebra V A] [IsScalarTower Z₀ V A]
    (C : Type) [CommRing C] [Algebra Z₀ C] [Algebra V C] [IsScalarTower Z₀ V C]
    (μ : A) (w : C) (hA : algebraMap V A ϖ = 1 - μ) (hC : algebraMap V C ϖ = 1 - w) :
    ∃ e : ((A ⊗[Z₀] C) ⧸ Ideal.span {(μ ⊗ₜ[Z₀] (1 : C)) - ((1 : A) ⊗ₜ[Z₀] w)}) ≃+* (C ⊗[V] A),
      ∀ (a : A) (c : C), e (Ideal.Quotient.mk _ (a ⊗ₜ[Z₀] c)) = c ⊗ₜ[V] a := by
  classical
  set J : Ideal (A ⊗[Z₀] C) := Ideal.span {(μ ⊗ₜ[Z₀] (1 : C)) - ((1 : A) ⊗ₜ[Z₀] w)} with hJ

  let iA : A →ₐ[Z₀] C ⊗[V] A := (Algebra.TensorProduct.includeRight : A →ₐ[V] C ⊗[V] A).restrictScalars Z₀
  let iC : C →ₐ[Z₀] C ⊗[V] A :=
    (Algebra.TensorProduct.includeLeft (S := V) : C →ₐ[V] C ⊗[V] A).restrictScalars Z₀
  let f : A ⊗[Z₀] C →ₐ[Z₀] C ⊗[V] A := Algebra.TensorProduct.lift iA iC (fun a c => Commute.all _ _)
  have hf : ∀ (a : A) (c : C), f (a ⊗ₜ[Z₀] c) = c ⊗ₜ[V] a := by
    intro a c
    simp only [f, Algebra.TensorProduct.lift_tmul, iA, iC, AlgHom.coe_restrictScalars',
      Algebra.TensorProduct.includeRight_apply, Algebra.TensorProduct.includeLeft_apply,
      Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one]
  have hfJ : ∀ j ∈ J, f j = 0 := by
    intro j hj
    rw [hJ, Ideal.mem_span_singleton] at hj
    obtain ⟨r, rfl⟩ := hj
    rw [map_mul, map_sub, hf, hf]
    have hμ : μ = 1 - ϖ • (1 : A) := by rw [← Algebra.algebraMap_eq_smul_one, hA]; ring
    have hw : w = 1 - ϖ • (1 : C) := by rw [← Algebra.algebraMap_eq_smul_one, hC]; ring
    have h1 : ((1 : C) ⊗ₜ[V] μ : C ⊗[V] A) = (1 : C) ⊗ₜ[V] (1 : A) - (ϖ • (1 : C)) ⊗ₜ[V] (1 : A) := by
      rw [hμ, TensorProduct.tmul_sub, TensorProduct.smul_tmul]
    have h2 : (w ⊗ₜ[V] (1 : A) : C ⊗[V] A) = (1 : C) ⊗ₜ[V] (1 : A) - (ϖ • (1 : C)) ⊗ₜ[V] (1 : A) := by
      rw [hw, TensorProduct.sub_tmul]
    rw [h1, h2, sub_self, zero_mul]
  let fbar : ((A ⊗[Z₀] C) ⧸ J) →ₐ[Z₀] C ⊗[V] A := Ideal.Quotient.liftₐ J f hfJ

  have hVagree : ∀ v : V, (Ideal.Quotient.mk J) ((algebraMap V A v) ⊗ₜ[Z₀] (1 : C)) =
      (Ideal.Quotient.mk J) ((1 : A) ⊗ₜ[Z₀] (algebraMap V C v)) := by
    let φ₁ : V →ₐ[Z₀] (A ⊗[Z₀] C) ⧸ J :=
      ((Ideal.Quotient.mkₐ Z₀ J).comp (Algebra.TensorProduct.includeLeft (S := Z₀) : A →ₐ[Z₀] A ⊗[Z₀] C)).comp
        ((Algebra.ofId V A).restrictScalars Z₀)
    let φ₂ : V →ₐ[Z₀] (A ⊗[Z₀] C) ⧸ J :=
      ((Ideal.Quotient.mkₐ Z₀ J).comp (Algebra.TensorProduct.includeRight : C →ₐ[Z₀] A ⊗[Z₀] C)).comp
        ((Algebra.ofId V C).restrictScalars Z₀)
    have hφ : φ₁ = φ₂ := by
      apply AlgHom.ext_of_adjoin_eq_top hgen
      intro v hv
      rcases hv with rfl
      simp only [φ₁, φ₂, AlgHom.coe_comp, Function.comp_apply, AlgHom.coe_restrictScalars', Algebra.ofId_apply,
        Algebra.TensorProduct.includeLeft_apply, Algebra.TensorProduct.includeRight_apply, Ideal.Quotient.mkₐ_eq_mk,
        hA, hC]
      rw [Ideal.Quotient.eq, hJ, Ideal.mem_span_singleton]
      refine ⟨-1, ?_⟩
      simp only [TensorProduct.sub_tmul, TensorProduct.tmul_sub, mul_neg, mul_one]
      abel
    intro v
    have := congrArg (fun φ : V →ₐ[Z₀] (A ⊗[Z₀] C) ⧸ J => φ v) hφ
    simpa [φ₁, φ₂] using this

  letI instVAC : Algebra V (A ⊗[Z₀] C) := inferInstance
  letI instVQ : Algebra V ((A ⊗[Z₀] C) ⧸ J) := inferInstance
  have halgAC : ∀ v : V, algebraMap V (A ⊗[Z₀] C) v = (algebraMap V A v) ⊗ₜ[Z₀] (1 : C) := fun v => rfl
  have halgQ : ∀ v : V, @algebraMap V ((A ⊗[Z₀] C) ⧸ J) _ _ instVQ v =
      Ideal.Quotient.mk J ((algebraMap V A v) ⊗ₜ[Z₀] (1 : C)) := by
    intro v
    rw [Algebra.algebraMap_eq_smul_one, ← map_one (Ideal.Quotient.mkₐ V J), ← map_smul (Ideal.Quotient.mkₐ V J),
      Ideal.Quotient.mkₐ_eq_mk, Algebra.TensorProduct.one_def, TensorProduct.smul_tmul', Algebra.algebraMap_eq_smul_one]

  let gA : A →ₐ[V] (A ⊗[Z₀] C) ⧸ J := (Ideal.Quotient.mkₐ V J).comp (Algebra.TensorProduct.includeLeft (S := V))
  let gC : C →ₐ[V] (A ⊗[Z₀] C) ⧸ J :=
    { toRingHom := (Ideal.Quotient.mk J).comp
        ((Algebra.TensorProduct.includeRight : C →ₐ[Z₀] A ⊗[Z₀] C) : C →+* A ⊗[Z₀] C),
      commutes' := fun v => by
        change Ideal.Quotient.mk J ((1 : A) ⊗ₜ[Z₀] (algebraMap V C v)) = _
        rw [halgQ, hVagree] }
  let g : C ⊗[V] A →ₐ[V] (A ⊗[Z₀] C) ⧸ J :=
    Algebra.TensorProduct.lift gC gA (fun x y => (mul_comm (gC x) (gA y) : gC x * gA y = gA y * gC x))
  have hg : ∀ (c : C) (a : A), g (c ⊗ₜ[V] a) = Ideal.Quotient.mk J (a ⊗ₜ[Z₀] c) := by
    intro c a
    simp only [g, Algebra.TensorProduct.lift_tmul]
    change (Ideal.Quotient.mk J ((1 : A) ⊗ₜ[Z₀] c)) * (Ideal.Quotient.mk J (a ⊗ₜ[Z₀] (1 : C))) = _
    rw [← map_mul, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one]

  have hfbar : ∀ (a : A) (c : C), fbar (Ideal.Quotient.mk J (a ⊗ₜ[Z₀] c)) = c ⊗ₜ[V] a := fun a c => hf a c
  let fbarV : ((A ⊗[Z₀] C) ⧸ J) →ₐ[V] C ⊗[V] A :=
    { toRingHom := (fbar : ((A ⊗[Z₀] C) ⧸ J) →+* C ⊗[V] A),
      commutes' := fun v => by
        change fbar (@algebraMap V ((A ⊗[Z₀] C) ⧸ J) _ _ instVQ v) = algebraMap V (C ⊗[V] A) v
        rw [halgQ, hfbar, Algebra.TensorProduct.algebraMap_apply, Algebra.algebraMap_eq_smul_one,
          Algebra.algebraMap_eq_smul_one, TensorProduct.smul_tmul] }
  have hfbarV : ∀ (a : A) (c : C), fbarV (Ideal.Quotient.mk J (a ⊗ₜ[Z₀] c)) = c ⊗ₜ[V] a := fun a c => hf a c
  have h₁ : fbarV.comp g = AlgHom.id V (C ⊗[V] A) := by
    apply Algebra.TensorProduct.ext'
    intro c a
    rw [AlgHom.comp_apply, hg, hfbarV, AlgHom.id_apply]
  have h₂ : g.comp fbarV = AlgHom.id V ((A ⊗[Z₀] C) ⧸ J) := by
    apply Ideal.Quotient.algHom_ext
    apply Algebra.TensorProduct.ext'
    intro a c
    simp only [AlgHom.comp_apply, Ideal.Quotient.mkₐ_eq_mk, AlgHom.id_apply]
    rw [hfbarV, hg]
  exact ⟨(AlgEquiv.ofAlgHom fbarV g h₁ h₂).toRingEquiv, fun a c => hfbarV a c⟩

end S_Algebra_TensorProduct_nonempty_ringEquiv_quotient_span_tmul_sub_tmul_of_adjoin_singleton_eq_top
end P2MW

-- merged from Theorems/Thm_Algebra_TensorProduct_nonempty_ringEquiv_quotient_span_tmul_sub_tmul_of_adjoin_singleton_eq_top.lean
section
set_option autoImplicit false

open TensorProduct

theorem Algebra.TensorProduct.nonempty_ringEquiv_quotient_span_tmul_sub_tmul_of_adjoin_singleton_eq_top
    (Z₀ : Type) [CommRing Z₀] (V : Type) [CommRing V] [Algebra Z₀ V] (ϖ : V) (hgen : Algebra.adjoin Z₀ {ϖ} = ⊤)
    (A : Type) [CommRing A] [Algebra Z₀ A] [Algebra V A] [IsScalarTower Z₀ V A]
    (C : Type) [CommRing C] [Algebra Z₀ C] [Algebra V C] [IsScalarTower Z₀ V C]
    (μ : A) (w : C) (hA : algebraMap V A ϖ = 1 - μ) (hC : algebraMap V C ϖ = 1 - w) :
    ∃ e : ((A ⊗[Z₀] C) ⧸ Ideal.span {(μ ⊗ₜ[Z₀] (1 : C)) - ((1 : A) ⊗ₜ[Z₀] w)}) ≃+* (C ⊗[V] A),
      ∀ (a : A) (c : C), e (Ideal.Quotient.mk _ (a ⊗ₜ[Z₀] c)) = c ⊗ₜ[V] a := by p2m_exact_reverting @_root_.P2MW.S_Algebra_TensorProduct_nonempty_ringEquiv_quotient_span_tmul_sub_tmul_of_adjoin_singleton_eq_top.solution

end
