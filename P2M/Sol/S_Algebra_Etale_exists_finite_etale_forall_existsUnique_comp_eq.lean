import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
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
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Satisfiability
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
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_Etale_exists_finite_etale_forall_existsUnique_comp_eq

set_option autoImplicit false

open TensorProduct

theorem solution
    (S B : Type) [CommRing S] [CommRing B] [Algebra S B] [Module.Finite S B] [Algebra.Etale S B] (m : ℕ) :
    ∃ (C : Type) (_ : CommRing C) (_ : Algebra S C) (_ : Module.Finite S C) (_ : Algebra.Etale S C)
      (u : Fin m → (B →ₐ[S] C)),
      ∀ (D : Type) [CommRing D] [Algebra S D] (v : Fin m → (B →ₐ[S] D)),
        ∃! w : C →ₐ[S] D, ∀ i, w.comp (u i) = v i := by
  induction m with
  | zero =>
    refine ⟨S, inferInstance, inferInstance, inferInstance, inferInstance, Fin.elim0, ?_⟩
    intro D _ _ v
    refine ⟨Algebra.ofId S D, fun i => Fin.elim0 i, fun w _ => Subsingleton.elim _ _⟩
  | succ m ih =>
    obtain ⟨C, _, _, _, _, u, hu⟩ := ih
    haveI : Algebra.Etale C (C ⊗[S] B) := Algebra.Etale.baseChange S B C
    haveI : Algebra.Etale S (C ⊗[S] B) := Algebra.Etale.comp S C (C ⊗[S] B)
    refine ⟨C ⊗[S] B, inferInstance, inferInstance, inferInstance, inferInstance,
      Fin.cases (Algebra.TensorProduct.includeRight) (fun i => (Algebra.TensorProduct.includeLeft).comp (u i)), ?_⟩
    intro D _ _ v
    obtain ⟨wC, hwC, hwCu⟩ := hu D (fun i => v i.succ)

    let w : C ⊗[S] B →ₐ[S] D := Algebra.TensorProduct.lift wC (v 0) (fun x y => Commute.all _ _)
    have hw0 : w.comp Algebra.TensorProduct.includeRight = v 0 := by
      apply AlgHom.ext; intro b
      show w ((1 : C) ⊗ₜ[S] b) = v 0 b
      rw [Algebra.TensorProduct.lift_tmul, map_one, one_mul]
    have hwL : w.comp Algebra.TensorProduct.includeLeft = wC := by
      apply AlgHom.ext; intro c
      show w (c ⊗ₜ[S] (1 : B)) = wC c
      rw [Algebra.TensorProduct.lift_tmul, map_one, mul_one]
    refine ⟨w, ?_, ?_⟩
    · intro i
      refine Fin.cases ?_ (fun j => ?_) i
      · exact hw0
      · show w.comp ((Algebra.TensorProduct.includeLeft).comp (u j)) = v j.succ
        rw [← AlgHom.comp_assoc, hwL, hwC]
    · intro w' hw'
      have h0 : w'.comp Algebra.TensorProduct.includeRight = v 0 := hw' 0
      have hL : w'.comp Algebra.TensorProduct.includeLeft = wC := by
        apply hwCu
        intro j
        have := hw' j.succ
        simp only [Fin.cases_succ] at this
        rw [AlgHom.comp_assoc]; exact this
      apply Algebra.TensorProduct.ext'
      intro c b
      have e1 : w' (c ⊗ₜ[S] b) = w' (c ⊗ₜ[S] 1) * w' (1 ⊗ₜ[S] b) := by
        rw [← map_mul, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
      rw [e1, show w' (c ⊗ₜ[S] (1 : B)) = wC c from by rw [← hL]; rfl, show w' ((1 : C) ⊗ₜ[S] b) = v 0 b from by rw [← h0]; rfl]
      show wC c * v 0 b = w (c ⊗ₜ[S] b)
      rw [Algebra.TensorProduct.lift_tmul]

end S_Algebra_Etale_exists_finite_etale_forall_existsUnique_comp_eq
end P2MW

-- merged from Theorems/Thm_Algebra_Etale_exists_finite_etale_forall_existsUnique_comp_eq.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem Algebra.Etale.exists_finite_etale_forall_existsUnique_comp_eq
    (S B : Type) [CommRing S] [CommRing B] [Algebra S B] [Module.Finite S B] [Algebra.Etale S B] (m : ℕ) :
    ∃ (C : Type) (_ : CommRing C) (_ : Algebra S C) (_ : Module.Finite S C) (_ : Algebra.Etale S C)
      (u : Fin m → (B →ₐ[S] C)),
      ∀ (D : Type) [CommRing D] [Algebra S D] (v : Fin m → (B →ₐ[S] D)),
        ∃! w : C →ₐ[S] D, ∀ i, w.comp (u i) = v i := by p2m_exact_reverting @_root_.P2MW.S_Algebra_Etale_exists_finite_etale_forall_existsUnique_comp_eq.solution

end
