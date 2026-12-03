import Mathlib
import Definitions.Def_AlgebraicGeometry_RelativeGroupLaw
import Definitions.Def_CerednikDrinfeld_QMModuli
import Definitions.Def_CerednikDrinfeld_Ribbon
import Definitions.Def_CerednikDrinfeld_ShimuraCurve
import Definitions.Def_JacJ1Iface
import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCochainPullback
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
namespace P2MW.S_AlgebraicGeometry_OModulePresheaf_exists_ringHom_mulOpposite_forall_apply_eq_of_unitPullback

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian CerednikDrinfeld CerednikDrinfeld.QM
open scoped TensorProduct

theorem solution
    {κ : Type} [Field κ] {X : Scheme.{0}} (fX : X ⟶ Spec (CommRingCat.of κ)) (L : RelativeGroupLaw κ fX)
    (𝒦 : X.OrderedAffineCover)
    (H₁ : Type) [AddCommGroup H₁] [Module κ H₁]
    (cls₁ : ↥(LinearMap.ker ((OModulePresheaf.unit fX).d 𝒦 1)) →ₗ[κ] H₁)
    (ρ : ∀ φ : X ⟶ X, φ ≫ fX = fX → (H₁ →ₗ[κ] H₁))
    (hρid : ρ (𝟙 X) (Category.id_comp fX) = LinearMap.id)
    (hρcomp : ∀ (φ φ' : X ⟶ X) (hφ : φ ≫ fX = fX) (hφ' : φ' ≫ fX = fX),
      ρ (φ ≫ φ') (by rw [Category.assoc, hφ', hφ]) = (ρ φ hφ).comp (ρ φ' hφ'))
    (hρadd : ∀ (φ φ' χ : X ⟶ X) (hφ : φ ≫ fX = fX) (hφ' : φ' ≫ fX = fX) (hχ : χ ≫ fX = fX),
      (∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of κ)) (P : SchemeHomOver t fX),
          P.1 ≫ χ = (L.mul t ⟨P.1 ≫ φ, by rw [Category.assoc, hφ]; exact P.2⟩ ⟨P.1 ≫ φ', by rw [Category.assoc, hφ']; exact P.2⟩).1) →
      ρ χ hχ = ρ φ hφ + ρ φ' hφ')
    (hρpin : ∀ (φ : X ⟶ X) (hφ : φ ≫ fX = fX) (𝒱 : X.OrderedAffineCover) (lam lam' : 𝒱.ι → 𝒦.ι)
        (hl : ∀ v, 𝒱.U v ≤ φ ⁻¹ᵁ 𝒦.U (lam v)) (hl' : ∀ v, 𝒱.U v ≤ (𝟙 X) ⁻¹ᵁ 𝒦.U (lam' v))
        (z z' : ↥(LinearMap.ker ((OModulePresheaf.unit fX).d 𝒦 1))),
        OModulePresheaf.unitPullback (πX := fX) φ 𝒱 𝒦 lam hl (0 + 1) z.1 -
            OModulePresheaf.unitPullback (πX := fX) (𝟙 X) 𝒱 𝒦 lam' hl' (0 + 1) z'.1 ∈ LinearMap.range ((OModulePresheaf.unit fX).d 𝒱 0) →
        ρ φ hφ (cls₁ z) = cls₁ z')
    {Λ : Type} [Ring Λ] (ψ : Λ → (X ⟶ X)) (hψ : ∀ x : Λ, ψ x ≫ fX = fX)
    (hψone : ψ 1 = 𝟙 X) (hψmul : ∀ x y : Λ, ψ (x * y) = ψ y ≫ ψ x)
    (hψadd : ∀ (x y : Λ) {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of κ)) (P : SchemeHomOver t fX),
      P.1 ≫ ψ (x + y) = (L.mul t ⟨P.1 ≫ ψ x, by rw [Category.assoc, hψ, P.2]⟩ ⟨P.1 ≫ ψ y, by rw [Category.assoc, hψ, P.2]⟩).1) :
    ∃ ρΛ : Λᵐᵒᵖ →+* Module.End κ H₁,
      ∀ (x : Λ) (𝒱 : X.OrderedAffineCover) (lam lam' : 𝒱.ι → 𝒦.ι)
        (hl : ∀ v, 𝒱.U v ≤ ψ x ⁻¹ᵁ 𝒦.U (lam v)) (hl' : ∀ v, 𝒱.U v ≤ (𝟙 X) ⁻¹ᵁ 𝒦.U (lam' v))
        (z z' : ↥(LinearMap.ker ((OModulePresheaf.unit fX).d 𝒦 1))),
        OModulePresheaf.unitPullback (πX := fX) (ψ x) 𝒱 𝒦 lam hl (0 + 1) z.1 -
            OModulePresheaf.unitPullback (πX := fX) (𝟙 X) 𝒱 𝒦 lam' hl' (0 + 1) z'.1 ∈ LinearMap.range ((OModulePresheaf.unit fX).d 𝒱 0) →
        ρΛ (MulOpposite.op x) (cls₁ z) = cls₁ z' := by
  have hcongr : ∀ (φ φ' : X ⟶ X) (h : φ = φ') (hφ : φ ≫ fX = fX) (hφ' : φ' ≫ fX = fX), ρ φ hφ = ρ φ' hφ' := by
    rintro φ φ' rfl hφ hφ'; rfl
  let R : Λᵐᵒᵖ → Module.End κ H₁ := fun x => ρ (ψ x.unop) (hψ x.unop)
  have hone : R 1 = 1 := by
    show ρ (ψ 1) (hψ 1) = LinearMap.id
    rw [hcongr (ψ 1) (𝟙 X) hψone (hψ 1) (Category.id_comp fX), hρid]
  have hmul : ∀ x y : Λᵐᵒᵖ, R (x * y) = R x * R y := by
    intro x y
    show ρ (ψ (y.unop * x.unop)) (hψ _) = (ρ (ψ x.unop) (hψ _)).comp (ρ (ψ y.unop) (hψ _))
    rw [hcongr _ _ (hψmul y.unop x.unop) (hψ _) (by rw [Category.assoc, hψ, hψ]), hρcomp]
  have haddR : ∀ x y : Λᵐᵒᵖ, R (x + y) = R x + R y := by
    intro x y
    show ρ (ψ (x.unop + y.unop)) (hψ _) = ρ (ψ x.unop) (hψ _) + ρ (ψ y.unop) (hψ _)
    exact hρadd (ψ x.unop) (ψ y.unop) (ψ (x.unop + y.unop)) (hψ _) (hψ _) (hψ _)
      (fun t P => hψadd x.unop y.unop t P)
  have hzero : R 0 = 0 := by
    have h := haddR 0 0
    rw [add_zero] at h
    have h2 : R 0 + R 0 = R 0 + 0 := by rw [add_zero]; exact h.symm
    exact add_left_cancel h2
  refine ⟨{ toFun := R, map_one' := hone, map_mul' := hmul, map_zero' := hzero, map_add' := haddR }, ?_⟩
  intro x 𝒱 lam lam' hl hl' z z' hz
  exact hρpin (ψ x) (hψ x) 𝒱 lam lam' hl hl' z z' hz
