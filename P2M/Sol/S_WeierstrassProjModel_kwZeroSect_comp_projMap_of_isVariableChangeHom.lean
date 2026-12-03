import Mathlib
import Definitions.Def_WeierstrassCurve_ProjModel_GroupLawVocabulary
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
namespace P2MW.S_WeierstrassProjModel_kwZeroSect_comp_projMap_of_isVariableChangeHom

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory WeierstrassProjModel WeierstrassCurve.DrinfeldGlobal HomogeneousLocalization

attribute [local instance] MvPolynomial.gradedAlgebra

noncomputable section

namespace ZSVCAux

section Generic

variable {A T : Type u} [CommRing A] [CommRing T] {σ : Type*} [SetLike σ A] [AddSubgroupClass σ A]
  (𝒜 : ℕ → σ) [GradedRing 𝒜]

def chartEval (e : A →+* T) (f : A) (he : IsUnit (e f)) : Away 𝒜 f →+* T :=
  (IsLocalization.Away.lift f he).comp (algebraMap (Away 𝒜 f) (Localization.Away f))

lemma chartEval_mk (e : A →+* T) {f : A} {d : ℕ} (hf : f ∈ 𝒜 d) (he : IsUnit (e f)) (v : T)
    (hv : e f * v = 1) (n : ℕ) (a : A) (ha : a ∈ 𝒜 (n • d)) :
    chartEval 𝒜 e f he (Away.mk 𝒜 hf n a ha) = e a * v ^ n := by
  simp only [chartEval, RingHom.comp_apply, HomogeneousLocalization.algebraMap_apply, Away.val_mk]
  exact Localization.awayLift_mk e f a v hv n

lemma chartEval_comp_awayMap (e : A →+* T) {f g x : A} {m' : ℕ} (g_deg : g ∈ 𝒜 m') (hx : x = f * g)
    (hef : IsUnit (e f)) (hex : IsUnit (e x)) :
    (chartEval 𝒜 e x hex).comp (awayMap 𝒜 g_deg hx) = chartEval 𝒜 e f hef := by
  apply RingHom.ext
  intro z
  simp only [chartEval, RingHom.comp_apply, HomogeneousLocalization.algebraMap_apply, val_awayMap]
  have key : ∀ h : IsUnit (algebraMap A (Localization.Away x) f),
      (IsLocalization.Away.lift x hex).comp (Localization.awayLift (algebraMap A (Localization.Away x)) f h) =
        IsLocalization.Away.lift f hef := by
    intro h
    apply IsLocalization.ringHom_ext (Submonoid.powers f)
    ext a
    simp only [RingHom.comp_apply, Localization.awayLift, IsLocalization.Away.lift_eq]
  exact RingHom.congr_fun (key _) z.val

end Generic

lemma eval_smul_eq_pow_mul {ι R : Type*} [CommSemiring R] {p : MvPolynomial ι R} {n : ℕ}
    (hp : p.IsHomogeneous n) (c : R) (v : ι → R) :
    MvPolynomial.eval (c • v) p = c ^ n * MvPolynomial.eval v p := by
  classical
  rw [MvPolynomial.eval_eq, MvPolynomial.eval_eq, Finset.mul_sum]
  refine Finset.sum_congr rfl fun d hd => ?_
  have hdeg : ∑ i ∈ d.support, d i = n := by
    have := hp (MvPolynomial.mem_support_iff.mp hd)
    simpa [Finsupp.weight_apply, Finsupp.sum] using this
  simp only [Pi.smul_apply, smul_eq_mul, mul_pow, Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum, hdeg]
  ring

section Model

variable {T : Type u} [CommRing T] (W : WeierstrassCurve T) (C : WeierstrassCurve.VariableChange T)
  (φ : projModelGradingCR W.toProjective →+*ᵍ projModelGradingCR (C • W).toProjective)
  (hvc : IsVariableChangeHom W.toProjective C φ)

abbrev Ycl (V : WeierstrassCurve T) : ProjModelRingCR V.toProjective :=
  Ideal.Quotient.mk (projModelHomogeneousIdealCR V.toProjective).toIdeal (MvPolynomial.X 1 : MvPolynomial (Fin 3) T)

lemma Ycl_mem (V : WeierstrassCurve T) : Ycl V ∈ projModelGradingCR V.toProjective 1 := kw_mk_X1_mem_one_CR T V

lemma kwYChartEval_eq (V : WeierstrassCurve T) :
    kwYChartEval T V = chartEval (projModelGradingCR V.toProjective) (kwYEvalRingHom T V) (Ycl V)
      (kwYEvalRingHom_mk_X1 T V ▸ isUnit_one) := rfl

