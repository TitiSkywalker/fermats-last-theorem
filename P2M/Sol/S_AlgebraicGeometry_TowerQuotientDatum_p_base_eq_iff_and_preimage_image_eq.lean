import Definitions.Def_AlgebraicGeometry_TowerQuotientDatum
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Data.FinEnum
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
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
namespace P2MW.S_AlgebraicGeometry_TowerQuotientDatum_p_base_eq_iff_and_preimage_image_eq

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem G4.exists_point_through {X Y : Scheme.{0}} (p : X ⟶ Y) [IsIntegralHom p]
    (k : Type) [Field k] [IsAlgClosed k] (y : Spec (CommRingCat.of k) ⟶ Y)
    (x : X) (hx : p.base x ∈ Set.range y.base) :
    ∃ xt : Spec (CommRingCat.of k) ⟶ X, xt ≫ p = y ∧ ∀ s : Spec (CommRingCat.of k), xt.base s = x := by
  classical
  let F := pullback p y
  let snd : F ⟶ Spec (CommRingCat.of k) := pullback.snd p y
  haveI : IsIntegralHom snd := inferInstance
  haveI : IsAffine F := isAffine_of_isAffineHom snd

  have hm : x ∈ Set.range (pullback.fst p y).base := by
    rw [Scheme.Pullback.range_fst]; exact hx
  obtain ⟨m, hm⟩ := hm

  let eK := Scheme.ΓSpecIso (CommRingCat.of k)
  let φ : k →+* Γ(F, ⊤) := snd.appTop.hom.comp eK.inv.hom
  letI alg : Algebra k Γ(F, ⊤) := φ.toAlgebra
  have hφint : φ.IsIntegral := by
    have h1 : snd.appTop.hom.IsIntegral := IsIntegralHom.isIntegral_app snd ⊤ (isAffineOpen_top _)
    have h2 : (eK.inv.hom).IsIntegral :=
      RingHom.isIntegral_of_surjective _ eK.symm.commRingCatIsoToRingEquiv.surjective
    exact RingHom.IsIntegral.trans _ _ h2 h1
  haveI : Algebra.IsIntegral k Γ(F, ⊤) := ⟨fun b => hφint b⟩

  let 𝔭 : Ideal Γ(F, ⊤) := (F.isoSpec.hom.base m).asIdeal
  haveI h𝔭 : 𝔭.IsPrime := (F.isoSpec.hom.base m).isPrime
  haveI : IsDomain (Γ(F, ⊤) ⧸ 𝔭) := Ideal.Quotient.isDomain 𝔭
  haveI : Algebra.IsIntegral k (Γ(F, ⊤) ⧸ 𝔭) :=
    Algebra.IsIntegral.of_surjective (Ideal.Quotient.mkₐ k 𝔭) (Ideal.Quotient.mkₐ_surjective k 𝔭)
  haveI : Algebra.IsAlgebraic k (Γ(F, ⊤) ⧸ 𝔭) := Algebra.IsIntegral.isAlgebraic
  let ψ : (Γ(F, ⊤) ⧸ 𝔭) →ₐ[k] k := IsAlgClosed.lift
  let θ : Γ(F, ⊤) →ₐ[k] k := ψ.comp (Ideal.Quotient.mkₐ k 𝔭)

  have h𝔭max : 𝔭.IsMaximal := by
    refine Ideal.isMaximal_of_isIntegral_of_isMaximal_comap (R := k) 𝔭 ?_
    rcases Ideal.eq_bot_or_top (𝔭.comap (algebraMap k Γ(F, ⊤))) with h | h
    · rw [h]; exact Ideal.bot_isMaximal
    · exact absurd h (Ideal.comap_ne_top _ h𝔭.ne_top)
  have hker : RingHom.ker θ.toRingHom = 𝔭 := by
    symm
    refine h𝔭max.eq_of_le (RingHom.ker_ne_top _) (fun b hb => ?_)
    rw [RingHom.mem_ker]
    change ψ (Ideal.Quotient.mk 𝔭 b) = 0
    rw [Ideal.Quotient.eq_zero_iff_mem.2 hb, map_zero]

  let σ : Spec (CommRingCat.of k) ⟶ F := Spec.map (CommRingCat.ofHom θ.toRingHom) ≫ F.isoSpec.inv
  have hσ : σ ≫ snd = 𝟙 _ := by
    have hnat : F.isoSpec.inv ≫ snd = Spec.map snd.appTop ≫ (Spec (CommRingCat.of k)).isoSpec.inv :=
      (Scheme.isoSpec_inv_naturality snd).symm
    simp only [σ, Category.assoc, hnat, Scheme.isoSpec_Spec_inv, ← Spec.map_comp]
    have : eK.inv ≫ snd.appTop ≫ CommRingCat.ofHom θ.toRingHom = 𝟙 _ := by
      ext c
      exact θ.commutes c
    rw [this, Spec.map_id]
  have hσm : ∀ s : Spec (CommRingCat.of k), σ.base s = m := by
    intro s
    have h1 : (Spec.map (CommRingCat.ofHom θ.toRingHom)).base s = F.isoSpec.hom.base m := by
      apply PrimeSpectrum.ext
      change Ideal.comap θ.toRingHom s.asIdeal = 𝔭
      have hs : s.asIdeal = ⊥ := Ideal.eq_bot_of_prime s.asIdeal
      rw [hs, ← RingHom.ker_eq_comap_bot, hker]
    change F.isoSpec.inv.base ((Spec.map (CommRingCat.ofHom θ.toRingHom)).base s) = m
    rw [h1, ← Scheme.Hom.comp_apply, Iso.hom_inv_id]
    rfl
  refine ⟨σ ≫ pullback.fst p y, ?_, ?_⟩
  · rw [Category.assoc, pullback.condition, ← Category.assoc]
    change (σ ≫ snd) ≫ y = y
    rw [hσ, Category.id_comp]
  · intro s
    rw [Scheme.Hom.comp_apply, hσm s, hm]

