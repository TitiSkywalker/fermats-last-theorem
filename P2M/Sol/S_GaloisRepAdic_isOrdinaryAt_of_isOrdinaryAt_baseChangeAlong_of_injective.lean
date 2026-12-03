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
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Sheaves.Init
import Definitions.Def_GaloisRep_Adic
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
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Filtered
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
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Definitions.Def_GaloisRep_LocalConditions
namespace P2MW.S_GaloisRepAdic_isOrdinaryAt_of_isOrdinaryAt_baseChangeAlong_of_injective

open Polynomial TensorProduct

set_option autoImplicit false
set_option maxHeartbeats 4000000

namespace OrdPtSat

section Sat

variable {A : Type} [CommRing A] [IsDomain A]
variable {V : Type} [AddCommGroup V] [Module A V]

def sat (N : Submodule A V) : Submodule A V where
  carrier := {v | ∃ a : A, a ≠ 0 ∧ a • v ∈ N}
  add_mem' := by
    rintro x y ⟨a, ha, hax⟩ ⟨b, hb, hby⟩
    refine ⟨a * b, mul_ne_zero ha hb, ?_⟩
    rw [smul_add]
    refine N.add_mem ?_ ?_
    · rw [mul_comm, mul_smul]; exact N.smul_mem b hax
    · rw [mul_smul]; exact N.smul_mem a hby
  zero_mem' := ⟨1, one_ne_zero, by simp⟩
  smul_mem' := by
    rintro c x ⟨a, ha, hax⟩
    exact ⟨a, ha, by rw [smul_comm]; exact N.smul_mem c hax⟩

theorem le_sat (N : Submodule A V) : N ≤ sat N :=
  fun v hv => ⟨1, one_ne_zero, by simpa using hv⟩

theorem sat_ne_bot {N : Submodule A V} (hN : N ≠ ⊥) : sat N ≠ ⊥ := by
  intro h
  exact hN (le_bot_iff.mp (h ▸ le_sat N))

theorem sat_saturated {N : Submodule A V} {a : A} {v : V} (ha : a ≠ 0)
    (hav : a • v ∈ sat N) : v ∈ sat N := by
  obtain ⟨b, hb, hbav⟩ := hav
  exact ⟨b * a, mul_ne_zero hb ha, by rwa [mul_smul]⟩

theorem sat_stable {N : Submodule A V} (T : V →ₗ[A] V)
    (hT : ∀ v ∈ N, T v ∈ N) : ∀ v ∈ sat N, T v ∈ sat N := by
  rintro v ⟨a, ha, hav⟩
  exact ⟨a, ha, by rw [← map_smul]; exact hT _ hav⟩

theorem sat_pairDep {N : Submodule A V}
    (hdep : ∀ x ∈ N, ∀ y ∈ N, ∃ c d : A, ¬(c = 0 ∧ d = 0) ∧ c • x + d • y = 0) :
    ∀ x ∈ sat N, ∀ y ∈ sat N,
      ∃ c d : A, ¬(c = 0 ∧ d = 0) ∧ c • x + d • y = 0 := by
  rintro x ⟨a, ha, hax⟩ y ⟨b, hb, hby⟩
  obtain ⟨c, d, hcd, hrel⟩ := hdep _ hax _ hby
  refine ⟨c * a, d * b, ?_, ?_⟩
  · rintro ⟨hca, hdb⟩
    refine hcd ⟨?_, ?_⟩
    · rcases mul_eq_zero.mp hca with h | h
      · exact h
      · exact absurd h ha
    · rcases mul_eq_zero.mp hdb with h | h
      · exact h
      · exact absurd h hb
  · rw [mul_smul, mul_smul]
    exact hrel

end Sat

section Engine

variable {A : Type} [CommRing A] [IsDomain A] [IsDiscreteValuationRing A]
variable {V : Type} [AddCommGroup V] [Module A V] [Module.Free A V] [Module.Finite A V]

