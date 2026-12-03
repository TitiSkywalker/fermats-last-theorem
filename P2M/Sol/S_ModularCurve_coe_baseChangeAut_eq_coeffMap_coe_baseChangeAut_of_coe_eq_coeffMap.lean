import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib
import Definitions.Def_ModularCurve_X1Diamond
import Definitions.Def_ModularCurve_GeometricBaseChange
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
namespace P2MW.S_ModularCurve_coe_baseChangeAut_eq_coeffMap_coe_baseChangeAut_of_coe_eq_coeffMap

set_option autoImplicit false

set_option synthInstance.maxHeartbeats 1600000

namespace BccAsm

open ModularCurve

variable {L L' : Type} [Field L] [Field L'] [Algebra ℚ L] [Algebra ℚ L'] [Algebra L L'] [IsScalarTower ℚ L L']

theorem coeffMap_coeffEmb (x : LaurentSeries ℚ) :
    coeffMap (algebraMap L L') (coeffEmb L x) = coeffEmb L' x := by
  show coeffMap (algebraMap L L') (coeffMap (algebraMap ℚ L) x) = coeffMap (algebraMap ℚ L') x
  rw [coeffMap_coeffMap, ← IsScalarTower.algebraMap_eq]

theorem coeffMap_algebraMap' (c : L) :
    coeffMap (algebraMap L L') (algebraMap L (LaurentSeries L) c) = algebraMap L' (LaurentSeries L') (algebraMap L L' c) := by
  rw [algebraMap_laurentSeries_eq_single, algebraMap_laurentSeries_eq_single, coeffMap_single]

theorem isBaseChangeAutOf_unique {F₀ : IntermediateField ℚ (LaurentSeries ℚ)} {σ₀ : ↥F₀ ≃ₐ[ℚ] ↥F₀}
    {σ σ' : laurentBaseChange L F₀ ≃ₐ[L] laurentBaseChange L F₀}
    (h : IsBaseChangeAutOf L σ₀ σ) (h' : IsBaseChangeAutOf L σ₀ σ') : σ = σ' := by
  apply AlgEquiv.ext
  rintro ⟨x, hx⟩
  have hx' : x ∈ IntermediateField.adjoin L (⇑(coeffEmb L) '' (F₀ : Set (LaurentSeries ℚ))) := hx
  induction hx' using IntermediateField.adjoin_induction with
  | mem y hy =>
      obtain ⟨z, hz, rfl⟩ := hy
      apply Subtype.ext
      exact (h ⟨z, hz⟩).trans (h' ⟨z, hz⟩).symm
  | algebraMap c =>
      have : (⟨algebraMap L (LaurentSeries L) c, IntermediateField.algebraMap_mem _ c⟩ :
          laurentBaseChange L F₀) = algebraMap L (laurentBaseChange L F₀) c := rfl
      rw [this, AlgEquiv.commutes, AlgEquiv.commutes]
  | add y z hy hz ihy ihz =>
      have : (⟨y + z, add_mem hy hz⟩ : laurentBaseChange L F₀) = ⟨y, hy⟩ + ⟨z, hz⟩ := rfl
      rw [this, map_add, map_add, ihy, ihz]
  | inv y hy ihy =>
      have : (⟨y⁻¹, inv_mem hy⟩ : laurentBaseChange L F₀) = ⟨y, hy⟩⁻¹ := rfl
      rw [this, map_inv₀, map_inv₀, ihy]
  | mul y z hy hz ihy ihz =>
      have : (⟨y * z, mul_mem hy hz⟩ : laurentBaseChange L F₀) = ⟨y, hy⟩ * ⟨z, hz⟩ := rfl
      rw [this, map_mul, map_mul, ihy, ihz]

theorem baseChangeAut_eq_geomAut [Algebra.IsAlgebraic ℚ L] {F₀ : IntermediateField ℚ (LaurentSeries ℚ)} (σ₀ : ↥F₀ ≃ₐ[ℚ] ↥F₀) :
    baseChangeAut L σ₀ = geomAut L F₀ σ₀ := by
  have hgeom : IsBaseChangeAutOf L σ₀ (geomAut L F₀ σ₀) := fun y =>
    coe_geomAut_coeffEmb L F₀ σ₀ y
  exact isBaseChangeAutOf_unique (isBaseChangeAutOf_baseChangeAut ⟨_, hgeom⟩) hgeom

theorem coeffMap_mem {F₀ : IntermediateField ℚ (LaurentSeries ℚ)}
    (x : LaurentSeries L) (hx : x ∈ laurentBaseChange L F₀) :
    coeffMap (algebraMap L L') x ∈ laurentBaseChange L' F₀ := by
  have hx0 : x ∈ IntermediateField.adjoin L (⇑(coeffEmb L) '' (F₀ : Set (LaurentSeries ℚ))) := hx
  induction hx0 using IntermediateField.adjoin_induction with
  | mem y hy =>
      obtain ⟨z, hz, rfl⟩ := hy
      rw [coeffMap_coeffEmb]; exact coeffEmb_mem_laurentBaseChange L' hz
  | algebraMap c =>
      rw [coeffMap_algebraMap']; exact IntermediateField.algebraMap_mem _ _
  | add y z hy hz ihy ihz => rw [map_add]; exact add_mem (ihy hy) (ihz hz)
  | inv y hy ihy => rw [map_inv₀]; exact inv_mem (ihy hy)
  | mul y z hy hz ihy ihz => rw [map_mul]; exact mul_mem (ihy hy) (ihz hz)

noncomputable def coeffIncl (F₀ : IntermediateField ℚ (LaurentSeries ℚ)) : laurentBaseChange L F₀ →+* laurentBaseChange L' F₀ where
  toFun x := ⟨coeffMap (algebraMap L L') (x : LaurentSeries L), coeffMap_mem (L := L) (L' := L') x.1 x.2⟩
  map_one' := Subtype.ext (by simp)
  map_mul' x y := Subtype.ext (by simp)
  map_zero' := Subtype.ext (by simp)
  map_add' x y := Subtype.ext (by simp)

theorem coe_geomAut_coeffIncl [Algebra.IsAlgebraic ℚ L] [Algebra.IsAlgebraic ℚ L']
    {F₀ : IntermediateField ℚ (LaurentSeries ℚ)} (σ₀ : ↥F₀ ≃ₐ[ℚ] ↥F₀) (x : laurentBaseChange L F₀) :
    ((geomAut L' F₀ σ₀ (coeffIncl F₀ x) : laurentBaseChange L' F₀) : LaurentSeries L') =
      coeffMap (algebraMap L L') ((geomAut L F₀ σ₀ x : laurentBaseChange L F₀) : LaurentSeries L) := by

  let φ₁ : laurentBaseChange L F₀ →+* LaurentSeries L' :=
    ((laurentBaseChange L' F₀).toSubfield.subtype.comp (geomAut L' F₀ σ₀).toAlgHom.toRingHom).comp (coeffIncl F₀)
  let φ₂ : laurentBaseChange L F₀ →+* LaurentSeries L' :=
    (coeffMap (algebraMap L L')).comp ((laurentBaseChange L F₀).toSubfield.subtype.comp (geomAut L F₀ σ₀).toAlgHom.toRingHom)
  suffices h : φ₁ = φ₂ by
    have := congrArg (fun φ : laurentBaseChange L F₀ →+* LaurentSeries L' => φ x) h
    exact this
  apply RingHom.ext
  rintro ⟨y, hy⟩
  have hy0 : y ∈ IntermediateField.adjoin L (⇑(coeffEmb L) '' (F₀ : Set (LaurentSeries ℚ))) := hy
  induction hy0 using IntermediateField.adjoin_induction with
  | mem w hw =>
      obtain ⟨z, hz, rfl⟩ := hw
      have e1 : coeffIncl (L := L) (L' := L') F₀ ⟨coeffEmb L z, hy⟩ = ⟨coeffEmb L' z, coeffEmb_mem_laurentBaseChange L' hz⟩ :=
        Subtype.ext (coeffMap_coeffEmb z)
      have e2 : (⟨coeffEmb L z, hy⟩ : laurentBaseChange L F₀) = ⟨coeffEmb L z, coeffEmb_mem_laurentBaseChange L hz⟩ := rfl
      show ((geomAut L' F₀ σ₀ (coeffIncl F₀ ⟨coeffEmb L z, hy⟩) : laurentBaseChange L' F₀) : LaurentSeries L') =
        coeffMap (algebraMap L L') ((geomAut L F₀ σ₀ ⟨coeffEmb L z, hy⟩ : laurentBaseChange L F₀) : LaurentSeries L)
      rw [e1, e2, coe_geomAut_coeffEmb L' F₀ σ₀ ⟨z, hz⟩, coe_geomAut_coeffEmb L F₀ σ₀ ⟨z, hz⟩, coeffMap_coeffEmb]
  | algebraMap c =>
      have e1 : coeffIncl (L := L) (L' := L') F₀ ⟨algebraMap L (LaurentSeries L) c, hy⟩ = algebraMap L' (laurentBaseChange L' F₀) (algebraMap L L' c) :=
        Subtype.ext (coeffMap_algebraMap' c)
      have e2 : (⟨algebraMap L (LaurentSeries L) c, hy⟩ : laurentBaseChange L F₀) = algebraMap L (laurentBaseChange L F₀) c := rfl
      show ((geomAut L' F₀ σ₀ (coeffIncl F₀ ⟨algebraMap L (LaurentSeries L) c, hy⟩) : laurentBaseChange L' F₀) : LaurentSeries L') =
        coeffMap (algebraMap L L') ((geomAut L F₀ σ₀ ⟨algebraMap L (LaurentSeries L) c, hy⟩ : laurentBaseChange L F₀) : LaurentSeries L)
      rw [e1, e2, AlgEquiv.commutes, AlgEquiv.commutes]
      show algebraMap L' (LaurentSeries L') (algebraMap L L' c) = coeffMap (algebraMap L L') (algebraMap L (LaurentSeries L) c)
      rw [coeffMap_algebraMap']
  | add w z hw hz ihw ihz =>
      have : (⟨w + z, hy⟩ : laurentBaseChange L F₀) = ⟨w, hw⟩ + ⟨z, hz⟩ := rfl
      rw [this, map_add, map_add, ihw hw, ihz hz]
  | inv w hw ihw =>
      have : (⟨w⁻¹, hy⟩ : laurentBaseChange L F₀) = ⟨w, hw⟩⁻¹ := rfl
      rw [this, map_inv₀, map_inv₀, ihw hw]
  | mul w z hw hz ihw ihz =>
      have : (⟨w * z, hy⟩ : laurentBaseChange L F₀) = ⟨w, hw⟩ * ⟨z, hz⟩ := rfl
      rw [this, map_mul, map_mul, ihw hw, ihz hz]

end BccAsm

theorem solution
    (L L' : Type) [Field L] [Field L'] [Algebra ℚ L] [Algebra ℚ L'] [Algebra L L'] [IsScalarTower ℚ L L']
    [Algebra.IsAlgebraic ℚ L] [Algebra.IsAlgebraic ℚ L']
    {F₀ : IntermediateField ℚ (LaurentSeries ℚ)} (σ₀ : ↥F₀ ≃ₐ[ℚ] ↥F₀)
    (b : ↥(ModularCurve.laurentBaseChange L F₀)) (b' : ↥(ModularCurve.laurentBaseChange L' F₀))
    (hb : ((b' : ↥(ModularCurve.laurentBaseChange L' F₀)) : LaurentSeries L') =
      ModularCurve.coeffMap (algebraMap L L') ((b : ↥(ModularCurve.laurentBaseChange L F₀)) : LaurentSeries L)) :
    ((ModularCurve.baseChangeAut L' σ₀ b' : ↥(ModularCurve.laurentBaseChange L' F₀)) : LaurentSeries L') =
      ModularCurve.coeffMap (algebraMap L L') ((ModularCurve.baseChangeAut L σ₀ b : ↥(ModularCurve.laurentBaseChange L F₀)) : LaurentSeries L) := by
  rw [BccAsm.baseChangeAut_eq_geomAut (L := L') σ₀, BccAsm.baseChangeAut_eq_geomAut (L := L) σ₀]
  have hb' : b' = BccAsm.coeffIncl (L := L) (L' := L') F₀ b := Subtype.ext hb
  rw [hb']
  exact BccAsm.coe_geomAut_coeffIncl σ₀ b
