import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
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
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AdjoinRoot_exists_algHom_equiv_subtype_eval_map_eq_zero_natural

set_option autoImplicit false

universe u v w

open Polynomial

namespace AdjoinRootPointsAux

variable (W₀ : Type u) {S : Type v} [CommRing W₀] [CommRing S] [Algebra W₀ S] (g : S[X])
  (T : Type w) [CommRing T] [Algebra W₀ T]

abbrev Pts : Type _ := {p : (S →ₐ[W₀] T) × T // (g.map (p.1 : S →+* T)).eval p.2 = 0}

variable {T}

theorem eval_map_apply_root (χ : AdjoinRoot g →ₐ[W₀] T) :
    (g.map ((χ.comp (AdjoinRoot.ofAlgHom W₀ g) : S →ₐ[W₀] T) : S →+* T)).eval (χ (AdjoinRoot.root g)) = 0 := by
  rw [← Polynomial.eval₂_eq_eval_map]
  show g.eval₂ ((χ : AdjoinRoot g →+* T).comp (AdjoinRoot.of g)) ((χ : AdjoinRoot g →+* T) (AdjoinRoot.root g)) = 0
  rw [← Polynomial.hom_eval₂, AdjoinRoot.eval₂_root, map_zero]

noncomputable def toPts (χ : AdjoinRoot g →ₐ[W₀] T) : Pts W₀ g T :=
  ⟨(χ.comp (AdjoinRoot.ofAlgHom W₀ g), χ (AdjoinRoot.root g)), eval_map_apply_root W₀ g χ⟩

theorem eval₂_eq_zero_of_pts (p : Pts W₀ g T) : g.eval₂ (p.1.1 : S →ₐ[W₀] T) p.1.2 = 0 := by
  have := p.2
  rwa [← Polynomial.eval₂_eq_eval_map] at this

noncomputable def ofPts (p : Pts W₀ g T) : AdjoinRoot g →ₐ[W₀] T :=
  AdjoinRoot.liftAlgHom g p.1.1 p.1.2 (eval₂_eq_zero_of_pts W₀ g p)

theorem ofPts_of (p : Pts W₀ g T) (s : S) : ofPts W₀ g p (AdjoinRoot.of g s) = p.1.1 s :=
  AdjoinRoot.liftAlgHom_of g _ _ _ s

theorem ofPts_root (p : Pts W₀ g T) : ofPts W₀ g p (AdjoinRoot.root g) = p.1.2 :=
  AdjoinRoot.liftAlgHom_root g _ _ _

theorem ofPts_toPts (χ : AdjoinRoot g →ₐ[W₀] T) : ofPts W₀ g (toPts W₀ g χ) = χ := by
  refine AdjoinRoot.algHom_ext' ?_ ?_
  · ext s
    exact ofPts_of W₀ g (toPts W₀ g χ) s
  · exact ofPts_root W₀ g (toPts W₀ g χ)

theorem toPts_ofPts (p : Pts W₀ g T) : toPts W₀ g (ofPts W₀ g p) = p := by
  apply Subtype.ext
  apply Prod.ext
  · ext s
    exact ofPts_of W₀ g p s
  · exact ofPts_root W₀ g p

noncomputable def equiv : (AdjoinRoot g →ₐ[W₀] T) ≃ Pts W₀ g T where
  toFun := toPts W₀ g
  invFun := ofPts W₀ g
  left_inv := ofPts_toPts W₀ g
  right_inv := toPts_ofPts W₀ g

end AdjoinRootPointsAux

theorem solution
    {Λ : Type u} [CommRing Λ] (S : Type v) [CommRing S] [Algebra Λ S] (g : S[X]) :
    ∃ η : ∀ (T : Type w) [CommRing T] [Algebra Λ T],
        ((AdjoinRoot g →ₐ[Λ] T) ≃ {p : (S →ₐ[Λ] T) × T // (g.map (p.1 : S →+* T)).eval p.2 = 0}),
      (∀ (T : Type w) [CommRing T] [Algebra Λ T] (φ : AdjoinRoot g →ₐ[Λ] T),
        ((η T φ).1 : (S →ₐ[Λ] T) × T) =
          (φ.comp (IsScalarTower.toAlgHom Λ S (AdjoinRoot g)), φ (AdjoinRoot.root g))) ∧
      ∀ (T : Type w) [CommRing T] [Algebra Λ T] (T' : Type w) [CommRing T'] [Algebra Λ T']
        (f : T →ₐ[Λ] T') (φ : AdjoinRoot g →ₐ[Λ] T),
        ((η T' (f.comp φ)).1 : (S →ₐ[Λ] T') × T') = (f.comp (η T φ).1.1, f (η T φ).1.2) :=
  ⟨fun T _ _ => AdjoinRootPointsAux.equiv Λ g (T := T),
    fun T _ _ φ => rfl,
    fun T _ _ T' _ _ f φ => rfl⟩

end S_AdjoinRoot_exists_algHom_equiv_subtype_eval_map_eq_zero_natural
end P2MW

-- merged from Theorems/Thm_AdjoinRoot_exists_algHom_equiv_subtype_eval_map_eq_zero_natural.lean
section
set_option autoImplicit false

universe u v w

open Polynomial

theorem AdjoinRoot.exists_algHom_equiv_subtype_eval_map_eq_zero_natural
    {Λ : Type u} [CommRing Λ] (S : Type v) [CommRing S] [Algebra Λ S] (g : S[X]) :
    ∃ η : ∀ (T : Type w) [CommRing T] [Algebra Λ T],
        ((AdjoinRoot g →ₐ[Λ] T) ≃ {p : (S →ₐ[Λ] T) × T // (g.map (p.1 : S →+* T)).eval p.2 = 0}),
      (∀ (T : Type w) [CommRing T] [Algebra Λ T] (φ : AdjoinRoot g →ₐ[Λ] T),
        ((η T φ).1 : (S →ₐ[Λ] T) × T) =
          (φ.comp (IsScalarTower.toAlgHom Λ S (AdjoinRoot g)), φ (AdjoinRoot.root g))) ∧
      ∀ (T : Type w) [CommRing T] [Algebra Λ T] (T' : Type w) [CommRing T'] [Algebra Λ T']
        (f : T →ₐ[Λ] T') (φ : AdjoinRoot g →ₐ[Λ] T),
        ((η T' (f.comp φ)).1 : (S →ₐ[Λ] T') × T') = (f.comp (η T φ).1.1, f (η T φ).1.2) := by p2m_exact_reverting @_root_.P2MW.S_AdjoinRoot_exists_algHom_equiv_subtype_eval_map_eq_zero_natural.solution

end
