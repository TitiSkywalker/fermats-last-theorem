import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.CharP.MixedCharZero
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Div
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.MarkovCategory.Positive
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
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Seq.Defs
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Discriminant
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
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
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.SqrtDeriv
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.Normed.Ring.InfiniteProd
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Computability.TuringMachine.StackTuringMachine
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
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Satisfiability
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.DedekindEta
import Mathlib.NumberTheory.ModularForms.EisensteinSeries.E2.Transform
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
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularForm_HeckeOperator
import Theorems.Thm_CuspForm_exists_degeneracy_Gamma0

namespace P2MW.S_ModularForm_etaProductEleven_eq_qParam_mul_tprod

set_option autoImplicit false

p2m_open "Set Function Complex Function.Complex ModularForm CongruenceSubgroup Filter"

open UpperHalfPlane hiding I

open scoped Real ModularForm MatrixGroups Topology Manifold

local notation "𝕢" => Periodic.qParam

local notation "ℍₒ" => upperHalfPlaneSet

noncomputable section

namespace ModularCurve

noncomputable def etaProductEleven (z : ℂ) : ℂ := η z ^ 2 * η (11 * z) ^ 2

lemma mem_upperHalfPlaneSet_eleven_mul {z : ℂ} (hz : z ∈ ℍₒ) : (11 : ℂ) * z ∈ ℍₒ := by
  have hz' : 0 < z.im := hz
  have h11 : ((11 : ℂ) * z).im = 11 * z.im := by
    simp [Complex.mul_im]
  show 0 < ((11 : ℂ) * z).im
  rw [h11]
  positivity

theorem etaProductEleven_ne_zero {z : ℂ} (hz : z ∈ ℍₒ) : etaProductEleven z ≠ 0 :=
  mul_ne_zero (pow_ne_zero 2 (eta_ne_zero hz))
    (pow_ne_zero 2 (eta_ne_zero (mem_upperHalfPlaneSet_eleven_mul hz)))

theorem differentiableAt_etaProductEleven {z : ℂ} (hz : z ∈ ℍₒ) :
    DifferentiableAt ℂ etaProductEleven z := by
  refine DifferentiableAt.mul ?_ ?_
  · exact (differentiableAt_eta_of_mem_upperHalfPlaneSet hz).pow 2
  · exact (((differentiableAt_eta_of_mem_upperHalfPlaneSet
      (mem_upperHalfPlaneSet_eleven_mul hz)).comp z (by fun_prop)).pow 2)

lemma qParam_24_sq_mul_qParam_24_eleven_sq (z : ℂ) :
    (𝕢 24 z) ^ 2 * (𝕢 24 ((11 : ℂ) * z)) ^ 2 = 𝕢 1 z := by
  simp only [Periodic.qParam, ← Complex.exp_nat_mul, ← Complex.exp_add]
  congr 1
  push_cast
  ring

theorem etaProductEleven_eq_q_prod (z : ℂ) :
    etaProductEleven z =
      𝕢 1 z * ((∏' n, (1 - eta_q n z)) ^ 2 * (∏' n, (1 - eta_q n ((11 : ℂ) * z))) ^ 2) := by
  simp only [etaProductEleven, ModularForm.eta]
  rw [show ∀ a b c d : ℂ, (a * b) ^ 2 * (c * d) ^ 2 = a ^ 2 * c ^ 2 * (b ^ 2 * d ^ 2) by
    intros; ring]
  rw [qParam_24_sq_mul_qParam_24_eleven_sq]

end ModularCurve

namespace ModularCurve

lemma csqrt_sq {w : ℂ} (hw : w ≠ 0) : Complex.sqrt w ^ 2 = w := by
  rw [sqrt_eq_exp hw, ← Complex.exp_nat_mul]
  rw [show ((2 : ℕ) : ℂ) * (Complex.log w / 2) = Complex.log w by push_cast; ring]
  exact Complex.exp_log hw

