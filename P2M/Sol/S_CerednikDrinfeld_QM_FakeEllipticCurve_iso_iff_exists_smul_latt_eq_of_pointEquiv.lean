import Definitions.Def_CerednikDrinfeld_QMModuli
import Definitions.Def_QuaternionAlgebra_EichlerOrder
import Mathlib.Algebra.Order.Quantale
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Tactic.Polynomial.Basic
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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_iso_iff_exists_smul_latt_eq_of_pointEquiv

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry NeronModelInfra GoodReductionJacobian IsDedekindDomain AlgebraicCurve QuaternionAlgebra CerednikDrinfeld CerednikDrinfeld.QM
open scoped Quaternion TensorProduct NumberField MatrixGroups Topology Pointwise

namespace F5Iso12

variable {R : Type} [CommRing R]

theorem mapPt_comp {A A' A'' : Scheme.{0}} {f : A ⟶ Spec (CommRingCat.of R)} {f' : A' ⟶ Spec (CommRingCat.of R)}
    {f'' : A'' ⟶ Spec (CommRingCat.of R)} (φ : A ⟶ A') (hφ : φ ≫ f' = f) (ψ : A' ⟶ A'') (hψ : ψ ≫ f'' = f')
    {h : (φ ≫ ψ) ≫ f'' = f} {T : Scheme.{0}} {t : T ⟶ Spec (CommRingCat.of R)} (P : SchemeHomOver t f) :
    mapPt (φ ≫ ψ) h P = mapPt ψ hψ (mapPt φ hφ P) := by
  apply Subtype.ext; simp [mapPt, Category.assoc]

theorem mapPt_id {A : Scheme.{0}} {f : A ⟶ Spec (CommRingCat.of R)} {h : 𝟙 A ≫ f = f}
    {T : Scheme.{0}} {t : T ⟶ Spec (CommRingCat.of R)} (P : SchemeHomOver t f) : mapPt (𝟙 A) h P = P := by
  apply Subtype.ext; simp [mapPt]

def IsHom {X Y : Scheme.{0}} {gX : X ⟶ Spec (CommRingCat.of R)} {gY : Y ⟶ Spec (CommRingCat.of R)}
    (LX : RelativeGroupLaw R gX) (LY : RelativeGroupLaw R gY) (α : X ⟶ Y) (hα : α ≫ gY = gX) : Prop :=
  ∀ ⦃T : Scheme.{0}⦄ (t : T ⟶ Spec (CommRingCat.of R)) (u v : SchemeHomOver t gX),
    mapPt α hα (LX.mul t u v) = LY.mul t (mapPt α hα u) (mapPt α hα v)

theorem IsHom.map_one {X Y : Scheme.{0}} {gX : X ⟶ Spec (CommRingCat.of R)} {gY : Y ⟶ Spec (CommRingCat.of R)}
    {LX : RelativeGroupLaw R gX} {LY : RelativeGroupLaw R gY} {α : X ⟶ Y} {hα : α ≫ gY = gX} (h : IsHom LX LY α hα)
    {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of R)) : mapPt α hα (LX.one t) = LY.one t := by
  have h' := h t (LX.one t) (LX.one t)
  rw [LX.one_mul] at h'
  have := congrArg (LY.mul t (LY.inv t (mapPt α hα (LX.one t)))) h'
  rw [← LY.mul_assoc, LY.inv_mul_cancel, LY.one_mul] at this
  exact this.symm

theorem mapPt_iso_eq_iff {X Y : Scheme.{0}} {gX : X ⟶ Spec (CommRingCat.of R)} {gY : Y ⟶ Spec (CommRingCat.of R)}
    (e : X ≅ Y) (he : e.hom ≫ gY = gX) {T : Scheme.{0}} {t : T ⟶ Spec (CommRingCat.of R)} (P Q : SchemeHomOver t gX) :
    mapPt e.hom he P = mapPt e.hom he Q ↔ P = Q := by
  constructor
  · intro h
    have := congrArg (fun S : SchemeHomOver t gY => S.1 ≫ e.inv) h
    simp only [mapPt, Category.assoc, e.hom_inv_id, Category.comp_id] at this
    exact Subtype.ext this
  · rintro rfl; rfl

