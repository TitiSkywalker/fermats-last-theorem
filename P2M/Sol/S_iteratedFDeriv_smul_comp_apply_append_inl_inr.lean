import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Archimedean.Real.Hom
import Mathlib.Algebra.Order.Floor.Div
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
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
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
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
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_iteratedFDeriv_smul_comp_apply_append_inl_inr

set_option autoImplicit false

open Fin Function

namespace LeibSep

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]

theorem base (φ : ℝ → ℝ) (hφ : ContDiff ℝ (⊤ : ℕ∞) φ) (A : E → F) (hA : ContDiff ℝ (⊤ : ℕ∞) A)
    (j : ℕ) (e : E) (ρ : ℝ) (u : Fin j → E) :
    iteratedFDeriv ℝ j (fun p : E × ℝ => φ p.2 • A p.1) (e, ρ) (fun i => ((u i, 0) : E × ℝ)) =
      φ ρ • iteratedFDeriv ℝ j A e u := by
  obtain ⟨P, hP⟩ : ∃ P : E × ℝ → F, P = fun p : E × ℝ => φ p.2 • A p.1 := ⟨_, rfl⟩
  rw [← hP]
  let inl : E →L[ℝ] E × ℝ := ContinuousLinearMap.inl ℝ E ℝ
  have hG : ContDiff ℝ (⊤ : ℕ∞) (fun p : E × ℝ => P (p + ((0 : E), ρ))) := by
    rw [hP]
    exact ((hφ.comp contDiff_snd).smul (hA.comp contDiff_fst)).comp (contDiff_id.add contDiff_const)
  have hcomp : (fun p : E × ℝ => P (p + ((0 : E), ρ))) ∘ inl = fun x : E => φ ρ • A x := by
    funext x
    rw [hP]
    simp [inl]
  calc iteratedFDeriv ℝ j P (e, ρ) (fun i => ((u i, 0) : E × ℝ))
      = (iteratedFDeriv ℝ j P (inl e + ((0 : E), ρ))).compContinuousLinearMap (fun _ => inl) u := by
        simp [inl, ContinuousMultilinearMap.compContinuousLinearMap_apply]
    _ = (iteratedFDeriv ℝ j (fun p : E × ℝ => P (p + ((0 : E), ρ))) (inl e)).compContinuousLinearMap (fun _ => inl) u := by
        rw [iteratedFDeriv_comp_add_right]
    _ = iteratedFDeriv ℝ j ((fun p : E × ℝ => P (p + ((0 : E), ρ))) ∘ inl) e u := by
        rw [ContinuousLinearMap.iteratedFDeriv_comp_right inl hG e (by exact_mod_cast le_top)]
    _ = iteratedFDeriv ℝ j (fun x : E => φ ρ • A x) e u := by rw [hcomp]
    _ = φ ρ • iteratedFDeriv ℝ j A e u := by
        rw [iteratedFDeriv_const_smul_apply' (hA.contDiffAt.of_le (by exact_mod_cast le_top))]
        rfl

theorem fderiv_apply_inr (φ : ℝ → ℝ) (hφ : ContDiff ℝ (⊤ : ℕ∞) φ) (A : E → F) (hA : ContDiff ℝ (⊤ : ℕ∞) A)
    (y : E × ℝ) :
    fderiv ℝ (fun p : E × ℝ => φ p.2 • A p.1) y ((0 : E), (1 : ℝ)) = deriv φ y.2 • A y.1 := by
  have hc : DifferentiableAt ℝ (fun p : E × ℝ => φ p.2) y :=
    ((hφ.differentiable (by simp)).differentiableAt).comp y differentiableAt_snd
  have hf : DifferentiableAt ℝ (fun p : E × ℝ => A p.1) y :=
    ((hA.differentiable (by simp)).differentiableAt).comp y differentiableAt_fst
  have h := fderiv_smul hc hf
  rw [show (fun p : E × ℝ => φ p.2 • A p.1) = (fun p : E × ℝ => φ p.2) • (fun p : E × ℝ => A p.1) from rfl, h]
  rw [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, ContinuousLinearMap.smulRight_apply]
  have h1 : fderiv ℝ (fun p : E × ℝ => A p.1) y ((0 : E), (1 : ℝ)) = 0 := by
    rw [show (fun p : E × ℝ => A p.1) = A ∘ Prod.fst from rfl,
      fderiv_comp y ((hA.differentiable (by simp)).differentiableAt) differentiableAt_fst, fderiv_fst]
    simp
  have h2 : fderiv ℝ (fun p : E × ℝ => φ p.2) y ((0 : E), (1 : ℝ)) = deriv φ y.2 := by
    rw [show (fun p : E × ℝ => φ p.2) = φ ∘ Prod.snd from rfl,
      fderiv_comp y ((hφ.differentiable (by simp)).differentiableAt) differentiableAt_snd, fderiv_snd]
    simp [fderiv_apply_one_eq_deriv]
  rw [h1, h2, smul_zero, zero_add]

theorem main (φ : ℝ → ℝ) (hφ : ContDiff ℝ (⊤ : ℕ∞) φ) (A : E → F) (hA : ContDiff ℝ (⊤ : ℕ∞) A)
    (j l : ℕ) (e : E) (ρ : ℝ) (u : Fin j → E) :
    iteratedFDeriv ℝ (j + l) (fun p : E × ℝ => φ p.2 • A p.1) (e, ρ)
        (Fin.append (fun i => ((u i, 0) : E × ℝ)) (fun _ : Fin l => ((0, 1) : E × ℝ))) =
      iteratedDeriv l φ ρ • iteratedFDeriv ℝ j A e u := by
  induction l generalizing φ ρ with
  | zero =>
    have hv : (Fin.append (fun i => ((u i, 0) : E × ℝ)) (fun _ : Fin 0 => ((0, 1) : E × ℝ)) : Fin (j + 0) → E × ℝ) =
        fun i : Fin j => ((u i, 0) : E × ℝ) := by
      rw [show (fun _ : Fin 0 => ((0, 1) : E × ℝ)) = Fin.elim0 from funext fun i => i.elim0, Fin.append_elim0]
      rfl
    rw [iteratedDeriv_zero]
    show iteratedFDeriv ℝ j (fun p : E × ℝ => φ p.2 • A p.1) (e, ρ)
      (Fin.append (fun i => ((u i, 0) : E × ℝ)) (fun _ : Fin 0 => ((0, 1) : E × ℝ))) = _
    rw [hv]
    exact base φ hφ A hA j e ρ u
  | succ l ih =>
    have hP : ContDiff ℝ (⊤ : ℕ∞) (fun p : E × ℝ => φ p.2 • A p.1) :=
      (hφ.comp contDiff_snd).smul (hA.comp contDiff_fst)
    have hφ' : ContDiff ℝ (⊤ : ℕ∞) (deriv φ) := (contDiff_infty_iff_deriv.mp hφ).2

    show iteratedFDeriv ℝ (j + l + 1) (fun p : E × ℝ => φ p.2 • A p.1) (e, ρ)
      (Fin.append (m := j) (n := l + 1) (fun i : Fin j => ((u i, 0) : E × ℝ)) (fun _ : Fin (l + 1) => ((0, 1) : E × ℝ))) = _
    rw [iteratedFDeriv_succ_apply_right]
    have hsn : (fun _ : Fin (l + 1) => ((0, 1) : E × ℝ)) = Fin.snoc (fun _ : Fin l => ((0, 1) : E × ℝ)) ((0, 1) : E × ℝ) := by
      funext i
      simp only [Fin.snoc]
      split_ifs <;> rfl
    rw [hsn, Fin.append_snoc, Fin.init_snoc]
    erw [Fin.snoc_last]

    have hev : ∀ w : Fin (j + l) → E × ℝ,
        iteratedFDeriv ℝ (j + l) (fun y => fderiv ℝ (fun p : E × ℝ => φ p.2 • A p.1) y) (e, ρ) w ((0 : E), (1 : ℝ)) =
          iteratedFDeriv ℝ (j + l) (fun y => fderiv ℝ (fun p : E × ℝ => φ p.2 • A p.1) y ((0 : E), (1 : ℝ))) (e, ρ) w := by
      intro w
      have hfd : ContDiff ℝ (⊤ : ℕ∞) (fderiv ℝ (fun p : E × ℝ => φ p.2 • A p.1)) :=
        hP.fderiv_right (by exact_mod_cast le_top)
      have := ContinuousLinearMap.iteratedFDeriv_comp_left (ContinuousLinearMap.apply ℝ F ((0 : E), (1 : ℝ)))
        (hfd.contDiffAt (x := (e, ρ))) (i := j + l) (by exact_mod_cast le_top)
      rw [show (⇑(ContinuousLinearMap.apply ℝ F ((0 : E), (1 : ℝ))) ∘ fderiv ℝ (fun p : E × ℝ => φ p.2 • A p.1)) =
        fun y => fderiv ℝ (fun p : E × ℝ => φ p.2 • A p.1) y ((0 : E), (1 : ℝ)) from rfl] at this
      rw [this]
      rfl
    rw [hev]
    have hfun : (fun y : E × ℝ => fderiv ℝ (fun p : E × ℝ => φ p.2 • A p.1) y ((0 : E), (1 : ℝ))) =
        fun p : E × ℝ => deriv φ p.2 • A p.1 := funext fun y => fderiv_apply_inr φ hφ A hA y
    rw [hfun, ih (deriv φ) hφ' ρ, iteratedDeriv_succ']

end LeibSep

theorem solution
    {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (φ : ℝ → ℝ) (hφ : ContDiff ℝ (⊤ : ℕ∞) φ) (A : E → F) (hA : ContDiff ℝ (⊤ : ℕ∞) A)
    (j l : ℕ) (e : E) (ρ : ℝ) (u : Fin j → E) :
    iteratedFDeriv ℝ (j + l) (fun p : E × ℝ => φ p.2 • A p.1) (e, ρ)
        (Fin.append (fun i => ((u i, 0) : E × ℝ)) (fun _ : Fin l => ((0, 1) : E × ℝ))) =
      iteratedDeriv l φ ρ • iteratedFDeriv ℝ j A e u := by
  exact LeibSep.main φ hφ A hA j l e ρ u

end S_iteratedFDeriv_smul_comp_apply_append_inl_inr
end P2MW

-- merged from Theorems/Thm_iteratedFDeriv_smul_comp_apply_append_inl_inr.lean
section
set_option autoImplicit false

theorem iteratedFDeriv_smul_comp_apply_append_inl_inr
    {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (φ : ℝ → ℝ) (hφ : ContDiff ℝ (⊤ : ℕ∞) φ) (A : E → F) (hA : ContDiff ℝ (⊤ : ℕ∞) A)
    (j l : ℕ) (e : E) (ρ : ℝ) (u : Fin j → E) :
    iteratedFDeriv ℝ (j + l) (fun p : E × ℝ => φ p.2 • A p.1) (e, ρ)
        (Fin.append (fun i => ((u i, 0) : E × ℝ)) (fun _ : Fin l => ((0, 1) : E × ℝ))) =
      iteratedDeriv l φ ρ • iteratedFDeriv ℝ j A e u := by p2m_exact_reverting @_root_.P2MW.S_iteratedFDeriv_smul_comp_apply_append_inl_inr.solution

end
