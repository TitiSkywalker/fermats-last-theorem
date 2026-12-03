import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.Seq.Defs
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_CohCarrier_Lower
import Definitions.Def_CohCarrier_Fricke
import P2M.Util
namespace P2MW.S_CohCarrier_frickeH1_heckeTlower_eq_heckeT_frickeH1

set_option autoImplicit false

open Matrix Matrix.SpecialLinearGroup CongruenceSubgroup
open scoped MatrixGroups

namespace FrickeHecke

section TransferNat

variable {G G' : Type*} [Group G] [Group G'] (e : G ≃* G')
  (K : Subgroup G) (K' : Subgroup G') (hK : ∀ x, e x ∈ K' ↔ x ∈ K)

def resK : K →* K' where
  toFun x := ⟨e x, (hK x).mpr x.2⟩
  map_one' := Subtype.ext (by simp)
  map_mul' x y := Subtype.ext (by simp)

@[scoped simp] theorem coe_resK (x : K) : ((resK e K K' hK x : K') : G') = e x := rfl

def quotEquiv : G ⧸ K ≃ G' ⧸ K' :=
  Quotient.congr e.toEquiv fun a b => by
    rw [QuotientGroup.leftRel_apply, QuotientGroup.leftRel_apply, ← hK, map_mul, map_inv]
    rfl

theorem quotEquiv_mk (x : G) :
    quotEquiv e K K' hK (QuotientGroup.mk x) = QuotientGroup.mk (e x) := rfl

theorem quotEquiv_smul (g : G) (q : G ⧸ K) :
    quotEquiv e K K' hK (g • q) = e g • quotEquiv e K K' hK q := by
  induction q using QuotientGroup.induction_on with
  | H x =>
    rw [MulAction.Quotient.smul_mk, quotEquiv_mk, quotEquiv_mk, MulAction.Quotient.smul_mk, smul_eq_mul,
      smul_eq_mul, map_mul]

variable {C : Type*} [CommGroup C]

theorem transfer_comp_resK [K.FiniteIndex] [K'.FiniteIndex] (ψ : K' →* C) (g : G) :
    MonoidHom.transfer (ψ.comp (resK e K K' hK)) g = MonoidHom.transfer ψ (e g) := by
  classical
  letI := K.fintypeQuotientOfFiniteIndex
  letI := K'.fintypeQuotientOfFiniteIndex

  set f : G ⧸ K → G := Quotient.out with hfdef
  have hf : ∀ q, (f q : G ⧸ K) = q := fun q => Quotient.out_eq q
  set ē := quotEquiv e K K' hK with hē
  set f' : G' ⧸ K' → G' := fun q' => e (f (ē.symm q')) with hf'def
  have hf' : ∀ q', (f' q' : G' ⧸ K') = q' := by
    intro q'
    show QuotientGroup.mk (e (f (ē.symm q'))) = q'
    rw [← quotEquiv_mk e K K' hK, hf, ← hē, Equiv.apply_symm_apply]
  let T : K.LeftTransversal := ⟨Set.range f, Subgroup.isComplement_range_left hf⟩
  let T' : K'.LeftTransversal := ⟨Set.range f', Subgroup.isComplement_range_left hf'⟩
  rw [MonoidHom.transfer_def _ T g, MonoidHom.transfer_def _ T' (e g)]
  simp only [Subgroup.leftTransversals.diff]
  refine Fintype.prod_equiv ē _ _ fun x => ?_
  rw [MonoidHom.comp_apply]
  congr 1
  apply Subtype.ext
  show e ((T.2.leftQuotientEquiv x : G)⁻¹ * ((g • T).2.leftQuotientEquiv x : G)) =
    (T'.2.leftQuotientEquiv (ē x) : G')⁻¹ * ((e g • T').2.leftQuotientEquiv (ē x) : G')
  rw [map_mul, map_inv, Subgroup.smul_apply_eq_smul_apply_inv_smul,
    Subgroup.smul_apply_eq_smul_apply_inv_smul]
  have e1 : (T.2.leftQuotientEquiv x : G) = f x := Subgroup.IsComplement.leftQuotientEquiv_apply hf x
  have e2 : (T.2.leftQuotientEquiv (g⁻¹ • x) : G) = f (g⁻¹ • x) := Subgroup.IsComplement.leftQuotientEquiv_apply hf _
  have e3 : (T'.2.leftQuotientEquiv (ē x) : G') = f' (ē x) := Subgroup.IsComplement.leftQuotientEquiv_apply hf' _
  have e4 : (T'.2.leftQuotientEquiv ((e g)⁻¹ • ē x) : G') = f' ((e g)⁻¹ • ē x) :=
    Subgroup.IsComplement.leftQuotientEquiv_apply hf' _
  rw [e1, e2, e3, e4]
  have hsm : (e g)⁻¹ • ē x = ē (g⁻¹ • x) := by rw [hē, quotEquiv_smul, map_inv]
  rw [hsm, hf'def]
  simp only [Equiv.symm_apply_apply, smul_eq_mul, map_mul]

end TransferNat

section Fricke

variable (N : ℕ) [NeZero N] (H : Subgroup (ZMod N)ˣ) (q : ℕ) [NeZero q]

open CohCarrier

omit [NeZero q] in

theorem frickeEquiv_mem_lower_iff (γ : ↥(GammaH N H)) :
    frickeEquiv N H γ ∈ GammaHLower N H q ↔ γ ∈ GammaHUpper N H q := by
  rw [GammaHLower, Subgroup.mem_subgroupOf, Gamma0_mem, GammaHUpper, Subgroup.mem_subgroupOf,
    mem_Gamma0Upper, frickeEquiv_apply, coe_frickeHom, frickeMat_apply_10, Int.cast_neg, neg_eq_zero,
    ZMod.intCast_zmod_eq_zero_iff_dvd, ZMod.intCast_zmod_eq_zero_iff_dvd]
  have hN : (N : ℤ) ≠ 0 := by exact_mod_cast NeZero.ne N
  push_cast
  rw [mul_comm (q : ℤ) (N : ℤ)]
  exact Int.mul_dvd_mul_iff_left hN

theorem frickeMat_conjUpperMat (A : SL(2, ℤ)) (hA : (N : ℤ) ∣ A 1 0) (hq : (q : ℤ) ∣ A 0 1)
    (h1 : (N : ℤ) ∣ (conjUpperMat q A hq) 1 0) (h2 : (q : ℤ) ∣ (frickeMat N A hA) 1 0) :
    frickeMat N (conjUpperMat q A hq) h1 = conjLowerMat q (frickeMat N A hA) h2 := by
  have hN : (N : ℤ) ≠ 0 := by exact_mod_cast NeZero.ne N
  have hq0 : (q : ℤ) ≠ 0 := by exact_mod_cast NeZero.ne q
  apply Matrix.SpecialLinearGroup.ext
  intro i j
  fin_cases i <;> fin_cases j <;> simp [frickeMat, conjUpperMat, conjLowerMat]
  ·
    obtain ⟨c, hc⟩ := hA
    rw [hc, mul_comm ((N : ℤ) * c) (q : ℤ), ← mul_assoc, mul_comm (q : ℤ) (N : ℤ), mul_assoc,
      Int.mul_ediv_cancel_left _ hN, Int.mul_ediv_cancel_left _ hN]
    ring
  ·
    obtain ⟨b, hb⟩ := hq
    rw [hb, Int.mul_ediv_cancel_left _ hq0, show (N : ℤ) * ((q : ℤ) * b) = (q : ℤ) * ((N : ℤ) * b) by ring,
      Int.neg_ediv_of_dvd (Dvd.intro _ rfl), Int.mul_ediv_cancel_left _ hq0]

theorem frickeEquiv_conjL (γ : ↥(GammaHUpper N H q)) :
    frickeEquiv N H (conjL N H q γ) =
      conjLowerL N H q (resK (frickeEquiv N H) (GammaHUpper N H q) (GammaHLower N H q)
        (frickeEquiv_mem_lower_iff N H q) γ) := by
  apply Subtype.ext
  exact frickeMat_conjUpperMat N q _ (N_dvd_of_mem_GammaH N H (γ : ↥(GammaH N H)))
    (dvd_of_mem_GammaHUpper N H q γ) (N_dvd_of_mem_GammaH N H (conjL N H q γ))
    (dvd_of_mem_GammaHLower N H q (resK (frickeEquiv N H) (GammaHUpper N H q) (GammaHLower N H q)
      (frickeEquiv_mem_lower_iff N H q) γ))

end Fricke

section Assembly

variable (N : ℕ) [NeZero N] (H : Subgroup (ZMod N)ˣ) (q : ℕ) [NeZero q] (A : Type*) [AddCommGroup A]

open CohCarrier

omit [NeZero N] in
theorem heckeT_apply_ofMul (φ : H1 N H A) (g : ↥(GammaH N H)) :
    heckeT N H q A φ (Additive.ofMul g) =
      Multiplicative.toAdd (MonoidHom.transfer
        ((AddMonoidHom.toMultiplicativeRight φ).comp (conjL N H q)) g) := rfl

theorem heckeTlower_apply_ofMul (φ : H1 N H A) (g : ↥(GammaH N H)) :
    heckeTlower N H q A φ (Additive.ofMul g) =
      Multiplicative.toAdd (MonoidHom.transfer
        ((AddMonoidHom.toMultiplicativeRight φ).comp (conjLowerL N H q)) g) := rfl

theorem comp_conjL_frickeH1 (φ : H1 N H A) :
    (AddMonoidHom.toMultiplicativeRight (frickeH1 N H A φ)).comp (conjL N H q) =
      ((AddMonoidHom.toMultiplicativeRight φ).comp (conjLowerL N H q)).comp
        (resK (frickeEquiv N H) (GammaHUpper N H q) (GammaHLower N H q)
          (frickeEquiv_mem_lower_iff N H q)) := by
  refine MonoidHom.ext fun γ => ?_
  simp only [MonoidHom.comp_apply, AddMonoidHom.toMultiplicativeRight_apply_apply, frickeH1_apply]
  congr 2
  rw [← frickeEquiv_apply, frickeEquiv_conjL]

theorem main (φ : H1 N H A) :
    frickeH1 N H A (heckeTlower N H q A φ) = heckeT N H q A (frickeH1 N H A φ) := by
  refine AddMonoidHom.ext fun a => ?_
  obtain ⟨g, rfl⟩ : ∃ g : ↥(GammaH N H), Additive.ofMul g = a := ⟨Additive.toMul a, rfl⟩
  rw [frickeH1_apply, heckeTlower_apply_ofMul, heckeT_apply_ofMul, comp_conjL_frickeH1,
    transfer_comp_resK, frickeEquiv_apply]

end Assembly

end FrickeHecke
p2m_reactivate "P2MW.S_CohCarrier_frickeH1_heckeTlower_eq_heckeT_frickeH1.FrickeHecke"

theorem solution
    (N : ℕ) [NeZero N] (H : Subgroup (ZMod N)ˣ) (q : ℕ) [NeZero q]
    (A : Type*) [AddCommGroup A] (φ : CohCarrier.H1 N H A) :
    CohCarrier.frickeH1 N H A (CohCarrier.heckeTlower N H q A φ) =
      CohCarrier.heckeT N H q A (CohCarrier.frickeH1 N H A φ) :=
  FrickeHecke.main N H q A φ
