import Definitions.Def_LanglandsTunnell_RankinSelbergEuler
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
namespace P2MW.S_LanglandsTunnell_RankinSelberg_hasProd_inv_eval_inducedEulerPoly_of_hasProd

set_option autoImplicit false

open IsDedekindDomain NumberField Polynomial
open LanglandsTunnell.RankinSelberg

section rsRegroupHelpers

variable (F K : Type) [Field F] [NumberField F] [Field K] [NumberField K] [Algebra (𝓞 F) (𝓞 K)]

private theorem rsRegroup_algebraMap_injective : Function.Injective (algebraMap (𝓞 F) (𝓞 K)) := by
  rw [RingHom.injective_iff_ker_eq_bot]
  by_contra hne
  have hmem := Ideal.absNorm_mem (RingHom.ker (algebraMap (𝓞 F) (𝓞 K)))
  have hnz : Ideal.absNorm (RingHom.ker (algebraMap (𝓞 F) (𝓞 K))) ≠ 0 := by
    rw [Ne, Ideal.absNorm_eq_zero_iff]
    exact hne
  rw [RingHom.mem_ker, map_natCast] at hmem
  exact hnz (Nat.cast_eq_zero.mp hmem)

private theorem rsRegroup_isTorsionFree : Module.IsTorsionFree (𝓞 F) (𝓞 K) :=
  (Module.isTorsionFree_iff_algebraMap_injective ..).mpr (rsRegroup_algebraMap_injective F K)

variable [Algebra.IsIntegral (𝓞 F) (𝓞 K)]

private theorem rsRegroup_primeFibre_finite (p : HeightOneSpectrum (𝓞 F)) : (primeFibre F K p).Finite := by
  haveI := rsRegroup_isTorsionFree F K
  haveI : p.asIdeal.IsMaximal := p.isPrime.isMaximal p.ne_bot
  have hfin : (Ideal.primesOver p.asIdeal (𝓞 K)).Finite := IsDedekindDomain.primesOver_finite p.asIdeal (𝓞 K)
  refine (hfin.preimage (f := fun 𝔓 : HeightOneSpectrum (𝓞 K) => 𝔓.asIdeal) ?_).subset ?_
  · intro a _ b _ hab
    exact HeightOneSpectrum.ext hab
  · intro 𝔓 h𝔓
    rw [mem_primeFibre] at h𝔓
    show 𝔓.asIdeal ∈ Ideal.primesOver p.asIdeal (𝓞 K)
    refine ⟨𝔓.isPrime, ⟨?_⟩⟩
    rw [← h𝔓]
    rfl

private theorem rsRegroup_absNorm_eq (𝔓 : HeightOneSpectrum (𝓞 K)) :
    Ideal.absNorm 𝔓.asIdeal =
      Ideal.absNorm (𝔓.under (𝓞 F)).asIdeal ^ ((𝔓.under (𝓞 F)).asIdeal.inertiaDeg' 𝔓.asIdeal) := by
  haveI : Module.Finite (𝓞 F) (𝓞 K) := Module.Finite.of_restrictScalars_finite ℤ (𝓞 F) (𝓞 K)
  haveI : 𝔓.asIdeal.LiesOver (𝔓.under (𝓞 F)).asIdeal := ⟨rfl⟩
  exact Ideal.absNorm_eq_pow_inertiaDeg_of_liesOver 𝔓.asIdeal (𝔓.under (𝓞 F)).asIdeal
    (𝔓.under (𝓞 F)).isPrime (𝔓.under (𝓞 F)).ne_bot

private theorem rsRegroup_eval_inducedFactor (c : HeightOneSpectrum (𝓞 K) → ℂ) (s : ℂ) (𝔓 : HeightOneSpectrum (𝓞 K)) :
    (inducedFactor F c 𝔓).eval (((Ideal.absNorm (𝔓.under (𝓞 F)).asIdeal : ℕ) : ℂ) ^ (-s)) =
      1 - c 𝔓 * ((Ideal.absNorm 𝔓.asIdeal : ℕ) : ℂ) ^ (-s) := by
  simp only [inducedFactor, eval_sub, eval_mul, eval_C, eval_pow, eval_X]
  congr 2
  rw [rsRegroup_absNorm_eq F K 𝔓, Nat.cast_pow, ← Complex.natCast_cpow_natCast_mul, ← Complex.cpow_nat_mul]

private theorem rsRegroup_factor_eq (c : HeightOneSpectrum (𝓞 K) → ℂ) (s : ℂ) (p : HeightOneSpectrum (𝓞 F)) :
    ((inducedEulerPoly F c p).eval (((Ideal.absNorm p.asIdeal : ℕ) : ℂ) ^ (-s)))⁻¹ =
      ∏ 𝔓 ∈ (rsRegroup_primeFibre_finite F K p).toFinset,
        (1 - c 𝔓 * ((Ideal.absNorm 𝔓.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹ := by
  unfold inducedEulerPoly
  rw [finprod_mem_eq_finite_toFinset_prod _ (rsRegroup_primeFibre_finite F K p), eval_prod,
    ← Finset.prod_inv_distrib]
  refine Finset.prod_congr rfl fun 𝔓 h𝔓 => ?_
  rw [Set.Finite.mem_toFinset, mem_primeFibre] at h𝔓
  rw [← h𝔓, rsRegroup_eval_inducedFactor F K c s 𝔓]

end rsRegroupHelpers

theorem solution
    (F K : Type) [Field F] [NumberField F] [Field K] [NumberField K] [Algebra (𝓞 F) (𝓞 K)]
    [Algebra.IsIntegral (𝓞 F) (𝓞 K)] (c : HeightOneSpectrum (𝓞 K) → ℂ) (s Z : ℂ)
    (h : HasProd (fun 𝔓 : HeightOneSpectrum (𝓞 K) =>
      (1 - c 𝔓 * ((Ideal.absNorm 𝔓.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹) Z) :
    HasProd (fun p : HeightOneSpectrum (𝓞 F) =>
      ((inducedEulerPoly F c p).eval (((Ideal.absNorm p.asIdeal : ℕ) : ℂ) ^ (-s)))⁻¹) Z := by
  classical
  let e := Equiv.sigmaFiberEquiv (fun 𝔓 : HeightOneSpectrum (𝓞 K) => 𝔓.under (𝓞 F))
  have h2 := (e.hasProd_iff).mpr h
  refine HasProd.sigma h2 fun p => ?_
  haveI : Finite {𝔓 : HeightOneSpectrum (𝓞 K) // 𝔓.under (𝓞 F) = p} := (rsRegroup_primeFibre_finite F K p).to_subtype
  haveI := Fintype.ofFinite {𝔓 : HeightOneSpectrum (𝓞 K) // 𝔓.under (𝓞 F) = p}
  rw [rsRegroup_factor_eq F K c s p,
    Finset.prod_subtype (rsRegroup_primeFibre_finite F K p).toFinset (p := fun 𝔓 => 𝔓.under (𝓞 F) = p)
      (fun 𝔓 => by rw [Set.Finite.mem_toFinset, mem_primeFibre])]
  exact hasProd_fintype _
