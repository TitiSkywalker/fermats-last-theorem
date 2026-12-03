import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Order.Quantale
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib
import Definitions.Def_GroupCohomology_RepPi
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
namespace P2MW.S_GroupCohomology_RepPi_isZero_groupCohomology_obj

set_option autoImplicit false
universe u
open CategoryTheory

set_option maxHeartbeats 3200000

theorem solution {k G ι : Type u} [CommRing k] [Group G]
    (F : ι → Rep.{u} k G) (n : ℕ) (h : ∀ i, CategoryTheory.Limits.IsZero (groupCohomology (F i) n)) :
    CategoryTheory.Limits.IsZero (groupCohomology (GroupCohomology.RepPi.obj F) n) := by
  classical

  let P : Rep.{u} k G := GroupCohomology.RepPi.obj F
  let K : ι → CochainComplex (ModuleCat k) ℕ := fun i => groupCohomology.inhomogeneousCochains (F i)
  let KP : CochainComplex (ModuleCat k) ℕ := groupCohomology.inhomogeneousCochains P

  have hd : ∀ (m : ℕ) (f : (Fin m → G) → P) (σ : Fin (m + 1) → G) (j : ι),
      (inhomogeneousCochains.d P m).hom f σ j = (inhomogeneousCochains.d (F j) m).hom (fun τ => f τ j) σ := by
    intro m f σ j
    rw [inhomogeneousCochains.d_hom_apply, inhomogeneousCochains.d_hom_apply]
    have e1 : ∀ (a b : P), (a + b) j = a j + b j := fun _ _ => rfl
    have e2 : ∀ (s : Finset (Fin (m + 1))) (c : Fin (m + 1) → P), (∑ x ∈ s, c x) j = ∑ x ∈ s, c x j :=
      fun s c => Finset.sum_apply j s c
    rw [e1, e2]
    rfl
  have hd' : ∀ (a b : ℕ) (f : KP.X a) (σ : Fin b → G) (j : ι),
      (KP.d a b).hom f σ j = ((K j).d a b).hom (fun τ => (f : (Fin a → G) → P) τ j) σ := by
    intro a b f σ j
    by_cases hab : a + 1 = b
    · subst hab
      change ((groupCohomology.inhomogeneousCochains P).d a (a + 1)).hom f σ j
        = ((groupCohomology.inhomogeneousCochains (F j)).d a (a + 1)).hom (fun τ => (f : (Fin a → G) → P) τ j) σ
      rw [groupCohomology.inhomogeneousCochains.d_def, groupCohomology.inhomogeneousCochains.d_def]
      exact hd a f σ j
    · have h1 : KP.d a b = 0 := KP.shape a b hab
      have h2 : (K j).d a b = 0 := (K j).shape a b hab
      rw [h1, h2]
      rfl

  have h' : ∀ i, (K i).ExactAt n := fun i => (HomologicalComplex.exactAt_iff_isZero_homology _ _).2 (h i)
  refine (HomologicalComplex.exactAt_iff_isZero_homology KP n).1 ?_
  rw [HomologicalComplex.exactAt_iff, ShortComplex.moduleCat_exact_iff]
  intro x hx

  have hxj : ∀ j, ((K j).d n ((ComplexShape.up ℕ).next n)).hom (fun τ => (x : (Fin n → G) → P) τ j) = 0 := by
    intro j
    funext σ
    rw [← hd']
    have := congrFun (congrFun hx σ) j
    exact this
  have hex : ∀ j, ∀ z : (K j).X n, ((K j).d n ((ComplexShape.up ℕ).next n)).hom z = 0 →
      ∃ y : (K j).X ((ComplexShape.up ℕ).prev n), ((K j).d ((ComplexShape.up ℕ).prev n) n).hom y = z := by
    intro j
    have hj := h' j
    rw [HomologicalComplex.exactAt_iff, ShortComplex.moduleCat_exact_iff] at hj
    exact hj
  choose y hy using fun j => hex j (fun τ => (x : (Fin n → G) → P) τ j) (hxj j)
  refine ⟨(fun τ j => (y j : (Fin _ → G) → F j) τ : (Fin ((ComplexShape.up ℕ).prev n) → G) → P), ?_⟩
  funext σ
  funext j
  change (KP.d ((ComplexShape.up ℕ).prev n) n).hom _ σ j = (x : (Fin n → G) → P) σ j
  rw [hd']
  exact congrFun (hy j) σ
