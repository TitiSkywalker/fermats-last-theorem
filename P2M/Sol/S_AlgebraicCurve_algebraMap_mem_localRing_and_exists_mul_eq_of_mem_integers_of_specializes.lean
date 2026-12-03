import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib
import Definitions.Def_AlgebraicCurve_SemistableModel
import Definitions.Def_AlgebraicCurve_RegularProlongation
import Definitions.Def_AlgebraicCurve_IsCurveOver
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
namespace P2MW.S_AlgebraicCurve_algebraMap_mem_localRing_and_exists_mul_eq_of_mem_integers_of_specializes

set_option autoImplicit false

open AlgebraicCurve IsLocalRing CategoryTheory AlgebraicGeometry

theorem solution
    {L : Type} [Field L] [IsAlgClosed L] (A : ValuationSubring L)
    (hrk : ∀ a b : ↥A, a ∈ maximalIdeal ↥A → b ≠ 0 → ∃ n : ℕ, b ∣ a ^ n)
    (hA : (A : Set L) ≠ Set.univ)
    [HenselianLocalRing ↥A]
    {F : Type} [Field F] [Algebra L F] [IsCurveOver L F] [Algebra.EssFiniteType L F]
    (X : Scheme.{0}) (toBase : X ⟶ Spec (CommRingCat.of ↥A))
    [IsIntegral X] [IsProper toBase] [Flat toBase] [LocallyOfFinitePresentation toBase]
    (φ : F ≃+* X.functionField)
    (hφ : ∀ a : ↥A, φ (algebraMap L F (a : L)) = SemistableModel.baseToFunctionField toBase a)
    (x : X) (hx : toBase.base x = closedPoint ↥A) (hxc : ∀ y : X, x ⤳ y → y = x) (hxs : x ∈ toBase.smoothLocus)
    (η : X) (hηx : η ⤳ x) (hne : η ≠ x) (hη : toBase.base η = closedPoint ↥A)
    {Fbar : Type} [Field Fbar] [Algebra (ResidueField ↥A) Fbar]
    (R : RegularProlongation A F Fbar)
    (hR : R.integers.toSubring = SemistableModel.localRing X φ η) :
    let S : Subring F := SemistableModel.localRing X φ x
    (∀ a : ↥A, algebraMap L F (a : L) ∈ S) ∧
    (∀ f : F, f ∈ R.integers → ∃ g h : F, g ∈ S ∧ h ∈ S ∧ h ≠ 0 ∧ h⁻¹ ∈ R.integers ∧ f * h = g) := by
  intro S
  classical

  let θ : ∀ y : X, X.presheaf.stalk y →+* F := fun y =>
    (φ.symm : X.functionField ≃+* F).toRingHom.comp (algebraMap (X.presheaf.stalk y) X.functionField)
  have hθmem : ∀ (y : X) (s : X.presheaf.stalk y), θ y s ∈ SemistableModel.localRing X φ y := fun y s => ⟨s, rfl⟩
  have hθsurj : ∀ (y : X) (f : F), f ∈ SemistableModel.localRing X φ y → ∃ s, θ y s = f := fun y f hf => hf
  have hθinj : ∀ y : X, Function.Injective (θ y) := fun y =>
    φ.symm.injective.comp (IsFractionRing.injective (X.presheaf.stalk y) X.functionField)

  have hθgerm : ∀ (U : X.Opens) (y : X) (hy : y ∈ U) (s : Γ(X, U)),
      θ y ((X.presheaf.germ U y hy).hom s) = φ.symm ((X.germToFunctionField U (h := ⟨⟨y, hy⟩⟩)).hom s) := by
    intro U y hy s
    show φ.symm ((X.presheaf.stalkSpecializes ((genericPoint_spec X).specializes trivial)).hom
      ((X.presheaf.germ U y hy).hom s)) = _
    rw [TopCat.Presheaf.germ_stalkSpecializes_apply]
  refine ⟨?_, ?_⟩
  ·
    intro a
    have h1 : θ x ((X.presheaf.germ ⊤ x trivial).hom (toBase.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of ↥A)).inv.hom a))) =
        algebraMap L F (a : L) := by
      apply φ.injective
      rw [hφ]
      show φ (φ.symm ((X.presheaf.stalkSpecializes ((genericPoint_spec X).specializes trivial)).hom
        ((X.presheaf.germ ⊤ x trivial).hom _))) = _
      rw [RingEquiv.apply_symm_apply, TopCat.Presheaf.germ_stalkSpecializes_apply]
      rfl
    rw [← h1]
    exact hθmem x _
  ·
    intro f hf

    let U : X.Opens := (X.affineCover.f (X.affineCover.idx x)).opensRange
    have hU : IsAffineOpen U := isAffineOpen_opensRange _
    have hxU : x ∈ U := X.affineCover.covers x
    have hηU : η ∈ U := hηx.mem_open U.isOpen hxU

    have hfη : f ∈ SemistableModel.localRing X φ η := by
      rw [← hR]; exact hf
    obtain ⟨sη, hsη⟩ := hθsurj η f hfη

    letI algη : Algebra Γ(X, U) (X.presheaf.stalk η) := TopCat.Presheaf.algebra_section_stalk X.presheaf ⟨η, hηU⟩
    haveI hloc : IsLocalization.AtPrime (X.presheaf.stalk η) (hU.primeIdealOf ⟨η, hηU⟩).asIdeal :=
      hU.isLocalization_stalk ⟨η, hηU⟩
    obtain ⟨⟨b, m⟩, hbm⟩ := IsLocalization.surj (hU.primeIdealOf ⟨η, hηU⟩).asIdeal.primeCompl sη

    have hgermη : ∀ s : Γ(X, U), algebraMap Γ(X, U) (X.presheaf.stalk η) s = (X.presheaf.germ U η hηU).hom s :=
      fun s => rfl
    have hm0 : (m : Γ(X, U)) ≠ 0 := by
      intro h0
      exact m.2 (by rw [h0]; exact Ideal.zero_mem _)
    refine ⟨θ x ((X.presheaf.germ U x hxU).hom b), θ x ((X.presheaf.germ U x hxU).hom m), hθmem x _, hθmem x _, ?_, ?_, ?_⟩
    ·
      intro h0
      apply hm0
      apply germ_injective_of_isIntegral X x hxU
      rw [map_zero]
      exact hθinj x (by rw [h0, map_zero])
    ·
      obtain ⟨v, hv⟩ := isUnit_iff_exists_inv.mp (IsLocalization.map_units (X.presheaf.stalk η) m)
      rw [hgermη] at hv
      have hθx_eq : θ x ((X.presheaf.germ U x hxU).hom m) = θ η ((X.presheaf.germ U η hηU).hom m) := by
        rw [hθgerm, hθgerm]
      have hinv : (θ x ((X.presheaf.germ U x hxU).hom m))⁻¹ = θ η v := by
        rw [hθx_eq]
        apply eq_comm.mp
        apply eq_inv_of_mul_eq_one_right
        rw [← map_mul, hv, map_one]
      rw [hinv]
      show θ η v ∈ R.integers
      have : θ η v ∈ R.integers.toSubring := by rw [hR]; exact hθmem η v
      exact this
    ·
      rw [← hsη]
      have e1 : θ x ((X.presheaf.germ U x hxU).hom m) = θ η ((X.presheaf.germ U η hηU).hom m) := by rw [hθgerm, hθgerm]
      have e2 : θ x ((X.presheaf.germ U x hxU).hom b) = θ η ((X.presheaf.germ U η hηU).hom b) := by rw [hθgerm, hθgerm]
      rw [e1, e2, ← map_mul, ← hgermη, ← hgermη, hbm]
