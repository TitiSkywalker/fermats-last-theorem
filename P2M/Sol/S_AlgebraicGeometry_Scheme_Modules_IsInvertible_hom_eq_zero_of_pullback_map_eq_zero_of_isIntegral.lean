import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Enriched.Limits.HasConicalProducts
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.FunctorCategory.Filtered
import Mathlib.CategoryTheory.Limits.SmallComplete
import Mathlib.CategoryTheory.LocallyCartesianClosed.ChosenPullbacksAlong
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Normal
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Pi.Monoidal
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Computability.Primrec.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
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
namespace P2MW.S_AlgebraicGeometry_Scheme_Modules_IsInvertible_hom_eq_zero_of_pullback_map_eq_zero_of_isIntegral

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

namespace AlphaStub

open Opposite

theorem res_injective {Y : Scheme} [IsIntegral Y] {O₁ O₂ : Y.Opens} (i : O₂ ⟶ O₁) (hne : (O₂ : Set Y).Nonempty) :
    Function.Injective (Y.presheaf.map i.op) := by
  intro a b hab
  have hξ : genericPoint Y ∈ O₂ := ((genericPoint_spec Y).mem_open_set_iff O₂.isOpen).mpr (by simpa using hne)
  apply germ_injective_of_isIntegral Y (genericPoint Y) (i.le hξ)
  rw [← TopCat.Presheaf.germ_res_apply Y.presheaf i (genericPoint Y) hξ a,
    ← TopCat.Presheaf.germ_res_apply Y.presheaf i (genericPoint Y) hξ b, hab]

theorem restrictFunctor_map_eq_zero {X Y : Scheme} (f : Y ⟶ X) [IsOpenImmersion f] {𝓛 𝓜 : X.Modules} (φ : 𝓛 ⟶ 𝓜)
    (h : (Scheme.Modules.pullback f).map φ = 0) : (Scheme.Modules.restrictFunctor f).map φ = 0 := by
  let e := Scheme.Modules.restrictFunctorIsoPullback f
  have hn := e.hom.naturality φ
  rw [h, comp_zero] at hn
  rw [← cancel_mono (e.hom.app _), hn, zero_comp]

