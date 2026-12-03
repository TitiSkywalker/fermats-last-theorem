import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
import Mathlib.ModelTheory.Order
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_Algebra_PointDerivations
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
namespace P2MW.S_Algebra_PointDerivations_finite_and_finrank_eq_mul_of_surjective_of_ker

set_option autoImplicit false

universe u v w w'

open Algebra

theorem solution
    {k : Type u} {A : Type v} [Field k] [CommRing A] [Algebra k A] (ev : A →+* k)
    (hev : ev.comp (algebraMap k A) = RingHom.id k)
    (Ω : Type w) [AddCommGroup Ω] [Module k Ω] [Module.Finite k Ω]
    (π : ↥((RingHom.ker ev).restrictScalars k) →ₗ[k] Ω) (hπ : Function.Surjective π)
    (hπker : ∀ x : ↥((RingHom.ker ev).restrictScalars k), π x = 0 ↔ (x : A) ∈ (RingHom.ker ev) ^ 2)
    (M : Type w') [AddCommGroup M] [Module k M] [Module.Finite k M] :
    Module.Finite k ↥(Algebra.PointDerivations k A ev M) ∧
      Module.finrank k ↥(Algebra.PointDerivations k A ev M) = Module.finrank k Ω * Module.finrank k M := by
  have hevc : ∀ c : k, ev (algebraMap k A c) = c := fun c => RingHom.congr_fun hev c

  let evₗ : A →ₗ[k] k :=
    { toFun := ev, map_add' := ev.map_add, map_smul' := fun c a => by
        rw [PointDerivations.ev_smul hev, RingHom.id_apply, smul_eq_mul] }
  let ρ' : A →ₗ[k] A := LinearMap.id - (Algebra.linearMap k A).comp evₗ
  have hρ' : ∀ a : A, ρ' a ∈ (RingHom.ker ev).restrictScalars k := fun a => by
    show a - algebraMap k A (ev a) ∈ RingHom.ker ev
    rw [RingHom.mem_ker, map_sub, hevc, sub_self]
  let ρ : A →ₗ[k] ↥((RingHom.ker ev).restrictScalars k) := ρ'.codRestrict _ hρ'
  have hρ : ∀ a : A, (ρ a : A) = a - algebraMap k A (ev a) := fun a => rfl
  have hρmem : ∀ m : ↥((RingHom.ker ev).restrictScalars k), ρ (m : A) = m := fun m => by
    apply Subtype.ext
    have hm : ev (m : A) = 0 := m.2
    rw [hρ, hm, map_zero, sub_zero]

  have hD2 : ∀ (D : ↥(PointDerivations k A ev M)) (y : A), y ∈ RingHom.ker ev ^ 2 → (D : A →ₗ[k] M) y = 0 := by
    intro D y hy
    rw [pow_two] at hy
    refine Submodule.mul_induction_on hy (fun m hm n hn => ?_) (fun x y hx hy => by rw [map_add, hx, hy, add_zero])
    rw [D.2 m n, show ev m = 0 from hm, show ev n = 0 from hn, zero_smul, zero_smul, add_zero]

  have hkey : ∀ a b : A, π (ρ (a * b)) = ev a • π (ρ b) + ev b • π (ρ a) := by
    intro a b
    have hX : ((ρ (a * b) - ev a • ρ b - ev b • ρ a : ↥((RingHom.ker ev).restrictScalars k)) : A) ∈ RingHom.ker ev ^ 2 := by
      have hcalc : ((ρ (a * b) - ev a • ρ b - ev b • ρ a : ↥((RingHom.ker ev).restrictScalars k)) : A) = (ρ a : A) * (ρ b : A) := by
        simp only [Submodule.coe_sub, Submodule.coe_smul, hρ, Algebra.smul_def, map_mul]
        ring
      rw [hcalc, pow_two]
      exact Ideal.mul_mem_mul (ρ a).2 (ρ b).2
    have h0 := (hπker _).mpr hX
    rw [map_sub, map_sub, map_smul, map_smul] at h0
    rw [← sub_eq_zero, ← h0]
    abel

  let Ψ : (Ω →ₗ[k] M) →ₗ[k] ↥(PointDerivations k A ev M) :=
    { toFun := fun φ => ⟨φ ∘ₗ π ∘ₗ ρ, fun a b => by
        simp only [LinearMap.comp_apply]
        rw [hkey, map_add, map_smul, map_smul]⟩
      map_add' := fun φ φ' => by apply Subtype.ext; ext a; rfl
      map_smul' := fun c φ => by apply Subtype.ext; ext a; rfl }
  have hΨ : ∀ (φ : Ω →ₗ[k] M) (a : A), (Ψ φ : A →ₗ[k] M) a = φ (π (ρ a)) := fun φ a => rfl
  have hinj : Function.Injective Ψ := by
    intro φ φ' hφ
    ext ω
    obtain ⟨m, rfl⟩ := hπ ω
    have : (Ψ φ : A →ₗ[k] M) (m : A) = (Ψ φ' : A →ₗ[k] M) (m : A) := by rw [hφ]
    rw [hΨ, hΨ, hρmem] at this
    exact this
  have hsurj : Function.Surjective Ψ := by
    intro D
    obtain ⟨σ, hσ⟩ := LinearMap.exists_rightInverse_of_surjective π (LinearMap.range_eq_top.mpr hπ)
    refine ⟨(D : A →ₗ[k] M) ∘ₗ ((RingHom.ker ev).restrictScalars k).subtype ∘ₗ σ, ?_⟩
    apply Subtype.ext
    ext a
    rw [hΨ]
    simp only [LinearMap.comp_apply, Submodule.subtype_apply]
    have h1 : (D : A →ₗ[k] M) ((σ (π (ρ a)) - ρ a : ↥((RingHom.ker ev).restrictScalars k)) : A) = 0 := by
      refine hD2 D _ ((hπker _).mp ?_)
      have hc := LinearMap.congr_fun hσ (π (ρ a))
      rw [LinearMap.comp_apply, LinearMap.id_apply] at hc
      rw [map_sub, hc, sub_self]
    rw [Submodule.coe_sub, map_sub, sub_eq_zero] at h1
    rw [h1, hρ, map_sub, PointDerivations.apply_algebraMap D.2, sub_zero]
  let e : (Ω →ₗ[k] M) ≃ₗ[k] ↥(PointDerivations k A ev M) := LinearEquiv.ofBijective Ψ ⟨hinj, hsurj⟩
  refine ⟨Module.Finite.equiv e, ?_⟩
  rw [← e.finrank_eq, Module.finrank_linearMap]