theorem eta_sq_S {w : ℂ} (hw : w ∈ ℍₒ) :
    η (-1 / w) ^ 2 = -Complex.I * w * η w ^ 2 := by
  have hw0 : w ≠ 0 := by
    rintro rfl
    simp only [mem_setOf_eq, Complex.zero_im, lt_self_iff_false] at hw
  have h := eta_comp_eq_csqrt_I_inv hw
  simp only [Function.comp_apply, Pi.smul_apply, Pi.mul_apply, smul_eq_mul] at h
  rw [h, mul_pow, mul_pow, inv_pow, csqrt_sq Complex.I_ne_zero, csqrt_sq hw0, Complex.inv_I]
  ring

theorem etaProductEleven_fricke {w : ℂ} (hw : w ∈ ℍₒ) :
    etaProductEleven (-1 / (11 * w)) = -(11 * w ^ 2) * etaProductEleven w := by
  have hw0 : w ≠ 0 := by
    rintro rfl
    simp only [mem_setOf_eq, Complex.zero_im, lt_self_iff_false] at hw
  have h11w : (11 : ℂ) * w ∈ ℍₒ := mem_upperHalfPlaneSet_eleven_mul hw
  have key : (11 : ℂ) * (-1 / (11 * w)) = -1 / w := by
    field_simp
  rw [etaProductEleven, key, eta_sq_S h11w, eta_sq_S hw, etaProductEleven]
  rw [show -Complex.I * ((11 : ℂ) * w) * η ((11 : ℂ) * w) ^ 2 * (-Complex.I * w * η w ^ 2)
      = Complex.I ^ 2 * ((11 : ℂ) * w ^ 2) * (η w ^ 2 * η ((11 : ℂ) * w) ^ 2) by ring,
    Complex.I_sq]
  ring

lemma Gamma0_one_eq_top : (Gamma0 1 : Subgroup SL(2, ℤ)) = ⊤ := by
  ext A
  simp [CongruenceSubgroup.Gamma0_mem, eq_iff_true_of_subsingleton]

lemma coe_Gamma0_one_eq_SL :
    ((Gamma0 1 : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)) = 𝒮ℒ := by
  rw [Gamma0_one_eq_top]
  ext x
  simp [Subgroup.mem_map, MonoidHom.mem_range]

def transportCuspForm {Γ₁ Γ₂ : Subgroup (GL (Fin 2) ℝ)} {k : ℤ} (h : Γ₁ = Γ₂) (f : CuspForm Γ₁ k) :
    CuspForm Γ₂ k := h ▸ f

@[scoped simp] lemma transportCuspForm_coe {Γ₁ Γ₂ : Subgroup (GL (Fin 2) ℝ)} {k : ℤ} (h : Γ₁ = Γ₂)
    (f : CuspForm Γ₁ k) : ⇑(transportCuspForm h f) = ⇑f := by subst h; rfl

def deltaGamma0 : CuspForm (Gamma0 1) 12 :=
  transportCuspForm coe_Gamma0_one_eq_SL.symm CuspForm.discriminant

@[scoped simp] lemma deltaGamma0_coe : ⇑deltaGamma0 = ModularForm.discriminant := by
  simp [deltaGamma0]

private lemma eleven_mul_one_dvd : 11 * 1 ∣ 11 := by norm_num

def deltaEleven : CuspForm (Gamma0 11) 12 :=
  (CuspForm.exists_degeneracy_Gamma0 (N := 11) eleven_mul_one_dvd deltaGamma0).choose

lemma deltaEleven_coe :
    ⇑deltaEleven = fun τ : ℍ => deltaGamma0 (ModularForm.heckeDiagMatrix 11 • τ) :=
  (CuspForm.exists_degeneracy_Gamma0 (N := 11) eleven_mul_one_dvd deltaGamma0).choose_spec

def deltaElevenFun : ℍ → ℂ := ⇑deltaEleven

lemma deltaElevenFun_apply (τ : ℍ) :
    deltaElevenFun τ = η ((11 : ℂ) * τ) ^ 24 := by
  show deltaEleven τ = _
  rw [deltaEleven_coe]
  simp only [deltaGamma0_coe, ModularForm.discriminant]
  rw [ModularForm.coe_heckeDiagMatrix_smul (by norm_num : (11 : ℕ) ≠ 0)]
  norm_num

