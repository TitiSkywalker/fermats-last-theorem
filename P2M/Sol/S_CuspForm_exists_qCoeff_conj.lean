import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Seq.Defs
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Archimedean.Class
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_FLTPrelim_Modularity
import P2M.Util
namespace P2MW.S_CuspForm_exists_qCoeff_conj

set_option autoImplicit false

noncomputable section

open UpperHalfPlane Complex Function Matrix.SpecialLinearGroup
open scoped MatrixGroups ModularForm ComplexConjugate

namespace P2mWs11Rho

@[scoped simp] theorem mapGL_apply' (g : SL(2, ℤ)) (i j : Fin 2) :
    (mapGL ℝ g : GL (Fin 2) ℝ) i j = ((g i j : ℤ) : ℝ) := by
  simp

theorem det_eq (g : SL(2, ℤ)) : g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := by
  have h := g.det_coe
  rwa [Matrix.det_fin_two] at h

theorem J_mul_mapGL (g : SL(2, ℤ)) :
    ∃ g' : SL(2, ℤ), g' 1 0 = -g 1 0 ∧ J * mapGL ℝ g = mapGL ℝ g' * J := by
  refine ⟨⟨!![g 0 0, -g 0 1; -g 1 0, g 1 1], ?_⟩, rfl, ?_⟩
  · rw [Matrix.det_fin_two_of]
    linear_combination det_eq g
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [val_J, Matrix.mul_apply, Fin.sum_univ_two]

variable (N : ℕ)

abbrev Γ₀ : Subgroup (GL (Fin 2) ℝ) :=
  ((CongruenceSubgroup.Gamma0 N : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ))

