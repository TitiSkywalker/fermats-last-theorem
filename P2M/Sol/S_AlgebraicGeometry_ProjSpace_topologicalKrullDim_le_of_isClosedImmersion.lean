import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.KrullDimension.Polynomial
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.FinitePresentation
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Functor
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Proper
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.Order.Category.BddLat
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.NonZeroDivisors
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.MvPolynomial.Ideal
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicGeometry_ProjSpace
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_ProjSpace_topologicalKrullDim_le_of_isClosedImmersion

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry MvPolynomial

attribute [local instance] MvPolynomial.gradedAlgebra

namespace DIMPROJSOL

open TopologicalSpace Order

theorem topologicalKrullDim_le_of_iSup_eq_top {X : Type u} [TopologicalSpace X] {ι : Type*}
    (U : ι → Opens X) (hU : iSup U = ⊤) (N : WithBot ℕ∞)
    (hN : ∀ i, topologicalKrullDim (U i) ≤ N) : topologicalKrullDim X ≤ N := by
  unfold topologicalKrullDim
  rw [krullDim_eq_iSup_coheight, iSup_le_iff]
  intro Z
  obtain ⟨x, hx⟩ := Z.2.nonempty
  have hxU : x ∈ iSup U := by rw [hU]; trivial
  obtain ⟨i, hi⟩ := Opens.mem_iSup.1 hxU
  have hf : Topology.IsOpenEmbedding (Subtype.val : U i → X) := (U i).2.isOpenEmbedding_subtypeVal
  let e := IrreducibleCloseds.orderIsoOfIsOpenEmbedding _ hf
  let Z' : IrreducibleCloseds (U i) := e.symm ⟨Z, ⟨⟨x, hi⟩, hx⟩⟩
  have hZ : IrreducibleCloseds.map Subtype.val hf.continuous Z' = Z :=
    congr_arg Subtype.val (e.apply_symm_apply ⟨Z, ⟨⟨x, hi⟩, hx⟩⟩)
  calc (coheight Z : WithBot ℕ∞) = coheight (IrreducibleCloseds.map Subtype.val hf.continuous Z') := by rw [hZ]
    _ = coheight Z' := by rw [hf.coheight_map]
    _ ≤ krullDim (IrreducibleCloseds (U i)) := coheight_le_krullDim _
    _ ≤ N := hN i

variable (k : Type u) [Field k] (n : ℕ)

local notation "𝒜" => MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k

theorem ringKrullDim_away_le (i : Fin (n + 1)) :
    ringKrullDim (HomogeneousLocalization.Away 𝒜 (X i)) ≤ n := by
  classical
  let g : MvPolynomial {j : Fin (n + 1) // j ≠ i} k →ₐ[k] HomogeneousLocalization.Away 𝒜 (X i) :=
    MvPolynomial.aeval fun j => ProjSpace.ratio k n i j.1
  have hg : Function.Surjective g := by
    rw [← AlgHom.range_eq_top, ← Algebra.adjoin_range_eq_range_aeval, eq_top_iff,
      ← ProjSpace.adjoin_range_ratio k n i]
    refine Algebra.adjoin_le ?_
    intro x hx
    obtain ⟨j, rfl⟩ := hx
    by_cases hj : j = i
    · subst hj; rw [ProjSpace.ratio_self k n j]; exact Subalgebra.one_mem _
    · exact Algebra.subset_adjoin ⟨⟨j, hj⟩, rfl⟩
  refine (ringKrullDim_le_of_surjective g.toRingHom hg).trans ?_
  rw [MvPolynomial.ringKrullDim_of_isNoetherianRing, ringKrullDim_eq_zero_of_field, zero_add,
    Nat.card_eq_fintype_card, Fintype.card_subtype_compl, Fintype.card_fin, Fintype.card_unique]
  simp

theorem topologicalKrullDim_basicOpen_le (i : Fin (n + 1)) :
    topologicalKrullDim (Proj.basicOpen 𝒜 (X i)) ≤ n := by
  have e := (Proj.basicOpenIsoSpec 𝒜 (X i) (ProjSpace.X_mem_one k n i) one_pos).hom.homeomorph
  change topologicalKrullDim (Proj.basicOpen 𝒜 (X i) : Scheme.{u}) ≤ n
  rw [IsHomeomorph.topologicalKrullDim_eq _ e.isHomeomorph]
  change topologicalKrullDim (PrimeSpectrum (HomogeneousLocalization.Away 𝒜 (X i))) ≤ n
  rw [PrimeSpectrum.topologicalKrullDim_eq_ringKrullDim]
  exact ringKrullDim_away_le k n i

theorem iSup_basicOpen_X : (⨆ i : Fin (n + 1), Proj.basicOpen 𝒜 (X i)) = ⊤ := by
  have h1 := (ProjSpace.affineOpenCover k n).openCover.iSup_opensRange
  simp only [ProjSpace.affineOpenCover_f] at h1
  calc (⨆ i : Fin (n + 1), Proj.basicOpen 𝒜 (X i))
      = ⨆ i : Fin (n + 1), (Proj.awayι 𝒜 (X i) (ProjSpace.X_mem_one k n i) one_pos).opensRange :=
        iSup_congr fun i => (Proj.opensRange_awayι _ _ _ _).symm
    _ = ⊤ := h1

theorem topologicalKrullDim_proj_le : topologicalKrullDim (Proj 𝒜) ≤ n :=
  topologicalKrullDim_le_of_iSup_eq_top (fun i : Fin (n + 1) => Proj.basicOpen 𝒜 (X i))
    (iSup_basicOpen_X k n) n (topologicalKrullDim_basicOpen_le k n)

end DIMPROJSOL

open DIMPROJSOL in

theorem solution
    {k : Type u} [Field k] {n : ℕ} {Z : Scheme.{u}}
    (ι : Z ⟶ Proj (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k)) [IsClosedImmersion ι] :
    topologicalKrullDim Z ≤ n :=
  (Topology.IsInducing.topologicalKrullDim_le ι.isClosedEmbedding.isInducing).trans (topologicalKrullDim_proj_le k n)

end S_AlgebraicGeometry_ProjSpace_topologicalKrullDim_le_of_isClosedImmersion
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_ProjSpace_topologicalKrullDim_le_of_isClosedImmersion.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry MvPolynomial

attribute [local instance] MvPolynomial.gradedAlgebra

theorem AlgebraicGeometry.ProjSpace.topologicalKrullDim_le_of_isClosedImmersion
    {k : Type u} [Field k] {n : ℕ} {Z : Scheme.{u}}
    (ι : Z ⟶ Proj (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) k)) [IsClosedImmersion ι] :
    topologicalKrullDim Z ≤ n := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_ProjSpace_topologicalKrullDim_le_of_isClosedImmersion.solution

end
