import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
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
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Seq.Defs
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.FDeriv.Star
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Complex.UpperHalfPlane.Manifold
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Filtered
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
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.GroupTheory.PushoutI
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
import Mathlib.NumberTheory.ModularForms.BoundedAtCusp
import Mathlib.NumberTheory.ModularForms.SlashInvariantForms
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
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularForm_HeckeOperator
import Definitions.Def_Gamma0Away
import Definitions.Def_IharaIota
import Definitions.Def_IharaAmalgam
import Definitions.Def_IharaAmalgamMap
import Theorems.Thm_Ihara_amalgamToGamma0Away_surjective
namespace P2MW.S_CuspForm_vadd_inv_pow_eq_of_slash_heckeDiagMatrix_invariant

open CongruenceSubgroup ModularForm UpperHalfPlane
open scoped ModularForm UpperHalfPlane MatrixGroups

namespace IharaSlashB2a

open Ihara

def slashStab (k : ℤ) (f : ℍ → ℂ) : Subgroup (GL (Fin 2) ℝ) where
  carrier := {g | f ∣[k] g = f}
  one_mem' := SlashAction.slash_one k f
  mul_mem' := by
    intro a b ha hb
    simp only [Set.mem_setOf_eq] at ha hb ⊢
    rw [SlashAction.slash_mul, ha, hb]
  inv_mem' := by
    intro a ha
    simp only [Set.mem_setOf_eq] at ha ⊢
    calc f ∣[k] a⁻¹ = (f ∣[k] a) ∣[k] a⁻¹ := by rw [ha]
      _ = f := by rw [← SlashAction.slash_mul, mul_inv_cancel, SlashAction.slash_one]

theorem mem_slashStab {k : ℤ} {f : ℍ → ℂ} {g : GL (Fin 2) ℝ} : g ∈ slashStab k f ↔ f ∣[k] g = f :=
  Iff.rfl

noncomputable def transGL (s : ℝ) : GL (Fin 2) ℝ := upperTriangularGL 1 s 1 (by norm_num)

