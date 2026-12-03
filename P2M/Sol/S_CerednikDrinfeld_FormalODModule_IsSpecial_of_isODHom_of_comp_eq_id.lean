import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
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
namespace P2MW.S_CerednikDrinfeld_FormalODModule_IsSpecial_of_isODHom_of_comp_eq_id

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal

namespace IsoInvAux

open MvFormalGroup

variable {p : ℕ} [Fact p.Prime] {B : Type} [CommRing B]

theorem linearPart_comp (ψ φ : Series B) (hφ : ∀ i, MvPowerSeries.constantCoeff (φ i) = 0) :
    linearPart (ψ.comp φ) = linearPart ψ * linearPart φ := by
  show linearPart (fun i => MvPowerSeries.subst φ (ψ i)) = _
  exact linearPart_subst hφ ψ

theorem linearPart_id : linearPart (Series.id B) = (1 : Matrix (Fin 2) (Fin 2) B) := by
  show linearPart (fun i : Fin 2 => (MvPowerSeries.X i : MvPowerSeries (Fin 2) B)) = 1
  exact linearPart_X

end IsoInvAux

theorem solution
    {p : ℕ} [Fact p.Prime] {B : Type} [CommRing B] (j : Zp2 p →+* B)
    (Y Y' : FormalODModule p B) (u v : Series B)
    (hu : FormalODModule.IsODHom Y Y' u) (hv : FormalODModule.IsODHom Y' Y v)
    (hvu : v.comp u = Series.id B) (huv : u.comp v = Series.id B)
    (hY : Y.IsSpecial j) : Y'.IsSpecial j := by
  classical
  have hu0 : ∀ i, MvPowerSeries.constantCoeff (u i) = 0 := hu.constantCoeff
  have hv0 : ∀ i, MvPowerSeries.constantCoeff (v i) = 0 := hv.constantCoeff

  have hLvu : MvFormalGroup.linearPart v * MvFormalGroup.linearPart u = 1 := by
    rw [← IsoInvAux.linearPart_comp v u hu0, hvu, IsoInvAux.linearPart_id]
  have hLuv : MvFormalGroup.linearPart u * MvFormalGroup.linearPart v = 1 := by
    rw [← IsoInvAux.linearPart_comp u v hv0, huv, IsoInvAux.linearPart_id]

  have hint : ∀ a : Zp2 p, MvFormalGroup.linearPart u * MvFormalGroup.linearPart (Y.act a) =
      MvFormalGroup.linearPart (Y'.act a) * MvFormalGroup.linearPart u := by
    intro a
    rw [← IsoInvAux.linearPart_comp u (Y.act a) (Y.isLawHom_act a).1, hu.2.1 a, IsoInvAux.linearPart_comp _ u hu0]

  let T : Y.Lie →ₗ[B] Y'.Lie := Matrix.mulVecLin (MvFormalGroup.linearPart u)
  let T' : Y'.Lie →ₗ[B] Y.Lie := Matrix.mulVecLin (MvFormalGroup.linearPart v)
  have hTT' : T ∘ₗ T' = LinearMap.id := by
    show Matrix.mulVecLin _ ∘ₗ Matrix.mulVecLin _ = LinearMap.id
    rw [← Matrix.mulVecLin_mul, hLuv, Matrix.mulVecLin_one]
  have hT'T : T' ∘ₗ T = LinearMap.id := by
    show Matrix.mulVecLin _ ∘ₗ Matrix.mulVecLin _ = LinearMap.id
    rw [← Matrix.mulVecLin_mul, hLvu, Matrix.mulVecLin_one]
  let e : Y.Lie ≃ₗ[B] Y'.Lie := LinearEquiv.ofLinear T T' hTT' hT'T
  have he : (e : Y.Lie →ₗ[B] Y'.Lie) = T := rfl

  have hact : ∀ (a : Zp2 p) (m : Y.Lie), Y'.lieAct a (T m) = T (Y.lieAct a m) := by
    intro a m
    show Matrix.mulVecLin _ (Matrix.mulVecLin _ m) = Matrix.mulVecLin _ (Matrix.mulVecLin _ m)
    rw [← LinearMap.comp_apply, ← Matrix.mulVecLin_mul, ← LinearMap.comp_apply, ← Matrix.mulVecLin_mul, hint]

  have hker : ∀ (c : Zp2 p → B) (m : Y.Lie),
      (∀ a, m ∈ LinearMap.ker (Y.lieAct a - c a • LinearMap.id)) ↔
        (∀ a, T m ∈ LinearMap.ker (Y'.lieAct a - c a • LinearMap.id)) := by
    intro c m
    refine forall_congr' fun a => ?_
    rw [LinearMap.mem_ker, LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.sub_apply, LinearMap.smul_apply,
      LinearMap.smul_apply, LinearMap.id_apply, LinearMap.id_apply, hact, ← map_smul, ← map_sub]
    exact (map_eq_zero_iff T (show Function.Injective T from e.injective)).symm
  have hmap : ∀ (c : Zp2 p → B),
      (⨅ a, LinearMap.ker (Y'.lieAct a - c a • LinearMap.id)) =
        (⨅ a, LinearMap.ker (Y.lieAct a - c a • LinearMap.id)).map (e : Y.Lie →ₗ[B] Y'.Lie) := by
    intro c
    ext m'
    rw [Submodule.mem_iInf, Submodule.mem_map]
    constructor
    · intro h
      refine ⟨e.symm m', ?_, e.apply_symm_apply m'⟩
      rw [Submodule.mem_iInf, hker]
      intro a
      have : T (e.symm m') = m' := e.apply_symm_apply m'
      rw [this]; exact h a
    · rintro ⟨m, hm, rfl⟩
      rw [Submodule.mem_iInf, hker] at hm
      exact hm
  have hZ : Y'.lieZero j = (Y.lieZero j).map (e : Y.Lie →ₗ[B] Y'.Lie) := hmap (fun a => j a)
  have hO : Y'.lieOne j = (Y.lieOne j).map (e : Y.Lie →ₗ[B] Y'.Lie) := hmap (fun a => j (WittVector.frobenius a))
  obtain ⟨hc, hi0, hi1⟩ := hY
  refine ⟨?_, ?_, ?_⟩
  · rw [hZ, hO]
    exact (Submodule.orderIsoMapComap e).isCompl hc
  · rw [hZ]
    haveI := hi0
    exact Module.Invertible.congr (Submodule.equivMapOfInjective (e : Y.Lie →ₗ[B] Y'.Lie) e.injective (Y.lieZero j))
  · rw [hO]
    haveI := hi1
    exact Module.Invertible.congr (Submodule.equivMapOfInjective (e : Y.Lie →ₗ[B] Y'.Lie) e.injective (Y.lieOne j))