theorem exists_basis_span_of_saturated (hrk : Module.finrank A V = 2)
    (L : Submodule A V) (hL0 : L ≠ ⊥)
    (hdep : ∀ x ∈ L, ∀ y ∈ L, ∃ c d : A, ¬(c = 0 ∧ d = 0) ∧ c • x + d • y = 0)
    (hsat : ∀ (a : A) (v : V), a ≠ 0 → a • v ∈ L → v ∈ L) :
    ∃ b : Module.Basis (Fin 2) A V, L = A ∙ b 0 := by
  classical
  obtain ⟨n, snf⟩ := L.smithNormalForm (Module.finBasisOfFinrankEq A V hrk)
  obtain ⟨bM, bN, f, a, hsnf⟩ := snf
  have hn1 : 1 ≤ n := by
    by_contra hn
    push Not at hn
    interval_cases n
    apply hL0
    rw [Submodule.eq_bot_iff]
    intro x hx
    have hrepr := bN.sum_repr ⟨x, hx⟩
    simp only [Finset.univ_eq_empty, Finset.sum_empty] at hrepr
    exact congrArg Subtype.val hrepr.symm
  have hn2 : n ≤ 1 := by
    by_contra hn
    push Not at hn
    have h0n : (0 : ℕ) < n := by omega
    have h1n : (1 : ℕ) < n := hn
    set i0 : Fin n := ⟨0, h0n⟩ with hi0
    set i1 : Fin n := ⟨1, h1n⟩ with hi1
    have hne : i1 ≠ i0 := by
      simp [hi0, hi1, Fin.ext_iff]
    obtain ⟨c, d, hcd, hrel⟩ :=
      hdep (bN i0 : V) (bN i0).2 (bN i1 : V) (bN i1).2
    have hrelL : c • bN i0 + d • bN i1 = (0 : ↥L) := by
      apply Subtype.ext
      simpa using hrel
    have hfs := congrArg (fun z => bN.repr z) hrelL
    simp only [map_add, map_smul, Module.Basis.repr_self, map_zero] at hfs
    have hc : c = 0 := by
      have h2 := DFunLike.congr_fun hfs i0
      simp only [Finsupp.add_apply, Finsupp.smul_apply, Finsupp.single_eq_same,
        Finsupp.single_eq_of_ne (Ne.symm hne), smul_eq_mul, mul_one, mul_zero, add_zero,
        Finsupp.coe_zero, Pi.zero_apply] at h2
      exact h2
    have hd : d = 0 := by
      have h2 := DFunLike.congr_fun hfs i1
      simp only [Finsupp.add_apply, Finsupp.smul_apply, Finsupp.single_eq_same,
        Finsupp.single_eq_of_ne hne, smul_eq_mul, mul_one, mul_zero, zero_add,
        Finsupp.coe_zero, Pi.zero_apply] at h2
      exact h2
    exact hcd ⟨hc, hd⟩
  have hn : n = 1 := le_antisymm hn2 hn1
  subst hn
  have ha0 : a 0 ≠ 0 := by
    intro h0
    have hz : (bN 0 : V) = 0 := by rw [hsnf 0, h0, zero_smul]
    exact bN.ne_zero 0 (Subtype.ext hz)
  have hgen : bM (f 0) ∈ L := by
    refine hsat (a 0) (bM (f 0)) ha0 ?_
    rw [← hsnf 0]
    exact (bN 0).2
  have hspan : L = A ∙ bM (f 0) := by
    apply le_antisymm
    · intro x hx
      have hrepr := bN.sum_repr ⟨x, hx⟩
      rw [Fin.sum_univ_one] at hrepr
      have hcoe : (bN.repr ⟨x, hx⟩) 0 • ((bN 0 : ↥L) : V) = x := by
        have := congrArg Subtype.val hrepr
        simpa using this
      have hx2 : x = (bN.repr ⟨x, hx⟩ 0 * a 0) • bM (f 0) := by
        rw [mul_smul, ← hsnf 0]
        exact hcoe.symm
      rw [hx2]
      exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)
    · rw [Submodule.span_singleton_le_iff_mem]
      exact hgen
  refine ⟨bM.reindex (Equiv.swap (f 0) 0), ?_⟩
  rw [hspan]
  congr 1
  rw [Module.Basis.reindex_apply, Equiv.symm_swap, Equiv.swap_apply_right]

end Engine

section Psi