theorem factorsThrough_lev_iff_eq_one {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {S : Type} [CommRing S]
    (X : FakeEllipticCurve Λ 1 S) {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of S)) (Q : SchemeHomOver t X.f) :
    FactorsThrough X.lev Q ↔ Q = X.L.one t := by
  haveI := X.lev_finite; haveI := X.lev_flat; haveI := X.lev_finitePresentation
  haveI : IsIso (X.lev ≫ X.f) := by
    rw [Scheme.Hom.isIso_iff_finrank_eq]
    funext s; rw [X.lev_rank s]; simp
  constructor
  · rintro ⟨c, hc⟩
    obtain ⟨c₁, hc₁⟩ := X.lev_one t
    have hcg : ∀ (d : T ⟶ X.C), d ≫ X.lev ≫ X.f = t → d = t ≫ inv (X.lev ≫ X.f) := by
      intro d hd; rw [← hd, Category.assoc, IsIso.hom_inv_id, Category.comp_id]
    have h1 : c = t ≫ inv (X.lev ≫ X.f) := hcg c (by rw [← Category.assoc, hc]; exact Q.2)
    have h2 : c₁ = t ≫ inv (X.lev ≫ X.f) := hcg c₁ (by rw [← Category.assoc, hc₁]; exact (X.L.one t).2)
    apply Subtype.ext
    rw [← hc, ← hc₁, h1, h2]
  · rintro rfl; exact X.lev_one t

