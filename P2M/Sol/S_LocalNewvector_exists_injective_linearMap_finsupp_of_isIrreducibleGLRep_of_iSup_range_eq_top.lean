import Definitions.Def_LocalNewvector_ConductorDatum
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.CategoryTheory.Subobject.Lattice
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.RepresentationTheory.Irreducible
import Mathlib.RingTheory.SimpleModule.Isotypic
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
namespace P2MW.S_LocalNewvector_exists_injective_linearMap_finsupp_of_isIrreducibleGLRep_of_iSup_range_eq_top

set_option autoImplicit false

private theorem representation_isIrreducible_of_isIrreducibleGLRep (q : ℕ) [Fact q.Prime]
    (V : Type) [AddCommGroup V] [Module ℂ V] [DistribMulAction (GL (Fin 2) ℚ_[q]) V]
    [SMulCommClass (GL (Fin 2) ℚ_[q]) ℂ V] (hV : LocalNewvector.IsIrreducibleGLRep q V) :
    (Representation.ofDistribMulAction ℂ (GL (Fin 2) ℚ_[q]) V).IsIrreducible := by
  obtain ⟨⟨v, hv⟩, hstable⟩ := hV
  haveI : Nontrivial V := nontrivial_of_ne v 0 hv
  refine { exists_pair_ne := ⟨⊥, ⊤, fun h => ?_⟩, eq_bot_or_eq_top := fun p => ?_ }
  · exact (bot_ne_top : (⊥ : Submodule ℂ V) ≠ ⊤) (congrArg Subrepresentation.toSubmodule h)
  · rcases hstable p.toSubmodule (fun g w hw => p.apply_mem_toSubmodule g hw) with h | h
    · left
      apply Subrepresentation.toSubmodule_injective
      exact h
    · right
      apply Subrepresentation.toSubmodule_injective
      exact h

section core

variable {G : Type} [Group G]
variable (V : Type) [AddCommGroup V] [Module ℂ V] [DistribMulAction G V] [SMulCommClass G ℂ V]
variable (W : Type) [AddCommGroup W] [Module ℂ W] [DistribMulAction G W] [SMulCommClass G ℂ W]

local notation "ρV" => Representation.ofDistribMulAction ℂ G V
local notation "ρW" => Representation.ofDistribMulAction ℂ G W

set_option backward.isDefEq.respectTransparency false in

