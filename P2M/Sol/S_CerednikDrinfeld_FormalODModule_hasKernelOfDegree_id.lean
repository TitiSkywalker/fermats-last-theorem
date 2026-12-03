import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.Isocrystal
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Definitions.Def_MvFormalGroup_NegV2
import Mathlib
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
namespace P2MW.S_CerednikDrinfeld_FormalODModule_hasKernelOfDegree_id

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal

namespace ActRefl

open MvPowerSeries

section KerId
variable {R : Type} [CommRing R]

theorem mem_span_range_X_of_constantCoeff_eq_zero (f : MvPowerSeries (Fin 2) R) (hf : constantCoeff f = 0) :
    f ∈ Ideal.span (Set.range (Series.id R)) := by
  classical

  let g : MvPowerSeries (Fin 2) R := fun m => if m 1 = 0 then f m else 0
  have hg : ∀ m : Fin 2 →₀ ℕ, coeff m g = if m 1 = 0 then coeff m f else 0 := fun m => rfl
  have h1 : (X 1 : MvPowerSeries (Fin 2) R) ∣ f - g := by
    rw [X_dvd_iff]
    intro m hm
    rw [map_sub, hg, if_pos hm, sub_self]
  have h0 : (X 0 : MvPowerSeries (Fin 2) R) ∣ g := by
    rw [X_dvd_iff]
    intro m hm0
    rw [hg]
    split_ifs with hm1
    · have : m = 0 := by
        ext i
        fin_cases i
        · exact hm0
        · exact hm1
      rw [this, coeff_zero_eq_constantCoeff_apply, hf]
    · rfl
  have hX : ∀ i : Fin 2, (X i : MvPowerSeries (Fin 2) R) ∈ Ideal.span (Set.range (Series.id R)) :=
    fun i => Ideal.subset_span ⟨i, rfl⟩
  obtain ⟨q₁, hq₁⟩ := h1
  obtain ⟨q₀, hq₀⟩ := h0
  have : f = X 1 * q₁ + X 0 * q₀ := by rw [← hq₁, ← hq₀]; ring
  rw [this]
  exact Ideal.add_mem _ (Ideal.mul_mem_right _ _ (hX 1)) (Ideal.mul_mem_right _ _ (hX 0))

noncomputable def ccAlgHom : MvPowerSeries (Fin 2) R →ₐ[R] R :=
  { (constantCoeff : MvPowerSeries (Fin 2) R →+* R) with
    commutes' := fun r => by
      show constantCoeff (algebraMap R (MvPowerSeries (Fin 2) R) r) = r
      rw [← c_eq_algebraMap]
      exact constantCoeff_C r }

theorem ccAlgHom_surjective : Function.Surjective (ccAlgHom (R := R)) :=
  fun r => ⟨C r, constantCoeff_C r⟩

theorem ker_ccAlgHom_eq_span :
    RingHom.ker (ccAlgHom (R := R)) = Ideal.span (Set.range (Series.id R)) := by
  apply le_antisymm
  · intro f hf
    exact mem_span_range_X_of_constantCoeff_eq_zero f hf
  · rw [Ideal.span_le]
    rintro _ ⟨i, rfl⟩
    exact constantCoeff_X i

noncomputable def kerAlgEquiv : (MvPowerSeries (Fin 2) R ⧸ Ideal.span (Set.range (Series.id R))) ≃ₐ[R] R :=
  (Ideal.quotientEquivAlgOfEq R (ker_ccAlgHom_eq_span (R := R)).symm).trans
    (Ideal.quotientKerAlgEquivOfSurjective (ccAlgHom_surjective (R := R)))

end KerId

theorem hasKernelOfDegree_seriesId {B : Type} [CommRing B] :
    FormalODModule.HasKernelOfDegree (Series.id B) 1 := by
  refine ⟨?_, ?_, ?_⟩
  · exact Module.Finite.equiv (kerAlgEquiv (R := B)).symm.toLinearEquiv
  · exact Module.Projective.of_equiv (kerAlgEquiv (R := B)).symm.toLinearEquiv
  · intro κ _ f
    rw [Series.map_id, ← Module.finrank_self κ]
    exact LinearEquiv.finrank_eq (kerAlgEquiv (R := κ)).toLinearEquiv

end ActRefl

theorem solution
    (B : Type) [CommRing B] :
    FormalODModule.HasKernelOfDegree (Series.id B) 1 :=
  ActRefl.hasKernelOfDegree_seriesId
