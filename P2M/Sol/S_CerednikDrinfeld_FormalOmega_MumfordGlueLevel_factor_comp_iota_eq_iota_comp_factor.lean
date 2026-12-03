import Definitions.Def_CerednikDrinfeld_MumfordGlueLevel
import Mathlib.Topology.Algebra.Localization
import Mathlib.Topology.Algebra.Ring.Compact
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_MumfordGlueLevel_factor_comp_iota_eq_iota_comp_factor

set_option autoImplicit false

open scoped TensorProduct MatrixGroups
open CategoryTheory AlgebraicGeometry LT.LatticeTree CerednikDrinfeld CerednikDrinfeld.FormalOmega

noncomputable section

namespace MGLT3

section Notation
variable (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (r n : ℕ)

abbrev An : Type := (chartERing 𝒪 π r) ⧸ (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (n + 1)})

abbrev Vn : Type := chartVRing 𝒪 r ⧸ Ideal.span {(algebraMap 𝒪 (chartVRing 𝒪 r) π) ^ (n + 1)}
abbrev xiq : An 𝒪 π r n := Ideal.Quotient.mk _ (chartERing.ξ 𝒪 π r)
abbrev etaq : An 𝒪 π r n := Ideal.Quotient.mk _ (chartERing.η 𝒪 π r)
abbrev zetaq : Vn 𝒪 π r n := Ideal.Quotient.mk _ (chartVRing.ζ 𝒪 r)

theorem algHom_An_ext (n : ℕ) {B : Type} [CommRing B] [Algebra 𝒪 B] {x x' : An 𝒪 π r n →ₐ[𝒪] B}
    (hξ : x (xiq 𝒪 π r n) = x' (xiq 𝒪 π r n)) (hη : x (etaq 𝒪 π r n) = x' (etaq 𝒪 π r n)) : x = x' := by
  apply Ideal.Quotient.algHom_ext
  apply (chartERing.corepEquiv 𝒪 π r B).injective
  apply Subtype.ext
  rw [chartERing.corepEquiv_apply_val, chartERing.corepEquiv_apply_val]
  exact Prod.ext hξ hη

theorem isUnit_zetaq [Fact r.Prime] (n : ℕ) : IsUnit (zetaq 𝒪 π r n) := by
  have h := (chartVRing.isUnit_ζ_pow_sub 𝒪 r).map (Ideal.Quotient.mk (Ideal.span {(algebraMap 𝒪 (chartVRing 𝒪 r) π) ^ (n + 1)}))
  have hr : 1 ≤ r := (Fact.out : r.Prime).one_lt.le
  have : chartVRing.ζ 𝒪 r ^ r - chartVRing.ζ 𝒪 r = chartVRing.ζ 𝒪 r * (chartVRing.ζ 𝒪 r ^ (r - 1) - 1) := by
    rw [mul_sub, mul_one, ← pow_succ', Nat.sub_add_cancel hr]
  rw [this, map_mul] at h
  exact isUnit_of_mul_isUnit_left h

end Notation

end MGLT3

end

open MGLT3 in
theorem solution
    {r : ℕ} [Fact r.Prime]
    (𝒪 : Type) [CommRing 𝒪] [IsDomain 𝒪] (hdvr : IsDiscreteValuationRing 𝒪)
    (π : 𝒪) (hπ : Irreducible π) (hres : Nat.card (𝒪 ⧸ Ideal.span {π}) = r)
    (K₀ : Type) [Field K₀] [Algebra 𝒪 K₀] [IsFractionRing 𝒪 K₀]
    (g₁ : Matrix.GeneralLinearGroup (Fin 2) K₀) (hg₁ : (g₁ : Matrix (Fin 2) (Fin 2) K₀) = Matrix.diagonal ![algebraMap 𝒪 K₀ π, 1])
    (N : Subgroup (PGL(2, K₀))) (n : ℕ)
    (L : MumfordGlueLevel 𝒪 π K₀ r g₁ N n) (L' : MumfordGlueLevel 𝒪 π K₀ r g₁ N (n + 1)) :
    (Ideal.Quotient.factor (Ideal.span_singleton_le_span_singleton.mpr
        (pow_dvd_pow (algebraMap 𝒪 (chartVRing 𝒪 r) π) (Nat.le_succ (n + 1))))).comp L'.ι.toRingHom =
      L.ι.toRingHom.comp (Ideal.Quotient.factor (Ideal.span_singleton_le_span_singleton.mpr
        (pow_dvd_pow (algebraMap 𝒪 (chartERing 𝒪 π r) π) (Nat.le_succ (n + 1))))) := by

  let fA : An 𝒪 π r (n + 1) →ₐ[𝒪] An 𝒪 π r n := Ideal.Quotient.factorₐ 𝒪
    (Ideal.span_singleton_le_span_singleton.mpr (pow_dvd_pow (algebraMap 𝒪 (chartERing 𝒪 π r) π) (Nat.le_succ (n + 1))))
  let fV : Vn 𝒪 π r (n + 1) →ₐ[𝒪] Vn 𝒪 π r n := Ideal.Quotient.factorₐ 𝒪
    (Ideal.span_singleton_le_span_singleton.mpr (pow_dvd_pow (algebraMap 𝒪 (chartVRing 𝒪 r) π) (Nat.le_succ (n + 1))))
  have hfAξ : fA (xiq 𝒪 π r (n + 1)) = xiq 𝒪 π r n := rfl
  have hfAη : fA (etaq 𝒪 π r (n + 1)) = etaq 𝒪 π r n := rfl
  have hfVζ : fV (zetaq 𝒪 π r (n + 1)) = zetaq 𝒪 π r n := rfl
  have key : fV.comp L'.ι = L.ι.comp fA := by
    apply algHom_An_ext 𝒪 π r (n + 1)
    · show fV (L'.ι (xiq 𝒪 π r (n + 1))) = L.ι (fA (xiq 𝒪 π r (n + 1)))
      rw [hfAξ]
      change fV (L'.ι (Ideal.Quotient.mk _ (chartERing.ξ 𝒪 π r))) = L.ι (Ideal.Quotient.mk _ (chartERing.ξ 𝒪 π r))
      rw [L'.ι_ξ, L.ι_ξ]
      exact hfVζ
    · show fV (L'.ι (etaq 𝒪 π r (n + 1))) = L.ι (fA (etaq 𝒪 π r (n + 1)))
      rw [hfAη]
      have hu := isUnit_zetaq 𝒪 π r n
      refine (hu.mul_left_inj).mp ?_
      change fV (L'.ι (Ideal.Quotient.mk _ (chartERing.η 𝒪 π r))) * zetaq 𝒪 π r n =
        L.ι (Ideal.Quotient.mk _ (chartERing.η 𝒪 π r)) * Ideal.Quotient.mk _ (chartVRing.ζ 𝒪 r)
      rw [L.ι_η, ← hfVζ, ← map_mul]
      change fV (L'.ι (Ideal.Quotient.mk _ (chartERing.η 𝒪 π r)) * Ideal.Quotient.mk _ (chartVRing.ζ 𝒪 r)) = _
      rw [L'.ι_η, AlgHom.commutes]
  exact RingHom.ext fun a => AlgHom.congr_fun key a