private theorem exists_injective_equivariant_finsupp_of_isIrreducible (hirr : (ρV).IsIrreducible)
    (κ : Type) (f : κ → (V →ₗ[ℂ] W)) (hf : ∀ (i : κ) (x : G) (v : V), f i (x • v) = x • f i v)
    (hW : ⨆ i : κ, LinearMap.range (f i) = ⊤) :
    ∃ (ι : Type) (L : W →ₗ[ℂ] (ι →₀ V)),
      Function.Injective L ∧ ∀ (x : G) (w : W), L (x • w) = x • L w := by
  classical
  haveI : IsSimpleModule (MonoidAlgebra ℂ G) (ρV).asModule :=
    (Representation.irreducible_iff_isSimpleModule_asModule (ρV)).mp hirr
  let Φ : κ → (ρV).IntertwiningMap (ρW) := fun i =>
    (f i).intertwiningMap_of_isIntertwiningMap (ρV) (ρW) (fun g v => hf i g v)
  let F : κ → ((ρV).asModule →ₗ[MonoidAlgebra ℂ G] (ρW).asModule) := fun i =>
    Representation.IntertwiningMap.equivLinearMapAsModule (ρV) (ρW) (Φ i)
  have hF : ∀ i, Function.Injective (F i) ∨ F i = 0 := fun i => by
    rcases Representation.IsIrreducible.injective_or_eq_zero (Φ i) with h | h
    · exact Or.inl h
    · right
      simp only [F, h, map_zero]
  let S : Set (Submodule (MonoidAlgebra ℂ G) (ρW).asModule) :=
    Set.range fun i : {i : κ // Function.Injective (F i)} => LinearMap.range (F i.1)
  have hS_simple : ∀ t ∈ S, IsSimpleModule (MonoidAlgebra ℂ G) t := by
    rintro t ⟨⟨i, hi⟩, rfl⟩
    exact IsSimpleModule.congr (LinearEquiv.ofInjective (F i) hi).symm
  have hS_top : sSup S = ⊤ := by
    refine eq_top_iff.mpr fun w' _ => ?_
    have hw : (ρW).asModuleEquiv w' ∈ (⊤ : Submodule ℂ W) := Submodule.mem_top
    rw [← hW] at hw
    have key : ∀ w : W, w ∈ ⨆ i, LinearMap.range (f i) → (ρW).asModuleEquiv.symm w ∈ sSup S := by
      intro w hw
      refine Submodule.iSup_induction (motive := fun w => (ρW).asModuleEquiv.symm w ∈ sSup S) _ hw ?_ ?_ ?_
      · rintro i _ ⟨v, rfl⟩
        rcases hF i with hi | hi
        · have hmem : (ρW).asModuleEquiv.symm (f i v) ∈ LinearMap.range (F i) :=
            ⟨(ρV).asModuleEquiv.symm v, rfl⟩
          exact (le_sSup ⟨⟨i, hi⟩, rfl⟩ : LinearMap.range (F i) ≤ sSup S) hmem
        · have hzero : f i v = 0 := by
            have h0 := LinearMap.congr_fun hi ((ρV).asModuleEquiv.symm v)
            exact h0
          rw [hzero, map_zero]
          exact Submodule.zero_mem _
      · show (ρW).asModuleEquiv.symm 0 ∈ sSup S
        rw [map_zero]
        exact Submodule.zero_mem _
      · intro a b ha hb
        show (ρW).asModuleEquiv.symm (a + b) ∈ sSup S
        rw [map_add]
        exact Submodule.add_mem _ ha hb
    have := key _ hw
    rwa [LinearEquiv.symm_apply_apply] at this
  haveI hS_inst : ∀ t : S, IsSimpleModule (MonoidAlgebra ℂ G) t := fun t => hS_simple t.1 t.2
  have hiso : IsIsotypicOfType (MonoidAlgebra ℂ G) (ρW).asModule (ρV).asModule := by
    intro m hm
    obtain ⟨t, ht, ⟨e⟩⟩ := Submodule.linearEquiv_of_le_sSup m S (hS_top ▸ le_top)
    obtain ⟨⟨i, hi⟩, rfl⟩ := ht
    exact ⟨e.trans (LinearEquiv.ofInjective (F i) hi).symm⟩
  haveI hss : IsSemisimpleModule (MonoidAlgebra ℂ G) (ρW).asModule := by
    refine IsSemisimpleModule.of_sSup_simples_eq_top (top_le_iff.mp ?_)
    rw [← hS_top]
    exact sSup_le_sSup fun t ht => hS_simple t ht
  obtain ⟨ι, ⟨e⟩⟩ := hiso.linearEquiv_finsupp
  refine ⟨ι, Finsupp.mapRange.linearMap (ρV).asModuleEquiv.toLinearMap ∘ₗ
    (e.restrictScalars ℂ).toLinearMap ∘ₗ (ρW).asModuleEquiv.symm.toLinearMap, ?_, ?_⟩
  · intro a b hab
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, Finsupp.mapRange.linearMap_apply] at hab
    have h1 := Finsupp.mapRange_injective _ _ (ρV).asModuleEquiv.injective hab
    have h2 := (e.restrictScalars ℂ).injective h1
    exact (ρW).asModuleEquiv.symm.injective h2
  · intro x w
    have h1 : (ρW).asModuleEquiv.symm (x • w) = MonoidAlgebra.of ℂ G x • (ρW).asModuleEquiv.symm w :=
      Representation.asModuleEquiv_symm_map_rho (ρW) x w
    have h2 : (e.restrictScalars ℂ) ((ρW).asModuleEquiv.symm (x • w)) =
        MonoidAlgebra.of ℂ G x • (e.restrictScalars ℂ) ((ρW).asModuleEquiv.symm w) := by
      rw [h1]
      exact map_smul e _ _
    ext i
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, Finsupp.mapRange.linearMap_apply,
      Finsupp.mapRange_apply, Finsupp.smul_apply, h2, Representation.asModuleEquiv_map_smul,
      Representation.asAlgebraHom_of]
    rfl

end core

theorem solution
    (q : ℕ) [Fact q.Prime]
    (V : Type) [AddCommGroup V] [Module ℂ V] [DistribMulAction (GL (Fin 2) ℚ_[q]) V]
    [SMulCommClass (GL (Fin 2) ℚ_[q]) ℂ V]
    (W : Type) [AddCommGroup W] [Module ℂ W] [DistribMulAction (GL (Fin 2) ℚ_[q]) W]
    [SMulCommClass (GL (Fin 2) ℚ_[q]) ℂ W]
    (hV : LocalNewvector.IsIrreducibleGLRep q V)
    (κ : Type) (f : κ → (V →ₗ[ℂ] W))
    (hf : ∀ (i : κ) (x : GL (Fin 2) ℚ_[q]) (v : V), f i (x • v) = x • f i v)
    (hW : ⨆ i : κ, LinearMap.range (f i) = ⊤) :
    ∃ (ι : Type) (L : W →ₗ[ℂ] (ι →₀ V)),
      Function.Injective L ∧ ∀ (x : GL (Fin 2) ℚ_[q]) (w : W), L (x • w) = x • L w := by
  exact exists_injective_equivariant_finsupp_of_isIrreducible V W
    (representation_isIrreducible_of_isIrreducibleGLRep q V hV) κ f hf hW
