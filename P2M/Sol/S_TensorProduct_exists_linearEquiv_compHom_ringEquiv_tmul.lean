import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.ChangeOfRings
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.TensorProduct
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Colimits
import Mathlib.Algebra.Category.ModuleCat.Limits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.TensorProduct
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_TensorProduct_exists_linearEquiv_compHom_ringEquiv_tmul

set_option autoImplicit false

open scoped TensorProduct

namespace TensorAlongRingEquiv

theorem finite_iff_and_finrank_eq {k κ : Type} [Field k] [Field κ] (e : k ≃+* κ)
    (H : Type) [AddCommGroup H] [Module κ H] :
    letI : Module k H := Module.compHom H e.toRingHom
    (Module.Finite k H ↔ Module.Finite κ H) ∧ Module.finrank k H = Module.finrank κ H := by
  letI ik : Module k H := Module.compHom H e.toRingHom

  have hke : ∀ (c : k) (x : H), (e c) • x = c • x := fun c x => rfl
  have hek : ∀ (c : κ) (x : H), (e.symm c) • x = c • x := by
    intro c x; show e (e.symm c) • x = c • x; rw [e.apply_symm_apply]
  have h1 : Module.Finite k H ↔ Module.Finite κ H := by
    constructor
    · intro hk
      haveI := hk
      exact Module.Finite.of_basis ((Module.finBasis k H).mapCoeffs e hke)
    · intro hκ
      haveI := hκ
      exact Module.Finite.of_basis ((Module.finBasis κ H).mapCoeffs e.symm hek)
  refine ⟨h1, ?_⟩
  by_cases hκ : Module.Finite κ H
  · haveI := hκ
    rw [Module.finrank_eq_card_basis ((Module.finBasis κ H).mapCoeffs e.symm hek), Fintype.card_fin]
  · rw [Module.finrank_of_not_finite hκ, Module.finrank_of_not_finite (fun h => hκ (h1.1 h))]

end TensorAlongRingEquiv

