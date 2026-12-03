import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Affine
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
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
namespace P2MW.S_AlgebraicGeometry_Scheme_OrderedAffineCover_exists_inf_cocycle_of_face_cocycle

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry Opposite TopologicalSpace

universe u

noncomputable section

namespace B26

abbrev rO {Y : Scheme.{u}} {A B : Y.Opens} (h : B ≤ A) : Γ(Y, A) →+* Γ(Y, B) :=
  (Y.presheaf.map (homOfLE h).op).hom

theorem rO_rO {Y : Scheme.{u}} {A B C : Y.Opens} (hBA : B ≤ A) (hCB : C ≤ B) (g : Γ(Y, A)) :
    rO hCB (rO hBA g) = rO (hCB.trans hBA) g := by
  change (Y.presheaf.map (homOfLE hBA).op ≫ Y.presheaf.map (homOfLE hCB).op).hom g = _
  rw [← Functor.map_comp]; rfl

theorem rO_refl {Y : Scheme.{u}} {A : Y.Opens} (g : Γ(Y, A)) : rO (le_refl A) g = g := by
  change (Y.presheaf.map (homOfLE (le_refl A)).op).hom g = g
  rw [Subsingleton.elim (homOfLE (le_refl A)) (𝟙 A), op_id, Y.presheaf.map_id]; rfl

variable {Y : Scheme.{u}} (𝒱 : Y.OrderedAffineCover)

def pr (a b : 𝒱.ι) (h : a < b) : 𝒱.Idx 1 :=
  ⟨![a, b], Fin.strictMono_iff_lt_succ.2 (by intro i; fin_cases i; simpa using h)⟩

def tr (a b c : 𝒱.ι) (hab : a < b) (hbc : b < c) : 𝒱.Idx 2 :=
  ⟨![a, b, c], Fin.strictMono_iff_lt_succ.2 (by
    intro i; fin_cases i
    · simpa using hab
    · simpa using hbc)⟩

theorem le_inter_pr (a b : 𝒱.ι) (h : a < b) {W : Y.Opens} (ha : W ≤ 𝒱.U a) (hb : W ≤ 𝒱.U b) :
    W ≤ 𝒱.inter (pr 𝒱 a b h) := by
  unfold Scheme.OrderedAffineCover.inter
  apply le_iInf; intro j; fin_cases j
  · exact ha
  · exact hb

theorem le_inter_tr (a b c : 𝒱.ι) (hab : a < b) (hbc : b < c) {W : Y.Opens} (ha : W ≤ 𝒱.U a)
    (hb : W ≤ 𝒱.U b) (hc : W ≤ 𝒱.U c) : W ≤ 𝒱.inter (tr 𝒱 a b c hab hbc) := by
  unfold Scheme.OrderedAffineCover.inter
  apply le_iInf; intro j; fin_cases j
  · exact ha
  · exact hb
  · exact hc

theorem face_tr_two (a b c : 𝒱.ι) (hab : a < b) (hbc : b < c) :
    𝒱.face (tr 𝒱 a b c hab hbc) 2 = pr 𝒱 a b hab := by
  apply Subtype.ext; funext i; fin_cases i <;> rfl

theorem face_tr_zero (a b c : 𝒱.ι) (hab : a < b) (hbc : b < c) :
    𝒱.face (tr 𝒱 a b c hab hbc) 0 = pr 𝒱 b c hbc := by
  apply Subtype.ext; funext i; fin_cases i <;> rfl

theorem face_tr_one (a b c : 𝒱.ι) (hab : a < b) (hbc : b < c) :
    𝒱.face (tr 𝒱 a b c hab hbc) 1 = pr 𝒱 a c (hab.trans hbc) := by
  apply Subtype.ext; funext i; fin_cases i <;> rfl

theorem pr_eq (s : 𝒱.Idx 1) : pr 𝒱 (s.1 0) (s.1 1) (s.2 (by decide)) = s := by
  apply Subtype.ext; funext i; fin_cases i <;> rfl

theorem res_congr {I : Type*} (O : I → Y.Opens) (x : ∀ s, Γ(Y, O s)) {s s' : I} (e : s = s')
    {W : Y.Opens} (h : W ≤ O s) (h' : W ≤ O s') : rO h (x s) = rO h' (x s') := by
  subst e; rfl

section cocycle

