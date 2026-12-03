import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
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
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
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
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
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
import Mathlib.CategoryTheory.Limits.Filtered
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
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.Category.FinPartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_free_and_finrank_add_eq_of_isCompl

set_option autoImplicit false

namespace OrdLat
namespace FreeLocal

theorem free_of_isCompl {C : Type} [CommRing C] [IsLocalRing C] {N : Type} [AddCommGroup N] [Module C N]
    [Module.Finite C N] [Module.Free C N] (N0 N1 : Submodule C N) (h : IsCompl N0 N1) :
    Module.Free C N0 ∧ Module.Finite C N0 := by
  have hproj : Module.Projective C N0 :=
    Module.Projective.of_split N0.subtype (Submodule.projectionOnto N0 N1 h)
      (Submodule.projectionOnto_comp_subtype h)
  have hfin : Module.Finite C N0 :=
    Module.Finite.of_surjective (Submodule.projectionOnto N0 N1 h)
      (Submodule.projectionOnto_surjective h)
  have hflat : Module.Flat C N0 := Module.Flat.of_projective
  exact ⟨Module.free_of_flat_of_isLocalRing, hfin⟩

theorem finrank_add_finrank_of_isCompl {C : Type} [CommRing C] [IsLocalRing C] {N : Type} [AddCommGroup N]
    [Module C N] [Module.Finite C N] [Module.Free C N] (N0 N1 : Submodule C N) (h : IsCompl N0 N1) :
    Module.finrank C N0 + Module.finrank C N1 = Module.finrank C N := by
  obtain ⟨hfr0, hfi0⟩ := free_of_isCompl N0 N1 h
  obtain ⟨hfr1, hfi1⟩ := free_of_isCompl N1 N0 h.symm
  rw [← Module.finrank_prod, LinearEquiv.finrank_eq (Submodule.prodEquivOfIsCompl N0 N1 h)]

end OrdLat.FreeLocal

theorem solution
    {C : Type} [CommRing C] [IsLocalRing C] {N : Type} [AddCommGroup N] [Module C N]
    [Module.Finite C N] [Module.Free C N] (N0 N1 : Submodule C N) (h : IsCompl N0 N1) :
    Module.Free C N0 ∧ Module.Finite C N0 ∧ Module.Free C N1 ∧ Module.Finite C N1 ∧
      Module.finrank C N0 + Module.finrank C N1 = Module.finrank C N :=
  ⟨(OrdLat.FreeLocal.free_of_isCompl N0 N1 h).1, (OrdLat.FreeLocal.free_of_isCompl N0 N1 h).2,
   (OrdLat.FreeLocal.free_of_isCompl N1 N0 h.symm).1, (OrdLat.FreeLocal.free_of_isCompl N1 N0 h.symm).2,
   OrdLat.FreeLocal.finrank_add_finrank_of_isCompl N0 N1 h⟩

end S_IsLocalRing_free_and_finrank_add_eq_of_isCompl
end P2MW

-- merged from Theorems/Thm_IsLocalRing_free_and_finrank_add_eq_of_isCompl.lean
section
set_option autoImplicit false

theorem IsLocalRing.free_and_finrank_add_eq_of_isCompl
    {C : Type} [CommRing C] [IsLocalRing C] {N : Type} [AddCommGroup N] [Module C N]
    [Module.Finite C N] [Module.Free C N] (N0 N1 : Submodule C N) (h : IsCompl N0 N1) :
    Module.Free C N0 ∧ Module.Finite C N0 ∧ Module.Free C N1 ∧ Module.Finite C N1 ∧
      Module.finrank C N0 + Module.finrank C N1 = Module.finrank C N := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_free_and_finrank_add_eq_of_isCompl.solution

end
