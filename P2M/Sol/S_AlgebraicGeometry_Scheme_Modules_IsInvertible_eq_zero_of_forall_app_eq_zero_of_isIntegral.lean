import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Order.SuccPred.Tree
import Mathlib.Topology.Category.Compactum
import Mathlib
import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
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
namespace P2MW.S_AlgebraicGeometry_Scheme_Modules_IsInvertible_eq_zero_of_forall_app_eq_zero_of_isIntegral

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

namespace P2mWs30LBExtZero

variable {X : Scheme.{u}}

theorem res_injective [IsIntegral X] {V W : X.Opens} (i : W ≤ V) (hW : Nonempty W) :
    Function.Injective (X.presheaf.map (homOfLE i).op) := by
  obtain ⟨⟨x, hx⟩⟩ := hW
  intro a b h
  have ha := TopCat.Presheaf.germ_res_apply X.presheaf (homOfLE i) x hx a
  have hb := TopCat.Presheaf.germ_res_apply X.presheaf (homOfLE i) x hx b
  apply germ_injective_of_isIntegral X x (i hx)
  rw [← ha, ← hb, h]

theorem restrict_map_apply {N : X.Modules} (U : X.Opens) {W W' : (U : Scheme.{u}).Opens} (i : W' ≤ W)
    (n : Γ(N.restrict U.ι, W)) :
    (N.restrict U.ι).presheaf.map (homOfLE i).op n =
      N.presheaf.map (homOfLE (Scheme.Hom.image_mono U.ι i)).op (show Γ(N, U.ι ''ᵁ W) from n) := rfl

end P2mWs30LBExtZero

open P2mWs30LBExtZero in
theorem solution
    {X : Scheme.{u}} [IsIntegral X] {M N : X.Modules} (hN : Scheme.Modules.IsInvertible N) (f : M ⟶ N)
    (U : X.Opens) (hU : Nonempty U) (h : ∀ V : X.Opens, V ≤ U → f.app V = 0) : f = 0 := by
  apply Scheme.Modules.hom_ext
  intro W
  ext m
  change f.app W m = 0
  set n : Γ(N, W) := f.app W m with hn

  have key : ∀ y ∈ W, ∃ V : X.Opens, V ≤ W ∧ y ∈ V ∧
      ∀ (hV : V ≤ W), N.presheaf.map (homOfLE hV).op n = 0 := by
    intro y hyW
    obtain ⟨Uy, hyU, ⟨eU⟩⟩ := hN.exists_trivialization y
    let e : N.restrict Uy.ι ≅ SheafOfModules.unit (Uy : Scheme.{u}).ringCatSheaf :=
      (Scheme.Modules.restrictFunctorIsoPullback Uy.ι).app N ≪≫ eU
    let W' : (Uy : Scheme.{u}).Opens := Uy.ι ⁻¹ᵁ W
    let W'' : (Uy : Scheme.{u}).Opens := Uy.ι ⁻¹ᵁ (W ⊓ U)
    have hW''W' : W'' ≤ W' := fun z hz => hz.1
    have himW' : Uy.ι ''ᵁ W' ≤ W := by
      rw [Scheme.Hom.image_preimage_eq_opensRange_inf]; exact inf_le_right
    have himW'' : Uy.ι ''ᵁ W'' ≤ U := by
      rw [Scheme.Hom.image_preimage_eq_opensRange_inf]; exact fun z hz => hz.2.2
    have hyim : y ∈ Uy.ι ''ᵁ W' := by
      rw [Scheme.Hom.image_preimage_eq_opensRange_inf, Scheme.Opens.opensRange_ι]; exact ⟨hyU, hyW⟩

    have hne : Nonempty (Uy.ι ''ᵁ W'') := by
      have h1 : ((Uy ⊓ W : X.Opens) : Set X).Nonempty := ⟨y, hyU, hyW⟩
      obtain ⟨z, hz⟩ := nonempty_preirreducible_inter (Uy ⊓ W).isOpen U.isOpen h1
        (hU.elim fun u => ⟨u.1, u.2⟩)
      refine ⟨⟨z, ?_⟩⟩
      rw [Scheme.Hom.image_preimage_eq_opensRange_inf, Scheme.Opens.opensRange_ι]
      exact ⟨hz.1.1, hz.1.2, hz.2⟩
    refine ⟨Uy.ι ''ᵁ W', himW', hyim, fun hV => ?_⟩

    set n' : Γ(N.restrict Uy.ι, W') := N.presheaf.map (homOfLE hV).op n with hn'

    have hn'' : (N.restrict Uy.ι).presheaf.map (homOfLE hW''W').op n' = 0 := by
      rw [restrict_map_apply, hn', hn]
      change (N.presheaf.map (homOfLE hV).op ≫ N.presheaf.map _) (f.app W m) = 0
      rw [← N.presheaf.map_comp, ← op_comp]
      have nat := ConcreteCategory.congr_hom
        (f.mapPresheaf.naturality (homOfLE (Scheme.Hom.image_mono Uy.ι hW''W') ≫ homOfLE hV).op) m
      simp only [Scheme.Modules.mapPresheaf_app] at nat
      change (f.app W ≫ N.presheaf.map _) m = 0
      rw [← nat]
      change f.app (Uy.ι ''ᵁ W'') (M.presheaf.map _ m) = 0
      rw [h _ himW'']
      rfl

    set g := e.hom.app W' n' with hg
    have hgres : (Scheme.Modules.presheaf (SheafOfModules.unit (Uy : Scheme.{u}).ringCatSheaf)).map
        (homOfLE hW''W').op g = 0 := by
      have nat := ConcreteCategory.congr_hom (e.hom.mapPresheaf.naturality (homOfLE hW''W').op) n'
      simp only [Scheme.Modules.mapPresheaf_app] at nat
      rw [hg]
      change ((e.hom.app W') ≫ (Scheme.Modules.presheaf (SheafOfModules.unit (Uy : Scheme.{u}).ringCatSheaf)).map (homOfLE hW''W').op) n' = 0
      rw [← nat]
      change e.hom.app W'' ((N.restrict Uy.ι).presheaf.map (homOfLE hW''W').op n') = 0
      rw [hn'', map_zero]
    have hg0 : g = 0 := by
      haveI := hne
      apply res_injective (X := X) (Scheme.Hom.image_mono Uy.ι hW''W') hne
      change X.presheaf.map (homOfLE (Scheme.Hom.image_mono Uy.ι hW''W')).op g =
        X.presheaf.map (homOfLE (Scheme.Hom.image_mono Uy.ι hW''W')).op (0 : Γ(X, Uy.ι ''ᵁ W'))
      rw [map_zero]
      exact hgres
    have hn'0 : n' = 0 := by
      have : n' = e.inv.app W' (e.hom.app W' n') := by
        change n' = (e.hom ≫ e.inv).app W' n'
        rw [Iso.hom_inv_id]
        rfl
      rw [this, ← hg, hg0, map_zero]
    exact hn'0

  choose V hVW hyV hzero using key
  let ι := {y : X // y ∈ W}
  let Vc : ι → X.Opens := fun y => V y.1 y.2
  have hcov : W ≤ iSup Vc := fun y hy => TopologicalSpace.Opens.mem_iSup.mpr ⟨⟨y, hy⟩, hyV y hy⟩
  exact TopCat.Sheaf.eq_of_locally_eq' (C := Ab) ⟨N.presheaf, N.isSheaf⟩ Vc W
    (fun y => homOfLE (hVW y.1 y.2)) hcov n 0
    (fun y => by rw [map_zero]; exact hzero y.1 y.2 (hVW y.1 y.2))
