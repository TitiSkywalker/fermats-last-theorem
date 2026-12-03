import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.ModelTheory.Order
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib
import Definitions.Def_HopfAlgebra_CartierDual
import Definitions.Def_HopfAlgebra_CartierDualMap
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
namespace P2MW.S_HopfAlgebra_isLocalRing_cartierDual_of_surjective

set_option autoImplicit false

namespace UnipotentSubgroup

variable {k : Type*} [Field k]
  {A : Type*} [CommRing A] [Bialgebra k A] [Coalgebra.IsCocomm k A] [Module.Finite k A]
  {B : Type*} [CommRing B] [Bialgebra k B] [Coalgebra.IsCocomm k B] [Module.Finite k B]

lemma nontrivial_of_bialgebra (K : Type*) [Field K] (C : Type*) [CommRing C] [Bialgebra K C] :
    Nontrivial C :=
  ⟨⟨0, 1, fun h => zero_ne_one (α := K)
    (by simpa using congrArg (Coalgebra.counit (R := K) (A := C)) h)⟩⟩

theorem isLocalRing_of_surjective (π : A →ₐc[k] B) (hπ : Function.Surjective π)
    (hA : IsLocalRing (CartierDual k A)) : IsLocalRing (CartierDual k B) := by
  haveI := hA
  haveI : Nontrivial B := nontrivial_of_bialgebra k B
  haveI : Nontrivial (CartierDual k B) := ⟨⟨0, 1, fun h => by
    have h1 := congrArg (fun χ : CartierDual k B => χ 1) h
    simp only [CartierDual.one_apply, Bialgebra.counit_one] at h1
    exact zero_ne_one h1⟩⟩
  let ι : CartierDual k B →ₐ[k] CartierDual k A := CartierDual.mapAlgHom π
  have hι : Function.Injective ι := by
    intro φ ψ h
    apply CartierDual.ext
    intro b
    obtain ⟨a, rfl⟩ := hπ b
    have := congrArg (fun χ : CartierDual k A => χ a) h
    simpa [ι, CartierDual.mapAlgHom_apply] using this

  have key : ∀ φ : CartierDual k B,
      ¬ IsUnit φ ↔ ι φ ∈ IsLocalRing.maximalIdeal (CartierDual k A) := by
    intro φ
    constructor
    · intro hφ
      by_contra hmem
      have hu : IsUnit (ι φ) := by
        by_contra hnu
        exact hmem ((IsLocalRing.mem_maximalIdeal _).2 (mem_nonunits_iff.2 hnu))

      have hinj : Function.Injective (LinearMap.mulLeft k φ) := by
        intro x y hxy
        have h1 : φ * x = φ * y := hxy
        have h2 : ι φ * ι x = ι φ * ι y := by rw [← map_mul, ← map_mul, h1]
        exact hι (hu.mul_left_cancel h2)
      have hsurj : Function.Surjective (LinearMap.mulLeft k φ) :=
        LinearMap.surjective_of_injective hinj
      obtain ⟨x, hx⟩ := hsurj 1
      exact hφ (isUnit_iff_exists_inv.2 ⟨x, hx⟩)
    · intro hmem hu
      exact mem_nonunits_iff.1 ((IsLocalRing.mem_maximalIdeal _).1 hmem) (hu.map ι)
  refine IsLocalRing.of_nonunits_add ?_
  intro a b ha hb
  rw [mem_nonunits_iff, key] at ha hb ⊢
  rw [map_add]
  exact Ideal.add_mem _ ha hb

end UnipotentSubgroup

universe u v w

theorem solution
    (k : Type u) [Field k]
    (A : Type v) [CommRing A] [Bialgebra k A] [Coalgebra.IsCocomm k A] [Module.Finite k A]
    (B : Type w) [CommRing B] [Bialgebra k B] [Coalgebra.IsCocomm k B] [Module.Finite k B]
    (π : A →ₐc[k] B) (hπ : Function.Surjective π) (hA : IsLocalRing (CartierDual k A)) :
    IsLocalRing (CartierDual k B) :=
  UnipotentSubgroup.isLocalRing_of_surjective π hπ hA
