import Definitions.Def_GaloisRep_Flat
import Definitions.Def_EllipticCurve_TateModule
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
namespace P2MW.S_WeierstrassCurve_tateModuleRep_isFlatAt

open scoped WeierstrassCurve.Affine
open WeierstrassCurve.Affine.Point

namespace EF3aHelpers

variable {p : ℕ} [Fact p.Prime] {M : Type} [AddCommGroup M]

private theorem mk_eq_mk_iff (j : ℕ) (x y : TateModule p M) :
    (Submodule.Quotient.mk x :
        TateModule p M ⧸
          (IsLocalRing.maximalIdeal ℤ_[p] ^ j • (⊤ : Submodule ℤ_[p] (TateModule p M)))) =
      Submodule.Quotient.mk y ↔
      TateModule.proj p M j x = TateModule.proj p M j y := by
  rw [Submodule.Quotient.eq, ← TateModule.proj_eq_zero_iff, map_sub, sub_eq_zero]

variable (hcard : ∀ n : ℕ,
  Nat.card (Submodule.torsionBy ℤ M ((p ^ n : ℕ) : ℤ)) = (p ^ n) ^ 2)

private noncomputable def levelQuotEquiv (j : ℕ) :
    Submodule.torsionBy ℤ M ((p ^ j : ℕ) : ℤ) ≃
      (TateModule p M ⧸
        (IsLocalRing.maximalIdeal ℤ_[p] ^ j • (⊤ : Submodule ℤ_[p] (TateModule p M)))) :=
  Equiv.ofBijective
    (fun m => Submodule.Quotient.mk
      (Classical.choose (TateModule.proj_surjective hcard j (m : M) m.2)))
    ⟨fun m₁ m₂ h => by
      rw [mk_eq_mk_iff, Classical.choose_spec (TateModule.proj_surjective hcard j _ m₁.2),
        Classical.choose_spec (TateModule.proj_surjective hcard j _ m₂.2)] at h
      exact Subtype.ext h,
     fun z => by
      obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ z
      refine ⟨⟨TateModule.proj p M j x, TateModule.proj_mem_torsionBy j x⟩, ?_⟩
      rw [mk_eq_mk_iff, Classical.choose_spec (TateModule.proj_surjective hcard j _
        (TateModule.proj_mem_torsionBy j x))]⟩

private theorem levelQuotEquiv_eq_mk (j : ℕ)
    (m : Submodule.torsionBy ℤ M ((p ^ j : ℕ) : ℤ)) (x : TateModule p M)
    (h : TateModule.proj p M j x = (m : M)) :
    levelQuotEquiv hcard j m = Submodule.Quotient.mk x := by
  rw [show levelQuotEquiv hcard j m = Submodule.Quotient.mk
      (Classical.choose (TateModule.proj_surjective hcard j (m : M) m.2)) from rfl,
    mk_eq_mk_iff, Classical.choose_spec (TateModule.proj_surjective hcard j _ m.2), h]

private theorem levelQuotEquiv_add (j : ℕ)
    (m₁ m₂ : Submodule.torsionBy ℤ M ((p ^ j : ℕ) : ℤ)) :
    levelQuotEquiv hcard j (m₁ + m₂) = levelQuotEquiv hcard j m₁ + levelQuotEquiv hcard j m₂ := by
  rw [show levelQuotEquiv hcard j m₁ = Submodule.Quotient.mk
      (Classical.choose (TateModule.proj_surjective hcard j (m₁ : M) m₁.2)) from rfl,
    show levelQuotEquiv hcard j m₂ = Submodule.Quotient.mk
      (Classical.choose (TateModule.proj_surjective hcard j (m₂ : M) m₂.2)) from rfl,
    ← Submodule.Quotient.mk_add]
  refine levelQuotEquiv_eq_mk hcard j _ _ ?_
  rw [map_add, Classical.choose_spec (TateModule.proj_surjective hcard j _ m₁.2),
    Classical.choose_spec (TateModule.proj_surjective hcard j _ m₂.2)]
  rfl

end EF3aHelpers

namespace EF3aCurve

open EF3aHelpers

variable (W : WeierstrassCurve ℚ) (p : ℕ) [Fact p.Prime]
  (hcard : ∀ n : ℕ,
    Nat.card (Submodule.torsionBy ℤ (W⁄(AlgebraicClosure ℚ)).Point ((p ^ n : ℕ) : ℤ)) =
      (p ^ n) ^ 2)

private theorem levelQuotEquiv_levelAction (j : ℕ)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
    (m : Submodule.torsionBy ℤ (W⁄(AlgebraicClosure ℚ)).Point ((p ^ j : ℕ) : ℤ)) :
    levelQuotEquiv hcard j (σ • m) =
      (W.tateModuleRep p hcard).levelAction (IsLocalRing.maximalIdeal ℤ_[p] ^ j) σ
        (levelQuotEquiv hcard j m) := by
  obtain ⟨x, hx⟩ : ∃ x : TateModule p (W⁄(AlgebraicClosure ℚ)).Point,
      TateModule.proj p (W⁄(AlgebraicClosure ℚ)).Point j x = (m : (W⁄(AlgebraicClosure ℚ)).Point) :=
    TateModule.proj_surjective hcard j (m : (W⁄(AlgebraicClosure ℚ)).Point) m.2
  have h1 : levelQuotEquiv hcard j m = Submodule.Quotient.mk x :=
    levelQuotEquiv_eq_mk hcard j m x hx
  have h2 : (W.tateModuleRep p hcard).levelAction (IsLocalRing.maximalIdeal ℤ_[p] ^ j) σ
      (Submodule.Quotient.mk x) =
      Submodule.Quotient.mk ((W.tateModuleRep p hcard).ρ σ x) := Submodule.mapQ_apply _ _ _ _
  rw [h1]
  have h3 : levelQuotEquiv hcard j (σ • m) =
      Submodule.Quotient.mk ((W.tateModuleRep p hcard).ρ σ x) := by
    refine levelQuotEquiv_eq_mk hcard j _ _ ?_
    have hlevel : TateModule.proj p (W⁄(AlgebraicClosure ℚ)).Point j
        ((W.tateModuleRep p hcard).ρ σ x) =
        σ • TateModule.proj p (W⁄(AlgebraicClosure ℚ)).Point j x := rfl
    rw [hlevel, hx]
    rfl
  exact h3.trans h2.symm

