import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Tactic.ENatToNat
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib
import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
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
namespace P2MW.S_AlgebraicGeometry_IsAffineOpen_isOpen_and_exists_differentiableOn_appLE_of_forall_section

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry NeronModelInfra Topology

namespace AnLocal

theorem top_le_preimage_iff {Y : Scheme.{0}} (q : Spec (CommRingCat.of ℂ) ⟶ Y) (U : Y.Opens) :
    ⊤ ≤ q ⁻¹ᵁ U ↔ q.base (IsLocalRing.closedPoint ℂ) ∈ U := by
  constructor
  · intro h
    exact h (Set.mem_univ (IsLocalRing.closedPoint ℂ))
  · intro h p _
    have hp : p = IsLocalRing.closedPoint ℂ := Subsingleton.elim _ _
    subst hp
    exact h

theorem val_map {G : Scheme.{0}} (p : Spec (CommRingCat.of ℂ) ⟶ G) {U U' : G.Opens} (hle : U ≤ U')
    (h : ⊤ ≤ p ⁻¹ᵁ U) (h' : ⊤ ≤ p ⁻¹ᵁ U') (s : Γ(G, U')) :
    (Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom ((p.appLE U ⊤ h) (G.presheaf.map (homOfLE hle).op s)) =
      (Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom ((p.appLE U' ⊤ h') s) := by
  congr 1
  rw [← CommRingCat.comp_apply, Scheme.Hom.map_appLE]

theorem top_le_preimage_basicOpen_iff {X : Scheme.{0}} (p : Spec (CommRingCat.of ℂ) ⟶ X) {U : X.Opens}
    (hp : ⊤ ≤ p ⁻¹ᵁ U) (b : Γ(X, U)) :
    ⊤ ≤ p ⁻¹ᵁ (X.basicOpen b) ↔ (Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom ((p.appLE U ⊤ hp) b) ≠ 0 := by
  have h1 : p ⁻¹ᵁ (X.basicOpen b) = (Spec (CommRingCat.of ℂ)).basicOpen (p.appLE U ⊤ hp b) := by
    rw [Scheme.preimage_basicOpen, Scheme.Hom.appLE, CommRingCat.comp_apply, Scheme.basicOpen_res]
    simp
  rw [h1, basicOpen_eq_of_affine']
  constructor
  · intro h
    have hm : IsLocalRing.closedPoint ℂ ∈ PrimeSpectrum.basicOpen
        ((Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom ((p.appLE U ⊤ hp) b)) := h (Set.mem_univ _)
    rw [PrimeSpectrum.mem_basicOpen] at hm
    change _ ∉ IsLocalRing.maximalIdeal ℂ at hm
    rwa [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff, not_not, isUnit_iff_ne_zero] at hm
  · intro h x _
    have hx : x = IsLocalRing.closedPoint ℂ := Subsingleton.elim _ _
    subst hx
    have goal : IsLocalRing.closedPoint ℂ ∈ PrimeSpectrum.basicOpen
        ((Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom ((p.appLE U ⊤ hp) b)) := by
      rw [PrimeSpectrum.mem_basicOpen]
      change _ ∉ IsLocalRing.maximalIdeal ℂ
      rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff, not_not, isUnit_iff_ne_zero]
      exact h
    exact goal

end AnLocal

open AnLocal in
theorem solution
    {X : Scheme.{0}} (πX : X ⟶ Spec (CommRingCat.of ℂ)) (U : X.Opens) (hU : IsAffineOpen U)
    {E : Type} [NormedAddCommGroup E] [NormedSpace ℂ E]
    (B : Set E) (hB : IsOpen B) (ψ : E → SchemeHomOver (𝟙 (Spec (CommRingCat.of ℂ))) πX)
    (hψU : ∀ v ∈ B, ⊤ ≤ (ψ v).1 ⁻¹ᵁ U)
    (hAN : ∀ s : Γ(X, U), ∃ F : E → ℂ, DifferentiableOn ℂ F B ∧
      ∀ (v : E) (hv : v ∈ B), F v = (Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom (((ψ v).1.appLE U ⊤ (hψU v hv)) s))
    (V : X.Opens) (φ : Γ(X, V)) :
    IsOpen {v : E | v ∈ B ∧ ⊤ ≤ (ψ v).1 ⁻¹ᵁ V} ∧
      ∃ F : E → ℂ, DifferentiableOn ℂ F {v : E | v ∈ B ∧ ⊤ ≤ (ψ v).1 ⁻¹ᵁ V} ∧
        ∀ (v : E) (h : ⊤ ≤ (ψ v).1 ⁻¹ᵁ V), v ∈ B →
          F v = (Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom (((ψ v).1.appLE V ⊤ h) φ) := by
  classical
  set S : Set E := {v : E | v ∈ B ∧ ⊤ ≤ (ψ v).1 ⁻¹ᵁ V} with hS
  choose Fa hFa hFaval using hAN

  have hloc : ∀ v₀ ∈ S, ∃ (b a : Γ(X, U)) (k : ℕ), X.basicOpen b ≤ V ∧ Fa b v₀ ≠ 0 ∧
      ∀ v ∈ B, Fa b v ≠ 0 → ∃ hv : ⊤ ≤ (ψ v).1 ⁻¹ᵁ V,
        (Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom (((ψ v).1.appLE V ⊤ hv) φ) * (Fa b v) ^ k = Fa a v := by
    rintro v₀ ⟨hv₀B, hv₀⟩
    set x₀ : X := (ψ v₀).1.base (IsLocalRing.closedPoint ℂ) with hx₀
    have hx₀V : x₀ ∈ V := (top_le_preimage_iff _ _).1 hv₀
    have hx₀U : x₀ ∈ U := (top_le_preimage_iff _ _).1 (hψU v₀ hv₀B)
    obtain ⟨b, hbV, hx₀b⟩ := hU.exists_basicOpen_le ⟨x₀, hx₀V⟩ hx₀U
    have hb0 : Fa b v₀ ≠ 0 := by
      rw [hFaval b v₀ hv₀B]
      exact (top_le_preimage_basicOpen_iff _ (hψU v₀ hv₀B) b).1 ((top_le_preimage_iff _ _).2 hx₀b)
    haveI := hU.isLocalization_basicOpen b
    obtain ⟨⟨a, ⟨bk, k, rfl⟩⟩, hak⟩ := IsLocalization.surj (Submonoid.powers b) (X.presheaf.map (homOfLE hbV).op φ)
    refine ⟨b, a, k, hbV, hb0, fun v hvB hvb => ?_⟩
    have hvb' : ⊤ ≤ (ψ v).1 ⁻¹ᵁ (X.basicOpen b) := by
      rw [top_le_preimage_basicOpen_iff _ (hψU v hvB) b, ← hFaval b v hvB]; exact hvb
    have hvV : ⊤ ≤ (ψ v).1 ⁻¹ᵁ V := (top_le_preimage_iff _ _).2 (hbV ((top_le_preimage_iff _ _).1 hvb'))
    refine ⟨hvV, ?_⟩
    have hev := congrArg (fun t => (Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom (((ψ v).1.appLE (X.basicOpen b) ⊤ hvb') t)) hak
    simp only [map_mul, map_pow] at hev
    have halg : ∀ r : Γ(X, U), algebraMap _ (X.presheaf.obj (Opposite.op (X.basicOpen b))) r =
        X.presheaf.map (homOfLE (X.basicOpen_le b)).op r := fun r => rfl
    rw [halg, halg, val_map _ hbV hvb' hvV, val_map _ (X.basicOpen_le b) hvb' (hψU v hvB),
      val_map _ (X.basicOpen_le b) hvb' (hψU v hvB), ← hFaval b v hvB, ← hFaval a v hvB] at hev
    exact hev
  have hopen_nb : ∀ b : Γ(X, U), IsOpen {v | v ∈ B ∧ Fa b v ≠ 0} := by
    intro b
    have : {v | v ∈ B ∧ Fa b v ≠ 0} = B ∩ (fun v => Fa b v) ⁻¹' {z | z ≠ 0} := by ext v; simp
    rw [this]; exact (hFa b).continuousOn.isOpen_inter_preimage hB isOpen_ne
  constructor
  · rw [isOpen_iff_mem_nhds]
    intro v₀ hv₀
    obtain ⟨b, a, k, hbV, hb0, hval⟩ := hloc v₀ hv₀
    refine Filter.mem_of_superset ((hopen_nb b).mem_nhds ⟨hv₀.1, hb0⟩) ?_
    rintro v ⟨hvB, hvb⟩
    exact ⟨hvB, (hval v hvB hvb).1⟩
  · refine ⟨fun v => if h : v ∈ B ∧ ⊤ ≤ (ψ v).1 ⁻¹ᵁ V then (Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom (((ψ v).1.appLE V ⊤ h.2) φ) else 0, ?_, ?_⟩
    · intro v₀ hv₀
      obtain ⟨b, a, k, hbV, hb0, hval⟩ := hloc v₀ hv₀
      have hnb : ∀ᶠ v in 𝓝 v₀, v ∈ B ∧ Fa b v ≠ 0 := (hopen_nb b).mem_nhds ⟨hv₀.1, hb0⟩
      have heq : ∀ᶠ v in 𝓝 v₀, (fun v => if h : v ∈ B ∧ ⊤ ≤ (ψ v).1 ⁻¹ᵁ V then (Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom (((ψ v).1.appLE V ⊤ h.2) φ) else 0) v =
          Fa a v / Fa b v ^ k := by
        filter_upwards [hnb] with v hv
        obtain ⟨hvB, hvb⟩ := hv
        obtain ⟨hvV, hv'⟩ := hval v hvB hvb
        rw [dif_pos ⟨hvB, hvV⟩, eq_div_iff (pow_ne_zero _ hvb)]
        exact hv'
      have hdiff : DifferentiableAt ℂ (fun v => Fa a v / Fa b v ^ k) v₀ := by
        have hBn : B ∈ 𝓝 v₀ := hB.mem_nhds hv₀.1
        have hfun : (fun v => Fa a v / Fa b v ^ k) = fun v => Fa a v * (Fa b v ^ k)⁻¹ := by
          funext v; rw [div_eq_mul_inv]
        have hpow : DifferentiableAt ℂ (fun v => Fa b v ^ k) v₀ := by
          have := ((hFa b).differentiableAt hBn).pow k
          simpa only [Pi.pow_def] using this
        rw [hfun]
        exact ((hFa a).differentiableAt hBn).mul (hpow.inv (pow_ne_zero _ hb0))
      exact (hdiff.congr_of_eventuallyEq heq).differentiableWithinAt
    · intro v h hvB
      beta_reduce
      rw [dif_pos ⟨hvB, h⟩]
