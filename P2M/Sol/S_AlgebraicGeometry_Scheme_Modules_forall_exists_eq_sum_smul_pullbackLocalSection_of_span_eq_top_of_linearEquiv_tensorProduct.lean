import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.Tactic.ENatToNat
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib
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
import Definitions.Def_AlgebraicGeometry_ModulesPullbackLocalSection
namespace P2MW.S_AlgebraicGeometry_Scheme_Modules_forall_exists_eq_sum_smul_pullbackLocalSection_of_span_eq_top_of_linearEquiv_tensorProduct

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry
open scoped TensorProduct

attribute [local instance] MvPolynomial.gradedAlgebra

theorem solution
    {S : Type u} [CommRing S] {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of S)) (M : X.Modules)
    {n : ℕ} (σ : Fin n → Γ(M, ⊤))
    (hσ : letI : Module S Γ(M, ⊤) := Module.compHom _ ((Scheme.ΓSpecIso (CommRingCat.of S)).inv ≫ f.appTop).hom
      Submodule.span S (Set.range σ) = ⊤)
    (S' : Type u) [CommRing S'] (φ : S →+* S')
    (X' : Scheme.{u}) (f' : X' ⟶ Spec (CommRingCat.of S')) (g : X' ⟶ X)
    (hg : IsPullback g f' f (Spec.map (CommRingCat.ofHom φ)))
    (hbc : letI : Module S Γ(M, ⊤) := Module.compHom _ ((Scheme.ΓSpecIso (CommRingCat.of S)).inv ≫ f.appTop).hom
      letI : Module S' Γ((Scheme.Modules.pullback g).obj M, g ⁻¹ᵁ ⊤) :=
        Module.compHom _ ((Scheme.ΓSpecIso (CommRingCat.of S')).inv ≫ f'.appLE ⊤ (g ⁻¹ᵁ ⊤) le_top).hom
      letI : Algebra S S' := φ.toAlgebra
      ∃ e : S' ⊗[S] Γ(M, ⊤) ≃ₗ[S'] Γ((Scheme.Modules.pullback g).obj M, g ⁻¹ᵁ ⊤),
        ∀ (s' : S') (τ : Γ(M, ⊤)), e (s' ⊗ₜ[S] τ) = s' • Scheme.Modules.pullbackLocalSection g τ)
    (t : Γ((Scheme.Modules.pullback g).obj M, g ⁻¹ᵁ ⊤)) :
    letI : Module S' Γ((Scheme.Modules.pullback g).obj M, g ⁻¹ᵁ ⊤) :=
      Module.compHom _ ((Scheme.ΓSpecIso (CommRingCat.of S')).inv ≫ f'.appLE ⊤ (g ⁻¹ᵁ ⊤) le_top).hom
    ∃ c : Fin n → S', t = ∑ i, c i • Scheme.Modules.pullbackLocalSection g (σ i) := by
  classical
  letI mS : Module S Γ(M, ⊤) := Module.compHom _ ((Scheme.ΓSpecIso (CommRingCat.of S)).inv ≫ f.appTop).hom
  letI mS' : Module S' Γ((Scheme.Modules.pullback g).obj M, g ⁻¹ᵁ ⊤) :=
    Module.compHom _ ((Scheme.ΓSpecIso (CommRingCat.of S')).inv ≫ f'.appLE ⊤ (g ⁻¹ᵁ ⊤) le_top).hom
  letI : Algebra S S' := φ.toAlgebra
  show ∃ c : Fin n → S', t = ∑ i, c i • Scheme.Modules.pullbackLocalSection g (σ i)
  obtain ⟨e, he⟩ := hbc
  let N : Submodule S' Γ((Scheme.Modules.pullback g).obj M, g ⁻¹ᵁ ⊤) :=
    Submodule.span S' (Set.range fun i => Scheme.Modules.pullbackLocalSection g (σ i))

  have hscal : ∀ a : S, (g.app ⊤).hom (((Scheme.ΓSpecIso (CommRingCat.of S)).inv ≫ f.appTop).hom a) =
      ((Scheme.ΓSpecIso (CommRingCat.of S')).inv ≫ f'.appLE ⊤ (g ⁻¹ᵁ ⊤) le_top).hom (φ a) := by
    intro a
    change ((Scheme.ΓSpecIso (CommRingCat.of S)).inv ≫ f.appTop ≫ g.appTop).hom a =
      ((Scheme.ΓSpecIso (CommRingCat.of S')).inv ≫ f'.appLE ⊤ ⊤ le_top).hom (φ a)
    have happ : f'.appLE ⊤ ⊤ le_top = f'.appTop := f'.appLE_eq_app
    rw [happ, ← Scheme.Hom.comp_appTop, hg.w, Scheme.Hom.comp_appTop,
      ← Category.assoc, ← Scheme.ΓSpecIso_inv_naturality]
    rfl
  have hkey : ∀ τ : Γ(M, ⊤), Scheme.Modules.pullbackLocalSection g τ ∈ N := by
    intro τ
    have hτ : τ ∈ Submodule.span S (Set.range σ) := hσ.symm ▸ Submodule.mem_top
    induction hτ using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨i, rfl⟩ := hx
      exact Submodule.subset_span ⟨i, rfl⟩
    | zero => rw [Scheme.Modules.pullbackLocalSection_zero]; exact Submodule.zero_mem _
    | add x y _ _ hx hy => rw [Scheme.Modules.pullbackLocalSection_add]; exact Submodule.add_mem _ hx hy
    | smul a x _ hx =>
      have h1 : Scheme.Modules.pullbackLocalSection g (a • x) = (φ a) • Scheme.Modules.pullbackLocalSection g x := by
        show Scheme.Modules.pullbackLocalSection g ((((Scheme.ΓSpecIso (CommRingCat.of S)).inv ≫ f.appTop).hom a) • x) =
          ((Scheme.ΓSpecIso (CommRingCat.of S')).inv ≫ f'.appLE ⊤ (g ⁻¹ᵁ ⊤) le_top).hom (φ a) •
            Scheme.Modules.pullbackLocalSection g x
        rw [Scheme.Modules.pullbackLocalSection_smul, ← hscal]
      rw [h1]
      exact N.smul_mem _ hx
  have hrange : ∀ z : S' ⊗[S] Γ(M, ⊤), e z ∈ N := by
    intro z
    induction z using TensorProduct.induction_on with
    | zero => rw [map_zero]; exact Submodule.zero_mem _
    | tmul s' τ => rw [he]; exact N.smul_mem _ (hkey τ)
    | add x y hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
  have ht : t ∈ N := by
    obtain ⟨z, rfl⟩ := e.surjective t
    exact hrange z
  have ht' : t ∈ Submodule.span S' (Set.range fun i => Scheme.Modules.pullbackLocalSection g (σ i)) := ht
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun (R := S')).mp ht'
  exact ⟨c, hc.symm⟩