theorem one_tmul_injective {A : Type} [CommRing A] {B : Type} [CommRing B] [Algebra A B]
    (hinj : Function.Injective (algebraMap A B))
    {V : Type} [AddCommGroup V] [Module A V] [Module.Free A V] :
    Function.Injective (fun v : V => (1 : B) ⊗ₜ[A] v) := by
  have h1 : Function.Injective ((Algebra.linearMap A B).rTensor V) :=
    Module.Flat.rTensor_preserves_injective_linearMap (M := V) _ hinj
  intro x y hxy
  have h2 : ((Algebra.linearMap A B).rTensor V) ((TensorProduct.lid A V).symm x) =
      ((Algebra.linearMap A B).rTensor V) ((TensorProduct.lid A V).symm y) := by
    simpa [TensorProduct.lid_symm_apply, LinearMap.rTensor_tmul,
      Algebra.linearMap_apply, map_one] using hxy
  exact (TensorProduct.lid A V).symm.injective (h1 h2)

end Psi

section Coords

variable {A : Type} [CommRing A] [IsDomain A]
variable {V : Type} [AddCommGroup V] [Module A V]

omit [IsDomain A] in

theorem coeff_eq_of_combo_eq {B : Type} [CommRing B] [Algebra A B]
    (e : Module.Basis (Fin 2) A V) (c0 c1 d0 d1 : B)
    (h : c0 • ((e.baseChange B) 0) + c1 • ((e.baseChange B) 1)
       = d0 • ((e.baseChange B) 0) + d1 • ((e.baseChange B) 1)) :
    c0 = d0 ∧ c1 = d1 := by
  have hfs := congrArg (fun z => (e.baseChange B).repr z) h
  simp only [map_add, map_smul, Module.Basis.repr_self] at hfs
  constructor
  · have h2 := DFunLike.congr_fun hfs (0 : Fin 2)
    simp only [Finsupp.add_apply, Finsupp.smul_apply, Finsupp.single_eq_same,
      Finsupp.single_eq_of_ne (show (0 : Fin 2) ≠ 1 by decide), smul_eq_mul, mul_one,
      mul_zero, add_zero] at h2
    exact h2
  · have h2 := DFunLike.congr_fun hfs (1 : Fin 2)
    simp only [Finsupp.add_apply, Finsupp.smul_apply, Finsupp.single_eq_same,
      Finsupp.single_eq_of_ne (show (1 : Fin 2) ≠ 0 by decide), smul_eq_mul, mul_one,
      mul_zero, zero_add] at h2
    exact h2

theorem pair_dep_of_det_eq_zero (e : Module.Basis (Fin 2) A V) (x y : V)
    (hdet : e.repr x 0 * e.repr y 1 - e.repr x 1 * e.repr y 0 = 0) :
    ∃ c d : A, ¬(c = 0 ∧ d = 0) ∧ c • x + d • y = 0 := by
  have hx := e.sum_repr x
  have hy := e.sum_repr y
  rw [Fin.sum_univ_two] at hx hy
  set x0 := e.repr x 0 with hx0def
  set x1 := e.repr x 1 with hx1def
  set y0 := e.repr y 0 with hy0def
  set y1 := e.repr y 1 with hy1def
  by_cases h0 : x0 = 0
  · by_cases h1 : x1 = 0
    · refine ⟨1, 0, by simp, ?_⟩
      have hxz : x = 0 := by rw [← hx, h0, h1, zero_smul, zero_smul, add_zero]
      rw [hxz]; simp
    · have hy0 : y0 = 0 := by
        rw [h0, zero_mul, zero_sub, neg_eq_zero] at hdet
        rcases mul_eq_zero.mp hdet with h | h
        · exact absurd h h1
        · exact h
      refine ⟨-y1, x1, fun hc => h1 hc.2, ?_⟩
      rw [← hx, ← hy]
      match_scalars
      · linear_combination (-y1) * h0 + x1 * hy0
      · ring
  · refine ⟨-y0, x0, fun hc => h0 hc.2, ?_⟩
    rw [← hx, ← hy]
    match_scalars
    · ring
    · linear_combination hdet

end Coords

end OrdPtSat

set_option maxHeartbeats 8000000 in