theorem solution
    {k κ : Type} [Field k] [Field κ] (e : k ≃+* κ)
    (V : Type) [AddCommGroup V] [Module k V] (H : Type) [AddCommGroup H] [Module κ H] :
    letI : Module κ V := Module.compHom V (e.symm : κ ≃+* k).toRingHom
    letI : Module k H := Module.compHom H e.toRingHom
    letI : Module k (V ⊗[κ] H) := Module.compHom (V ⊗[κ] H) e.toRingHom
    (Module.Finite k H ↔ Module.Finite κ H) ∧
    Module.finrank k H = Module.finrank κ H ∧
    ∃ Θ : (V ⊗[k] H) ≃ₗ[k] (V ⊗[κ] H),
      (∀ (v : V) (h : H), Θ (v ⊗ₜ[k] h) = v ⊗ₜ[κ] h) ∧
      (∀ (f : V →ₗ[k] V) (f' : V →ₗ[κ] V) (_ : ∀ v, f' v = f v) (g : H →ₗ[κ] H) (g' : H →ₗ[k] H) (_ : ∀ h, g' h = g h)
          (x : V ⊗[k] H),
        Θ (TensorProduct.map f g' x) = TensorProduct.map f' g (Θ x)) := by
  letI iκV : Module κ V := Module.compHom V (e.symm : κ ≃+* k).toRingHom
  letI ikH : Module k H := Module.compHom H e.toRingHom
  letI ikT : Module k (V ⊗[κ] H) := Module.compHom (V ⊗[κ] H) e.toRingHom
  obtain ⟨h1, h2⟩ := TensorAlongRingEquiv.finite_iff_and_finrank_eq e H
  refine ⟨h1, h2, ?_⟩

  have sV : ∀ (c : κ) (v : V), c • v = (e.symm c) • v := fun _ _ => rfl
  have sH : ∀ (a : k) (h : H), a • h = (e a) • h := fun _ _ => rfl
  have sT : ∀ (a : k) (t : V ⊗[κ] H), a • t = (e a) • t := fun _ _ => rfl

  let φ : V →ₗ[k] H →ₗ[k] (V ⊗[κ] H) :=
    LinearMap.mk₂ k (fun (v : V) (h : H) => v ⊗ₜ[κ] h)
      (fun v₁ v₂ h => TensorProduct.add_tmul v₁ v₂ h)
      (fun a v h => by
        rw [sT, TensorProduct.smul_tmul', sV, e.symm_apply_apply])
      (fun v h₁ h₂ => TensorProduct.tmul_add v h₁ h₂)
      (fun a v h => by
        rw [sH, TensorProduct.tmul_smul, sT])
  let Θ₀ : V ⊗[k] H →ₗ[k] V ⊗[κ] H := TensorProduct.lift φ
  have hΘ₀ : ∀ (v : V) (h : H), Θ₀ (v ⊗ₜ[k] h) = v ⊗ₜ[κ] h := fun v h => TensorProduct.lift.tmul v h

  letI iκT : Module κ (V ⊗[k] H) := Module.compHom (V ⊗[k] H) (e.symm : κ ≃+* k).toRingHom
  have sT' : ∀ (c : κ) (t : V ⊗[k] H), c • t = (e.symm c) • t := fun _ _ => rfl
  let ψ : V →ₗ[κ] H →ₗ[κ] (V ⊗[k] H) :=
    LinearMap.mk₂ κ (fun (v : V) (h : H) => v ⊗ₜ[k] h)
      (fun v₁ v₂ h => TensorProduct.add_tmul v₁ v₂ h)
      (fun c v h => by
        rw [sT', TensorProduct.smul_tmul']
        rfl)
      (fun v h₁ h₂ => TensorProduct.tmul_add v h₁ h₂)
      (fun c v h => by
        rw [sT', TensorProduct.smul_tmul', TensorProduct.smul_tmul, sH, e.apply_symm_apply])
  let Ω₀ : V ⊗[κ] H →ₗ[κ] V ⊗[k] H := TensorProduct.lift ψ
  have hΩ₀ : ∀ (v : V) (h : H), Ω₀ (v ⊗ₜ[κ] h) = v ⊗ₜ[k] h := fun v h => TensorProduct.lift.tmul v h

  let Ω : V ⊗[κ] H →ₗ[k] V ⊗[k] H :=
    { toFun := Ω₀
      map_add' := fun x y => Ω₀.map_add x y
      map_smul' := fun a t => by
        show Ω₀ (a • t) = a • Ω₀ t
        rw [sT, Ω₀.map_smul, sT', e.symm_apply_apply] }
  have hΩ : ∀ t, Ω t = Ω₀ t := fun _ => rfl
  have left : ∀ x : V ⊗[k] H, Ω (Θ₀ x) = x := by
    intro x
    induction x using TensorProduct.induction_on with
    | zero => rw [map_zero, map_zero]
    | tmul v h => rw [hΘ₀, hΩ, hΩ₀]
    | add x y hx hy => rw [map_add, map_add, hx, hy]
  have right : ∀ y : V ⊗[κ] H, Θ₀ (Ω y) = y := by
    intro y
    induction y using TensorProduct.induction_on with
    | zero => rw [map_zero, map_zero]
    | tmul v h => rw [hΩ, hΩ₀, hΘ₀]
    | add x y hx hy => rw [map_add, map_add, hx, hy]
  let Θ : (V ⊗[k] H) ≃ₗ[k] (V ⊗[κ] H) :=
    { toLinearMap := Θ₀
      invFun := Ω
      left_inv := left
      right_inv := right }
  have hΘ : ∀ x, Θ x = Θ₀ x := fun _ => rfl
  refine ⟨Θ, fun v h => by rw [hΘ, hΘ₀], ?_⟩
  intro f f' hf g g' hg x
  induction x using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | tmul v h => rw [TensorProduct.map_tmul, hΘ, hΘ₀, hΘ, hΘ₀, TensorProduct.map_tmul, hf, hg]
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]

end S_TensorProduct_exists_linearEquiv_compHom_ringEquiv_tmul
end P2MW

-- merged from Theorems/Thm_TensorProduct_exists_linearEquiv_compHom_ringEquiv_tmul.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem TensorProduct.exists_linearEquiv_compHom_ringEquiv_tmul
    {k κ : Type} [Field k] [Field κ] (e : k ≃+* κ)
    (V : Type) [AddCommGroup V] [Module k V] (H : Type) [AddCommGroup H] [Module κ H] :
    letI : Module κ V := Module.compHom V (e.symm : κ ≃+* k).toRingHom
    letI : Module k H := Module.compHom H e.toRingHom
    letI : Module k (V ⊗[κ] H) := Module.compHom (V ⊗[κ] H) e.toRingHom
    (Module.Finite k H ↔ Module.Finite κ H) ∧
    Module.finrank k H = Module.finrank κ H ∧
    ∃ Θ : (V ⊗[k] H) ≃ₗ[k] (V ⊗[κ] H),
      (∀ (v : V) (h : H), Θ (v ⊗ₜ[k] h) = v ⊗ₜ[κ] h) ∧
      (∀ (f : V →ₗ[k] V) (f' : V →ₗ[κ] V) (_ : ∀ v, f' v = f v) (g : H →ₗ[κ] H) (g' : H →ₗ[k] H) (_ : ∀ h, g' h = g h)
          (x : V ⊗[k] H),
        Θ (TensorProduct.map f g' x) = TensorProduct.map f' g (Θ x)) := by p2m_exact_reverting @_root_.P2MW.S_TensorProduct_exists_linearEquiv_compHom_ringEquiv_tmul.solution

end
