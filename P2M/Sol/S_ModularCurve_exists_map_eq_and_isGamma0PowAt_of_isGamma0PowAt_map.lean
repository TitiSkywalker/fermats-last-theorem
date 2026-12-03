import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.DivisionPolynomial.Degree
import Mathlib
import Definitions.Def_ModularCurve_WeierstrassLevelCarrier
import Definitions.Def_ModularCurve_WeierstrassGamma0Pow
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
namespace P2MW.S_ModularCurve_exists_map_eq_and_isGamma0PowAt_of_isGamma0PowAt_map

set_option autoImplicit false

universe u

open Polynomial

namespace Gamma0PowExtendsAux

theorem exists_map_eq_of_monic_of_dvd_map
    {R₀ : Type u} [CommRing R₀] [IsDomain R₀] [IsIntegrallyClosed R₀]
    {K : Type u} [Field K] [Algebra R₀ K] [IsFractionRing R₀ K]
    {h' : Polynomial K} (hm : h'.Monic) {f : Polynomial R₀} (hf : IsUnit f.leadingCoeff)
    (hdvd : h' ∣ f.map (algebraMap R₀ K)) :
    ∃ h₀ : Polynomial R₀, h₀.map (algebraMap R₀ K) = h' ∧ h₀.Monic := by
  obtain ⟨u, hu⟩ := hf
  have hfmonic : (C (↑u⁻¹ : R₀) * f).Monic := by
    apply Polynomial.monic_C_mul_of_mul_leadingCoeff_eq_one
    rw [← hu, Units.inv_mul]
  have hdvd' : h' ∣ (C (↑u⁻¹ : R₀) * f).map (algebraMap R₀ K) := by
    rw [Polynomial.map_mul, Polynomial.map_C]
    exact Dvd.dvd.mul_left hdvd _
  obtain ⟨h₀, hh₀⟩ := IsIntegrallyClosed.eq_map_mul_C_of_dvd K hfmonic hdvd'
  rw [hm.leadingCoeff, Polynomial.C_1, mul_one] at hh₀
  refine ⟨h₀, hh₀, ?_⟩
  have hm' := hm
  rw [← hh₀] at hm'
  exact Polynomial.monic_of_injective (IsFractionRing.injective R₀ K) hm'

theorem mul_dvd_of_map_mul_dvd_map
    {R₀ S : Type u} [CommRing R₀] [CommRing S] (f : R₀ →+* S) (hf : Function.Injective f)
    {x c y : Polynomial R₀} (hx : x.Monic) (hc : IsUnit c.leadingCoeff)
    (h : (x * c).map f ∣ y.map f) : x * c ∣ y := by
  obtain ⟨u, hu⟩ := hc
  have hm : (x * c * C (↑u⁻¹ : R₀)).Monic := by
    rw [mul_assoc]
    exact hx.mul (Polynomial.monic_mul_C_of_leadingCoeff_mul_eq_one (by rw [← hu, Units.mul_inv]))
  have hunit : IsUnit (C (↑u⁻¹ : R₀)) := Polynomial.isUnit_C.mpr (Units.isUnit u⁻¹)
  rw [← hunit.mul_right_dvd, ← Polynomial.map_dvd_map f hf hm, Polynomial.map_mul, Polynomial.map_C]
  exact ((Polynomial.isUnit_C.mpr ((Units.isUnit u⁻¹).map f)).mul_right_dvd).mpr h

theorem isUnit_leadingCoeff_preΨ' {R₀ : Type u} [CommRing R₀] [Nontrivial R₀] (W₀ : WeierstrassCurve R₀)
    (n : ℕ) (hn : IsUnit ((n : ℕ) : R₀)) : IsUnit (W₀.preΨ' n).leadingCoeff := by
  have hn0 : ((n : ℕ) : R₀) ≠ 0 := hn.ne_zero
  rw [W₀.leadingCoeff_preΨ' hn0]
  split_ifs with he
  · obtain ⟨m, hm⟩ := he
    have hnm : n / 2 = m := by omega
    rw [hnm]
    have : ((n : ℕ) : R₀) = (m : R₀) * 2 := by rw [hm]; push_cast; ring
    rw [this] at hn
    exact isUnit_of_mul_isUnit_left hn
  · exact hn

theorem preΨ_pow_eq_preΨ' {R₀ : Type u} [CommRing R₀] (W₀ : WeierstrassCurve R₀) (p j : ℕ) :
    W₀.preΨ (p ^ j) = W₀.preΨ' (p ^ j) := by
  rw [← WeierstrassCurve.preΨ_ofNat]
  norm_cast

theorem map_preΨ_pow {R₀ S : Type u} [CommRing R₀] [CommRing S] (W₀ : WeierstrassCurve R₀) (f : R₀ →+* S) (p j : ℕ) :
    (W₀.map f).preΨ (p ^ j) = (W₀.preΨ' (p ^ j)).map f := by
  rw [preΨ_pow_eq_preΨ', WeierstrassCurve.map_preΨ']

end Gamma0PowExtendsAux

open Gamma0PowExtendsAux in

theorem solution
    {R₀ : Type u} [CommRing R₀] [IsDomain R₀] [IsIntegrallyClosed R₀]
    {K : Type u} [Field K] [Algebra R₀ K] [IsFractionRing R₀ K]
    (W₀ : WeierstrassCurve R₀) (p k : ℕ) (hp : IsUnit ((p : ℕ) : R₀))
    (h' : Polynomial K) (hh' : ModularCurve.IsGamma0PowAt (W₀.map (algebraMap R₀ K)) p k h') :
    ∃ h₀ : Polynomial R₀, h₀.map (algebraMap R₀ K) = h' ∧ ModularCurve.IsGamma0PowAt W₀ p k h₀ := by
  classical
  have hinj : Function.Injective (algebraMap R₀ K) := IsFractionRing.injective R₀ K
  have hpj : ∀ j : ℕ, IsUnit ((p ^ j : ℕ) : R₀) := fun j => by rw [Nat.cast_pow]; exact hp.pow j
  by_cases hpk : p ^ k = 2
  ·
    have hh2 : (W₀.map (algebraMap R₀ K)).IsTwoKernel h' := (ModularCurve.isGamma0PowAt_of_pow_eq_two _ hpk _).1 hh'
    have h2 : IsUnit (2 : R₀) := by
      have h := hpj k
      rwa [hpk, Nat.cast_ofNat] at h
    have h4 : IsUnit (4 : R₀) := by
      have h := h2.mul h2
      norm_num at h
      exact h
    have hlc : IsUnit W₀.Ψ₂Sq.leadingCoeff := by
      rw [W₀.leadingCoeff_Ψ₂Sq h4.ne_zero]; exact h4
    have hdvd : h' ∣ W₀.Ψ₂Sq.map (algebraMap R₀ K) := by
      rw [← WeierstrassCurve.map_Ψ₂Sq]; exact hh2.dvd_Ψ₂Sq
    obtain ⟨h₀, hh₀, hmonic₀⟩ := exists_map_eq_of_monic_of_dvd_map (hh2.monic _) hlc hdvd
    have hdeg : h₀.natDegree = h'.natDegree := by
      rw [← hh₀, Polynomial.natDegree_map_eq_of_injective hinj]
    refine ⟨h₀, hh₀, (ModularCurve.isGamma0PowAt_of_pow_eq_two _ hpk _).2 ⟨?_, ?_, ?_⟩⟩
    · rw [hdeg]; exact hh2.natDegree_le
    · apply hinj
      rw [← Polynomial.coeff_map, hh₀, map_one]
      exact hh2.coeff_eq_one
    · rw [← Polynomial.map_dvd_map (algebraMap R₀ K) hinj hmonic₀, hh₀, ← WeierstrassCurve.map_Ψ₂Sq]
      exact hh2.dvd_Ψ₂Sq
  ·
    have hhg : (W₀.map (algebraMap R₀ K)).IsCyclicGenKernel p k h' :=
      (ModularCurve.isGamma0PowAt_of_pow_ne_two _ hpk _).1 hh'
    have hdvd : h' ∣ (W₀.preΨ' (p ^ k)).map (algebraMap R₀ K) := by
      rw [← map_preΨ_pow]
      exact dvd_of_mul_right_dvd hhg.mul_preΨ_dvd
    obtain ⟨h₀, hh₀, hmonic₀⟩ :=
      exists_map_eq_of_monic_of_dvd_map (hhg.monic _) (isUnit_leadingCoeff_preΨ' W₀ (p ^ k) (hpj k)) hdvd
    have hdeg : h₀.natDegree = h'.natDegree := by
      rw [← hh₀, Polynomial.natDegree_map_eq_of_injective hinj]
    refine ⟨h₀, hh₀, (ModularCurve.isGamma0PowAt_of_pow_ne_two _ hpk _).2 ⟨?_, ?_, ?_, ?_⟩⟩
    · rw [hdeg]; exact hhg.natDegree_le
    · apply hinj
      rw [← Polynomial.coeff_map, hh₀, map_one]
      exact hhg.coeff_eq_one
    · rw [preΨ_pow_eq_preΨ', preΨ_pow_eq_preΨ']
      refine mul_dvd_of_map_mul_dvd_map (algebraMap R₀ K) hinj hmonic₀
        (isUnit_leadingCoeff_preΨ' W₀ (p ^ (k - 1)) (hpj (k - 1))) ?_
      rw [Polynomial.map_mul, hh₀, ← map_preΨ_pow, ← map_preΨ_pow]
      exact hhg.mul_preΨ_dvd
    · intro a ha ha' hpa
      rw [← Polynomial.map_dvd_map (algebraMap R₀ K) hinj hmonic₀, hh₀, ← W₀.smulNumerator_map, hh₀]
      exact hhg.dvd_smulNumerator a ha ha' hpa