theorem app_eq_zero_of_le {X : Scheme} {𝓛 𝓜 : X.Modules} (φ : 𝓛 ⟶ 𝓜) (U : X.Opens)
    (h : (Scheme.Modules.pullback U.ι).map φ = 0) (O : X.Opens) (hO : O ≤ U) : φ.app O = 0 := by
  have h1 := restrictFunctor_map_eq_zero U.ι φ h
  have h2 : ((Scheme.Modules.restrictFunctor U.ι).map φ).app (U.ι ⁻¹ᵁ O) = 0 := by rw [h1]; rfl
  have h3 : φ.app (U.ι ''ᵁ (U.ι ⁻¹ᵁ O)) = 0 := h2
  have hO' : U.ι ''ᵁ (U.ι ⁻¹ᵁ O) = O := by
    rw [Scheme.Hom.image_preimage_eq_opensRange_inf, Scheme.Opens.opensRange_ι, inf_eq_right.mpr hO]
  rw [hO'] at h3
  exact h3

end AlphaStub

namespace AlphaStub

open Opposite

theorem hom_eq_zero_of_pullback_ι_map_eq_zero {X : Scheme} [IsIntegral X] {𝓛 𝓜 : X.Modules}
    (h𝓛 : Scheme.Modules.IsInvertible 𝓛) (h𝓜 : Scheme.Modules.IsInvertible 𝓜) (φ : 𝓛 ⟶ 𝓜)
    (U : X.Opens) (hU : (U : Set X).Nonempty) (h : (Scheme.Modules.pullback U.ι).map φ = 0) : φ = 0 := by
  apply Scheme.Modules.hom_ext
  intro V
  rw [Scheme.Modules.Hom.zero_app]
  ext x
  show (φ.app V) x = 0

  choose W hW eW using h𝓜.exists_trivialization

  let C : V → X.Opens := fun y => (W y.1).ι ''ᵁ ((W y.1).ι ⁻¹ᵁ V)
  have hC : ∀ y : V, C y = W y.1 ⊓ V := fun y => by
    show (W y.1).ι ''ᵁ ((W y.1).ι ⁻¹ᵁ V) = W y.1 ⊓ V
    rw [Scheme.Hom.image_preimage_eq_opensRange_inf, Scheme.Opens.opensRange_ι]
  have hCV : ∀ y : V, C y ≤ V := fun y => by rw [hC]; exact inf_le_right
  have hcover : V ≤ ⨆ y : V, C y := by
    intro v hv
    exact TopologicalSpace.Opens.mem_iSup.mpr ⟨⟨v, hv⟩, by rw [hC]; exact ⟨hW v, hv⟩⟩
  refine TopCat.Sheaf.eq_of_locally_eq' (⟨𝓜.presheaf, 𝓜.isSheaf⟩ : TopCat.Sheaf Ab X.carrier) C V
    (fun y => homOfLE (hCV y)) hcover ((φ.app V) x) 0 (fun y => ?_)
  rw [map_zero]

  obtain ⟨y, hyV⟩ := y
  obtain ⟨e⟩ := eW y
  let W₀ := W y
  let ιW := (W y).ι
  let W₁ : (W₀ : Scheme).Opens := ιW ⁻¹ᵁ V
  let W₂ : (W₀ : Scheme).Opens := ιW ⁻¹ᵁ (V ⊓ U)
  have h21 : W₂ ≤ W₁ := fun w hw => hw.1
  let T : (Scheme.Modules.restrictFunctor ιW).obj 𝓜 ≅ SheafOfModules.unit (W₀ : Scheme).ringCatSheaf :=
    (Scheme.Modules.restrictFunctorIsoPullback ιW).app 𝓜 ≪≫ e

  let a : Γ(𝓜, ιW ''ᵁ W₁) := 𝓜.presheaf.map (homOfLE (hCV ⟨y, hyV⟩)).op ((φ.app V) x)
  show a = 0
  have hle₂ : ιW ''ᵁ W₂ ≤ U := by
    intro z hz
    obtain ⟨w, hw, rfl⟩ := hz
    exact hw.2
  have ha₂ : 𝓜.presheaf.map (ιW.opensFunctor.map (homOfLE h21)).op a = 0 := by
    show 𝓜.presheaf.map (ιW.opensFunctor.map (homOfLE h21)).op (𝓜.presheaf.map (homOfLE (hCV ⟨y, hyV⟩)).op ((φ.app V) x)) = 0
    rw [← CategoryTheory.comp_apply, ← 𝓜.presheaf.map_comp, ← op_comp]
    have hn := PresheafOfModules.naturality_apply φ.val ((ιW.opensFunctor.map (homOfLE h21)) ≫ homOfLE (hCV ⟨y, hyV⟩)).op x

    refine (hn.symm).trans ?_
    have hz := app_eq_zero_of_le φ U h (ιW ''ᵁ W₂) hle₂
    show (φ.app (ιW ''ᵁ W₂)) _ = 0
    rw [hz]
    rfl

  have hb : (W₀ : Scheme).presheaf.map (homOfLE h21).op (T.hom.app W₁ a) = 0 := by
    have hn := PresheafOfModules.naturality_apply T.hom.val (homOfLE h21).op a

    have h1 : ((Scheme.Modules.restrictFunctor ιW).obj 𝓜).val.map (homOfLE h21).op a =
        𝓜.presheaf.map (ιW.opensFunctor.map (homOfLE h21)).op a := rfl
    rw [h1, ha₂] at hn
    have h0 : (T.hom.val.app (op W₂)) (0 : Γ(𝓜, ιW ''ᵁ W₂)) = 0 := map_zero _
    exact hn.symm.trans h0

  haveI : Nonempty (W₀ : Scheme) := ⟨⟨y, hW y⟩⟩
  have hW₂ : ((W₂ : Set (W₀ : Scheme))).Nonempty := by
    obtain ⟨z, ⟨hzW, hzV⟩, hzU⟩ := nonempty_preirreducible_inter (W₀ ⊓ V).isOpen U.isOpen ⟨y, hW y, hyV⟩ hU
    exact ⟨⟨z, hzW⟩, ⟨hzV, hzU⟩⟩
  have hT : T.hom.app W₁ a = 0 := by
    apply res_injective (homOfLE h21) hW₂
    rw [hb]
    exact (map_zero _).symm
  have : a = T.inv.app W₁ (T.hom.app W₁ a) := by
    rw [← CategoryTheory.comp_apply, ← Scheme.Modules.Hom.comp_app, T.hom_inv_id, Scheme.Modules.Hom.id_app]; rfl
  rw [this, hT, map_zero]
  rfl

end AlphaStub

theorem solution
    {X : Scheme} [IsIntegral X] {𝓛 𝓜 : X.Modules} (h𝓛 : Scheme.Modules.IsInvertible 𝓛)
    (h𝓜 : Scheme.Modules.IsInvertible 𝓜) (φ : 𝓛 ⟶ 𝓜) (U : X.Opens) (hU : (U : Set X).Nonempty)
    (h : (Scheme.Modules.pullback U.ι).map φ = 0) : φ = 0 :=
  AlphaStub.hom_eq_zero_of_pullback_ι_map_eq_zero h𝓛 h𝓜 φ U hU h
