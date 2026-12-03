import Mathlib.CategoryTheory.Category.Quiv
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib
import Definitions.Def_GroupCohomology_CupProduct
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
namespace P2MW.S_Rep_coind_pairing_adjoint

set_option autoImplicit false
set_option maxHeartbeats 1600000

universe u

open CategoryTheory

theorem solution {k G : Type u} [CommRing k] [Group G]
    (S : Subgroup G) [S.FiniteIndex] {M D N : Rep.{u} k G}
    (φ : M →ₗ[k] D →ₗ[k] N) (hφ : Rep.IsEquivariantBilinear M D N φ)
    (ιM : M ⟶ Rep.coind S.subtype (Rep.res S.subtype M))
    (hιM : ∀ (m : M) (g : G), ((ιM.hom m : Rep.coind S.subtype (Rep.res S.subtype M)) : G → M) g = M.ρ g m)
    (τM : Rep.coind S.subtype (Rep.res S.subtype M) ⟶ M)
    (hτM : ∀ f : Rep.coind S.subtype (Rep.res S.subtype M),
      τM.hom f = ∑ᶠ q : G ⧸ S, M.ρ q.out ((f : G → M) (q.out)⁻¹))
    (ιD : D ⟶ Rep.coind S.subtype (Rep.res S.subtype D))
    (hιD : ∀ (d : D) (g : G), ((ιD.hom d : Rep.coind S.subtype (Rep.res S.subtype D)) : G → D) g = D.ρ g d)
    (τD : Rep.coind S.subtype (Rep.res S.subtype D) ⟶ D)
    (hτD : ∀ f : Rep.coind S.subtype (Rep.res S.subtype D),
      τD.hom f = ∑ᶠ q : G ⧸ S, D.ρ q.out ((f : G → D) (q.out)⁻¹))
    (τN : Rep.coind S.subtype (Rep.res S.subtype N) ⟶ N)
    (hτN : ∀ f : Rep.coind S.subtype (Rep.res S.subtype N),
      τN.hom f = ∑ᶠ q : G ⧸ S, N.ρ q.out ((f : G → N) (q.out)⁻¹))
    (Ψ : Rep.coind S.subtype (Rep.res S.subtype M) →ₗ[k] Rep.coind S.subtype (Rep.res S.subtype D) →ₗ[k] N)
    (hΨ : ∀ (f : Rep.coind S.subtype (Rep.res S.subtype M)) (g : Rep.coind S.subtype (Rep.res S.subtype D))
      (w : Rep.coind S.subtype (Rep.res S.subtype N)),
      (∀ h : G, (w : G → N) h = φ ((f : G → M) h) ((g : G → D) h)) → Ψ f g = τN.hom w) :
    (∀ (m : M) (y : Rep.coind S.subtype (Rep.res S.subtype D)), Ψ (ιM.hom m) y = φ m (τD.hom y)) ∧
    (∀ (x : Rep.coind S.subtype (Rep.res S.subtype M)) (d : D), Ψ x (ιD.hom d) = φ (τM.hom x) d) := by
  classical
  haveI : Finite (G ⧸ S) := Subgroup.finite_quotient_of_finiteIndex
  haveI : Fintype (G ⧸ S) := Fintype.ofFinite _

  have memW : ∀ (f : Rep.coind S.subtype (Rep.res S.subtype M)) (g : Rep.coind S.subtype (Rep.res S.subtype D)),
      (fun h : G => φ ((f : G → M) h) ((g : G → D) h)) ∈ Representation.coindV S.subtype (Rep.res S.subtype N).ρ := by
    intro f g s h
    show φ ((f : G → M) ((s : G) * h)) ((g : G → D) ((s : G) * h)) = N.ρ (s : G) (φ ((f : G → M) h) ((g : G → D) h))
    have hf : (f : G → M) ((s : G) * h) = M.ρ (s : G) ((f : G → M) h) := f.2 s h
    have hg : (g : G → D) ((s : G) * h) = D.ρ (s : G) ((g : G → D) h) := g.2 s h
    rw [hf, hg]
    exact hφ (s : G) _ _
  refine ⟨fun m y => ?_, fun x d => ?_⟩
  · rw [hΨ (ιM.hom m) y ⟨_, memW _ _⟩ (fun h => rfl), hτN, hτD, finsum_eq_sum_of_fintype, finsum_eq_sum_of_fintype,
      map_sum]
    refine Finset.sum_congr rfl fun q _ => ?_
    show N.ρ q.out (φ (((ιM.hom m : Rep.coind S.subtype (Rep.res S.subtype M)) : G → M) (q.out)⁻¹) ((y : G → D) (q.out)⁻¹))
      = φ m (D.ρ q.out ((y : G → D) (q.out)⁻¹))
    rw [hιM, ← hφ q.out, ← Module.End.mul_apply, ← map_mul, mul_inv_cancel, map_one, Module.End.one_apply]
  · rw [hΨ x (ιD.hom d) ⟨_, memW _ _⟩ (fun h => rfl), hτN, hτM, finsum_eq_sum_of_fintype, finsum_eq_sum_of_fintype,
      map_sum, LinearMap.sum_apply]
    refine Finset.sum_congr rfl fun q _ => ?_
    show N.ρ q.out (φ ((x : G → M) (q.out)⁻¹) (((ιD.hom d : Rep.coind S.subtype (Rep.res S.subtype D)) : G → D) (q.out)⁻¹))
      = φ (M.ρ q.out ((x : G → M) (q.out)⁻¹)) d
    rw [hιD, ← hφ q.out, ← Module.End.mul_apply (D.ρ _) (D.ρ _), ← map_mul, mul_inv_cancel, map_one,
      Module.End.one_apply]
