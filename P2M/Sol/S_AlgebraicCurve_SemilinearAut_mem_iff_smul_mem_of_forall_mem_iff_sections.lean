import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Quaternion
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Data.FinEnum
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib
import Definitions.Def_AlgebraicCurve_PlaceEvaluation
import Definitions.Def_AlgebraicCurve_DivisorClassGroup
import Definitions.Def_AlgebraicCurve_BaseChangeGalois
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
namespace P2MW.S_AlgebraicCurve_SemilinearAut_mem_iff_smul_mem_of_forall_mem_iff_sections

set_option autoImplicit false

open AlgebraicCurve IsLocalRing
open scoped Pointwise

namespace DiscInertBody

variable {L : Type*} [Field L] {F : Type*} [Field F] [Algebra L F]

theorem mem_smul_toValuationSubring_iff (g : SemilinearAut L F) (P : Place L F) (f : F) :
    f ∈ (g • P).toValuationSubring ↔ g⁻¹ • f ∈ P.toValuationSubring := by
  rw [SemilinearAut.smul_toValuationSubring, ValuationSubring.mem_pointwise_smul_iff_inv_smul_mem]

theorem isRational_smul (g : SemilinearAut L F) {P : Place L F} (hP : P.IsRational) :
    (g • P).IsRational := by
  intro y
  obtain ⟨x, rfl⟩ := (SemilinearAut.smulResidueRingEquiv g P).surjective y
  obtain ⟨a, rfl⟩ := hP x
  exact ⟨SemilinearAut.baseAut g a, (SemilinearAut.smulResidueRingEquiv_algebraMap g P a).symm⟩

