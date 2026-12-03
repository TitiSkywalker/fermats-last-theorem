import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.WittVector.Isocrystal
import Mathlib
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Definitions.Def_CerednikDrinfeld_ModuliPackageDescent
import Definitions.Def_CerednikDrinfeld_ModuliPackageDeformation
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
namespace P2MW.S_CerednikDrinfeld_SpecialFormal_ModuliPackage_isNoetherianRing_pullbackRing_of_surjective

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.SpecialFormal.ModuliPackage

namespace NoethPullbackAux

theorem isNoetherian_compHom {R S M : Type} [CommRing R] [CommRing S] [AddCommGroup M] [Module S M]
    (f : R →+* S) (hf : Function.Surjective f) [IsNoetherian S M] :
    @IsNoetherian R M _ _ (Module.compHom M f) := by
  letI : Module R M := Module.compHom M f
  rw [isNoetherian_def]
  intro N

  let N' : Submodule S M :=
    { carrier := N
      zero_mem' := N.zero_mem
      add_mem' := fun ha hb => N.add_mem ha hb
      smul_mem' := fun s x hx => by
        obtain ⟨r, rfl⟩ := hf s
        exact N.smul_mem r hx }
  obtain ⟨t, ht⟩ := (isNoetherian_def.mp inferInstance) N'
  refine ⟨t, le_antisymm ?_ ?_⟩
  · rw [Submodule.span_le]
    intro x hx
    have : x ∈ N' := ht ▸ Submodule.subset_span hx
    exact this
  · intro x hx
    have hx' : x ∈ Submodule.span S (t : Set M) := ht.symm ▸ (show x ∈ N' from hx)
    refine Submodule.span_induction (p := fun y _ => y ∈ Submodule.span R (t : Set M)) ?_ ?_ ?_ ?_ hx'
    · intro y hy; exact Submodule.subset_span hy
    · exact Submodule.zero_mem _
    · intro y z _ _ hy hz; exact Submodule.add_mem _ hy hz
    · intro s y _ hy
      obtain ⟨r, rfl⟩ := hf s
      exact Submodule.smul_mem _ r hy

end NoethPullbackAux

open NoethPullbackAux in

theorem noethPullback {B B' B'' : Type} [CommRing B] [CommRing B'] [CommRing B'']
    [IsNoetherianRing B'] [IsNoetherianRing B'']
    (φ' : B' →+* B) (φ'' : B'' →+* B) (hφ' : Function.Surjective φ') (hφ'' : Function.Surjective φ'') :
    IsNoetherianRing (pullbackRing φ' φ'') := by
  classical
  let P := pullbackRing φ' φ''

  have hfst : Function.Surjective (pullbackFst φ' φ'') := by
    intro b'
    obtain ⟨b'', hb''⟩ := hφ'' (φ' b')
    exact ⟨⟨(b', b''), hb''.symm⟩, rfl⟩
  have hsnd : Function.Surjective (pullbackSnd φ' φ'') := by
    intro b''
    obtain ⟨b', hb'⟩ := hφ' (φ'' b'')
    exact ⟨⟨(b', b''), hb'⟩, rfl⟩

  letI mB' : Module P B' := Module.compHom B' (pullbackFst φ' φ'')
  letI mB'' : Module P B'' := Module.compHom B'' (pullbackSnd φ' φ'')
  haveI : IsNoetherian P B' := isNoetherian_compHom (pullbackFst φ' φ'') hfst
  haveI : IsNoetherian P B'' := isNoetherian_compHom (pullbackSnd φ' φ'') hsnd

  let g : P →ₗ[P] B' :=
    { toFun := fun z => z.1.1
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  let K : Submodule P P := LinearMap.ker g

  let j : K →ₗ[P] B'' :=
    { toFun := fun k => k.1.1.2
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  have hj : Function.Injective j := by
    intro k k' h
    have h1 : k.1.1.1 = 0 := k.2
    have h1' : k'.1.1.1 = 0 := k'.2
    exact Subtype.ext (Subtype.ext (Prod.ext (h1.trans h1'.symm) h))
  haveI : IsNoetherian P K := isNoetherian_of_injective j hj
  have hP : IsNoetherian P P := isNoetherian_of_range_eq_ker K.subtype g (by rw [Submodule.range_subtype])
  exact hP

theorem solution
    {B B' B'' : Type} [CommRing B] [CommRing B'] [CommRing B'']
    [IsNoetherianRing B'] [IsNoetherianRing B'']
    (φ' : B' →+* B) (φ'' : B'' →+* B) (hφ' : Function.Surjective φ') (hφ'' : Function.Surjective φ'') :
    IsNoetherianRing (ModuliPackage.pullbackRing φ' φ'') :=
  noethPullback φ' φ'' hφ' hφ''
