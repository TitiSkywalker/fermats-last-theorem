import Definitions.Def_CerednikDrinfeld_QMModuli
import Definitions.Def_CerednikDrinfeld_ShimuraCurve
import Definitions.Def_JacJ1Iface
import Definitions.Def_AlgebraicGeometry_SchemeFrobenius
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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_relFrobenius_of_isPullback_frobenius

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra CerednikDrinfeld CerednikDrinfeld.QM CerednikDrinfeld.QM.FakeEllipticCurve
open scoped Quaternion

theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ}
    (k : Type u) [Field k] (ℓ : ℕ) [hℓ : Fact ℓ.Prime] [CharP k ℓ]
    (E Eℓ : FakeEllipticCurve Λ N k)
    (pr : Eℓ.A ⟶ E.A)
    (pr_isPullback : CategoryTheory.IsPullback pr Eℓ.f E.f (Spec.map (CommRingCat.ofHom (frobenius k ℓ))))
    (pr_mul : ∀ {T : Scheme.{u}} (t' : T ⟶ Spec (CommRingCat.of k)) (P Q : SchemeHomOver t' Eℓ.f),
      (Eℓ.L.mul t' P Q).1 ≫ pr =
        (E.L.mul (t' ≫ Spec.map (CommRingCat.ofHom (frobenius k ℓ)))
          ⟨P.1 ≫ pr, by rw [Category.assoc, pr_isPullback.w, ← Category.assoc, P.2]⟩
          ⟨Q.1 ≫ pr, by rw [Category.assoc, pr_isPullback.w, ← Category.assoc, Q.2]⟩).1)
    (pr_act : ∀ x : ↥Λ, Eℓ.act x ≫ pr = pr ≫ E.act x)
    (pr_lev : ∀ {T : Scheme.{u}} (t' : T ⟶ Spec (CommRingCat.of k)) (P : SchemeHomOver t' Eℓ.f),
      FactorsThrough Eℓ.lev P → ∃ P₀ : T ⟶ E.C, P₀ ≫ E.lev = P.1 ≫ pr)
    (pr_lev' : ∀ {T : Scheme.{u}} (t' : T ⟶ Spec (CommRingCat.of k)) (P : SchemeHomOver t' Eℓ.f),
      (∃ P₀ : T ⟶ E.C, P₀ ≫ E.lev = P.1 ≫ pr) → FactorsThrough Eℓ.lev P)
    (hA : (ℓ : Γ(E.A, ⊤)) = 0) :
    ∃ (F : E.A ⟶ Eℓ.A) (F_over : F ≫ Eℓ.f = E.f),
      F ≫ pr = E.A.frobenius ℓ 1 hℓ.out hA ∧
      (∀ (B : Type u) [CommRing B] [CharP B ℓ] (x : Spec (CommRingCat.of B) ⟶ E.A),
        x ≫ F ≫ pr = Spec.map (CommRingCat.ofHom (frobenius B ℓ)) ≫ x) ∧
      (∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of k)) (P Q : SchemeHomOver t E.f),
        mapPt F F_over (E.L.mul t P Q) = Eℓ.L.mul t (mapPt F F_over P) (mapPt F F_over Q)) ∧
      (∀ x : ↥Λ, E.act x ≫ F = F ≫ Eℓ.act x) ∧
      (∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of k)) (P : SchemeHomOver t E.f),
        FactorsThrough E.lev P → FactorsThrough Eℓ.lev (mapPt F F_over P)) := by

  have hk0 : (ℓ : k) = 0 := CharP.cast_eq_zero k ℓ
  have hS : (ℓ : Γ(Spec (CommRingCat.of k), ⊤)) = 0 := Scheme.natCast_eq_zero_ΓSpec hk0
  have hpow : ∀ (B : Type u) [CommRing B] [CharP B ℓ],
      powCharRingHom B ℓ 1 hℓ.out (CharP.cast_eq_zero B ℓ) = frobenius B ℓ := by
    intro B _ _; ext x; simp [frobenius, powCharRingHom_apply]
  have hSpecFrob : ∀ (B : Type u) [CommRing B] [CharP B ℓ] (hB : (ℓ : Γ(Spec (CommRingCat.of B), ⊤)) = 0),
      (Spec (CommRingCat.of B)).frobenius ℓ 1 hℓ.out hB = Spec.map (CommRingCat.ofHom (frobenius B ℓ)) := by
    intro B _ _ hB
    rw [← hpow B]
    exact Scheme.frobenius_Spec ℓ 1 hℓ.out (CharP.cast_eq_zero B ℓ)

  have w : E.A.frobenius ℓ 1 hℓ.out hA ≫ E.f = E.f ≫ Spec.map (CommRingCat.ofHom (frobenius k ℓ)) := by
    rw [← hSpecFrob k hS]
    exact Scheme.frobenius_comp E.f ℓ 1 hℓ.out hA hS

  refine ⟨pr_isPullback.lift (E.A.frobenius ℓ 1 hℓ.out hA) E.f w, pr_isPullback.lift_snd _ _ _,
    pr_isPullback.lift_fst _ _ _, ?_, ?_, ?_, ?_⟩
  ·
    intro B _ _ x
    have hB : (ℓ : Γ(Spec (CommRingCat.of B), ⊤)) = 0 := Scheme.natCast_eq_zero_ΓSpec (CharP.cast_eq_zero B ℓ)
    rw [pr_isPullback.lift_fst, ← hSpecFrob B hB]
    exact (Scheme.frobenius_comp x ℓ 1 hℓ.out hB hA).symm
  ·
    intro T t P Q
    have hT : (ℓ : Γ(T, ⊤)) = 0 := by rw [← map_natCast t.appTop.hom ℓ, hS, map_zero]
    have hψ : T.frobenius ℓ 1 hℓ.out hT ≫ t = t ≫ Spec.map (CommRingCat.ofHom (frobenius k ℓ)) := by
      rw [← hSpecFrob k hS]; exact Scheme.frobenius_comp t ℓ 1 hℓ.out hT hS
    apply Subtype.ext
    apply pr_isPullback.hom_ext
    ·
      have key : ∀ R₀ : SchemeHomOver t E.f,
          (mapPt (pr_isPullback.lift (E.A.frobenius ℓ 1 hℓ.out hA) E.f w) (pr_isPullback.lift_snd _ _ _) R₀).1 ≫ pr =
            T.frobenius ℓ 1 hℓ.out hT ≫ R₀.1 := by
        intro R₀
        show (R₀.1 ≫ _) ≫ pr = _
        rw [Category.assoc, pr_isPullback.lift_fst]
        exact (Scheme.frobenius_comp R₀.1 ℓ 1 hℓ.out hT hA).symm
      rw [key, pr_mul]
      have hP : (⟨(mapPt (pr_isPullback.lift (E.A.frobenius ℓ 1 hℓ.out hA) E.f w) (pr_isPullback.lift_snd _ _ _) P).1 ≫ pr,
          by rw [Category.assoc, pr_isPullback.w, ← Category.assoc, (mapPt _ _ P).2]⟩ :
            SchemeHomOver (t ≫ Spec.map (CommRingCat.ofHom (frobenius k ℓ))) E.f) =
          GoodReductionJacobian.schemeHomOverComp (T.frobenius ℓ 1 hℓ.out hT) hψ P := Subtype.ext (key P)
      have hQ : (⟨(mapPt (pr_isPullback.lift (E.A.frobenius ℓ 1 hℓ.out hA) E.f w) (pr_isPullback.lift_snd _ _ _) Q).1 ≫ pr,
          by rw [Category.assoc, pr_isPullback.w, ← Category.assoc, (mapPt _ _ Q).2]⟩ :
            SchemeHomOver (t ≫ Spec.map (CommRingCat.ofHom (frobenius k ℓ))) E.f) =
          GoodReductionJacobian.schemeHomOverComp (T.frobenius ℓ 1 hℓ.out hT) hψ Q := Subtype.ext (key Q)
      rw [hP, hQ, ← E.L.mul_natural t _ (T.frobenius ℓ 1 hℓ.out hT) hψ P Q]
      rfl
    ·
      rw [(mapPt _ _ (E.L.mul t P Q)).2, (Eℓ.L.mul t _ _).2]
  ·
    intro x
    apply pr_isPullback.hom_ext
    · rw [Category.assoc, pr_isPullback.lift_fst, Category.assoc, pr_act, ← Category.assoc, pr_isPullback.lift_fst]
      exact (Scheme.frobenius_comp (E.act x) ℓ 1 hℓ.out hA hA).symm
    · rw [Category.assoc, pr_isPullback.lift_snd, Category.assoc, Eℓ.act_over, pr_isPullback.lift_snd, E.act_over]
  ·
    intro T t P hP
    obtain ⟨P₀, hP₀⟩ := hP
    have hT : (ℓ : Γ(T, ⊤)) = 0 := by rw [← map_natCast t.appTop.hom ℓ, hS, map_zero]
    have hC : (ℓ : Γ(E.C, ⊤)) = 0 := by rw [← map_natCast (E.lev ≫ E.f).appTop.hom ℓ, hS, map_zero]
    refine pr_lev' t _ ⟨T.frobenius ℓ 1 hℓ.out hT ≫ P₀, ?_⟩
    show _ = (P.1 ≫ _) ≫ pr
    simp only [Category.assoc, pr_isPullback.lift_fst]
    rw [← Scheme.frobenius_comp P.1 ℓ 1 hℓ.out hT hA, ← hP₀]