theorem evalAt_smul (g : SemilinearAut L F) {P : Place L F} (hP : P.IsRational) {f : F}
    (hf : f ∈ (g • P).toValuationSubring) :
    (g • P).evalAt f = SemilinearAut.baseAut g (P.evalAt (g⁻¹ • f)) := by
  have hf' : g⁻¹ • f ∈ P.toValuationSubring := (mem_smul_toValuationSubring_iff g P f).mp hf
  apply (g • P).algebraMap_residueField_injective
  rw [(g • P).algebraMap_evalAt (isRational_smul g hP) hf,
    ← SemilinearAut.smulResidueRingEquiv_algebraMap g P, P.algebraMap_evalAt hP hf']
  symm
  show IsLocalRing.ResidueField.mapEquiv _ (IsLocalRing.residue _ _) = IsLocalRing.residue _ _
  rw [IsLocalRing.ResidueField.mapEquiv_apply, IsLocalRing.ResidueField.map_residue]
  congr 1
  exact Subtype.ext (smul_inv_smul g f)

theorem valuation_map_lt_one_iff {A : ValuationSubring L} (σ : L ≃+* L) (hσ : ∀ x : L, σ x ∈ A ↔ x ∈ A)
    (x : L) : A.valuation (σ x) < 1 ↔ A.valuation x < 1 := by
  have key : ∀ y : L, A.valuation y < 1 ↔ y = 0 ∨ y⁻¹ ∉ A := fun y => by
    by_cases hy : y = 0
    · subst hy; simp
    · rw [← not_le, A.valuation.one_le_val_iff hy, ValuationSubring.valuation_le_one_iff]
      simp [hy]
  rw [key, key, ← map_inv₀ σ, hσ, map_eq_zero_iff σ σ.injective]

theorem smul_mem_of_mem (g : SemilinearAut L F) {A : ValuationSubring L}
    (hgA : ∀ x : L, SemilinearAut.baseAut g x ∈ A ↔ x ∈ A)
    (S : Subring F) (χ₀ : ↥S →+* ResidueField ↥A)
    (hS : ∀ f : F, f ∈ S ↔ g • f ∈ S)
    (hχ₀ : ∀ f : ↥S, χ₀ ⟨g • (f : F), (hS (f : F)).mp f.2⟩ = χ₀ f)
    (D : Set (Place L F))
    (hD : ∀ P : Place L F, P ∈ D ↔ P.IsRational ∧ (∀ f : ↥S, (f : F) ∈ P.toValuationSubring ∧ P.evalAt (f : F) ∈ A) ∧
      (∀ f : ↥S, A.valuation (P.evalAt (f : F)) < 1 ↔ χ₀ f = 0))
    (P : Place L F) (hP : P ∈ D) : g • P ∈ D := by
  obtain ⟨hrat, hint, hval⟩ := (hD P).mp hP
  have hS' : ∀ f : F, f ∈ S → g⁻¹ • f ∈ S := fun f hf => (hS _).mpr (by rwa [smul_inv_smul])
  refine (hD (g • P)).mpr ⟨isRational_smul g hrat, fun f => ?_, fun f => ?_⟩
  · have h1 := hint ⟨g⁻¹ • (f : F), hS' _ f.2⟩
    have hmem : (f : F) ∈ (g • P).toValuationSubring := (mem_smul_toValuationSubring_iff g P _).mpr h1.1
    refine ⟨hmem, ?_⟩
    rw [evalAt_smul g hrat hmem]
    exact (hgA _).mpr h1.2
  · have h1 := hint ⟨g⁻¹ • (f : F), hS' _ f.2⟩
    have hmem : (f : F) ∈ (g • P).toValuationSubring := (mem_smul_toValuationSubring_iff g P _).mpr h1.1
    have hχ : χ₀ ⟨g⁻¹ • (f : F), hS' _ f.2⟩ = χ₀ f := by
      rw [← hχ₀ ⟨g⁻¹ • (f : F), hS' _ f.2⟩]
      congr 1
      exact Subtype.ext (smul_inv_smul g (f : F))
    rw [evalAt_smul g hrat hmem, valuation_map_lt_one_iff (SemilinearAut.baseAut g) hgA,
      hval ⟨g⁻¹ • (f : F), hS' _ f.2⟩, hχ]

end DiscInertBody

open DiscInertBody in
theorem solution
    {L : Type*} [Field L] {A : ValuationSubring L}
    {F : Type*} [Field F] [Algebra L F]
    (g : SemilinearAut L F)
    (hgA : ∀ x : L, SemilinearAut.baseAut g x ∈ A ↔ x ∈ A)
    (S : Subring F) (χ₀ : ↥S →+* ResidueField ↥A)
    (hS : ∀ f : F, f ∈ S ↔ g • f ∈ S)
    (hχ₀ : ∀ f : ↥S, χ₀ ⟨g • (f : F), (hS (f : F)).mp f.2⟩ = χ₀ f)
    (D : Set (Place L F))
    (hD : ∀ P : Place L F, P ∈ D ↔ P.IsRational ∧ (∀ f : ↥S, (f : F) ∈ P.toValuationSubring ∧ P.evalAt (f : F) ∈ A) ∧
      (∀ f : ↥S, A.valuation (P.evalAt (f : F)) < 1 ↔ χ₀ f = 0))
    (P : Place L F) :
    P ∈ D ↔ g • P ∈ D := by
  refine ⟨smul_mem_of_mem g hgA S χ₀ hS hχ₀ D hD P, fun h => ?_⟩
  have hgA' : ∀ x : L, SemilinearAut.baseAut g⁻¹ x ∈ A ↔ x ∈ A := fun x => by
    rw [SemilinearAut.baseAut_inv, ← hgA ((SemilinearAut.baseAut g).symm x), RingEquiv.apply_symm_apply]
  have hS' : ∀ f : F, f ∈ S ↔ g⁻¹ • f ∈ S := fun f => by
    rw [hS (g⁻¹ • f), smul_inv_smul]
  have hχ₀' : ∀ f : ↥S, χ₀ ⟨g⁻¹ • (f : F), (hS' (f : F)).mp f.2⟩ = χ₀ f := fun f => by
    rw [← hχ₀ ⟨g⁻¹ • (f : F), (hS' (f : F)).mp f.2⟩]
    congr 1
    exact Subtype.ext (smul_inv_smul g (f : F))
  have key := smul_mem_of_mem g⁻¹ hgA' S χ₀ hS' hχ₀' D hD (g • P) h
  rwa [inv_smul_smul] at key
