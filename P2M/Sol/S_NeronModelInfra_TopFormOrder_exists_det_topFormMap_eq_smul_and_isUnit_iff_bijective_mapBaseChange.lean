import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.LinearAlgebra.ExteriorPower.Basis
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib
import Definitions.Def_NeronModelInfra_TopFormOrder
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
namespace P2MW.S_NeronModelInfra_TopFormOrder_exists_det_topFormMap_eq_smul_and_isUnit_iff_bijective_mapBaseChange

set_option autoImplicit false

universe u

open NeronModelInfra.TopFormOrder

namespace OCBTop

open Set Set.powersetCard

@[reducible] noncomputable def uniquePowersetCardFin (n : ℕ) : Unique (Set.powersetCard (Fin n) n) where
  default := Set.powersetCard.ofCard (n := n) (s := (Finset.univ : Finset (Fin n))) (by simp)
  uniq s := Subtype.ext (Finset.eq_univ_of_card _ (by
    rw [Fintype.card_fin]; exact Set.powersetCard.card_eq s))

variable {A : Type*} [CommRing A] {M : Type*} [AddCommGroup M] [Module A M] {n : ℕ}

lemma exists_basis_exteriorPower_top (b : Module.Basis (Fin n) A M) :
    ∃ B : Module.Basis (Set.powersetCard (Fin n) n) A (⋀[A]^n M), ∀ s, B s = exteriorPower.ιMulti A n b := by
  letI := uniquePowersetCardFin n
  let φ : Fin n ↪o Fin n := ofFinEmbEquiv.symm (default : Set.powersetCard (Fin n) n)
  let σ : Equiv.Perm (Fin n) := Equiv.ofBijective φ (Finite.injective_iff_bijective.1 φ.injective)
  refine ⟨(b.reindex σ).exteriorPower n, fun s => ?_⟩
  rw [Subsingleton.elim s default, exteriorPower.basis_apply]
  change exteriorPower.ιMulti A n ((b.reindex σ) ∘ σ) = _
  congr 1
  funext i
  simp

lemma exists_eq_smul_ιMulti (b : Module.Basis (Fin n) A M) (x : ⋀[A]^n M) :
    ∃ r : A, x = r • exteriorPower.ιMulti A n b := by
  letI := uniquePowersetCardFin n
  obtain ⟨B, hB⟩ := exists_basis_exteriorPower_top b
  refine ⟨B.repr x default, ?_⟩
  conv_lhs => rw [← B.sum_repr x]
  rw [Fintype.sum_unique, hB]

end OCBTop

open scoped TensorProduct

namespace OCC

lemma ιMulti_eq_det_smul {A : Type*} [CommRing A] {M : Type*} [AddCommGroup M] [Module A M] {n : ℕ}
    (b : Module.Basis (Fin n) A M) (w : Fin n → M) :
    exteriorPower.ιMulti A n w = b.det w • exteriorPower.ιMulti A n b := by
  classical
  obtain ⟨r, hr⟩ := OCBTop.exists_eq_smul_ιMulti b (exteriorPower.ιMulti A n w)
  have h := congrArg (exteriorPower.alternatingMapLinearEquiv b.det) hr
  rw [map_smul, exteriorPower.alternatingMapLinearEquiv_apply_ιMulti,
    exteriorPower.alternatingMapLinearEquiv_apply_ιMulti, Module.Basis.det_self, smul_eq_mul, mul_one] at h
  rw [hr, h]

