module
public import Definitions.Def_CerednikDrinfeld_MumfordPeriod
import Mathlib.Algebra.EuclideanDomain.Field
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Lean.Compiler.LCNF.Main
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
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
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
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
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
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
import Lean.Elab.Tactic.Ext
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
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Linter.EnvLinter.Frontend
import Std.Sync.Channel
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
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
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.EnvLinter.Basic
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
import Std.Async.IO
import Aesop.Tree.Data
import Batteries.Tactic.OpenPrivate
import Std.Time.DateTime.PlainDateTime
import Std.Time.Zoned.TimeZone
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_Mumford_PeriodDatum_exists_torsionEquiv

set_option autoImplicit false

open ModularCurve CerednikDrinfeld CerednikDrinfeld.Mumford

theorem solution
    {E V : Type} [Fintype E] [DecidableEq V] {D : DegeneracyData E V}
    {K L : Type} [Field K] [Field L] [Algebra K L] {ord : Additive Kˣ →+ ℤ}
    (P : PeriodDatum D K L ord) {p : ℕ} [Fact p.Prime] {ζ : Lˣ} (hζ : IsPrimitiveRoot ζ p) :
    ∃ e : ↥(Submodule.torsionBy ℤ ↥P.U (p : ℤ)) ≃ₗ[ℤ] (↥(ribbonKernel D) →ₗ[ℤ] ZMod p),
      ∀ (v : ↥(Submodule.torsionBy ℤ ↥P.U (p : ℤ))) (z : ↥(ribbonKernel D)),
        ((v : ↥P.U) : P.TorusPoints) z = Additive.ofMul (ζ ^ (e v z).val) := by
  have hp : p.Prime := Fact.out
  haveI : NeZero p := ⟨hp.ne_zero⟩

  have hmod : ∀ m : ℕ, ζ ^ (m % p) = ζ ^ m := by
    intro m
    conv_rhs => rw [← Nat.mod_add_div m p, pow_add, pow_mul, hζ.pow_eq_one, one_pow, mul_one]
  let χ : ZMod p →+ Additive Lˣ :=
    { toFun := fun a => Additive.ofMul (ζ ^ a.val)
      map_zero' := by simp only [ZMod.val_zero, pow_zero, ofMul_one]
      map_add' := by
        intro a b
        rw [ZMod.val_add, hmod, pow_add, ofMul_mul] }
  have hχ : ∀ a : ZMod p, χ a = Additive.ofMul (ζ ^ a.val) := fun a => rfl
  have hχp : ∀ a : ZMod p, p • χ a = 0 := by
    intro a
    rw [hχ, ← ofMul_pow, ← pow_mul, mul_comm, pow_mul, hζ.pow_eq_one, one_pow, ofMul_one]
  have hχinj : Function.Injective χ := by
    intro a b hab
    rw [hχ, hχ] at hab
    have h' : ζ ^ a.val = ζ ^ b.val := Additive.ofMul.injective hab
    exact ZMod.val_injective p (hζ.pow_inj (ZMod.val_lt a) (ZMod.val_lt b) h')

  set T := Submodule.torsionBy ℤ ↥P.U (p : ℤ) with hT
  have hval : ∀ (v : ↥T) (z : ↥(ribbonKernel D)),
      (Additive.toMul (((v : ↥P.U) : P.TorusPoints) z)) ^ p = 1 := by
    intro v z
    have hv : (p : ℤ) • (v : ↥P.U) = 0 := (Submodule.mem_torsionBy_iff (p : ℤ) (v : ↥P.U)).mp v.2
    have h1 : (p : ℤ) • ((v : ↥P.U) : P.TorusPoints) = 0 := by
      rw [← Submodule.coe_smul, hv, Submodule.coe_zero]
    have hv' := LinearMap.congr_fun h1 z
    rw [LinearMap.smul_apply, LinearMap.zero_apply, natCast_zsmul] at hv'
    have := congrArg Additive.toMul hv'
    rwa [toMul_nsmul, toMul_zero] at this

  have hlog : ∀ (v : ↥T) (z : ↥(ribbonKernel D)), ∃ i : ℕ, i < p ∧
      ζ ^ i = Additive.toMul (((v : ↥P.U) : P.TorusPoints) z) := by
    intro v z
    obtain ⟨i, hi, h⟩ := hζ.eq_pow_of_mem_rootsOfUnity
      ((mem_rootsOfUnity p _).mpr (hval v z))
    exact ⟨i, hi, h⟩
  choose lg hlg_lt hlg using hlog

  have hf : ∀ (v : ↥T) (z : ↥(ribbonKernel D)),
      χ ((lg v z : ℕ) : ZMod p) = ((v : ↥P.U) : P.TorusPoints) z := by
    intro v z
    rw [hχ, ZMod.val_cast_of_lt (hlg_lt v z), hlg, ofMul_toMul]

  let fv : ∀ v : ↥T, ↥(ribbonKernel D) →ₗ[ℤ] ZMod p := fun v =>
    (AddMonoidHom.mk' (fun z => ((lg v z : ℕ) : ZMod p)) (by
      intro z z'
      apply hχinj
      rw [map_add, hf, hf, hf, map_add])).toIntLinearMap
  have hfv : ∀ (v : ↥T) (z : ↥(ribbonKernel D)), fv v z = ((lg v z : ℕ) : ZMod p) := fun v z => rfl
  have hfvχ : ∀ (v : ↥T) (z : ↥(ribbonKernel D)), χ (fv v z) = ((v : ↥P.U) : P.TorusPoints) z := by
    intro v z; rw [hfv, hf]

  let e₀ : ↥T →ₗ[ℤ] (↥(ribbonKernel D) →ₗ[ℤ] ZMod p) :=
    (AddMonoidHom.mk' fv (by
      intro v v'
      refine LinearMap.ext fun z => ?_
      apply hχinj
      rw [LinearMap.add_apply, map_add, hfvχ, hfvχ, hfvχ]
      rfl)).toIntLinearMap
  have he₀ : ∀ v : ↥T, e₀ v = fv v := fun v => rfl

  have hinj : Function.Injective e₀ := by
    intro v v' h
    apply Subtype.ext; apply Subtype.ext
    refine LinearMap.ext fun z => ?_
    rw [← hfvχ v z, ← hfvχ v' z, ← he₀, ← he₀, h]
  have hsurj : Function.Surjective e₀ := by
    intro f
    let w : P.TorusPoints := χ.toIntLinearMap ∘ₗ f
    have hw : ∀ z, w z = χ (f z) := fun z => rfl
    have hpw : (p : ℤ) • w = 0 := by
      refine LinearMap.ext fun z => ?_
      rw [LinearMap.smul_apply, hw, natCast_zsmul, hχp, LinearMap.zero_apply]
    have hwU : w ∈ P.U := by
      simp only [PeriodDatum.U, Submodule.mem_comap]
      refine (Submodule.mem_torsion_iff _).mpr
        ⟨⟨(p : ℤ), mem_nonZeroDivisors_of_ne_zero (by exact_mod_cast hp.ne_zero)⟩, ?_⟩
      show (p : ℤ) • P.periodLattice.mkQ w = 0
      rw [← map_zsmul, hpw, map_zero]
    have hwT : (⟨w, hwU⟩ : ↥P.U) ∈ T := by
      rw [hT, Submodule.mem_torsionBy_iff]
      apply Subtype.ext
      exact hpw
    refine ⟨⟨⟨w, hwU⟩, hwT⟩, ?_⟩
    refine LinearMap.ext fun z => ?_
    apply hχinj
    rw [he₀, hfvχ]
    exact hw z
  refine ⟨LinearEquiv.ofBijective e₀ ⟨hinj, hsurj⟩, fun v z => ?_⟩
  rw [LinearEquiv.ofBijective_apply, he₀, ← hχ, hfvχ]
