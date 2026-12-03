import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.GroupLike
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.AdicCompletion.Topology
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.TensorProduct
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Domain
import Mathlib.RingTheory.MvPowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_MvFormalGroup_BasicV2
import Definitions.Def_MvFormalGroup_PointsV2
import P2M.Util
namespace P2MW.S_MvFormalGroup_counit_apply_eq_zero_of_comul_eq_adicEval

set_option autoImplicit false

open scoped TensorProduct
open MvPowerSeries

universe u v

namespace MvFormalGroup
p2m_export "MvFormalGroup" "map toPowerSeries adicEval map_adicEval Points Points.val_add"
namespace EPS0
p2m_open "MvFormalGroup"

open scoped TensorProduct
open MvPowerSeries

variable {𝓞 : Type*} [CommRing 𝓞] {R : Type*} [CommRing R] [Bialgebra 𝓞 R]

private noncomputable def ψ : R ⊗[𝓞] R →ₐ[𝓞] R :=
  (Algebra.TensorProduct.lid 𝓞 R).toAlgHom.comp
    (Algebra.TensorProduct.map (Bialgebra.counitAlgHom 𝓞 R) (AlgHom.id 𝓞 R))

private theorem ψ_tmul (a b : R) : ψ (a ⊗ₜ[𝓞] b) = Coalgebra.counit (R := 𝓞) a • b := by
  simp [ψ]

private theorem ψ_comul (r : R) : ψ (Coalgebra.comul (R := 𝓞) r) = r := by
  have h : ∀ t : R ⊗[𝓞] R, ψ t =
      Algebra.TensorProduct.lid 𝓞 R ((Coalgebra.counit (R := 𝓞) (A := R)).rTensor R t) := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | tmul a b => rw [ψ_tmul, LinearMap.rTensor_tmul, Algebra.TensorProduct.lid_tmul]
    | add s t hs ht => rw [map_add, hs, ht, map_add, map_add]
  rw [h, Coalgebra.rTensor_counit_comul, Algebra.TensorProduct.lid_tmul, one_smul]

private theorem map_span_natCast_le_radical {A B : Type*} [CommRing A] [CommRing B] [Algebra 𝓞 A]
    [Algebra 𝓞 B] (φ : A →ₐ[𝓞] B) (p : ℕ) :
    ∀ s ∈ Ideal.span {(p : A)}, φ s ∈ (Ideal.span {(p : B)}).radical := by
  intro s hs
  obtain ⟨t, rfl⟩ := Ideal.mem_span_singleton'.mp hs
  refine Ideal.le_radical ?_
  rw [map_mul, map_natCast]
  exact Ideal.mul_mem_left _ _ (Ideal.mem_span_singleton_self _)

private theorem map_mem_radical_span_natCast {A B : Type*} [CommRing A] [CommRing B] [Algebra 𝓞 A]
    [Algebra 𝓞 B] (φ : A →ₐ[𝓞] B) (p : ℕ) {s : A} (hs : s ∈ (Ideal.span {(p : A)}).radical) :
    φ s ∈ (Ideal.span {(p : B)}).radical := by
  obtain ⟨k, hk⟩ := hs
  obtain ⟨t, ht⟩ := Ideal.mem_span_singleton'.mp hk
  refine ⟨k, ?_⟩
  rw [← map_pow, ← ht, map_mul, map_natCast]
  exact Ideal.mul_mem_left _ _ (Ideal.mem_span_singleton_self _)

end MvFormalGroup.EPS0

