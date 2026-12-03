import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Topology.Algebra.Group.Matrix
import Mathlib
import Definitions.Def_AutomorphicForm_SmoothAutomorphicFnAt
import Definitions.Def_AutomorphicForm_FnTwist
import Definitions.Def_HeckeCharacter_FiniteOrder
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
namespace P2MW.S_AutomorphicForm_isSmoothCuspAutomorphicFnAt_twistedCentralChar_fnTwist_productionPinsOf

set_option autoImplicit false

open MeasureTheory NumberField IsDedekindDomain
open AutomorphicForm FLT.SmoothVectors

noncomputable section

namespace P2mS28CA

variable (F : Type) [Field F] [NumberField F]

theorem det_unipotentGL2 (q : AdeleRing (𝓞 F) F) :
    Matrix.GeneralLinearGroup.det (unipotentGL2 q) = 1 := by
  apply Units.ext
  rw [Matrix.GeneralLinearGroup.val_det_apply, Units.val_one, unipotentGL2_coe,
    Matrix.det_fin_two_of]
  ring

theorem chiDet_unipotent_mul (η : (AdeleRing (𝓞 F) F)ˣ →* ℂˣ)
    (q : AdeleRing (𝓞 F) F) (g : AdelicGL2 (𝓞 F) F) :
    chiDet (𝓞 F) F η (unipotentGL2 q * g) = chiDet (𝓞 F) F η g := by
  show ((η (Matrix.GeneralLinearGroup.det (unipotentGL2 q * g)) : ℂˣ) : ℂ) = _
  rw [map_mul, det_unipotentGL2, one_mul]
  rfl

theorem isCuspidalFn_fnTwist (η : (AdeleRing (𝓞 F) F)ˣ →* ℂˣ)
    {nS : MeasurableSpace (AdeleRing (𝓞 F) F)} (ν : Measure (AdeleRing (𝓞 F) F))
    {φ : AdelicGL2 (𝓞 F) F → ℂ}
    (hφ : @IsCuspidalFn _ nS _ _ ν unipotentGL2 φ) :
    @IsCuspidalFn _ nS _ _ ν unipotentGL2 (fnTwist F η φ) := by
  intro g
  have hpt : ∀ q : AdeleRing (𝓞 F) F,
      constantTermIntegrand unipotentGL2 (fnTwist F η φ) g q
        = chiDet (𝓞 F) F η g * constantTermIntegrand unipotentGL2 φ g q := by
    intro q
    unfold constantTermIntegrand
    show chiDet (𝓞 F) F η (unipotentGL2 q * g) * φ (unipotentGL2 q * g) = _
    rw [chiDet_unipotent_mul]
  unfold constantTerm
  calc ∫ q, constantTermIntegrand unipotentGL2 (fnTwist F η φ) g q ∂ν
      = ∫ q, chiDet (𝓞 F) F η g * constantTermIntegrand unipotentGL2 φ g q ∂ν := by
        exact integral_congr_ae (Filter.Eventually.of_forall hpt)
    _ = chiDet (𝓞 F) F η g * ∫ q, constantTermIntegrand unipotentGL2 φ g q ∂ν :=
        integral_const_mul _ _
    _ = 0 := by rw [show (∫ q, constantTermIntegrand unipotentGL2 φ g q ∂ν) = 0 from hφ g, mul_zero]

theorem continuous_chiDet {η : (AdeleRing (𝓞 F) F)ˣ →* ℂˣ} (hcont : Continuous η) :
    Continuous (chiDet (𝓞 F) F η) :=
  Units.continuous_val.comp (hcont.comp Matrix.GeneralLinearGroup.continuous_det)

theorem isOpen_ker_of_isOfFinOrder {G : Type*} [Group G] [TopologicalSpace G] (η : G →* ℂˣ)
    (hc : Continuous η) (ho : IsOfFinOrder η) : IsOpen (η.ker : Set G) := by
  obtain ⟨n, hn, hηn⟩ := (isOfFinOrder_iff_pow_eq_one).mp ho

  set R : Set ℂˣ := {z | (z : ℂ) ∈ Polynomial.nthRoots n (1 : ℂ)} with hR
  have hRfin : R.Finite :=
    Set.Finite.preimage (Units.val_injective.injOn) (Polynomial.nthRoots n (1 : ℂ)).finite_toSet
  have hval : ∀ x, η x ∈ R := fun x => by
    rw [hR, Set.mem_setOf_eq, Polynomial.mem_nthRoots hn, ← Units.val_pow_eq_pow_val, ← MonoidHom.pow_apply, hηn,
      MonoidHom.one_apply, Units.val_one]
  have hfin : Set.Finite (R \ {1}) := hRfin.subset Set.diff_subset
  have hcompl : (η.ker : Set G)ᶜ = η ⁻¹' (R \ {1}) := by
    ext x
    simp only [Set.mem_compl_iff, SetLike.mem_coe, MonoidHom.mem_ker, Set.mem_preimage, Set.mem_diff,
      Set.mem_singleton_iff]
    exact ⟨fun h => ⟨hval x, h⟩, fun h => h.2⟩
  rw [← isClosed_compl_iff, hcompl]
  exact (hfin.isClosed).preimage hc

