import Definitions.Def_LocalNewvector_ConductorDatum
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.CategoryTheory.Subobject.Lattice
import Mathlib.Data.Finsupp.Pointwise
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
namespace P2MW.S_LocalNewvector_exists_iSup_range_eq_top_of_injective_linearMap_finsupp_of_isIrreducibleGLRep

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
variable (M : Type) [AddCommGroup M] [Module ℂ M] [DistribMulAction G M] [SMulCommClass G ℂ M]

local notation "ρV" => Representation.ofDistribMulAction ℂ G V
local notation "ρM" => Representation.ofDistribMulAction ℂ G M

set_option backward.isDefEq.respectTransparency false in

private theorem isSemisimple_and_isIsotypic_of_spanned (hirr : (ρV).IsIrreducible)
    (κ : Type) (f : κ → (V →ₗ[ℂ] M)) (hf : ∀ (i : κ) (x : G) (v : V), f i (x • v) = x • f i v)
    (hM : ⨆ i : κ, LinearMap.range (f i) = ⊤) :
    IsSemisimpleModule (MonoidAlgebra ℂ G) (ρM).asModule ∧
      IsIsotypicOfType (MonoidAlgebra ℂ G) (ρM).asModule (ρV).asModule := by
  classical
  haveI : IsSimpleModule (MonoidAlgebra ℂ G) (ρV).asModule :=
    (Representation.irreducible_iff_isSimpleModule_asModule (ρV)).mp hirr
  let Φ : κ → (ρV).IntertwiningMap (ρM) := fun i =>
    (f i).intertwiningMap_of_isIntertwiningMap (ρV) (ρM) (fun g v => hf i g v)
  let F : κ → ((ρV).asModule →ₗ[MonoidAlgebra ℂ G] (ρM).asModule) := fun i =>
    Representation.IntertwiningMap.equivLinearMapAsModule (ρV) (ρM) (Φ i)
  have hF : ∀ i, Function.Injective (F i) ∨ F i = 0 := fun i => by
    rcases Representation.IsIrreducible.injective_or_eq_zero (Φ i) with h | h
    · exact Or.inl h
    · right
      simp only [F, h, map_zero]
  let S : Set (Submodule (MonoidAlgebra ℂ G) (ρM).asModule) :=
    Set.range fun i : {i : κ // Function.Injective (F i)} => LinearMap.range (F i.1)
  have hS_simple : ∀ t ∈ S, IsSimpleModule (MonoidAlgebra ℂ G) t := by
    rintro t ⟨⟨i, hi⟩, rfl⟩
    exact IsSimpleModule.congr (LinearEquiv.ofInjective (F i) hi).symm
  have hS_top : sSup S = ⊤ := by
    refine eq_top_iff.mpr fun m' _ => ?_
    have hm : (ρM).asModuleEquiv m' ∈ (⊤ : Submodule ℂ M) := Submodule.mem_top
    rw [← hM] at hm
    have key : ∀ m : M, m ∈ ⨆ i, LinearMap.range (f i) → (ρM).asModuleEquiv.symm m ∈ sSup S := by
      intro m hm
      refine Submodule.iSup_induction (motive := fun m => (ρM).asModuleEquiv.symm m ∈ sSup S) _ hm ?_ ?_ ?_
      · rintro i _ ⟨v, rfl⟩
        rcases hF i with hi | hi
        · have hmem : (ρM).asModuleEquiv.symm (f i v) ∈ LinearMap.range (F i) :=
            ⟨(ρV).asModuleEquiv.symm v, rfl⟩
          exact (le_sSup ⟨⟨i, hi⟩, rfl⟩ : LinearMap.range (F i) ≤ sSup S) hmem
        · have hzero : f i v = 0 := by
            have h0 := LinearMap.congr_fun hi ((ρV).asModuleEquiv.symm v)
            exact h0
          rw [hzero, map_zero]
          exact Submodule.zero_mem _
      · show (ρM).asModuleEquiv.symm 0 ∈ sSup S
        rw [map_zero]
        exact Submodule.zero_mem _
      · intro a b ha hb
        show (ρM).asModuleEquiv.symm (a + b) ∈ sSup S
        rw [map_add]
        exact Submodule.add_mem _ ha hb
    have := key _ hm
    rwa [LinearEquiv.symm_apply_apply] at this
  haveI hS_inst : ∀ t : S, IsSimpleModule (MonoidAlgebra ℂ G) t := fun t => hS_simple t.1 t.2
  refine ⟨?_, ?_⟩
  · refine IsSemisimpleModule.of_sSup_simples_eq_top (top_le_iff.mp ?_)
    rw [← hS_top]
    exact sSup_le_sSup fun t ht => hS_simple t ht
  · intro m hm
    obtain ⟨t, ht, ⟨e⟩⟩ := Submodule.linearEquiv_of_le_sSup m S (hS_top ▸ le_top)
    obtain ⟨⟨i, hi⟩, rfl⟩ := ht
    exact ⟨e.trans (LinearEquiv.ofInjective (F i) hi).symm⟩

end core

section converse

variable {G : Type} [Group G]
variable (V : Type) [AddCommGroup V] [Module ℂ V] [DistribMulAction G V] [SMulCommClass G ℂ V]
variable (N : Type) [AddCommGroup N] [Module ℂ N] [DistribMulAction G N] [SMulCommClass G ℂ N]

local notation "ρV" => Representation.ofDistribMulAction ℂ G V
local notation "ρN" => Representation.ofDistribMulAction ℂ G N

set_option backward.isDefEq.respectTransparency false in

private theorem exists_spanning_of_injective_finsupp (hirr : (ρV).IsIrreducible)
    (ι : Type) (L : N →ₗ[ℂ] (ι →₀ V)) (hL : Function.Injective L)
    (hLx : ∀ (x : G) (n : N), L (x • n) = x • L n) :
    ∃ (κ : Type) (f : κ → (V →ₗ[ℂ] N)),
      (∀ (i : κ) (x : G) (v : V), f i (x • v) = x • f i v) ∧
        ⨆ i : κ, LinearMap.range (f i) = ⊤ := by
  classical
  obtain ⟨hssT, hisoT⟩ := isSemisimple_and_isIsotypic_of_spanned V (ι →₀ V) hirr ι
    (fun i => Finsupp.lsingle i) (fun i x v => (Finsupp.smul_single x i v).symm)
    Finsupp.iSup_lsingle_range
  let Φ : (ρN).IntertwiningMap (Representation.ofDistribMulAction ℂ G (ι →₀ V)) :=
    L.intertwiningMap_of_isIntertwiningMap (ρN) (Representation.ofDistribMulAction ℂ G (ι →₀ V))
      (fun g n => hLx g n)
  let F : (ρN).asModule →ₗ[MonoidAlgebra ℂ G]
      (Representation.ofDistribMulAction ℂ G (ι →₀ V)).asModule :=
    Representation.IntertwiningMap.equivLinearMapAsModule (ρN)
      (Representation.ofDistribMulAction ℂ G (ι →₀ V)) Φ
  have hF : Function.Injective F := fun a b hab => hL hab
  haveI hssN : IsSemisimpleModule (MonoidAlgebra ℂ G) (ρN).asModule :=
    IsSemisimpleModule.of_injective F hF
  have hisoN : IsIsotypicOfType (MonoidAlgebra ℂ G) (ρN).asModule (ρV).asModule :=
    hisoT.of_injective F hF
  obtain ⟨κ, ⟨e⟩⟩ := hisoN.linearEquiv_finsupp
  let g : κ → (V →ₗ[ℂ] N) := fun j =>
    (ρN).asModuleEquiv.toLinearMap ∘ₗ (e.symm.restrictScalars ℂ).toLinearMap ∘ₗ
      (Finsupp.lsingle j : (ρV).asModule →ₗ[MonoidAlgebra ℂ G] (κ →₀ (ρV).asModule)).restrictScalars ℂ ∘ₗ
        (ρV).asModuleEquiv.symm.toLinearMap
  refine ⟨κ, g, ?_, ?_⟩
  · intro j x v
    have h1 : (ρV).asModuleEquiv.symm (x • v) = MonoidAlgebra.of ℂ G x • (ρV).asModuleEquiv.symm v :=
      Representation.asModuleEquiv_symm_map_rho (ρV) x v
    show (ρN).asModuleEquiv (e.symm
        ((Finsupp.lsingle j : (ρV).asModule →ₗ[MonoidAlgebra ℂ G] (κ →₀ (ρV).asModule))
          ((ρV).asModuleEquiv.symm (x • v)))) =
      x • (ρN).asModuleEquiv (e.symm
        ((Finsupp.lsingle j : (ρV).asModule →ₗ[MonoidAlgebra ℂ G] (κ →₀ (ρV).asModule))
          ((ρV).asModuleEquiv.symm v)))
    rw [h1, LinearMap.map_smul, LinearEquiv.map_smul, Representation.asModuleEquiv_map_smul,
      Representation.asAlgebraHom_of]
    rfl
  · refine eq_top_iff.mpr fun n _ => ?_
    have hn : n = (ρN).asModuleEquiv (e.symm (e ((ρN).asModuleEquiv.symm n))) := by
      rw [LinearEquiv.symm_apply_apply, LinearEquiv.apply_symm_apply]
    rw [hn]
    generalize e ((ρN).asModuleEquiv.symm n) = t
    refine Finsupp.induction_linear t ?_ ?_ ?_
    · rw [map_zero, map_zero]
      exact Submodule.zero_mem _
    · intro a b ha hb
      rw [map_add, map_add]
      exact Submodule.add_mem _ ha hb
    · intro j w
      refine Submodule.mem_iSup_of_mem j ⟨(ρV).asModuleEquiv w, ?_⟩
      show (ρN).asModuleEquiv (e.symm (Finsupp.lsingle j ((ρV).asModuleEquiv.symm ((ρV).asModuleEquiv w)))) =
        (ρN).asModuleEquiv (e.symm (Finsupp.single j w))
      rw [LinearEquiv.symm_apply_apply]
      rfl

end converse

theorem solution
    (q : ℕ) [Fact q.Prime]
    (V : Type) [AddCommGroup V] [Module ℂ V] [DistribMulAction (GL (Fin 2) ℚ_[q]) V]
    [SMulCommClass (GL (Fin 2) ℚ_[q]) ℂ V]
    (N : Type) [AddCommGroup N] [Module ℂ N] [DistribMulAction (GL (Fin 2) ℚ_[q]) N]
    [SMulCommClass (GL (Fin 2) ℚ_[q]) ℂ N]
    (hV : LocalNewvector.IsIrreducibleGLRep q V)
    (ι : Type) (L : N →ₗ[ℂ] (ι →₀ V)) (hL : Function.Injective L)
    (hLx : ∀ (x : GL (Fin 2) ℚ_[q]) (n : N), L (x • n) = x • L n) :
    ∃ (κ : Type) (f : κ → (V →ₗ[ℂ] N)),
      (∀ (i : κ) (x : GL (Fin 2) ℚ_[q]) (v : V), f i (x • v) = x • f i v) ∧
        ⨆ i : κ, LinearMap.range (f i) = ⊤ := by
  exact exists_spanning_of_injective_finsupp V N
    (representation_isIrreducible_of_isIrreducibleGLRep q V hV) ι L hL hLx

