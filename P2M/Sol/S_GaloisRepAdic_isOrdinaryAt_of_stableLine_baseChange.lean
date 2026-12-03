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
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.HahnSeries.Multiplication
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
import Mathlib.Data.Finset.MulAntidiagonal
import Mathlib.Data.Finset.SMulAntidiagonal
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
import Mathlib.RingTheory.HahnSeries.Addition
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
namespace P2MW.S_GaloisRepAdic_isOrdinaryAt_of_stableLine_baseChange

open Polynomial TensorProduct

set_option autoImplicit false
set_option maxHeartbeats 4000000

namespace OrdPtSat

section Sat

variable {A : Type} [CommRing A] [IsDomain A]
variable {V : Type} [AddCommGroup V] [Module A V]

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

end Coords

end OrdPtSat

theorem solution
    {A : Type} [CommRing A] [IsDomain A] [IsDiscreteValuationRing A]
    (K : Type) [Field K] [Algebra A K] [IsFractionRing A K]
    (ρ : GaloisRepAdic A) (p : ℕ)
    (h : ∀ P : ValuationSubring (AlgebraicClosure ℚ), P.LiesOverPrime p →
      ∃ L : Submodule K (K ⊗[A] ρ.V),
        Module.finrank K L = 1 ∧
        (∀ σ ∈ P.decompositionSubgroup ℚ, ∀ w ∈ L, (ρ.ρ σ).baseChange K w ∈ L) ∧
        (∀ σ ∈ P.inertiaSubgroupIn ℚ, ∀ w : K ⊗[A] ρ.V, (ρ.ρ σ).baseChange K w - w ∈ L)) :
    ρ.IsOrdinaryAt p := by
  classical
  intro P hP
  obtain ⟨LK, hLK1, hLKD, hLKI⟩ := h P hP
  set ψ : ρ.V →ₗ[A] K ⊗[A] ρ.V := (TensorProduct.mk A K ρ.V) 1 with hψdef
  have hψ : ∀ v : ρ.V, ψ v = (1 : K) ⊗ₜ[A] v := fun v => rfl
  have hψinj : Function.Injective ψ := by
    have h1 := OrdPtSat.one_tmul_injective (A := A) (B := K)
      (IsFractionRing.injective A K) (V := ρ.V)
    intro u v huv
    exact h1 (by simpa [hψ] using huv)
  have hψsmul : ∀ (a : A) (z : K ⊗[A] ρ.V), a • z = algebraMap A K a • z := fun a z =>
    (algebraMap_smul K a z).symm
  have hamne : ∀ {a : A}, a ≠ 0 → algebraMap A K a ≠ 0 := by
    intro a ha
    exact (map_ne_zero_iff _ (IsFractionRing.injective A K)).mpr ha
  set N : Submodule A ρ.V := (LK.restrictScalars A).comap ψ with hNdef
  have hmemN : ∀ v : ρ.V, v ∈ N ↔ ψ v ∈ LK := fun v => Iff.rfl

  have hLKne : LK ≠ ⊥ := by
    intro h0
    rw [h0, finrank_bot] at hLK1
    norm_num at hLK1
  obtain ⟨w, hwLK, hw0⟩ := (Submodule.ne_bot_iff LK).mp hLKne
  have hclear : ∀ z : K ⊗[A] ρ.V, ∃ a : A, a ≠ 0 ∧ ∃ v : ρ.V, ψ v = a • z := by
    intro z
    induction z using TensorProduct.induction_on with
    | zero => exact ⟨1, one_ne_zero, 0, by simp⟩
    | tmul k v =>
      obtain ⟨⟨x, s⟩, hxs⟩ := IsLocalization.surj (nonZeroDivisors A) k
      refine ⟨(s : A), nonZeroDivisors.coe_ne_zero s, x • v, ?_⟩
      have h1 : ψ (x • v) = algebraMap A K x • ((1 : K) ⊗ₜ[A] v) := by
        rw [hψ, TensorProduct.tmul_smul, hψsmul]
      have h2 : (s : A) • (k ⊗ₜ[A] v) = (algebraMap A K (s : A) * k) • ((1 : K) ⊗ₜ[A] v) := by
        rw [hψsmul, ← smul_smul]
        congr 1
        rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one]
      rw [h1, h2, ← hxs, mul_comm]
    | add z₁ z₂ ih₁ ih₂ =>
      obtain ⟨a₁, ha₁, v₁, hv₁⟩ := ih₁
      obtain ⟨a₂, ha₂, v₂, hv₂⟩ := ih₂
      refine ⟨a₁ * a₂, mul_ne_zero ha₁ ha₂, a₂ • v₁ + a₁ • v₂, ?_⟩
      rw [map_add, map_smul, map_smul, hv₁, hv₂, smul_add, smul_smul, smul_smul,
        mul_comm a₂ a₁]
  have hN0 : N ≠ ⊥ := by
    obtain ⟨a, ha, v, hv⟩ := hclear w
    rw [Submodule.ne_bot_iff]
    refine ⟨v, ?_, ?_⟩
    · rw [hmemN, hv, hψsmul]
      exact LK.smul_mem _ hwLK
    · intro h0
      rw [h0, map_zero] at hv
      have hz : algebraMap A K a • w = 0 := by rw [← hψsmul, ← hv]
      rcases smul_eq_zero.mp hz with h | h
      · exact hamne ha h
      · exact hw0 h

  have hNsat : ∀ (a : A) (v : ρ.V), a ≠ 0 → a • v ∈ N → v ∈ N := by
    intro a v ha hav
    rw [hmemN] at hav ⊢
    rw [map_smul, hψsmul] at hav
    have h2 := LK.smul_mem (algebraMap A K a)⁻¹ hav
    rwa [smul_smul, inv_mul_cancel₀ (hamne ha), one_smul] at h2

  have hNdep : ∀ x ∈ N, ∀ y ∈ N,
      ∃ c d : A, ¬(c = 0 ∧ d = 0) ∧ c • x + d • y = 0 := by
    intro x hx y hy
    rw [hmemN] at hx hy
    haveI : Module.Free K ↥LK := Module.Free.of_divisionRing K ↥LK
    obtain ⟨g, hg0, hgen⟩ := (finrank_eq_one_iff' (K := K) (V := ↥LK)).mp hLK1
    obtain ⟨cx, hcx⟩ := hgen ⟨ψ x, hx⟩
    obtain ⟨cy, hcy⟩ := hgen ⟨ψ y, hy⟩
    by_cases hc0 : cx = 0 ∧ cy = 0
    · have hx0 : (⟨ψ x, hx⟩ : ↥LK) = 0 := by rw [← hcx, hc0.1, zero_smul]
      have hxz : x = 0 := by
        apply hψinj
        have := congrArg Subtype.val hx0
        simpa using this
      exact ⟨1, 0, by simp, by simp [hxz]⟩
    · have hKrel : cy • ψ x - cx • ψ y = 0 := by
        have h1 : cy • (⟨ψ x, hx⟩ : ↥LK) - cx • ⟨ψ y, hy⟩ = 0 := by
          rw [← hcx, ← hcy, smul_smul, smul_smul, mul_comm cy cx]
          exact sub_self ((cx * cy) • g)
        have := congrArg Subtype.val h1
        simpa using this
      obtain ⟨⟨nx, sx⟩, hnx⟩ := IsLocalization.surj (nonZeroDivisors A) cy
      obtain ⟨⟨ny, sy⟩, hny⟩ := IsLocalization.surj (nonZeroDivisors A) cx

      refine ⟨(sy : A) * nx, -((sx : A) * ny), ?_, ?_⟩
      · rintro ⟨h1, h2⟩
        rw [neg_eq_zero] at h2
        rcases not_and_or.mp hc0 with hcx0 | hcy0
        ·
          have hny0 : ny ≠ 0 := by
            intro hz
            rw [hz, map_zero] at hny
            rcases mul_eq_zero.mp hny with h | h
            · exact hcx0 h
            · exact hamne (nonZeroDivisors.coe_ne_zero sy) h
          exact mul_ne_zero (nonZeroDivisors.coe_ne_zero sx) hny0 h2
        · have hnx0 : nx ≠ 0 := by
            intro hz
            rw [hz, map_zero] at hnx
            rcases mul_eq_zero.mp hnx with h | h
            · exact hcy0 h
            · exact hamne (nonZeroDivisors.coe_ne_zero sx) h
          exact mul_ne_zero (nonZeroDivisors.coe_ne_zero sy) hnx0 h1
      · apply hψinj
        rw [map_zero, map_add, map_smul, map_smul, hψsmul, hψsmul]
        have e1 : algebraMap A K ((sy : A) * nx) • ψ x
            = algebraMap A K ((sx : A) * (sy : A)) • (cy • ψ x) := by
          rw [smul_smul, map_mul, map_mul]
          congr 1
          rw [← hnx]; ring
        have e2 : algebraMap A K (-((sx : A) * ny)) • ψ y
            = algebraMap A K ((sx : A) * (sy : A)) • (-(cx • ψ y)) := by
          rw [smul_neg, smul_smul, map_neg,
            show -(algebraMap A K) (↑sx * ny) • ψ y = -((algebraMap A K) (↑sx * ny) • ψ y) from
              neg_smul (R := K) (M := K ⊗[A] ρ.V) _ _,
            map_mul, map_mul]
          congr 2
          rw [← hny]; ring
        rw [e1, e2, ← smul_add, ← sub_eq_add_neg, hKrel, smul_zero]
  obtain ⟨b, hb⟩ :=
    OrdPtSat.exists_basis_span_of_saturated ρ.finrank_eq N hN0 hNdep hNsat
  refine ⟨N, ⟨b, hb⟩, ?_, ?_⟩
  · intro σ hσ v hv
    rw [hmemN] at hv ⊢
    have hbc : ψ (ρ.ρ σ v) = (ρ.ρ σ).baseChange K (ψ v) := by
      rw [hψ, hψ, LinearMap.baseChange_tmul]
    rw [hbc]
    exact hLKD σ hσ _ hv
  · intro σ hσ v
    rw [hmemN]
    have hbc : ψ (ρ.ρ σ v - v) = (ρ.ρ σ).baseChange K (ψ v) - ψ v := by
      rw [map_sub]
      congr 1
    rw [hbc]
    exact hLKI σ hσ (ψ v)
