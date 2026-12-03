import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.HopfAlgebra.TensorProduct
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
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
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.TensorProduct
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Radical.Basic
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

namespace P2MW.S_Algebra_nonempty_algHom_tensorProduct_adjoin_equiv_subtype_apply_eq

set_option autoImplicit false

open scoped TensorProduct

theorem solution
    {A : Type*} [CommRing A] {B : Type*} [CommRing B] [Algebra A B] (a : B)
    (F : Type*) [CommRing F] [Algebra (Algebra.adjoin A ({a} : Set B)) F]
    (T : Type*) [CommRing T] [Algebra A T] [Algebra F T] [Algebra (Algebra.adjoin A ({a} : Set B)) T]
    [IsScalarTower (Algebra.adjoin A ({a} : Set B)) F T] [IsScalarTower A (Algebra.adjoin A ({a} : Set B)) T] :
    Nonempty ((F ⊗[Algebra.adjoin A ({a} : Set B)] B →ₐ[F] T) ≃
      {φ : B →ₐ[A] T // φ a = algebraMap (Algebra.adjoin A ({a} : Set B)) T ⟨a, Algebra.self_mem_adjoin_singleton A a⟩}) := by
  classical
  set S : Subalgebra A B := Algebra.adjoin A ({a} : Set B) with hS
  have haS : a ∈ S := Algebra.self_mem_adjoin_singleton A a

  have key : ∀ φ : B →ₐ[A] T, φ a = algebraMap S T ⟨a, haS⟩ →
      ∀ s : S, φ (s : B) = algebraMap S T s := by
    intro φ hφ s
    obtain ⟨p, hp⟩ : ∃ p : Polynomial A, Polynomial.aeval a p = (s : B) := by
      have : (s : B) ∈ (Polynomial.aeval a : Polynomial A →ₐ[A] B).range := by
        rw [← Algebra.adjoin_singleton_eq_range_aeval]; exact s.2
      exact (AlgHom.mem_range _).mp this
    have hs : s = Polynomial.aeval (⟨a, haS⟩ : S) p := by
      apply Subtype.ext
      change (s : B) = S.val (Polynomial.aeval (⟨a, haS⟩ : S) p)
      rw [← Polynomial.aeval_algHom_apply, ← hp]
      rfl
    calc φ (s : B) = φ (Polynomial.aeval a p) := by rw [hp]
      _ = Polynomial.aeval (φ a) p := (Polynomial.aeval_algHom_apply φ a p).symm
      _ = Polynomial.aeval ((IsScalarTower.toAlgHom A S T) ⟨a, haS⟩) p := by rw [hφ]; rfl
      _ = IsScalarTower.toAlgHom A S T (Polynomial.aeval (⟨a, haS⟩ : S) p) :=
          Polynomial.aeval_algHom_apply _ _ _
      _ = algebraMap S T s := by rw [← hs]; rfl

  let toS : {φ : B →ₐ[A] T // φ a = algebraMap S T ⟨a, haS⟩} → (B →ₐ[S] T) := fun φ =>
    { toRingHom := φ.1.toRingHom
      commutes' := fun s => key φ.1 φ.2 s }
  have htoS : ∀ φ b, toS φ b = φ.1 b := fun φ b => rfl

  have e1 : algebraMap S (F ⊗[S] B) ⟨a, haS⟩ = (1 : F) ⊗ₜ[S] a := by
    rw [Algebra.algebraMap_eq_smul_one, Algebra.TensorProduct.one_def, ← TensorProduct.tmul_smul,
      Algebra.smul_def, mul_one]
    rfl
  refine ⟨{ toFun := fun g => ⟨((g.restrictScalars S).comp
              (Algebra.TensorProduct.includeRight (R := S) (A := F) (B := B))).restrictScalars A, ?h1⟩
            invFun := fun φ => Algebra.TensorProduct.lift (Algebra.ofId F T) (toS φ) (fun _ _ => Commute.all _ _)
            left_inv := ?h2
            right_inv := ?h3 }⟩
  case h1 =>
    show g ((1 : F) ⊗ₜ[S] a) = algebraMap S T ⟨a, haS⟩
    rw [← e1]
    exact (g.restrictScalars S).commutes ⟨a, haS⟩
  case h2 =>
    intro g
    apply Algebra.TensorProduct.ext'
    intro f b
    simp only [Algebra.TensorProduct.lift_tmul, Algebra.ofId_apply, htoS, AlgHom.coe_restrictScalars', AlgHom.coe_comp,
      Function.comp_apply, Algebra.TensorProduct.includeRight_apply]
    have : (f ⊗ₜ[S] b : F ⊗[S] B) = f • ((1 : F) ⊗ₜ[S] b) := by
      rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one]
    rw [this, map_smul, Algebra.smul_def]
  case h3 =>
    intro φ
    apply Subtype.ext
    apply AlgHom.ext
    intro b
    simp [htoS]

end S_Algebra_nonempty_algHom_tensorProduct_adjoin_equiv_subtype_apply_eq
end P2MW

-- merged from Theorems/Thm_Algebra_nonempty_algHom_tensorProduct_adjoin_equiv_subtype_apply_eq.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem Algebra.nonempty_algHom_tensorProduct_adjoin_equiv_subtype_apply_eq
    {A : Type*} [CommRing A] {B : Type*} [CommRing B] [Algebra A B] (a : B)
    (F : Type*) [CommRing F] [Algebra (Algebra.adjoin A ({a} : Set B)) F]
    (T : Type*) [CommRing T] [Algebra A T] [Algebra F T] [Algebra (Algebra.adjoin A ({a} : Set B)) T]
    [IsScalarTower (Algebra.adjoin A ({a} : Set B)) F T] [IsScalarTower A (Algebra.adjoin A ({a} : Set B)) T] :
    Nonempty ((F ⊗[Algebra.adjoin A ({a} : Set B)] B →ₐ[F] T) ≃
      {φ : B →ₐ[A] T // φ a = algebraMap (Algebra.adjoin A ({a} : Set B)) T ⟨a, Algebra.self_mem_adjoin_singleton A a⟩}) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_nonempty_algHom_tensorProduct_adjoin_equiv_subtype_apply_eq.solution

end
