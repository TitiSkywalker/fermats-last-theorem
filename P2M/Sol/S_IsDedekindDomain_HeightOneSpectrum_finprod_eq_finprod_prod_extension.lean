import Mathlib.Computability.TuringMachine.Computable
import Mathlib
import Definitions.Def_Mathlib_RingTheory_Localization_BaseChange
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
namespace P2MW.S_IsDedekindDomain_HeightOneSpectrum_finprod_eq_finprod_prod_extension

set_option autoImplicit false

open NumberField IsDedekindDomain IsDedekindDomain.HeightOneSpectrum

theorem solution
    (E : Type) [Field E] [NumberField E] (M : Type) [Field M] [NumberField M] [Algebra E M]
    {A : Type} [CommMonoid A] (g : HeightOneSpectrum (𝓞 M) → A) (hg : (Function.mulSupport g).Finite) :
    ∏ᶠ w : HeightOneSpectrum (𝓞 M), g w =
      ∏ᶠ v : HeightOneSpectrum (𝓞 E),
        (letI := Extension.fintype (𝓞 E) E M (𝓞 M) v; ∏ w : v.Extension (𝓞 M), g w.1) := by
  classical
  set π : HeightOneSpectrum (𝓞 M) → HeightOneSpectrum (𝓞 E) := fun w => w.under (𝓞 E) with hπ
  set s : Finset (HeightOneSpectrum (𝓞 M)) := hg.toFinset with hs
  have hmem : ∀ w, w ∈ s ↔ g w ≠ 1 := fun w => by simp [hs, Function.mem_mulSupport]
  set t : Finset (HeightOneSpectrum (𝓞 E)) := s.image π with ht
  set G : HeightOneSpectrum (𝓞 E) → A := fun v =>
    (letI := Extension.fintype (𝓞 E) E M (𝓞 M) v; ∏ w : v.Extension (𝓞 M), g w.1) with hG
  have hGv : ∀ v, G v = ∏ w ∈ s.filter (fun w => π w = v), g w := by
    intro v
    letI := Extension.fintype (𝓞 E) E M (𝓞 M) v
    have h1 : G v = ∏ w ∈ (Finset.univ : Finset (v.Extension (𝓞 M))).map ⟨fun w : v.Extension (𝓞 M) => w.1, Subtype.val_injective⟩, g w := by
      rw [Finset.prod_map]
      rfl
    rw [h1]
    symm
    apply Finset.prod_subset
    · intro w hw
      rw [Finset.mem_filter] at hw
      rw [Finset.mem_map]
      exact ⟨⟨w, hw.2⟩, Finset.mem_univ _, rfl⟩
    · intro w hw hw'
      rw [Finset.mem_map] at hw
      obtain ⟨⟨w₀, hw₀⟩, -, rfl⟩ := hw
      by_contra hne
      exact hw' (Finset.mem_filter.mpr ⟨(hmem _).mpr hne, hw₀⟩)
  have hGsupp : Function.mulSupport G ⊆ ↑t := by
    intro v hv
    rw [Function.mem_mulSupport, hGv] at hv
    by_contra hvt
    apply hv
    apply Finset.prod_eq_one
    intro w hw
    rw [Finset.mem_filter] at hw
    exfalso
    exact hvt (Finset.mem_coe.mpr (Finset.mem_image.mpr ⟨w, hw.1, hw.2⟩))
  have hL : ∏ᶠ w : HeightOneSpectrum (𝓞 M), g w = ∏ w ∈ s, g w :=
    finprod_eq_prod_of_mulSupport_subset g (by intro w hw; exact Finset.mem_coe.mpr ((hmem w).mpr hw))
  have hR : ∏ᶠ v : HeightOneSpectrum (𝓞 E), G v = ∏ v ∈ t, G v := finprod_eq_prod_of_mulSupport_subset G hGsupp
  change ∏ᶠ w : HeightOneSpectrum (𝓞 M), g w = ∏ᶠ v : HeightOneSpectrum (𝓞 E), G v
  rw [hL, hR]
  simp_rw [hGv]
  exact (Finset.prod_fiberwise_of_maps_to (fun w hw => Finset.mem_image_of_mem π hw) g).symm