lemma etaProductEleven_pow_twelve (τ : ℍ) :
    etaProductEleven (τ : ℂ) ^ 12 = ModularForm.discriminant τ * deltaElevenFun τ := by
  rw [deltaElevenFun_apply, etaProductEleven]
  show (η (τ : ℂ) ^ 2 * η ((11 : ℂ) * τ) ^ 2) ^ 12 = η (τ : ℂ) ^ 24 * η ((11 : ℂ) * τ) ^ 24
  ring

private lemma mem_Gamma0_one (γ : SL(2, ℤ)) : γ ∈ Gamma0 1 := by
  rw [Gamma0_mem]
  exact Subsingleton.elim _ _

lemma discriminant_smul (γ : SL(2, ℤ)) (τ : ℍ) :
    ModularForm.discriminant (γ • τ) = denom γ τ ^ (12 : ℤ) * ModularForm.discriminant τ := by
  have h := SlashInvariantForm.slash_action_eqn_SL'' deltaGamma0 (mem_Gamma0_one γ) τ
  rwa [deltaGamma0_coe] at h

lemma deltaElevenFun_smul {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 11) (τ : ℍ) :
    deltaElevenFun (γ • τ) = denom γ τ ^ (12 : ℤ) * deltaElevenFun τ :=
  SlashInvariantForm.slash_action_eqn_SL'' deltaEleven hγ τ

theorem etaProductEleven_pow_twelve_smul {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 11) (τ : ℍ) :
    etaProductEleven ((γ • τ : ℍ) : ℂ) ^ 12
      = denom γ τ ^ (24 : ℤ) * etaProductEleven (τ : ℂ) ^ 12 := by
  calc etaProductEleven ((γ • τ : ℍ) : ℂ) ^ 12
      = ModularForm.discriminant (γ • τ) * deltaElevenFun (γ • τ) :=
        etaProductEleven_pow_twelve (γ • τ)
    _ = (denom γ τ ^ (12 : ℤ) * denom γ τ ^ (12 : ℤ))
          * (ModularForm.discriminant τ * deltaElevenFun τ) := by
        rw [discriminant_smul γ τ, deltaElevenFun_smul hγ τ]; ring
    _ = denom γ τ ^ (24 : ℤ) * etaProductEleven (τ : ℂ) ^ 12 := by
        rw [← zpow_add₀ (denom_ne_zero _ τ), etaProductEleven_pow_twelve τ]
        norm_num

private lemma finite_twelfthRoots : {x : ℂ | x ^ 12 = 1}.Finite := by
  have hsub : {x : ℂ | x ^ 12 = 1}
      ⊆ {x : ℂ | Polynomial.IsRoot (Polynomial.X ^ 12 - Polynomial.C 1 : Polynomial ℂ) x} := by
    intro x hx
    simp only [mem_setOf_eq, Polynomial.IsRoot, Polynomial.eval_sub, Polynomial.eval_pow,
      Polynomial.eval_X, Polynomial.eval_C]
    rw [Set.mem_setOf_eq] at hx
    rw [hx]
    ring
  exact (Polynomial.finite_setOf_isRoot
    (Polynomial.X_pow_sub_C_ne_zero (n := 12) (by norm_num) 1)).subset hsub

private noncomputable def etaRatio (γ : SL(2, ℤ)) (τ : ℍ) : ℂ :=
  etaProductEleven ((γ • τ : ℍ) : ℂ) / (denom γ τ ^ (2 : ℤ) * etaProductEleven (τ : ℂ))

private lemma etaRatio_den_ne_zero (γ : SL(2, ℤ)) (τ : ℍ) :
    denom γ τ ^ (2 : ℤ) * etaProductEleven (τ : ℂ) ≠ 0 :=
  mul_ne_zero (zpow_ne_zero _ (denom_ne_zero _ τ)) (etaProductEleven_ne_zero τ.2)

