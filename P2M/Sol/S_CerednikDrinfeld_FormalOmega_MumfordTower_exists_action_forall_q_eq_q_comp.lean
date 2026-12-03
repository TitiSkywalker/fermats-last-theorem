import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.SmallComplete
import Mathlib.CategoryTheory.Monoidal.Cartesian.Normal
import Mathlib
import Definitions.Def_CerednikDrinfeld_MumfordTower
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_MumfordTower_exists_action_forall_q_eq_q_comp

set_option autoImplicit false

open scoped TensorProduct MatrixGroups
open CategoryTheory AlgebraicGeometry LT.LatticeTree CerednikDrinfeld CerednikDrinfeld.FormalOmega

namespace F2d13

variable {𝒪 : Type} [CommRing 𝒪] {π : 𝒪} {K₀ : Type} [Field K₀] [Algebra 𝒪 K₀] {r : ℕ}
  {g₁ : Matrix.GeneralLinearGroup (Fin 2) K₀} {N : Subgroup (PGL(2, K₀))}

theorem isPullback_inv_iff (B : Type) [CommRing B] [Algebra 𝒪 B] (g : Matrix.GeneralLinearGroup (Fin 2) K₀)
    (d d' : (Omega K₀ π).obj B) :
    DeligneDatum.IsPullback (K := K₀) (π := π) B g⁻¹ d d' ↔ d' = (Omega.action K₀ π).act B g d := by
  constructor
  · intro h; exact DeligneDatum.ext' (funext fun M => h M)
  · intro h M; rw [h]; rfl

theorem pow_succ_eq_zero {B : Type} [CommRing B] [Algebra 𝒪 B] {n : ℕ} (hB : (algebraMap 𝒪 B π) ^ (n + 1) = 0) :
    (algebraMap 𝒪 B π) ^ (n + 1 + 1) = 0 := by rw [pow_succ, hB, zero_mul]

theorem norm_inv (g : Matrix.GeneralLinearGroup (Fin 2) K₀)
    (hg : ∀ x : PGL(2, K₀), x ∈ N ↔ Matrix.ProjGenLinGroup.mk g * x * (Matrix.ProjGenLinGroup.mk g)⁻¹ ∈ N) :
    ∀ x : PGL(2, K₀), x ∈ N ↔ Matrix.ProjGenLinGroup.mk g⁻¹ * x * (Matrix.ProjGenLinGroup.mk g⁻¹)⁻¹ ∈ N := by
  intro x
  have h := hg (Matrix.ProjGenLinGroup.mk g⁻¹ * x * (Matrix.ProjGenLinGroup.mk g⁻¹)⁻¹)
  have e : Matrix.ProjGenLinGroup.mk g * (Matrix.ProjGenLinGroup.mk g⁻¹ * x * (Matrix.ProjGenLinGroup.mk g⁻¹)⁻¹) *
      (Matrix.ProjGenLinGroup.mk g)⁻¹ = x := by
    rw [map_inv]; group
  rw [e] at h
  exact h.symm

variable (D : MumfordTower 𝒪 π K₀ r g₁ N)

theorem hom_ext (n : ℕ) {T : Scheme.{0}} (b b' : D.Z n ⟶ T)
    (h : ∀ (B : Type) [CommRing B] [Algebra 𝒪 B] (hB : (algebraMap 𝒪 B π) ^ (n + 1) = 0) (P : (Omega K₀ π).obj B),
      D.q n B hB P ≫ b = D.q n B hB P ≫ b') : b = b' := by
  have hu := D.univ_lvl n T (fun B _ _ hB P => D.q n B hB P ≫ b')
    (fun B _ _ B' _ _ hB hB' φ P => by
      show D.q n B' hB' ((Omega K₀ π).map φ P) ≫ b' = Spec.map (CommRingCat.ofHom φ.toRingHom) ≫ D.q n B hB P ≫ b'
      rw [D.q_natural n B B' hB hB' φ P, Category.assoc])
    (fun B _ _ hB g hg P P' hPP' => by
      show D.q n B hB P' ≫ b' = D.q n B hB P ≫ b'
      rw [D.q_inv n B hB g hg P P' hPP'])
  exact hu.unique h (fun B _ _ hB P => rfl)

theorem natural_act (n : ℕ) (g : Matrix.GeneralLinearGroup (Fin 2) K₀) :
    ∀ (B : Type) [CommRing B] [Algebra 𝒪 B] (B' : Type) [CommRing B'] [Algebra 𝒪 B']
      (hB : (algebraMap 𝒪 B π) ^ (n + 1) = 0) (hB' : (algebraMap 𝒪 B' π) ^ (n + 1) = 0) (φ : B →ₐ[𝒪] B') (P : (Omega K₀ π).obj B),
      D.q n B' hB' ((Omega.action K₀ π).act B' g ((Omega K₀ π).map φ P)) =
        Spec.map (CommRingCat.ofHom φ.toRingHom) ≫ D.q n B hB ((Omega.action K₀ π).act B g P) := by
  intro B _ _ B' _ _ hB hB' φ P
  rw [← (Omega.action K₀ π).act_map φ g P, D.q_natural n B B' hB hB' φ]

theorem invariant_act (n : ℕ) (g : Matrix.GeneralLinearGroup (Fin 2) K₀)
    (hg : ∀ x : PGL(2, K₀), x ∈ N ↔ Matrix.ProjGenLinGroup.mk g * x * (Matrix.ProjGenLinGroup.mk g)⁻¹ ∈ N) :
    ∀ (B : Type) [CommRing B] [Algebra 𝒪 B] (hB : (algebraMap 𝒪 B π) ^ (n + 1) = 0)
      (h : Matrix.GeneralLinearGroup (Fin 2) K₀), Matrix.ProjGenLinGroup.mk h ∈ N →
      ∀ P P' : (Omega K₀ π).obj B, DeligneDatum.IsPullback (K := K₀) (π := π) B h⁻¹ P P' →
        D.q n B hB ((Omega.action K₀ π).act B g P') = D.q n B hB ((Omega.action K₀ π).act B g P) := by
  intro B _ _ hB h hh P P' hPP'
  rw [isPullback_inv_iff] at hPP'
  rw [hPP']
  have e : (Omega.action K₀ π).act B g ((Omega.action K₀ π).act B h P) =
      (Omega.action K₀ π).act B (g * h * g⁻¹) ((Omega.action K₀ π).act B g P) := by
    rw [← (Omega.action K₀ π).act_mul, ← (Omega.action K₀ π).act_mul, inv_mul_cancel_right]
  rw [e]
  have hmem : Matrix.ProjGenLinGroup.mk (g * h * g⁻¹) ∈ N := by
    rw [map_mul, map_mul, map_inv]; exact (hg _).1 hh
  exact D.q_inv n B hB (g * h * g⁻¹) hmem _ _ ((isPullback_inv_iff B _ _ _).2 rfl)

theorem exu (n : ℕ) (g : Matrix.GeneralLinearGroup (Fin 2) K₀)
    (hg : ∀ x : PGL(2, K₀), x ∈ N ↔ Matrix.ProjGenLinGroup.mk g * x * (Matrix.ProjGenLinGroup.mk g)⁻¹ ∈ N) :
    ∃! u : D.Z n ⟶ D.Z n, ∀ (B : Type) [CommRing B] [Algebra 𝒪 B] (hB : (algebraMap 𝒪 B π) ^ (n + 1) = 0)
      (P : (Omega K₀ π).obj B), D.q n B hB P ≫ u = D.q n B hB ((Omega.action K₀ π).act B g P) :=
  D.univ_lvl n (D.Z n) (fun B _ _ hB P => D.q n B hB ((Omega.action K₀ π).act B g P)) (natural_act D n g)
    (fun B _ _ hB h hh P P' hPP' => invariant_act D n g hg B hB h hh P P' hPP')

noncomputable def U (n : ℕ) (g : Matrix.GeneralLinearGroup (Fin 2) K₀)
    (hg : ∀ x : PGL(2, K₀), x ∈ N ↔ Matrix.ProjGenLinGroup.mk g * x * (Matrix.ProjGenLinGroup.mk g)⁻¹ ∈ N) :
    D.Z n ⟶ D.Z n :=
  (exu D n g hg).exists.choose

theorem U_spec (n : ℕ) (g : Matrix.GeneralLinearGroup (Fin 2) K₀)
    (hg : ∀ x : PGL(2, K₀), x ∈ N ↔ Matrix.ProjGenLinGroup.mk g * x * (Matrix.ProjGenLinGroup.mk g)⁻¹ ∈ N)
    (B : Type) [CommRing B] [Algebra 𝒪 B] (hB : (algebraMap 𝒪 B π) ^ (n + 1) = 0) (P : (Omega K₀ π).obj B) :
    D.q n B hB P ≫ U D n g hg = D.q n B hB ((Omega.action K₀ π).act B g P) :=
  (exu D n g hg).exists.choose_spec B hB P

theorem q_act_zb (n : ℕ) (g : Matrix.GeneralLinearGroup (Fin 2) K₀)
    (B : Type) [CommRing B] [Algebra 𝒪 B] (hB : (algebraMap 𝒪 B π) ^ (n + 1) = 0) (P : (Omega K₀ π).obj B) :
    D.q n B hB ((Omega.action K₀ π).act B g P) ≫ D.zb n = D.q n B hB P ≫ D.zb n := by
  haveI : IsClosedImmersion (Spec.map (CommRingCat.ofHom (algebraMap 𝒪 (𝒪 ⧸ Ideal.span {π ^ (n + 1)})))) :=
    IsClosedImmersion.spec_of_surjective _ Ideal.Quotient.mk_surjective
  rw [← cancel_mono (Spec.map (CommRingCat.ofHom (algebraMap 𝒪 (𝒪 ⧸ Ideal.span {π ^ (n + 1)})))), Category.assoc,
    Category.assoc, D.q_over, D.q_over]

end F2d13

open F2d13 in
theorem solution
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (K₀ : Type) [Field K₀] [Algebra 𝒪 K₀] (r : ℕ)
    (g₁ : Matrix.GeneralLinearGroup (Fin 2) K₀) (N : Subgroup (PGL(2, K₀)))
    (D : MumfordTower 𝒪 π K₀ r g₁ N) :
    ∃ a : ∀ (g : Matrix.GeneralLinearGroup (Fin 2) K₀),
        (∀ x : PGL(2, K₀), x ∈ N ↔ Matrix.ProjGenLinGroup.mk g * x * (Matrix.ProjGenLinGroup.mk g)⁻¹ ∈ N) → ∀ n : ℕ, D.Z n ≅ D.Z n,

      (∀ g hg (n : ℕ), (a g hg n).hom ≫ D.zb n = D.zb n) ∧

      (∀ g hg (n : ℕ), D.zt n ≫ (a g hg (n + 1)).hom = (a g hg n).hom ≫ D.zt n) ∧

      (∀ g hg (n : ℕ) (B : Type) [CommRing B] [Algebra 𝒪 B] (hB : (algebraMap 𝒪 B π) ^ (n + 1) = 0)
        (P P' : (Omega K₀ π).obj B), DeligneDatum.IsPullback (K := K₀) (π := π) B g⁻¹ P P' →
        D.q n B hB P' = D.q n B hB P ≫ (a g hg n).hom) ∧

      (∀ g hg (n : ℕ) (b : D.Z n ⟶ D.Z n),
        (∀ (B : Type) [CommRing B] [Algebra 𝒪 B] (hB : (algebraMap 𝒪 B π) ^ (n + 1) = 0)
          (P P' : (Omega K₀ π).obj B), DeligneDatum.IsPullback (K := K₀) (π := π) B g⁻¹ P P' →
          D.q n B hB P' = D.q n B hB P ≫ b) → b = (a g hg n).hom) ∧

      (∀ g hg (n : ℕ), Matrix.ProjGenLinGroup.mk g ∈ N → (a g hg n).hom = 𝟙 (D.Z n)) ∧

      (∀ g hg g' hg' (hgg' : ∀ x : PGL(2, K₀), x ∈ N ↔
          Matrix.ProjGenLinGroup.mk (g * g') * x * (Matrix.ProjGenLinGroup.mk (g * g'))⁻¹ ∈ N) (n : ℕ),
        (a (g * g') hgg' n).hom = (a g' hg' n).hom ≫ (a g hg n).hom) := by
  classical
  refine ⟨fun g hg n => ⟨U D n g hg, U D n g⁻¹ (norm_inv g hg), ?_, ?_⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩
  ·
    apply hom_ext D n
    intro B _ _ hB P
    rw [← Category.assoc, U_spec, U_spec, ← (Omega.action K₀ π).act_mul, inv_mul_cancel, (Omega.action K₀ π).act_one,
      Category.comp_id]
  ·
    apply hom_ext D n
    intro B _ _ hB P
    rw [← Category.assoc, U_spec, U_spec, ← (Omega.action K₀ π).act_mul, mul_inv_cancel, (Omega.action K₀ π).act_one,
      Category.comp_id]
  ·
    intro g hg n
    apply hom_ext D n
    intro B _ _ hB P
    show D.q n B hB P ≫ U D n g hg ≫ D.zb n = D.q n B hB P ≫ D.zb n
    rw [← Category.assoc, U_spec, q_act_zb]
  ·
    intro g hg n
    apply hom_ext D n
    intro B _ _ hB P
    show D.q n B hB P ≫ D.zt n ≫ U D (n + 1) g hg = D.q n B hB P ≫ U D n g hg ≫ D.zt n
    rw [← Category.assoc, ← D.q_zt n B hB (pow_succ_eq_zero hB) P, U_spec, D.q_zt n B hB (pow_succ_eq_zero hB),
      ← Category.assoc, U_spec]
  ·
    intro g hg n B _ _ hB P P' hPP'
    rw [isPullback_inv_iff] at hPP'
    show D.q n B hB P' = D.q n B hB P ≫ U D n g hg
    rw [hPP', U_spec]
  ·
    intro g hg n b hb
    show b = U D n g hg
    apply (exu D n g hg).unique
    · intro B _ _ hB P
      exact (hb B hB P _ ((isPullback_inv_iff B g P _).2 rfl)).symm
    · intro B _ _ hB P
      exact U_spec D n g hg B hB P
  ·
    intro g hg n hgN
    apply hom_ext D n
    intro B _ _ hB P
    show D.q n B hB P ≫ U D n g hg = D.q n B hB P ≫ 𝟙 _
    rw [U_spec, Category.comp_id]
    exact D.q_inv n B hB g hgN P _ ((isPullback_inv_iff B g P _).2 rfl)
  ·
    intro g hg g' hg' hgg' n
    apply hom_ext D n
    intro B _ _ hB P
    show D.q n B hB P ≫ U D n (g * g') hgg' = D.q n B hB P ≫ U D n g' hg' ≫ U D n g hg
    rw [U_spec, ← Category.assoc, U_spec, U_spec, (Omega.action K₀ π).act_mul]
