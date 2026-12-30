module
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.ModuleCat.ChangeOfRings
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Language
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Holor
import Mathlib.Data.Int.Star
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.PNat.Factors
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.GroupTheory.IsPerfect
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.Sheaves.Init
import Mathlib
public import Definitions.Def_PadicInt_KummerCarrier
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
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_PadicInt_KummerCarrier_exists_antipode

open scoped TensorProduct
open PadicInt.KummerCarrier Polynomial

set_option maxHeartbeats 6400000 in
theorem solution (p : ℕ) [Fact p.Prime] (u : ℤ_[p]ˣ) :
    ∃ S : Carrier p u →ₗ[ℤ_[p]] Carrier p u,
      (LinearMap.mul' ℤ_[p] (Carrier p u) ∘ₗ S.rTensor (Carrier p u) ∘ₗ (Δ p u).toLinearMap
        = Algebra.linearMap ℤ_[p] (Carrier p u) ∘ₗ (ε p u).toLinearMap) ∧
      (LinearMap.mul' ℤ_[p] (Carrier p u) ∘ₗ S.lTensor (Carrier p u) ∘ₗ (Δ p u).toLinearMap
        = Algebra.linearMap ℤ_[p] (Carrier p u) ∘ₗ (ε p u).toLinearMap) := by
  have hp : (0:ℕ) < p := (Fact.out : p.Prime).pos
  have hp' : p ≠ 0 := hp.ne'
  let sfac : ZMod p → ℤ_[p] := fun k =>
    (if k = 0 then 1 else (u : ℤ_[p])) * ((u⁻¹ : ℤ_[p]ˣ) : ℤ_[p]) ^ k.val
  have hσobl : ∀ k : ZMod p, (sfac k • z p u k ^ (p-1)) ^ p
      = algebraMap ℤ_[p] (A p u k) ((u : ℤ_[p]) ^ (-k).val) := by
    intro k
    rw [_root_.smul_pow, ← pow_mul, Nat.mul_comm (p-1) p, pow_mul, z_pow_p,
      ← map_pow, ← pow_mul, Algebra.smul_def, ← map_mul]
    congr 1
    rcases eq_or_ne k 0 with rfl | hk
    · simp [sfac]
    · haveI : NeZero k := ⟨hk⟩
      have hkv : (-k).val = p - k.val := ZMod.val_neg_of_ne_zero k
      have hklt : k.val < p := k.val_lt
      have hkpos : 0 < k.val := Nat.pos_of_ne_zero
        (fun h => hk (ZMod.val_injective p (h.trans (ZMod.val_zero (n := p)).symm)))
      simp only [sfac, if_neg hk, mul_pow, ← pow_mul, hkv]
      rw [← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val,
        ← Units.val_pow_eq_pow_val, ← Units.val_mul, ← Units.val_mul]
      congr 1
      rw [inv_pow, ← zpow_natCast, ← zpow_natCast, ← zpow_natCast, ← zpow_natCast,
        ← zpow_neg, ← zpow_add, ← zpow_add]
      congr 1
      have hcast1 : ((p - k.val : ℕ) : ℤ) = (p : ℤ) - k.val := by
        exact_mod_cast Int.natCast_sub hklt.le
      have hcast2 : ((p - 1 : ℕ) : ℤ) = (p : ℤ) - 1 := by
        exact_mod_cast Int.natCast_sub hp
      push_cast [hcast1, hcast2]
      ring
  let σ : ∀ k : ZMod p, A p u (-k) →ₐ[ℤ_[p]] A p u k := fun k =>
    AdjoinRoot.liftAlgHom (kpoly p u (-k)) (Algebra.ofId ℤ_[p] (A p u k))
      (sfac k • z p u k ^ (p-1))
      (by simp only [eval₂_sub, eval₂_pow, eval₂_X, eval₂_C, sub_eq_zero];
          exact (hσobl k).trans rfl)
  have hσ_root : ∀ k, σ k (z p u (-k)) = sfac k • z p u k ^ (p-1) := fun k => by
    show AdjoinRoot.liftAlgHom _ _ _ _ (AdjoinRoot.root _) = _
    rw [show AdjoinRoot.root (kpoly p u (-k)) = AdjoinRoot.mk _ X from (AdjoinRoot.mk_X).symm,
      AdjoinRoot.liftAlgHom_mk, eval₂_X]
  let S : Carrier p u →ₐ[ℤ_[p]] Carrier p u :=
    Pi.algHom _ _ fun k => (σ k).comp (Pi.evalAlgHom ℤ_[p] (A p u) (-k))
  have hS_apply : ∀ (h : Carrier p u) (k : ZMod p), S h k = σ k (h (-k)) := fun _ _ => rfl
  have hcfac_symm : ∀ k : ZMod p, cfac p u (-k) k = cfac p u k (-k) := fun k => by
    unfold PadicInt.KummerCarrier.cfac; rw [Nat.add_comm]
  have hkey : ∀ k : ZMod p, cfac p u (-k) k * (sfac k * (u : ℤ_[p]) ^ k.val) = 1 := by
    intro k
    unfold PadicInt.KummerCarrier.cfac
    rcases eq_or_ne k 0 with rfl | hk
    · simp [sfac]
    · haveI : NeZero k := ⟨hk⟩
      have hkv : (-k).val = p - k.val := ZMod.val_neg_of_ne_zero k
      have hklt : k.val < p := k.val_lt
      have hdiv : ((-k).val + k.val) / p = 1 := by
        rw [hkv, Nat.sub_add_cancel hklt.le, Nat.div_self hp]
      simp only [sfac, if_neg hk, hdiv, pow_one]
      rw [← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val, ← Units.val_mul,
        ← Units.val_mul, ← Units.val_mul, ← Units.val_one]
      congr 1; group
  have hΔ_comp : ∀ (h : Carrier p u) (a b : ZMod p),
      piPiEquiv p u (Δ p u h) a b = μ p u a b h := fun h a b => by
    have hrfl : Δ p u h = (piPiEquiv p u).symm
        ((Pi.algHom _ _ fun a => Pi.algHom _ _ fun b => μ p u a b) h) := rfl
    rw [hrfl, AlgEquiv.apply_symm_apply]; rfl
  have hSr_comp : ∀ (y : Carrier p u ⊗[ℤ_[p]] Carrier p u) (a b : ZMod p),
      piPiEquiv p u (Algebra.TensorProduct.map S (AlgHom.id ℤ_[p] (Carrier p u)) y) a b
        = Algebra.TensorProduct.map (σ a) (AlgHom.id ℤ_[p] (A p u b)) (piPiEquiv p u y (-a) b) := by
    intro y a b
    induction y using TensorProduct.induction_on with
    | zero => simp
    | tmul f g =>
      simp only [Algebra.TensorProduct.map_tmul, AlgHom.id_apply, piPiEquiv_tmul, hS_apply]
    | add x y hx hy => simp only [map_add, Pi.add_apply, hx, hy]
  have hSl_comp : ∀ (y : Carrier p u ⊗[ℤ_[p]] Carrier p u) (a b : ZMod p),
      piPiEquiv p u (Algebra.TensorProduct.map (AlgHom.id ℤ_[p] (Carrier p u)) S y) a b
        = Algebra.TensorProduct.map (AlgHom.id ℤ_[p] (A p u a)) (σ b) (piPiEquiv p u y a (-b)) := by
    intro y a b
    induction y using TensorProduct.induction_on with
    | zero => simp
    | tmul f g =>
      simp only [Algebra.TensorProduct.map_tmul, AlgHom.id_apply, piPiEquiv_tmul, hS_apply]
    | add x y hx hy => simp only [map_add, Pi.add_apply, hx, hy]
  have hmul'_comp : ∀ (y : Carrier p u ⊗[ℤ_[p]] Carrier p u) (k : ZMod p),
      Algebra.TensorProduct.lmul' ℤ_[p] y k
        = Algebra.TensorProduct.lmul' ℤ_[p] (piPiEquiv p u y k k) := by
    intro y k
    induction y using TensorProduct.induction_on with
    | zero => simp
    | tmul f g => simp [Algebra.TensorProduct.lmul'_apply_tmul, piPiEquiv_tmul, Pi.mul_apply]
    | add x y hx hy => simp only [map_add, Pi.add_apply, hx, hy]

  have hnkval : ∀ k : ZMod p, (-k+k : ZMod p).val = 0 := fun k => by
    rw [neg_add_cancel, ZMod.val_zero]

  have hε_at_j : ∀ (j : ZMod p) (hj : j.val = 0) (h : Carrier p u),
      ε p u h = AdjoinRoot.liftAlgHom (kpoly p u j) (Algebra.ofId ℤ_[p] ℤ_[p]) 1
        (by simp [kpoly, hj]) (h j) := by
    intro j hj h
    obtain rfl : j = 0 := ZMod.val_injective p (hj.trans (ZMod.val_zero (n := p)).symm)
    rfl
  have hnkval' : ∀ k : ZMod p, (k + -k : ZMod p).val = 0 := fun k => by
    rw [add_neg_cancel, ZMod.val_zero]
  have hpercomp_r : ∀ k : ZMod p,
      (Algebra.TensorProduct.lmul' ℤ_[p]).comp
        ((Algebra.TensorProduct.map (σ k) (AlgHom.id ℤ_[p] (A p u k))).comp (μ p u (-k) k))
      = (Algebra.ofId ℤ_[p] (A p u k)).comp (ε p u) := by
    intro k
    let εlift' : A p u (-k+k) →ₐ[ℤ_[p]] ℤ_[p] :=
      AdjoinRoot.liftAlgHom (kpoly p u (-k+k)) (Algebra.ofId ℤ_[p] ℤ_[p]) 1
        (by simp [kpoly, hnkval k])
    let μlift : A p u (-k+k) →ₐ[ℤ_[p]] A p u (-k) ⊗[ℤ_[p]] A p u k :=
      AdjoinRoot.liftAlgHom (kpoly p u (-k+k)) (Algebra.ofId _ _)
        (cfac p u (-k) k • (z p u (-k) ⊗ₜ z p u k))
        (by simp only [kpoly, eval₂_sub, eval₂_pow, eval₂_X, eval₂_C, sub_eq_zero,
              _root_.smul_pow, Algebra.TensorProduct.tmul_pow, z_pow_p]
            rw [Algebra.algebraMap_eq_smul_one (R := ℤ_[p]) (A := A p u (-k)),
              Algebra.algebraMap_eq_smul_one (R := ℤ_[p]) (A := A p u k),
              TensorProduct.smul_tmul_smul, smul_smul, ← pow_add, cfac_pow_p_mul,
              ← Algebra.TensorProduct.one_def, ← Algebra.algebraMap_eq_smul_one]
            rfl)
    have hμ_apply : ∀ h, μ p u (-k) k h = μlift (h (-k+k)) := fun _ => rfl
    have hGR : (Algebra.TensorProduct.lmul' ℤ_[p]).comp
        ((Algebra.TensorProduct.map (σ k) (AlgHom.id ℤ_[p] (A p u k))).comp μlift)
      = (Algebra.ofId ℤ_[p] (A p u k)).comp εlift' := by
      apply AdjoinRoot.algHom_ext
      simp only [AlgHom.comp_apply]
      have hμlift_root : μlift (AdjoinRoot.root (kpoly p u (-k+k)))
          = cfac p u (-k) k • (z p u (-k) ⊗ₜ z p u k) := by
        show AdjoinRoot.liftAlgHom _ _ _ _ (AdjoinRoot.root _) = _
        rw [show AdjoinRoot.root (kpoly p u (-k+k)) = AdjoinRoot.mk _ X from (AdjoinRoot.mk_X).symm,
          AdjoinRoot.liftAlgHom_mk, eval₂_X]
      have hεlift'_root : εlift' (AdjoinRoot.root (kpoly p u (-k+k))) = 1 := by
        show AdjoinRoot.liftAlgHom _ _ _ _ (AdjoinRoot.root _) = _
        rw [show AdjoinRoot.root (kpoly p u (-k+k)) = AdjoinRoot.mk _ X from (AdjoinRoot.mk_X).symm,
          AdjoinRoot.liftAlgHom_mk, eval₂_X]
      rw [hμlift_root, map_smul, Algebra.TensorProduct.map_tmul, hσ_root, AlgHom.id_apply,
        map_smul, Algebra.TensorProduct.lmul'_apply_tmul, smul_mul_assoc, ← pow_succ,
        Nat.sub_add_cancel hp, z_pow_p, Algebra.algebraMap_eq_smul_one, smul_smul, smul_smul,
        mul_assoc, hkey, one_smul, hεlift'_root, map_one]
    apply AlgHom.ext; intro h
    simp only [AlgHom.comp_apply]
    rw [hμ_apply, hε_at_j (-k+k) (hnkval k) h]
    exact DFunLike.congr_fun hGR (h (-k+k))
  have hpercomp_l : ∀ k : ZMod p,
      (Algebra.TensorProduct.lmul' ℤ_[p]).comp
        ((Algebra.TensorProduct.map (AlgHom.id ℤ_[p] (A p u k)) (σ k)).comp (μ p u k (-k)))
      = (Algebra.ofId ℤ_[p] (A p u k)).comp (ε p u) := by
    intro k
    let εlift' : A p u (k+(-k)) →ₐ[ℤ_[p]] ℤ_[p] :=
      AdjoinRoot.liftAlgHom (kpoly p u (k+(-k))) (Algebra.ofId ℤ_[p] ℤ_[p]) 1
        (by simp [kpoly, hnkval' k])
    let μlift : A p u (k+(-k)) →ₐ[ℤ_[p]] A p u k ⊗[ℤ_[p]] A p u (-k) :=
      AdjoinRoot.liftAlgHom (kpoly p u (k+(-k))) (Algebra.ofId _ _)
        (cfac p u k (-k) • (z p u k ⊗ₜ z p u (-k)))
        (by simp only [kpoly, eval₂_sub, eval₂_pow, eval₂_X, eval₂_C, sub_eq_zero,
              _root_.smul_pow, Algebra.TensorProduct.tmul_pow, z_pow_p]
            rw [Algebra.algebraMap_eq_smul_one (R := ℤ_[p]) (A := A p u k),
              Algebra.algebraMap_eq_smul_one (R := ℤ_[p]) (A := A p u (-k)),
              TensorProduct.smul_tmul_smul, smul_smul, ← pow_add, cfac_pow_p_mul,
              ← Algebra.TensorProduct.one_def, ← Algebra.algebraMap_eq_smul_one]
            rfl)
    have hμ_apply : ∀ h, μ p u k (-k) h = μlift (h (k+(-k))) := fun _ => rfl
    have hGR : (Algebra.TensorProduct.lmul' ℤ_[p]).comp
        ((Algebra.TensorProduct.map (AlgHom.id ℤ_[p] (A p u k)) (σ k)).comp μlift)
      = (Algebra.ofId ℤ_[p] (A p u k)).comp εlift' := by
      apply AdjoinRoot.algHom_ext
      simp only [AlgHom.comp_apply]
      have hμlift_root : μlift (AdjoinRoot.root (kpoly p u (k+(-k))))
          = cfac p u k (-k) • (z p u k ⊗ₜ z p u (-k)) := by
        show AdjoinRoot.liftAlgHom _ _ _ _ (AdjoinRoot.root _) = _
        rw [show AdjoinRoot.root (kpoly p u (k+(-k))) = AdjoinRoot.mk _ X from (AdjoinRoot.mk_X).symm,
          AdjoinRoot.liftAlgHom_mk, eval₂_X]
      have hεlift'_root : εlift' (AdjoinRoot.root (kpoly p u (k+(-k)))) = 1 := by
        show AdjoinRoot.liftAlgHom _ _ _ _ (AdjoinRoot.root _) = _
        rw [show AdjoinRoot.root (kpoly p u (k+(-k))) = AdjoinRoot.mk _ X from (AdjoinRoot.mk_X).symm,
          AdjoinRoot.liftAlgHom_mk, eval₂_X]
      rw [hμlift_root, map_smul, Algebra.TensorProduct.map_tmul, hσ_root, AlgHom.id_apply,
        map_smul, Algebra.TensorProduct.lmul'_apply_tmul, mul_smul_comm, ← pow_succ',
        Nat.sub_add_cancel hp, z_pow_p, Algebra.algebraMap_eq_smul_one, smul_smul, smul_smul,
        ← hcfac_symm, mul_assoc, hkey, one_smul, hεlift'_root, map_one]
    apply AlgHom.ext; intro h
    simp only [AlgHom.comp_apply]
    rw [hμ_apply, hε_at_j (k+(-k)) (hnkval' k) h]
    exact DFunLike.congr_fun hGR (h (k+(-k)))
  refine ⟨S.toLinearMap, ?_, ?_⟩
  ·
    apply LinearMap.ext; intro h
    show LinearMap.mul' ℤ_[p] _ (S.toLinearMap.rTensor _ (Δ p u h)) = algebraMap ℤ_[p] _ (ε p u h)
    have hrT : S.toLinearMap.rTensor (Carrier p u) (Δ p u h)
        = Algebra.TensorProduct.map S (AlgHom.id ℤ_[p] (Carrier p u)) (Δ p u h) := rfl
    have hmul : LinearMap.mul' ℤ_[p] (Carrier p u)
        = (Algebra.TensorProduct.lmul' ℤ_[p] (S := Carrier p u)).toLinearMap := rfl
    rw [hrT, hmul, AlgHom.toLinearMap_apply]
    funext k
    rw [hmul'_comp, hSr_comp, hΔ_comp, Pi.algebraMap_apply]
    exact DFunLike.congr_fun (hpercomp_r k) h
  ·
    apply LinearMap.ext; intro h
    show LinearMap.mul' ℤ_[p] _ (S.toLinearMap.lTensor _ (Δ p u h)) = algebraMap ℤ_[p] _ (ε p u h)
    have hlT : S.toLinearMap.lTensor (Carrier p u) (Δ p u h)
        = Algebra.TensorProduct.map (AlgHom.id ℤ_[p] (Carrier p u)) S (Δ p u h) := rfl
    have hmul : LinearMap.mul' ℤ_[p] (Carrier p u)
        = (Algebra.TensorProduct.lmul' ℤ_[p] (S := Carrier p u)).toLinearMap := rfl
    rw [hlT, hmul, AlgHom.toLinearMap_apply]
    funext k
    rw [hmul'_comp, hSl_comp, hΔ_comp, Pi.algebraMap_apply]
    exact DFunLike.congr_fun (hpercomp_l k) h