private lemma etaRatio_pow_twelve {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 11) (τ : ℍ) :
    etaRatio γ τ ^ 12 = 1 := by
  rw [etaRatio, div_pow, mul_pow, etaProductEleven_pow_twelve_smul hγ τ]
  rw [show ((denom γ τ ^ (2 : ℤ)) ^ (12 : ℕ)) = denom γ τ ^ (24 : ℤ) by
    rw [← zpow_natCast (denom γ τ ^ (2 : ℤ)) 12, ← zpow_mul]; norm_num]
  rw [div_eq_one_iff_eq (by
    exact mul_ne_zero (zpow_ne_zero _ (denom_ne_zero _ τ))
      (pow_ne_zero _ (etaProductEleven_ne_zero τ.2)))]

private lemma continuousOn_etaProductEleven : ContinuousOn etaProductEleven ℍₒ :=
  fun _ hw => (differentiableAt_etaProductEleven hw).continuousAt.continuousWithinAt

private lemma continuous_etaRatio (γ : SL(2, ℤ)) : Continuous (etaRatio γ) := by
  have hsmul : Continuous fun τ : ℍ => ((γ • τ : ℍ) : ℂ) :=
    UpperHalfPlane.continuous_coe.comp (continuous_const_smul (γ : GL (Fin 2) ℝ))
  apply Continuous.div
  ·

    exact continuousOn_etaProductEleven.comp_continuous hsmul fun τ => (γ • τ).2
  ·
    apply Continuous.mul
    · have hden : Continuous fun τ : ℍ => denom γ (τ : ℂ) := by
        simp only [UpperHalfPlane.denom]
        fun_prop
      exact hden.zpow₀ 2 fun τ => Or.inl (denom_ne_zero _ τ)
    · exact continuousOn_etaProductEleven.comp_continuous UpperHalfPlane.continuous_coe
        fun τ => τ.2
  · exact fun τ => etaRatio_den_ne_zero γ τ

noncomputable def etaMultiplier (γ : SL(2, ℤ)) : ℂ := etaRatio γ UpperHalfPlane.I

private lemma etaRatio_eq_etaMultiplier {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 11) (τ : ℍ) :
    etaRatio γ τ = etaMultiplier γ := by
  refine IsPreconnected.constant_of_mapsTo (T := {x : ℂ | x ^ 12 = 1}) (isPreconnected_univ)
    finite_twelfthRoots.isDiscrete (continuous_etaRatio γ).continuousOn
    (fun u _ => ?_) (mem_univ τ) (mem_univ UpperHalfPlane.I)
  exact etaRatio_pow_twelve hγ u

theorem etaProductEleven_smul {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 11) (τ : ℍ) :
    etaProductEleven ((γ • τ : ℍ) : ℂ)
      = etaMultiplier γ * (denom γ τ ^ (2 : ℤ) * etaProductEleven (τ : ℂ)) := by
  rw [← etaRatio_eq_etaMultiplier hγ τ, etaRatio, div_mul_cancel₀]
  exact etaRatio_den_ne_zero γ τ

theorem etaProduct_slash_eq {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma0 11) :
    (fun τ : ℍ => etaProductEleven (τ : ℂ)) ∣[(2 : ℤ)] γ
      = etaMultiplier γ • fun τ : ℍ => etaProductEleven (τ : ℂ) := by
  ext τ
  have hd : denom γ τ ^ (2 : ℤ) * (denom γ τ ^ (2 : ℤ))⁻¹ = 1 :=
    mul_inv_cancel₀ (zpow_ne_zero _ (denom_ne_zero _ τ))
  rw [SL_slash_apply]
  simp only [Pi.smul_apply, smul_eq_mul]
  rw [etaProductEleven_smul hγ τ, zpow_neg]
  linear_combination (etaMultiplier γ * etaProductEleven (τ : ℂ)) * hd

