import Mathlib.NumberTheory.Padics.HeightOneSpectrum
import Mathlib.NumberTheory.Padics.ValuativeRel
import Mathlib
import Definitions.Def_CerednikDrinfeld_ShimuraCurve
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
namespace P2MW.S_QuaternionAlgebra_IsIndefiniteRamifiedExactlyAt_forall_isUnit_tensorProduct_padic_iff

set_option autoImplicit false

open scoped Quaternion TensorProduct
open IsDedekindDomain NumberField

namespace RamifiedPadicDictionary

noncomputable def placeOf (ℓ : ℕ) [hℓ : Fact ℓ.Prime] : HeightOneSpectrum (𝓞 ℚ) :=
  (Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ)).symm ⟨ℓ, hℓ.out⟩

theorem primesEquiv_placeOf (ℓ : ℕ) [hℓ : Fact ℓ.Prime] :
    Rat.HeightOneSpectrum.primesEquiv (placeOf ℓ) = ⟨ℓ, hℓ.out⟩ :=
  Equiv.apply_symm_apply _ _

theorem natGenerator_placeOf (ℓ : ℕ) [Fact ℓ.Prime] :
    Rat.HeightOneSpectrum.natGenerator (placeOf ℓ) = ℓ :=
  congrArg Subtype.val (primesEquiv_placeOf ℓ)

theorem natCast_mem_placeOf_iff (ℓ : ℕ) [Fact ℓ.Prime] (n : ℕ) :
    ((n : ℕ) : 𝓞 ℚ) ∈ (placeOf ℓ).asIdeal ↔ ℓ ∣ n := by
  have h := Rat.HeightOneSpectrum.natGenerator_dvd_iff (placeOf ℓ) (n := n)
  rw [natGenerator_placeOf ℓ, ← map_natCast (Rat.IsIntegralClosure.intEquiv (𝓞 ℚ)) n] at h
  rw [h]
  exact (Ideal.apply_mem_of_equiv_iff (f := Rat.IsIntegralClosure.intEquiv (𝓞 ℚ))).symm

noncomputable def tensorEquiv (a b : ℚ) (ℓ : ℕ) [hℓ : Fact ℓ.Prime] :
    ℍ[ℚ, a, b] ⊗[ℚ] ℚ_[ℓ] ≃ₐ[ℚ] ℍ[ℚ, a, b] ⊗[ℚ] (placeOf ℓ).adicCompletion ℚ :=
  Algebra.TensorProduct.congr (AlgEquiv.refl : ℍ[ℚ, a, b] ≃ₐ[ℚ] ℍ[ℚ, a, b])
    (Padic.adicCompletionEquiv (𝓞 ℚ) ⟨ℓ, hℓ.out⟩).toAlgEquiv

theorem forall_isUnit_iff_of_ringEquiv {A B : Type*} [Ring A] [Ring B] (e : A ≃+* B) :
    (∀ x : A, x ≠ 0 → IsUnit x) ↔ (∀ y : B, y ≠ 0 → IsUnit y) := by
  constructor
  · intro h y hy
    have hx : e.symm y ≠ 0 := fun h0 => hy (by simpa using congrArg e h0)
    simpa using (h _ hx).map e
  · intro h x hx
    have hy : e x ≠ 0 := fun h0 => hx (by simpa using congrArg e.symm h0)
    simpa using (h _ hy).map e.symm

end RamifiedPadicDictionary

open RamifiedPadicDictionary in
theorem solution
    {a b : ℚ} {q q' : ℕ} (hB : QuaternionAlgebra.IsIndefiniteRamifiedExactlyAt a b q q')
    (ℓ : ℕ) [Fact ℓ.Prime] :
    (∀ x : ℍ[ℚ, a, b] ⊗[ℚ] ℚ_[ℓ], x ≠ 0 → IsUnit x) ↔ (ℓ ∣ q ∨ ℓ ∣ q') := by
  rw [forall_isUnit_iff_of_ringEquiv (tensorEquiv a b ℓ).toRingEquiv]
  change (∀ y : ℍ[ℚ, a, b] ⊗[ℚ] (placeOf ℓ).adicCompletion ℚ, y ≠ 0 → IsUnit y) ↔ _
  rw [hB.2 (placeOf ℓ), natCast_mem_placeOf_iff, natCast_mem_placeOf_iff]
