import Mathlib
import Definitions.Def_M4aHerbrand_IdeleClassVocab
import Definitions.Def_M4aHerbrand_SIdeleClassGroup
import Definitions.Def_M4aHerbrand_GenuineDescent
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
namespace P2MW.S_M4aHerbrand_GenuineDescent_map_beta_unitIdelesTrivialOn_placesOverPrimes_le

set_option autoImplicit false
open NumberField IsDedekindDomain M4aHerbrand M4aHerbrand.GenuineDescent M4aHerbrand.Bridge

theorem solution
    (E F : Type) [Field E] [NumberField E] [Field F] [NumberField F] [Algebra E F] (S : Set Nat.Primes) :
    (unitIdelesTrivialOn (𝓞 E) E (NumberField.placesOverPrimes E S)).map
        (Units.map ((genuineBaseChange E F).β : AdeleRing (𝓞 E) E →+* AdeleRing (𝓞 F) F).toMonoidHom)
      ≤ unitIdelesTrivialOn (𝓞 F) F (NumberField.placesOverPrimes F S) := by
  classical
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨hU, hinf, hT⟩ := (mem_unitIdelesTrivialOn_iff _ x).mp hx
  have hβ : ((genuineBaseChange E F).β : AdeleRing (𝓞 E) E →+* AdeleRing (𝓞 F) F) = genuineβ E F := rfl

  have hunder : ∀ w : HeightOneSpectrum (𝓞 F),
      w ∈ NumberField.placesOverPrimes F S ↔ w.under (𝓞 E) ∈ NumberField.placesOverPrimes E S := by
    intro w
    simp only [NumberField.mem_placesOverPrimes_iff]
    refine exists_congr fun q => and_congr_right fun _ => ?_
    have : (algebraMap (𝓞 E) (𝓞 F)) ((q : ℕ) : 𝓞 E) = ((q : ℕ) : 𝓞 F) := map_natCast _ q
    constructor
    · intro h
      have h' : (algebraMap (𝓞 E) (𝓞 F)) ((q : ℕ) : 𝓞 E) ∈ w.asIdeal := by rw [this]; exact h
      simpa [Ideal.mem_comap] using h'
    · intro h
      have h' : (algebraMap (𝓞 E) (𝓞 F)) ((q : ℕ) : 𝓞 E) ∈ w.asIdeal := by simpa [Ideal.mem_comap] using h
      rw [this] at h'; exact h'
  rw [mem_unitIdelesTrivialOn_iff]
  refine ⟨fun w hw => ?_, ?_, fun w hw => ?_⟩
  · have hv : w.under (𝓞 E) ∉ NumberField.placesOverPrimes E S := fun h => hw ((hunder w).mpr h)
    obtain ⟨h1, h2⟩ := hU _ hv
    refine ⟨?_, ?_⟩
    · show (((genuineBaseChange E F).β : AdeleRing (𝓞 E) E →+* AdeleRing (𝓞 F) F) (x : AdeleRing (𝓞 E) E)).2 w ∈ _
      rw [hβ, genuineβ_snd, finiteConorm_apply]
      exact finiteLocalHom_mapsTo (𝓞 E) E F (𝓞 F) w h1
    · rw [← map_inv]
      show (((genuineBaseChange E F).β : AdeleRing (𝓞 E) E →+* AdeleRing (𝓞 F) F) ((x⁻¹ : (AdeleRing (𝓞 E) E)ˣ) : AdeleRing (𝓞 E) E)).2 w ∈ _
      rw [hβ, genuineβ_snd, finiteConorm_apply]
      exact finiteLocalHom_mapsTo (𝓞 E) E F (𝓞 F) w h2
  · apply Units.ext
    show (((genuineBaseChange E F).β : AdeleRing (𝓞 E) E →+* AdeleRing (𝓞 F) F) (x : AdeleRing (𝓞 E) E)).1 = 1
    have hx1 : (x : AdeleRing (𝓞 E) E).1 = 1 := by rw [← coe_infPart_apply, hinf, Units.val_one]
    rw [hβ, genuineβ_fst, hx1, map_one]
  · apply Units.ext
    show (((genuineBaseChange E F).β : AdeleRing (𝓞 E) E →+* AdeleRing (𝓞 F) F) (x : AdeleRing (𝓞 E) E)).2 w = 1
    have hx2 : (x : AdeleRing (𝓞 E) E).2 (w.under (𝓞 E)) = 1 := by
      rw [← coe_finPart_apply, hT _ ((hunder w).mp hw), Units.val_one]
    rw [hβ, genuineβ_snd, finiteConorm_apply, hx2, map_one]