theorem not_forall_smul_mem (L : Submodule ℤ (Fin 2 → ℂ)) (b₀ : Module.Basis (Fin 4) ℝ (Fin 2 → ℂ))
    (hL : L = Submodule.span ℤ (Set.range b₀)) {d : ℂ} (hd : d ≠ 0) : ¬ ∀ v : Fin 2 → ℂ, d • v ∈ L := by
  intro h
  have hmem : ((1 / 2 : ℝ) • b₀ 0 : Fin 2 → ℂ) ∈ Submodule.span ℤ (Set.range b₀) := by
    rw [← hL]
    have := h (d⁻¹ • ((1 / 2 : ℝ) • b₀ 0))
    rwa [smul_smul, mul_inv_cancel₀ hd, one_smul] at this
  rw [Module.Basis.mem_span_iff_repr_mem] at hmem
  obtain ⟨n, hn⟩ := hmem 0
  rw [map_smul, Module.Basis.repr_self, Finsupp.smul_single, smul_eq_mul, mul_one, Finsupp.single_eq_same] at hn
  have hn' : (n : ℝ) = 1 / 2 := hn
  have h2 : (2 * n : ℤ) = 1 := by exact_mod_cast (by rw [hn']; norm_num : (2 : ℝ) * n = 1)
  omega

end F5Iso12

open F5Iso12 in
theorem solution
    {q q' : ℕ} [Fact q.Prime] [Fact q'.Prime] {a b : ℚ} (hB : IsIndefiniteRamifiedExactlyAt a b q q')
    (Λ : Submodule ℤ ℍ[ℚ, a, b]) (hΛ : IsMaximalOrder Λ)
    (ι : ℍ[ℚ, a, b] →ₐ[ℚ] Matrix (Fin 2) (Fin 2) ℝ) (hι : Function.Injective ι) (hqq' : q' ≠ q)

    (latt : FakeEllipticCurve Λ 1 ℂ → Submodule ℤ (Fin 2 → ℂ))
    (e : ∀ E : FakeEllipticCurve Λ 1 ℂ,
      SchemeHomOver (𝟙 (Spec (CommRingCat.of ℂ))) E.f ≃ ((Fin 2 → ℂ) ⧸ (latt E).toAddSubgroup))
    (hL1 : ∀ E : FakeEllipticCurve Λ 1 ℂ,
      (∃ b₀ : Module.Basis (Fin 4) ℝ (Fin 2 → ℂ), latt E = Submodule.span ℤ (Set.range b₀)) ∧
      (∀ x ∈ Λ, ∀ v ∈ latt E, ((ι x).map (algebraMap ℝ ℂ)).mulVec v ∈ latt E))
    (hE1 : ∀ (E : FakeEllipticCurve Λ 1 ℂ) (P Q : SchemeHomOver (𝟙 (Spec (CommRingCat.of ℂ))) E.f),
      e E (E.L.mul (𝟙 (Spec (CommRingCat.of ℂ))) P Q) = e E P + e E Q)
    (hE2 : ∀ (E : FakeEllipticCurve Λ 1 ℂ) (x : ↥Λ) (P : SchemeHomOver (𝟙 (Spec (CommRingCat.of ℂ))) E.f) (v : Fin 2 → ℂ),
      e E P = (v : (Fin 2 → ℂ) ⧸ (latt E).toAddSubgroup) →
      e E (pushPt (E.act x) (E.act_over x) P) =
        ((((ι (x : ℍ[ℚ, a, b])).map (algebraMap ℝ ℂ)).mulVec v : Fin 2 → ℂ) : (Fin 2 → ℂ) ⧸ (latt E).toAddSubgroup))
    (hH1 : ∀ (E E' : FakeEllipticCurve Λ 1 ℂ) (φ : E.A ⟶ E'.A) (hφ : φ ≫ E'.f = E.f),
      (∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of ℂ)) (P Q : SchemeHomOver t E.f),
        mapPt φ hφ (E.L.mul t P Q) = E'.L.mul t (mapPt φ hφ P) (mapPt φ hφ Q)) →
      (∀ x : ↥Λ, E.act x ≫ φ = φ ≫ E'.act x) →
      ∃ c : ℂ, (∀ v ∈ latt E, c • v ∈ latt E') ∧
        ∀ (P : SchemeHomOver (𝟙 (Spec (CommRingCat.of ℂ))) E.f) (v : Fin 2 → ℂ),
          e E P = (v : (Fin 2 → ℂ) ⧸ (latt E).toAddSubgroup) →
          e E' (mapPt φ hφ P) = ((c • v : Fin 2 → ℂ) : (Fin 2 → ℂ) ⧸ (latt E').toAddSubgroup))
    (hH2 : ∀ (E E' : FakeEllipticCurve Λ 1 ℂ) (c : ℂ), (∀ v ∈ latt E, c • v ∈ latt E') →
      ∃ (φ : E.A ⟶ E'.A) (hφ : φ ≫ E'.f = E.f),
        (∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of ℂ)) (P Q : SchemeHomOver t E.f),
          mapPt φ hφ (E.L.mul t P Q) = E'.L.mul t (mapPt φ hφ P) (mapPt φ hφ Q)) ∧
        (∀ x : ↥Λ, E.act x ≫ φ = φ ≫ E'.act x) ∧
        ∀ (P : SchemeHomOver (𝟙 (Spec (CommRingCat.of ℂ))) E.f) (v : Fin 2 → ℂ),
          e E P = (v : (Fin 2 → ℂ) ⧸ (latt E).toAddSubgroup) →
          e E' (mapPt φ hφ P) = ((c • v : Fin 2 → ℂ) : (Fin 2 → ℂ) ⧸ (latt E').toAddSubgroup))
    (hH3 : ∀ (E E' : FakeEllipticCurve Λ 1 ℂ) (φ ψ : E.A ⟶ E'.A) (hφ : φ ≫ E'.f = E.f) (hψ : ψ ≫ E'.f = E.f),
      (∀ P : SchemeHomOver (𝟙 (Spec (CommRingCat.of ℂ))) E.f, mapPt φ hφ P = mapPt ψ hψ P) → φ = ψ) :
    (∀ E E' : FakeEllipticCurve Λ 1 ℂ,
        FakeEllipticCurve.Iso E E' ↔ ∃ c : ℂ, c ≠ 0 ∧ c • latt E = latt E') := by
  classical
  intro E E'

  have hsurj : ∀ (X : FakeEllipticCurve Λ 1 ℂ) (v : Fin 2 → ℂ), ∃ P, e X P = (v : (Fin 2 → ℂ) ⧸ (latt X).toAddSubgroup) :=
    fun X v => ⟨(e X).symm v, (e X).apply_symm_apply _⟩
  constructor
  · rintro ⟨eI, he, hadd, hact, -⟩
    have he' : eI.inv ≫ E.f = E'.f := by rw [← he, eI.inv_hom_id_assoc]
    have hcomp : ∀ (P : SchemeHomOver (𝟙 (Spec (CommRingCat.of ℂ))) E.f), mapPt eI.inv he' (mapPt eI.hom he P) = P := by
      intro P; rw [← mapPt_comp eI.hom he eI.inv he' (h := by rw [eI.hom_inv_id]; exact Category.id_comp _)]
      apply Subtype.ext; simp [mapPt]
    have hcomp' : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of ℂ)) (P : SchemeHomOver t E'.f),
        mapPt eI.hom he (mapPt eI.inv he' P) = P := by
      intro T t P; rw [← mapPt_comp eI.inv he' eI.hom he (h := by rw [eI.inv_hom_id]; exact Category.id_comp _)]
      apply Subtype.ext; simp [mapPt]
    have hadd' : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of ℂ)) (P Q : SchemeHomOver t E'.f),
        mapPt eI.inv he' (E'.L.mul t P Q) = E.L.mul t (mapPt eI.inv he' P) (mapPt eI.inv he' Q) := by
      intro T t P Q
      apply (mapPt_iso_eq_iff eI he _ _).1
      rw [hcomp', hadd, hcomp', hcomp']
    have hact' : ∀ x : ↥Λ, E'.act x ≫ eI.inv = eI.inv ≫ E.act x := by
      intro x
      rw [← cancel_mono eI.hom, Category.assoc, eI.inv_hom_id, Category.comp_id, Category.assoc, hact x,
        eI.inv_hom_id_assoc]
    obtain ⟨c, hc, hce⟩ := hH1 E E' eI.hom he hadd hact
    obtain ⟨c', hc', hce'⟩ := hH1 E' E eI.inv he' hadd' hact'

    have hkey : ∀ v : Fin 2 → ℂ, (c' * c - 1) • v ∈ latt E := by
      intro v
      obtain ⟨P, hP⟩ := hsurj E v
      have h1 := hce' (mapPt eI.hom he P) (c • v) (hce P v hP)
      rw [hcomp, hP, smul_smul] at h1
      rw [sub_smul, one_smul]
      have := (QuotientAddGroup.eq.1 h1)
      rw [Submodule.mem_toAddSubgroup] at this
      have : -( -v + (c' * c) • v) ∈ latt E → (c' * c) • v - v ∈ latt E := fun h => by
        rw [neg_add, neg_neg, ← sub_eq_add_neg] at h
        rwa [← neg_sub, Submodule.neg_mem_iff] at h
      exact this ((latt E).neg_mem ‹_›)
    obtain ⟨b₀, hb₀⟩ := (hL1 E).1
    have hcc : c' * c = 1 := by
      by_contra hne
      exact not_forall_smul_mem (latt E) b₀ hb₀ (sub_ne_zero.2 hne) hkey
    have hc0 : c ≠ 0 := by rintro rfl; rw [mul_zero] at hcc; exact zero_ne_one hcc
    refine ⟨c, hc0, le_antisymm ?_ ?_⟩
    · intro w hw
      obtain ⟨v, hv, rfl⟩ := (Submodule.mem_smul_pointwise_iff_exists w c (latt E)).1 hw
      exact hc v hv
    · intro w hw
      refine (Submodule.mem_smul_pointwise_iff_exists w c (latt E)).2 ⟨c' • w, hc' w hw, ?_⟩
      rw [smul_smul, mul_comm, hcc, one_smul]
  · rintro ⟨c, hc0, hcl⟩
    have hsub : ∀ v ∈ latt E, c • v ∈ latt E' := fun v hv => hcl ▸ Submodule.smul_mem_pointwise_smul v c _ hv
    have hsub' : ∀ w ∈ latt E', c⁻¹ • w ∈ latt E := by
      intro w hw
      rw [← hcl] at hw
      obtain ⟨v, hv, rfl⟩ := (Submodule.mem_smul_pointwise_iff_exists w c (latt E)).1 hw
      rwa [smul_smul, inv_mul_cancel₀ hc0, one_smul]
    obtain ⟨φ, hφ, haddφ, hactφ, heφ⟩ := hH2 E E' c hsub
    obtain ⟨ψ, hψ, haddψ, hactψ, heψ⟩ := hH2 E' E c⁻¹ hsub'
    have hφψ : (φ ≫ ψ) ≫ E.f = E.f := by rw [Category.assoc, hψ, hφ]
    have hψφ : (ψ ≫ φ) ≫ E'.f = E'.f := by rw [Category.assoc, hφ, hψ]
    have h1 : φ ≫ ψ = 𝟙 E.A := by
      refine hH3 E E (φ ≫ ψ) (𝟙 E.A) hφψ (Category.id_comp _) (fun P => ?_)
      obtain ⟨w, hw⟩ := QuotientAddGroup.mk_surjective ((e E) P)
      apply (e E).injective
      rw [mapPt_comp φ hφ ψ hψ, heψ _ _ (heφ P w hw.symm), mapPt_id, ← hw, smul_smul, inv_mul_cancel₀ hc0, one_smul]
    have h2 : ψ ≫ φ = 𝟙 E'.A := by
      refine hH3 E' E' (ψ ≫ φ) (𝟙 E'.A) hψφ (Category.id_comp _) (fun P => ?_)
      obtain ⟨w, hw⟩ := QuotientAddGroup.mk_surjective ((e E') P)
      apply (e E').injective
      rw [mapPt_comp ψ hψ φ hφ, heφ _ _ (heψ P w hw.symm), mapPt_id, ← hw, smul_smul, mul_inv_cancel₀ hc0, one_smul]
    refine ⟨⟨φ, ψ, h1, h2⟩, hφ, haddφ, hactφ, fun t P => ?_⟩
    rw [factorsThrough_lev_iff_eq_one E, factorsThrough_lev_iff_eq_one E']
    constructor
    · rintro rfl; exact IsHom.map_one (fun T t u v => haddφ t u v) t
    · intro h
      have : mapPt ψ hψ (mapPt φ hφ P) = mapPt ψ hψ (E'.L.one t) := by rw [h]
      rw [← mapPt_comp φ hφ ψ hψ (h := hφψ), IsHom.map_one (fun T t u v => haddψ t u v) t] at this
      rw [← this]
      apply Subtype.ext; simp [mapPt, h1]
