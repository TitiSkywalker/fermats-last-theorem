import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Functor
import Mathlib
import Definitions.Def_WeierstrassCurve_ProjModel
import Definitions.Def_WeierstrassCurve_DrinfeldBasisGlobal
import Definitions.Def_WeierstrassCurve_DrinfeldTransportPin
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
namespace P2MW.S_WeierstrassProjModel_projMap_coefficientHom_comp_projMap_variableChangeHom_eq

set_option autoImplicit false

open AlgebraicGeometry CategoryTheory NeronModelInfra WeierstrassProjModel WeierstrassCurve.DrinfeldGlobal

attribute [local instance] MvPolynomial.gradedAlgebra

theorem solution
    (T T' : Type) [CommRing T] [CommRing T'] (f : T →+* T')
    (W : WeierstrassCurve T) (C : WeierstrassCurve.VariableChange T)
    (hmap : (C • W).map f = C.map f • W.map f)
    (φ : projModelGradingCR W.toProjective →+*ᵍ projModelGradingCR (C • W).toProjective)
    (hφ : HomogeneousIdeal.irrelevant (projModelGradingCR (C • W).toProjective) ≤
      (HomogeneousIdeal.irrelevant (projModelGradingCR W.toProjective)).map φ)
    (hφC : IsVariableChangeHom W.toProjective C φ)
    (φ' : projModelGradingCR (W.map f).toProjective →+*ᵍ projModelGradingCR (C.map f • W.map f).toProjective)
    (hφ' : HomogeneousIdeal.irrelevant (projModelGradingCR (C.map f • W.map f).toProjective) ≤
      (HomogeneousIdeal.irrelevant (projModelGradingCR (W.map f).toProjective)).map φ')
    (hφ'C : IsVariableChangeHom (W.map f).toProjective (C.map f) φ')
    (γ : projModelGradingCR W.toProjective →+*ᵍ projModelGradingCR (W.map f).toProjective)
    (hγ : HomogeneousIdeal.irrelevant (projModelGradingCR (W.map f).toProjective) ≤
      (HomogeneousIdeal.irrelevant (projModelGradingCR W.toProjective)).map γ)
    (hγf : IsCoefficientHom W.toProjective f γ)
    (γC : projModelGradingCR (C • W).toProjective →+*ᵍ projModelGradingCR ((C • W).map f).toProjective)
    (hγC : HomogeneousIdeal.irrelevant (projModelGradingCR ((C • W).map f).toProjective) ≤
      (HomogeneousIdeal.irrelevant (projModelGradingCR (C • W).toProjective)).map γC)
    (hγCf : IsCoefficientHom (C • W).toProjective f γC) :
    Proj.map γC hγC ≫ Proj.map φ hφ =
      eqToHom (congrArg projModelCR (congrArg WeierstrassCurve.toProjective hmap)) ≫ Proj.map φ' hφ' ≫ Proj.map γ hγ := by

  obtain ⟨hγCa0, hγCX0⟩ := hγCf
  have hγCa : ∀ a : T, γC (cls (C • W).toProjective (MvPolynomial.C a)) =
      cls ((C • W).map f).toProjective (MvPolynomial.C (f a)) := hγCa0
  have hγCX : ∀ i : Fin 3, γC (cls (C • W).toProjective (MvPolynomial.X i)) =
      cls ((C • W).map f).toProjective (MvPolynomial.X i) := hγCX0
  clear hγCa0 hγCX0
  revert γC hγC hγCa hγCX hmap
  generalize (C • W).map f = V
  intro hmap γC hγC hγCa hγCX
  subst hmap
  rw [eqToHom_refl, Category.id_comp]

  obtain ⟨hφa, hφ0, hφ1, hφ2⟩ := hφC
  obtain ⟨hφ'a, hφ'0, hφ'1, hφ'2⟩ := hφ'C
  obtain ⟨hγa, hγX⟩ := hγf
  simp only [cls] at hφa hφ0 hφ1 hφ2 hφ'a hφ'0 hφ'1 hφ'2 hγa hγX hγCa hγCX
  have key : γC.comp φ = φ'.comp γ := by
    apply GradedRingHom.ext
    intro x
    obtain ⟨p, rfl⟩ := Ideal.Quotient.mk_surjective x
    set F := (γC.comp φ).toRingHom.comp (Ideal.Quotient.mk (projModelHomogeneousIdealCR W.toProjective).toIdeal)
      with hFdef
    set G := (φ'.comp γ).toRingHom.comp (Ideal.Quotient.mk (projModelHomogeneousIdealCR W.toProjective).toIdeal)
      with hGdef
    have hF : F = G := by
      apply MvPolynomial.ringHom_ext
      · intro a
        simp only [hFdef, hGdef, RingHom.comp_apply, GradedRingHom.coe_toRingHom, GradedRingHom.comp_apply,
          hφa, hγCa, hγa, hφ'a]
      · intro i
        fin_cases i
        · change F (MvPolynomial.X 0) = G (MvPolynomial.X 0)
          simp only [hFdef, hGdef, RingHom.comp_apply, GradedRingHom.coe_toRingHom, GradedRingHom.comp_apply,
            hφ0, hγX, hφ'0]
          simp only [map_add, map_mul, map_pow, hγCX, hγCa, WeierstrassCurve.VariableChange.map_u,
            WeierstrassCurve.VariableChange.map_r, Units.coe_map, MonoidHom.coe_coe]
        · change F (MvPolynomial.X 1) = G (MvPolynomial.X 1)
          simp only [hFdef, hGdef, RingHom.comp_apply, GradedRingHom.coe_toRingHom, GradedRingHom.comp_apply,
            hφ1, hγX, hφ'1]
          simp only [map_add, map_mul, map_pow, hγCX, hγCa, WeierstrassCurve.VariableChange.map_u,
            WeierstrassCurve.VariableChange.map_s, WeierstrassCurve.VariableChange.map_t, Units.coe_map,
            MonoidHom.coe_coe]
        · change F (MvPolynomial.X 2) = G (MvPolynomial.X 2)
          simp only [hFdef, hGdef, RingHom.comp_apply, GradedRingHom.coe_toRingHom, GradedRingHom.comp_apply,
            hφ2, hγX, hφ'2, hγCX]
    exact RingHom.congr_fun hF p
  have gen : ∀ (ψ₁ ψ₂ : projModelGradingCR W.toProjective →+*ᵍ projModelGradingCR (C.map f • W.map f).toProjective)
      (h₁ : HomogeneousIdeal.irrelevant (projModelGradingCR (C.map f • W.map f).toProjective) ≤
        (HomogeneousIdeal.irrelevant (projModelGradingCR W.toProjective)).map ψ₁)
      (h₂ : HomogeneousIdeal.irrelevant (projModelGradingCR (C.map f • W.map f).toProjective) ≤
        (HomogeneousIdeal.irrelevant (projModelGradingCR W.toProjective)).map ψ₂),
      ψ₁ = ψ₂ → Proj.map ψ₁ h₁ = Proj.map ψ₂ h₂ := by
    rintro _ _ _ _ rfl; rfl
  rw [← Proj.map_comp, ← Proj.map_comp]
  exact gen _ _ _ _ key