include hvc in

lemma eval_comp_phi :
    ((kwYEvalRingHom T (C • W)).comp φ.toRingHom).comp
        (Ideal.Quotient.mk (projModelHomogeneousIdealCR W.toProjective).toIdeal) =
      MvPolynomial.eval ![(0 : T), (C.u : T) ^ 3, 0] := by
  obtain ⟨hC, h0, h1, h2⟩ := hvc
  apply MvPolynomial.ringHom_ext
  · intro t
    change kwYEvalRingHom T (C • W) (φ (cls W.toProjective (MvPolynomial.C t))) = _
    rw [hC t]
    change MvPolynomial.eval ![(0 : T), 1, 0] (MvPolynomial.C t) = _
    simp
  · intro i
    fin_cases i
    · change kwYEvalRingHom T (C • W) (φ (cls W.toProjective (MvPolynomial.X 0))) = _
      rw [h0]
      change MvPolynomial.eval ![(0 : T), 1, 0] _ = _
      simp
    · change kwYEvalRingHom T (C • W) (φ (cls W.toProjective (MvPolynomial.X 1))) = _
      rw [h1]
      change MvPolynomial.eval ![(0 : T), 1, 0] _ = _
      simp
    · change kwYEvalRingHom T (C • W) (φ (cls W.toProjective (MvPolynomial.X 2))) = _
      rw [h2]
      change MvPolynomial.eval ![(0 : T), 1, 0] _ = _
      simp

include hvc in
lemma ev'_phi_Y : kwYEvalRingHom T (C • W) (φ (Ycl W)) = (C.u : T) ^ 3 := by
  have := RingHom.congr_fun (eval_comp_phi W C φ hvc) (MvPolynomial.X 1)
  simp at this
  exact this

