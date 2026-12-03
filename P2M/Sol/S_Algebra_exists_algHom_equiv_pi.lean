import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Data.Finset.CastCard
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
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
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

namespace P2MW.S_Algebra_exists_algHom_equiv_pi

set_option autoImplicit false
set_option maxHeartbeats 1600000

open scoped TensorProduct
open Algebra.TensorProduct

universe u

namespace TensorAlg

variable (A : Type u) [CommRing A]

theorem bijective_comp_includeLeft_includeRight
    (H₁ : Type u) [CommRing H₁] [Algebra A H₁] (H₂ : Type u) [CommRing H₂] [Algebra A H₂]
    (T : Type u) [CommRing T] [Algebra A T] :
    Function.Bijective (fun f : H₁ ⊗[A] H₂ →ₐ[A] T => (f.comp includeLeft, f.comp includeRight)) := by
  constructor
  · intro f g h
    simp only [Prod.mk.injEq] at h
    exact Algebra.TensorProduct.ext' fun a b => by
      have h1 := congrArg (fun φ : H₁ →ₐ[A] T => φ a) h.1
      have h2 := congrArg (fun φ : H₂ →ₐ[A] T => φ b) h.2
      simp only [AlgHom.coe_comp, Function.comp_apply, includeLeft_apply, includeRight_apply] at h1 h2
      rw [show a ⊗ₜ[A] b = (a ⊗ₜ[A] (1 : H₂)) * ((1 : H₁) ⊗ₜ[A] b) by simp, map_mul, map_mul, h1, h2]
  · rintro ⟨f₁, f₂⟩
    exact ⟨Algebra.TensorProduct.lift f₁ f₂ fun _ _ => .all _ _, by simp [lift_comp_includeLeft, lift_comp_includeRight']⟩

end TensorAlg

theorem solution
    (A : Type u) [CommRing A] (ι : Type) [Finite ι]
    (H : ι → Type u) [∀ i, CommRing (H i)] [∀ i, Algebra A (H i)]
    [∀ i, Module.Finite A (H i)] [∀ i, Module.Free A (H i)] :
    ∃ (W : Type u) (_ : CommRing W) (_ : Algebra A W),
      Module.Finite A W ∧ Module.Free A W ∧
      ∃ e : ∀ (T : Type u) [CommRing T] [Algebra A T], (W →ₐ[A] T) ≃ (∀ i, H i →ₐ[A] T),
        ∀ (T T' : Type u) [CommRing T] [Algebra A T] [CommRing T'] [Algebra A T'] (u : T →ₐ[A] T')
          (f : W →ₐ[A] T),
          e T' (u.comp f) = fun i => u.comp (e T f i) := by
  induction ι using Finite.induction_empty_option with
  | of_equiv eqv ih =>
    rename_i α β _
    obtain ⟨W, i1, i2, hfin, hfree, e, hnat⟩ := @ih (fun a => H (eqv a)) (fun a => inferInstance)
      (fun a => inferInstance) (fun a => inferInstance) (fun a => inferInstance)
    refine ⟨W, i1, i2, hfin, hfree, fun T _ _ => (e T).trans (Equiv.piCongrLeft (fun b => H b →ₐ[A] T) eqv), ?_⟩
    intro T T' _ _ _ _ u f
    funext b
    obtain ⟨a, rfl⟩ := eqv.surjective b
    simp only [Equiv.trans_apply]
    rw [Equiv.piCongrLeft_apply_apply, Equiv.piCongrLeft_apply_apply, hnat]
  | h_empty =>
    refine ⟨A, inferInstance, inferInstance, inferInstance, inferInstance,
      fun T _ _ => ⟨fun _ i => PEmpty.elim i, fun _ => Algebra.ofId A T,
        fun f => Subsingleton.elim _ _, fun g => funext fun i => PEmpty.elim i⟩, ?_⟩
    intro T T' _ _ _ _ u f; funext i; exact PEmpty.elim i
  | h_option ih =>
    rename_i α _
    obtain ⟨W₀, i1, i2, hfin, hfree, e₀, hnat₀⟩ := @ih (fun a => H (some a)) (fun a => inferInstance)
      (fun a => inferInstance) (fun a => inferInstance) (fun a => inferInstance)
    haveI := hfin; haveI := hfree
    refine ⟨W₀ ⊗[A] H none, inferInstance, inferInstance, inferInstance, inferInstance,
      fun T _ _ => (Equiv.ofBijective _ (TensorAlg.bijective_comp_includeLeft_includeRight A W₀ (H none) T)).trans
        (((e₀ T).prodCongr (Equiv.refl _)).trans
          ((Equiv.prodComm _ _).trans (Equiv.piOptionEquivProd (β := fun o => H o →ₐ[A] T)).symm)), ?_⟩
    intro T T' _ _ _ _ u f
    funext o
    cases o with
    | none => rfl
    | some a =>
      simp only [Equiv.trans_apply, Equiv.ofBijective_apply, Equiv.prodCongr_apply, Prod.map,
        Equiv.refl_apply, Equiv.prodComm_apply, Prod.swap, Equiv.piOptionEquivProd, Equiv.coe_fn_symm_mk]
      exact congrFun (hnat₀ T T' u (f.comp includeLeft)) a

end S_Algebra_exists_algHom_equiv_pi
end P2MW

-- merged from Theorems/Thm_Algebra_exists_algHom_equiv_pi.lean
section
set_option autoImplicit false

open scoped TensorProduct

universe u

theorem Algebra.exists_algHom_equiv_pi
    (A : Type u) [CommRing A] (ι : Type) [Finite ι]
    (H : ι → Type u) [∀ i, CommRing (H i)] [∀ i, Algebra A (H i)]
    [∀ i, Module.Finite A (H i)] [∀ i, Module.Free A (H i)] :
    ∃ (W : Type u) (_ : CommRing W) (_ : Algebra A W),
      Module.Finite A W ∧ Module.Free A W ∧
      ∃ e : ∀ (T : Type u) [CommRing T] [Algebra A T], (W →ₐ[A] T) ≃ (∀ i, H i →ₐ[A] T),
        ∀ (T T' : Type u) [CommRing T] [Algebra A T] [CommRing T'] [Algebra A T'] (u : T →ₐ[A] T')
          (f : W →ₐ[A] T),
          e T' (u.comp f) = fun i => u.comp (e T f i) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_exists_algHom_equiv_pi.solution

end
