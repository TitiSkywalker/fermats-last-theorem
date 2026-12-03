import Mathlib.Algebra.Order.Group.Cone
import Mathlib
import Definitions.Def_CerednikDrinfeld_QMCoarseModuli
import Definitions.Def_QuaternionAlgebra_EichlerOrder
import Definitions.Def_CerednikDrinfeld_QMFineModuli
import Definitions.Def_CerednikDrinfeld_HeckeTower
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
namespace P2MW.S_CerednikDrinfeld_QM_IsFineModuli_forall_exists_isAffineOpen_mem_forall_preimage_eq_of_isFinite

set_option autoImplicit false

open scoped TensorProduct Quaternion NumberField
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry QuaternionAlgebra IsDedekindDomain CerednikDrinfeld CerednikDrinfeld.QM NeronModelInfra
theorem solution

    {r rbar N : ℕ} [Fact r.Prime] [Fact rbar.Prime] [NeZero N] (hrr : rbar ≠ r) (hrN : ¬ r ∣ N) (hrbarN : ¬ rbar ∣ N) (hN : Squarefree N)

    (𝒪 : Type) [CommRing 𝒪] [IsDomain 𝒪] [CharZero 𝒪] (hdvr : IsDiscreteValuationRing 𝒪)
    (π : 𝒪) (hπ : Irreducible π) (hcomplete : IsAdicComplete (Ideal.span {π}) 𝒪)
    (hres : Nat.card (𝒪 ⧸ Ideal.span {π}) = r) (hunr : Ideal.span {((r : ℕ) : 𝒪)} = Ideal.span {π})

    {a b : ℚ} (hB : IsIndefiniteRamifiedExactlyAt a b r rbar)
    (Λ : Submodule ℤ ℍ[ℚ, a, b]) (hΛ : IsMaximalOrder Λ)

    (n : ℕ) (hn : 3 ≤ n) (hrn : ¬ r ∣ n) (hrbarn : ¬ rbar ∣ n) (hnN : Nat.Coprime n N)
    (M : Scheme.{0}) (fM : M ⟶ Spec (CommRingCat.of 𝒪))
    (ptF : ∀ (S : Type) [CommRing S] (s : Spec (CommRingCat.of S) ⟶ Spec (CommRingCat.of 𝒪)),
      FakeEllipticCurve.WithFullLevel Λ N n S → SchemeHomOver s fM)
    (hM : IsFineModuli Λ N n M fM ptF)

    (hsep : IsSeparated fM) (hfin : ∀ F : Finset M, ∃ U : M.Opens, IsAffineOpen U ∧ ∀ x ∈ F, x ∈ U)
    (G : Type) [Group G] (ρ : G →* Aut M) (χ : G → ↥Λ) (hρ : IsLevelTwistAction Λ N n M fM ptF G ρ χ)

    (𝒴 : HeckeTower.AwayPrime r rbar → Scheme.{0}) (g : ∀ ℓ : HeckeTower.AwayPrime r rbar, 𝒴 ℓ ⟶ Spec (CommRingCat.of 𝒪))
    (ptT : ∀ (ℓ : HeckeTower.AwayPrime r rbar) (S : Type) [CommRing S] (s : Spec (CommRingCat.of S) ⟶ Spec (CommRingCat.of 𝒪)),
      FakeEllipticCurve.WithExtraLevel Λ N (ℓ.1 : ℕ) S → SchemeHomOver s (g ℓ))
    (h𝒴 : ∀ ℓ : HeckeTower.AwayPrime r rbar, IsCoarseModuliT Λ N (ℓ.1 : ℕ) (𝒴 ℓ) (g ℓ) (ptT ℓ))
    (ℓ : HeckeTower.AwayPrime r rbar)
    (Mℓ : Scheme.{0}) (fMℓ : Mℓ ⟶ Spec (CommRingCat.of 𝒪))
    (πℓ : Mℓ ⟶ M) (hπℓf : πℓ ≫ fM = fMℓ) [IsFinite πℓ]
    (hG : Finite G)
    (ρℓ : G →* Aut Mℓ) (hρℓf : ∀ h : G, (ρℓ h).hom ≫ fMℓ = fMℓ)
    (hρℓπ : ∀ h : G, (ρℓ h).hom ≫ πℓ = πℓ ≫ (ρ h).hom) :
    ∀ x : Mℓ, ∃ U : Mℓ.Opens, IsAffineOpen U ∧ x ∈ U ∧ ∀ h : G, (ρℓ h).hom ⁻¹ᵁ U = U := by
  classical
  intro x
  haveI : Fintype G := Fintype.ofFinite G
  haveI : IsSeparated fM := hsep

  haveI : IsAffineHom (pullback.diagonal fM) := inferInstance
  have hinf : ∀ V₁ V₂ : M.Opens, IsAffineOpen V₁ → IsAffineOpen V₂ → IsAffineOpen (V₁ ⊓ V₂) := fun V₁ V₂ h₁ h₂ =>
    (isAffineHom_diagonal_iff (f := fM)).mp inferInstance ⊤ (isAffineOpen_top _) V₁ (by simp) V₂ (by simp) h₁ h₂

  have hρmul : ∀ h h' : G, (ρ h).hom ≫ (ρ h').hom = (ρ (h' * h)).hom := by
    intro h h'; rw [map_mul, Aut.Aut_mul_def, Iso.trans_hom]
  have hρone : ∀ y : M, (ρ 1).hom.base y = y := by
    intro y; rw [map_one]; rfl

  obtain ⟨U₀, hU₀, hF⟩ := hfin (Finset.univ.image fun h : G => (ρ h).hom.base (πℓ.base x))
  have horb : ∀ h : G, (ρ h).hom.base (πℓ.base x) ∈ U₀ := fun h => hF _ (Finset.mem_image.2 ⟨h, Finset.mem_univ _, rfl⟩)

  let f : G → M.Opens := fun h => (ρ h).hom ⁻¹ᵁ U₀
  let U₁ : M.Opens := (Finset.univ : Finset G).inf f
  have hU₁le : ∀ h : G, U₁ ≤ (ρ h).hom ⁻¹ᵁ U₀ := fun h => Finset.inf_le (Finset.mem_univ h)
  have mem_U₁ : ∀ y : M, y ∈ U₁ ↔ ∀ h : G, (ρ h).hom.base y ∈ U₀ := by
    intro y
    constructor
    · intro hy h; exact hU₁le h hy
    · intro hy
      have gen : ∀ s : Finset G, y ∈ s.inf f := by
        intro s
        induction s using Finset.induction_on with
        | empty => rw [Finset.inf_empty]; exact TopologicalSpace.Opens.mem_top y
        | insert a s ha ih => rw [Finset.inf_insert]; exact (TopologicalSpace.Opens.mem_inf).2 ⟨hy a, ih⟩
      exact gen _
  have haff_aux : ∀ s : Finset G, IsAffineOpen (U₀ ⊓ s.inf f) := by
    intro s
    induction s using Finset.induction_on with
    | empty => rw [Finset.inf_empty, inf_top_eq]; exact hU₀
    | insert a s ha ih =>
      rw [Finset.inf_insert, inf_left_comm, inf_comm]
      exact hinf _ _ ih (hU₀.preimage_of_isIso (ρ a).hom)
  have hU₁aff : IsAffineOpen U₁ := by
    have hle : U₁ ≤ U₀ := by
      intro y hy
      have := (mem_U₁ y).1 hy 1
      rwa [hρone] at this
    have : U₀ ⊓ U₁ = U₁ := inf_eq_right.2 hle
    rw [← this]
    exact haff_aux _

  refine ⟨πℓ ⁻¹ᵁ U₁, hU₁aff.preimage πℓ, ?_, ?_⟩
  · show πℓ.base x ∈ U₁
    exact (mem_U₁ _).2 horb
  · intro h
    ext y
    constructor
    · intro hy
      change πℓ.base y ∈ U₁
      have hy' : πℓ.base ((ρℓ h).hom.base y) ∈ U₁ := hy
      rw [← Scheme.Hom.comp_apply, hρℓπ h, Scheme.Hom.comp_apply] at hy'
      refine (mem_U₁ _).2 fun h' => ?_
      have := (mem_U₁ _).1 hy' (h' * h⁻¹)
      rw [← Scheme.Hom.comp_apply, hρmul, inv_mul_cancel_right] at this
      exact this
    · intro hy
      change πℓ.base ((ρℓ h).hom.base y) ∈ U₁
      rw [← Scheme.Hom.comp_apply, hρℓπ h, Scheme.Hom.comp_apply]
      refine (mem_U₁ _).2 fun h' => ?_
      rw [← Scheme.Hom.comp_apply, hρmul]
      exact (mem_U₁ _).1 hy (h' * h)
