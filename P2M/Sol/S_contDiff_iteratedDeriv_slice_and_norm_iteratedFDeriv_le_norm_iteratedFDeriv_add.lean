import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Archimedean.Real.Hom
import Mathlib.Algebra.Order.Floor.Div
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Archimedean.Hom
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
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
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_contDiff_iteratedDeriv_slice_and_norm_iteratedFDeriv_le_norm_iteratedFDeriv_add

set_option autoImplicit false

open MeasureTheory

namespace SliceDeriv

theorem norm_iteratedFDeriv_iteratedFDeriv {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (f : E → F) (N j : ℕ) (x : E) :
    ‖iteratedFDeriv 𝕜 N (iteratedFDeriv 𝕜 j f) x‖ = ‖iteratedFDeriv 𝕜 (N + j) f x‖ := by
  induction N generalizing j with
  | zero =>
    rw [norm_iteratedFDeriv_zero, Nat.zero_add]
  | succ N ih =>
    have hf : fderiv 𝕜 (iteratedFDeriv 𝕜 j f) =
        (continuousMultilinearCurryLeftEquiv 𝕜 (fun _ : Fin (j + 1) => E) F) ∘ iteratedFDeriv 𝕜 (j + 1) f := by
      funext y
      rw [iteratedFDeriv_succ_eq_comp_left]
      simp
    calc ‖iteratedFDeriv 𝕜 (N + 1) (iteratedFDeriv 𝕜 j f) x‖
        = ‖iteratedFDeriv 𝕜 N (fderiv 𝕜 (iteratedFDeriv 𝕜 j f)) x‖ := norm_iteratedFDeriv_fderiv.symm
      _ = ‖iteratedFDeriv 𝕜 N (iteratedFDeriv 𝕜 (j + 1) f) x‖ := by
          rw [hf, LinearIsometryEquiv.norm_iteratedFDeriv_comp_left]
      _ = ‖iteratedFDeriv 𝕜 (N + (j + 1)) f x‖ := ih (j + 1)
      _ = ‖iteratedFDeriv 𝕜 (N + 1 + j) f x‖ := by
          have key : ∀ a b : ℕ, a = b → ‖iteratedFDeriv 𝕜 a f x‖ = ‖iteratedFDeriv 𝕜 b f x‖ := by
            rintro a b rfl; rfl
          exact key _ _ (by omega)

end SliceDeriv

theorem solution
    {n : ℕ} (Φ : ℝ × (Fin n → ℝ) → ℂ) (hΦ : ContDiff ℝ (⊤ : ℕ∞) Φ) (j : ℕ) (x : ℝ) :
    ContDiff ℝ (⊤ : ℕ∞) (fun y' : Fin n → ℝ => iteratedDeriv j (fun t : ℝ => Φ (t, y')) x) ∧
    ∀ (N : ℕ) (y : Fin n → ℝ),
      ‖iteratedFDeriv ℝ N (fun y' : Fin n → ℝ => iteratedDeriv j (fun t : ℝ => Φ (t, y')) x) y‖ ≤
        ‖iteratedFDeriv ℝ (N + j) Φ (x, y)‖ := by

  let inl : ℝ →L[ℝ] ℝ × (Fin n → ℝ) := ContinuousLinearMap.inl ℝ ℝ (Fin n → ℝ)
  let inr : (Fin n → ℝ) →L[ℝ] ℝ × (Fin n → ℝ) := ContinuousLinearMap.inr ℝ ℝ (Fin n → ℝ)
  let m₀ : Fin j → ℝ × (Fin n → ℝ) := fun _ => ((1 : ℝ), (0 : Fin n → ℝ))
  let ev : ContinuousMultilinearMap ℝ (fun _ : Fin j => ℝ × (Fin n → ℝ)) ℂ →L[ℝ] ℂ :=
    ContinuousMultilinearMap.apply ℝ (fun _ : Fin j => ℝ × (Fin n → ℝ)) ℂ m₀
  have hΦ' : ContDiff ℝ (⊤ : ℕ∞) (iteratedFDeriv ℝ j Φ) :=
    hΦ.iteratedFDeriv_right (m := (⊤ : ℕ∞)) (by exact_mod_cast le_top)

  have hslice : (fun y' : Fin n → ℝ => iteratedDeriv j (fun t : ℝ => Φ (t, y')) x) =
      ev ∘ iteratedFDeriv ℝ j Φ ∘ fun y' : Fin n → ℝ => ((x, y') : ℝ × (Fin n → ℝ)) := by
    funext y'
    rw [iteratedDeriv_eq_iteratedFDeriv]
    have h1 : (fun t : ℝ => Φ (t, y')) = (fun p : ℝ × (Fin n → ℝ) => Φ (p + ((0 : ℝ), y'))) ∘ inl := by
      funext t
      show Φ (t, y') = Φ (inl t + ((0 : ℝ), y'))
      simp [inl]
    have hΦt : ContDiff ℝ (⊤ : ℕ∞) (fun p : ℝ × (Fin n → ℝ) => Φ (p + ((0 : ℝ), y'))) :=
      hΦ.comp (contDiff_id.add contDiff_const)
    rw [h1, ContinuousLinearMap.iteratedFDeriv_comp_right inl hΦt x (by exact_mod_cast le_top),
      iteratedFDeriv_comp_add_right]
    show (iteratedFDeriv ℝ j Φ (inl x + ((0 : ℝ), y'))) (fun _ => inl 1) = ev (iteratedFDeriv ℝ j Φ (x, y'))
    rw [ContinuousMultilinearMap.apply_apply]
    congr 2 <;> (try funext i) <;> simp [m₀, inl]
  have hA : ContDiff ℝ (⊤ : ℕ∞) (fun y' : Fin n → ℝ => ((x, y') : ℝ × (Fin n → ℝ))) :=
    contDiff_const.prodMk contDiff_id
  refine ⟨?_, ?_⟩
  · rw [hslice]
    exact ev.contDiff.comp (hΦ'.comp hA)
  · intro N y
    rw [hslice]
    have hF : ContDiff ℝ (⊤ : ℕ∞) (iteratedFDeriv ℝ j Φ ∘ fun y' : Fin n → ℝ => ((x, y') : ℝ × (Fin n → ℝ))) :=
      hΦ'.comp hA
    rw [show ev ∘ iteratedFDeriv ℝ j Φ ∘ (fun y' : Fin n → ℝ => ((x, y') : ℝ × (Fin n → ℝ))) =
        ev ∘ (iteratedFDeriv ℝ j Φ ∘ fun y' : Fin n → ℝ => ((x, y') : ℝ × (Fin n → ℝ))) from rfl]
    rw [ContinuousLinearMap.iteratedFDeriv_comp_left ev (hF.contDiffAt) (by exact_mod_cast le_top)]

    have h2 : (iteratedFDeriv ℝ j Φ ∘ fun y' : Fin n → ℝ => ((x, y') : ℝ × (Fin n → ℝ))) =
        (fun p : ℝ × (Fin n → ℝ) => iteratedFDeriv ℝ j Φ (p + (x, (0 : Fin n → ℝ)))) ∘ inr := by
      funext y'
      show iteratedFDeriv ℝ j Φ (x, y') = iteratedFDeriv ℝ j Φ (inr y' + (x, (0 : Fin n → ℝ)))
      simp [inr]
    have hΦ't : ContDiff ℝ (⊤ : ℕ∞) (fun p : ℝ × (Fin n → ℝ) => iteratedFDeriv ℝ j Φ (p + (x, (0 : Fin n → ℝ)))) :=
      hΦ'.comp (contDiff_id.add contDiff_const)
    rw [h2, ContinuousLinearMap.iteratedFDeriv_comp_right inr hΦ't y (by exact_mod_cast le_top),
      iteratedFDeriv_comp_add_right]
    have hxy : inr y + (x, (0 : Fin n → ℝ)) = (x, y) := by simp [inr]
    rw [hxy]

    have hev : ‖ev‖ ≤ 1 := by
      refine ContinuousLinearMap.opNorm_le_bound _ zero_le_one fun M => ?_
      rw [ContinuousMultilinearMap.apply_apply, one_mul]
      refine (M.le_opNorm m₀).trans ?_
      have : ∏ i : Fin j, ‖m₀ i‖ = 1 := by
        refine Finset.prod_eq_one fun i _ => ?_
        simp [m₀, Prod.norm_def]
      rw [this, mul_one]
    have hinr : ∏ _i : Fin N, ‖inr‖ ≤ 1 :=
      Finset.prod_le_one (fun _ _ => norm_nonneg _) fun _ _ => ContinuousLinearMap.norm_inr_le_one ℝ ℝ (Fin n → ℝ)
    calc ‖ev.compContinuousMultilinearMap
            ((iteratedFDeriv ℝ N (iteratedFDeriv ℝ j Φ) (x, y)).compContinuousLinearMap fun _ => inr)‖
        ≤ ‖ev‖ * ‖(iteratedFDeriv ℝ N (iteratedFDeriv ℝ j Φ) (x, y)).compContinuousLinearMap fun _ => inr‖ :=
          ContinuousLinearMap.norm_compContinuousMultilinearMap_le _ _
      _ ≤ 1 * (‖iteratedFDeriv ℝ N (iteratedFDeriv ℝ j Φ) (x, y)‖ * ∏ _i : Fin N, ‖inr‖) := by
          gcongr
          exact ContinuousMultilinearMap.norm_compContinuousLinearMap_le _ _
      _ ≤ 1 * (‖iteratedFDeriv ℝ N (iteratedFDeriv ℝ j Φ) (x, y)‖ * 1) := by gcongr
      _ = ‖iteratedFDeriv ℝ (N + j) Φ (x, y)‖ := by
          rw [one_mul, mul_one, SliceDeriv.norm_iteratedFDeriv_iteratedFDeriv]

