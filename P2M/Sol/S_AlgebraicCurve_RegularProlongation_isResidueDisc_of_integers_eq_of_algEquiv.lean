import Definitions.Def_AlgebraicCurve_ResidueDiscs
import Mathlib.Algebra.Category.CommBialgCat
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
namespace P2MW.S_AlgebraicCurve_RegularProlongation_isResidueDisc_of_integers_eq_of_algEquiv

set_option autoImplicit false

open AlgebraicCurve IsLocalRing

theorem solution
    {L : Type*} [Field L] {A : ValuationSubring L} {F : Type*} [Field F] [Algebra L F]
    {Fbar₁ : Type*} [Field Fbar₁] [Algebra (ResidueField ↥A) Fbar₁]
    {Fbar₂ : Type*} [Field Fbar₂] [Algebra (ResidueField ↥A) Fbar₂]
    (R₁ : RegularProlongation A F Fbar₁) (R₂ : RegularProlongation A F Fbar₂)
    (hint : ∀ f : F, f ∈ R₁.integers ↔ f ∈ R₂.integers)
    (ι : Fbar₁ ≃ₐ[ResidueField ↥A] Fbar₂)
    (hι : ∀ (f : F) (h₁ : f ∈ R₁.integers), ι (R₁.residue ⟨f, h₁⟩) = R₂.residue ⟨f, (hint f).mp h₁⟩)
    {Q₁ : Place (ResidueField ↥A) Fbar₁} {Q₂ : Place (ResidueField ↥A) Fbar₂}
    (hQ : ∀ x : Fbar₁, x ∈ Q₁.toValuationSubring ↔ ι x ∈ Q₂.toValuationSubring)
    {D : Set (Place L F)} {z : F}
    (h : R₁.IsResidueDisc Q₁ D z) :
    R₂.IsResidueDisc Q₂ D z := by
  classical

  let eO : ↥Q₁.toValuationSubring ≃+* ↥Q₂.toValuationSubring :=
    { toFun := fun x => ⟨ι x, (hQ x).mp x.2⟩
      invFun := fun y => ⟨ι.symm y, by
        have h := hQ (ι.symm (y : Fbar₂))
        rw [AlgEquiv.apply_symm_apply] at h
        exact h.mpr y.2⟩
      left_inv := fun x => Subtype.ext (ι.symm_apply_apply (x : Fbar₁))
      right_inv := fun y => Subtype.ext (ι.apply_symm_apply (y : Fbar₂))
      map_mul' := fun x y => Subtype.ext (map_mul ι _ _)
      map_add' := fun x y => Subtype.ext (map_add ι _ _) }
  have heO : ∀ x : ↥Q₁.toValuationSubring, ((eO x : ↥Q₂.toValuationSubring) : Fbar₂) = ι x := fun x => rfl

  have hord : ∀ y : Fbar₁, Q₂.ord (ι y) = Q₁.ord y := by
    intro y
    rcases eq_or_ne y 0 with rfl | hy
    · simp
    obtain ⟨π, hπ⟩ := IsDiscreteValuationRing.exists_irreducible ↥Q₁.toValuationSubring
    obtain ⟨u, hu⟩ := Q₁.exists_unit_mul_zpow hy hπ
    set n := Q₁.ord y with hn
    have hπ' : Irreducible (eO π) := (MulEquiv.irreducible_iff eO).mpr hπ
    have hu' : IsUnit (eO (u : ↥Q₁.toValuationSubring)) := u.isUnit.map eO
    have hcoeu : ((hu'.unit : ↥Q₂.toValuationSubring) : Fbar₂) = ι ((u : ↥Q₁.toValuationSubring) : Fbar₁) := by
      rw [IsUnit.unit_spec]
      rfl
    have key : ι y = ((hu'.unit : ↥Q₂.toValuationSubring) : Fbar₂)
        * (((eO π : ↥Q₂.toValuationSubring) : Fbar₂) ^ n) := by
      rw [hcoeu, heO, hu, map_mul, map_zpow₀]
    rw [key, Q₂.ord_unit_smul_zpow hu'.unit hπ' n]

  let θ : Q₁.ResidueField ≃+* Q₂.ResidueField := IsLocalRing.ResidueField.mapEquiv eO
  have hθ : ∀ x : ↥Q₁.toValuationSubring,
      θ (IsLocalRing.residue _ x) = IsLocalRing.residue _ (eO x) := fun x => by
    show IsLocalRing.ResidueField.mapEquiv _ (IsLocalRing.residue _ _) = IsLocalRing.residue _ _
    rw [IsLocalRing.ResidueField.mapEquiv_apply, IsLocalRing.ResidueField.map_residue]
    rfl
  have hθalg : ∀ c : ResidueField ↥A,
      θ (algebraMap (ResidueField ↥A) Q₁.ResidueField c) = algebraMap (ResidueField ↥A) Q₂.ResidueField c := by
    intro c
    have h3 : eO (algebraMap (ResidueField ↥A) ↥Q₁.toValuationSubring c)
        = algebraMap (ResidueField ↥A) ↥Q₂.toValuationSubring c := by
      apply Subtype.ext
      rw [heO, Place.coe_algebraMap, Place.coe_algebraMap, AlgEquiv.commutes]
    show IsLocalRing.ResidueField.mapEquiv _ (IsLocalRing.residue _ _) = IsLocalRing.residue _ _
    rw [IsLocalRing.ResidueField.mapEquiv_apply, IsLocalRing.ResidueField.map_residue]
    exact congrArg _ h3

  obtain ⟨⟨hD1, hz₁, hordz, hbij, hunif, hunit⟩, hpw, hdeg⟩ := h
  refine ⟨⟨hD1, (hint z).mp hz₁, ?_, hbij, hunif, hunit⟩, ?_, ?_⟩
  ·
    rw [← hι z hz₁, hord]
    exact hordz
  ·
    intro P hP hPr f hf₂ hreg
    have hf₁ : f ∈ R₁.integers := (hint f).mpr hf₂
    obtain ⟨hm₁, hA, heq⟩ := hpw P hP hPr f hf₁ hreg
    have e1 : R₂.residue ⟨f, hf₂⟩ = ι (R₁.residue ⟨f, hf₁⟩) := (hι f hf₁).symm
    have hm₂ : R₂.residue ⟨f, hf₂⟩ ∈ Q₂.toValuationSubring := by
      rw [e1]; exact (hQ _).mp hm₁
    refine ⟨hm₂, hA, ?_⟩
    have h' := congrArg θ heq
    rw [hθalg, hθ] at h'
    rw [h']
    congr 1
    apply Subtype.ext
    show ι (R₁.residue ⟨f, hf₁⟩) = R₂.residue ⟨f, hf₂⟩
    exact hι f hf₁
  ·
    intro f hf0 D' hD' hD'0
    let f₁ : ↥R₁.integers := ⟨(f : F), (hint (f : F)).mpr f.2⟩
    have e1 : R₂.residue f = ι (R₁.residue f₁) := by
      rw [hι (f : F) f₁.2]
    have hf0₁ : R₁.residue f₁ ≠ 0 := by
      intro h0
      apply hf0
      rw [e1, h0, map_zero]
    have := hdeg f₁ hf0₁ D' hD' hD'0
    rw [this, e1, hord]