theorem etaMultiplier_mul {γ₁ γ₂ : SL(2, ℤ)} (h₁ : γ₁ ∈ Gamma0 11) (h₂ : γ₂ ∈ Gamma0 11) :
    etaMultiplier (γ₁ * γ₂) = etaMultiplier γ₁ * etaMultiplier γ₂ := by
  have key : (etaMultiplier (γ₁ * γ₂)) • (fun τ : ℍ => etaProductEleven (τ : ℂ))
      = (etaMultiplier γ₁ * etaMultiplier γ₂) • (fun τ : ℍ => etaProductEleven (τ : ℂ)) := by
    rw [← etaProduct_slash_eq (mul_mem h₁ h₂), SlashAction.slash_mul, etaProduct_slash_eq h₁,
      ModularForm.SL_smul_slash, etaProduct_slash_eq h₂, smul_smul]
  have h := congr_fun key UpperHalfPlane.I
  simp only [Pi.smul_apply, smul_eq_mul] at h
  exact mul_right_cancel₀ (etaProductEleven_ne_zero UpperHalfPlane.I.2) h

lemma neg_one_mem_Gamma0 : (-1 : SL(2, ℤ)) ∈ Gamma0 11 := by
  rw [Gamma0_mem]
  simp

end ModularCurve
p2m_reactivate "P2MW.S_ModularForm_etaProductEleven_eq_qParam_mul_tprod.ModularCurve"

namespace ModularCurve

end ModularCurve
p2m_reactivate "P2MW.S_ModularForm_etaProductEleven_eq_qParam_mul_tprod.ModularCurve"

namespace ModularCurve

namespace Gamma0Eleven

open Matrix CongruenceSubgroup Subgroup
open scoped MatrixGroups Pointwise

scoped instance fact_prime_eleven_gamma0Gens : Fact (Nat.Prime 11) := ⟨by norm_num⟩

def repOfLabel : Option (ZMod 11) → SL(2, ℤ)
  | none => 1
  | some k => ⟨!![0, -1; 1, (k.val : ℤ)], by simp [Matrix.det_fin_two_of]⟩

@[scoped simp] lemma repOfLabel_none : repOfLabel none = 1 := rfl

@[scoped simp] lemma repOfLabel_some_one_zero (k : ZMod 11) : repOfLabel (some k) 1 0 = 1 := rfl

@[scoped simp] lemma repOfLabel_some_one_one (k : ZMod 11) :
    repOfLabel (some k) 1 1 = (k.val : ℤ) := rfl

@[scoped simp] lemma one_apply_one_zero : (1 : SL(2, ℤ)) 1 0 = 0 := rfl

@[scoped simp] lemma one_apply_one_one : (1 : SL(2, ℤ)) 1 1 = 1 := rfl

def label (g : SL(2, ℤ)) : Option (ZMod 11) :=
  if (g 1 0 : ZMod 11) = 0 then none
  else some ((g 1 1 : ZMod 11) / (g 1 0 : ZMod 11))

private lemma intCast_val (k : ZMod 11) : (((k.val : ℕ) : ℤ) : ZMod 11) = k := by
  exact_mod_cast ZMod.natCast_rightInverse k

def schreierGen (l : Option (ZMod 11)) (s : SL(2, ℤ)) : SL(2, ℤ) :=
  repOfLabel l * s * (repOfLabel (label (repOfLabel l * s)))⁻¹

end Gamma0Eleven
p2m_reactivate "P2MW.S_ModularForm_etaProductEleven_eq_qParam_mul_tprod.ModularCurve P2MW.S_ModularForm_etaProductEleven_eq_qParam_mul_tprod.ModularCurve.Gamma0Eleven"

end ModularCurve
p2m_reactivate "P2MW.S_ModularForm_etaProductEleven_eq_qParam_mul_tprod.ModularCurve P2MW.S_ModularForm_etaProductEleven_eq_qParam_mul_tprod.ModularCurve.Gamma0Eleven"

namespace ModularCurve

private lemma neg_eq_neg_one_mul (g : SL(2, ℤ)) : -g = -1 * g := by
  apply Subtype.ext
  simp only [Matrix.SpecialLinearGroup.coe_neg, Matrix.SpecialLinearGroup.coe_mul,
    Matrix.SpecialLinearGroup.coe_one]
  exact (neg_one_mul _).symm