end S_contDiff_iteratedDeriv_slice_and_norm_iteratedFDeriv_le_norm_iteratedFDeriv_add
end P2MW

-- merged from Theorems/Thm_contDiff_iteratedDeriv_slice_and_norm_iteratedFDeriv_le_norm_iteratedFDeriv_add.lean
section
set_option autoImplicit false

open MeasureTheory

theorem contDiff_iteratedDeriv_slice_and_norm_iteratedFDeriv_le_norm_iteratedFDeriv_add
    {n : ℕ} (Φ : ℝ × (Fin n → ℝ) → ℂ) (hΦ : ContDiff ℝ (⊤ : ℕ∞) Φ) (j : ℕ) (x : ℝ) :
    ContDiff ℝ (⊤ : ℕ∞) (fun y' : Fin n → ℝ => iteratedDeriv j (fun t : ℝ => Φ (t, y')) x) ∧
    ∀ (N : ℕ) (y : Fin n → ℝ),
      ‖iteratedFDeriv ℝ N (fun y' : Fin n → ℝ => iteratedDeriv j (fun t : ℝ => Φ (t, y')) x) y‖ ≤
        ‖iteratedFDeriv ℝ (N + j) Φ (x, y)‖ := by p2m_exact_reverting @_root_.P2MW.S_contDiff_iteratedDeriv_slice_and_norm_iteratedFDeriv_le_norm_iteratedFDeriv_add.solution

end
