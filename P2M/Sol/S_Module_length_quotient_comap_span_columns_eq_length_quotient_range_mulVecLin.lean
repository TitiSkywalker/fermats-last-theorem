import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_length_quotient_comap_span_columns_eq_length_quotient_range_mulVecLin

set_option autoImplicit false

open scoped BigOperators

namespace ColengthInBasisAux

variable {R : Type} [CommRing R] {M : Type} [AddCommGroup M] [Module R M]

theorem main (P : Submodule R M) (e : Fin 2 → M) (he : ∀ r, e r ∈ P)
    (heb : ∀ m ∈ P, ∃! w : Fin 2 → R, m = ∑ r, w r • e r)
    (A : Matrix (Fin 2) (Fin 2) R) :
    Module.length R (↥P ⧸ Submodule.comap P.subtype
        (Submodule.span R (Set.range fun s : Fin 2 => ∑ r, A r s • e r))) =
      Module.length R ((Fin 2 → R) ⧸ LinearMap.range (Matrix.mulVecLin A)) := by
  classical

  let ψ : (Fin 2 → R) →ₗ[R] M := Fintype.linearCombination R e
  have hψ : ∀ w, ψ w = ∑ r, w r • e r := fun w => Fintype.linearCombination_apply R e w
  have hψP : ∀ w, ψ w ∈ P := fun w => by
    rw [hψ]
    exact P.sum_mem fun r _ => P.smul_mem _ (he r)
  let φ₀ : (Fin 2 → R) →ₗ[R] ↥P := LinearMap.codRestrict P ψ hψP
  have hφ₀ : ∀ w, ((φ₀ w : ↥P) : M) = ∑ r, w r • e r := fun w => hψ w
  have hinj : Function.Injective φ₀ := by
    intro w w' h
    have h' : ∑ r, w r • e r = ∑ r, w' r • e r := by
      rw [← hφ₀, ← hφ₀, h]
    obtain ⟨u, -, huniq⟩ := heb _ (hψP w)
    exact ((huniq w (hψ w)).trans (huniq w' ((hψ w).trans h')).symm)
  have hsurj : Function.Surjective φ₀ := by
    rintro ⟨m, hm⟩
    obtain ⟨w, hw, -⟩ := heb m hm
    exact ⟨w, Subtype.ext ((hφ₀ w).trans hw.symm)⟩
  let φ : (Fin 2 → R) ≃ₗ[R] ↥P := LinearEquiv.ofBijective φ₀ ⟨hinj, hsurj⟩
  have hφ : ∀ w, ((φ w : ↥P) : M) = ∑ r, w r • e r := fun w => hφ₀ w

  let colP : Fin 2 → ↥P := fun s => ⟨∑ r, A r s • e r, P.sum_mem fun r _ => P.smul_mem _ (he r)⟩
  have hcol : ∀ s, φ (A.col s) = colP s := fun s => Subtype.ext (by rw [hφ]; rfl)

  have h1 : Submodule.map (φ : (Fin 2 → R) →ₗ[R] ↥P) (LinearMap.range (Matrix.mulVecLin A)) =
      Submodule.span R (Set.range colP) := by
    rw [Matrix.range_mulVecLin, Submodule.map_span, ← Set.range_comp]
    exact congrArg (fun f : Fin 2 → ↥P => Submodule.span R (Set.range f)) (funext hcol)
  have h2 : Submodule.comap P.subtype (Submodule.span R (Set.range fun s : Fin 2 => ∑ r, A r s • e r)) =
      Submodule.span R (Set.range colP) := by
    have : Submodule.span R (Set.range fun s : Fin 2 => ∑ r, A r s • e r) =
        Submodule.map P.subtype (Submodule.span R (Set.range colP)) := by
      rw [Submodule.map_span, ← Set.range_comp]
      rfl
    rw [this, Submodule.comap_map_eq_of_injective P.injective_subtype]
  exact ((Submodule.Quotient.equiv _ _ φ (h1.trans h2.symm)).length_eq).symm

end ColengthInBasisAux

theorem solution
    (R : Type) [CommRing R] (M : Type) [AddCommGroup M] [Module R M]
    (P : Submodule R M) (e : Fin 2 → M) (he : ∀ r, e r ∈ P)
    (heb : ∀ m ∈ P, ∃! w : Fin 2 → R, m = ∑ r, w r • e r)
    (A : Matrix (Fin 2) (Fin 2) R) :
    Module.length R (↥P ⧸ Submodule.comap P.subtype
        (Submodule.span R (Set.range fun s : Fin 2 => ∑ r, A r s • e r))) =
      Module.length R ((Fin 2 → R) ⧸ LinearMap.range (Matrix.mulVecLin A)) :=
  ColengthInBasisAux.main P e he heb A

end S_Module_length_quotient_comap_span_columns_eq_length_quotient_range_mulVecLin
end P2MW

-- merged from Theorems/Thm_Module_length_quotient_comap_span_columns_eq_length_quotient_range_mulVecLin.lean
section
set_option autoImplicit false

theorem Module.length_quotient_comap_span_columns_eq_length_quotient_range_mulVecLin
    (R : Type) [CommRing R] (M : Type) [AddCommGroup M] [Module R M]
    (P : Submodule R M) (e : Fin 2 → M) (he : ∀ r, e r ∈ P)
    (heb : ∀ m ∈ P, ∃! w : Fin 2 → R, m = ∑ r, w r • e r)
    (A : Matrix (Fin 2) (Fin 2) R) :
    Module.length R (↥P ⧸ Submodule.comap P.subtype
        (Submodule.span R (Set.range fun s : Fin 2 => ∑ r, A r s • e r))) =
      Module.length R ((Fin 2 → R) ⧸ LinearMap.range (Matrix.mulVecLin A)) := by p2m_exact_reverting @_root_.P2MW.S_Module_length_quotient_comap_span_columns_eq_length_quotient_range_mulVecLin.solution

end
