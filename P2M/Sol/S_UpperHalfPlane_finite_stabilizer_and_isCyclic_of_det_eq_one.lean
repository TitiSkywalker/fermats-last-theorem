import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.CharP.MixedCharZero
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.ProperAction
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Group.DiscontinuousSubgroup
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commensurable
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Group.Matrix
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.ProperAction.CompactlyGenerated
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_UpperHalfPlane_finite_stabilizer_and_isCyclic_of_det_eq_one

set_option autoImplicit false

open Filter UpperHalfPlane
open scoped MatrixGroups Topology Pointwise

namespace StabE1

theorem denom_eq_one_imp {g : GL (Fin 2) ℝ} {τ : ℍ} (h : denom g (τ : ℂ) = 1) :
    g 1 0 = 0 ∧ g 1 1 = 1 := by
  have him := congrArg Complex.im h
  have hre := congrArg Complex.re h
  simp [denom] at him hre
  have hc : g 1 0 = 0 := by
    rcases him with h1 | h1
    · exact h1
    · exact absurd h1 τ.im_ne_zero
  refine ⟨hc, ?_⟩
  simpa [hc] using hre

theorem eq_one_of_smul_eq_of_denom_eq_one {g : GL (Fin 2) ℝ} (hg : 0 < g.val.det) {τ : ℍ}
    (hfix : g • τ = τ) (h : denom g (τ : ℂ) = 1) : g = 1 := by
  obtain ⟨hc, hd⟩ := denom_eq_one_imp h
  have hnum : num g (τ : ℂ) = (τ : ℂ) := by
    have := coe_smul_of_det_pos (show 0 < ((Matrix.GeneralLinearGroup.det g : ℝˣ) : ℝ) by
      simpa [Matrix.GeneralLinearGroup.val_det_apply] using hg) τ
    rw [hfix, h, div_one] at this
    exact this.symm
  have him := congrArg Complex.im hnum
  have hre := congrArg Complex.re hnum
  simp [num] at him hre
  have ha : g 0 0 = 1 := by
    have : (g 0 0 - 1) * τ.im = 0 := by rw [sub_mul, one_mul, sub_eq_zero]; exact him
    rcases mul_eq_zero.mp this with h1 | h1
    · exact sub_eq_zero.mp h1
    · exact absurd h1 τ.im_ne_zero
  have hb : g 0 1 = 0 := by simpa [ha] using hre
  ext i j
  fin_cases i <;> fin_cases j <;> simp [ha, hb, hc, hd]