lemma map_map (R' K' O' O F : Type u) [CommRing R'] [CommRing K'] [Algebra R' K']
    [CommRing O'] [Algebra R' O'] [CommRing O] [Algebra R' O] [Algebra O' O] [IsScalarTower R' O' O]
    [CommRing F] [Algebra O F] [Algebra O' F] [IsScalarTower O' O F] [Algebra K' F] [Algebra R' F]
    [IsScalarTower R' O F] [IsScalarTower R' O' F] [IsScalarTower R' K' F]
    (x : Ω[O'⁄R']) :
    KaehlerDifferential.map R' K' O F (KaehlerDifferential.map R' R' O' O x) =
      KaehlerDifferential.map R' K' O' F x := by
  have key : ∀ x ∈ Submodule.span O' (Set.range (KaehlerDifferential.D R' O')),
      KaehlerDifferential.map R' K' O F (KaehlerDifferential.map R' R' O' O x) =
        KaehlerDifferential.map R' K' O' F x := by
    intro x hx
    induction hx using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨z, rfl⟩ := hy
      rw [KaehlerDifferential.map_D, KaehlerDifferential.map_D, KaehlerDifferential.map_D,
        ← IsScalarTower.algebraMap_apply]
    | zero => simp
    | add y z _ _ hy hz => rw [map_add, map_add, map_add, hy, hz]
    | smul s y _ hy =>
      rw [(KaehlerDifferential.map R' R' O' O).map_smul s y, (KaehlerDifferential.map R' K' O' F).map_smul s y,
        ← hy, ← IsScalarTower.algebraMap_smul O s ((KaehlerDifferential.map R' R' O' O) y),
        (KaehlerDifferential.map R' K' O F).map_smul,
        ← IsScalarTower.algebraMap_smul F (algebraMap O' O s), ← IsScalarTower.algebraMap_apply,
        IsScalarTower.algebraMap_smul]
  exact key x (by rw [KaehlerDifferential.span_range_derivation]; trivial)

end OCC

set_option maxHeartbeats 6400000 in
theorem solution
    (R' K' O' O F : Type u) [CommRing R'] [CommRing K'] [Algebra R' K']
    [CommRing O'] [Algebra R' O'] [CommRing O] [Algebra R' O] [Algebra O' O] [IsScalarTower R' O' O]
    [CommRing F] [Algebra O F] [Algebra O' F] [IsScalarTower O' O F] [Algebra K' F] [Algebra R' F]
    [IsScalarTower R' O F] [IsScalarTower R' O' F] [IsScalarTower R' K' F]
    (d : ℕ) (b' : Module.Basis (Fin d) O' (Ω[O'⁄R'])) (b : Module.Basis (Fin d) O (Ω[O⁄R'])) :
    ∃ h : O,
      (letI := moduleAlong O' F (⋀[F]^d (Ω[F⁄K']))
       letI := moduleAlong O F (⋀[F]^d (Ω[F⁄K']))
       topFormMap R' K' O' F d (exteriorPower.ιMulti O' d b') =
         algebraMap O F h • topFormMap R' K' O F d (exteriorPower.ιMulti O d b)) ∧
      (IsUnit h ↔ Function.Bijective (KaehlerDifferential.mapBaseChange R' O' O)) := by
  classical

  let φ : Ω[O'⁄R'] →ₗ[O'] Ω[O⁄R'] := KaehlerDifferential.map R' R' O' O
  let w : Fin d → Ω[O⁄R'] := fun j => φ (b' j)
  refine ⟨b.det w, ?_, ?_⟩
  · letI instO' := moduleAlong O' F (⋀[F]^d (Ω[F⁄K']))
    letI instO := moduleAlong O F (⋀[F]^d (Ω[F⁄K']))

    have h1 : topFormMap R' K' O F d (exteriorPower.ιMulti O d w) =
        b.det w • topFormMap R' K' O F d (exteriorPower.ιMulti O d b) := by
      rw [OCC.ιMulti_eq_det_smul b w, map_smul]

    have h2 : topFormMap R' K' O F d (exteriorPower.ιMulti O d w) =
        topFormMap R' K' O' F d (exteriorPower.ιMulti O' d b') := by
      show exteriorPower.alternatingMapLinearEquiv (ιMultiAlong R' K' O F d) (exteriorPower.ιMulti O d w) =
        exteriorPower.alternatingMapLinearEquiv (ιMultiAlong R' K' O' F d) (exteriorPower.ιMulti O' d b')
      rw [exteriorPower.alternatingMapLinearEquiv_apply_ιMulti, exteriorPower.alternatingMapLinearEquiv_apply_ιMulti]
      show exteriorPower.ιMulti F d (fun i => KaehlerDifferential.map R' K' O F (w i)) =
        exteriorPower.ιMulti F d (fun i => KaehlerDifferential.map R' K' O' F (b' i))
      congr 1
      funext i
      exact OCC.map_map R' K' O' O F (b' i)
    rw [← h2, h1]
    rfl
  ·
    let Φ := KaehlerDifferential.mapBaseChange R' O' O
    let bO := Algebra.TensorProduct.basis O b'
    have hmat : b.toMatrix w = LinearMap.toMatrix bO b Φ := by
      ext i j
      rw [Module.Basis.toMatrix_apply, LinearMap.toMatrix_apply]
      congr 2
      show φ (b' j) = KaehlerDifferential.mapBaseChange R' O' O (Algebra.TensorProduct.basis O b' j)
      rw [Algebra.TensorProduct.basis_apply, KaehlerDifferential.mapBaseChange_tmul, one_smul]
    rw [Module.Basis.det_apply, hmat]
    constructor
    · intro hu
      have hcoe : ((LinearEquiv.ofIsUnitDet (f := Φ) (v := bO) (v' := b) hu : O ⊗[O'] Ω[O'⁄R'] ≃ₗ[O] Ω[O⁄R']) :
          O ⊗[O'] Ω[O'⁄R'] →ₗ[O] Ω[O⁄R']) = Φ := LinearEquiv.coe_ofIsUnitDet hu
      have : Function.Bijective (LinearEquiv.ofIsUnitDet (f := Φ) (v := bO) (v' := b) hu) :=
        (LinearEquiv.ofIsUnitDet (f := Φ) (v := bO) (v' := b) hu).bijective
      rwa [← LinearEquiv.coe_coe, hcoe] at this
    · intro hb
      have := LinearEquiv.isUnit_det (LinearEquiv.ofBijective Φ hb) bO b
      exact this