private lemma neg_mem_Gamma0 {g : SL(2, ℤ)} (hg : g ∈ Gamma0 11) : -g ∈ Gamma0 11 := by
  rw [neg_eq_neg_one_mul]
  exact mul_mem neg_one_mem_Gamma0 hg

section Fricke

private lemma sqrt_eleven_mul_I_sq : ((Real.sqrt 11 : ℂ) * Complex.I) ^ 2 = -11 := by
  rw [mul_pow, Complex.I_sq, ← Complex.ofReal_pow, Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 11)]
  norm_num

private lemma etaMultiplier_eq_one_of_apply_eq_aux (γ : SL(2, ℤ))
    (hsym : γ 1 0 = 11 * γ 0 1) (hA : 0 < γ 0 0) : etaMultiplier γ = 1 := by

  have hdet : γ 0 0 * γ 1 1 - γ 0 1 * γ 1 0 = 1 := by
    have h2 := γ.2
    rw [Matrix.det_fin_two] at h2
    exact h2
  have hAD : (γ 0 0 : ℤ) * γ 1 1 = 1 + 11 * γ 0 1 ^ 2 := by
    linear_combination hdet + γ 0 1 * hsym

  have hγ : γ ∈ Gamma0 11 := by
    rw [Gamma0_mem, hsym]
    push_cast
    exact mul_eq_zero_of_left (by decide) _

  have hADc : ((γ 0 0 : ℤ) : ℂ) * ((γ 1 1 : ℤ) : ℂ) = 1 + 11 * ((γ 0 1 : ℤ) : ℂ) ^ 2 := by
    exact_mod_cast congrArg (fun n : ℤ => (n : ℂ)) hAD
  have hsymc : ((γ 1 0 : ℤ) : ℂ) = 11 * ((γ 0 1 : ℤ) : ℂ) := by exact_mod_cast hsym
  have hAne : ((γ 0 0 : ℤ) : ℂ) ≠ 0 := by
    exact_mod_cast (Int.cast_ne_zero (α := ℂ)).mpr hA.ne'

  obtain ⟨s, hs_def⟩ : ∃ s : ℂ, s = (Real.sqrt 11 : ℂ) * Complex.I := ⟨_, rfl⟩
  have hs2 : s ^ 2 = -11 := by rw [hs_def]; exact sqrt_eleven_mul_I_sq

  obtain ⟨z₀, hz₀_def⟩ :
      ∃ z : ℂ, z = (-(11 * ((γ 0 1 : ℤ) : ℂ)) + s) / (11 * ((γ 0 0 : ℤ) : ℂ)) := ⟨_, rfl⟩
  have h11A : (11 : ℂ) * ((γ 0 0 : ℤ) : ℂ) ≠ 0 := mul_ne_zero (by norm_num) hAne
  have hz₀_mul : 11 * ((γ 0 0 : ℤ) : ℂ) * z₀ = -(11 * ((γ 0 1 : ℤ) : ℂ)) + s := by
    rw [hz₀_def]
    field_simp

  have hz₀ : z₀ ∈ ℍₒ := by
    show (0 : ℝ) < z₀.im
    have hnum : (-(11 * ((γ 0 1 : ℤ) : ℂ)) + s).im = Real.sqrt 11 := by
      rw [hs_def]
      simp
    have hden : (11 : ℂ) * ((γ 0 0 : ℤ) : ℂ) = (((11 * γ 0 0 : ℤ)) : ℂ) := by push_cast; ring
    rw [hz₀_def, hden, Complex.div_intCast_im, hnum]
    apply div_pos (Real.sqrt_pos.mpr (by norm_num))
    exact_mod_cast Int.mul_pos (by norm_num) hA
  have hz₀ne : z₀ ≠ 0 := by
    intro h
    rw [h] at hz₀
    simp only [Set.mem_setOf_eq, Complex.zero_im, lt_self_iff_false] at hz₀

  have key1 : 11 * ((γ 0 0 : ℤ) : ℂ) * z₀ ^ 2 + 22 * ((γ 0 1 : ℤ) : ℂ) * z₀
      + ((γ 1 1 : ℤ) : ℂ) = 0 := by
    apply mul_left_cancel₀ h11A
    rw [mul_zero]
    calc 11 * ((γ 0 0 : ℤ) : ℂ)
          * (11 * ((γ 0 0 : ℤ) : ℂ) * z₀ ^ 2 + 22 * ((γ 0 1 : ℤ) : ℂ) * z₀ + ((γ 1 1 : ℤ) : ℂ))
        = (11 * ((γ 0 0 : ℤ) : ℂ) * z₀) ^ 2
            + 22 * ((γ 0 1 : ℤ) : ℂ) * (11 * ((γ 0 0 : ℤ) : ℂ) * z₀)
            + 11 * (((γ 0 0 : ℤ) : ℂ) * ((γ 1 1 : ℤ) : ℂ)) := by ring
      _ = (-(11 * ((γ 0 1 : ℤ) : ℂ)) + s) ^ 2
            + 22 * ((γ 0 1 : ℤ) : ℂ) * (-(11 * ((γ 0 1 : ℤ) : ℂ)) + s)
            + 11 * (1 + 11 * ((γ 0 1 : ℤ) : ℂ) ^ 2) := by rw [hz₀_mul, hADc]
      _ = 0 := by linear_combination hs2

  have key2 : (11 * ((γ 0 1 : ℤ) : ℂ) * z₀ + ((γ 1 1 : ℤ) : ℂ)) ^ 2 = -(11 * z₀ ^ 2) := by

    have h1 : 11 * ((γ 0 1 : ℤ) : ℂ) * z₀ + ((γ 1 1 : ℤ) : ℂ) = -(z₀ * s) := by
      linear_combination key1 - z₀ * hz₀_mul
    rw [h1, neg_sq, mul_pow, hs2]
    ring

  have hden : 11 * ((γ 0 1 : ℤ) : ℂ) * z₀ + ((γ 1 1 : ℤ) : ℂ) ≠ 0 := by
    intro h
    have h0 : (11 : ℂ) * z₀ ^ 2 = 0 := by
      linear_combination key2 - (11 * ((γ 0 1 : ℤ) : ℂ) * z₀ + ((γ 1 1 : ℤ) : ℂ)) * h
    exact (mul_ne_zero (by norm_num) (pow_ne_zero 2 hz₀ne)) h0
  have h11z : (11 : ℂ) * z₀ ≠ 0 := mul_ne_zero (by norm_num) hz₀ne

  set τ₀ : ℍ := ⟨z₀, hz₀⟩
  have hcoe : (τ₀ : ℂ) = z₀ := rfl

  have hsmul : ((γ • τ₀ : ℍ) : ℂ) = -1 / (11 * z₀) := by
    rw [UpperHalfPlane.coe_specialLinearGroup_apply]
    simp only [eq_intCast]
    push_cast
    rw [hcoe, hsymc, div_eq_div_iff hden h11z]
    linear_combination key1

  have hdenom : UpperHalfPlane.denom γ τ₀ = 11 * ((γ 0 1 : ℤ) : ℂ) * z₀ + ((γ 1 1 : ℤ) : ℂ) := by
    rw [ModularGroup.denom_apply, hcoe, hsymc]

  have hlaw := etaProductEleven_smul hγ τ₀
  rw [hsmul, hcoe, etaProductEleven_fricke hz₀, hdenom] at hlaw
  rw [show (2 : ℤ) = ((2 : ℕ) : ℤ) from rfl, zpow_natCast, key2] at hlaw

  have hX : -(11 * z₀ ^ 2) * etaProductEleven z₀ ≠ 0 := by
    apply mul_ne_zero
    · simpa using mul_ne_zero (show (11 : ℂ) ≠ 0 by norm_num) (pow_ne_zero 2 hz₀ne)
    · exact etaProductEleven_ne_zero hz₀
  have h1 : (1 : ℂ) * (-(11 * z₀ ^ 2) * etaProductEleven z₀)
      = etaMultiplier γ * (-(11 * z₀ ^ 2) * etaProductEleven z₀) := by
    rw [one_mul]
    exact hlaw
  exact (mul_right_cancel₀ hX h1).symm