variable (u u' : ∀ s : 𝒱.Idx 1, Γ(Y, 𝒱.inter s)) (huu' : ∀ s : 𝒱.Idx 1, u s * u' s = 1)
  (hcoc : ∀ r : 𝒱.Idx 2,
    (Y.presheaf.map (homOfLE (𝒱.inter_le_inter_face r 2)).op).hom (u (𝒱.face r 2)) *
        (Y.presheaf.map (homOfLE (𝒱.inter_le_inter_face r 0)).op).hom (u (𝒱.face r 0)) =
      (Y.presheaf.map (homOfLE (𝒱.inter_le_inter_face r 1)).op).hom (u (𝒱.face r 1)))

def uW (a b : 𝒱.ι) (h : a < b) (W : Y.Opens) (ha : W ≤ 𝒱.U a) (hb : W ≤ 𝒱.U b) : Γ(Y, W) :=
  rO (le_inter_pr 𝒱 a b h ha hb) (u (pr 𝒱 a b h))

include hcoc in
theorem uW_mul_uW (a b c : 𝒱.ι) (hab : a < b) (hbc : b < c) (W : Y.Opens) (ha : W ≤ 𝒱.U a)
    (hb : W ≤ 𝒱.U b) (hc : W ≤ 𝒱.U c) :
    uW 𝒱 u a b hab W ha hb * uW 𝒱 u b c hbc W hb hc = uW 𝒱 u a c (hab.trans hbc) W ha hc := by
  have h := congrArg (rO (le_inter_tr 𝒱 a b c hab hbc ha hb hc)) (hcoc (tr 𝒱 a b c hab hbc))
  rw [map_mul] at h
  change rO _ (rO _ _) * rO _ (rO _ _) = rO _ (rO _ _) at h
  rw [rO_rO, rO_rO, rO_rO] at h
  unfold uW
  rw [res_congr 𝒱.inter u (face_tr_two 𝒱 a b c hab hbc) _ (le_inter_pr 𝒱 a b hab ha hb),
    res_congr 𝒱.inter u (face_tr_zero 𝒱 a b c hab hbc) _ (le_inter_pr 𝒱 b c hbc hb hc),
    res_congr 𝒱.inter u (face_tr_one 𝒱 a b c hab hbc) _ (le_inter_pr 𝒱 a c (hab.trans hbc) ha hc)] at h
  exact h

include huu' in
theorem uW_mul_u'W (a b : 𝒱.ι) (h : a < b) (W : Y.Opens) (ha : W ≤ 𝒱.U a) (hb : W ≤ 𝒱.U b) :
    uW 𝒱 u a b h W ha hb * uW 𝒱 u' a b h W ha hb = 1 := by
  unfold uW
  rw [← map_mul, huu', map_one]

def θ (i j : 𝒱.ι) (W : Y.Opens) (hi : W ≤ 𝒱.U i) (hj : W ≤ 𝒱.U j) : Γ(Y, W) :=
  if h : i < j then uW 𝒱 u' i j h W hi hj else if h' : j < i then uW 𝒱 u j i h' W hj hi else 1

theorem rO_uW (a b : 𝒱.ι) (h : a < b) (W : Y.Opens) (ha : W ≤ 𝒱.U a) (hb : W ≤ 𝒱.U b)
    {W' : Y.Opens} (hW : W' ≤ W) :
    rO hW (uW 𝒱 u a b h W ha hb) = uW 𝒱 u a b h W' (hW.trans ha) (hW.trans hb) := by
  unfold uW; rw [rO_rO]

theorem rO_θ (i j : 𝒱.ι) (W : Y.Opens) (hi : W ≤ 𝒱.U i) (hj : W ≤ 𝒱.U j) {W' : Y.Opens} (hW : W' ≤ W) :
    rO hW (θ 𝒱 u u' i j W hi hj) = θ 𝒱 u u' i j W' (hW.trans hi) (hW.trans hj) := by
  unfold θ
  split_ifs <;> first | exact rO_uW 𝒱 _ _ _ _ _ _ _ hW | exact map_one _

include huu' hcoc in
theorem θ_mul_θ (i j k : 𝒱.ι) (W : Y.Opens) (hi : W ≤ 𝒱.U i) (hj : W ≤ 𝒱.U j) (hk : W ≤ 𝒱.U k) :
    θ 𝒱 u u' i j W hi hj * θ 𝒱 u u' j k W hj hk = θ 𝒱 u u' i k W hi hk := by
  have T := uW_mul_uW 𝒱 u hcoc
  have I := uW_mul_u'W 𝒱 u u' huu'
  unfold θ
  rcases lt_trichotomy i j with hij | rfl | hji
  · rcases lt_trichotomy j k with hjk | rfl | hkj
    ·
      have hik := hij.trans hjk
      rw [dif_pos hij, dif_pos hjk, dif_pos hik]
      have e := T i j k hij hjk W hi hj hk
      have e1 := I i j hij W hi hj
      have e2 := I j k hjk W hj hk
      have e3 := I i k hik W hi hk
      calc _ = uW 𝒱 u' i j hij W hi hj * uW 𝒱 u' j k hjk W hj hk *
            (uW 𝒱 u i k hik W hi hk * uW 𝒱 u' i k hik W hi hk) := by rw [e3, mul_one]
        _ = uW 𝒱 u' i j hij W hi hj * uW 𝒱 u' j k hjk W hj hk *
            (uW 𝒱 u i j hij W hi hj * uW 𝒱 u j k hjk W hj hk * uW 𝒱 u' i k hik W hi hk) := by rw [e]
        _ = (uW 𝒱 u i j hij W hi hj * uW 𝒱 u' i j hij W hi hj) *
            (uW 𝒱 u j k hjk W hj hk * uW 𝒱 u' j k hjk W hj hk) * uW 𝒱 u' i k hik W hi hk := by ring
        _ = _ := by rw [e1, e2, one_mul, one_mul]
    ·
      rw [dif_pos hij, dif_neg (lt_irrefl j), dif_neg (lt_irrefl j), mul_one]
    · rcases lt_trichotomy i k with hik | rfl | hki
      ·
        rw [dif_pos hij, dif_neg (not_lt_of_gt hkj), dif_pos hkj, dif_pos hik]
        have e := T i k j hik hkj W hi hk hj
        calc _ = uW 𝒱 u' i j hij W hi hj * uW 𝒱 u k j hkj W hk hj *
              (uW 𝒱 u i k hik W hi hk * uW 𝒱 u' i k hik W hi hk) := by rw [I i k hik W hi hk, mul_one]
          _ = (uW 𝒱 u i k hik W hi hk * uW 𝒱 u k j hkj W hk hj) * uW 𝒱 u' i j hij W hi hj *
              uW 𝒱 u' i k hik W hi hk := by ring
          _ = _ := by rw [e, I i j hij W hi hj, one_mul]
      ·
        rw [dif_pos hij, dif_neg (not_lt_of_gt hij), dif_pos hij, dif_neg (lt_irrefl i), dif_neg (lt_irrefl i),
          mul_comm, I i j hij W hi hj]
      ·
        rw [dif_pos hij, dif_neg (not_lt_of_gt hkj), dif_pos hkj, dif_neg (not_lt_of_gt hki), dif_pos hki]
        have e := T k i j hki hij W hk hi hj
        calc _ = uW 𝒱 u' i j hij W hi hj * (uW 𝒱 u k i hki W hk hi * uW 𝒱 u i j hij W hi hj) := by rw [e]
          _ = _ := by rw [mul_comm, mul_assoc, I i j hij W hi hj, mul_one]
  ·
    rw [dif_neg (lt_irrefl i), dif_neg (lt_irrefl i), one_mul]
  · rcases lt_trichotomy j k with hjk | rfl | hkj
    · rcases lt_trichotomy i k with hik | rfl | hki
      ·
        rw [dif_neg (not_lt_of_gt hji), dif_pos hji, dif_pos hjk, dif_pos hik]
        have e := T j i k hji hik W hj hi hk
        calc _ = uW 𝒱 u j i hji W hj hi * uW 𝒱 u' j k hjk W hj hk *
              (uW 𝒱 u i k hik W hi hk * uW 𝒱 u' i k hik W hi hk) := by rw [I i k hik W hi hk, mul_one]
          _ = (uW 𝒱 u j i hji W hj hi * uW 𝒱 u i k hik W hi hk) * uW 𝒱 u' j k hjk W hj hk *
              uW 𝒱 u' i k hik W hi hk := by ring
          _ = _ := by rw [e, I j k hjk W hj hk, one_mul]
      ·
        rw [dif_neg (not_lt_of_gt hji), dif_pos hji, dif_pos hji, dif_neg (lt_irrefl i), dif_neg (lt_irrefl i),
          I j i hji W hj hi]
      ·
        rw [dif_neg (not_lt_of_gt hji), dif_pos hji, dif_pos hjk, dif_neg (not_lt_of_gt hki), dif_pos hki]
        have e := T j k i hjk hki W hj hk hi
        calc _ = uW 𝒱 u j k hjk W hj hk * uW 𝒱 u k i hki W hk hi * uW 𝒱 u' j k hjk W hj hk := by rw [e]
          _ = _ := by rw [mul_assoc, mul_comm (uW 𝒱 u k i hki W hk hi), ← mul_assoc, I j k hjk W hj hk, one_mul]
    ·
      rw [dif_neg (not_lt_of_gt hji), dif_pos hji, dif_neg (lt_irrefl j), dif_neg (lt_irrefl j), mul_one]
    ·
      have hki := hkj.trans hji
      rw [dif_neg (not_lt_of_gt hji), dif_pos hji, dif_neg (not_lt_of_gt hkj), dif_pos hkj,
        dif_neg (not_lt_of_gt hki), dif_pos hki, mul_comm]
      exact T k j i hkj hji W hk hj hi

include huu' hcoc in
theorem θ_mul_θ_swap (a b : 𝒱.ι) (W : Y.Opens) (ha : W ≤ 𝒱.U a) (hb : W ≤ 𝒱.U b) :
    θ 𝒱 u u' a b W ha hb * θ 𝒱 u u' b a W hb ha = 1 := by
  rw [θ_mul_θ 𝒱 u u' huu' hcoc]
  unfold θ; rw [dif_neg (lt_irrefl a), dif_neg (lt_irrefl a)]

theorem θ_pair (s : 𝒱.Idx 1) (h0 : 𝒱.inter s ≤ 𝒱.U (s.1 0)) (h1 : 𝒱.inter s ≤ 𝒱.U (s.1 1)) :
    θ 𝒱 u u' (s.1 1) (s.1 0) (𝒱.inter s) h1 h0 = u s := by
  have hs : s.1 0 < s.1 1 := s.2 (by decide)
  unfold θ
  rw [dif_neg (not_lt_of_gt hs), dif_pos hs]
  unfold uW
  rw [res_congr 𝒱.inter u (pr_eq 𝒱 s) _ le_rfl]
  exact rO_refl _

end cocycle

end B26
end

theorem solution
    {Y : Scheme.{u}} (𝒱 : Y.OrderedAffineCover)
    (u u' : ∀ s : 𝒱.Idx 1, Γ(Y, 𝒱.inter s)) (huu' : ∀ s : 𝒱.Idx 1, u s * u' s = 1)
    (hcoc : ∀ r : 𝒱.Idx 2,
      (Y.presheaf.map (homOfLE (𝒱.inter_le_inter_face r 2)).op).hom (u (𝒱.face r 2)) *
          (Y.presheaf.map (homOfLE (𝒱.inter_le_inter_face r 0)).op).hom (u (𝒱.face r 0)) =
        (Y.presheaf.map (homOfLE (𝒱.inter_le_inter_face r 1)).op).hom (u (𝒱.face r 1))) :
    ∃ W : ∀ a b : 𝒱.ι, Γ(Y, 𝒱.U a ⊓ 𝒱.U b),
      (∀ a : 𝒱.ι, W a a = 1) ∧ (∀ a b : 𝒱.ι, IsUnit (W a b)) ∧
      (∀ a b c : 𝒱.ι,
        (Y.presheaf.map (homOfLE (inf_le_left : 𝒱.U a ⊓ 𝒱.U b ⊓ 𝒱.U c ≤ 𝒱.U a ⊓ 𝒱.U b)).op).hom (W a b) *
            (Y.presheaf.map (homOfLE (le_inf (inf_le_left.trans inf_le_right) inf_le_right :
              𝒱.U a ⊓ 𝒱.U b ⊓ 𝒱.U c ≤ 𝒱.U b ⊓ 𝒱.U c)).op).hom (W b c) =
          (Y.presheaf.map (homOfLE (le_inf (inf_le_left.trans inf_le_left) inf_le_right :
              𝒱.U a ⊓ 𝒱.U b ⊓ 𝒱.U c ≤ 𝒱.U a ⊓ 𝒱.U c)).op).hom (W a c)) ∧
      (∀ s : 𝒱.Idx 1,
        (Y.presheaf.map (homOfLE (le_inf (𝒱.inter_le s 0) (𝒱.inter_le s 1) :
          𝒱.inter s ≤ 𝒱.U (s.1 0) ⊓ 𝒱.U (s.1 1))).op).hom (W (s.1 0) (s.1 1)) = u s) := by
  refine ⟨fun a b => B26.θ 𝒱 u u' b a (𝒱.U a ⊓ 𝒱.U b) inf_le_right inf_le_left, ?_, ?_, ?_, ?_⟩
  · intro a
    show B26.θ 𝒱 u u' a a _ _ _ = 1
    unfold B26.θ; rw [dif_neg (lt_irrefl a), dif_neg (lt_irrefl a)]
  · intro a b
    show IsUnit (B26.θ 𝒱 u u' b a (𝒱.U a ⊓ 𝒱.U b) inf_le_right inf_le_left)
    exact IsUnit.of_mul_eq_one _ (B26.θ_mul_θ_swap 𝒱 u u' huu' hcoc b a (𝒱.U a ⊓ 𝒱.U b) inf_le_right inf_le_left)
  · intro a b c
    change B26.rO _ _ * B26.rO _ _ = B26.rO _ _
    rw [B26.rO_θ, B26.rO_θ, B26.rO_θ, mul_comm]
    exact B26.θ_mul_θ 𝒱 u u' huu' hcoc c b a _ _ _ _
  · intro s
    change B26.rO _ _ = _
    rw [B26.rO_θ]
    exact B26.θ_pair 𝒱 u u' s _ _
