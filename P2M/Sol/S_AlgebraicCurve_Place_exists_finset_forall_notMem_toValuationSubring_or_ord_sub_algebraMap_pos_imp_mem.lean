import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib
import Definitions.Def_GaloisRep_Residual
import Definitions.Def_HeckeGalois_EichlerShimura
import Lean.Compiler.LCNF.Main
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinDo.For
import Lean.Elab.BuiltinDo.If
import Lean.Elab.BuiltinDo.Jump
import Lean.Elab.BuiltinDo.Let
import Lean.Elab.BuiltinDo.Match
import Lean.Elab.BuiltinDo.MatchExpr
import Lean.Elab.BuiltinDo.Misc
import Lean.Elab.BuiltinDo.Repeat
import Lean.Elab.BuiltinDo.TryCatch
import Lean.Elab.BuiltinEvalCommand
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.DocString
import Lean.Elab.ErrorExplanation
import Lean.Elab.Extra
import Lean.Elab.GenInjective
import Lean.Elab.GuardMsgs
import Lean.Elab.Idbg
import Lean.Elab.Inductive
import Lean.Elab.InfoTrees
import Lean.Elab.InheritDoc
import Lean.Elab.LetRec
import Lean.Elab.Macro
import Lean.Elab.MacroRules
import Lean.Elab.MatchExpr
import Lean.Elab.Mixfix
import Lean.Elab.Print
import Lean.Elab.Quotation
import Lean.Elab.RecommendedSpelling
import Lean.Elab.StructInst
import Lean.Elab.Structure
import Lean.Elab.Tactic.AsAuxLemma
import Lean.Elab.Tactic.BVDecide.BVTrace
import Lean.Elab.Tactic.BVDecide.Normalize
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Rewrite
import Lean.Elab.Tactic.Conv.Unfold
import Lean.Elab.Tactic.Decide
import Lean.Elab.Tactic.DiscrTreeKey
import Lean.Elab.Tactic.Do.Internal.VCGen.Frontend
import Lean.Elab.Tactic.Do.ProofMode.Cases
import Lean.Elab.Tactic.Do.ProofMode.Clear
import Lean.Elab.Tactic.Do.ProofMode.Constructor
import Lean.Elab.Tactic.Do.ProofMode.Delab
import Lean.Elab.Tactic.Do.ProofMode.Exfalso
import Lean.Elab.Tactic.Do.ProofMode.Have
import Lean.Elab.Tactic.Do.ProofMode.LeftRight
import Lean.Elab.Tactic.Do.ProofMode.Refine
import Lean.Elab.Tactic.Do.ProofMode.RenameI
import Lean.Elab.Tactic.Do.ProofMode.Revert
import Lean.Elab.Tactic.Do.ProofMode.Specialize
import Lean.Elab.Tactic.Do.Spec
import Lean.Elab.Tactic.Do.Syntax
import Lean.Elab.Tactic.ExposeNames
import Lean.Elab.Tactic.Generalize
import Lean.Elab.Tactic.Grind.BuiltinTactic
import Lean.Elab.Tactic.Grind.Cbv
import Lean.Elab.Tactic.Grind.DSimp
import Lean.Elab.Tactic.Grind.DSimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Have
import Lean.Elab.Tactic.Grind.Lint
import Lean.Elab.Tactic.Grind.RegisterSymDSimp
import Lean.Elab.Tactic.Grind.RegisterSymSimp
import Lean.Elab.Tactic.Grind.Rewrite
import Lean.Elab.Tactic.Grind.ShowState
import Lean.Elab.Tactic.Grind.SimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Sym
import Lean.Elab.Tactic.Grind.Trace
import Lean.Elab.Tactic.Guard
import Lean.Elab.Tactic.Impossible
import Lean.Elab.Tactic.Injection
import Lean.Elab.Tactic.Match
import Lean.Elab.Tactic.NormCast
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Definitions.Def_AlgebraicCurve_DivisorPushPull
import Definitions.Def_AlgebraicCurve_RatFuncPlaces
import Definitions.Def_EllipticCurve_FrobeniusTrace
import Definitions.Def_FLTPrelim_Modularity
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Delta
import Lean.Elab.Tactic.Do.Internal.VCGen.Driver
import Lean.Elab.Tactic.Do.Internal.VCGen.FrameProcAttr
import Lean.Elab.Tactic.Do.ProofMode.Assumption
import Lean.Elab.Tactic.Do.ProofMode.Frame
import Lean.Elab.Tactic.Do.ProofMode.Intro
import Lean.Elab.Tactic.Do.ProofMode.Pure
import Lean.Elab.Tactic.Do.VCGen
import Lean.Elab.Tactic.Do.VCGen.SuggestInvariant
import Lean.Elab.Tactic.Grind.Filter
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Definitions.Def_AlgebraicCurve_Repartitions
import Definitions.Def_AlgebraicCurve_AdelicIndex
import Definitions.Def_AlgebraicCurve_PlacesOverDVR
import Definitions.Def_AlgebraicCurve_PoleDivisorPackage
import Definitions.Def_AlgebraicCurve_RatFuncPlaceClassification
import Definitions.Def_FreyPackage_GaloisRep
import Definitions.Def_WeierstrassCurve_ReductionMap
import Definitions.Def_AlgebraicCurve_RatFuncPlaceInfty
namespace P2MW.S_AlgebraicCurve_Place_exists_finset_forall_notMem_toValuationSubring_or_ord_sub_algebraMap_pos_imp_mem
attribute [-instance] AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions
attribute [-simp] WeierstrassCurve.reducePoint_zero WeierstrassCurve.Affine.Point.galoisRep_apply AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal AlgebraicCurve.RationalFunctionField.placeInfty_toValuationSubring AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none AlgebraicCurve.TranscendenceTower.mk.sizeOf_spec AlgebraicCurve.IntegralBasisInLSpace.mk.injEq AlgebraicCurve.TranscendenceTower.mk.injEq AlgebraicCurve.PoleDivisorPackage.mk.sizeOf_spec AlgebraicCurve.IntegralBasisInLSpace.mk.sizeOf_spec AlgebraicCurve.PoleDivisorPackage.mk.injEq

