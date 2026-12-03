import Definitions.Def_CerednikDrinfeld_DrinfeldHolomorphic
import Mathlib.ModelTheory.Graph
import Definitions.Def_CerednikDrinfeld_DrinfeldUpperHalfPlane
import Definitions.Def_CerednikDrinfeld_MumfordQuotient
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
namespace P2MW.S_CerednikDrinfeld_Omega_fracAct_prod_fracAct_eq_transfer_inv_mul

set_option autoImplicit false

open scoped MatrixGroups
open CerednikDrinfeld.Omega CerednikDrinfeld.Mumford

namespace NatOmegaTA

open CerednikDrinfeld

variable {G : Type} [Group G]

theorem transfer_eq_prod_section {A : Type} [CommGroup A] (Γ' : Subgroup G) [Γ'.FiniteIndex]
    [Fintype (G ⧸ Γ')] (s : G ⧸ Γ' → G) (hs : ∀ q : G ⧸ Γ', (QuotientGroup.mk (s q) : G ⧸ Γ') = q)
    (χ : ↥Γ' →* A) (γ : G)
    (hmem : ∀ q : G ⧸ Γ', (s (γ • q))⁻¹ * (γ * s q) ∈ Γ') :
    MonoidHom.transfer χ γ = ∏ q : G ⧸ Γ', χ ⟨(s (γ • q))⁻¹ * (γ * s q), hmem q⟩ := by
  classical

  obtain rfl : ‹Fintype (G ⧸ Γ')› = Γ'.fintypeQuotientOfFiniteIndex := Subsingleton.elim _ _
  letI : Fintype (G ⧸ Γ') := Γ'.fintypeQuotientOfFiniteIndex
  let T : Γ'.LeftTransversal := ⟨Set.range s, Subgroup.isComplement_range_left hs⟩
  have hT : ∀ q : G ⧸ Γ', ((T.2.leftQuotientEquiv q : G)) = s q :=
    fun q => Subgroup.IsComplement.leftQuotientEquiv_apply hs q
  rw [MonoidHom.transfer_def χ T γ, Subgroup.leftTransversals.diff]

  refine (Fintype.prod_equiv (MulAction.toPerm γ) _ _ fun q => ?_).symm
  congr 1
  apply Subtype.ext
  simp only [MulAction.toPerm_apply]
  rw [Subgroup.smul_apply_eq_smul_apply_inv_smul γ T (γ • q), inv_smul_smul, hT, hT, smul_eq_mul]

end NatOmegaTA

open NatOmegaTA CerednikDrinfeld in

theorem solution
    (K₀ : Type) [Field K₀] (K : Type) [Field K] [Algebra K₀ K] [DecidableEq K]
    {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀]
    (ϖ : PseudoUniformizer K₀ K) [IsDomain ↥(holRing ϖ)]
    {G : Type} [Group G] (ρ : G →* PGL(2, K₀))
    (Γ' : Subgroup G) [Γ'.FiniteIndex] [Fintype (G ⧸ Γ')] (s : G ⧸ Γ' → G) (hs : ∀ q : G ⧸ Γ', (QuotientGroup.mk (s q) : G ⧸ Γ') = q)
    (f : merField ϖ) (χ : ↥Γ' →* Kˣ)
    (hf : ∀ γ : ↥Γ', Mumford.fracAct PGL(2, K₀) ↥(holRing ϖ) (ρ γ) f =
      algebraMap K (merField ϖ) (((χ γ)⁻¹ : Kˣ) : K) * f) :
    ∀ γ : G, Mumford.fracAct PGL(2, K₀) ↥(holRing ϖ) (ρ γ)
        (∏ q : G ⧸ Γ', Mumford.fracAct PGL(2, K₀) ↥(holRing ϖ) (ρ (s q)) f) =
      algebraMap K (merField ϖ) (((MonoidHom.transfer χ γ)⁻¹ : Kˣ) : K) *
        ∏ q : G ⧸ Γ', Mumford.fracAct PGL(2, K₀) ↥(holRing ϖ) (ρ (s q)) f := by
  classical
  intro γ

  set Φ : PGL(2, K₀) → (merField ϖ ≃+* merField ϖ) := fun g => Mumford.fracAct PGL(2, K₀) ↥(holRing ϖ) g with hΦ
  have hcomp : ∀ (g h : G) (x : merField ϖ), Φ (ρ g) (Φ (ρ h) x) = Φ (ρ (g * h)) x := by
    intro g h x
    simp only [hΦ, map_mul, Mumford.fracAct_mul]
    rfl
  have hconst : ∀ (g : G) (c : K), Φ (ρ g) (algebraMap K (merField ϖ) c) = algebraMap K (merField ϖ) c := by
    intro g c
    have := Mumford.smul_algebraMap_const K PGL(2, K₀) ↥(holRing ϖ) (ρ g) c
    rwa [Mumford.frac_smul_def] at this

  have hmem : ∀ q : G ⧸ Γ', (s (γ • q))⁻¹ * (γ * s q) ∈ Γ' := by
    intro q
    rw [← QuotientGroup.eq, hs]
    conv_rhs => rw [← smul_eq_mul, ← MulAction.Quotient.smul_coe, hs]
  have hterm : ∀ q : G ⧸ Γ', Φ (ρ γ) (Φ (ρ (s q)) f) =
      algebraMap K (merField ϖ) (((χ ⟨_, hmem q⟩)⁻¹ : Kˣ) : K) * Φ (ρ (s (γ • q))) f := by
    intro q
    rw [hcomp]
    have hdec : γ * s q = s (γ • q) * ((s (γ • q))⁻¹ * (γ * s q)) := by group
    conv_lhs => rw [hdec]
    rw [← hcomp]
    have := hf ⟨_, hmem q⟩
    rw [show (ρ ((s (γ • q))⁻¹ * (γ * s q))) = ρ (↑(⟨(s (γ • q))⁻¹ * (γ * s q), hmem q⟩ : ↥Γ')) from rfl, this,
      map_mul, hconst]

  calc Φ (ρ γ) (∏ q : G ⧸ Γ', Φ (ρ (s q)) f)
      = ∏ q : G ⧸ Γ', Φ (ρ γ) (Φ (ρ (s q)) f) := map_prod (Φ (ρ γ)) _ _
    _ = ∏ q : G ⧸ Γ', (algebraMap K (merField ϖ) (((χ ⟨_, hmem q⟩)⁻¹ : Kˣ) : K) * Φ (ρ (s (γ • q))) f) :=
        Finset.prod_congr rfl fun q _ => hterm q
    _ = (∏ q : G ⧸ Γ', algebraMap K (merField ϖ) (((χ ⟨_, hmem q⟩)⁻¹ : Kˣ) : K)) *
          ∏ q : G ⧸ Γ', Φ (ρ (s (γ • q))) f := Finset.prod_mul_distrib
    _ = algebraMap K (merField ϖ) (((MonoidHom.transfer χ γ)⁻¹ : Kˣ) : K) *
          ∏ q : G ⧸ Γ', Φ (ρ (s q)) f := by
        congr 1
        · rw [← map_prod (algebraMap K (merField ϖ)), ← Units.coe_prod, Finset.prod_inv_distrib,
            transfer_eq_prod_section Γ' s hs χ γ hmem]
        · exact (Fintype.prod_equiv (MulAction.toPerm γ) _ _ fun q => rfl)