theorem val_transGL (s : ℝ) : ((transGL s : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) = !![1, s; 0, 1] := rfl

theorem det_transGL (s : ℝ) : ((transGL s).det : ℝ) = 1 := by
  rw [Matrix.GeneralLinearGroup.val_det_apply, val_transGL, Matrix.det_fin_two_of]; ring

theorem slash_transGL_apply (k : ℤ) (s : ℝ) (f : ℍ → ℂ) (τ : ℍ) :
    (f ∣[k] transGL s) τ = f (s +ᵥ τ) := by
  have hdetpos : 0 < ((transGL s).det : ℝ) := by rw [det_transGL]; exact one_pos
  have hσ : UpperHalfPlane.σ (transGL s) = .refl ℝ ℂ := by
    rw [UpperHalfPlane.σ, if_pos hdetpos]
  have hdenom : UpperHalfPlane.denom (transGL s) τ = 1 := by
    simp [UpperHalfPlane.denom, val_transGL]
  have hsmul : (transGL s) • τ = s +ᵥ τ := by
    apply UpperHalfPlane.ext
    rw [UpperHalfPlane.coe_smul_of_det_pos hdetpos, UpperHalfPlane.coe_vadd]
    simp [UpperHalfPlane.num, UpperHalfPlane.denom, val_transGL, add_comm]
  rw [ModularForm.slash_apply, hσ, det_transGL, hdenom, hsmul]
  simp

variable (q : ℕ) (hq : q ≠ 0)

noncomputable def awayToReal : ZAway q →+* ℝ :=
  IsLocalization.Away.lift (q : ℤ) (g := Int.castRingHom ℝ)
    (by rw [eq_intCast, Int.cast_natCast]; exact isUnit_iff_ne_zero.mpr (Nat.cast_ne_zero.mpr hq))

theorem awayToReal_algebraMap (a : ℤ) : awayToReal q hq (algebraMap ℤ (ZAway q) a) = a := by
  rw [awayToReal, IsLocalization.Away.lift_eq, eq_intCast]

theorem awayToReal_invSelf :
    awayToReal q hq (IsLocalization.Away.invSelf (S := ZAway q) (q : ℤ)) = (q : ℝ)⁻¹ := by
  have h := congrArg (awayToReal q hq) (q_mul_invSelf q)
  rw [map_mul, map_one, map_natCast] at h
  exact (inv_eq_of_mul_eq_one_right h).symm

noncomputable def rho : SL(2, ZAway q) →* GL (Fin 2) ℝ :=
  (Matrix.SpecialLinearGroup.toGL : SL(2, ℝ) →* GL (Fin 2) ℝ).comp
    (Matrix.SpecialLinearGroup.map (awayToReal q hq))

theorem rho_apply_coe (g : SL(2, ZAway q)) :
    ((rho q hq g : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) =
      ((g : SL(2, ZAway q)) : Matrix (Fin 2) (Fin 2) (ZAway q)).map (awayToReal q hq) :=
  rfl

theorem map_wMat : (wMat q).map (awayToReal q hq) = !![(1 : ℝ), 0; 0, (q : ℝ)] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [wMat]

theorem map_wMatInv : (wMatInv q).map (awayToReal q hq) = !![(1 : ℝ), 0; 0, (q : ℝ)⁻¹] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [wMatInv, awayToReal_invSelf]

theorem rho_wConj_mul (v : SL(2, ZAway q)) :
    rho q hq (wConj q v) * heckeDiagMatrix q = heckeDiagMatrix q * rho q hq v := by
  have hq0 : (q : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hq
  refine Matrix.GeneralLinearGroup.ext fun i j => ?_
  rw [Units.val_mul, Units.val_mul, val_heckeDiagMatrix hq, rho_apply_coe, rho_apply_coe,
    show ((wConj q v : SL(2, ZAway q)) : Matrix (Fin 2) (Fin 2) (ZAway q)) = wMatInv q * v * wMat q from rfl,
    Matrix.map_mul, Matrix.map_mul, map_wMat, map_wMatInv,
    Matrix.eta_fin_two (((v : SL(2, ZAway q)) : Matrix (Fin 2) (Fin 2) (ZAway q)).map (awayToReal q hq))]
  simp only [Matrix.mul_fin_two]
  fin_cases i <;> fin_cases j <;> (simp; try field_simp; try ring)

theorem rho_wConj_eq (v : SL(2, ZAway q)) :
    rho q hq (wConj q v) = heckeDiagMatrix q * rho q hq v * (heckeDiagMatrix q)⁻¹ :=
  eq_mul_inv_of_mul_eq (rho_wConj_mul q hq v)

theorem rho_vertexZero (R : ℕ) (g : Gamma0 R) :
    rho q hq (vertexZero R q g) = Matrix.SpecialLinearGroup.mapGL ℝ (g : SL(2, ℤ)) := by
  refine Matrix.GeneralLinearGroup.ext fun i j => ?_
  rw [rho_apply_coe, coe_vertexZero, Matrix.map_apply, Matrix.map_apply, awayToReal_algebraMap]
  show ((g : SL(2, ℤ)) i j : ℝ) = algebraMap ℤ ℝ ((g : SL(2, ℤ)) i j)
  simp

end IharaSlashB2a

open IharaSlashB2a Ihara in
theorem solution
    {R q' : ℕ} [NeZero R] (hq' : q'.Prime) (hq'R : ¬ q' ∣ R) (k : ℤ)
    (y : CuspForm ((Gamma0 R : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)) k)
    (hy : ∀ γ ∈ ((Gamma0 R : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)),
      ((⇑y : ℍ → ℂ) ∣[k] heckeDiagMatrix q') ∣[k] γ = (⇑y : ℍ → ℂ) ∣[k] heckeDiagMatrix q')
    (j : ℕ) (τ : ℍ) :
    y ((((q' : ℝ) ^ j)⁻¹) +ᵥ τ) = y τ := by
  have hq0 : q' ≠ 0 := hq'.ne_zero
  have hcop : Nat.Coprime R q' := ((Nat.Prime.coprime_iff_not_dvd hq').2 hq'R).symm
  have hmemΓ : ∀ g : Gamma0 R, Matrix.SpecialLinearGroup.mapGL ℝ (g : SL(2, ℤ)) ∈
      ((Gamma0 R : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)) :=
    fun g => Subgroup.mem_map_of_mem (Matrix.SpecialLinearGroup.mapGL ℝ) g.2

  have hV0 : ∀ g : Gamma0 R, (⇑y : ℍ → ℂ) ∣[k] rho q' hq0 (vertexZero R q' g) = ⇑y := fun g => by
    rw [rho_vertexZero]
    exact SlashInvariantFormClass.slash_action_eq y _ (hmemΓ g)
  have hV1 : ∀ g : Gamma0 R, (⇑y : ℍ → ℂ) ∣[k] rho q' hq0 (wConj q' (vertexZero R q' g)) = ⇑y := fun g => by
    rw [rho_wConj_eq, rho_vertexZero, SlashAction.slash_mul, SlashAction.slash_mul, hy _ (hmemΓ g),
      ← SlashAction.slash_mul, mul_inv_cancel, SlashAction.slash_one]

  let K : Subgroup SL(2, ZAway q') :=
    (slashStab k (⇑y : ℍ → ℂ)).comap ((rho q' hq0).comp (wConj q').toMonoidHom)
  have hKmem : ∀ v : SL(2, ZAway q'), v ∈ K ↔ (⇑y : ℍ → ℂ) ∣[k] rho q' hq0 (wConj q' v) = ⇑y := fun v => by
    rw [Subgroup.mem_comap, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, mem_slashStab]
  have hv1 : ∀ g : Gamma0 R, wConj q' (vertexOne R q' g) = vertexZero R q' g := fun g => by
    rw [Ihara.vertexOne, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, MulEquiv.apply_symm_apply]
  have hK : (amalgamToAway R q').range ≤ K := by
    rw [MonoidHom.range_eq_map, ← iharaVertex_range_sup, Subgroup.map_sup, sup_le_iff,
      MonoidHom.map_range, MonoidHom.map_range]
    constructor
    · rintro _ ⟨g, rfl⟩
      rw [MonoidHom.comp_apply, amalgamToAway_vertex_zero, hKmem]
      exact hV1 g
    · rintro _ ⟨g, rfl⟩
      rw [MonoidHom.comp_apply, amalgamToAway_vertex_one, hKmem, hv1]
      exact hV0 g

  obtain ⟨t, ht⟩ : ∃ t : ZAway q', t = IsLocalization.Away.invSelf (S := ZAway q') (q' : ℤ) ^ j := ⟨_, rfl⟩
  have hdet : Matrix.det !![(1 : ZAway q'), t; 0, 1] = 1 := by
    rw [Matrix.det_fin_two_of, mul_one, mul_zero, sub_zero]
  obtain ⟨u, hu_def⟩ : ∃ u : SL(2, ZAway q'), u = ⟨!![(1 : ZAway q'), t; 0, 1], hdet⟩ := ⟨_, rfl⟩
  have hu' : (wConj q').symm u ∈ Gamma0Away R q' := by
    rw [mem_Gamma0Away]
    rw [wConj_symm_coe, wMat_mul_mul_wMatInv, hu_def]
    simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.empty_val', Matrix.cons_val_fin_one, mul_zero]
    exact dvd_zero _
  obtain ⟨a, ha⟩ := Ihara.amalgamToGamma0Away_surjective R q' hcop hq' ⟨_, hu'⟩
  have ha' : amalgamToAway R q' a = (wConj q').symm u := by
    rw [← coe_amalgamToGamma0Away, ha]
  have hu : (⇑y : ℍ → ℂ) ∣[k] rho q' hq0 u = ⇑y := by
    have h1 := (hKmem _).1 (hK (MonoidHom.mem_range.mpr ⟨a, rfl⟩))
    rw [ha', MulEquiv.apply_symm_apply] at h1
    exact h1

  have hρu : rho q' hq0 u = transGL (((q' : ℝ) ^ j)⁻¹) := by
    refine Matrix.GeneralLinearGroup.ext fun a b => ?_
    rw [val_transGL, rho_apply_coe, Matrix.map_apply, hu_def]
    fin_cases a <;> fin_cases b <;> simp [ht, map_pow, awayToReal_invSelf, inv_pow]
  have key := congrFun hu τ
  rw [hρu, slash_transGL_apply] at key
  exact key
