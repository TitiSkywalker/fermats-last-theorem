import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.SchemeTheoreticallyDominant
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.GroupTheory.IsPerfect
import Mathlib.Order.SuccPred.Tree
import Mathlib
import Definitions.Def_AlgebraicGeometry_RelativeGroupLaw
import Definitions.Def_GoodReductionJacobian_RelativeGroupLawBaseChange
import Definitions.Def_GoodReductionJacobian_RelativeGroupLawKernel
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
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_nsmul_eq_one_of_factor_of_flat_of_genericFibre_iso

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

theorem solution
    {R : Type u} [CommRing R] [IsDomain R]
    (K : Type u) [Field K] [Algebra R K] [IsFractionRing R K]
    {J : Scheme.{u}} {f : J ⟶ Spec (CommRingCat.of R)} [IsSeparated f] (L : RelativeGroupLaw R f) (N : ℕ)
    {BK : Scheme.{u}} {gK : BK ⟶ Spec (CommRingCat.of K)} [IsReduced BK]
    (iK : SchemeHomOver gK (pullback.snd f (specGenericFibreInclusion R K)))
    (hN : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of K)) (x : SchemeHomOver t gK),
      (L.genericFibre K).nsmul t N (NeronModelInfra.schemeHomOverComp x iK) = (L.genericFibre K).one t)
    {E : Scheme.{u}} (ι : E ⟶ J) [Flat (ι ≫ f)]
    (e : SchemeHomOver (pullback.snd (ι ≫ f) (specGenericFibreInclusion R K)) gK) (hiso : IsIso e.1)
    (hecomp : e.1 ≫ iK.1 =
      pullback.map (ι ≫ f) (specGenericFibreInclusion R K) f (specGenericFibreInclusion R K) ι (𝟙 _) (𝟙 _) (Category.comp_id _) (by rw [Category.comp_id, Category.id_comp]))
    {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x : SchemeHomOver t f) (hx : ∃ e₀ : T ⟶ E, e₀ ≫ ι = x.1) :
    L.nsmul t N x = L.one t := by

  have nsmul_coe : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (n : ℕ) (y : SchemeHomOver t f),
      (L.nsmul t n y).1 = y.1 ≫ L.schemeNsmul n := by
    intro T t n y
    have H := L.nsmul_natural f t y.1 y.2 n RelativeGroupLaw.idPoint
    have hy : GoodReductionJacobian.schemeHomOverComp y.1 y.2 RelativeGroupLaw.idPoint = y :=
      Subtype.ext (Category.comp_id _)
    rw [hy] at H
    exact (congrArg Subtype.val H).symm
  have one_coe : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)),
      (L.one t).1 = t ≫ (L.one (𝟙 _)).1 := by
    intro T t
    exact (congrArg Subtype.val (L.one_natural (𝟙 _) t t (Category.comp_id _))).symm
  have nsmul_bc : ∀ {T : Scheme.{u}} (t' : T ⟶ Spec (CommRingCat.of K)) (n : ℕ)
      (x : SchemeHomOver t' (RelativeGroupLaw.baseChangeStr (specGenericFibreInclusion R K) f)),
      RelativeGroupLaw.baseChangePointToBase (specGenericFibreInclusion R K) ((L.genericFibre K).nsmul t' n x) =
        L.nsmul _ n (RelativeGroupLaw.baseChangePointToBase (specGenericFibreInclusion R K) x) := by
    intro T t' n x
    induction n with
    | zero => exact RelativeGroupLaw.baseChangePointToBase_one _ L t'
    | succ n ih =>
        rw [RelativeGroupLaw.nsmul_succ, RelativeGroupLaw.nsmul_succ,
          RelativeGroupLaw.baseChangePointToBase_mul, ih]

  have hNu := hN gK ⟨𝟙 BK, Category.id_comp _⟩
  have hx1 : NeronModelInfra.schemeHomOverComp (⟨𝟙 BK, Category.id_comp _⟩ : SchemeHomOver gK gK) iK = iK :=
    Subtype.ext (Category.id_comp _)
  rw [hx1] at hNu
  have hNu' := congrArg (fun p => (RelativeGroupLaw.baseChangePointToBase (specGenericFibreInclusion R K) p).1) hNu
  simp only [nsmul_bc, RelativeGroupLaw.baseChangePointToBase_one, nsmul_coe,
    RelativeGroupLaw.baseChangePointToBase_coe] at hNu'
  rw [one_coe (gK ≫ specGenericFibreInclusion R K)] at hNu'

  haveI : IsDominant (specGenericFibreInclusion R K) := by
    rw [show specGenericFibreInclusion R K = Spec.map (CommRingCat.ofHom (algebraMap R K)) from rfl,
      isDominant_iff]
    change DenseRange (PrimeSpectrum.comap (algebraMap R K))
    refine (PrimeSpectrum.denseRange_comap_iff_ker_le_nilRadical (algebraMap R K)).mpr ?_
    rw [(RingHom.injective_iff_ker_eq_bot _).mp (IsFractionRing.injective R K)]
    exact bot_le
  haveI : IsSchemeTheoreticallyDominant (specGenericFibreInclusion R K) := IsSchemeTheoreticallyDominant.of_isDominant _
  haveI : IsSchemeTheoreticallyDominant (pullback.fst (ι ≫ f) (specGenericFibreInclusion R K)) := inferInstance
  haveI : IsIso e.1 := hiso
  haveI : IsReduced (pullback (ι ≫ f) (specGenericFibreInclusion R K)) := isReduced_of_isOpenImmersion e.1
  haveI : IsReduced E := IsSchemeTheoreticallyDominant.isReduced (pullback.fst (ι ≫ f) (specGenericFibreInclusion R K))

  have hπ : pullback.fst (ι ≫ f) (specGenericFibreInclusion R K) ≫ ι = e.1 ≫ (iK.1 ≫ pullback.fst f (specGenericFibreInclusion R K)) := by
    rw [← Category.assoc e.1, hecomp, pullback.lift_fst]
  have hπs : pullback.fst (ι ≫ f) (specGenericFibreInclusion R K) ≫ ι ≫ f = e.1 ≫ gK ≫ specGenericFibreInclusion R K := by
    rw [← Category.assoc, hπ, Category.assoc, Category.assoc, pullback.condition, ← Category.assoc iK.1, iK.2]
  have key : ι ≫ L.schemeNsmul N = (ι ≫ f) ≫ (L.one (𝟙 (Spec (CommRingCat.of R)))).1 := by
    refine ext_of_isDominant_of_isSeparated f ?_ (pullback.fst (ι ≫ f) (specGenericFibreInclusion R K)) ?_
    · simp only [Category.assoc, L.schemeNsmul_over]
      rw [(L.one (𝟙 (Spec (CommRingCat.of R)))).2, Category.comp_id]
    · have A : pullback.fst (ι ≫ f) (specGenericFibreInclusion R K) ≫ ι ≫ L.schemeNsmul N =
          e.1 ≫ (gK ≫ specGenericFibreInclusion R K) ≫ (L.one (𝟙 (Spec (CommRingCat.of R)))).1 := by
        rw [← Category.assoc, hπ, Category.assoc, hNu']
      rw [A]
      conv_rhs => rw [← Category.assoc, hπs]
      simp only [Category.assoc]

  obtain ⟨e₀, he₀⟩ := hx
  apply Subtype.ext
  rw [nsmul_coe, one_coe, ← he₀, Category.assoc, key, ← x.2, ← he₀]
  simp only [Category.assoc]
