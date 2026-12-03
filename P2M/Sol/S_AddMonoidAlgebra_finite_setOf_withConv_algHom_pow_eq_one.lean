import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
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
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Morphisms.FiniteType
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.Coalgebra.MonoidAlgebra
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AddMonoidAlgebra_finite_setOf_withConv_algHom_pow_eq_one

set_option autoImplicit false

universe u

theorem solution
    (κ : Type u) [CommRing κ] [IsDomain κ] (t n : ℕ) (hn : 0 < n) :
    {χ : WithConv (AddMonoidAlgebra κ (Fin t → ℤ) →ₐ[κ] κ) | χ ^ n = 1}.Finite := by
  classical

  have hmul : ∀ (ψ ψ' : WithConv (AddMonoidAlgebra κ (Fin t → ℤ) →ₐ[κ] κ)) (g : Fin t → ℤ),
      (ψ * ψ').ofConv (AddMonoidAlgebra.single g 1) =
        ψ.ofConv (AddMonoidAlgebra.single g 1) * ψ'.ofConv (AddMonoidAlgebra.single g 1) := by
    intro ψ ψ' g
    rw [AlgHom.convMul_def]
    simp [AddMonoidAlgebra.comul_single, Algebra.TensorProduct.lmul'_apply_tmul]
  have hone : ∀ g : Fin t → ℤ, (1 : WithConv (AddMonoidAlgebra κ (Fin t → ℤ) →ₐ[κ] κ)).ofConv (AddMonoidAlgebra.single g 1) = 1 := by
    intro g
    rw [AlgHom.convOne_def]
    simp [AddMonoidAlgebra.counit_single]
  have hpow : ∀ (ψ : WithConv (AddMonoidAlgebra κ (Fin t → ℤ) →ₐ[κ] κ)) (k : ℕ) (g : Fin t → ℤ),
      (ψ ^ k).ofConv (AddMonoidAlgebra.single g 1) = (ψ.ofConv (AddMonoidAlgebra.single g 1)) ^ k := by
    intro ψ k g
    induction k with
    | zero => rw [pow_zero, pow_zero, hone]
    | succ k ih => rw [pow_succ, pow_succ, hmul, ih]

  let ev : WithConv (AddMonoidAlgebra κ (Fin t → ℤ) →ₐ[κ] κ) → (Fin t → κ) :=
    fun χ i => χ.ofConv (AddMonoidAlgebra.single (Pi.single i 1) 1)

  have hroots : {x : κ | x ^ n = 1}.Finite := by
    have : {x : κ | x ^ n = 1} = ↑((Polynomial.nthRoots n (1 : κ)).toFinset) := by
      ext x; simp [Polynomial.mem_nthRoots hn]
    rw [this]; exact Finset.finite_toSet _
  have himage : ev '' {χ | χ ^ n = 1} ⊆ Set.pi Set.univ (fun _ : Fin t => {x : κ | x ^ n = 1}) := by
    rintro _ ⟨χ, hχ, rfl⟩
    simp only [Set.mem_pi, Set.mem_univ, Set.mem_setOf_eq, forall_const]
    intro i
    have h := congrArg (fun ψ : WithConv (AddMonoidAlgebra κ (Fin t → ℤ) →ₐ[κ] κ) =>
      ψ.ofConv (AddMonoidAlgebra.single (Pi.single i 1) 1)) (Set.mem_setOf_eq ▸ hχ)
    rw [hpow, hone] at h
    exact h

  have hinj : Set.InjOn ev {χ | χ ^ n = 1} := by
    intro χ _ χ' _ h

    have key : (AddMonoidAlgebra.lift κ κ (Fin t → ℤ)).symm χ.ofConv =
        (AddMonoidAlgebra.lift κ κ (Fin t → ℤ)).symm χ'.ofConv := by
      apply Multiplicative.monoidHom_ext
      apply AddMonoidHom.functions_ext
      intro i x
      suffices hs : (MonoidHom.toAdditiveRight ((AddMonoidAlgebra.lift κ κ (Fin t → ℤ)).symm χ.ofConv)).comp
            (AddMonoidHom.single (fun _ : Fin t => ℤ) i) =
          (MonoidHom.toAdditiveRight ((AddMonoidAlgebra.lift κ κ (Fin t → ℤ)).symm χ'.ofConv)).comp
            (AddMonoidHom.single (fun _ : Fin t => ℤ) i) by
        have := congrArg (fun f => f x) hs
        simpa using this
      apply AddMonoidHom.ext_int
      change Additive.ofMul (χ.ofConv (AddMonoidAlgebra.single (Pi.single i 1) 1)) =
        Additive.ofMul (χ'.ofConv (AddMonoidAlgebra.single (Pi.single i 1) 1))
      exact congrArg Additive.ofMul (congrFun h i)
    apply WithConv.ofConv_injective
    exact (AddMonoidAlgebra.lift κ κ (Fin t → ℤ)).symm.injective key
  exact Set.Finite.of_finite_image ((Set.Finite.pi (fun _ => hroots)).subset himage) hinj

end S_AddMonoidAlgebra_finite_setOf_withConv_algHom_pow_eq_one
end P2MW

-- merged from Theorems/Thm_AddMonoidAlgebra_finite_setOf_withConv_algHom_pow_eq_one.lean
section
set_option autoImplicit false

universe u

theorem AddMonoidAlgebra.finite_setOf_withConv_algHom_pow_eq_one
    (κ : Type u) [CommRing κ] [IsDomain κ] (t n : ℕ) (hn : 0 < n) :
    {χ : WithConv (AddMonoidAlgebra κ (Fin t → ℤ) →ₐ[κ] κ) | χ ^ n = 1}.Finite := by p2m_exact_reverting @_root_.P2MW.S_AddMonoidAlgebra_finite_setOf_withConv_algHom_pow_eq_one.solution

end