theorem isKfSmooth_chiDet {η : (AdeleRing (𝓞 F) F)ˣ →* ℂˣ} (hc : Continuous η) (ho : IsOfFinOrder η) :
    IsKfSmooth F (chiDet (𝓞 F) F η) := by
  rw [isKfSmooth_iff, isSmoothVector_iff_exists_isOpen_subgroup]
  refine ⟨(η.comp Matrix.GeneralLinearGroup.det).ker.comap (finiteAdelicGL2Subgroup F).subtype, ?_, fun u hu => ?_⟩
  · have hopen := isOpen_ker_of_isOfFinOrder
      (η.comp (Matrix.GeneralLinearGroup.det : AdelicGL2 (𝓞 F) F →* (AdeleRing (𝓞 F) F)ˣ))
      (hc.comp Matrix.GeneralLinearGroup.continuous_det) (by
        obtain ⟨n, hn, hηn⟩ := (isOfFinOrder_iff_pow_eq_one).mp ho
        refine (isOfFinOrder_iff_pow_eq_one).mpr ⟨n, hn, ?_⟩
        ext x
        rw [MonoidHom.pow_apply, MonoidHom.comp_apply, ← MonoidHom.pow_apply, hηn, MonoidHom.one_apply,
          MonoidHom.one_apply])
    exact hopen.preimage continuous_subtype_val
  · refine RightTranslationFn.ext fun g => ?_
    rw [Subgroup.smul_def, RightTranslationFn.toFun_smul]
    show chiDet (𝓞 F) F η (g * (u : AdelicGL2 (𝓞 F) F)) = chiDet (𝓞 F) F η g
    have hu' : η (Matrix.GeneralLinearGroup.det (u : AdelicGL2 (𝓞 F) F)) = 1 :=
      Subgroup.mem_comap.mp hu
    unfold chiDet
    rw [map_mul, map_mul, hu', mul_one]

theorem norm_chiDet_eq_one {η : (AdeleRing (𝓞 F) F)ˣ →* ℂˣ} (ho : IsOfFinOrder η) (g : AdelicGL2 (𝓞 F) F) :
    ‖chiDet (𝓞 F) F η g‖ = 1 := by
  obtain ⟨n, hn, hηn⟩ := (isOfFinOrder_iff_pow_eq_one).mp ho
  have h : (chiDet (𝓞 F) F η g) ^ n = 1 := by
    unfold chiDet
    rw [← Units.val_pow_eq_pow_val, ← MonoidHom.pow_apply, hηn, MonoidHom.one_apply, Units.val_one]
  exact Complex.norm_eq_one_of_pow_eq_one h hn.ne'

end P2mS28CA

end

open P2mS28CA in
theorem solution
    (F : Type) [Field F] [NumberField F]
    (D : Set (AdelicGL2 (𝓞 F) F)) (U : Ideal (𝓞 F) → Subgroup (AdelicGL2 (𝓞 F) F))
    (gen : HeightOneSpectrum (𝓞 F) → AdelicGL2 (𝓞 F) F) (B : Set (AdeleRing (𝓞 F) F))
    (ξ : (productionPinsOf F D U gen B).Z →* ℂˣ)
    (η : (AdeleRing (𝓞 F) F)ˣ →* ℂˣ) (hη : HeckeCharacter.IsFiniteOrderHeckeChar F η)
    (φ : AdelicGL2 (𝓞 F) F → ℂ) (hφ : IsSmoothCuspAutomorphicFnAt F (productionPinsOf F D U gen B) ξ φ) :
    IsSmoothCuspAutomorphicFnAt F (productionPinsOf F D U gen B) (twistedCentralChar F _ ξ η) (fnTwist F η φ) := by
  obtain ⟨⟨haut, hcusp⟩, hkf⟩ := hφ
  refine ⟨⟨?_, ?_⟩, isKfSmooth_fnTwist F η (isKfSmooth_chiDet F hη.continuous hη.isOfFinOrder) hkf⟩
  ·
    letI : MeasurableSpace (AdelicGL2 (𝓞 F) F) := (productionPinsOf F D U gen B).mS
    haveI : BorelSpace (AdelicGL2 (𝓞 F) F) := AdelicHaar.borelSpace_glBorel (Fin 2) (𝓞 F) F
    have h := (lsXiMemberAt_iff (𝓞 F) F (productionPinsOf F D U gen B).μ (productionPinsOf F D U gen B).Z ξ
      (productionPinsOf F D U gen B).D φ).mp haut
    refine (lsXiMemberAt_iff (𝓞 F) F (productionPinsOf F D U gen B).μ (productionPinsOf F D U gen B).Z _
      (productionPinsOf F D U gen B).D (fnTwist F η φ)).mpr ⟨isLsXiFunction_fnTwist F η hη.isIdeleClassChar h.1, ?_⟩
    refine MemLp.of_le h.2 ?_ (Filter.Eventually.of_forall fun x => ?_)
    · exact ((continuous_chiDet F hη.continuous).aestronglyMeasurable).mul h.2.aestronglyMeasurable
    · rw [fnTwist_apply, norm_mul, norm_chiDet_eq_one F hη.isOfFinOrder, one_mul]
  · exact isCuspidalFn_fnTwist F η _ hcusp