end Fricke
p2m_reactivate "P2MW.S_ModularForm_etaProductEleven_eq_qParam_mul_tprod.ModularCurve P2MW.S_ModularForm_etaProductEleven_eq_qParam_mul_tprod.ModularCurve.Gamma0Eleven"

section Generators

open ModularCurve.Gamma0Eleven

private lemma eq_one_of_mul_left {g h : SL(2, ℤ)} (hg : g ∈ Gamma0 11) (hh : h ∈ Gamma0 11)
    (h1 : etaMultiplier (h * g) = 1) (h2 : etaMultiplier h = 1) : etaMultiplier g = 1 := by
  rw [etaMultiplier_mul hh hg, h2, one_mul] at h1
  exact h1

private lemma eq_one_of_mul_right {g h : SL(2, ℤ)} (hg : g ∈ Gamma0 11) (hh : h ∈ Gamma0 11)
    (h1 : etaMultiplier (g * h) = 1) (h2 : etaMultiplier h = 1) : etaMultiplier g = 1 := by
  rw [etaMultiplier_mul hg hh, h2, mul_one] at h1
  exact h1

private lemma schreierGen_T_eq_one : ∀ k : ZMod 11, k ≠ 10 →
    schreierGen (some k) ModularGroup.T = 1 := by decide +kernel

