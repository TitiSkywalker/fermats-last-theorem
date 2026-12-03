import Definitions.Def_AlgebraicCurve_RegularProlongation
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Definitions.Def_AlgebraicCurve_ConstantReduction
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
namespace P2MW.S_AlgebraicCurve_RegularProlongation_exists_algEquiv_residue_eq_of_integers_eq

set_option autoImplicit false

open AlgebraicCurve IsLocalRing

theorem solution
    {L : Type*} [Field L] {A : ValuationSubring L} {F : Type*} [Field F] [Algebra L F]
    {Fbar₁ : Type*} [Field Fbar₁] [Algebra (ResidueField ↥A) Fbar₁]
    {Fbar₂ : Type*} [Field Fbar₂] [Algebra (ResidueField ↥A) Fbar₂]
    (R₁ : RegularProlongation A F Fbar₁) (R₂ : RegularProlongation A F Fbar₂)
    (hint : ∀ f : F, f ∈ R₁.integers ↔ f ∈ R₂.integers) :
    ∃ ι : Fbar₁ ≃ₐ[ResidueField ↥A] Fbar₂,
      ∀ (f : F) (h₁ : f ∈ R₁.integers), ι (R₁.residue ⟨f, h₁⟩) = R₂.residue ⟨f, (hint f).mp h₁⟩ := by
  classical

  let e : ↥R₁.integers ≃+* ↥R₂.integers :=
    { toFun := fun x => ⟨x.1, (hint x.1).mp x.2⟩
      invFun := fun y => ⟨y.1, (hint y.1).mpr y.2⟩
      left_inv := fun x => rfl
      right_inv := fun y => rfl
      map_mul' := fun x y => rfl
      map_add' := fun x y => rfl }
  have he : ∀ x : ↥R₁.integers, ((e x : ↥R₂.integers) : F) = (x : F) := fun x => rfl
  have hes : ∀ y : ↥R₂.integers, ((e.symm y : ↥R₁.integers) : F) = (y : F) := fun y => rfl

  let g₂ : ↥R₁.integers →+* Fbar₂ := R₂.residue.comp e.toRingHom
  let g₁ : ↥R₂.integers →+* Fbar₁ := R₁.residue.comp e.symm.toRingHom
  have hk₁ : RingHom.ker R₁.residue ≤ RingHom.ker g₂ := by
    intro x hx
    rw [R₁.ker_residue] at hx
    have hx' : e x ∈ maximalIdeal ↥R₂.integers := by
      rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff] at hx ⊢
      intro hu
      apply hx
      have := hu.map e.symm
      simpa using this
    rw [← R₂.ker_residue] at hx'
    exact hx'
  have hk₂ : RingHom.ker R₂.residue ≤ RingHom.ker g₁ := by
    intro y hy
    rw [R₂.ker_residue] at hy
    have hy' : e.symm y ∈ maximalIdeal ↥R₁.integers := by
      rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff] at hy ⊢
      intro hu
      apply hy
      have := hu.map e
      simpa using this
    rw [← R₁.ker_residue] at hy'
    exact hy'
  let φ : Fbar₁ →+* Fbar₂ := RingHom.liftOfSurjective R₁.residue R₁.residue_surjective ⟨g₂, hk₁⟩
  let ψ : Fbar₂ →+* Fbar₁ := RingHom.liftOfSurjective R₂.residue R₂.residue_surjective ⟨g₁, hk₂⟩
  have hφ : ∀ x : ↥R₁.integers, φ (R₁.residue x) = R₂.residue (e x) := fun x =>
    RingHom.liftOfSurjective_comp_apply R₁.residue R₁.residue_surjective ⟨g₂, hk₁⟩ x
  have hψ : ∀ y : ↥R₂.integers, ψ (R₂.residue y) = R₁.residue (e.symm y) := fun y =>
    RingHom.liftOfSurjective_comp_apply R₂.residue R₂.residue_surjective ⟨g₁, hk₂⟩ y
  have h1 : φ.comp ψ = RingHom.id Fbar₂ := by
    ext z
    obtain ⟨y, rfl⟩ := R₂.residue_surjective z
    simp only [RingHom.comp_apply, RingHom.id_apply, hψ, hφ, RingEquiv.apply_symm_apply]
  have h2 : ψ.comp φ = RingHom.id Fbar₁ := by
    ext z
    obtain ⟨x, rfl⟩ := R₁.residue_surjective z
    simp only [RingHom.comp_apply, RingHom.id_apply, hψ, hφ, RingEquiv.symm_apply_apply]
  let ιr : Fbar₁ ≃+* Fbar₂ := RingEquiv.ofRingHom φ ψ h1 h2
  have hιr : ∀ z, ιr z = φ z := fun z => rfl
  refine ⟨AlgEquiv.ofRingEquiv (f := ιr) ?_, ?_⟩
  · intro c
    obtain ⟨a, rfl⟩ := IsLocalRing.residue_surjective c
    rw [hιr, ← R₁.residue_algebraMap a, hφ]
    exact R₂.residue_algebraMap a
  · intro f h₁
    show ιr (R₁.residue ⟨f, h₁⟩) = R₂.residue ⟨f, (hint f).mp h₁⟩
    rw [hιr, hφ]
    rfl