set_option autoImplicit false

open AlgebraicCurve IsLocalRing ModularCurve
open scoped MatrixGroups

theorem ExistsBadset.ord_nonneg_of_mem {K F : Type*} [Field K] [Field F] [Algebra K F]
    {w : Place K F} {f : F} (hf : f ∈ w.toValuationSubring) : 0 ≤ w.ord f := by
  rcases eq_or_ne f 0 with rfl | hf0
  · simp [Place.ord_zero]
  · by_contra hneg
    push Not at hneg
    haveI : IsDiscreteValuationRing w.toValuationSubring := by
      refine ⟨?_⟩
      intro hbot
      exact ValuationSubring.not_isField_of_ne_top (F := F) (A := w.toValuationSubring) w.ne_top'
        (IsLocalRing.isField_iff_maximalIdeal_eq.mpr hbot)
    obtain ⟨π, hπ⟩ := IsDiscreteValuationRing.exists_irreducible w.toValuationSubring
    obtain ⟨u, hu⟩ := w.exists_unit_mul_zpow hf0 hπ
    have hπF : (π : F) ≠ 0 := by
      simpa [ne_eq, ZeroMemClass.coe_eq_zero] using hπ.ne_zero
    set m : ℕ := (-(w.ord f)).toNat with hm_def
    have hmZ : (m : ℤ) = -(w.ord f) := by
      rw [hm_def]
      exact Int.toNat_of_nonneg (by omega)
    have hm1 : m ≠ 0 := by omega

    have hfm : (π : F) ^ m * f = ((u : w.toValuationSubring) : F) := by
      rw [hu, mul_comm ((u : w.toValuationSubring) : F) _, ← mul_assoc,
        ← zpow_natCast ((π : F)) m, ← zpow_add₀ hπF, hmZ]
      simp

    have hO : (π ^ m) * (⟨f, hf⟩ : w.toValuationSubring) = (u : w.toValuationSubring) := by
      ext
      push_cast
      exact hfm
    have hdvd : π ∣ (u : w.toValuationSubring) := by
      refine dvd_trans (dvd_pow_self π hm1) ⟨⟨f, hf⟩, hO.symm⟩
    exact hπ.not_isUnit (isUnit_of_dvd_unit hdvd u.isUnit)