end Generators
p2m_reactivate "P2MW.S_ModularForm_etaProductEleven_eq_qParam_mul_tprod.ModularCurve P2MW.S_ModularForm_etaProductEleven_eq_qParam_mul_tprod.ModularCurve.Gamma0Eleven"

end ModularCurve
p2m_reactivate "P2MW.S_ModularForm_etaProductEleven_eq_qParam_mul_tprod.ModularCurve P2MW.S_ModularForm_etaProductEleven_eq_qParam_mul_tprod.ModularCurve.Gamma0Eleven"

namespace ModularCurve

open OnePoint Matrix.SpecialLinearGroup

private lemma zpow_neg_two_pow_twelve {x : ℂ} (hx : x ≠ 0) :
    (x ^ (-2 : ℤ)) ^ (12 : ℕ) = x ^ (-12 : ℤ) * x ^ (-12 : ℤ) := by
  rw [← zpow_natCast (x ^ (-2 : ℤ)) 12, ← zpow_mul, ← zpow_add₀ hx]
  norm_num

end ModularCurve
p2m_reactivate "P2MW.S_ModularForm_etaProductEleven_eq_qParam_mul_tprod.ModularCurve P2MW.S_ModularForm_etaProductEleven_eq_qParam_mul_tprod.ModularCurve.Gamma0Eleven"

theorem solution (z : ℂ) :
    ModularForm.eta z ^ 2 * ModularForm.eta (11 * z) ^ 2 =
      Function.Periodic.qParam 1 z *
        ((∏' n : ℕ, (1 - ModularForm.eta_q n z)) ^ 2 *
          (∏' n : ℕ, (1 - ModularForm.eta_q n (11 * z))) ^ 2) :=
  ModularCurve.etaProductEleven_eq_q_prod z

end
end S_ModularForm_etaProductEleven_eq_qParam_mul_tprod
end P2MW

-- merged from Theorems/Thm_ModularForm_etaProductEleven_eq_qParam_mul_tprod.lean
section
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

theorem ModularForm.etaProductEleven_eq_qParam_mul_tprod (z : ℂ) :
    ModularForm.eta z ^ 2 * ModularForm.eta (11 * z) ^ 2 =
      Function.Periodic.qParam 1 z *
        ((∏' n : ℕ, (1 - ModularForm.eta_q n z)) ^ 2 *
          (∏' n : ℕ, (1 - ModularForm.eta_q n (11 * z))) ^ 2) := by p2m_exact_reverting @_root_.P2MW.S_ModularForm_etaProductEleven_eq_qParam_mul_tprod.solution

end
