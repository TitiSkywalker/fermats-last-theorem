import Mathlib
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneFunctor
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_OmegaNr_isTwistedAct_laws

set_option autoImplicit false

open CategoryTheory CerednikDrinfeld CerednikDrinfeld.FormalOmega

namespace OmegaLaws29

variable {𝒪 : Type} [CommRing 𝒪] {K₀ : Type} [Field K₀] [Algebra 𝒪 K₀] (π : 𝒪)
variable (Onr : Type) [CommRing Onr] [Algebra 𝒪 Onr] (Fr : Onr ≃ₐ[𝒪] Onr)

theorem eq_pullback_of_isPullback {B : Type} [CommRing B] [Algebra 𝒪 B] (g : Matrix.GeneralLinearGroup (Fin 2) K₀)
    (P P' : DeligneDatum (K := K₀) π B) (h : DeligneDatum.IsPullback (K := K₀) (π := π) B g P P') :
    P' = DeligneDatum.pullback π B g P := by
  apply DeligneDatum.ext'
  funext M
  exact h M

theorem isPullback_iff {B : Type} [CommRing B] [Algebra 𝒪 B] (g : Matrix.GeneralLinearGroup (Fin 2) K₀)
    (P P' : DeligneDatum (K := K₀) π B) :
    DeligneDatum.IsPullback (K := K₀) (π := π) B g P P' ↔ P' = DeligneDatum.pullback π B g P :=
  ⟨eq_pullback_of_isPullback π g P P', fun h => h ▸ DeligneDatum.isPullback_pullback π B g P⟩

theorem pullback_one_inv {B : Type} [CommRing B] [Algebra 𝒪 B] (P : DeligneDatum (K := K₀) π B) :
    DeligneDatum.pullback π B (1 : Matrix.GeneralLinearGroup (Fin 2) K₀)⁻¹ P = P :=
  (Omega.action K₀ π).act_one B P

theorem pullback_mul_inv {B : Type} [CommRing B] [Algebra 𝒪 B] (g g' : Matrix.GeneralLinearGroup (Fin 2) K₀)
    (P : DeligneDatum (K := K₀) π B) :
    DeligneDatum.pullback π B (g' * g)⁻¹ P = DeligneDatum.pullback π B g'⁻¹ (DeligneDatum.pullback π B g⁻¹ P) :=
  (Omega.action K₀ π).act_mul B g' g P

theorem frobTwist_frobTwist {B : Type} [CommRing B] [Algebra 𝒪 B] (m n : ℤ) (ψ : Onr →ₐ[𝒪] B) :
    frobTwist Onr Fr m (frobTwist Onr Fr n ψ) = frobTwist Onr Fr (n + m) ψ := by
  apply AlgHom.ext
  intro x
  show ψ ((Fr ^ n : Onr ≃ₐ[𝒪] Onr) ((Fr ^ m : Onr ≃ₐ[𝒪] Onr) x)) = ψ ((Fr ^ (n + m) : Onr ≃ₐ[𝒪] Onr) x)
  rw [zpow_add, AlgEquiv.mul_apply]

theorem frobTwist_zero {B : Type} [CommRing B] [Algebra 𝒪 B] (ψ : Onr →ₐ[𝒪] B) : frobTwist Onr Fr 0 ψ = ψ := by
  apply AlgHom.ext
  intro x
  show ψ ((Fr ^ (0 : ℤ) : Onr ≃ₐ[𝒪] Onr) x) = ψ x
  rw [zpow_zero, AlgEquiv.one_apply]

theorem frobTwist_vdet_mul (vdet : Matrix.GeneralLinearGroup (Fin 2) K₀ →* Multiplicative ℤ)
    {B : Type} [CommRing B] [Algebra 𝒪 B] (g g' : Matrix.GeneralLinearGroup (Fin 2) K₀) (ψ : Onr →ₐ[𝒪] B) :
    frobTwist Onr Fr (- Multiplicative.toAdd (vdet (g' * g))) ψ =
      frobTwist Onr Fr (- Multiplicative.toAdd (vdet g')) (frobTwist Onr Fr (- Multiplicative.toAdd (vdet g)) ψ) := by
  rw [frobTwist_frobTwist, map_mul, toAdd_mul]
  congr 1
  ring

end OmegaLaws29

open OmegaLaws29

theorem solution
    {𝒪 : Type} [CommRing 𝒪] {K₀ : Type} [Field K₀] [Algebra 𝒪 K₀] (π : 𝒪)
    (Onr : Type) [CommRing Onr] [Algebra 𝒪 Onr] (Fr : Onr ≃ₐ[𝒪] Onr)
    (vdet : Matrix.GeneralLinearGroup (Fin 2) K₀ →* Multiplicative ℤ) :
    (∀ (B : Type) [CommRing B] [Algebra 𝒪 B] (g : Matrix.GeneralLinearGroup (Fin 2) K₀) (x x' x'' : (AlgFunctor.prod (AlgFunctor.corep Onr) (Omega K₀ π)).obj B),
      OmegaNr.IsTwistedAct π Onr Fr vdet B g x x' → OmegaNr.IsTwistedAct π Onr Fr vdet B g x x'' → x' = x'') ∧
    (∀ (B : Type) [CommRing B] [Algebra 𝒪 B] (g : Matrix.GeneralLinearGroup (Fin 2) K₀) (x : (AlgFunctor.prod (AlgFunctor.corep Onr) (Omega K₀ π)).obj B),
      ∃ x', OmegaNr.IsTwistedAct π Onr Fr vdet B g x x') ∧
    (∀ (B : Type) [CommRing B] [Algebra 𝒪 B] (x : (AlgFunctor.prod (AlgFunctor.corep Onr) (Omega K₀ π)).obj B), OmegaNr.IsTwistedAct π Onr Fr vdet B 1 x x) ∧
    (∀ (B : Type) [CommRing B] [Algebra 𝒪 B] (g g' : Matrix.GeneralLinearGroup (Fin 2) K₀) (x y z : (AlgFunctor.prod (AlgFunctor.corep Onr) (Omega K₀ π)).obj B),
      OmegaNr.IsTwistedAct π Onr Fr vdet B g x y → OmegaNr.IsTwistedAct π Onr Fr vdet B g' y z →
      OmegaNr.IsTwistedAct π Onr Fr vdet B (g' * g) x z) ∧
    (∀ (B : Type) [CommRing B] [Algebra 𝒪 B] (B' : Type) [CommRing B'] [Algebra 𝒪 B'] (φ : B →ₐ[𝒪] B')
      (g : Matrix.GeneralLinearGroup (Fin 2) K₀) (x x' : (AlgFunctor.prod (AlgFunctor.corep Onr) (Omega K₀ π)).obj B),
      OmegaNr.IsTwistedAct π Onr Fr vdet B g x x' → OmegaNr.IsTwistedAct π Onr Fr vdet B' g ((AlgFunctor.prod (AlgFunctor.corep Onr) (Omega K₀ π)).map φ x) ((AlgFunctor.prod (AlgFunctor.corep Onr) (Omega K₀ π)).map φ x')) ∧

    (∀ (B : Type) [CommRing B] [Algebra 𝒪 B] (g g' : Matrix.GeneralLinearGroup (Fin 2) K₀) (ψ : Onr →ₐ[𝒪] B),
      frobTwist Onr Fr (- Multiplicative.toAdd (vdet (g' * g))) ψ =
        frobTwist Onr Fr (- Multiplicative.toAdd (vdet g')) (frobTwist Onr Fr (- Multiplicative.toAdd (vdet g)) ψ)) ∧
    (∀ (B : Type) [CommRing B] [Algebra 𝒪 B] (g : Matrix.GeneralLinearGroup (Fin 2) K₀) (P : (Omega K₀ π).obj B),
      ∃ P', DeligneDatum.IsPullback (K := K₀) (π := π) B g⁻¹ P P') ∧
    (∀ (B : Type) [CommRing B] [Algebra 𝒪 B] (g g' : Matrix.GeneralLinearGroup (Fin 2) K₀) (P P' P'' : (Omega K₀ π).obj B),
      DeligneDatum.IsPullback (K := K₀) (π := π) B g⁻¹ P P' → DeligneDatum.IsPullback (K := K₀) (π := π) B g'⁻¹ P' P'' →
      DeligneDatum.IsPullback (K := K₀) (π := π) B (g' * g)⁻¹ P P'') := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  ·
    intro B _ _ g x x' x'' h' h''
    obtain ⟨h1', h2'⟩ := h'
    obtain ⟨h1'', h2''⟩ := h''
    apply Prod.ext
    · rw [h1', h1'']
    · rw [eq_pullback_of_isPullback π _ _ _ h2', eq_pullback_of_isPullback π _ _ _ h2'']
  ·
    intro B _ _ g x
    exact ⟨(frobTwist Onr Fr (- Multiplicative.toAdd (vdet g)) x.1, DeligneDatum.pullback π B g⁻¹ x.2), rfl,
      DeligneDatum.isPullback_pullback π B g⁻¹ x.2⟩
  ·
    intro B _ _ x
    refine ⟨?_, ?_⟩
    · rw [map_one, show Multiplicative.toAdd (1 : Multiplicative ℤ) = 0 from rfl, neg_zero, frobTwist_zero]
    · rw [isPullback_iff, pullback_one_inv]
  ·
    intro B _ _ g g' x y z hxy hyz
    obtain ⟨h1, h2⟩ := hxy
    obtain ⟨h1', h2'⟩ := hyz
    refine ⟨?_, ?_⟩
    · rw [h1', h1, ← frobTwist_vdet_mul]
    · rw [isPullback_iff, pullback_mul_inv, ← eq_pullback_of_isPullback π _ _ _ h2, ← eq_pullback_of_isPullback π _ _ _ h2']
  ·
    intro B _ _ B' _ _ φ g x x' h
    obtain ⟨h1, h2⟩ := h
    refine ⟨?_, ?_⟩
    · show φ.comp x'.1 = frobTwist Onr Fr _ (φ.comp x.1)
      rw [h1]; rfl
    · show DeligneDatum.IsPullback (K := K₀) (π := π) B' g⁻¹ (DeligneDatum.map π φ x.2) (DeligneDatum.map π φ x'.2)
      rw [isPullback_iff, eq_pullback_of_isPullback π _ _ _ h2, DeligneDatum.map_pullback]
  ·
    intro B _ _ g g' ψ
    exact frobTwist_vdet_mul Onr Fr vdet g g' ψ
  ·
    intro B _ _ g P
    exact ⟨DeligneDatum.pullback π B g⁻¹ P, DeligneDatum.isPullback_pullback π B g⁻¹ P⟩
  ·
    intro B _ _ g g' P P' P'' h h'
    rw [isPullback_iff, pullback_mul_inv, ← eq_pullback_of_isPullback π _ _ _ h, ← eq_pullback_of_isPullback π _ _ _ h']
