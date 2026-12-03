import Definitions.Def_EllipticCurve_FrobeniusEndo
import Mathlib.Algebra.Algebra.Rat
import Mathlib.Algebra.Lie.Basic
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
namespace P2MW.S_FrobeniusEndo_galoisTrace_det_eq_of_isScalarTower

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point FrobeniusEndo

theorem solution {R : Type*} [CommRing R] {F : Type*} [Field F]
    {k : Type*} [Field k] [DecidableEq k] {K : Type*} [Field K] [DecidableEq K]
    [Algebra R F] [Algebra R k] [Algebra R K] [Algebra F k] [Algebra F K] [Algebra k K]
    [IsScalarTower R F k] [IsScalarTower R F K] [IsScalarTower F k K]
    (W : WeierstrassCurve R) (σ : k ≃ₐ[F] k) (τ : K ≃ₐ[F] K)
    (hστ : ∀ x : k, τ (algebraMap k K x) = algebraMap k K (σ x))
    (p : ℕ) [Fact p.Prime]
    (hk : Nat.card (Submodule.torsionBy ℤ (W⁄k).Point p) = p ^ 2)
    (hK : Nat.card (Submodule.torsionBy ℤ (W⁄K).Point p) = p ^ 2) :
    galoisTrace F W p σ = galoisTrace F W p τ ∧
      LinearMap.det (galoisRepModuleEnd F W p σ) = LinearMap.det (galoisRepModuleEnd F W p τ) := by

  set f : k →ₐ[F] K := IsScalarTower.toAlgHom F k K with hf
  set ι : (W⁄k).Point →+ (W⁄K).Point := Point.map f with hι
  have hιinj : Function.Injective ι := Point.map_injective f

  have hcomp : f.comp σ.toAlgHom = τ.toAlgHom.comp f := by
    apply AlgHom.ext
    intro x
    show algebraMap k K (σ x) = τ (algebraMap k K x)
    exact (hστ x).symm
  have hιeq : ∀ P : (W⁄k).Point, ι (σ • P) = τ • ι P := by
    intro P
    rw [algEquiv_smul_def, algEquiv_smul_def, hι, Point.map_map, Point.map_map, hcomp]

  set Tk := Submodule.torsionBy ℤ (W⁄k).Point p with hTk
  set TK := Submodule.torsionBy ℤ (W⁄K).Point p with hTK
  have hmem : ∀ x : Tk, ι (x : (W⁄k).Point) ∈ TK := by
    intro x
    have hx : (p : ℤ) • (x : (W⁄k).Point) = 0 := (Submodule.mem_torsionBy_iff _ _).mp x.2
    rw [hTK, Submodule.mem_torsionBy_iff]
    show (p : ℤ) • ι (x : (W⁄k).Point) = 0
    rw [← map_zsmul ι, hx, _root_.map_zero]
  let gₐ : Tk →+ TK :=
    { toFun := fun x => ⟨ι x, hmem x⟩
      map_zero' := Subtype.ext (_root_.map_zero ι)
      map_add' := fun x y => Subtype.ext (_root_.map_add ι _ _) }
  let g : Tk →ₗ[ZMod p] TK := gₐ.toZModLinearMap p
  have hg_apply : ∀ x : Tk, ((g x : TK) : (W⁄K).Point) = ι x := fun x => rfl
  have hginj : Function.Injective g := by
    intro x y hxy
    apply Subtype.ext
    apply hιinj
    have := congrArg (fun z : TK => (z : (W⁄K).Point)) hxy
    simpa [hg_apply] using this
  haveI : Finite TK := Nat.finite_of_card_ne_zero (by rw [hK]; exact pow_ne_zero 2 (Fact.out : p.Prime).ne_zero)
  have hgbij : Function.Bijective g := hginj.bijective_of_nat_card_le (by rw [hk, hK])
  let e : Tk ≃ₗ[ZMod p] TK := LinearEquiv.ofBijective g hgbij
  have he_apply : ∀ x : Tk, ((e x : TK) : (W⁄K).Point) = ι x := fun x => rfl

  have hconj : galoisRepModuleEnd F W p τ
      = (e : Tk →ₗ[ZMod p] TK) ∘ₗ galoisRepModuleEnd F W p σ ∘ₗ (e.symm : TK →ₗ[ZMod p] Tk) := by
    apply LinearMap.ext
    intro y
    obtain ⟨x, rfl⟩ := e.surjective y
    simp only [LinearMap.coe_comp, LinearEquiv.coe_coe, Function.comp_apply, LinearEquiv.symm_apply_apply,
      galoisRepModuleEnd_apply]
    apply Subtype.ext
    show τ • ((e x : TK) : (W⁄K).Point) = ((e (σ • x) : TK) : (W⁄K).Point)
    rw [he_apply, he_apply]
    exact (hιeq x).symm
  refine ⟨?_, ?_⟩
  · rw [galoisTrace_def, galoisTrace_def, hconj]
    exact (LinearMap.trace_conj' (galoisRepModuleEnd F W p σ) e).symm
  · rw [hconj]
    exact (LinearMap.det_conj (galoisRepModuleEnd F W p σ) e).symm
