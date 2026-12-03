import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Cardinality
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CuspFormSubmodule
import Mathlib.NumberTheory.ModularForms.Discriminant
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_CuspidalType_IsCuspidalOfType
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
namespace P2MW.S_CuspidalType_eq_or_eq_pow_of_isConj_torus

set_option autoImplicit false

open Polynomial CuspidalType
set_option maxHeartbeats 1600000

namespace Ws23NV3

open Polynomial CuspidalType

variable (q : ℕ) [Fact q.Prime]

noncomputable def frob : GaloisField q 2 →ₐ[ZMod q] GaloisField q 2 :=
  { frobenius (GaloisField q 2) q with
    commutes' := fun c => by
      show (algebraMap (ZMod q) (GaloisField q 2) c) ^ q = algebraMap (ZMod q) (GaloisField q 2) c
      rw [← map_pow, ZMod.pow_card] }

theorem frob_apply (x : GaloisField q 2) : frob q x = x ^ q := rfl

theorem coe_torus (α : (GaloisField q 2)ˣ) :
    ((torus q α : GL2 q) : Matrix (Fin 2) (Fin 2) (ZMod q)) =
      LinearMap.toMatrix (quadBasis q) (quadBasis q) (Algebra.lmul (ZMod q) (GaloisField q 2) (α : GaloisField q 2)) :=
  rfl

theorem lmul_apply' (x y : GaloisField q 2) : Algebra.lmul (ZMod q) (GaloisField q 2) x y = x * y := rfl

end Ws23NV3

namespace Ws23NV3

open Polynomial CuspidalType

variable (q : ℕ) [Fact q.Prime]

