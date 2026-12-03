import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Basic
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
import Mathlib.RingTheory.PicardGroup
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_algebraMap_norm_eq_prod_apply_of_card_eq_finrank

set_option autoImplicit false

universe u v w

open scoped TensorProduct

namespace Algebra p2m_export "Algebra" "commutes norm_eq_matrix_det TensorProduct.tmul_mul_tmul TensorProduct.lift_tmul algebraMap TensorProduct.lift norm_eq_of_algEquiv norm id algHom norm_apply leftMulMatrix leftMulMatrix_eq_repr_mul" end Algebra
p2m_open_scoped "Algebra" in
theorem Algebra.norm_pi_apply (L : Type*) [CommRing L] {ι : Type*} [Fintype ι] (g : ι → L) :
    Algebra.norm L g = ∏ i, g i := by
  classical
  rw [Algebra.norm_eq_matrix_det (Pi.basisFun L ι)]
  have h : Algebra.leftMulMatrix (Pi.basisFun L ι) g = Matrix.diagonal g := by
    ext i j
    rw [Algebra.leftMulMatrix_eq_repr_mul, Matrix.diagonal_apply, Pi.basisFun_repr, Pi.basisFun_apply,
      Pi.mul_apply, Pi.single_apply]
    split_ifs with h
    · subst h; simp
    · simp
  rw [h, Matrix.det_diagonal]

theorem solution
    {W : Type u} [CommRing W] {T : Type v} [CommRing T] [Algebra W T] [Module.Free W T] [Module.Finite W T]
    {L : Type w} [Field L] [Algebra W L]
    {ι : Type*} [Fintype ι] (σ : ι → (T →ₐ[W] L)) (hσ : Function.Injective σ)
    (hcard : Fintype.card ι = Module.finrank W T) (a : T) :
    algebraMap W L (Algebra.norm W a) = ∏ i, σ i a := by
  classical
  haveI : Nontrivial W := (algebraMap W L).domain_nontrivial

  have h1 : algebraMap W L (Algebra.norm W a) = Algebra.norm L ((1 : L) ⊗ₜ[W] a : L ⊗[W] T) := by
    rw [Algebra.norm_apply, Algebra.norm_apply, ← LinearMap.det_baseChange (A := L)]
    congr 1
    refine LinearMap.ext fun x => ?_
    induction x using TensorProduct.induction_on with
    | zero => simp
    | tmul l t =>
        rw [LinearMap.baseChange_tmul]
        simp [Algebra.TensorProduct.tmul_mul_tmul]
    | add x y hx hy => rw [map_add, map_add, hx, hy]
  rw [h1]

  rcases isEmpty_or_nonempty ι with hι | hι
  · have h0 : Module.finrank L (L ⊗[W] T) = 0 := by
      rw [Module.finrank_baseChange, ← hcard, Fintype.card_eq_zero]
    rw [Algebra.norm_apply, LinearMap.det_eq_one_of_finrank_eq_zero h0, Finset.univ_eq_empty, Finset.prod_empty]

  let σ' : ι → (L ⊗[W] T →ₐ[L] L) := fun i =>
    Algebra.TensorProduct.lift (AlgHom.id L L) (σ i) (fun _ _ => Commute.all _ _)
  have hσ't : ∀ i (l : L) (t : T), σ' i (l ⊗ₜ[W] t) = l * σ i t := fun i l t => by
    simp [σ', Algebra.TensorProduct.lift_tmul]
  have hσ'inj : Function.Injective σ' := by
    intro i j h
    apply hσ
    ext t
    have := DFunLike.congr_fun h ((1 : L) ⊗ₜ[W] t)
    simpa [hσ't] using this

  have hli0 : LinearIndependent L (fun i => ((σ' i : L ⊗[W] T →ₐ[L] L) : L ⊗[W] T → L)) := by
    have h := (linearIndependent_monoidHom (L ⊗[W] T) L).comp (fun i => (σ' i).toMonoidHom)
      (fun i j h => hσ'inj (AlgHom.ext fun x => DFunLike.congr_fun h x))
    exact h
  let f : ι → Module.Dual L (L ⊗[W] T) := fun i => (σ' i).toLinearMap
  let ev : Module.Dual L (L ⊗[W] T) →ₗ[L] (L ⊗[W] T → L) :=
    { toFun := fun g => ⇑g, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
  have hli : LinearIndependent L f := LinearIndependent.of_comp ev hli0
  have hfinT : Module.finrank L (L ⊗[W] T) = Fintype.card ι := by rw [Module.finrank_baseChange, hcard]
  have hfinD : Fintype.card ι = Module.finrank L (Module.Dual L (L ⊗[W] T)) := by
    rw [Subspace.dual_finrank_eq, hfinT]
  let b := basisOfLinearIndependentOfCardEqFinrank hli hfinD

  let Φ : L ⊗[W] T →ₐ[L] (ι → L) := Pi.algHom L (fun _ => L) σ'
  have hΦ : ∀ x i, Φ x i = σ' i x := fun x i => rfl
  have hinj : Function.Injective Φ := by
    rw [injective_iff_map_eq_zero]
    intro v hv
    have hv' : ∀ i, σ' i v = 0 := fun i => by rw [← hΦ, hv]; rfl
    refine (Module.forall_dual_apply_eq_zero_iff L v).1 (fun φ => ?_)
    rw [← b.sum_repr φ, LinearMap.sum_apply]
    refine Finset.sum_eq_zero fun i _ => ?_
    rw [LinearMap.smul_apply, coe_basisOfLinearIndependentOfCardEqFinrank]
    show b.repr φ i • (σ' i).toLinearMap v = 0
    rw [AlgHom.toLinearMap_apply, hv', smul_zero]
  have hfin : Module.finrank L (L ⊗[W] T) = Module.finrank L (ι → L) := by
    rw [hfinT, Module.finrank_fintype_fun_eq_card]
  have hsurj : Function.Surjective Φ :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hfin (f := Φ.toLinearMap)).1 hinj
  let e : L ⊗[W] T ≃ₐ[L] (ι → L) := AlgEquiv.ofBijective Φ ⟨hinj, hsurj⟩

  have he : e ((1 : L) ⊗ₜ[W] a) = fun i => σ i a := by
    funext i
    show Φ ((1 : L) ⊗ₜ[W] a) i = σ i a
    rw [hΦ, hσ't, one_mul]
  rw [← Algebra.norm_eq_of_algEquiv e, he, Algebra.norm_pi_apply]

end S_Algebra_algebraMap_norm_eq_prod_apply_of_card_eq_finrank
end P2MW

-- merged from Theorems/Thm_Algebra_algebraMap_norm_eq_prod_apply_of_card_eq_finrank.lean
section
set_option autoImplicit false

universe u v w

theorem Algebra.algebraMap_norm_eq_prod_apply_of_card_eq_finrank
    {W : Type u} [CommRing W] {T : Type v} [CommRing T] [Algebra W T] [Module.Free W T] [Module.Finite W T]
    {L : Type w} [Field L] [Algebra W L]
    {ι : Type*} [Fintype ι] (σ : ι → (T →ₐ[W] L)) (hσ : Function.Injective σ)
    (hcard : Fintype.card ι = Module.finrank W T) (a : T) :
    algebraMap W L (Algebra.norm W a) = ∏ i, σ i a := by p2m_exact_reverting @_root_.P2MW.S_Algebra_algebraMap_norm_eq_prod_apply_of_card_eq_finrank.solution

end
