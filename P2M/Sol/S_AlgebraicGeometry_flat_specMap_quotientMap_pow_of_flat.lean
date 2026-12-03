import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Morphisms.Flat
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Ring.Under.Limits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.Affine
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.FaithfullyFlat
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_flat_specMap_quotientMap_pow_of_flat

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry TensorProduct

namespace FlatTrunc13

variable (𝒪 : Type) [CommRing 𝒪] (S : Type) [CommRing S] [Algebra 𝒪 S]

theorem flat_quotientMap [Module.Flat 𝒪 S] (I : Ideal 𝒪) (J : Ideal S) (hIJ : I ≤ J.comap (algebraMap 𝒪 S))
    (hJI : J ≤ I.map (algebraMap 𝒪 S)) :
    (Ideal.quotientMap J (algebraMap 𝒪 S) hIJ).Flat := by
  set A := 𝒪 ⧸ I with hA
  set φ := Ideal.quotientMap J (algebraMap 𝒪 S) hIJ with hφ
  letI : Algebra A (S ⧸ J) := φ.toAlgebra
  have hφa : ∀ a : A, algebraMap A (S ⧸ J) a = φ a := fun a => rfl
  haveI : IsScalarTower 𝒪 A (S ⧸ J) := IsScalarTower.of_algebraMap_eq (fun o => rfl)

  let L : A ⊗[𝒪] S →ₐ[A] S ⧸ J :=
    Algebra.TensorProduct.lift (Algebra.ofId A (S ⧸ J)) (Ideal.Quotient.mkₐ 𝒪 J) (fun _ _ => Commute.all _ _)
  have hL : ∀ (a : A) (s : S), L (a ⊗ₜ s) = φ a * Ideal.Quotient.mk J s := fun a s => by
    simp only [L, Algebra.TensorProduct.lift_tmul, Algebra.ofId_apply, Ideal.Quotient.mkₐ_eq_mk, hφa]
  have hker : ∀ s ∈ J, (Algebra.TensorProduct.includeRight : S →ₐ[𝒪] A ⊗[𝒪] S) s = 0 := by
    intro s hs
    have hs' : s ∈ Ideal.span ((algebraMap 𝒪 S) '' (I : Set 𝒪)) := hJI hs
    refine Submodule.span_induction ?_ ?_ ?_ ?_ hs'
    · rintro _ ⟨o, ho, rfl⟩
      rw [Algebra.TensorProduct.includeRight_apply, Algebra.algebraMap_eq_smul_one, ← TensorProduct.smul_tmul,
        Algebra.smul_def, mul_one, show algebraMap 𝒪 A o = 0 from (Ideal.Quotient.eq_zero_iff_mem.2 ho), TensorProduct.zero_tmul]
    · exact map_zero _
    · intro x y _ _ hx hy; rw [map_add, hx, hy, add_zero]
    · intro r x _ hx; rw [smul_eq_mul, map_mul, hx, mul_zero]
  let K : S ⧸ J →+* A ⊗[𝒪] S :=
    Ideal.Quotient.lift J (Algebra.TensorProduct.includeRight : S →ₐ[𝒪] A ⊗[𝒪] S).toRingHom hker
  have hK : ∀ s : S, K (Ideal.Quotient.mk J s) = (1 : A) ⊗ₜ s := fun s => rfl
  have hKφ : ∀ a : A, K (φ a) = a ⊗ₜ (1 : S) := by
    intro a
    obtain ⟨o, rfl⟩ := Ideal.Quotient.mk_surjective a
    show K (Ideal.Quotient.mk J (algebraMap 𝒪 S o)) = _
    rw [hK, Algebra.algebraMap_eq_smul_one, ← TensorProduct.smul_tmul, Algebra.smul_def, mul_one]
    rfl
  have hKL : ∀ t : A ⊗[𝒪] S, K (L t) = t := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => rw [map_zero, map_zero]
    | tmul a s => rw [hL, map_mul, hKφ, hK, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
    | add x y hx hy => rw [map_add, map_add, hx, hy]
  have hLK : ∀ x : S ⧸ J, L (K x) = x := by
    intro x
    obtain ⟨s, rfl⟩ := Ideal.Quotient.mk_surjective x
    rw [hK, hL, map_one, one_mul]

  let e : (S ⧸ J) ≃ₗ[A] A ⊗[𝒪] S :=
    { toFun := K
      invFun := L
      map_add' := fun x y => map_add K x y
      map_smul' := fun a x => by
        obtain ⟨s, rfl⟩ := Ideal.Quotient.mk_surjective x
        show K (a • Ideal.Quotient.mk J s) = a • K (Ideal.Quotient.mk J s)
        rw [Algebra.smul_def, hφa, map_mul, hKφ, hK, TensorProduct.smul_tmul', Algebra.TensorProduct.tmul_mul_tmul,
          one_mul, smul_eq_mul, mul_one]
      left_inv := hLK
      right_inv := hKL }
  show @Module.Flat A (S ⧸ J) _ _ φ.toAlgebra.toModule
  exact Module.Flat.of_linearEquiv e

end FlatTrunc13

open FlatTrunc13 in
theorem solution
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (S : Type) [CommRing S] [Algebra 𝒪 S] [Module.Flat 𝒪 S] (n : ℕ) :
    Flat (Spec.map (CommRingCat.ofHom (Ideal.quotientMap (Ideal.span {(algebraMap 𝒪 S π) ^ (n + 1)}) (algebraMap 𝒪 S)
      (by rw [Ideal.span_le, Set.singleton_subset_iff, SetLike.mem_coe, Ideal.mem_comap, map_pow]; exact Ideal.subset_span rfl)))) := by
  rw [HasRingHomProperty.Spec_iff (P := @Flat), CommRingCat.hom_ofHom]
  exact flat_quotientMap 𝒪 S _ _ _ (by rw [Ideal.map_span, Set.image_singleton, map_pow])

end S_AlgebraicGeometry_flat_specMap_quotientMap_pow_of_flat
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_flat_specMap_quotientMap_pow_of_flat.lean
section
set_option autoImplicit false

open CategoryTheory AlgebraicGeometry
theorem AlgebraicGeometry.flat_specMap_quotientMap_pow_of_flat
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (S : Type) [CommRing S] [Algebra 𝒪 S] [Module.Flat 𝒪 S] (n : ℕ) :
    Flat (Spec.map (CommRingCat.ofHom (Ideal.quotientMap (Ideal.span {(algebraMap 𝒪 S π) ^ (n + 1)}) (algebraMap 𝒪 S)
      (by rw [Ideal.span_le, Set.singleton_subset_iff, SetLike.mem_coe, Ideal.mem_comap, map_pow]; exact Ideal.subset_span rfl)))) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_flat_specMap_quotientMap_pow_of_flat.solution

end
