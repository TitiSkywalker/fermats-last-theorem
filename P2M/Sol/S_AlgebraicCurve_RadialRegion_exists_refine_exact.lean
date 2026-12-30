module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Archimedean.Class
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.Sites.SmallAffineZariski
import Mathlib.AlgebraicTopology.SimplicialSet.NonDegenerateSimplices
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Data.Num.Basic
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PSigma.Order
import Mathlib.Data.Semiquot
import Mathlib.Data.Sigma.Order
import Mathlib.Data.WSeq.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Lex
import Mathlib.Order.Quotient
import Mathlib.Order.Shrink
import Mathlib.Order.Types.Arithmetic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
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
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Specialization
import Mathlib.Topology.WithTopology
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_AlgebraicCurve_CellDissection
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
namespace P2MW.S_AlgebraicCurve_RadialRegion_exists_refine_exact

set_option autoImplicit false

open AlgebraicCurve

noncomputable section

namespace RadialRefine

section Refine

variable (R : RadialRegion) (T : Finset ℝ)

private def brk : Finset ℝ := Finset.univ.image R.φs ∪ T

private theorem zero_mem_brk : (0 : ℝ) ∈ brk R T := by
  show (0 : ℝ) ∈ Finset.univ.image R.φs ∪ T
  exact Finset.mem_union.mpr (Or.inl (Finset.mem_image.mpr ⟨0, Finset.mem_univ _, R.hφ0⟩))

private theorem two_pi_mem_brk : (2 * Real.pi) ∈ brk R T := by
  show (2 * Real.pi) ∈ Finset.univ.image R.φs ∪ T
  exact Finset.mem_union.mpr
    (Or.inl (Finset.mem_image.mpr ⟨Fin.last _, Finset.mem_univ _, R.hφN⟩))

private theorem mem_brk_of_φs (i : Fin (R.N + 1)) : R.φs i ∈ brk R T := by
  show R.φs i ∈ Finset.univ.image R.φs ∪ T
  exact Finset.mem_union.mpr (Or.inl (Finset.mem_image.mpr ⟨i, Finset.mem_univ _, rfl⟩))

private theorem brk_nonneg (hT : ∀ t ∈ T, 0 ≤ t ∧ t ≤ 2 * Real.pi) :
    ∀ z ∈ brk R T, 0 ≤ z := by
  intro z hz
  have hz' : z ∈ Finset.univ.image R.φs ∪ T := hz
  rcases Finset.mem_union.mp hz' with h | h
  · obtain ⟨k, -, rfl⟩ := Finset.mem_image.mp h
    rw [← R.hφ0]
    exact R.hmono.monotone (Fin.zero_le k)
  · exact (hT z h).1

private theorem brk_le (hT : ∀ t ∈ T, 0 ≤ t ∧ t ≤ 2 * Real.pi) :
    ∀ z ∈ brk R T, z ≤ 2 * Real.pi := by
  intro z hz
  have hz' : z ∈ Finset.univ.image R.φs ∪ T := hz
  rcases Finset.mem_union.mp hz' with h | h
  · obtain ⟨k, -, rfl⟩ := Finset.mem_image.mp h
    rw [← R.hφN]
    exact R.hmono.monotone (Fin.le_last k)
  · exact (hT z h).2

private def N' : ℕ := (brk R T).card - 1

private theorem brk_card : (brk R T).card = N' R T + 1 := by
  have h : 0 < (brk R T).card := Finset.card_pos.mpr ⟨0, zero_mem_brk R T⟩
  unfold N'
  omega

