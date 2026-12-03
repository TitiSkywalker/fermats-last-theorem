import Definitions.Def_EllipticCurve_FrobeniusEndo
import Mathlib.FieldTheory.Finite.Basic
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
import Lean.Elab.Declaration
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
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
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
namespace P2MW.S_FrobeniusEndo_kerDeg_frobEnd_one_one

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point FrobeniusEndo

namespace M4Wiles
namespace T2

variable {R : Type*} [CommRing R] {F : Type*} [Field F] [Fintype F] {k : Type*} [Field k] [DecidableEq k]
  [Algebra R F] [Algebra R k] [Algebra F k] [IsScalarTower R F k]

omit [CommRing R] [Algebra R F] [Algebra R k] [IsScalarTower R F k] in
open Polynomial in

theorem pow_card_eq_self_iff (x : k) : x ^ Fintype.card F = x ↔ x ∈ Set.range (algebraMap F k) := by
  classical
  constructor
  · intro hx
    set q := Fintype.card F with hq
    have hq1 : 1 < q := Fintype.one_lt_card
    set f : k[X] := X ^ q - X with hf
    have hf0 : f ≠ 0 := FiniteField.X_pow_card_sub_X_ne_zero k hq1

    set T : Finset k := Finset.univ.image (algebraMap F k) with hT
    have hTcard : T.card = q := by
      rw [hT, Finset.card_image_of_injective _ (algebraMap F k).injective, Finset.card_univ]
    have hTroots : T ⊆ f.roots.toFinset := by
      intro y hy
      obtain ⟨a, -, rfl⟩ := Finset.mem_image.mp hy
      rw [Multiset.mem_toFinset, mem_roots hf0, IsRoot, hf, eval_sub, eval_pow, eval_X, ← map_pow,
        FiniteField.pow_card, sub_self]
    have hle : f.roots.toFinset.card ≤ q :=
      (Multiset.toFinset_card_le _).trans ((card_roots' f).trans_eq
        (FiniteField.X_pow_card_sub_X_natDegree_eq k hq1))
    have heq : T = f.roots.toFinset :=
      Finset.eq_of_subset_of_card_le hTroots (hle.trans_eq hTcard.symm)
    have hxroot : x ∈ f.roots.toFinset := by
      rw [Multiset.mem_toFinset, mem_roots hf0, IsRoot, hf, eval_sub, eval_pow, eval_X, hx, sub_self]
    rw [← heq, hT, Finset.mem_image] at hxroot
    obtain ⟨a, -, ha⟩ := hxroot
    exact ⟨a, ha⟩
  · rintro ⟨a, rfl⟩
    rw [← map_pow, FiniteField.pow_card]

variable [DecidableEq F] (W : WeierstrassCurve R) (σ : k ≃ₐ[F] k)

omit [Fintype F] in

lemma smul_baseChange (P : (W⁄F).Point) : σ • (Point.baseChange F k P) = Point.baseChange F k P := by
  rw [algEquiv_smul_def]
  exact map_baseChange (W' := W) σ.toAlgHom P

variable {W σ}

lemma exists_baseChange_eq_of_smul_eq (hσ : ∀ x : k, σ x = x ^ Fintype.card F)
    {P : (W⁄k).Point} (hP : σ • P = P) : ∃ Q : (W⁄F).Point, Point.baseChange F k Q = P := by
  rcases P with _ | ⟨x, y, h⟩
  · exact ⟨0, rfl⟩
  · have hxy : σ x = x ∧ σ y = y := by
      rw [algEquiv_smul_def, map_some] at hP
      simp only [some.injEq] at hP
      exact hP
    obtain ⟨a, ha⟩ := (pow_card_eq_self_iff x).mp (by rw [← hσ, hxy.1])
    obtain ⟨b, hb⟩ := (pow_card_eq_self_iff y).mp (by rw [← hσ, hxy.2])
    subst ha hb
    have h' : (W⁄F).Nonsingular a b :=
      (W.toAffine.baseChange_nonsingular (Algebra.ofId F k).injective (x := a) (y := b)).mp h
    exact ⟨Point.some a b h', by rw [Point.baseChange, map_some]; rfl⟩

variable (W σ)

omit [DecidableEq F] in

theorem kerDeg_one_one (hσ : ∀ x : k, σ x = x ^ Fintype.card F) :
    kerDeg (frobEnd W σ) 1 1 = Nat.card (W⁄F).Point := by
  classical
  rw [kerDeg_def]
  have hmem : ∀ P : (W⁄k).Point, P ∈ (linePencil (frobEnd W σ) 1 1).ker ↔ σ • P = P := by
    intro P
    rw [mem_ker_linePencil_iff, one_smul, one_smul, frobEnd_apply, eq_comm]
  refine Nat.card_congr (Equiv.ofBijective
    (fun Q : (W⁄F).Point => (⟨Point.baseChange F k Q, (hmem _).mpr (smul_baseChange W σ Q)⟩ :
      (linePencil (frobEnd W σ) 1 1).ker)) ⟨?_, ?_⟩).symm
  · intro Q₁ Q₂ hQ
    exact map_injective (W' := W) (Algebra.ofId F k) (congrArg Subtype.val hQ)
  · rintro ⟨P, hP⟩
    obtain ⟨Q, rfl⟩ := exists_baseChange_eq_of_smul_eq hσ ((hmem P).mp hP)
    exact ⟨Q, rfl⟩

end M4Wiles.T2

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point FrobeniusEndo

theorem solution {R : Type*} [CommRing R] {F : Type*} [Field F] [Fintype F] {k : Type*} [Field k] [DecidableEq k] [Algebra R F] [Algebra R k] [Algebra F k] [IsScalarTower R F k] (W : WeierstrassCurve R) (σ : k ≃ₐ[F] k) (hσ : ∀ x : k, σ x = x ^ Fintype.card F) : kerDeg (frobEnd W σ) 1 1 = Nat.card (W⁄F).Point :=
  M4Wiles.T2.kerDeg_one_one W σ hσ