end EF3aCurve

open EF3aHelpers EF3aCurve in
open scoped WeierstrassCurve.Affine in
open WeierstrassCurve.Affine.Point in
theorem solution
    (W : WeierstrassCurve ℚ) (p : ℕ) [Fact p.Prime]
    (hcard : ∀ n : ℕ,
      Nat.card (Submodule.torsionBy ℤ (W⁄(AlgebraicClosure ℚ)).Point ((p ^ n : ℕ) : ℤ)) =
        (p ^ n) ^ 2)
    (hprol :
      ∀ n : ℕ, 0 < n →
        ∃ (H : Type) (_ : CommRing H) (_ : HopfAlgebra (GaloisRep.ratLocalizedAt p) H),
          Module.Finite (GaloisRep.ratLocalizedAt p) H ∧
          Module.Flat (GaloisRep.ratLocalizedAt p) H ∧
          Coalgebra.IsCocomm (GaloisRep.ratLocalizedAt p) H ∧
          ∃ e : WithConv (H →ₐ[GaloisRep.ratLocalizedAt p] AlgebraicClosure ℚ) ≃
              Submodule.torsionBy ℤ (W⁄(AlgebraicClosure ℚ)).Point ((p ^ n : ℕ) : ℤ),
            (∀ f g, e (f * g) = e f + e g) ∧
            ∀ (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
              (f g : WithConv (H →ₐ[GaloisRep.ratLocalizedAt p] AlgebraicClosure ℚ)),
              (∀ h : H, g h = σ (f h)) → e g = σ • (e f)) :
    (W.tateModuleRep p hcard).IsFlatAt p := by
  constructor
  ·
    haveI : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩
    exact Finite.of_equiv (ZMod p) (PadicInt.residueField (p := p)).symm.toEquiv
  · intro I hIfin

    have hI_ne : I ≠ ⊥ := by
      rintro rfl
      haveI : Finite ℤ_[p] :=
        Finite.of_injective (Ideal.Quotient.mk (⊥ : Ideal ℤ_[p]))
          ((RingHom.injective_iff_ker_eq_bot _).mpr Ideal.mk_ker)
      haveI : Infinite ℤ_[p] := Infinite.of_injective _ (Nat.cast_injective (R := ℤ_[p]))
      exact not_finite ℤ_[p]

    obtain ⟨j, hj⟩ := PadicInt.ideal_eq_span_pow_p hI_ne
    have hj' : I = IsLocalRing.maximalIdeal ℤ_[p] ^ j := by
      rw [hj, PadicInt.maximalIdeal_eq_span_p, Ideal.span_singleton_pow]
    subst hj'
    rcases Nat.eq_zero_or_pos j with hj0 | hjpos
    ·
      subst hj0
      haveI hq : Subsingleton ((W.tateModuleRep p hcard).V ⧸
          (IsLocalRing.maximalIdeal ℤ_[p] ^ 0 •
            (⊤ : Submodule ℤ_[p] (W.tateModuleRep p hcard).V))) := by
        refine Submodule.Quotient.subsingleton_iff.mpr ?_
        rw [pow_zero, Ideal.one_eq_top, Submodule.top_smul]
      haveI hpts : Subsingleton (WithConv
          ((GaloisRep.ratLocalizedAt p) →ₐ[GaloisRep.ratLocalizedAt p]
            AlgebraicClosure ℚ)) :=
        ⟨fun a b => WithConv.ofConv_injective (Subsingleton.elim _ _)⟩
      exact ⟨GaloisRep.ratLocalizedAt p, inferInstance, inferInstance, inferInstance,
        inferInstance, inferInstance,
        ⟨fun _ => 0, fun _ => 1, fun _ => Subsingleton.elim _ _, fun _ => Subsingleton.elim _ _⟩,
        fun f g => Subsingleton.elim _ _, fun σ f g _ => Subsingleton.elim _ _⟩
    ·
      obtain ⟨H, iCR, iHopf, hfin, hflat, hcocomm, e', headd, hegal⟩ := hprol j hjpos
      refine ⟨H, iCR, iHopf, hfin, hflat, hcocomm,
        e'.trans (levelQuotEquiv hcard j), fun f g => ?_, fun σ f g hfg => ?_⟩
      · rw [Equiv.trans_apply, Equiv.trans_apply, Equiv.trans_apply, headd f g]
        exact levelQuotEquiv_add hcard j (e' f) (e' g)
      · rw [Equiv.trans_apply, Equiv.trans_apply, hegal σ f g hfg]
        exact levelQuotEquiv_levelAction W p hcard j σ (e' f)