theorem continuous_toGL : Continuous (Matrix.SpecialLinearGroup.toGL : SL(2, ℝ) → GL (Fin 2) ℝ) := by
  refine Units.continuous_iff.mpr ⟨?_, ?_⟩
  · exact continuous_subtype_val
  · have : (fun g : SL(2, ℝ) => ((Matrix.SpecialLinearGroup.toGL g)⁻¹ : GL (Fin 2) ℝ).val) =
        fun g : SL(2, ℝ) => ((g⁻¹ : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) := by
      ext g; rw [← map_inv, Matrix.SpecialLinearGroup.coe_GL_coe_matrix]
    rw [this]
    simp only [Matrix.SpecialLinearGroup.coe_inv]
    exact continuous_subtype_val.matrix_adjugate

end StabE1

open StabE1 in
theorem solution (Γ : Subgroup (GL (Fin 2) ℝ))
    (hdet : ∀ γ ∈ Γ, Matrix.GeneralLinearGroup.det γ = 1)
    [hdisc : DiscreteTopology ↥Γ] (τ : ℍ) :
    Finite ↥(MulAction.stabilizer ↥Γ τ) ∧ IsCyclic ↥(MulAction.stabilizer ↥Γ τ) := by
  classical
  have hdet1 : ∀ γ ∈ Γ, (γ : GL (Fin 2) ℝ).val.det = 1 := by
    intro γ hγ
    have := congrArg Units.val (hdet γ hγ)
    rwa [Matrix.GeneralLinearGroup.val_det_apply, Units.val_one] at this
  have hdet' : ∀ γ : ↥Γ, 0 < (γ : GL (Fin 2) ℝ).val.det := fun γ => by
    rw [hdet1 γ γ.prop]; exact one_pos

  let Γ' : Subgroup SL(2, ℝ) := Γ.comap Matrix.SpecialLinearGroup.toGL
  have hΓ'disc : DiscreteTopology ↥Γ' := by
    let f : ↥Γ' → ↥Γ := fun g => ⟨Matrix.SpecialLinearGroup.toGL (g : SL(2, ℝ)), g.prop⟩
    have hfc : Continuous f := (continuous_toGL.comp continuous_subtype_val).subtype_mk _
    have hfi : Function.Injective f := by
      intro x y h
      apply Subtype.ext
      apply Matrix.SpecialLinearGroup.toGL_injective
      exact congrArg Subtype.val h
    exact DiscreteTopology.of_continuous_injective hfc hfi
  haveI := hΓ'disc
  have hpd : ProperlyDiscontinuousSMul ↥Γ' ℍ := inferInstance
  have hfinset : {g : SL(2, ℝ) | g ∈ Γ' ∧ ((g • ({τ} : Set ℍ)) ∩ {τ}).Nonempty}.Finite :=
    (Subgroup.properlyDiscontinuousSMul_iff Γ').mp hpd isCompact_singleton isCompact_singleton
  have hfin : Finite ↥(MulAction.stabilizer ↥Γ τ) := by
    let toSL : ↥(MulAction.stabilizer ↥Γ τ) → SL(2, ℝ) :=
      fun γ => ⟨((γ : ↥Γ) : GL (Fin 2) ℝ).val, hdet1 _ (γ : ↥Γ).prop⟩
    have htoSL : ∀ γ, Matrix.SpecialLinearGroup.toGL (toSL γ) = ((γ : ↥Γ) : GL (Fin 2) ℝ) := by
      intro γ; ext i j; rfl
    have hfix : ∀ γ, (toSL γ) • τ = τ := by
      intro γ
      change Matrix.SpecialLinearGroup.toGL (toSL γ) • τ = τ
      rw [htoSL]
      exact γ.prop
    let ι' : ↥(MulAction.stabilizer ↥Γ τ) → {g : SL(2, ℝ) | g ∈ Γ' ∧ ((g • ({τ} : Set ℍ)) ∩ {τ}).Nonempty} :=
      fun γ => ⟨toSL γ, by
        refine ⟨?_, ⟨τ, ?_, rfl⟩⟩
        · show Matrix.SpecialLinearGroup.toGL _ ∈ Γ
          rw [htoSL]; exact (γ : ↥Γ).prop
        · rw [Set.smul_set_singleton, hfix]; rfl⟩
    haveI : Finite {g : SL(2, ℝ) | g ∈ Γ' ∧ ((g • ({τ} : Set ℍ)) ∩ {τ}).Nonempty} := hfinset.to_subtype
    refine Finite.of_injective ι' fun x y h => ?_
    have h' := congrArg (fun s => (Subtype.val (Subtype.val s))) h
    apply Subtype.ext; apply Subtype.ext; apply Units.ext
    exact h'
  haveI := hfin

  let χ : ↥(MulAction.stabilizer ↥Γ τ) →* ℂˣ :=
    { toFun := fun g => Units.mk0 (denom ((g : ↥Γ) : GL (Fin 2) ℝ) (τ : ℂ)) (denom_ne_zero _ _)
      map_one' := by ext; simp [denom]
      map_mul' := by
        intro g h
        ext
        simp only [Units.val_mk0, Units.val_mul, Subgroup.coe_mul]
        rw [denom_cocycle _ _ τ.im_ne_zero]
        congr 1
        have hh : ((h : ↥Γ) : GL (Fin 2) ℝ) • τ = τ := h.prop
        rw [← coe_smul_of_det_pos (by simpa [Matrix.GeneralLinearGroup.val_det_apply] using hdet' h) τ]
        exact congrArg (fun w : ℍ => denom ((g : ↥Γ) : GL (Fin 2) ℝ) (w : ℂ)) hh }
  have hχinj : Function.Injective χ := by
    rw [← MonoidHom.ker_eq_bot_iff, Subgroup.eq_bot_iff_forall]
    intro g hg
    rw [MonoidHom.mem_ker] at hg
    have h1 : denom ((g : ↥Γ) : GL (Fin 2) ℝ) (τ : ℂ) = 1 := by
      have := congrArg Units.val hg
      simpa [χ] using this
    have := eq_one_of_smul_eq_of_denom_eq_one (hdet' g) g.prop h1
    exact Subtype.ext (Subtype.ext this)
  refine ⟨hfin, ?_⟩
  exact isCyclic_of_subgroup_isDomain ((Units.coeHom ℂ).comp χ)
    (Units.coeHom_injective.comp hχinj)

end S_UpperHalfPlane_finite_stabilizer_and_isCyclic_of_det_eq_one
end P2MW

-- merged from Theorems/Thm_UpperHalfPlane_finite_stabilizer_and_isCyclic_of_det_eq_one.lean
section
set_option autoImplicit false

open Filter UpperHalfPlane
open scoped MatrixGroups Topology

theorem UpperHalfPlane.finite_stabilizer_and_isCyclic_of_det_eq_one
    (Γ : Subgroup (GL (Fin 2) ℝ))
    (hdet : ∀ γ ∈ Γ, Matrix.GeneralLinearGroup.det γ = 1)
    [hdisc : DiscreteTopology ↥Γ] (τ : ℍ) :
    Finite ↥(MulAction.stabilizer ↥Γ τ) ∧ IsCyclic ↥(MulAction.stabilizer ↥Γ τ) := by p2m_exact_reverting @_root_.P2MW.S_UpperHalfPlane_finite_stabilizer_and_isCyclic_of_det_eq_one.solution

end