include hvc in
lemma isUnit_ev'_phi_Y : IsUnit (kwYEvalRingHom T (C • W) (φ (Ycl W))) := by
  rw [ev'_phi_Y W C φ hvc]; exact (Units.isUnit C.u).pow 3

include hvc in

lemma chartEval_comp_awayMapPhi :
    (chartEval (projModelGradingCR (C • W).toProjective) (kwYEvalRingHom T (C • W)) (φ (Ycl W))
        (isUnit_ev'_phi_Y W C φ hvc)).comp (Away.map φ (Ycl W)) =
      kwYChartEval T W := by
  rw [kwYChartEval_eq]
  apply RingHom.ext
  intro z
  obtain ⟨n, a, ha, rfl⟩ := Away.mk_surjective (projModelGradingCR W.toProjective) (Ycl_mem W) z
  obtain ⟨p, hp, rfl⟩ := (HomogeneousIdealQuotientGrading.mem_quotGradingSubmodule_iff _ _).mp ha
  have hp' : p.IsHomogeneous n := by simpa using (MvPolynomial.mem_homogeneousSubmodule _ _).mp hp
  have hu : (C.u : T) * ↑C.u⁻¹ = 1 := Units.mul_inv C.u
  have hw : kwYEvalRingHom T (C • W) (φ (Ycl W)) * (↑C.u⁻¹ : T) ^ 3 = 1 := by
    rw [ev'_phi_Y W C φ hvc, ← mul_pow, hu, one_pow]
  have hv : kwYEvalRingHom T W (Ycl W) * 1 = 1 := by rw [mul_one]; exact kwYEvalRingHom_mk_X1 T W
  rw [RingHom.comp_apply, Away.map_mk,
    chartEval_mk _ _ _ _ _ hw, chartEval_mk _ _ _ _ _ hv]

  have hL : kwYEvalRingHom T (C • W) (φ (Ideal.Quotient.mk _ p)) = MvPolynomial.eval ![(0 : T), (C.u : T) ^ 3, 0] p :=
    RingHom.congr_fun (eval_comp_phi W C φ hvc) p
  have hR : kwYEvalRingHom T W (Ideal.Quotient.mk _ p) = MvPolynomial.eval ![(0 : T), 1, 0] p := rfl
  have hvec : (![(0 : T), (C.u : T) ^ 3, 0] : Fin 3 → T) = ((C.u : T) ^ 3) • ![(0 : T), 1, 0] := by
    ext i; fin_cases i <;> simp
  rw [show (φ : ProjModelRingCR W.toProjective → ProjModelRingCR (C • W).toProjective) = φ.toRingHom from rfl] at *
  rw [hL, hR, hvec, eval_smul_eq_pow_mul hp', one_pow, mul_one]
  have h3 : (((C.u : T) ^ 3) ^ n) * (((↑C.u⁻¹ : T) ^ 3) ^ n) = 1 := by
    rw [← mul_pow, ← mul_pow, hu, one_pow, one_pow]
  linear_combination (MvPolynomial.eval ![(0 : T), 1, 0] p) * h3

end Model

end ZSVCAux

open ZSVCAux in
set_option maxHeartbeats 3200000 in
theorem solution
    {T : Type u} [CommRing T] (W : WeierstrassCurve T) (C : WeierstrassCurve.VariableChange T)
    (φ : projModelGradingCR W.toProjective →+*ᵍ projModelGradingCR (C • W).toProjective)
    (hφ : HomogeneousIdeal.irrelevant (projModelGradingCR (C • W).toProjective) ≤
      (HomogeneousIdeal.irrelevant (projModelGradingCR W.toProjective)).map φ)
    (hvc : IsVariableChangeHom W.toProjective C φ) :
    (kwZeroSect T (C • W)).1 ≫ Proj.map φ hφ = (kwZeroSect T W).1 := by

  have hY : Ycl W ∈ projModelGradingCR W.toProjective 1 := Ycl_mem W
  have hY' : Ycl (C • W) ∈ projModelGradingCR (C • W).toProjective 1 := Ycl_mem (C • W)
  have hφY : φ (Ycl W) ∈ projModelGradingCR (C • W).toProjective 1 := φ.map_mem hY
  have hx : Ycl (C • W) * φ (Ycl W) = Ycl (C • W) * φ (Ycl W) := rfl
  have hx2 : Ycl (C • W) * φ (Ycl W) = φ (Ycl W) * Ycl (C • W) := mul_comm _ _
  have hev'Y : IsUnit (kwYEvalRingHom T (C • W) (Ycl (C • W))) := kwYEvalRingHom_mk_X1 T (C • W) ▸ isUnit_one
  have hev'φY : IsUnit (kwYEvalRingHom T (C • W) (φ (Ycl W))) := isUnit_ev'_phi_Y W C φ hvc
  have hex : IsUnit (kwYEvalRingHom T (C • W) (Ycl (C • W) * φ (Ycl W))) := by
    rw [map_mul]; exact hev'Y.mul hev'φY

  have eq1 : Spec.map (CommRingCat.ofHom (kwYChartEval T (C • W))) ≫
      Proj.awayι (projModelGradingCR (C • W).toProjective) (Ycl (C • W)) hY' one_pos =
      Spec.map (CommRingCat.ofHom (chartEval (projModelGradingCR (C • W).toProjective)
        (kwYEvalRingHom T (C • W)) _ hex)) ≫
      Proj.awayι (projModelGradingCR (C • W).toProjective) (Ycl (C • W) * φ (Ycl W))
        (SetLike.mul_mem_graded hY' hφY) (one_pos.trans_le (Nat.le_add_right 1 1)) := by
    rw [kwYChartEval_eq, ← chartEval_comp_awayMap (projModelGradingCR (C • W).toProjective)
      (kwYEvalRingHom T (C • W)) hφY hx hev'Y hex, CommRingCat.ofHom_comp, Spec.map_comp, Category.assoc,
      Proj.SpecMap_awayMap_awayι]

  have eq2 : Proj.awayι (projModelGradingCR (C • W).toProjective) (Ycl (C • W) * φ (Ycl W))
        (SetLike.mul_mem_graded hY' hφY) (one_pos.trans_le (Nat.le_add_right 1 1)) ≫ Proj.map φ hφ =
      Spec.map (CommRingCat.ofHom (awayMap (projModelGradingCR (C • W).toProjective) hY' hx2)) ≫
        Spec.map (CommRingCat.ofHom (Away.map φ (Ycl W))) ≫
        Proj.awayι (projModelGradingCR W.toProjective) (Ycl W) hY one_pos := by
    rw [← Proj.awayι_comp_map φ hφ one_pos (Ycl W) hY, ← Category.assoc,
      Proj.SpecMap_awayMap_awayι]

  change (Spec.map (CommRingCat.ofHom (kwYChartEval T (C • W))) ≫
      Proj.awayι (projModelGradingCR (C • W).toProjective) (Ycl (C • W)) hY' one_pos) ≫ Proj.map φ hφ =
    Spec.map (CommRingCat.ofHom (kwYChartEval T W)) ≫
      Proj.awayι (projModelGradingCR W.toProjective) (Ycl W) hY one_pos
  rw [eq1, Category.assoc, eq2, ← Spec.map_comp_assoc, ← Spec.map_comp_assoc, ← CommRingCat.ofHom_comp,
    ← CommRingCat.ofHom_comp, chartEval_comp_awayMap _ _ hY' hx2 hev'φY hex,
    chartEval_comp_awayMapPhi W C φ hvc]

end
