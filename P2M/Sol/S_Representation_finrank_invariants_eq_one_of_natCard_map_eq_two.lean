import Mathlib.Algebra.CharP.MixedCharZero
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib
import Definitions.Def_Deformations_MatrixRepresentation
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
namespace P2MW.S_Representation_finrank_invariants_eq_one_of_natCard_map_eq_two

set_option autoImplicit false

open scoped MatrixGroups

universe u

namespace LTB0
namespace InvolutionLine

variable {k : Type u} [Field k]

lemma mem_center_of_val_eq_smul_one (g : GL (Fin 2) k) (c : k)
    (hg : (g : Matrix (Fin 2) (Fin 2) k) = c • (1 : Matrix (Fin 2) (Fin 2) k)) :
    g ∈ Subgroup.center (GL (Fin 2) k) := by
  rw [Subgroup.mem_center_iff]
  intro h
  apply Units.ext
  simp only [Units.val_mul, hg, Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mul, Matrix.one_mul]

lemma eq_of_forall_mulVec_eq (M M' : Matrix (Fin 2) (Fin 2) k)
    (h : ∀ v, M.mulVec v = M'.mulVec v) : M = M' :=
  Matrix.ext_iff_mulVec.2 h

theorem finrank_fixed_eq_one (g : Matrix (Fin 2) (Fin 2) k) (hgg : g * g = 1)
    (hns : ∀ c : k, g ≠ c • (1 : Matrix (Fin 2) (Fin 2) k))
    (W : Submodule k (Fin 2 → k)) (hW : ∀ v, v ∈ W ↔ g.mulVec v = v) :
    Module.finrank k W = 1 := by
  classical

  have hne_top : W ≠ ⊤ := by
    intro htop
    apply hns 1
    rw [one_smul]
    apply eq_of_forall_mulVec_eq
    intro v
    have hv : v ∈ W := htop ▸ Submodule.mem_top
    rw [(hW v).1 hv, Matrix.one_mulVec]

  have hne_bot : W ≠ ⊥ := by
    intro hbot

    have hex : ∃ w : Fin 2 → k, g.mulVec w + w ≠ 0 := by
      by_contra hall
      push Not at hall
      apply hns (-1)
      apply eq_of_forall_mulVec_eq
      intro w
      have hw := hall w
      have hw' : g.mulVec w = -w := eq_neg_of_add_eq_zero_left hw
      rw [hw', Matrix.smul_mulVec, Matrix.one_mulVec, neg_one_smul]
    obtain ⟨w, hw⟩ := hex
    have hfix : g.mulVec (g.mulVec w + w) = g.mulVec w + w := by
      rw [Matrix.mulVec_add, Matrix.mulVec_mulVec, hgg, Matrix.one_mulVec, add_comm]
    have hmem : g.mulVec w + w ∈ W := (hW _).2 hfix
    rw [hbot, Submodule.mem_bot] at hmem
    exact hw hmem
  have hlt : Module.finrank k W < 2 := by
    have := Submodule.finrank_lt hne_top
    simpa [Module.finrank_fin_fun] using this
  have hpos : Module.finrank k W ≠ 0 := by
    intro h0
    exact hne_bot (Submodule.finrank_eq_zero.1 h0)
  omega

lemma eq_one_or_eq_of_card_eq_two {G : Type*} [Group G] (h2 : Nat.card G = 2)
    (g : G) (hg : g ≠ 1) (h : G) : h = 1 ∨ h = g := by
  classical
  obtain ⟨y, -, hy⟩ := (Nat.card_eq_two_iff' (1 : G)).1 h2
  by_cases hh : h = 1
  · exact Or.inl hh
  · exact Or.inr ((hy h hh).trans (hy g hg).symm)

lemma exists_ne_one_of_card_eq_two {G : Type*} [Group G] (h2 : Nat.card G = 2) :
    ∃ g : G, g ≠ 1 ∧ g * g = 1 := by
  classical
  obtain ⟨y, hy1, -⟩ := (Nat.card_eq_two_iff' (1 : G)).1 h2
  have hfin : Finite G := Nat.finite_of_card_ne_zero (by omega)
  refine ⟨y, hy1, ?_⟩
  have := pow_card_eq_one' (G := G) (x := y)
  rw [h2, pow_two] at this
  exact this

end LTB0.InvolutionLine

open LTB0.InvolutionLine in
theorem solution
    {Γ : Type u} [Group Γ] {k : Type u} [Field k]
    (ρ : Γ →* GL (Fin 2) k) (I : Subgroup Γ)
    (hcard : Nat.card (I.map ρ) = 2)
    (hcent : ¬ I.map ρ ≤ Subgroup.center (GL (Fin 2) k)) :
    Module.finrank k
        (Representation.invariants
          ((Deformation.matrixRepresentation ρ).comp I.subtype)) = 1 := by
  classical

  obtain ⟨g', hg'1, hg'sq⟩ := exists_ne_one_of_card_eq_two hcard
  have hall : ∀ h : I.map ρ, h = 1 ∨ h = g' := eq_one_or_eq_of_card_eq_two hcard g' hg'1
  set g : GL (Fin 2) k := (g' : GL (Fin 2) k) with hgdef
  have hg1 : g ≠ 1 := fun h => hg'1 (Subtype.ext h)
  have hgg : (g : Matrix (Fin 2) (Fin 2) k) * g = 1 := by
    have : g * g = 1 := by
      have := congrArg (fun x : I.map ρ => (x : GL (Fin 2) k)) hg'sq
      simpa using this
    have := congrArg (fun x : GL (Fin 2) k => (x : Matrix (Fin 2) (Fin 2) k)) this
    simpa using this

  have himg : ∀ σ ∈ I, ρ σ = 1 ∨ ρ σ = g := by
    intro σ hσ
    have hmem : ρ σ ∈ I.map ρ := Subgroup.mem_map_of_mem ρ hσ
    rcases hall ⟨ρ σ, hmem⟩ with h | h
    · exact Or.inl (congrArg Subtype.val h)
    · exact Or.inr (congrArg Subtype.val h)

  obtain ⟨τ, hτI, hτ⟩ : ∃ τ ∈ I, ρ τ = g := by
    have : g ∈ I.map ρ := g'.2
    exact Subgroup.mem_map.1 this

  have hgcent : g ∉ Subgroup.center (GL (Fin 2) k) := by
    intro hgc
    apply hcent
    intro h hh
    rcases hall ⟨h, hh⟩ with h1 | h2
    · rw [show h = 1 from congrArg Subtype.val h1]; exact Subgroup.one_mem _
    · rw [show h = g from congrArg Subtype.val h2]; exact hgc
  have hns : ∀ c : k, (g : Matrix (Fin 2) (Fin 2) k) ≠ c • (1 : Matrix (Fin 2) (Fin 2) k) :=
    fun c hc => hgcent (mem_center_of_val_eq_smul_one g c hc)

  refine finrank_fixed_eq_one (g : Matrix (Fin 2) (Fin 2) k) hgg hns _ ?_
  intro v
  rw [Representation.mem_invariants]
  constructor
  · intro hv
    have := hv ⟨τ, hτI⟩
    simpa [Deformation.matrixRepresentation_apply, hτ] using this
  · intro hv x
    rcases himg x.1 x.2 with h | h
    · simp [Deformation.matrixRepresentation_apply, h]
    · simp [Deformation.matrixRepresentation_apply, h, hv]
