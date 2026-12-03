import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Order.Quantale
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Tactic.Polynomial.Basic
import Definitions.Def_CerednikDrinfeld_QMModuli
import Definitions.Def_CerednikDrinfeld_QMModuliProps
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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_smul_latt_eq_of_isLevelIsogeny_of_pointEquiv

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry NeronModelInfra GoodReductionJacobian IsDedekindDomain AlgebraicCurve QuaternionAlgebra CerednikDrinfeld CerednikDrinfeld.QM
open scoped Quaternion TensorProduct NumberField MatrixGroups Topology Pointwise

namespace F3bIso12

variable {R : Type} [CommRing R]

theorem mapPt_comp {A A' A'' : Scheme.{0}} {f : A ⟶ Spec (CommRingCat.of R)} {f' : A' ⟶ Spec (CommRingCat.of R)}
    {f'' : A'' ⟶ Spec (CommRingCat.of R)} (φ : A ⟶ A') (hφ : φ ≫ f' = f) (ψ : A' ⟶ A'') (hψ : ψ ≫ f'' = f')
    {h : (φ ≫ ψ) ≫ f'' = f} {T : Scheme.{0}} {t : T ⟶ Spec (CommRingCat.of R)} (P : SchemeHomOver t f) :
    mapPt (φ ≫ ψ) h P = mapPt ψ hψ (mapPt φ hφ P) := by
  apply Subtype.ext; simp [mapPt, Category.assoc]

variable {a b : ℚ}

theorem mulVec_coe (ι : ℍ[ℚ, a, b] →ₐ[ℚ] Matrix (Fin 2) (Fin 2) ℝ) (r : ℚ) (v : Fin 2 → ℂ) :
    ((ι ((r : ℚ) : ℍ[ℚ, a, b])).map (algebraMap ℝ ℂ)).mulVec v = (r : ℂ) • v := by
  have : ι ((r : ℚ) : ℍ[ℚ, a, b]) = algebraMap ℚ (Matrix (Fin 2) (Fin 2) ℝ) r := by
    rw [← ι.commutes r]; rfl
  rw [this, Algebra.algebraMap_eq_smul_one]
  rw [show ((r • (1 : Matrix (Fin 2) (Fin 2) ℝ)).map (algebraMap ℝ ℂ)) = ((r : ℂ) • (1 : Matrix (Fin 2) (Fin 2) ℂ)) from by
    ext i j; simp [Matrix.one_apply, Matrix.smul_apply]; split_ifs <;> simp]
  rw [Matrix.smul_mulVec, Matrix.one_mulVec]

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

end F3bIso12

open F3bIso12 in
theorem solution
    {a b : ℚ} (Λ : Submodule ℤ ℍ[ℚ, a, b]) (ι : ℍ[ℚ, a, b] →ₐ[ℚ] Matrix (Fin 2) (Fin 2) ℝ)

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
    (ℓ : ℕ) (hℓ : ℓ.Prime) (hℓΛ : ((ℓ : ℚ) : ℍ[ℚ, a, b]) ∈ Λ)
    (E d : FakeEllipticCurve Λ 1 ℂ) (K : E.ExtraLevel ℓ)
    (hiso : FakeEllipticCurve.IsLevelIsogeny ℓ (⟨E, K⟩ : FakeEllipticCurve.WithExtraLevel Λ 1 ℓ ℂ) d)
    (LK : Submodule ℤ (Fin 2 → ℂ))
    (hLK : ∀ v : Fin 2 → ℂ, v ∈ LK ↔ FactorsThrough K.levK ((e E).symm (v : (Fin 2 → ℂ) ⧸ (latt E).toAddSubgroup))) :
    ∃ c' : ℂ, c' ≠ 0 ∧ c' • latt d = LK := by
  classical
  have hℓ0 : (ℓ : ℂ) ≠ 0 := by exact_mod_cast hℓ.ne_zero
  have he_one : ∀ X : FakeEllipticCurve Λ 1 ℂ, e X (X.L.one (𝟙 _)) = 0 := by
    intro X
    have h := hE1 X (X.L.one (𝟙 _)) (X.L.one (𝟙 _))
    rw [X.L.one_mul] at h
    exact left_eq_add.mp h
  have hsurj : ∀ (X : FakeEllipticCurve Λ 1 ℂ) (v : Fin 2 → ℂ), ∃ P, e X P = (v : (Fin 2 → ℂ) ⧸ (latt X).toAddSubgroup) :=
    fun X v => ⟨(e X).symm v, (e X).apply_symm_apply _⟩
  have hmem_iff : ∀ (X : FakeEllipticCurve Λ 1 ℂ) (v : Fin 2 → ℂ), ((v : (Fin 2 → ℂ) ⧸ (latt X).toAddSubgroup) = 0) ↔ v ∈ latt X :=
    fun X v => (QuotientAddGroup.eq_zero_iff v).trans (Submodule.mem_toAddSubgroup _)
  obtain ⟨φ, hφ, ψ, hψ, haddφ, haddψ, hactφ, hactψ, hcomp, hker, -⟩ := hiso
  obtain ⟨hφψ, hψφ⟩ := hcomp hℓΛ
  obtain ⟨c₁, hc₁, hce₁⟩ := hH1 E d φ hφ haddφ hactφ
  obtain ⟨c₂, hc₂, hce₂⟩ := hH1 d E ψ hψ haddψ hactψ

  have hprod : ∀ v : Fin 2 → ℂ, (c₂ * c₁ - ℓ) • v ∈ latt E := by
    intro v
    obtain ⟨P, hP⟩ := hsurj E v
    have h1 := hce₂ (mapPt φ hφ P) (c₁ • v) (hce₁ P v hP)
    rw [← mapPt_comp φ hφ ψ hψ (h := by rw [Category.assoc, hψ, hφ]), smul_smul] at h1
    have h2 : mapPt (φ ≫ ψ) (by rw [Category.assoc, hψ, hφ]) P = pushPt (E.act ⟨_, hℓΛ⟩) (E.act_over ⟨_, hℓΛ⟩) P := by
      apply Subtype.ext; simp [mapPt, hφψ]
    rw [h2] at h1
    have h3 : e E (pushPt (E.act ⟨_, hℓΛ⟩) (E.act_over ⟨_, hℓΛ⟩) P) = (((ℓ : ℂ) • v : Fin 2 → ℂ) : (Fin 2 → ℂ) ⧸ (latt E).toAddSubgroup) := by
      rw [hE2 E ⟨_, hℓΛ⟩ P v hP, mulVec_coe]; push_cast; rfl
    rw [← hmem_iff, sub_smul, QuotientAddGroup.mk_sub, ← h1, ← h3, sub_self]
  obtain ⟨b₀, hb₀⟩ := (hL1 E).1
  have hcc : c₂ * c₁ = ℓ := by
    by_contra hne
    exact not_forall_smul_mem (latt E) b₀ hb₀ (sub_ne_zero.2 hne) hprod
  have hc₁0 : c₁ ≠ 0 := by rintro rfl; rw [mul_zero] at hcc; exact hℓ0 hcc.symm

  have hLK' : ∀ v : Fin 2 → ℂ, v ∈ LK ↔ c₁ • v ∈ latt d := by
    intro v
    rw [hLK, ← hker, ← hmem_iff d, ← he_one d]
    have hv : e E ((e E).symm (v : (Fin 2 → ℂ) ⧸ (latt E).toAddSubgroup)) = (v : (Fin 2 → ℂ) ⧸ (latt E).toAddSubgroup) :=
      (e E).apply_symm_apply _
    rw [← hce₁ _ v hv]
    exact (e d).injective.eq_iff.symm
  refine ⟨c₁⁻¹, inv_ne_zero hc₁0, ?_⟩
  ext v
  rw [Submodule.mem_smul_pointwise_iff_exists, hLK']
  constructor
  · rintro ⟨w, hw, rfl⟩
    rwa [smul_smul, mul_inv_cancel₀ hc₁0, one_smul]
  · intro hv
    exact ⟨c₁ • v, hv, by rw [smul_smul, inv_mul_cancel₀ hc₁0, one_smul]⟩
