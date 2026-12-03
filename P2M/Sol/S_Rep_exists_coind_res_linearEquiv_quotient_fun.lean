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
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Algebra.Lie.Basic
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
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.Projective.Preserves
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
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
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

namespace P2MW.S_Rep_exists_coind_res_linearEquiv_quotient_fun

set_option autoImplicit false
set_option maxHeartbeats 1600000

universe u

open CategoryTheory

theorem solution {k S : Type u} [CommRing k] [Group S] (S'' : Subgroup S) [S''.Normal] (N : Rep.{u} k S) :
    ∃ e : Rep.coind S''.subtype (Rep.res S''.subtype N) ≃ₗ[k] (S ⧸ S'' → N),
      ∀ (s : S) (f : Rep.coind S''.subtype (Rep.res S''.subtype N)) (q : S ⧸ S''),
        e ((Rep.coind S''.subtype (Rep.res S''.subtype N)).ρ s f) q = N.ρ s (e f (q * (s : S ⧸ S''))) := by
  classical

  have hwd : ∀ (f : Rep.coind S''.subtype (Rep.res S''.subtype N)) (x y : S), (x : S ⧸ S'') = y →
      N.ρ x⁻¹ ((f : S → N) x) = N.ρ y⁻¹ ((f : S → N) y) := by
    intro f x y hxy

    have ht : x⁻¹ * y ∈ S'' := QuotientGroup.eq.1 hxy
    have hconj : x * (x⁻¹ * y) * x⁻¹ ∈ S'' := Subgroup.Normal.conj_mem inferInstance _ ht x
    have e1 : y = (x * (x⁻¹ * y) * x⁻¹) * x := by group
    have := f.2 ⟨x * (x⁻¹ * y) * x⁻¹, hconj⟩ x
    rw [Subgroup.coe_subtype] at this

    have e2 : (f : S → N) y = N.ρ (x * (x⁻¹ * y) * x⁻¹) ((f : S → N) x) := by
      conv_lhs => rw [e1]
      exact this
    rw [e2, ← Module.End.mul_apply, ← map_mul]
    congr 1
    group
  let Φ : Rep.coind S''.subtype (Rep.res S''.subtype N) →ₗ[k] (S ⧸ S'' → N) :=
    { toFun := fun f q => Quotient.liftOn' q (fun x => N.ρ x⁻¹ ((f : S → N) x))
        (fun x y hxy => hwd f x y (Quotient.sound' hxy))
      map_add' := fun f g => by
        funext q
        induction q using QuotientGroup.induction_on with | _ x =>
        show N.ρ x⁻¹ ((f : S → N) x + (g : S → N) x) = N.ρ x⁻¹ ((f : S → N) x) + N.ρ x⁻¹ ((g : S → N) x)
        rw [map_add]
      map_smul' := fun c f => by
        funext q
        induction q using QuotientGroup.induction_on with | _ x =>
        show N.ρ x⁻¹ (c • (f : S → N) x) = c • N.ρ x⁻¹ ((f : S → N) x)
        rw [map_smul] }
  have Φ_apply : ∀ (f : Rep.coind S''.subtype (Rep.res S''.subtype N)) (x : S),
      Φ f (x : S ⧸ S'') = N.ρ x⁻¹ ((f : S → N) x) := fun _ _ => rfl

  let Ψ : (S ⧸ S'' → N) →ₗ[k] Rep.coind S''.subtype (Rep.res S''.subtype N) :=
    { toFun := fun F => ⟨fun x => N.ρ x (F (x : S ⧸ S'')), fun s x => by
        show N.ρ ((s : S) * x) (F (((s : S) * x : S) : S ⧸ S'')) = N.ρ (s : S) (N.ρ x (F (x : S ⧸ S'')))
        rw [map_mul, Module.End.mul_apply]
        congr 2
        rw [QuotientGroup.mk_mul, (QuotientGroup.eq_one_iff (s : S)).2 s.2, one_mul]⟩
      map_add' := fun F F' => by
        apply Subtype.ext; funext x
        show N.ρ x (F x + F' x) = N.ρ x (F x) + N.ρ x (F' x)
        rw [map_add]
      map_smul' := fun c F => by
        apply Subtype.ext; funext x
        show N.ρ x (c • F x) = c • N.ρ x (F x)
        rw [map_smul] }
  have Ψ_apply : ∀ (F : S ⧸ S'' → N) (x : S), ((Ψ F : Rep.coind S''.subtype (Rep.res S''.subtype N)) : S → N) x
      = N.ρ x (F (x : S ⧸ S'')) := fun _ _ => rfl
  have h1 : ∀ f, Ψ (Φ f) = f := fun f => by
    apply Subtype.ext; funext x
    rw [Ψ_apply, Φ_apply, ← Module.End.mul_apply, ← map_mul, mul_inv_cancel, map_one, Module.End.one_apply]
  have h2 : ∀ F, Φ (Ψ F) = F := fun F => by
    funext q
    induction q using QuotientGroup.induction_on with | _ x =>
    rw [Φ_apply, Ψ_apply, ← Module.End.mul_apply, ← map_mul, inv_mul_cancel, map_one, Module.End.one_apply]
  refine ⟨LinearEquiv.ofLinear Φ Ψ (LinearMap.ext h2) (LinearMap.ext h1), fun s f q => ?_⟩
  induction q using QuotientGroup.induction_on with | _ x =>
  show Φ ((Rep.coind S''.subtype (Rep.res S''.subtype N)).ρ s f) (x : S ⧸ S'') = N.ρ s (Φ f ((x : S ⧸ S'') * (s : S ⧸ S'')))
  rw [← QuotientGroup.mk_mul, Φ_apply, Φ_apply]
  show N.ρ x⁻¹ ((f : S → N) (x * s)) = N.ρ s (N.ρ (x * s)⁻¹ ((f : S → N) (x * s)))
  rw [← Module.End.mul_apply, ← map_mul, mul_inv_rev, mul_inv_cancel_left]

end S_Rep_exists_coind_res_linearEquiv_quotient_fun
end P2MW

-- merged from Theorems/Thm_Rep_exists_coind_res_linearEquiv_quotient_fun.lean
section
set_option autoImplicit false

universe u

open CategoryTheory
theorem Rep.exists_coind_res_linearEquiv_quotient_fun {k S : Type u} [CommRing k] [Group S] (S'' : Subgroup S) [S''.Normal] (N : Rep.{u} k S) :
    ∃ e : Rep.coind S''.subtype (Rep.res S''.subtype N) ≃ₗ[k] (S ⧸ S'' → N),
      ∀ (s : S) (f : Rep.coind S''.subtype (Rep.res S''.subtype N)) (q : S ⧸ S''),
        e ((Rep.coind S''.subtype (Rep.res S''.subtype N)).ρ s f) q = N.ρ s (e f (q * (s : S ⧸ S''))) := by p2m_exact_reverting @_root_.P2MW.S_Rep_exists_coind_res_linearEquiv_quotient_fun.solution

end