theorem mem_range_algebraMap_of_pow_eq {x : GaloisField q 2} (hx : x ^ q = x) :
    x ∈ Set.range (algebraMap (ZMod q) (GaloisField q 2)) := by
  classical
  by_contra hnot
  have hq1 : 1 < q := (Fact.out : q.Prime).one_lt
  set s : Finset (GaloisField q 2) :=
    insert x (Finset.univ.image (algebraMap (ZMod q) (GaloisField q 2))) with hs
  have hcard : s.card = q + 1 := by
    rw [hs, Finset.card_insert_of_notMem, Finset.card_image_of_injective _ (algebraMap (ZMod q) _).injective,
      Finset.card_univ, ZMod.card]
    intro hmem
    obtain ⟨a, -, ha⟩ := Finset.mem_image.mp hmem
    exact hnot ⟨a, ha⟩
  have hroots : ∀ y ∈ s, eval y (X ^ q - X : (GaloisField q 2)[X]) = 0 := by
    intro y hy
    rw [hs, Finset.mem_insert] at hy
    rcases hy with rfl | hy
    · rw [eval_sub, eval_pow, eval_X, hx, sub_self]
    · obtain ⟨a, -, rfl⟩ := Finset.mem_image.mp hy
      rw [eval_sub, eval_pow, eval_X, ← map_pow, ZMod.pow_card, sub_self]
  have hdeg : (X ^ q - X : (GaloisField q 2)[X]).natDegree < s.card := by
    rw [hcard, FiniteField.X_pow_card_sub_X_natDegree_eq (GaloisField q 2) hq1]
    exact Nat.lt_succ_self q
  exact FiniteField.X_pow_card_sub_X_ne_zero (GaloisField q 2) hq1
    (Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero' _ s hroots hdeg)

theorem aeval_charpoly_torus (β : (GaloisField q 2)ˣ) :
    aeval (β : GaloisField q 2) ((torus q β : GL2 q) : Matrix (Fin 2) (Fin 2) (ZMod q)).charpoly = 0 := by
  rw [coe_torus, LinearMap.charpoly_toMatrix]
  have h := LinearMap.aeval_self_charpoly (Algebra.lmul (ZMod q) (GaloisField q 2) (β : GaloisField q 2))
  rw [aeval_algHom_apply] at h
  have h1 := congrArg (fun g : GaloisField q 2 →ₗ[ZMod q] GaloisField q 2 => g 1) h
  simpa [lmul_apply'] using h1

theorem lmul_algebraMap (a : ZMod q) :
    Algebra.lmul (ZMod q) (GaloisField q 2) (algebraMap (ZMod q) (GaloisField q 2) a) =
      algebraMap (ZMod q) (Module.End (ZMod q) (GaloisField q 2)) a := by
  apply LinearMap.ext
  intro y
  rw [lmul_apply', Module.algebraMap_end_apply, Algebra.smul_def]

theorem main_b {α α' : (GaloisField q 2)ˣ} (h : IsConj (torus q α) (torus q α')) :
    α' = α ∨ α' = α ^ q := by
  classical
  obtain ⟨c, hc⟩ := isConj_iff.mp h
  set p : (ZMod q)[X] := ((torus q α : GL2 q) : Matrix (Fin 2) (Fin 2) (ZMod q)).charpoly with hp
  have hp' : ((torus q α' : GL2 q) : Matrix (Fin 2) (Fin 2) (ZMod q)).charpoly = p := by
    rw [← hc, Units.val_mul, Units.val_mul, Matrix.coe_units_inv, Matrix.charpoly_units_conj]

  have hα : aeval (α : GaloisField q 2) p = 0 := aeval_charpoly_torus q α
  have hα' : aeval (α' : GaloisField q 2) p = 0 := by rw [← hp']; exact aeval_charpoly_torus q α'
  have hαq : aeval ((α : GaloisField q 2) ^ q) p = 0 := by
    rw [← frob_apply, aeval_algHom_apply, hα, map_zero]
  have hmonic : p.Monic := Matrix.charpoly_monic _
  have hdeg : p.natDegree = 2 := by rw [hp, Matrix.charpoly_natDegree_eq_dim, Fintype.card_fin]

  set P : (GaloisField q 2)[X] := p.map (algebraMap (ZMod q) (GaloisField q 2)) with hP
  have evP : ∀ y : GaloisField q 2, eval y P = aeval y p := fun y => by rw [hP, eval_map, aeval_def]
  have hPm : P.Monic := hmonic.map _
  have hPdeg : P.natDegree = 2 := by rw [hP, hmonic.natDegree_map, hdeg]
  by_cases hfix : (α : GaloisField q 2) ^ q = α
  ·
    obtain ⟨a, ha⟩ := mem_range_algebraMap_of_pow_eq q hfix
    have hpa : p = (X - C a) ^ 2 := by
      rw [hp, coe_torus, ← ha, lmul_algebraMap, LinearMap.toMatrix_algebraMap, Matrix.scalar_apply,
        Matrix.charpoly_diagonal, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
    left
    apply Units.ext
    have h2 : aeval (α' : GaloisField q 2) ((X - C a) ^ 2) = 0 := by rw [← hpa]; exact hα'
    rw [map_pow, map_sub, aeval_X, aeval_C] at h2
    have h3 := sub_eq_zero.mp (pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h2)
    rw [h3, ha]
  ·
    have hne : (α : GaloisField q 2) ^ q ≠ α := hfix
    have hQm : ((X - C (α : GaloisField q 2)) * (X - C ((α : GaloisField q 2) ^ q))).Monic :=
      (monic_X_sub_C _).mul (monic_X_sub_C _)
    have hQdeg : ((X - C (α : GaloisField q 2)) * (X - C ((α : GaloisField q 2) ^ q))).natDegree = 2 := by
      rw [natDegree_mul (X_sub_C_ne_zero _) (X_sub_C_ne_zero _), natDegree_X_sub_C, natDegree_X_sub_C]
    have hPQ : P = (X - C (α : GaloisField q 2)) * (X - C ((α : GaloisField q 2) ^ q)) := by
      by_contra hneq
      have hD0 : P - (X - C (α : GaloisField q 2)) * (X - C ((α : GaloisField q 2) ^ q)) ≠ 0 := sub_ne_zero.mpr hneq
      have hdegPQ : P.degree = ((X - C (α : GaloisField q 2)) * (X - C ((α : GaloisField q 2) ^ q))).degree := by
        rw [degree_eq_natDegree hPm.ne_zero, degree_eq_natDegree hQm.ne_zero, hPdeg, hQdeg]
      have hlcPQ : P.leadingCoeff = ((X - C (α : GaloisField q 2)) * (X - C ((α : GaloisField q 2) ^ q))).leadingCoeff := by
        rw [hPm.leadingCoeff, hQm.leadingCoeff]
      have hdeglt := Polynomial.degree_sub_lt hdegPQ hPm.ne_zero hlcPQ
      have hDnat : (P - (X - C (α : GaloisField q 2)) * (X - C ((α : GaloisField q 2) ^ q))).natDegree < 2 := by
        rw [Polynomial.natDegree_lt_iff_degree_lt hD0]
        refine lt_of_lt_of_eq hdeglt ?_
        rw [degree_eq_natDegree hPm.ne_zero, hPdeg]
      have hs : ({(α : GaloisField q 2), (α : GaloisField q 2) ^ q} : Finset (GaloisField q 2)).card = 2 :=
        Finset.card_pair (Ne.symm hne)
      refine hD0 (Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero' _
        ({(α : GaloisField q 2), (α : GaloisField q 2) ^ q} : Finset (GaloisField q 2)) (fun y hy => ?_)
        (by rw [hs]; exact hDnat))
      rw [Finset.mem_insert, Finset.mem_singleton] at hy
      rcases hy with rfl | rfl
      · rw [eval_sub, evP, hα, eval_mul, eval_sub, eval_X, eval_C, sub_self, zero_mul, sub_zero]
      · rw [eval_sub, evP, hαq, eval_mul, eval_sub, eval_sub, eval_X, eval_C, eval_C, sub_self, mul_zero, sub_zero]
    have h4 : eval (α' : GaloisField q 2) P = 0 := by rw [evP]; exact hα'
    rw [hPQ, eval_mul, mul_eq_zero, eval_sub, eval_X, eval_C, eval_sub, eval_X, eval_C] at h4
    rcases h4 with h4 | h4
    · left; exact Units.ext (sub_eq_zero.mp h4)
    · right; apply Units.ext; rw [Units.val_pow_eq_pow_val]; exact sub_eq_zero.mp h4

end Ws23NV3

open Polynomial CuspidalType in
theorem solution (q : ℕ) [Fact q.Prime] {α α' : (GaloisField q 2)ˣ}
    (h : IsConj (torus q α) (torus q α')) : α' = α ∨ α' = α ^ q :=
  Ws23NV3.main_b q h
