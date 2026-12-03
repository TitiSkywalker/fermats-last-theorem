import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib
import Definitions.Def_AlgebraicCurve_DivisorClassGroup
import Definitions.Def_AlgebraicCurve_FunctionFieldWeilPairingDivisorial
import Definitions.Def_EllipticCurve_TateModule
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
namespace P2MW.S_AlgebraicCurve_Pic0_weilPairing_tateModule_apply_eq_of_forall_pair_eq

set_option autoImplicit false

open AlgebraicCurve

theorem solution
    (K F F' : Type) [Field K] [Field F] [Algebra K F] [Field F'] [Algebra K F']
    [HasPrincipalDivisors K F] [HasPrincipalDivisors K F']
    (ℓ : ℕ) [Fact ℓ.Prime]
    (ζ : ℕ → K) (hζ : ∀ n : ℕ, IsPrimitiveRoot (ζ n) (ℓ ^ n))

    (e : TateModule ℓ (Pic0 K F) →ₗ[ℤ_[ℓ]] TateModule ℓ (Pic0 K F) →ₗ[ℤ_[ℓ]] ℤ_[ℓ])
    (he : ∀ (n : ℕ) (W : DivisorialWeilPairingData K F (ℓ ^ n))
        (a b : TateModule ℓ (Pic0 K F)) (a' b' : Pic0.torsion K F (ℓ ^ n)),
        (a' : Pic0 K F) = (a : ℕ → Pic0 K F) n →
        (b' : Pic0 K F) = (b : ℕ → Pic0 K F) n →
        W.pair a' b' = ζ n ^ ((e a b).appr n))
    (e' : TateModule ℓ (Pic0 K F') →ₗ[ℤ_[ℓ]] TateModule ℓ (Pic0 K F') →ₗ[ℤ_[ℓ]] ℤ_[ℓ])
    (he' : ∀ (n : ℕ) (W' : DivisorialWeilPairingData K F' (ℓ ^ n))
        (a b : TateModule ℓ (Pic0 K F')) (a' b' : Pic0.torsion K F' (ℓ ^ n)),
        (a' : Pic0 K F') = (a : ℕ → Pic0 K F') n →
        (b' : Pic0 K F') = (b : ℕ → Pic0 K F') n →
        W'.pair a' b' = ζ n ^ ((e' a b).appr n))

    (hW : ∀ n : ℕ, Nonempty (DivisorialWeilPairingData K F (ℓ ^ n)))
    (hW' : ∀ n : ℕ, Nonempty (DivisorialWeilPairingData K F' (ℓ ^ n)))

    (S : Pic0 K F →+ Pic0 K F') (T : Pic0 K F' →+ Pic0 K F)
    (hST : ∀ (n : ℕ) (W : DivisorialWeilPairingData K F (ℓ ^ n))
        (W' : DivisorialWeilPairingData K F' (ℓ ^ n))
        (x Ty : Pic0.torsion K F (ℓ ^ n)) (Sx y : Pic0.torsion K F' (ℓ ^ n)),
        (Sx : Pic0 K F') = S (x : Pic0 K F) →
        (Ty : Pic0 K F) = T (y : Pic0 K F') →
        W'.pair Sx y = W.pair x Ty)

    (CS : TateModule ℓ (Pic0 K F) →ₗ[ℤ_[ℓ]] TateModule ℓ (Pic0 K F'))
    (hCS : ∀ (a : TateModule ℓ (Pic0 K F)) (n : ℕ),
        ((CS a : TateModule ℓ (Pic0 K F')) : ℕ → Pic0 K F') n = S ((a : ℕ → Pic0 K F) n))
    (CT : TateModule ℓ (Pic0 K F') →ₗ[ℤ_[ℓ]] TateModule ℓ (Pic0 K F))
    (hCT : ∀ (b : TateModule ℓ (Pic0 K F')) (n : ℕ),
        ((CT b : TateModule ℓ (Pic0 K F)) : ℕ → Pic0 K F) n = T ((b : ℕ → Pic0 K F') n))
    (a : TateModule ℓ (Pic0 K F)) (b : TateModule ℓ (Pic0 K F')) :
    e' (CS a) b = e a (CT b) := by
  refine PadicInt.ext_of_toZModPow.mp (fun n => ?_)
  obtain ⟨W⟩ := hW n
  obtain ⟨W'⟩ := hW' n

  set x : Pic0.torsion K F (ℓ ^ n) :=
    ⟨(a : ℕ → Pic0 K F) n, Pic0.mem_torsion.mpr (TateModule.torsion a n)⟩ with hx
  set y : Pic0.torsion K F' (ℓ ^ n) :=
    ⟨(b : ℕ → Pic0 K F') n, Pic0.mem_torsion.mpr (TateModule.torsion b n)⟩ with hy
  set Sx : Pic0.torsion K F' (ℓ ^ n) :=
    ⟨((CS a : TateModule ℓ (Pic0 K F')) : ℕ → Pic0 K F') n,
      Pic0.mem_torsion.mpr (TateModule.torsion (CS a) n)⟩ with hSx
  set Ty : Pic0.torsion K F (ℓ ^ n) :=
    ⟨((CT b : TateModule ℓ (Pic0 K F)) : ℕ → Pic0 K F) n,
      Pic0.mem_torsion.mpr (TateModule.torsion (CT b) n)⟩ with hTy
  have h1 : W'.pair Sx y = ζ n ^ ((e' (CS a) b).appr n) := he' n W' (CS a) b Sx y rfl rfl
  have h2 : W.pair x Ty = ζ n ^ ((e a (CT b)).appr n) := he n W a (CT b) x Ty rfl rfl
  have h3 : W'.pair Sx y = W.pair x Ty := hST n W W' x Ty Sx y (hCS a n) (hCT b n)
  have h4 : ζ n ^ ((e' (CS a) b).appr n) = ζ n ^ ((e a (CT b)).appr n) := by
    rw [← h1, h3, h2]
  have h5 : (e' (CS a) b).appr n ≡ (e a (CT b)).appr n [MOD ℓ ^ n] := by
    have h6 := ((hζ n).isOfFinOrder (NeZero.ne _)).pow_inj_mod.mp h4
    rwa [← (hζ n).eq_orderOf] at h6
  show PadicInt.toZModPow n (e' (CS a) b) = PadicInt.toZModPow n (e a (CT b))
  rw [TateModule.toZModPow_eq_appr, TateModule.toZModPow_eq_appr]
  exact (ZMod.natCast_eq_natCast_iff _ _ _).mpr h5