theorem solution
    {A B : Type} [CommRing A] [IsDomain A] [IsDiscreteValuationRing A]
    [CommRing B] [IsLocalRing B] [IsDomain B]
    (φ : A →+* B) (hφ : IsLocalHom φ) (hinj : Function.Injective φ)
    (ρ : GaloisRepAdic A) (p : ℕ)
    (hram : ∀ P : ValuationSubring (AlgebraicClosure ℚ), P.LiesOverPrime p →
      ∃ σ ∈ P.inertiaSubgroupIn ℚ, ρ.ρ σ ≠ 1)
    (h : (ρ.baseChangeAlong φ hφ).IsOrdinaryAt p) :
    ρ.IsOrdinaryAt p := by
  classical
  letI : Algebra A B := φ.toAlgebra
  have halginj : Function.Injective (algebraMap A B) := hinj
  intro P hP
  obtain ⟨LB0, hLB10, hLBD0, hLBI0⟩ := h P hP
  obtain ⟨σ₀, hσ₀I, hσ₀ne⟩ := hram P hP

  let LB : Submodule B (B ⊗[A] ρ.V) := LB0
  have hLB1 : ∃ bB : Module.Basis (Fin 2) B (B ⊗[A] ρ.V), LB = B ∙ bB 0 := hLB10
  have hLBD : ∀ σ ∈ P.decompositionSubgroup ℚ, ∀ w ∈ LB,
      (ρ.ρ σ).baseChange B w ∈ LB := hLBD0
  have hLBI : ∀ σ ∈ P.inertiaSubgroupIn ℚ, ∀ w : B ⊗[A] ρ.V,
      (ρ.ρ σ).baseChange B w - w ∈ LB := hLBI0
  set ψ : ρ.V →ₗ[A] B ⊗[A] ρ.V := (TensorProduct.mk A B ρ.V) 1 with hψdef
  have hψ : ∀ v : ρ.V, ψ v = (1 : B) ⊗ₜ[A] v := fun v => rfl
  have hψinj : Function.Injective ψ := by
    have h1 := OrdPtSat.one_tmul_injective (A := A) (B := B) halginj (V := ρ.V)
    intro u v huv
    exact h1 (by simpa [hψ] using huv)
  have hψsmul : ∀ (a : A) (z : B ⊗[A] ρ.V), a • z = algebraMap A B a • z := fun a z =>
    (algebraMap_smul B a z).symm

  set N : Submodule A ρ.V := (LB.restrictScalars A).comap ψ with hNdef
  have hmemN : ∀ v : ρ.V, v ∈ N ↔ ψ v ∈ LB := fun v => Iff.rfl

  have hgen : ∀ σ ∈ P.inertiaSubgroupIn ℚ, ∀ v : ρ.V, ρ.ρ σ v - v ∈ N := by
    intro σ hσ v
    rw [hmemN]
    have hkey : ψ (ρ.ρ σ v - v) = (ρ.ρ σ).baseChange B (ψ v) - ψ v := by
      rw [ψ.map_sub]
      congr 1
    rw [hkey]
    exact hLBI σ hσ (ψ v)

  have hN0 : N ≠ ⊥ := by
    obtain ⟨v₀, hv₀⟩ : ∃ v : ρ.V, ρ.ρ σ₀ v ≠ v := by
      by_contra hall
      push Not at hall
      refine hσ₀ne (LinearMap.ext fun v => ?_)
      rw [hall v, Module.End.one_apply]
    rw [Submodule.ne_bot_iff]
    exact ⟨ρ.ρ σ₀ v₀ - v₀, hgen σ₀ hσ₀I v₀, sub_ne_zero.mpr hv₀⟩

  have hNstab : ∀ τ ∈ P.decompositionSubgroup ℚ, ∀ v ∈ N, ρ.ρ τ v ∈ N := by
    intro τ hτ v hv
    rw [hmemN] at hv ⊢
    have hkey : ψ (ρ.ρ τ v) = (ρ.ρ τ).baseChange B (ψ v) := by
      rw [hψ, hψ, LinearMap.baseChange_tmul]
    rw [hkey]
    exact hLBD τ hτ _ hv

  have hNdep : ∀ x ∈ N, ∀ y ∈ N,
      ∃ c d : A, ¬(c = 0 ∧ d = 0) ∧ c • x + d • y = 0 := by
    intro x hx y hy
    obtain ⟨bB, hbB⟩ := hLB1
    set e : Module.Basis (Fin 2) A ρ.V := Module.finBasisOfFinrankEq A ρ.V ρ.finrank_eq
      with hedef
    have hxLB : ψ x ∈ LB := (hmemN x).mp hx
    have hyLB : ψ y ∈ LB := (hmemN y).mp hy
    rw [hbB, Submodule.mem_span_singleton] at hxLB hyLB
    obtain ⟨cx, hcx⟩ := hxLB
    obtain ⟨cy, hcy⟩ := hyLB
    by_cases hc0 : cx = 0 ∧ cy = 0
    · have hx0 : ψ x = 0 := by rw [← hcx, hc0.1, zero_smul]
      have hxz : x = 0 := hψinj (by rw [hx0, ψ.map_zero])
      exact ⟨1, 0, by simp, by simp [hxz]⟩
    · have hBrel : cy • ψ x - cx • ψ y = 0 := by
        rw [← hcx, ← hcy, smul_smul, smul_smul, mul_comm cy cx, sub_self]
      have hexp : ∀ z : ρ.V, ψ z
          = algebraMap A B (e.repr z 0) • ((e.baseChange B) 0)
            + algebraMap A B (e.repr z 1) • ((e.baseChange B) 1) := by
        intro z
        have hz := e.sum_repr z
        rw [Fin.sum_univ_two] at hz
        have hEB : ∀ i : Fin 2, (e.baseChange B) i = ψ (e i) := by
          intro i
          rw [Module.Basis.baseChange_apply, hψ]
        rw [hEB, hEB, ← hψsmul, ← hψsmul, ← ψ.map_smul, ← ψ.map_smul, ← ψ.map_add, hz]
      have hBeq : cy • ψ x = cx • ψ y := sub_eq_zero.mp hBrel
      rw [hexp x, hexp y, smul_add, smul_add, smul_smul, smul_smul, smul_smul, smul_smul]
        at hBeq
      obtain ⟨e0, e1⟩ := OrdPtSat.coeff_eq_of_combo_eq e _ _ _ _ hBeq
      set dA : A := e.repr x 0 * e.repr y 1 - e.repr x 1 * e.repr y 0 with hdA
      have hφdc : algebraMap A B dA * cy = 0 := by
        have hexp2 : algebraMap A B dA * cy
            = algebraMap A B (e.repr y 1) * (cy * algebraMap A B (e.repr x 0))
              - algebraMap A B (e.repr y 0) * (cy * algebraMap A B (e.repr x 1)) := by
          rw [hdA, map_sub, map_mul, map_mul]; ring
        rw [hexp2, e0, e1]; ring
      have hφdd : algebraMap A B dA * cx = 0 := by
        have hexp2 : algebraMap A B dA * cx
            = algebraMap A B (e.repr x 0) * (cx * algebraMap A B (e.repr y 1))
              - algebraMap A B (e.repr x 1) * (cx * algebraMap A B (e.repr y 0)) := by
          rw [hdA, map_sub, map_mul, map_mul]; ring
        rw [hexp2, ← e0, ← e1]; ring
      have hdet0 : dA = 0 := by
        rcases not_and_or.mp hc0 with hcx0 | hcy0
        · rcases mul_eq_zero.mp hφdd with hd | hd
          · exact halginj (by rw [hd, map_zero])
          · exact absurd hd hcx0
        · rcases mul_eq_zero.mp hφdc with hd | hd
          · exact halginj (by rw [hd, map_zero])
          · exact absurd hd hcy0
      exact OrdPtSat.pair_dep_of_det_eq_zero e x y hdet0

  set L : Submodule A ρ.V := OrdPtSat.sat N with hLdef
  have hL0 : L ≠ ⊥ := OrdPtSat.sat_ne_bot hN0
  have hLdep := OrdPtSat.sat_pairDep hNdep
  have hLsat : ∀ (a : A) (v : ρ.V), a ≠ 0 → a • v ∈ L → v ∈ L := fun a v ha hav =>
    OrdPtSat.sat_saturated ha hav
  obtain ⟨b, hb⟩ :=
    OrdPtSat.exists_basis_span_of_saturated ρ.finrank_eq L hL0 hLdep hLsat
  refine ⟨L, ⟨b, hb⟩, ?_, ?_⟩
  · intro σ hσ v hv
    exact OrdPtSat.sat_stable (ρ.ρ σ) (fun u hu => hNstab σ hσ u hu) v hv
  · intro σ hσ v
    exact OrdPtSat.le_sat N (hgen σ hσ v)
