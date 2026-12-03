import Definitions.Def_CerednikDrinfeld_QMFineModuli
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Morphisms.SchemeTheoreticallyDominant
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.ModelTheory.Graph
import Mathlib.RingTheory.SimpleRing.Principal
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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_WithFullLevel_forall_factorsThrough_lev_imp_eq_one_iff_of_ringHom

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry NeronModelInfra GoodReductionJacobian QuaternionAlgebra CerednikDrinfeld CerednikDrinfeld.QM
open scoped Quaternion

universe u

theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N m : ℕ} {S : Type u} [CommRing S]
    (u : FakeEllipticCurve.WithFullLevel Λ N m S)
    (k : Type u) [Field k] [IsAlgClosed k] (sk : S →+* k)
    (K : Type u) [Field K] [IsAlgClosed K] (ι : k →+* K)
    (L₀ : Submodule ℤ ℍ[ℚ, a, b]) (n : ℕ) :
    (∀ x : ↥Λ, (x : ℍ[ℚ, a, b]) ∈ L₀ →
        FactorsThrough u.1.lev
          (pushPt (u.1.act x) (u.1.act_over x)
            (nsmulPt u.1.L (geomPoint k sk) n (FakeEllipticCurve.sectionAt u.2.P k sk))) →
        pushPt (u.1.act x) (u.1.act_over x)
            (nsmulPt u.1.L (geomPoint k sk) n (FakeEllipticCurve.sectionAt u.2.P k sk)) = u.1.L.one (geomPoint k sk)) ↔
    (∀ x : ↥Λ, (x : ℍ[ℚ, a, b]) ∈ L₀ →
        FactorsThrough u.1.lev
          (pushPt (u.1.act x) (u.1.act_over x)
            (nsmulPt u.1.L (geomPoint K (ι.comp sk)) n (FakeEllipticCurve.sectionAt u.2.P K (ι.comp sk)))) →
        pushPt (u.1.act x) (u.1.act_over x)
            (nsmulPt u.1.L (geomPoint K (ι.comp sk)) n (FakeEllipticCurve.sectionAt u.2.P K (ι.comp sk))) = u.1.L.one (geomPoint K (ι.comp sk))) := by
  have hσ : Spec.map (CommRingCat.ofHom ι) ≫ geomPoint k sk = geomPoint K (ι.comp sk) := by
    simp only [geomPoint, ← Spec.map_comp, ← CommRingCat.ofHom_comp]

  let H : SchemeHomOver (geomPoint k sk) u.1.f → SchemeHomOver (geomPoint K (ι.comp sk)) u.1.f :=
    fun Q => schemeHomOverComp (Spec.map (CommRingCat.ofHom ι)) hσ Q
  have H_coe : ∀ Q, (H Q).1 = Spec.map (CommRingCat.ofHom ι) ≫ Q.1 := fun _ => rfl

  haveI : Surjective (Spec.map (CommRingCat.ofHom ι)) :=
    ⟨fun p => ⟨(inferInstance : Inhabited ↥(Spec (CommRingCat.of K))).default, Subsingleton.elim _ _⟩⟩
  haveI : IsSeparated u.1.f := u.1.bundle.proper.toIsSeparated
  have H_inj : Function.Injective H := by
    intro Q Q' hQ
    apply Subtype.ext
    exact ext_of_isDominant_of_isSeparated u.1.f (by rw [Q.2, Q'.2]) (Spec.map (CommRingCat.ofHom ι))
      (congrArg Subtype.val hQ)
  have H_mul : ∀ P Q, H (u.1.L.mul _ P Q) = u.1.L.mul _ (H P) (H Q) := fun P Q =>
    u.1.L.mul_natural _ _ _ hσ P Q
  have H_one : H (u.1.L.one _) = u.1.L.one _ := u.1.L.one_natural _ _ _ hσ
  have H_nsmul : ∀ (j : ℕ) Q, H (nsmulPt u.1.L _ j Q) = nsmulPt u.1.L _ j (H Q) := by
    intro j Q
    induction j with
    | zero => exact H_one
    | succ j ih =>
      show H (u.1.L.mul _ (nsmulPt u.1.L _ j Q) Q) = u.1.L.mul _ (nsmulPt u.1.L _ j (H Q)) (H Q)
      rw [H_mul, ih]
  have H_act : ∀ (x : ↥Λ) Q, H (pushPt (u.1.act x) (u.1.act_over x) Q) = pushPt (u.1.act x) (u.1.act_over x) (H Q) := by
    intro x Q
    apply Subtype.ext
    simp only [H_coe, pushPt, mapPt_coe, Category.assoc]
  have H_sec : H (FakeEllipticCurve.sectionAt u.2.P k sk) = FakeEllipticCurve.sectionAt u.2.P K (ι.comp sk) := by
    apply Subtype.ext
    simp only [H_coe, FakeEllipticCurve.sectionAt, schemeHomOverComp_coe, ← Category.assoc, hσ]

  have H_lev : ∀ Q, FactorsThrough u.1.lev (H Q) → FactorsThrough u.1.lev Q := by
    intro Q ⟨P₀, hP₀⟩
    haveI := u.1.lev_closed
    let l : Spec (CommRingCat.of K) ⟶ Limits.pullback Q.1 u.1.lev :=
      Limits.pullback.lift (Spec.map (CommRingCat.ofHom ι)) P₀ (by rw [hP₀, H_coe])
    haveI : Surjective (Limits.pullback.fst Q.1 u.1.lev) :=
      ⟨fun p => ⟨l.base (inferInstance : Inhabited ↥(Spec (CommRingCat.of K))).default, Subsingleton.elim _ _⟩⟩
    haveI : IsIso (Limits.pullback.fst Q.1 u.1.lev) := isIso_of_isClosedImmersion_of_surjective _
    refine ⟨inv (Limits.pullback.fst Q.1 u.1.lev) ≫ Limits.pullback.snd Q.1 u.1.lev, ?_⟩
    rw [Category.assoc, ← Limits.pullback.condition, IsIso.inv_hom_id_assoc]
  have key : ∀ x : ↥Λ,
      H (pushPt (u.1.act x) (u.1.act_over x)
        (nsmulPt u.1.L (geomPoint k sk) n (FakeEllipticCurve.sectionAt u.2.P k sk))) =
      pushPt (u.1.act x) (u.1.act_over x)
        (nsmulPt u.1.L (geomPoint K (ι.comp sk)) n (FakeEllipticCurve.sectionAt u.2.P K (ι.comp sk))) := by
    intro x; rw [H_act, H_nsmul, H_sec]
  constructor
  · intro Hc x hx hfac
    have hfac' := H_lev _ ((key x).symm ▸ hfac)
    have h1 := Hc x hx hfac'
    rw [← key x, h1, H_one]
  · intro Hc x hx hfac
    obtain ⟨P₀, hP₀⟩ := hfac
    have hfac' : FactorsThrough u.1.lev (pushPt (u.1.act x) (u.1.act_over x)
        (nsmulPt u.1.L (geomPoint K (ι.comp sk)) n (FakeEllipticCurve.sectionAt u.2.P K (ι.comp sk)))) :=
      ⟨Spec.map (CommRingCat.ofHom ι) ≫ P₀, by rw [Category.assoc, hP₀, ← H_coe, key x]⟩
    have h1 := Hc x hx hfac'
    apply H_inj
    rw [key x, h1, H_one]
