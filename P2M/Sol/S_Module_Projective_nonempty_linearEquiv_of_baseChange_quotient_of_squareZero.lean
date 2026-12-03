import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.SumsOfSquares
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
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_Projective_nonempty_linearEquiv_of_baseChange_quotient_of_squareZero

universe u

set_option autoImplicit false
set_option maxHeartbeats 6400000

open TensorProduct

theorem solution
    {R : Type u} [CommRing R] (I : Ideal R) (hI : I ^ 2 = ⊥)
    (P₁ P₂ : Type u) [AddCommGroup P₁] [AddCommGroup P₂] [Module R P₁] [Module R P₂]
    [Module.Projective R P₁] [Module.Finite R P₁]
    [Module.Projective R P₂] [Module.Finite R P₂]
    (e : ((R ⧸ I) ⊗[R] P₁) ≃ₗ[R ⧸ I] ((R ⧸ I) ⊗[R] P₂)) :
    Nonempty (P₁ ≃ₗ[R] P₂) := by
  classical
  have hIjac : I ≤ (⊥ : Ideal R).jacobson := by
    rw [Ideal.jacobson_bot]
    refine le_trans (fun a ha => ?_) (nilradical_le_jacobson R)
    exact ⟨2, by have := Ideal.pow_mem_pow ha 2; rw [hI] at this; simpa using this⟩

  have hB : ∀ {P : Type u} [AddCommGroup P] [Module R P] (p : P),
      (1 : R⧸I) ⊗ₜ[R] p = 0 → p ∈ I • (⊤ : Submodule R P) := by
    intro P _ _ p hp
    rw [← Submodule.Quotient.mk_eq_zero]
    have h1 : (quotTensorEquivQuotSMul P I) ((1 : R⧸I) ⊗ₜ[R] p) = Submodule.Quotient.mk p := by
      have := quotTensorEquivQuotSMul_mk_tmul I (1 : R) p
      simpa using this
    rw [← h1, hp, map_zero]
  let q₁ : P₁ →ₗ[R] (R ⧸ I) ⊗[R] P₁ := (TensorProduct.mk R (R ⧸ I) P₁) 1
  let q₂ : P₂ →ₗ[R] (R ⧸ I) ⊗[R] P₂ := (TensorProduct.mk R (R ⧸ I) P₂) 1
  have hqsurj : ∀ {P : Type u} [AddCommGroup P] [Module R P],
      Function.Surjective ((TensorProduct.mk R (R ⧸ I) P) 1) := by
    intro P _ _ z
    induction z using TensorProduct.induction_on with
    | zero => exact ⟨0, by simp⟩
    | tmul r p =>
      obtain ⟨r', rfl⟩ := Ideal.Quotient.mk_surjective r
      refine ⟨r' • p, ?_⟩
      simp only [TensorProduct.mk_apply]
      rw [← Ideal.Quotient.algebraMap_eq, Algebra.algebraMap_eq_smul_one,
        TensorProduct.smul_tmul]
    | add x y hx hy =>
      obtain ⟨px, hpx⟩ := hx; obtain ⟨py, hpy⟩ := hy
      exact ⟨px + py, by simp only [map_add, hpx, hpy]⟩
  obtain ⟨f, hf⟩ :=
    Module.projective_lifting_property q₂ ((e.toLinearMap.restrictScalars R).comp q₁) hqsurj
  obtain ⟨f', hf'⟩ :=
    Module.projective_lifting_property q₁ ((e.symm.toLinearMap.restrictScalars R).comp q₂) hqsurj
  have hff' : ∀ p, q₁ (f' (f p)) = q₁ p := fun p => by
    have h1 : q₂ (f p) = e (q₁ p) := by
      have := congrFun (congrArg DFunLike.coe hf) p; simpa [q₁, q₂] using this
    have h2 : q₁ (f' (f p)) = e.symm (q₂ (f p)) := by
      have := congrFun (congrArg DFunLike.coe hf') (f p); simpa [q₁, q₂] using this
    rw [h2, h1, LinearEquiv.symm_apply_apply]
  have hf'f : ∀ p, q₂ (f (f' p)) = q₂ p := fun p => by
    have h1 : q₁ (f' p) = e.symm (q₂ p) := by
      have := congrFun (congrArg DFunLike.coe hf') p; simpa [q₁, q₂] using this
    have h2 : q₂ (f (f' p)) = e (q₁ (f' p)) := by
      have := congrFun (congrArg DFunLike.coe hf) (f' p); simpa [q₁, q₂] using this
    rw [h2, h1, LinearEquiv.apply_symm_apply]
  have hA : ∀ {P : Type u} [AddCommGroup P] [Module R P] [Module.Finite R P]
      (N : Submodule R P), N ⊔ I • ⊤ = ⊤ → N = ⊤ := by
    intro P _ _ _ N h
    refine le_antisymm le_top ?_
    exact Submodule.le_of_le_smul_of_le_jacobson_bot Module.Finite.fg_top hIjac
      (le_of_eq h.symm)
  have hff'_surj : Function.Surjective (f'.comp f) := by
    rw [← LinearMap.range_eq_top]
    refine hA _ ?_
    rw [eq_top_iff]; intro p _
    have hmem : p - f' (f p) ∈ I • (⊤ : Submodule R P₁) := by
      refine hB _ ?_
      have : q₁ (p - f' (f p)) = 0 := by rw [map_sub, hff' p, sub_self]
      simpa only [q₁, TensorProduct.mk_apply] using this
    exact Submodule.mem_sup.mpr ⟨f' (f p), LinearMap.mem_range.mpr ⟨p, rfl⟩,
      p - f' (f p), hmem, by abel⟩
  have hf'f_surj : Function.Surjective (f.comp f') := by
    rw [← LinearMap.range_eq_top]
    refine hA _ ?_
    rw [eq_top_iff]; intro p _
    have hmem : p - f (f' p) ∈ I • (⊤ : Submodule R P₂) := by
      refine hB _ ?_
      have : q₂ (p - f (f' p)) = 0 := by rw [map_sub, hf'f p, sub_self]
      simpa only [q₂, TensorProduct.mk_apply] using this
    exact Submodule.mem_sup.mpr ⟨f (f' p), LinearMap.mem_range.mpr ⟨p, rfl⟩,
      p - f (f' p), hmem, by abel⟩
  have hf_bij : Function.Bijective f :=
    ⟨fun a b hab =>
      (OrzechProperty.injective_of_surjective_endomorphism (f'.comp f) hff'_surj)
        (by simp only [LinearMap.comp_apply, hab]),
     fun p => let ⟨q, hq⟩ := hf'f_surj p; ⟨f' q, by simpa [LinearMap.comp_apply] using hq⟩⟩
  exact ⟨LinearEquiv.ofBijective f hf_bij⟩

end S_Module_Projective_nonempty_linearEquiv_of_baseChange_quotient_of_squareZero
end P2MW

-- merged from Theorems/Thm_Module_Projective_nonempty_linearEquiv_of_baseChange_quotient_of_squareZero.lean
section
universe u

set_option autoImplicit false

open TensorProduct

theorem Module.Projective.nonempty_linearEquiv_of_baseChange_quotient_of_squareZero
    {R : Type u} [CommRing R] (I : Ideal R) (hI : I ^ 2 = ⊥)
    (P₁ P₂ : Type u) [AddCommGroup P₁] [AddCommGroup P₂] [Module R P₁] [Module R P₂]
    [Module.Projective R P₁] [Module.Finite R P₁]
    [Module.Projective R P₂] [Module.Finite R P₂]
    (e : ((R ⧸ I) ⊗[R] P₁) ≃ₗ[R ⧸ I] ((R ⧸ I) ⊗[R] P₂)) :
    Nonempty (P₁ ≃ₗ[R] P₂) := by p2m_exact_reverting @_root_.P2MW.S_Module_Projective_nonempty_linearEquiv_of_baseChange_quotient_of_squareZero.solution

end
