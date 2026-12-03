import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.Quaternion
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.Tactic.ENatToNat
import Mathlib.Topology.Compactification.OnePoint.ProjectiveLine
import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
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
namespace P2MW.S_CerednikDrinfeld_SpecialFormalODModule_forall_mem_lieZero_mulVecLin_linearPart_varpi_eq_zero_or_forall_mem_lieOne

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal
open scoped Matrix

namespace DDF1

open MvPowerSeries in
theorem linearPart_comp {B : Type} [CommRing B] (ψ φ : Series B)
    (hφ : ∀ i, constantCoeff (φ i) = 0) :
    MvFormalGroup.linearPart (ψ.comp φ) = MvFormalGroup.linearPart ψ * MvFormalGroup.linearPart φ :=
  MvFormalGroup.linearPart_subst hφ ψ

theorem frob_frob {q : ℕ} [Fact q.Prime] (a : Zp2 q) :
    WittVector.frobenius (WittVector.frobenius a) = a := by
  letI : Fintype (GaloisField q 2) := Fintype.ofFinite _
  ext n
  simp only [WittVector.coeff_frobenius_charP]
  rw [← pow_mul, ← pow_two, ← GaloisField.card q 2 two_ne_zero, Nat.card_eq_fintype_card,
    FiniteField.pow_card]

theorem mem_lieZero_iff {q : ℕ} [Fact q.Prime] {B : Type} [CommRing B] (j : Zp2 q →+* B)
    (X : FormalODModule q B) (m : X.Lie) :
    m ∈ X.lieZero j ↔ ∀ a, MvFormalGroup.linearPart (X.act a) *ᵥ m = j a • m := by
  simp only [FormalODModule.lieZero, Submodule.mem_iInf, LinearMap.mem_ker, LinearMap.sub_apply,
    LinearMap.smul_apply, LinearMap.id_apply, sub_eq_zero, FormalODModule.lieAct, Matrix.mulVecLin_apply]

theorem mem_lieOne_iff {q : ℕ} [Fact q.Prime] {B : Type} [CommRing B] (j : Zp2 q →+* B)
    (X : FormalODModule q B) (m : X.Lie) :
    m ∈ X.lieOne j ↔
      ∀ a, MvFormalGroup.linearPart (X.act a) *ᵥ m = j (WittVector.frobenius a) • m := by
  simp only [FormalODModule.lieOne, Submodule.mem_iInf, LinearMap.mem_ker, LinearMap.sub_apply,
    LinearMap.smul_apply, LinearMap.id_apply, sub_eq_zero, FormalODModule.lieAct, Matrix.mulVecLin_apply]

end DDF1

open DDF1 in
theorem solution
    {q : ℕ} [Fact q.Prime] {k : Type} [Field k] [CharP k q]
    (j : Zp2 q →+* k) (X₀ : SpecialFormalODModule q j) :
    (∀ m ∈ X₀.toFormalODModule.lieZero j, Matrix.mulVecLin (MvFormalGroup.linearPart X₀.varpi) m = 0) ∨
      (∀ m ∈ X₀.toFormalODModule.lieOne j, Matrix.mulVecLin (MvFormalGroup.linearPart X₀.varpi) m = 0) := by
  classical
  set X := X₀.toFormalODModule with hX
  have hcv : ∀ i, MvPowerSeries.constantCoeff (X.varpi i) = 0 := X.isLawHom_varpi.1
  have hca : ∀ a i, MvPowerSeries.constantCoeff (X.act a i) = 0 := fun a => (X.isLawHom_act a).1

  have hMM : MvFormalGroup.linearPart X.varpi * MvFormalGroup.linearPart X.varpi = 0 := by
    have h := congrArg MvFormalGroup.linearPart X.varpi_comp_varpi
    rw [linearPart_comp _ _ hcv, FormalODModule.act_natCast, MvFormalGroup.linearPart_nthSeries] at h
    rw [h]
    ext i i'
    simp [Matrix.smul_apply, nsmul_eq_mul, CharP.cast_eq_zero k q]

  have hMA : ∀ a, MvFormalGroup.linearPart X.varpi * MvFormalGroup.linearPart (X.act a) =
      MvFormalGroup.linearPart (X.act (WittVector.frobenius a)) * MvFormalGroup.linearPart X.varpi := by
    intro a
    have h := congrArg MvFormalGroup.linearPart (X.varpi_comp_act a)
    rwa [linearPart_comp _ _ (hca a), linearPart_comp _ _ hcv] at h

  have hmap0 : ∀ m ∈ X.lieZero j, MvFormalGroup.linearPart X.varpi *ᵥ m ∈ X.lieOne j := by
    intro m hm
    rw [mem_lieZero_iff] at hm
    rw [mem_lieOne_iff]
    intro b
    have hb : WittVector.frobenius (WittVector.frobenius b) = b := frob_frob b
    have := hMA (WittVector.frobenius b)
    rw [hb] at this
    rw [Matrix.mulVec_mulVec, ← this, ← Matrix.mulVec_mulVec, hm, Matrix.mulVec_smul]
  have hmap1 : ∀ m ∈ X.lieOne j, MvFormalGroup.linearPart X.varpi *ᵥ m ∈ X.lieZero j := by
    intro m hm
    rw [mem_lieOne_iff] at hm
    rw [mem_lieZero_iff]
    intro b
    have hb : WittVector.frobenius (WittVector.frobenius b) = b := frob_frob b
    have := hMA (WittVector.frobenius b)
    rw [hb] at this
    rw [Matrix.mulVec_mulVec, ← this, ← Matrix.mulVec_mulVec, hm, Matrix.mulVec_smul, hb]

  haveI hinv : Module.Invertible k ↥(X.lieOne j) := X₀.isSpecial.2.2
  have hfin : Module.finrank k ↥(X.lieOne j) = 1 := Module.Invertible.finrank_eq_one k _
  by_contra hcon
  push Not at hcon
  obtain ⟨⟨m₀, hm₀, hne₀⟩, ⟨m₁, hm₁, hne₁⟩⟩ := hcon
  rw [Matrix.mulVecLin_apply] at hne₀ hne₁
  have hmem : MvFormalGroup.linearPart X.varpi *ᵥ m₀ ∈ X.lieOne j := hmap0 m₀ hm₀
  have hne' : (⟨MvFormalGroup.linearPart X.varpi *ᵥ m₀, hmem⟩ : ↥(X.lieOne j)) ≠ 0 := by
    intro h0
    exact hne₀ (by simpa using congrArg Subtype.val h0)
  obtain ⟨c, hc⟩ := (finrank_eq_one_iff_of_nonzero' _ hne').1 hfin ⟨m₁, hm₁⟩
  have hc' : c • (MvFormalGroup.linearPart X.varpi *ᵥ m₀) = m₁ := by
    simpa using congrArg Subtype.val hc
  apply hne₁
  rw [← hc', Matrix.mulVec_smul, Matrix.mulVec_mulVec, hMM, Matrix.zero_mulVec, smul_zero]