private def emb : Fin (N' R T + 1) → ℝ := ⇑((brk R T).orderEmbOfFin (brk_card R T))

private theorem emb_mem (i : Fin (N' R T + 1)) : emb R T i ∈ brk R T :=
  (brk R T).orderEmbOfFin_mem (brk_card R T) i

private theorem emb_surj {z : ℝ} (hz : z ∈ brk R T) : ∃ i, emb R T i = z := by
  have hz' : z ∈ Set.range ((brk R T).orderEmbOfFin (brk_card R T)) := by
    rw [Finset.range_orderEmbOfFin]
    exact_mod_cast hz
  obtain ⟨i, hi⟩ := hz'
  exact ⟨i, hi⟩

private theorem emb_strictMono : StrictMono (emb R T) :=
  ((brk R T).orderEmbOfFin (brk_card R T)).strictMono

private theorem emb_zero (hT : ∀ t ∈ T, 0 ≤ t ∧ t ≤ 2 * Real.pi) : emb R T 0 = 0 := by
  have h1 := (brk R T).orderEmbOfFin_zero (brk_card R T) (Nat.succ_pos (N' R T))
  have h2 : (brk R T).min' ⟨0, zero_mem_brk R T⟩ = 0 :=
    le_antisymm ((brk R T).min'_le 0 (zero_mem_brk R T))
      ((brk R T).le_min' _ _ (brk_nonneg R T hT))
  rw [← h2]
  exact h1

private theorem emb_last (hT : ∀ t ∈ T, 0 ≤ t ∧ t ≤ 2 * Real.pi) :
    emb R T (Fin.last (N' R T)) = 2 * Real.pi := by
  have h1 := (brk R T).orderEmbOfFin_last (brk_card R T) (Nat.succ_pos (N' R T))
  have h2 : (brk R T).max' ⟨0, zero_mem_brk R T⟩ = 2 * Real.pi :=
    le_antisymm ((brk R T).max'_le _ _ (brk_le R T hT))
      ((brk R T).le_max' _ (two_pi_mem_brk R T))
  rw [← h2]
  exact h1

private theorem coe_brk : ((brk R T : Finset ℝ) : Set ℝ) = Set.range R.φs ∪ (T : Set ℝ) := by
  unfold brk
  simp only [Finset.coe_union, Finset.coe_image, Finset.coe_univ, Set.image_univ]

private theorem range_emb : Set.range (emb R T) = Set.range R.φs ∪ (T : Set ℝ) := by
  unfold emb
  rw [Finset.range_orderEmbOfFin]
  exact coe_brk R T

private theorem harc (hT : ∀ t ∈ T, 0 ≤ t ∧ t ≤ 2 * Real.pi) (k' : Fin (N' R T)) :
    ∃ k : Fin R.N,
      R.φs k.castSucc ≤ emb R T k'.castSucc ∧ emb R T k'.succ ≤ R.φs k.succ := by
  classical
  have hab : emb R T k'.castSucc < emb R T k'.succ := emb_strictMono R T Fin.castSucc_lt_succ
  set a := emb R T k'.castSucc with ha
  set b := emb R T k'.succ with hb
  have haS := emb_mem R T k'.castSucc
  have hbS := emb_mem R T k'.succ
  set lows : Finset (Fin (R.N + 1)) := Finset.univ.filter (fun k => R.φs k ≤ a)
    with hlows
  have hlne : lows.Nonempty := by
    refine ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩⟩
    rw [R.hφ0]
    exact brk_nonneg R T hT _ haS
  set k₀ : Fin (R.N + 1) := lows.max' hlne with hk₀def
  have hk₀ : R.φs k₀ ≤ a := (Finset.mem_filter.mp (lows.max'_mem hlne)).2
  have hk₀max : ∀ j : Fin (R.N + 1), R.φs j ≤ a → j ≤ k₀ := fun j hj =>
    lows.le_max' j (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hj⟩)
  have hk₀lt : k₀ < Fin.last R.N := by
    rcases lt_or_eq_of_le (Fin.le_last k₀) with h | h
    · exact h
    · exfalso
      rw [h, R.hφN] at hk₀
      have hble := brk_le R T hT _ hbS
      linarith
  set k : Fin R.N := k₀.castPred hk₀lt.ne with hkdef
  have hkc : k.castSucc = k₀ := Fin.castSucc_castPred _ _
  refine ⟨k, by rw [hkc]; exact hk₀, ?_⟩
  have hlt : a < R.φs k.succ := by
    by_contra hcon
    push Not at hcon
    have h1 := hk₀max k.succ hcon
    rw [← hkc] at h1
    exact absurd Fin.castSucc_lt_succ (not_lt.mpr h1)
  by_contra hcon
  push Not at hcon
  obtain ⟨j, hj⟩ := emb_surj R T (mem_brk_of_φs R T k.succ)
  have hj1 : k'.castSucc < j := by
    refine (emb_strictMono R T).lt_iff_lt.mp ?_
    rw [hj]
    exact hlt
  have hj2 : j < k'.succ := by
    refine (emb_strictMono R T).lt_iff_lt.mp ?_
    rw [hj]
    exact hcon
  rw [Fin.lt_def] at hj1 hj2
  rw [Fin.val_castSucc] at hj1
  rw [Fin.val_succ] at hj2
  omega

private theorem emb_consec (k' : Fin (N' R T)) :
    ∀ t ∈ brk R T, t ∉ Set.Ioo (emb R T k'.castSucc) (emb R T k'.succ) := by
  intro t ht hmem
  obtain ⟨j, hj⟩ := emb_surj R T ht
  have hj1 : k'.castSucc < j := by
    refine (emb_strictMono R T).lt_iff_lt.mp ?_
    rw [hj]
    exact hmem.1
  have hj2 : j < k'.succ := by
    refine (emb_strictMono R T).lt_iff_lt.mp ?_
    rw [hj]
    exact hmem.2
  rw [Fin.lt_def] at hj1 hj2
  rw [Fin.val_castSucc] at hj1
  rw [Fin.val_succ] at hj2
  omega

noncomputable def refineExact (hT : ∀ t ∈ T, 0 ≤ t ∧ t ≤ 2 * Real.pi) : RadialRegion where
  q := R.q
  r := R.r
  hcont := R.hcont
  hper := R.hper
  hpos := R.hpos
  N := N' R T
  φs := emb R T
  hφ0 := emb_zero R T hT
  hφN := emb_last R T hT
  hmono := emb_strictMono R T
  hC2 := fun k' => by
    obtain ⟨k, h1, h2⟩ := harc R T hT k'
    exact (R.hC2 k).mono (Set.Icc_subset_Icc h1 h2)

theorem refineExact_q (hT : ∀ t ∈ T, 0 ≤ t ∧ t ≤ 2 * Real.pi) :
    (refineExact R T hT).q = R.q := rfl

theorem refineExact_r (hT : ∀ t ∈ T, 0 ≤ t ∧ t ≤ 2 * Real.pi) :
    (refineExact R T hT).r = R.r := rfl

theorem refineExact_K (hT : ∀ t ∈ T, 0 ≤ t ∧ t ≤ 2 * Real.pi) :
    (refineExact R T hT).K = R.K := rfl

theorem refineExact_Kint (hT : ∀ t ∈ T, 0 ≤ t ∧ t ≤ 2 * Real.pi) :
    (refineExact R T hT).Kint = R.Kint := rfl

theorem refineExact_loop (hT : ∀ t ∈ T, 0 ≤ t ∧ t ≤ 2 * Real.pi) :
    (refineExact R T hT).loop = R.loop := rfl

theorem range_φs (hT : ∀ t ∈ T, 0 ≤ t ∧ t ≤ 2 * Real.pi) :
    Set.range (refineExact R T hT).φs = Set.range R.φs ∪ (T : Set ℝ) :=
  range_emb R T

theorem N_add_one_ncard (hT : ∀ t ∈ T, 0 ≤ t ∧ t ≤ 2 * Real.pi) :
    (refineExact R T hT).N + 1 = (Set.range R.φs ∪ (T : Set ℝ)).ncard := by
  rw [← coe_brk R T, Set.ncard_coe_finset]
  exact (brk_card R T).symm

theorem not_mem_Ioo_φs (hT : ∀ t ∈ T, 0 ≤ t ∧ t ≤ 2 * Real.pi) (k : Fin (refineExact R T hT).N) :
    ∀ t ∈ Set.range R.φs ∪ (T : Set ℝ),
      t ∉ Set.Ioo ((refineExact R T hT).φs k.castSucc) ((refineExact R T hT).φs k.succ) := by
  intro t ht
  rw [← coe_brk R T] at ht
  exact emb_consec R T k t (Finset.mem_coe.mp ht)

theorem exists_arcIcc_subset (hT : ∀ t ∈ T, 0 ≤ t ∧ t ≤ 2 * Real.pi)
    (k' : Fin (refineExact R T hT).N) :
    ∃ k : Fin R.N, (refineExact R T hT).arcIcc k' ⊆ R.arcIcc k := by
  obtain ⟨k, h1, h2⟩ := harc R T hT k'
  exact ⟨k, Set.Icc_subset_Icc h1 h2⟩

end Refine

section Statement

open scoped Real
open Set

theorem exists_refine_exact (R : RadialRegion) (T : Finset ℝ)
    (hT : ∀ t ∈ T, 0 ≤ t ∧ t ≤ 2 * π) :
    ∃ R' : RadialRegion,
      R'.q = R.q ∧ R'.r = R.r ∧ R'.K = R.K ∧ R'.Kint = R.Kint ∧ R'.loop = R.loop ∧
      Set.range R'.φs = Set.range R.φs ∪ (T : Set ℝ) ∧
      R'.N + 1 = (Set.range R.φs ∪ (T : Set ℝ)).ncard ∧
      (∀ k' : Fin R'.N, ∀ t ∈ Set.range R.φs ∪ (T : Set ℝ),
        t ∉ Ioo (R'.φs k'.castSucc) (R'.φs k'.succ)) ∧
      (∀ k' : Fin R'.N, ∃ k : Fin R.N, R'.arcIcc k' ⊆ R.arcIcc k) := by
  exact ⟨refineExact R T hT, refineExact_q R T hT, refineExact_r R T hT, refineExact_K R T hT,
    refineExact_Kint R T hT, refineExact_loop R T hT, range_φs R T hT, N_add_one_ncard R T hT,
    not_mem_Ioo_φs R T hT, exists_arcIcc_subset R T hT⟩

end Statement

end RadialRefine

end

open scoped Real
open AlgebraicCurve Set

theorem solution (R : RadialRegion) (T : Finset ℝ)
    (hT : ∀ t ∈ T, 0 ≤ t ∧ t ≤ 2 * π) :
    ∃ R' : RadialRegion,
      R'.q = R.q ∧ R'.r = R.r ∧ R'.K = R.K ∧ R'.Kint = R.Kint ∧ R'.loop = R.loop ∧
      Set.range R'.φs = Set.range R.φs ∪ (T : Set ℝ) ∧
      R'.N + 1 = (Set.range R.φs ∪ (T : Set ℝ)).ncard ∧
      (∀ k' : Fin R'.N, ∀ t ∈ Set.range R.φs ∪ (T : Set ℝ),
        t ∉ Ioo (R'.φs k'.castSucc) (R'.φs k'.succ)) ∧
      (∀ k' : Fin R'.N, ∃ k : Fin R.N, R'.arcIcc k' ⊆ R.arcIcc k) := RadialRefine.exists_refine_exact (R := R) (T := T) (hT := hT)