theorem solution
    {𝓞 : Type u} [CommRing 𝓞] (p : ℕ) [IsAdicComplete (Ideal.span {(p : 𝓞)}) 𝓞]
    {d : ℕ} (F : MvFormalGroup d 𝓞)
    (R : Type v) [CommRing R] [Bialgebra 𝓞 R]
    [IsAdicComplete (Ideal.span {(p : R)}) R] [IsAdicComplete (Ideal.span {(p : R ⊗[𝓞] R)}) (R ⊗[𝓞] R)]
    (x : Fin d → R) (hx : ∀ i, x i ∈ (Ideal.span {(p : R)}).radical)
    (hΔ : ∀ i, Coalgebra.comul (R := 𝓞) (x i) =
      MvFormalGroup.adicEval (Ideal.span {(p : R ⊗[𝓞] R)})
        (Sum.elim (fun j => x j ⊗ₜ[𝓞] (1 : R)) (fun j => (1 : R) ⊗ₜ[𝓞] x j))
        (F.toPowerSeries i)) :
    ∀ i, Coalgebra.counit (R := 𝓞) (x i) = 0 := by
  classical
  intro i₀

  let ε : R →ₐ[𝓞] 𝓞 := Bialgebra.counitAlgHom 𝓞 R
  have hε : ∀ r, ε r = Coalgebra.counit (R := 𝓞) r := fun r => rfl
  let J₂ : Ideal (R ⊗[𝓞] R) := Ideal.span {(p : R ⊗[𝓞] R)}
  let J₁ : Ideal R := Ideal.span {(p : R)}
  let J₀ : Ideal 𝓞 := Ideal.span {(p : 𝓞)}

  have hx₂ : ∀ s, Sum.elim (fun j => x j ⊗ₜ[𝓞] (1 : R)) (fun j => (1 : R) ⊗ₜ[𝓞] x j) s ∈ J₂.radical := by
    rintro (j | j)
    · have h := MvFormalGroup.EPS0.map_mem_radical_span_natCast
        (Algebra.TensorProduct.includeLeft : R →ₐ[𝓞] R ⊗[𝓞] R) p (hx j)
      rwa [Algebra.TensorProduct.includeLeft_apply] at h
    · have h := MvFormalGroup.EPS0.map_mem_radical_span_natCast
        (Algebra.TensorProduct.includeRight : R →ₐ[𝓞] R ⊗[𝓞] R) p (hx j)
      rwa [Algebra.TensorProduct.includeRight_apply] at h

  let c : Fin d → 𝓞 := fun j => ε (x j)
  have hc : ∀ j, c j ∈ J₀.radical := fun j =>
    MvFormalGroup.EPS0.map_mem_radical_span_natCast ε p (hx j)
  have step1 : ∀ i, x i = MvFormalGroup.adicEval J₁
      (Sum.elim (fun j => algebraMap 𝓞 R (c j)) x) (F.toPowerSeries i) := by
    intro i
    have h := congrArg MvFormalGroup.EPS0.ψ (hΔ i)
    rw [MvFormalGroup.EPS0.ψ_comul,
      MvFormalGroup.map_adicEval J₂ J₁ MvFormalGroup.EPS0.ψ ⟨{(p : R ⊗[𝓞] R)}, by simp [J₂]⟩
        (MvFormalGroup.EPS0.map_span_natCast_le_radical _ p) hx₂] at h
    convert h using 2
    funext s
    rcases s with j | j
    · simp only [Sum.elim_inl]
      rw [MvFormalGroup.EPS0.ψ_tmul, Algebra.smul_def, mul_one]
      rfl
    · simp only [Sum.elim_inr]
      rw [MvFormalGroup.EPS0.ψ_tmul, Bialgebra.counit_one, one_smul]

  have hx₁ : ∀ s, Sum.elim (fun j => algebraMap 𝓞 R (c j)) x s ∈ J₁.radical := by
    rintro (j | j)
    · exact MvFormalGroup.EPS0.map_mem_radical_span_natCast (Algebra.ofId 𝓞 R) p (hc j)
    · exact hx j
  have step2 : ∀ i, c i = MvFormalGroup.adicEval J₀ (Sum.elim c c) (F.toPowerSeries i) := by
    intro i
    have h := congrArg ε (step1 i)
    rw [MvFormalGroup.map_adicEval J₁ J₀ ε ⟨{(p : R)}, by simp [J₁]⟩
        (MvFormalGroup.EPS0.map_span_natCast_le_radical _ p) hx₁] at h
    convert h using 2
    funext s
    rcases s with j | j
    · simp only [Sum.elim_inl]
      rw [AlgHom.commutes]
      rfl
    · rfl

  let P : MvFormalGroup.Points F 𝓞 J₀ := ⟨c, hc⟩
  have hP : P = P + P := by
    ext i
    rw [MvFormalGroup.Points.val_add]
    exact step2 i
  have hP0 : P = 0 := add_left_cancel (a := P) (by rw [add_zero]; exact hP.symm)
  have : c i₀ = 0 := by
    have h := congrArg (fun Q : MvFormalGroup.Points F 𝓞 J₀ => Q.val i₀) hP0
    exact h
  exact this
