import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.FieldTheory.KummerExtension
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.FunctionField
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.GradedAlgebra.Noetherian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
import Mathlib.RingTheory.TotallySplit
import Mathlib.Tactic.Polynomial.Basic
import Mathlib
import Definitions.Def_ModularCurve_X1
import Definitions.Def_ModularCurve_IgusaFunctionFieldX1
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
namespace P2MW.S_ModularCurve_isSplittingField_igusaFunctionFieldX1C_X_pow_sub_C

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000

open ModularCurve CongruenceSubgroup AlgebraicCurve Polynomial
open scoped MatrixGroups

namespace IgSplitAux

open IntermediateField

theorem isSplittingField_igusaFunctionField
    {κ : Type} [Field κ] {Ω : Type} [Field Ω] [Algebra κ Ω]
    (K₀ : IntermediateField κ Ω) (a : Ω) (n : ℕ) (hn : n ≠ 0) {ζ : κ} (hζ : IsPrimitiveRoot ζ n)
    (c : ↥K₀) (hc : (c : Ω) = a ^ n) :
    letI : Algebra ↥K₀ ↥(IgusaCover.igusaFunctionField K₀ a) :=
      (IntermediateField.inclusion (IgusaCover.le_igusaFunctionField K₀ a)).toRingHom.toAlgebra
    IsSplittingField ↥K₀ ↥(IgusaCover.igusaFunctionField K₀ a) (X ^ n - C c) := by
  letI algI : Algebra ↥K₀ ↥(IgusaCover.igusaFunctionField K₀ a) :=
    (IntermediateField.inclusion (IgusaCover.le_igusaFunctionField K₀ a)).toRingHom.toAlgebra
  have hroot : aeval a (X ^ n - C c) = 0 := by simp [hc]
  have hint : IsIntegral ↥K₀ a := ⟨_, monic_X_pow_sub_C c hn, by rw [← aeval_def]; exact hroot⟩

  have hE : K₀⟮a⟯ = extendScalars (IgusaCover.le_igusaFunctionField K₀ a) := by
    apply le_antisymm
    · rw [adjoin_le_iff, Set.singleton_subset_iff]
      rw [SetLike.mem_coe, mem_extendScalars]
      exact IgusaCover.mem_igusaFunctionField K₀ a
    · intro x hx
      rw [mem_extendScalars] at hx
      change x ∈ (K₀⟮a⟯).restrictScalars κ
      revert x hx
      change IgusaCover.igusaFunctionField K₀ a ≤ (K₀⟮a⟯).restrictScalars κ
      unfold IgusaCover.igusaFunctionField
      rw [adjoin_le_iff]
      rintro y (hy | rfl)
      · exact (K₀⟮a⟯).algebraMap_mem ⟨y, hy⟩
      · exact mem_adjoin_simple_self ↥K₀ y

  haveI : IsScalarTower ↥K₀ ↥(IgusaCover.igusaFunctionField K₀ a) Ω :=
    IsScalarTower.of_algebraMap_eq (fun _ => rfl)
  let α : ↥(IgusaCover.igusaFunctionField K₀ a) := ⟨a, IgusaCover.mem_igusaFunctionField K₀ a⟩
  have hα : α ^ n = algebraMap ↥K₀ ↥(IgusaCover.igusaFunctionField K₀ a) c := by
    apply Subtype.ext
    show ((α ^ n : ↥(IgusaCover.igusaFunctionField K₀ a)) : Ω) =
      ((IntermediateField.inclusion (IgusaCover.le_igusaFunctionField K₀ a) c :
        ↥(IgusaCover.igusaFunctionField K₀ a)) : Ω)
    rw [IntermediateField.coe_inclusion, hc]
    simp [α]
  constructor
  · have hζI : IsPrimitiveRoot (algebraMap ↥K₀ ↥(IgusaCover.igusaFunctionField K₀ a) (algebraMap κ ↥K₀ ζ)) n :=
      (hζ.map_of_injective (algebraMap κ ↥K₀).injective).map_of_injective
        (algebraMap ↥K₀ ↥(IgusaCover.igusaFunctionField K₀ a)).injective
    rw [Polynomial.map_sub, Polynomial.map_pow, Polynomial.map_X, Polynomial.map_C]
    exact X_pow_sub_C_splits_of_isPrimitiveRoot hζI hα
  · have hS : Algebra.adjoin ↥K₀ {α} = ⊤ := by
      rw [eq_top_iff]
      intro x _
      have hx1 : (x : Ω) ∈ K₀⟮a⟯ := by
        rw [hE, mem_extendScalars]
        exact x.2
      have hx2 : (x : Ω) ∈ (Algebra.adjoin ↥K₀ {α}).map
          (IsScalarTower.toAlgHom ↥K₀ ↥(IgusaCover.igusaFunctionField K₀ a) Ω) := by
        rw [AlgHom.map_adjoin, Set.image_singleton]
        change (x : Ω) ∈ Algebra.adjoin ↥K₀ {a}
        rw [← adjoin_simple_toSubalgebra_of_isAlgebraic hint.isAlgebraic]
        exact hx1
      obtain ⟨y, hy, hyx⟩ := Subalgebra.mem_map.mp hx2
      have : y = x := Subtype.ext hyx
      rwa [← this]
    rw [eq_top_iff, ← hS]
    apply Algebra.adjoin_mono
    rw [Set.singleton_subset_iff, mem_rootSet_of_ne (X_pow_sub_C_ne_zero (Nat.pos_of_ne_zero hn) c)]
    rw [map_sub, map_pow, aeval_X, aeval_C, hα, sub_self]

end IgSplitAux

theorem solution
    (p : ℕ) [Fact p.Prime] (M : ℕ) [NeZero M] (hM : 5 ≤ M) (hpM : ¬ p ∣ M)
    (Ω : Type) [Field Ω] [CharP Ω p] [IsAlgClosed Ω]
    (w : ModularCurve.IntegralWeightOneForm Ω M)
    (b : ↥(ModularCurve.x1FunctionFieldC Ω M)) (hb : (b : LaurentSeries Ω) = w.hasseRootFn ^ (p - 1)) :
    letI : Algebra ↥(ModularCurve.x1FunctionFieldC Ω M) ↥(ModularCurve.igusaFunctionFieldX1C Ω M w) :=
      (IntermediateField.inclusion (ModularCurve.x1FunctionFieldC_le_igusaFunctionFieldX1C Ω M w)).toRingHom.toAlgebra
    IsSplittingField ↥(ModularCurve.x1FunctionFieldC Ω M) ↥(ModularCurve.igusaFunctionFieldX1C Ω M w)
      (X ^ (p - 1) - C b) := by
  have hp : 1 < p := (Fact.out : p.Prime).one_lt
  have hn : p - 1 ≠ 0 := Nat.sub_ne_zero_of_lt hp
  haveI : NeZero (((p - 1 : ℕ)) : Ω) := ⟨by
    rw [Nat.cast_pred (Fact.out : p.Prime).pos, CharP.cast_eq_zero Ω p, zero_sub, Ne, neg_eq_zero]
    exact one_ne_zero⟩
  obtain ⟨ζ, hζ⟩ := HasEnoughRootsOfUnity.exists_primitiveRoot Ω (p - 1)
  exact IgSplitAux.isSplittingField_igusaFunctionField (ModularCurve.x1FunctionFieldC Ω M) w.hasseRootFn
    (p - 1) hn hζ b hb

