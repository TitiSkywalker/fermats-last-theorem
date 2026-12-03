import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib
import Definitions.Def_CerednikDrinfeld_QMModuli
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
namespace P2MW.S_AlgebraicGeometry_tendsto_appLE_of_tendsto_appLE_of_isAffineOpen_complex

set_option autoImplicit false

noncomputable section

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian CerednikDrinfeld.QM Filter Topology

namespace SVLocal

variable {Z : Scheme.{0}}

def val (p : Spec (CommRingCat.of ℂ) ⟶ Z) (U : Z.Opens) (s : Γ(Z, U)) : ℂ := by
  classical
  exact if h : ⊤ ≤ p ⁻¹ᵁ U then (Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom (p.appLE U ⊤ h s) else 0

theorem val_of_le (p : Spec (CommRingCat.of ℂ) ⟶ Z) (U : Z.Opens) (s : Γ(Z, U)) (h : ⊤ ≤ p ⁻¹ᵁ U) :
    val p U s = (Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom (p.appLE U ⊤ h s) := by
  classical
  unfold val; rw [dif_pos h]

theorem val_mul (p : Spec (CommRingCat.of ℂ) ⟶ Z) (U : Z.Opens) (s t : Γ(Z, U)) :
    val p U (s * t) = val p U s * val p U t := by
  classical
  unfold val; split_ifs <;> simp

theorem val_pow (p : Spec (CommRingCat.of ℂ) ⟶ Z) (U : Z.Opens) (s : Γ(Z, U)) (m : ℕ) (h : ⊤ ≤ p ⁻¹ᵁ U) :
    val p U (s ^ m) = val p U s ^ m := by
  rw [val_of_le _ _ _ h, val_of_le _ _ _ h, map_pow, map_pow]

theorem val_res (p : Spec (CommRingCat.of ℂ) ⟶ Z) {V W : Z.Opens} (i : V ≤ W) (t : Γ(Z, W))
    (h : ⊤ ≤ p ⁻¹ᵁ V) :
    val p V (Z.presheaf.map (homOfLE i).op t) = val p W t := by
  have hW : ⊤ ≤ p ⁻¹ᵁ W := h.trans (Scheme.Hom.preimage_mono _ i)
  rw [val_of_le _ _ _ h, val_of_le _ _ _ hW,
    ← CommRingCat.comp_apply (Z.presheaf.map (homOfLE i).op) (p.appLE V ⊤ h) t, Scheme.Hom.map_appLE]

theorem top_le_iff (p : Spec (CommRingCat.of ℂ) ⟶ Z) (O : Z.Opens) :
    ⊤ ≤ p ⁻¹ᵁ O ↔ p.base (IsLocalRing.closedPoint ℂ) ∈ O := by
  constructor
  · intro h; exact h (Set.mem_univ (IsLocalRing.closedPoint ℂ))
  · intro h x _
    have hx : x = IsLocalRing.closedPoint ℂ := Subsingleton.elim _ _
    subst hx; exact h

theorem top_le_opens_iff (O : (Spec (CommRingCat.of ℂ)).Opens) :
    ⊤ ≤ O ↔ IsLocalRing.closedPoint ℂ ∈ O := by
  constructor
  · intro hh; exact hh (Set.mem_univ (IsLocalRing.closedPoint ℂ))
  · intro hh x _
    have hx : x = IsLocalRing.closedPoint ℂ := Subsingleton.elim _ _
    subst hx; exact hh

theorem top_le_preimage_basicOpen_iff (p : Spec (CommRingCat.of ℂ) ⟶ Z) (U : Z.Opens)
    (h : ⊤ ≤ p ⁻¹ᵁ U) (r : Γ(Z, U)) :
    ⊤ ≤ p ⁻¹ᵁ Z.basicOpen r ↔ val p U r ≠ 0 := by
  rw [val_of_le _ _ _ h]
  have h1 : (Spec (CommRingCat.of ℂ)).basicOpen (p.appLE U ⊤ h r) = ⊤ ⊓ p ⁻¹ᵁ Z.basicOpen r :=
    Scheme.basicOpen_appLE p ⊤ U h r
  rw [top_inf_eq] at h1
  rw [← h1, top_le_opens_iff, AlgebraicGeometry.basicOpen_eq_of_affine']
  change (IsLocalRing.closedPoint ℂ ∈ PrimeSpectrum.basicOpen _) ↔ _
  rw [PrimeSpectrum.mem_basicOpen]
  change _ ∉ IsLocalRing.maximalIdeal ℂ ↔ _
  rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff, not_not, isUnit_iff_ne_zero]

theorem tendsto_iff_val {p : ℕ → (Spec (CommRingCat.of ℂ) ⟶ Z)} {q : Spec (CommRingCat.of ℂ) ⟶ Z}
    (U : Z.Opens) (n₀ : ℕ) (hp : ∀ n, n₀ ≤ n → ⊤ ≤ (p n) ⁻¹ᵁ U) (hq : ⊤ ≤ q ⁻¹ᵁ U) (s : Γ(Z, U)) :
    Tendsto (fun n : ℕ => if h : n₀ ≤ n then
        (Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom (((p n).appLE U ⊤ (hp n h)) s) else 0)
      atTop (𝓝 ((Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom ((q.appLE U ⊤ hq) s))) ↔
    Tendsto (fun n => val (p n) U s) atTop (𝓝 (val q U s)) := by
  rw [val_of_le _ _ _ hq]
  refine Filter.tendsto_congr' (eventually_atTop.2 ⟨n₀, fun n hn => ?_⟩)
  beta_reduce
  rw [dif_pos hn, val_of_le]

end SVLocal

open SVLocal in
theorem solution
    {X : Scheme.{0}} {f : X ⟶ Spec (CommRingCat.of ℂ)}
    (P : ℕ → SchemeHomOver (𝟙 (Spec (CommRingCat.of ℂ))) f) (Q : SchemeHomOver (𝟙 (Spec (CommRingCat.of ℂ))) f)
    (U₀ : X.Opens) (hU₀ : IsAffineOpen U₀) (hQ₀ : ⊤ ≤ Q.1 ⁻¹ᵁ U₀) (n₀ : ℕ) (hP₀ : ∀ n, n₀ ≤ n → ⊤ ≤ (P n).1 ⁻¹ᵁ U₀)
    (h₀ : ∀ s : Γ(X, U₀),
      Tendsto (fun n : ℕ => if h : n₀ ≤ n then
          (Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom (((P n).1.appLE U₀ ⊤ (hP₀ n h)) s) else 0)
        atTop (𝓝 ((Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom ((Q.1.appLE U₀ ⊤ hQ₀) s)))) :
    ∀ (U : X.Opens), IsAffineOpen U → ∀ (hx : ⊤ ≤ Q.1 ⁻¹ᵁ U),
        ∃ n₀ : ℕ, ∃ hP : ∀ n, n₀ ≤ n → ⊤ ≤ (P n).1 ⁻¹ᵁ U,
          ∀ s : Γ(X, U),
            Tendsto (fun n : ℕ => if h : n₀ ≤ n then
                (Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom (((P n).1.appLE U ⊤ (hP n h)) s) else 0)
              atTop (𝓝 ((Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom ((Q.1.appLE U ⊤ hx) s))) := by
  classical
  intro U hU hx
  let x₀ : X := Q.1.base (IsLocalRing.closedPoint ℂ)
  have hx₀U : x₀ ∈ U := (top_le_iff _ _).1 hx
  have hx₀U₀ : x₀ ∈ U₀ := (top_le_iff _ _).1 hQ₀
  obtain ⟨r, hrU, hx₀r⟩ := hU₀.exists_basicOpen_le ⟨x₀, hx₀U⟩ hx₀U₀

  have hv₀ : ∀ s : Γ(X, U₀), Tendsto (fun n => val (P n).1 U₀ s) atTop (𝓝 (val Q.1 U₀ s)) :=
    fun s => (tendsto_iff_val U₀ n₀ hP₀ hQ₀ s).1 (h₀ s)
  have hQD : ⊤ ≤ Q.1 ⁻¹ᵁ X.basicOpen r := (top_le_iff _ _).2 hx₀r
  have hrQ : val Q.1 U₀ r ≠ 0 := (top_le_preimage_basicOpen_iff Q.1 U₀ hQ₀ r).1 hQD

  obtain ⟨N, hN⟩ := eventually_atTop.1 (((hv₀ r).eventually_ne hrQ).and (eventually_ge_atTop n₀))
  have hPD : ∀ n, N ≤ n → ⊤ ≤ (P n).1 ⁻¹ᵁ X.basicOpen r := fun n hn =>
    (top_le_preimage_basicOpen_iff (P n).1 U₀ (hP₀ n (hN n hn).2) r).2 (hN n hn).1
  have hPU : ∀ n, N ≤ n → ⊤ ≤ (P n).1 ⁻¹ᵁ U := fun n hn =>
    (hPD n hn).trans (Scheme.Hom.preimage_mono _ hrU)
  refine ⟨N, hPU, fun s => ?_⟩
  rw [tendsto_iff_val U N hPU hx s]

  haveI := hU₀.isLocalization_basicOpen r
  let s' : Γ(X, X.basicOpen r) := X.presheaf.map (homOfLE hrU).op s
  obtain ⟨⟨a, ⟨b, hb⟩⟩, hsa⟩ := IsLocalization.surj (Submonoid.powers r) s'
  obtain ⟨m, rfl⟩ := hb

  have key : ∀ (q : Spec (CommRingCat.of ℂ) ⟶ X), ⊤ ≤ q ⁻¹ᵁ X.basicOpen r → ⊤ ≤ q ⁻¹ᵁ U₀ →
      val q U s = val q U₀ a / val q U₀ r ^ m := by
    intro q hqD hqU₀
    have hr0 : val q U₀ r ≠ 0 := (top_le_preimage_basicOpen_iff q U₀ hqU₀ r).1 hqD
    have h1 : val q (X.basicOpen r) s' * val q (X.basicOpen r) (algebraMap Γ(X, U₀) Γ(X, X.basicOpen r) (r ^ m)) =
        val q (X.basicOpen r) (algebraMap Γ(X, U₀) Γ(X, X.basicOpen r) a) := by
      rw [← val_mul, hsa]
    have halg : ∀ b : Γ(X, U₀), algebraMap Γ(X, U₀) Γ(X, X.basicOpen r) b =
        X.presheaf.map (homOfLE (X.basicOpen_le r)).op b := fun b => rfl
    rw [halg, halg, val_res q (X.basicOpen_le r) _ hqD, val_res q (X.basicOpen_le r) _ hqD,
      val_pow _ _ _ _ hqU₀] at h1
    have h2 : val q (X.basicOpen r) s' = val q U s := val_res q hrU s hqD
    rw [h2] at h1
    rw [eq_div_iff (pow_ne_zero m hr0), h1]
  rw [key Q.1 hQD hQ₀]
  have lim := (hv₀ a).div ((hv₀ r).pow m) (pow_ne_zero m hrQ)
  refine lim.congr' (eventually_atTop.2 ⟨N, fun n hn => ?_⟩)
  rw [Pi.div_apply]
  exact (key (P n).1 (hPD n hn) (hP₀ n (hN n hn).2)).symm
