import Mathlib.Topology.Category.Compactum
import Mathlib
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
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_exists_algHom_spec_map_comp_eq_of_isOpenImmersion_lift_of_isLocalHom

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

theorem solution
    {R₀ : Type} [CommRing R₀]
    {X : Scheme.{0}} {f : X ⟶ Spec (CommRingCat.of R₀)}
    (L : RelativeGroupLaw R₀ f) (n : ℕ)
    (Rh : Type) [CommRing Rh] [IsLocalRing Rh] (ρh : R₀ →+* Rh)
    (B : Type) [CommRing B] [Algebra Rh B]
    (ι : Spec (CommRingCat.of B) ⟶ X)
    (h1 : ι ≫ f = Spec.map (CommRingCat.ofHom (algebraMap Rh B)) ≫ Spec.map (CommRingCat.ofHom ρh))
    (h3 : ι ≫ L.schemeNsmul n = (ι ≫ f) ≫ (L.one (𝟙 (Spec (CommRingCat.of R₀)))).1)
    (h4 : pullback.lift (f := L.schemeNsmul n) (g := (L.one (𝟙 (Spec (CommRingCat.of R₀)))).1) ι (ι ≫ f) h3 ≫
        (pullback.fst (L.schemeNsmul n) ((L.one (𝟙 (Spec (CommRingCat.of R₀)))).1) ≫ f) =
      Spec.map (CommRingCat.ofHom (algebraMap Rh B)) ≫ Spec.map (CommRingCat.ofHom ρh))
    (hopen : IsOpenImmersion (pullback.lift
        (f := pullback.fst (L.schemeNsmul n) ((L.one (𝟙 (Spec (CommRingCat.of R₀)))).1) ≫ f)
        (g := Spec.map (CommRingCat.ofHom ρh))
        (pullback.lift (f := L.schemeNsmul n) (g := (L.one (𝟙 (Spec (CommRingCat.of R₀)))).1) ι (ι ≫ f) h3)
        (Spec.map (CommRingCat.ofHom (algebraMap Rh B))) h4))
    (hcov : ∀ x : ↥(Limits.pullback (pullback.fst (L.schemeNsmul n) ((L.one (𝟙 (Spec (CommRingCat.of R₀)))).1) ≫ f)
                  (Spec.map (CommRingCat.ofHom ρh))),
      (pullback.snd (pullback.fst (L.schemeNsmul n) ((L.one (𝟙 (Spec (CommRingCat.of R₀)))).1) ≫ f)
          (Spec.map (CommRingCat.ofHom ρh))).base x = IsLocalRing.closedPoint Rh →
        x ∈ Set.range (pullback.lift
          (f := pullback.fst (L.schemeNsmul n) ((L.one (𝟙 (Spec (CommRingCat.of R₀)))).1) ≫ f)
          (g := Spec.map (CommRingCat.ofHom ρh))
          (pullback.lift (f := L.schemeNsmul n) (g := (L.one (𝟙 (Spec (CommRingCat.of R₀)))).1) ι (ι ≫ f) h3)
          (Spec.map (CommRingCat.ofHom (algebraMap Rh B))) h4).base)
    (T : Type) [CommRing T] [IsLocalRing T] [Algebra Rh T] [IsLocalHom (algebraMap Rh T)]
    (s : SchemeHomOver (Spec.map (CommRingCat.ofHom (algebraMap Rh T)) ≫ Spec.map (CommRingCat.ofHom ρh)) f)
    (hs : s.1 ≫ L.schemeNsmul n =
      (Spec.map (CommRingCat.ofHom (algebraMap Rh T)) ≫ Spec.map (CommRingCat.ofHom ρh)) ≫ (L.one (𝟙 (Spec (CommRingCat.of R₀)))).1) :
    ∃ φ : B →ₐ[Rh] T, Spec.map (CommRingCat.ofHom (φ : B →+* T)) ≫ ι = s.1 := by
  have ht : s.1 ≫ f = Spec.map (CommRingCat.ofHom (algebraMap Rh T)) ≫ Spec.map (CommRingCat.ofHom ρh) := s.2
  have hs' : s.1 ≫ L.schemeNsmul n = (s.1 ≫ f) ≫ (L.one (𝟙 (Spec (CommRingCat.of R₀)))).1 := by rw [hs, ht]

  obtain ⟨s0, hs0def⟩ : ∃ s0, s0 = pullback.lift (f := L.schemeNsmul n) (g := (L.one (𝟙 (Spec (CommRingCat.of R₀)))).1) s.1 (s.1 ≫ f) hs' :=
    ⟨_, rfl⟩
  have hs0fst : s0 ≫ pullback.fst (L.schemeNsmul n) ((L.one (𝟙 (Spec (CommRingCat.of R₀)))).1) = s.1 := by
    rw [hs0def, pullback.lift_fst]
  have hs0 : s0 ≫ (pullback.fst (L.schemeNsmul n) ((L.one (𝟙 (Spec (CommRingCat.of R₀)))).1) ≫ f) =
      Spec.map (CommRingCat.ofHom (algebraMap Rh T)) ≫ Spec.map (CommRingCat.ofHom ρh) := by
    rw [← Category.assoc, hs0fst, ht]

  obtain ⟨st, hstdef⟩ : ∃ st, st = pullback.lift (f := pullback.fst (L.schemeNsmul n) ((L.one (𝟙 (Spec (CommRingCat.of R₀)))).1) ≫ f)
      (g := Spec.map (CommRingCat.ofHom ρh)) s0 (Spec.map (CommRingCat.ofHom (algebraMap Rh T))) hs0 := ⟨_, rfl⟩
  have hstfst : st ≫ pullback.fst _ _ = s0 := by rw [hstdef, pullback.lift_fst]
  have hstsnd : st ≫ pullback.snd _ _ = Spec.map (CommRingCat.ofHom (algebraMap Rh T)) := by rw [hstdef, pullback.lift_snd]

  obtain ⟨jv, hjv⟩ : ∃ jv, jv = pullback.lift
        (f := pullback.fst (L.schemeNsmul n) ((L.one (𝟙 (Spec (CommRingCat.of R₀)))).1) ≫ f)
        (g := Spec.map (CommRingCat.ofHom ρh))
        (pullback.lift (f := L.schemeNsmul n) (g := (L.one (𝟙 (Spec (CommRingCat.of R₀)))).1) ι (ι ≫ f) h3)
        (Spec.map (CommRingCat.ofHom (algebraMap Rh B))) h4 := ⟨_, rfl⟩
  haveI hjvo : IsOpenImmersion jv := by rw [hjv]; exact hopen
  have hjvfst : jv ≫ pullback.fst _ _ ≫ pullback.fst _ _ = ι := by
    rw [hjv, pullback.lift_fst_assoc, pullback.lift_fst]
  have hjvsnd : jv ≫ pullback.snd _ _ = Spec.map (CommRingCat.ofHom (algebraMap Rh B)) := by rw [hjv, pullback.lift_snd]

  have hrange : Set.range st.base ⊆ Set.range jv.base := by
    rintro _ ⟨x, rfl⟩
    have hc : (pullback.snd (pullback.fst (L.schemeNsmul n) ((L.one (𝟙 (Spec (CommRingCat.of R₀)))).1) ≫ f)
        (Spec.map (CommRingCat.ofHom ρh))).base (st.base (IsLocalRing.closedPoint T)) = IsLocalRing.closedPoint Rh := by
      change (st ≫ pullback.snd (pullback.fst (L.schemeNsmul n) ((L.one (𝟙 (Spec (CommRingCat.of R₀)))).1) ≫ f)
        (Spec.map (CommRingCat.ofHom ρh))).base (IsLocalRing.closedPoint T) = _
      rw [hstsnd, Spec.map_base]
      exact IsLocalRing.comap_closedPoint (algebraMap Rh T)
    have hmem : st.base (IsLocalRing.closedPoint T) ∈ Set.range jv.base := by
      have := hcov (st.base (IsLocalRing.closedPoint T)) hc
      rw [hjv]
      exact this
    have hop : IsOpen (st.base ⁻¹' Set.range jv.base) :=
      jv.isOpenEmbedding.isOpen_range.preimage st.base.hom.continuous
    have hx : x ∈ st.base ⁻¹' Set.range jv.base := Specializes.mem_open (IsLocalRing.specializes_closedPoint x) hop hmem
    exact hx

  obtain ⟨g, hg⟩ : ∃ g : Spec (CommRingCat.of T) ⟶ Spec (CommRingCat.of B), g ≫ jv = st :=
    ⟨IsOpenImmersion.lift jv st hrange, IsOpenImmersion.lift_fac jv st hrange⟩

  obtain ⟨φ₀, hφ₀⟩ : ∃ φ₀ : CommRingCat.of B ⟶ CommRingCat.of T, Spec.map φ₀ = g := ⟨Spec.preimage g, Spec.map_preimage g⟩
  have hlin : CommRingCat.ofHom (algebraMap Rh B) ≫ φ₀ = CommRingCat.ofHom (algebraMap Rh T) := by
    apply Spec.map_injective
    rw [Spec.map_comp, hφ₀, ← hjvsnd, ← Category.assoc, hg, hstsnd]
  have hlin' : ∀ r : Rh, φ₀.hom (algebraMap Rh B r) = algebraMap Rh T r := fun r => by
    have := congrArg (fun h : CommRingCat.of Rh ⟶ CommRingCat.of T => h.hom r) hlin
    simpa using this
  let φ : B →ₐ[Rh] T := { φ₀.hom with commutes' := hlin' }
  refine ⟨φ, ?_⟩
  have e : CommRingCat.ofHom (φ : B →+* T) = φ₀ := rfl
  rw [e, hφ₀, ← hjvfst, ← Category.assoc, hg, ← hs0fst, ← hstfst, Category.assoc]
