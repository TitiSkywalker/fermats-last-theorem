import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.AffineScheme
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_connectedSpace_of_forall_isIdempotentElem

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TensorProduct

universe u

namespace E160GC

open TopologicalSpace Opposite

theorem section_eq_of_forall_not_mem {X : Scheme.{u}} (W : X.Opens) (hW : ∀ x : X, x ∉ W)
    (s t : X.presheaf.obj (op W)) : s = t :=
  TopCat.Presheaf.section_ext X.sheaf W s t (fun x hx => absurd hx (hW x))

theorem exists_isIdempotentElem_of_isClopen {X : Scheme.{u}} {U : Set X} (hU : IsClopen U) :
    ∃ e : Γ(X, ⊤), IsIdempotentElem e ∧
      (∀ x : X, x ∈ U → X.presheaf.germ ⊤ x trivial e = 1) ∧
      (∀ x : X, x ∉ U → X.presheaf.germ ⊤ x trivial e = 0) := by
  let U' : X.Opens := ⟨U, hU.isOpen⟩
  let V' : X.Opens := ⟨Uᶜ, hU.compl.isOpen⟩
  have hUV : ∀ x : X, x ∉ U' ⊓ V' := by
    intro x hx
    exact hx.2 hx.1
  have htop : (⊤ : X.Opens) ≤ U' ⊔ V' := by
    intro x _
    by_cases hx : x ∈ U
    · exact Or.inl hx
    · exact Or.inr hx

  let p : RingHom.eqLocus
      (RingHom.comp (X.sheaf.obj.map (homOfLE inf_le_left : U' ⊓ V' ⟶ U').op).hom
        (RingHom.fst (X.sheaf.obj.obj <| op U') (X.sheaf.obj.obj <| op V')))
      (RingHom.comp (X.sheaf.obj.map (homOfLE inf_le_right : U' ⊓ V' ⟶ V').op).hom
        (RingHom.snd (X.sheaf.obj.obj <| op U') (X.sheaf.obj.obj <| op V'))) :=
    ⟨(1, 0), section_eq_of_forall_not_mem (U' ⊓ V') hUV _ _⟩
  let s : X.presheaf.obj (op (U' ⊔ V')) := (X.sheaf.objSupIsoProdEqLocus U' V').inv p
  have hsU : X.presheaf.map (homOfLE (le_sup_left : U' ≤ U' ⊔ V')).op s = 1 :=
    TopCat.Sheaf.objSupIsoProdEqLocus_inv_fst X.sheaf U' V' p
  have hsV : X.presheaf.map (homOfLE (le_sup_right : V' ≤ U' ⊔ V')).op s = 0 :=
    TopCat.Sheaf.objSupIsoProdEqLocus_inv_snd X.sheaf U' V' p
  let e : Γ(X, ⊤) := X.presheaf.map (homOfLE htop).op s
  have he1 : ∀ x : X, x ∈ U → X.presheaf.germ ⊤ x trivial e = 1 := by
    intro x hx
    have h1 := TopCat.Presheaf.germ_res_apply X.presheaf (homOfLE htop) x trivial s
    have h2 := TopCat.Presheaf.germ_res_apply X.presheaf
      (homOfLE (le_sup_left : U' ≤ U' ⊔ V')) x (show x ∈ U' from hx) s
    rw [hsU, map_one] at h2
    simp only [e]
    rw [h1, ← h2]
  have he0 : ∀ x : X, x ∉ U → X.presheaf.germ ⊤ x trivial e = 0 := by
    intro x hx
    have h1 := TopCat.Presheaf.germ_res_apply X.presheaf (homOfLE htop) x trivial s
    have h2 := TopCat.Presheaf.germ_res_apply X.presheaf
      (homOfLE (le_sup_right : V' ≤ U' ⊔ V')) x (show x ∈ V' from hx) s
    rw [hsV, map_zero] at h2
    simp only [e]
    rw [h1, ← h2]
  refine ⟨e, ?_, he1, he0⟩

  show e * e = e
  apply TopCat.Presheaf.section_ext X.sheaf ⊤ (e * e) e
  intro x hx
  have hm : X.presheaf.germ ⊤ x hx (e * e) =
      X.presheaf.germ ⊤ x hx e * X.presheaf.germ ⊤ x hx e := map_mul _ _ _
  change X.presheaf.germ ⊤ x hx (e * e) = X.presheaf.germ ⊤ x hx e
  rw [hm]
  by_cases hxU : x ∈ U
  · rw [he1 x hxU, mul_one]
  · rw [he0 x hxU, mul_zero]

end E160GC

theorem solution
    (X : Scheme.{u}) [Nonempty X]
    (h : ∀ e : Γ(X, ⊤), IsIdempotentElem e → e = 0 ∨ e = 1) :
    ConnectedSpace X := by
  have hpre : PreconnectedSpace X := by
    rw [preconnectedSpace_iff_clopen]
    intro U hU
    obtain ⟨e, he, he1, he0⟩ := E160GC.exists_isIdempotentElem_of_isClopen hU
    rcases h e he with h0 | h1
    · left
      apply Set.eq_empty_iff_forall_notMem.mpr
      intro x hx
      have := he1 x hx
      rw [h0, map_zero] at this
      exact zero_ne_one this
    · right
      apply Set.eq_univ_iff_forall.mpr
      intro x
      by_contra hx
      have := he0 x hx
      rw [h1, map_one] at this
      exact one_ne_zero this
  haveI := hpre
  exact ⟨inferInstance⟩

end S_AlgebraicGeometry_Scheme_connectedSpace_of_forall_isIdempotentElem
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_connectedSpace_of_forall_isIdempotentElem.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TensorProduct

universe u

theorem AlgebraicGeometry.Scheme.connectedSpace_of_forall_isIdempotentElem
    (X : Scheme.{u}) [Nonempty X]
    (h : ∀ e : Γ(X, ⊤), IsIdempotentElem e → e = 0 ∨ e = 1) :
    ConnectedSpace X := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_connectedSpace_of_forall_isIdempotentElem.solution

end
