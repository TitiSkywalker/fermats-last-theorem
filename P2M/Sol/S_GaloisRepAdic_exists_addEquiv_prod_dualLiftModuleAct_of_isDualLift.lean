import Mathlib.Algebra.Quaternion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.LinearAlgebra.Matrix.DualNumber
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Functoriality
import Mathlib.RingTheory.DualNumber
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib
import Definitions.Def_GaloisRep_Adic
import Definitions.Def_GaloisRep_ResidualEquiv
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
namespace P2MW.S_GaloisRepAdic_exists_addEquiv_prod_dualLiftModuleAct_of_isDualLift

set_option autoImplicit false

open CategoryTheory groupCohomology TrivSqZeroExt ExtCitation

theorem solution
    {k : Type} [Field k] (p : ℕ) [Fact p.Prime] (ρbar : ResidualGaloisRep k)
    (ρA : GaloisRepAdic (DualNumber k))
    (ρd : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →* (DualNumber (Module.End k ρbar.V))ˣ)
    (hd : IsDualLift ρbar.ρ.toHomUnits ρd)
    (hframe : ∃ (b : Module.Basis (Fin 2) (DualNumber k) ρA.V) (bbar : Module.Basis (Fin 2) k ρbar.V),
      ∀ σ, LinearMap.toMatrix b b (ρA.ρ σ) =
        Matrix.dualNumberEquiv.symm
          ⟨LinearMap.toMatrix bbar bbar ((ρd σ : DualNumber (Module.End k ρbar.V)).fst),
            LinearMap.toMatrix bbar bbar ((ρd σ : DualNumber (Module.End k ρbar.V)).snd)⟩)
    (c : cocycles₁ ρbar.adZero)
    (hc : ∀ σ, ((c : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →
        ↥(LinearMap.ker (LinearMap.trace k ρbar.V))) σ : Module.End k ρbar.V) =
      dualLiftToCochain ρbar.ρ.toHomUnits ρd σ) :
    ∃ φ : ρA.V ≃+ ρbar.V × ρbar.V,
      ∀ (σ : primeLocalGaloisGroup (pPrime p)) (x : ρA.V),
        φ (ρA.ρ (primeLocalToGlobal (pPrime p) σ) x) =
          ρbar.dualLiftModuleAct p
            (mapCocycles₁ (primeLocalToGlobal (pPrime p))
              (𝟙 (Rep.res (primeLocalToGlobal (pPrime p)) ρbar.adZero)) c) σ (φ x) := by
  classical
  obtain ⟨b, bbar, hmat⟩ := hframe

  let toPair : ρA.V → ρbar.V × ρbar.V := fun x =>
    (bbar.equivFun.symm (fun i => (b.equivFun x i).fst),
      bbar.equivFun.symm (fun i => (b.equivFun x i).snd))
  let ofPair : ρbar.V × ρbar.V → ρA.V := fun vw =>
    b.equivFun.symm (fun i => ((bbar.equivFun vw.1 i, bbar.equivFun vw.2 i) : DualNumber k))
  have hleft : ∀ x, ofPair (toPair x) = x := by
    intro x
    simp only [toPair, ofPair, LinearEquiv.apply_symm_apply]
    conv_rhs => rw [← b.equivFun.symm_apply_apply x]
    rfl
  have hright : ∀ vw, toPair (ofPair vw) = vw := by
    intro vw
    simp only [toPair, ofPair, LinearEquiv.apply_symm_apply, TrivSqZeroExt.fst_mk,
      TrivSqZeroExt.snd_mk, LinearEquiv.symm_apply_apply]
  let φ : ρA.V ≃+ ρbar.V × ρbar.V :=
    { toFun := toPair
      invFun := ofPair
      left_inv := hleft
      right_inv := hright
      map_add' := fun x y => by
        simp only [toPair, map_add, Pi.add_apply, TrivSqZeroExt.fst_add, TrivSqZeroExt.snd_add,
          Prod.mk_add_mk]
        congr 1 <;> (rw [← map_add]; rfl) }
  refine ⟨φ, fun σ x => ?_⟩

  set g := primeLocalToGlobal (pPrime p) σ with hg

  set M₀ := LinearMap.toMatrix bbar bbar ((ρd g : DualNumber (Module.End k ρbar.V)).fst) with hM₀
  set M₁ := LinearMap.toMatrix bbar bbar ((ρd g : DualNumber (Module.End k ρbar.V)).snd) with hM₁

  have hcoord : b.equivFun (ρA.ρ g x) = Matrix.mulVec (LinearMap.toMatrix b b (ρA.ρ g)) (b.equivFun x) := by
    funext i
    rw [Module.Basis.equivFun_apply, ← LinearMap.toMatrix_mulVec_repr b b (ρA.ρ g) x]
    rfl
  rw [hmat g, ← hM₀, ← hM₁] at hcoord

  have hfst : ∀ i, (Matrix.mulVec (Matrix.dualNumberEquiv.symm ⟨M₀, M₁⟩) (b.equivFun x) i).fst =
      Matrix.mulVec M₀ (fun j => (b.equivFun x j).fst) i := by
    intro i
    simp only [Matrix.mulVec, dotProduct, Matrix.dualNumberEquiv_symm_apply, Matrix.of_apply,
      TrivSqZeroExt.fst_sum, TrivSqZeroExt.fst_mul, TrivSqZeroExt.fst_mk]
  have hsnd : ∀ i, (Matrix.mulVec (Matrix.dualNumberEquiv.symm ⟨M₀, M₁⟩) (b.equivFun x) i).snd =
      Matrix.mulVec M₀ (fun j => (b.equivFun x j).snd) i + Matrix.mulVec M₁ (fun j => (b.equivFun x j).fst) i := by
    intro i
    simp only [Matrix.mulVec, dotProduct, Matrix.dualNumberEquiv_symm_apply, Matrix.of_apply,
      TrivSqZeroExt.snd_sum, DualNumber.snd_mul, TrivSqZeroExt.fst_mk, TrivSqZeroExt.snd_mk,
      ← Finset.sum_add_distrib]

  have hmv : ∀ (f : Module.End k ρbar.V) (a : Fin 2 → k),
      bbar.equivFun.symm (Matrix.mulVec (LinearMap.toMatrix bbar bbar f) a) = f (bbar.equivFun.symm a) := by
    intro f a
    apply bbar.equivFun.injective
    rw [LinearEquiv.apply_symm_apply]
    ext i
    rw [Module.Basis.equivFun_apply, ← LinearMap.toMatrix_mulVec_repr bbar bbar f]
    congr 1
    ext j
    rw [← Module.Basis.equivFun_apply, LinearEquiv.apply_symm_apply]

  have hd' : ((ρd g : DualNumber (Module.End k ρbar.V)).fst) = ρbar.ρ g := by
    rw [hd g]; rfl
  have hsndop : ∀ v, ((ρd g : DualNumber (Module.End k ρbar.V)).snd) v =
      ((c : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →
        ↥(LinearMap.ker (LinearMap.trace k ρbar.V))) g : Module.End k ρbar.V) (ρbar.ρ g v) := by
    intro v
    have h1 := hc g
    unfold groupCohomology.dualLiftToCochain at h1

    have h2 : ((c : _ → ↥(LinearMap.ker (LinearMap.trace k ρbar.V))) g : Module.End k ρbar.V) *
        (↑(ρbar.ρ.toHomUnits g) : Module.End k ρbar.V) =
        ((ρd g : DualNumber (Module.End k ρbar.V)).snd) := by
      rw [h1, mul_assoc, Units.inv_mul, mul_one]
    have h3 := congrArg (fun (T : Module.End k ρbar.V) => T v) h2
    simp only [Module.End.mul_apply, MonoidHom.coe_toHomUnits] at h3
    exact h3.symm

  have hc' : ((mapCocycles₁ (primeLocalToGlobal (pPrime p))
      (𝟙 (Rep.res (primeLocalToGlobal (pPrime p)) ρbar.adZero)) c :
        primeLocalGaloisGroup (pPrime p) → ↥(LinearMap.ker (LinearMap.trace k ρbar.V))) σ :
          Module.End k ρbar.V) =
      ((c : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →
        ↥(LinearMap.ker (LinearMap.trace k ρbar.V))) g : Module.End k ρbar.V) := by
    rfl

  show toPair (ρA.ρ g x) = ResidualGaloisRep.dualLiftModuleAct p ρbar _ σ (toPair x)
  simp only [toPair, ResidualGaloisRep.dualLiftModuleAct, hcoord]
  simp_rw [hfst, hsnd]
  refine Prod.ext ?_ ?_
  · dsimp only
    rw [hmv, hd']
  · dsimp only
    have hsplit : (fun i => Matrix.mulVec M₀ (fun j => (b.equivFun x j).snd) i +
        Matrix.mulVec M₁ (fun j => (b.equivFun x j).fst) i) =
        Matrix.mulVec M₀ (fun j => (b.equivFun x j).snd) +
          Matrix.mulVec M₁ (fun j => (b.equivFun x j).fst) := rfl
    rw [hsplit, map_add, hmv, hmv, hd', hsndop, hc', add_comm]
