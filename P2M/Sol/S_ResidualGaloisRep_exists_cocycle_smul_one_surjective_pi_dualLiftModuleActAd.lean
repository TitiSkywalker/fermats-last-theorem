import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Polynomial.Basic
import Mathlib
import Definitions.Def_GaloisRep_AdZero
import Definitions.Def_GroupCohomology_TangentSpace
import Definitions.Def_ExtEndgame_ProductionDatum
import Definitions.Def_GaloisRep_LocalFlatClasses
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
namespace P2MW.S_ResidualGaloisRep_exists_cocycle_smul_one_surjective_pi_dualLiftModuleActAd

set_option autoImplicit false

open CategoryTheory groupCohomology TrivSqZeroExt ExtCitation
open scoped TensorProduct

theorem solution
    {k : Type} [Field k] (p : ℕ) [Fact p.Prime] (ρbar : ResidualGaloisRep k)
    (ℓ : ℕ) [Fact ℓ.Prime] [CharP k ℓ]
    (χ : primeLocalGaloisGroup (pPrime p) →* Multiplicative (ZMod ℓ)) (hχ : Function.Surjective χ) :
    ∃ (a : primeLocalGaloisGroup (pPrime p) → k)
      (c : cocycles₁ (Rep.res (primeLocalToGlobal (pPrime p)) (Rep.of ρbar.adRep))),
      (∀ σ, (c : primeLocalGaloisGroup (pPrime p) → Module.End k ρbar.V) σ =
          a σ • (1 : Module.End k ρbar.V)) ∧
      (∃ σ, a σ ≠ 0) ∧ (∀ σ τ, a (σ * τ) = a σ + a τ) ∧
      ∃ π : (ZMod ℓ → ρbar.V) →+ ρbar.V × ρbar.V, Function.Surjective π ∧
        ∀ (σ : primeLocalGaloisGroup (pPrime p)) (F : ZMod ℓ → ρbar.V),
          π (fun i => ρbar.ρ (primeLocalToGlobal (pPrime p) σ) (F (i - Multiplicative.toAdd (χ σ)))) =
            ρbar.dualLiftModuleActAd p c σ (π F) := by
  classical

  let ι : ZMod ℓ →+* k := ZMod.castHom (dvd_refl ℓ) k
  let a : primeLocalGaloisGroup (pPrime p) → k := fun σ => ι (Multiplicative.toAdd (χ σ))
  have ha_mul : ∀ σ τ, a (σ * τ) = a σ + a τ := by
    intro σ τ
    simp only [a, map_mul, toAdd_mul, map_add]

  let A := Rep.res (primeLocalToGlobal (pPrime p)) (Rep.of ρbar.adRep)
  have hfix : ∀ (g : primeLocalGaloisGroup (pPrime p)) (t : k),
      A.ρ g (t • (1 : Module.End k ρbar.V)) = t • (1 : Module.End k ρbar.V) := by
    intro g t
    rw [map_smul]
    congr 1
    change ρbar.adRep (primeLocalToGlobal (pPrime p) g) (1 : Module.End k ρbar.V) = 1
    rw [ResidualGaloisRep.adRep_apply, mul_one, ← map_mul, mul_inv_cancel, map_one]

  let cf : primeLocalGaloisGroup (pPrime p) → Module.End k ρbar.V := fun σ => a σ • 1
  have hcf : cf ∈ cocycles₁ A := by
    rw [mem_cocycles₁_iff]
    intro g h
    change a (g * h) • (1 : Module.End k ρbar.V) = A.ρ g (a h • (1 : Module.End k ρbar.V)) + a g • 1
    rw [hfix, ha_mul, add_smul, add_comm]
  let c : cocycles₁ A := ⟨cf, hcf⟩
  have hcσ : ∀ σ, (c : primeLocalGaloisGroup (pPrime p) → Module.End k ρbar.V) σ = a σ • 1 :=
    fun σ => rfl

  have ha_ne : ∃ σ, a σ ≠ 0 := by
    obtain ⟨σ, hσ⟩ := hχ (Multiplicative.ofAdd 1)
    refine ⟨σ, ?_⟩
    simp only [a, hσ, toAdd_ofAdd, map_one]
    exact one_ne_zero

  let π : (ZMod ℓ → ρbar.V) →+ ρbar.V × ρbar.V :=
    { toFun := fun F => (∑ i, F i, ∑ i, ι i • F i)
      map_zero' := by simp
      map_add' := fun F F' => by
        simp only [Pi.add_apply, smul_add, Finset.sum_add_distrib, Prod.mk_add_mk] }
  have hπ_apply : ∀ F, π F = (∑ i, F i, ∑ i, ι i • F i) := fun F => rfl

  have hsum_single : ∀ (j : ZMod ℓ) (x : ρbar.V), ∑ i, (Pi.single j x : ZMod ℓ → ρbar.V) i = x := by
    intro j x
    rw [Finset.sum_eq_single j (fun i _ hi => by simp [Pi.single_apply, hi]) (by simp)]
    simp
  have hsum_single' : ∀ (j : ZMod ℓ) (x : ρbar.V),
      ∑ i, ι i • (Pi.single j x : ZMod ℓ → ρbar.V) i = ι j • x := by
    intro j x
    rw [Finset.sum_eq_single j (fun i _ hi => by simp [Pi.single_apply, hi]) (by simp)]
    simp
  have hπ_surj : Function.Surjective π := by
    rintro ⟨v, w⟩
    refine ⟨Pi.single 0 (v - w) + Pi.single 1 w, ?_⟩
    rw [map_add, hπ_apply, hπ_apply, hsum_single, hsum_single, hsum_single', hsum_single',
      Prod.mk_add_mk, map_zero, map_one, zero_smul, one_smul, zero_add, sub_add_cancel]
  refine ⟨a, c, hcσ, ha_ne, ha_mul, π, hπ_surj, ?_⟩
  intro σ F
  set s : ZMod ℓ := Multiplicative.toAdd (χ σ) with hs
  set R : Module.End k ρbar.V := ρbar.ρ (primeLocalToGlobal (pPrime p) σ) with hR

  have h1 : ∑ i, R (F (i - s)) = R (∑ i, F i) := by
    rw [map_sum]
    exact Equiv.sum_comp (Equiv.subRight s) (fun i => R (F i))
  have h2 : ∑ i, ι i • R (F (i - s)) = R (∑ i, ι i • F i) + a σ • R (∑ i, F i) := by
    have : ∑ i, ι i • R (F (i - s)) = ∑ j, ι (j + s) • R (F j) := by
      rw [← Equiv.sum_comp (Equiv.addRight s) (fun i => ι i • R (F (i - s)))]
      refine Finset.sum_congr rfl fun j _ => ?_
      simp [Equiv.coe_addRight, add_sub_cancel_right]
    rw [this]
    simp only [map_add, add_smul, Finset.sum_add_distrib, map_sum, map_smul, Finset.smul_sum]
    rfl
  rw [hπ_apply, hπ_apply, h1, h2]

  change _ = (R (∑ i, F i), ((c : primeLocalGaloisGroup (pPrime p) → Module.End k ρbar.V) σ) (R (∑ i, F i))
      + R (∑ i, ι i • F i))
  rw [hcσ, LinearMap.smul_apply, Module.End.one_apply, add_comm (a σ • _)]