theorem ExistsBadset.ord_neg_of_notMem {K F : Type*} [Field K] [Field F] [Algebra K F]
    {w : Place K F} {f : F} (hf : f ∉ w.toValuationSubring) : w.ord f < 0 := by
  have hf0 : f ≠ 0 := fun h => hf (h ▸ zero_mem _)
  have hinv : f⁻¹ ∈ w.toValuationSubring :=
    (w.toValuationSubring.mem_or_inv_mem f).resolve_left hf
  have h1 : 0 ≤ w.ord f⁻¹ := ExistsBadset.ord_nonneg_of_mem hinv
  rw [Place.ord_inv] at h1
  rcases (show w.ord f ≤ 0 by omega).lt_or_eq with h | h
  · exact h
  · exfalso
    haveI : IsDiscreteValuationRing w.toValuationSubring := by
      refine ⟨?_⟩
      intro hbot
      exact ValuationSubring.not_isField_of_ne_top (F := F) (A := w.toValuationSubring) w.ne_top'
        (IsLocalRing.isField_iff_maximalIdeal_eq.mpr hbot)
    obtain ⟨π, hπ⟩ := IsDiscreteValuationRing.exists_irreducible w.toValuationSubring
    obtain ⟨u, hu⟩ := w.exists_unit_mul_zpow (inv_ne_zero hf0) hπ
    have hordinv : w.ord f⁻¹ = 0 := by
      rw [Place.ord_inv, h, neg_zero]
    rw [hordinv, zpow_zero, mul_one] at hu
    have h2F : (((u⁻¹ : w.toValuationSubringˣ) : w.toValuationSubring) : F)
        * (((u : w.toValuationSubringˣ) : w.toValuationSubring) : F) = 1 := by
      have h2 := u.inv_mul
      have h3 := congrArg (fun z : w.toValuationSubring => (z : F)) h2
      push_cast at h3
      exact h3
    have hfval : f = (((u⁻¹ : w.toValuationSubringˣ) : w.toValuationSubring) : F) := by
      have h4 := congrArg Inv.inv hu
      rw [inv_inv] at h4
      rw [h4, eq_comm]
      exact eq_inv_of_mul_eq_one_left h2F
    rw [hfval] at hf
    exact hf (SetLike.coe_mem _)

theorem ExistsBadset.exists_finset_forall_notMem_or_ord_sub_pos_imp_mem
    {K F : Type*} [Field K] [Field F] [Algebra K F] [HasPrincipalDivisors K F]
    (jel : F) (hnc : ∀ c : K, jel ≠ algebraMap K F c) (S : Finset K) :
    ∃ T : Finset (Place K F), ∀ t : Place K F,
      (jel ∉ t.toValuationSubring ∨ ∃ s ∈ S, 0 < t.ord (jel - algebraMap K F s)) → t ∈ T := by
  classical
  have hjne : jel ≠ 0 := by
    intro h0
    exact hnc 0 (by rw [h0, map_zero])
  obtain ⟨Dinf, hDinf, -⟩ := HasPrincipalDivisors.exists_divisor (K := K) (F := F) jel hjne
  set Ds : K → Divisor K F :=
    fun s => if h : jel - algebraMap K F s ≠ 0 then
        (HasPrincipalDivisors.exists_divisor (K := K) (F := F) _ h).choose
      else 0 with hDs_def
  have hDs_spec : ∀ s (v : Place K F) (h : jel - algebraMap K F s ≠ 0),
      (Ds s) v = v.ord (jel - algebraMap K F s) := by
    intro s v h
    rw [hDs_def]
    simp only [dif_pos h]
    exact ((HasPrincipalDivisors.exists_divisor (K := K) (F := F) _ h).choose_spec).1 v
  refine ⟨Dinf.support ∪ S.biUnion (fun s => (Ds s).support), ?_⟩
  intro t ht
  rcases ht with hpole | ⟨s, hs, hzero⟩
  · refine Finset.mem_union_left _ ?_
    rw [Finsupp.mem_support_iff, hDinf t]
    have hneg := ExistsBadset.ord_neg_of_notMem hpole
    omega
  · refine Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨s, hs, ?_⟩)
    have hne : jel - algebraMap K F s ≠ 0 := by
      intro h0
      rw [h0, Place.ord_zero] at hzero
      omega
    rw [Finsupp.mem_support_iff, hDs_spec s t hne]
    omega

theorem solution
    {K F : Type*} [Field K] [Field F] [Algebra K F] [HasPrincipalDivisors K F]
    (x : F) (hx : ∀ c : K, x ≠ algebraMap K F c) (S : Finset K) :
    ∃ T : Finset (Place K F), ∀ t : Place K F,
      (x ∉ t.toValuationSubring ∨ ∃ s ∈ S, 0 < t.ord (x - algebraMap K F s)) → t ∈ T :=
  ExistsBadset.exists_finset_forall_notMem_or_ord_sub_pos_imp_mem x hx S
