import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.GroupLike
import Mathlib.RingTheory.Coalgebra.MonoidAlgebra
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Domain
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Smooth.Flat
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

namespace P2MW.S_AddMonoidAlgebra_exists_addMonoidHom_forall_bialgHom_single_eq_single

set_option autoImplicit false

theorem solution
    {S : Type} [CommRing S] [IsDomain S] (G : Type) [AddCommGroup G]
    (f : AddMonoidAlgebra S G →ₐc[S] AddMonoidAlgebra S G) :
    ∃ M : G →+ G, ∀ g : G, f (AddMonoidAlgebra.single g 1) = AddMonoidAlgebra.single (M g) 1 := by
  classical

  have hgl1 : ∀ g : G, IsGroupLikeElem S (AddMonoidAlgebra.single g (1 : S) : AddMonoidAlgebra S G) := by
    intro g
    refine ⟨?_, ?_⟩
    · rw [AddMonoidAlgebra.counit_single, CommSemiring.counit_apply]
    · rw [AddMonoidAlgebra.comul_single, CommSemiring.comul_apply, TensorProduct.map_tmul]
      rfl
  have hgl : ∀ g : G, IsGroupLikeElem S (f (AddMonoidAlgebra.single g 1)) := fun g => (hgl1 g).map f

  have key : ∀ y : AddMonoidAlgebra S G, IsGroupLikeElem S y → ∃ h, y = AddMonoidAlgebra.single h 1 := by
    intro y hy
    by_contra hne
    push_neg at hne
    have hli := linearIndepOn_isGroupLikeElem (R := S) (A := AddMonoidAlgebra S G)

    have hB : Set.range (fun h : G => (AddMonoidAlgebra.single h (1 : S) : AddMonoidAlgebra S G)) ⊆
        {a | IsGroupLikeElem S a} := by
      rintro _ ⟨h, rfl⟩; exact hgl1 h
    have hyB : y ∉ Set.range (fun h : G => (AddMonoidAlgebra.single h (1 : S) : AddMonoidAlgebra S G)) := by
      rintro ⟨h, rfl⟩; exact hne h rfl
    have hspan : y ∈ Submodule.span S (Set.range (fun h : G =>
        (AddMonoidAlgebra.single h (1 : S) : AddMonoidAlgebra S G))) := by
      refine Submodule.span_mono ?_ (AddMonoidAlgebra.mem_span_support y)
      rintro _ ⟨h, -, rfl⟩
      exact ⟨h, rfl⟩
    have hnot := hli.notMem_span hy
    apply hnot
    refine Submodule.span_mono ?_ hspan
    rintro _ ⟨h, rfl⟩
    refine ⟨AddMonoidAlgebra.single h 1, ⟨hgl1 h, ?_⟩, rfl⟩
    intro heq
    exact hne h (Set.mem_singleton_iff.mp heq).symm
  choose M hM using fun g => key _ (hgl g)
  refine ⟨⟨⟨M, ?_⟩, ?_⟩, hM⟩
  ·
    have h1 : f (AddMonoidAlgebra.single 0 1) = AddMonoidAlgebra.single 0 1 := by
      rw [show (AddMonoidAlgebra.single (0 : G) (1 : S)) = 1 from rfl, map_one]
    have := (hM 0).symm.trans h1
    exact (AddMonoidAlgebra.single_left_injective one_ne_zero this)
  · intro g g'
    have hmul : f (AddMonoidAlgebra.single (g + g') 1) = f (AddMonoidAlgebra.single g 1) * f (AddMonoidAlgebra.single g' 1) := by
      rw [← map_mul, AddMonoidAlgebra.single_mul_single, mul_one]
    rw [hM, hM, hM, AddMonoidAlgebra.single_mul_single, mul_one] at hmul
    exact AddMonoidAlgebra.single_left_injective one_ne_zero hmul

end S_AddMonoidAlgebra_exists_addMonoidHom_forall_bialgHom_single_eq_single
end P2MW

-- merged from Theorems/Thm_AddMonoidAlgebra_exists_addMonoidHom_forall_bialgHom_single_eq_single.lean
section
set_option autoImplicit false

theorem AddMonoidAlgebra.exists_addMonoidHom_forall_bialgHom_single_eq_single
    {S : Type} [CommRing S] [IsDomain S] (G : Type) [AddCommGroup G]
    (f : AddMonoidAlgebra S G →ₐc[S] AddMonoidAlgebra S G) :
    ∃ M : G →+ G, ∀ g : G, f (AddMonoidAlgebra.single g 1) = AddMonoidAlgebra.single (M g) 1 := by p2m_exact_reverting @_root_.P2MW.S_AddMonoidAlgebra_exists_addMonoidHom_forall_bialgHom_single_eq_single.solution

end