theorem exists_J_mul_eq {γ : GL (Fin 2) ℝ} (hγ : γ ∈ Γ₀ N) :
    ∃ γ' ∈ Γ₀ N, J * γ = γ' * J := by
  obtain ⟨g, hg, rfl⟩ := hγ
  obtain ⟨g', hg', hmul⟩ := J_mul_mapGL g
  refine ⟨mapGL ℝ g', Subgroup.mem_map_of_mem (mapGL ℝ) ?_, hmul⟩
  rw [CongruenceSubgroup.Gamma0_mem, hg']
  push_cast
  rw [CongruenceSubgroup.Gamma0_mem.mp hg, neg_zero]

def Jℚ : GL (Fin 2) ℚ :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero !![-1, 0; 0, 1] (by simp [Matrix.det_fin_two_of])

theorem J_eq_map : J = Matrix.GeneralLinearGroup.map (Rat.castHom ℝ) Jℚ := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [val_J, Jℚ, Matrix.GeneralLinearGroup.mkOfDetNeZero]

theorem isCusp_J_smul [NeZero N] {c : OnePoint ℝ} (hc : IsCusp c (Γ₀ N)) : IsCusp (J • c) (Γ₀ N) := by
  rw [Subgroup.IsArithmetic.isCusp_iff_isCusp_SL2Z, isCusp_SL2Z_iff] at hc ⊢
  obtain ⟨c, rfl⟩ := hc
  exact ⟨Jℚ • c, by rw [← Rat.coe_castHom, OnePoint.map_smul, ← J_eq_map]⟩

theorem σ_J : σ J = Complex.conjCAE := by
  rw [σ, det_J]
  simp

theorem slash_J_apply (k : ℤ) (f : ℍ → ℂ) (τ : ℍ) : (f ∣[k] J) τ = conj (f (J • τ)) := by
  rw [ModularForm.slash_apply, denom_J, one_zpow, mul_one, det_J, σ_J]
  simp

theorem conj_qParam_J_smul (τ : ℍ) :
    conj (Periodic.qParam 1 ((J • τ : ℍ) : ℂ)) = Periodic.qParam 1 (τ : ℂ) := by
  rw [coe_J_smul, Periodic.qParam, Periodic.qParam, ← Complex.exp_conj]
  congr 1
  simp only [map_mul, map_div₀, map_neg, Complex.conj_conj, Complex.conj_ofReal, Complex.conj_I, map_ofNat]
  ring

theorem one_mem_strictPeriods : (1 : ℝ) ∈ (Γ₀ N).strictPeriods := by
  simp

variable [NeZero N] (k : ℤ)

def conjForm (f : CuspForm (Γ₀ N) k) : CuspForm (Γ₀ N) k where
  toFun := ⇑f ∣[k] J
  slash_action_eq' γ hγ := by
    obtain ⟨γ', hγ', hcomm⟩ := exists_J_mul_eq N hγ
    rw [← SlashAction.slash_mul, hcomm, SlashAction.slash_mul,
      SlashInvariantFormClass.slash_action_eq f γ' hγ']
  holo' := (CuspFormClass.holo f).slash k J
  zero_at_cusps' hc :=
    OnePoint.IsZeroAt.smul_iff.mp (CuspFormClass.zero_at_cusps f (isCusp_J_smul N hc))

@[scoped simp] theorem coe_conjForm (f : CuspForm (Γ₀ N) k) : ⇑(conjForm N k f) = ⇑f ∣[k] J := rfl

theorem conjForm_apply (f : CuspForm (Γ₀ N) k) (τ : ℍ) : conjForm N k f τ = conj (f (J • τ)) := by
  rw [coe_conjForm, slash_J_apply]

theorem hasSum_qCoeff (f : CuspForm (Γ₀ N) k) (τ : ℍ) :
    HasSum (fun m : ℕ ↦ ModularFormClass.qCoeff f m • Periodic.qParam 1 (τ : ℂ) ^ m) (f τ) :=
  haveI : Fact (IsCusp OnePoint.infty (Γ₀ N)) :=
    ⟨Subgroup.isCusp_of_mem_strictPeriods one_pos (one_mem_strictPeriods N)⟩
  hasSum_qExpansion one_pos (SlashInvariantFormClass.periodic_comp_ofComplex f (one_mem_strictPeriods N))
    (CuspFormClass.holo f) (CuspFormClass.zero_at_infty f).isBoundedAtImInfty τ

theorem hasSum_conjForm (f : CuspForm (Γ₀ N) k) (τ : ℍ) :
    HasSum (fun m : ℕ ↦ conj (ModularFormClass.qCoeff f m) • Periodic.qParam 1 (τ : ℂ) ^ m)
      (conjForm N k f τ) := by
  rw [conjForm_apply]
  have h := Complex.hasSum_conj'.mpr (hasSum_qCoeff N k f (J • τ))
  convert h using 2 with m
  rw [smul_eq_mul, smul_eq_mul, map_mul, map_pow, conj_qParam_J_smul]

theorem qCoeff_conjForm (f : CuspForm (Γ₀ N) k) (n : ℕ) :
    ModularFormClass.qCoeff (conjForm N k f) n = conj (ModularFormClass.qCoeff f n) := by
  haveI : Fact (IsCusp OnePoint.infty (Γ₀ N)) :=
    ⟨Subgroup.isCusp_of_mem_strictPeriods one_pos (one_mem_strictPeriods N)⟩
  have hana : AnalyticAt ℂ (cuspFunction 1 (conjForm N k f)) 0 :=
    analyticAt_cuspFunction_zero one_pos
      (SlashInvariantFormClass.periodic_comp_ofComplex (conjForm N k f) (one_mem_strictPeriods N))
      (CuspFormClass.holo _) (CuspFormClass.zero_at_infty (conjForm N k f)).isBoundedAtImInfty
  exact (qExpansion_coeff_unique (conjForm N k f) one_pos hana (hasSum_conjForm N k f) n).symm

end P2mWs11Rho
p2m_reactivate "P2MW.S_CuspForm_exists_qCoeff_conj.P2mWs11Rho"

end
p2m_reactivate "P2MW.S_CuspForm_exists_qCoeff_conj.P2mWs11Rho"

theorem solution (N : ℕ) [NeZero N] (k : ℤ) :
    ∃ ρ : CuspForm (CongruenceSubgroup.Gamma0 N) k → CuspForm (CongruenceSubgroup.Gamma0 N) k,
      ∀ (f : CuspForm (CongruenceSubgroup.Gamma0 N) k) (n : ℕ),
        ModularFormClass.qCoeff (ρ f) n = (starRingEnd ℂ) (ModularFormClass.qCoeff f n) :=
  ⟨P2mWs11Rho.conjForm N k, P2mWs11Rho.qCoeff_conjForm N k⟩