theorem solution
    {𝒪 : Type} [CommRing 𝒪] {π : 𝒪}
    {X : ℕ → Scheme.{0}} {xb : ∀ n : ℕ, X n ⟶ Spec (CommRingCat.of (𝒪 ⧸ Ideal.span {π ^ (n + 1)}))}
    {xt : ∀ n : ℕ, X n ⟶ X (n + 1)}
    {G : Type} [Group G] {a : ∀ n : ℕ, G →* Aut (X n)}
    (D : TowerQuotientDatum 𝒪 π X xb xt G a) (n : ℕ) :
    (∀ x x' : X n, (D.p n).base x = (D.p n).base x' ↔ ∃ g : G, (a n g).hom.base x = x') ∧
    ∀ W : Set (X n), (D.p n).base ⁻¹' ((D.p n).base '' W) = ⋃ g : G, (a n g).hom.base '' W := by
  classical
  haveI : IsFinite (D.p n) := D.p_isFinite n
  have key : ∀ x x' : X n, (D.p n).base x = (D.p n).base x' ↔ ∃ g : G, (a n g).hom.base x = x' := by
    intro x x'
    constructor
    · intro hxx
      let y := (D.p n).base x
      let κ := (D.Y n).residueField y
      let k := AlgebraicClosure ↑κ
      let yt : Spec (CommRingCat.of k) ⟶ D.Y n :=
        Spec.map (CommRingCat.ofHom (algebraMap ↑κ k)) ≫ (D.Y n).fromSpecResidueField y
      have hyt : ∀ s : Spec (CommRingCat.of k), yt.base s = y := by
        intro s
        rw [Scheme.Hom.comp_apply]
        exact Scheme.fromSpecResidueField_apply _ _
      let s₀ : Spec (CommRingCat.of k) := ⟨⊥, Ideal.isPrime_bot⟩
      have hx : (D.p n).base x ∈ Set.range yt.base := ⟨s₀, hyt s₀⟩
      have hx' : (D.p n).base x' ∈ Set.range yt.base := ⟨s₀, (hyt s₀).trans hxx⟩
      obtain ⟨xt, hxt, hxtb⟩ := G4.exists_point_through (D.p n) k yt x hx
      obtain ⟨xt', hxt', hxtb'⟩ := G4.exists_point_through (D.p n) k yt x' hx'
      obtain ⟨g, hg⟩ := ((D.fib n k yt).2 xt xt' hxt).1 hxt'
      refine ⟨g, ?_⟩
      rw [← hxtb s₀, ← Scheme.Hom.comp_apply, ← hg, hxtb' s₀]
    · rintro ⟨g, rfl⟩
      rw [← Scheme.Hom.comp_apply, D.p_inv]
  refine ⟨key, ?_⟩
  intro W
  ext x'
  simp only [Set.mem_preimage, Set.mem_image, Set.mem_iUnion]
  constructor
  · rintro ⟨x, hxW, hpx⟩
    obtain ⟨g, hg⟩ := (key x x').1 hpx
    exact ⟨g, x, hxW, hg⟩
  · rintro ⟨g, x, hxW, hg⟩
    exact ⟨x, hxW, (key x x').2 ⟨g, hg⟩⟩
