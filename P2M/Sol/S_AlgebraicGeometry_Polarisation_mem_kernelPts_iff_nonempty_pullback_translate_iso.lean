import Definitions.Def_AlgebraicGeometry_PolarisationPicZero
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.GroupTheory.IsPerfect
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
namespace P2MW.S_AlgebraicGeometry_Polarisation_mem_kernelPts_iff_nonempty_pullback_translate_iso

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian AlgebraicGeometry.Polarisation

namespace KerPts

open GoodReductionJacobian AlgebraicGeometry.Polarisation

set_option maxHeartbeats 3200000 in
theorem main
    (k : Type) [Field k] [IsAlgClosed k] {A : Scheme.{0}} (f : A ⟶ Spec (CommRingCat.of k))
    (L : RelativeGroupLaw k f) (𝓛 : A.Modules) (x : SchemeHomOver (𝟙 (Spec (CommRingCat.of k))) f) :
    x ∈ kernelPts f L 𝓛 ↔ Nonempty ((Scheme.Modules.pullback (L.translate x)).obj 𝓛 ≅ 𝓛) := by
  let t := 𝟙 (Spec (CommRingCat.of k))
  let pfst := pullback.fst f t
  let psnd := pullback.snd f t

  have hmr : L.mulRight t x = pfst ≫ L.translate x := by
    have hψ : pfst ≫ f = psnd ≫ t := pullback.condition
    have h := congrArg Subtype.val (L.mul_natural f (psnd ≫ t) pfst hψ RelativeGroupLaw.idPoint
      ⟨f ≫ x.1, by rw [Category.assoc, x.2, Category.comp_id]⟩)
    have h1 : schemeHomOverComp pfst hψ (RelativeGroupLaw.idPoint (f := f)) = L.fstPoint t :=
      Subtype.ext (Category.comp_id _)
    have h2 : schemeHomOverComp pfst hψ (⟨f ≫ x.1, by rw [Category.assoc, x.2, Category.comp_id]⟩ : SchemeHomOver f f) =
        L.sndPoint t x := by
      apply Subtype.ext
      change pfst ≫ f ≫ x.1 = psnd ≫ x.1
      rw [← Category.assoc, hψ, Category.assoc, Category.id_comp]
    rw [h1, h2] at h
    exact h.symm
  change L.IsInStabilizer 𝓛 t x ↔ _
  constructor
  · intro h
    obtain ⟨U, hτ, ⟨e⟩⟩ := h default
    let V : (pullback f t).Opens := psnd ⁻¹ᵁ U

    have hV : ∀ p : ↥(pullback f t), p ∈ V := by
      intro p
      change psnd.base p ∈ U
      rw [Subsingleton.elim (psnd.base p) default]; exact hτ
    let s₀ : pullback f t ⟶ (V : Scheme.{0}) :=
      IsOpenImmersion.lift V.ι (𝟙 _) (by
        rintro p ⟨q, rfl⟩
        rw [Scheme.Opens.range_ι]; exact hV _)
    have hs₀ : s₀ ≫ V.ι = 𝟙 _ := IsOpenImmersion.lift_fac _ _ _
    let s : A ⟶ (V : Scheme.{0}) := inv pfst ≫ s₀
    have hs1 : s ≫ V.ι ≫ L.mulRight t x = L.translate x := by
      rw [hmr]; change (inv pfst ≫ s₀) ≫ V.ι ≫ pfst ≫ L.translate x = L.translate x
      rw [Category.assoc, ← Category.assoc s₀, hs₀, Category.id_comp, IsIso.inv_hom_id_assoc]
    have hs2 : s ≫ V.ι ≫ pfst = 𝟙 A := by
      change (inv pfst ≫ s₀) ≫ V.ι ≫ pfst = 𝟙 A
      rw [Category.assoc, ← Category.assoc s₀, hs₀, Category.id_comp, IsIso.inv_hom_id]
    have e' := (Scheme.Modules.pullback s).mapIso e
    refine ⟨?_⟩
    refine ((Scheme.Modules.pullbackCongr hs1).app 𝓛).symm ≪≫
      ((Scheme.Modules.pullbackComp s (V.ι ≫ L.mulRight t x)).app 𝓛).symm ≪≫
      (Scheme.Modules.pullback s).mapIso (((Scheme.Modules.pullbackComp V.ι (L.mulRight t x)).app 𝓛).symm) ≪≫
      e' ≪≫
      (Scheme.Modules.pullback s).mapIso ((Scheme.Modules.pullbackComp V.ι pfst).app 𝓛) ≪≫
      (Scheme.Modules.pullbackComp s (V.ι ≫ pfst)).app 𝓛 ≪≫
      (Scheme.Modules.pullbackCongr hs2).app 𝓛 ≪≫
      (Scheme.Modules.pullbackId A).app 𝓛
  · rintro ⟨e⟩
    apply Scheme.Modules.LocallyIsoOver.of_iso
    exact (Scheme.Modules.pullbackCongr hmr).app 𝓛 ≪≫
      ((Scheme.Modules.pullbackComp pfst (L.translate x)).app 𝓛).symm ≪≫
      (Scheme.Modules.pullback pfst).mapIso e

end KerPts

theorem solution
    (k : Type) [Field k] [IsAlgClosed k] {A : Scheme.{0}} (f : A ⟶ Spec (CommRingCat.of k))
    (L : RelativeGroupLaw k f) (𝓛 : A.Modules) (x : SchemeHomOver (𝟙 (Spec (CommRingCat.of k))) f) :
    x ∈ kernelPts f L 𝓛 ↔ Nonempty ((Scheme.Modules.pullback (L.translate x)).obj 𝓛 ≅ 𝓛) :=
  KerPts.main k f L 𝓛 x
