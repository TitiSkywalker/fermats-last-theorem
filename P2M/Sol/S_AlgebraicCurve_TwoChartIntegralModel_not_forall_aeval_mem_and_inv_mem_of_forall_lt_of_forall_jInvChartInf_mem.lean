import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.LocalSubring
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
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalRing.LocalSubring
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Integral
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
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
namespace P2MW.S_AlgebraicCurve_TwoChartIntegralModel_not_forall_aeval_mem_and_inv_mem_of_forall_lt_of_forall_jInvChartInf_mem

set_option autoImplicit false
set_option maxHeartbeats 3200000
set_option synthInstance.maxHeartbeats 800000

universe u

open IsLocalRing AlgebraicCurve AlgebraicCurve.TwoChartIntegralModel

namespace CSL6

section Composite

variable {F : Type u} [Field F] (O : ValuationSubring F) (W : ValuationSubring (ResidueField ↥O))

theorem isUnit_iff_inv_mem (x : F) (hx : x ∈ O) : IsUnit (⟨x, hx⟩ : ↥O) ↔ x ≠ 0 ∧ x⁻¹ ∈ O := by
  constructor
  · intro hu
    obtain ⟨u, hu⟩ := hu
    have hprod : x * (((u⁻¹ : (↥O)ˣ) : ↥O) : F) = 1 := by
      have := congrArg (fun z : ↥O => (z : F)) u.mul_inv
      simpa [hu] using this
    have hx0 : x ≠ 0 := fun h => by simp [h] at hprod
    refine ⟨hx0, ?_⟩
    rw [inv_eq_of_mul_eq_one_right hprod]
    exact ((u⁻¹ : (↥O)ˣ) : ↥O).2
  · rintro ⟨hx0, hinv⟩
    exact isUnit_iff_exists_inv.mpr ⟨⟨x⁻¹, hinv⟩, Subtype.ext (by simp [hx0])⟩

def composite : ValuationSubring F where
  carrier := {x | ∃ hx : x ∈ O, residue ↥O ⟨x, hx⟩ ∈ W}
  mul_mem' := by
    rintro a b ⟨ha, ha'⟩ ⟨hb, hb'⟩
    refine ⟨O.mul_mem _ _ ha hb, ?_⟩
    have : (⟨a * b, O.mul_mem _ _ ha hb⟩ : ↥O) = ⟨a, ha⟩ * ⟨b, hb⟩ := rfl
    rw [this, map_mul]; exact W.mul_mem _ _ ha' hb'
  one_mem' := ⟨O.one_mem, by
    have : (⟨1, O.one_mem⟩ : ↥O) = 1 := rfl
    rw [this, map_one]; exact W.one_mem⟩
  add_mem' := by
    rintro a b ⟨ha, ha'⟩ ⟨hb, hb'⟩
    refine ⟨O.add_mem _ _ ha hb, ?_⟩
    have : (⟨a + b, O.add_mem _ _ ha hb⟩ : ↥O) = ⟨a, ha⟩ + ⟨b, hb⟩ := rfl
    rw [this, map_add]; exact W.add_mem _ _ ha' hb'
  zero_mem' := ⟨O.zero_mem, by
    have : (⟨0, O.zero_mem⟩ : ↥O) = 0 := rfl
    rw [this, map_zero]; exact W.zero_mem⟩
  neg_mem' := by
    rintro a ⟨ha, ha'⟩
    refine ⟨O.neg_mem _ ha, ?_⟩
    have : (⟨-a, O.neg_mem _ ha⟩ : ↥O) = -⟨a, ha⟩ := rfl
    rw [this, map_neg]; exact W.neg_mem _ ha'
  mem_or_inv_mem' := by
    intro x
    by_cases hxO : x ∈ O
    · by_cases hu : IsUnit (⟨x, hxO⟩ : ↥O)
      · obtain ⟨hx0, hinv⟩ := (isUnit_iff_inv_mem O x hxO).mp hu
        have hprod : (⟨x, hxO⟩ : ↥O) * ⟨x⁻¹, hinv⟩ = 1 := Subtype.ext (by simp [hx0])
        rcases W.mem_or_inv_mem (residue ↥O ⟨x, hxO⟩) with h | h
        · exact Or.inl ⟨hxO, h⟩
        · refine Or.inr ⟨hinv, ?_⟩
          have hres : residue ↥O ⟨x⁻¹, hinv⟩ = (residue ↥O ⟨x, hxO⟩)⁻¹ :=
            (inv_eq_of_mul_eq_one_right (by rw [← map_mul, hprod, map_one])).symm
          rw [hres]; exact h
      · left
        refine ⟨hxO, ?_⟩
        rw [(residue_eq_zero_iff _).mpr ((mem_maximalIdeal _).mpr hu)]
        exact W.zero_mem
    · right
      have hinv : x⁻¹ ∈ O := (O.mem_or_inv_mem x).resolve_left hxO
      refine ⟨hinv, ?_⟩
      have hnu : ¬ IsUnit (⟨x⁻¹, hinv⟩ : ↥O) := fun hu => by
        obtain ⟨-, h⟩ := (isUnit_iff_inv_mem O x⁻¹ hinv).mp hu
        rw [inv_inv] at h; exact hxO h
      rw [(residue_eq_zero_iff _).mpr ((mem_maximalIdeal _).mpr hnu)]
      exact W.zero_mem

theorem mem_of_mem_composite {x : F} (h : x ∈ composite O W) : x ∈ O := h.1

theorem mem_nonunits_composite {x : F} (hx : x ∈ O.nonunits) : x ∈ (composite O W).nonunits := by
  rw [ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal] at hx ⊢
  obtain ⟨hxO, hxm⟩ := hx
  have hxc : x ∈ composite O W := ⟨hxO, by
    rw [(residue_eq_zero_iff _).mpr hxm]; exact W.zero_mem⟩
  refine ⟨hxc, (mem_maximalIdeal _).mpr fun hu => ?_⟩
  obtain ⟨hx0, hinv⟩ := (isUnit_iff_inv_mem (composite O W) x hxc).mp hu
  exact ((mem_maximalIdeal _).mp hxm) ((isUnit_iff_inv_mem O x hxO).mpr ⟨hx0, (mem_of_mem_composite O W hinv)⟩)

end Composite

section Chart

variable (R : Type u) [CommRing R] (F : Type u) [Field F] [Algebra R F]

theorem chartAlg_le (s : F) (V : ValuationSubring F) (hR : ∀ r : R, algebraMap R F r ∈ V) (hs : s ∈ V) :
    ∀ x : F, x ∈ chartAlg R F {s} → x ∈ V := by
  intro x hx
  rw [mem_chartAlg_iff] at hx
  have hle : ∀ y : F, y ∈ Algebra.adjoin R ({s} : Set F) → y ∈ V := by
    intro y hy
    refine Algebra.adjoin_induction (fun z hz => ?_) (fun r => hR r) (fun _ _ _ _ ha hb => V.add_mem _ _ ha hb)
      (fun _ _ _ _ ha hb => V.mul_mem _ _ ha hb) hy
    rw [Set.mem_singleton_iff.mp hz]; exact hs
  let incl : ↥(Algebra.adjoin R ({s} : Set F)) →+* ↥V :=
    { toFun := fun y => ⟨(y : F), hle y y.2⟩
      map_one' := Subtype.ext (by simp)
      map_mul' := fun a b => Subtype.ext (by simp)
      map_zero' := Subtype.ext (by simp)
      map_add' := fun a b => Subtype.ext (by simp) }
  obtain ⟨p, hpm, hp0⟩ := hx
  have hint : IsIntegral ↥V x := by
    refine ⟨p.map incl, hpm.map _, ?_⟩
    rw [Polynomial.eval₂_map]
    exact hp0
  obtain ⟨y, hy⟩ := (IsIntegrallyClosed.isIntegral_iff (R := ↥V) (K := F)).mp hint
  rw [← hy]; exact y.2

end Chart

end CSL6

open CSL6 in
theorem solution
    (R : Type u) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    (ϖ : R) (hϖ : maximalIdeal R = Ideal.span {ϖ})
    (K₀ : Type u) [Field K₀] [Algebra R K₀] [IsFractionRing R K₀]
    (F : Type u) [Field F] [Algebra R F] [Algebra K₀ F] [IsScalarTower R K₀ F]
    (f : F) [Fact (f ≠ 0)]
    (𝔮 : Ideal ↥(chartAlgFin R F f)) [𝔮.IsPrime] (hϖ𝔮 : algebraMap R ↥(chartAlgFin R F f) ϖ ∈ 𝔮)
    (g : F)
    (hfin : ∀ 𝔭 : Ideal ↥(chartAlgFin R F f), 𝔭.IsPrime → 𝔮 < 𝔭 →
      ∃ b c : ↥(chartAlgFin R F f), c ∉ 𝔭 ∧ g * (c : F) = (b : F))
    (hinf : ∀ 𝔭' : Ideal ↥(chartAlgInf R F f), 𝔭'.IsPrime → jInvChartInf R F f ∈ 𝔭' →
      ∃ b c : ↥(chartAlgInf R F f), c ∉ 𝔭' ∧ g * (c : F) = (b : F))
    (O : ValuationSubring F)
    (hO : ∀ y : F, y ∈ O ↔ ∃ b c : ↥(chartAlgFin R F f), c ∉ 𝔮 ∧ y * (c : F) = (b : F)) :
    ¬ ∀ P : Polynomial R, ¬ (Polynomial.C ϖ ∣ P) → Polynomial.aeval g P ∈ O ∧ (Polynomial.aeval g P)⁻¹ ∈ O := by
  classical
  intro hgauss

  have hRF : Function.Injective (algebraMap R F) := by
    rw [IsScalarTower.algebraMap_eq R K₀ F]
    exact (algebraMap K₀ F).injective.comp (IsFractionRing.injective R K₀)
  have hϖm : ϖ ∈ maximalIdeal R := by rw [hϖ]; exact Ideal.subset_span rfl
  have hϖnu : ¬ IsUnit ϖ := (mem_maximalIdeal _).mp hϖm
  have hϖ0 : ϖ ≠ 0 := by
    rintro rfl
    apply IsDiscreteValuationRing.not_a_field R
    rw [hϖ]; exact Ideal.span_singleton_eq_bot.mpr rfl
  have hndvd : ∀ P : Polynomial R, (∃ i, P.coeff i = 1) → ¬ Polynomial.C ϖ ∣ P := by
    rintro P ⟨i, hi⟩ h
    rw [Polynomial.C_dvd_iff_dvd_coeff] at h
    have := h i
    rw [hi] at this
    exact hϖnu (isUnit_of_dvd_one this)

  have hnu_iff : ∀ (V : ValuationSubring F) (x : F), x ∈ V.nonunits ↔ x ∈ V ∧ ¬ (x ≠ 0 ∧ x⁻¹ ∈ V) := by
    intro V x
    rw [ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal]
    constructor
    · rintro ⟨hx, hm⟩
      exact ⟨hx, fun h => ((mem_maximalIdeal _).mp hm) ((isUnit_iff_inv_mem V x hx).mpr h)⟩
    · rintro ⟨hx, h⟩
      exact ⟨hx, (mem_maximalIdeal _).mpr fun hu => h ((isUnit_iff_inv_mem V x hx).mp hu)⟩

  have hmem_of_mul : ∀ (V : ValuationSubring F) (y b c : F), b ∈ V → c ∈ V → c ∉ V.nonunits → y * c = b → y ∈ V := by
    intro V y b c hb hc hcu hyc
    rw [hnu_iff] at hcu
    push_neg at hcu
    obtain ⟨hc0, hcinv⟩ := hcu hc
    have : y = b * c⁻¹ := by rw [← hyc, mul_assoc, mul_inv_cancel₀ hc0, mul_one]
    rw [this]; exact V.mul_mem _ _ hb hcinv

  have h1𝔮 : (1 : ↥(chartAlgFin R F f)) ∉ 𝔮 := fun h => Ideal.IsPrime.ne_top ‹_› ((Ideal.eq_top_iff_one _).mpr h)
  have hAO : ∀ a : ↥(chartAlgFin R F f), (a : F) ∈ O := fun a => (hO a).mpr ⟨a, 1, h1𝔮, by simp⟩
  have hRO : ∀ r : R, algebraMap R F r ∈ O := fun r => by
    have : algebraMap R F r = ((algebraMap R ↥(chartAlgFin R F f) r : ↥(chartAlgFin R F f)) : F) := rfl
    rw [this]; exact hAO _
  have h𝔮nu : ∀ a : ↥(chartAlgFin R F f), a ∈ 𝔮 → (a : F) ∈ O.nonunits := by
    intro a ha
    rw [hnu_iff]
    refine ⟨hAO a, fun ⟨ha0, hinv⟩ => ?_⟩
    obtain ⟨b, c, hc, hbc⟩ := (hO _).mp hinv
    apply hc
    have : c = a * b := by
      apply Subtype.ext
      show (c : F) = (a : F) * (b : F)
      rw [← hbc, ← mul_assoc, mul_inv_cancel₀ ha0, one_mul]
    rw [this]; exact 𝔮.mul_mem_right _ ha
  have hϖO : algebraMap R F ϖ ∈ O.nonunits := h𝔮nu _ hϖ𝔮
  have hϖF0 : algebraMap R F ϖ ≠ 0 := fun h => hϖ0 (hRF (by rw [h, map_zero]))

  have hGP : ∀ P : Polynomial R, ¬ Polynomial.C ϖ ∣ P → Polynomial.aeval g P ∉ O.nonunits := by
    intro P hP hnu
    by_cases h0 : Polynomial.aeval g P = 0
    · have hP' : ¬ Polynomial.C ϖ ∣ (P + Polynomial.C ϖ) := fun h => hP (by simpa using dvd_sub h (dvd_refl _))
      obtain ⟨-, hinv⟩ := hgauss _ hP'
      rw [map_add, h0, zero_add, Polynomial.aeval_C] at hinv
      exact ((hnu_iff O _).mp hϖO).2 ⟨hϖF0, hinv⟩
    · exact ((hnu_iff O _).mp hnu).2 ⟨h0, (hgauss P hP).2⟩
  have hX : ¬ Polynomial.C ϖ ∣ (Polynomial.X : Polynomial R) := hndvd _ ⟨1, Polynomial.coeff_X_one⟩
  have hgO : g ∈ O := by simpa using (hgauss Polynomial.X hX).1
  have hgnu : g ∉ O.nonunits := by simpa using hGP Polynomial.X hX
  have hg0inv : g ≠ 0 ∧ g⁻¹ ∈ O := by
    have := (hnu_iff O g).not.mp hgnu
    push_neg at this
    exact this hgO

  let ρO : R →+* ↥O := (algebraMap R F).codRestrict O hRO
  let gO : ↥O := ⟨g, hgO⟩
  have hgunit : IsUnit gO := (isUnit_iff_inv_mem O g hgO).mpr hg0inv
  let ρ : R →+* ResidueField ↥O := (residue ↥O).comp ρO
  letI algκ : Algebra R (ResidueField ↥O) := ρ.toAlgebra
  let gb : ResidueField ↥O := residue ↥O gO
  have hgb0 : gb ≠ 0 := (residue_ne_zero_iff_isUnit _).mpr hgunit

  have heval : ∀ P : Polynomial R, ∃ h : Polynomial.aeval g P ∈ O,
      residue ↥O ⟨Polynomial.aeval g P, h⟩ = Polynomial.aeval gb P := by
    intro P
    have h1 : ((Polynomial.eval₂ ρO gO P : ↥O) : F) = Polynomial.aeval g P := by
      show O.subtype (Polynomial.eval₂ ρO gO P) = _
      rw [Polynomial.hom_eval₂, Polynomial.aeval_def]
      rfl
    refine ⟨h1 ▸ (Polynomial.eval₂ ρO gO P).2, ?_⟩
    have : (⟨Polynomial.aeval g P, h1 ▸ (Polynomial.eval₂ ρO gO P).2⟩ : ↥O) = Polynomial.eval₂ ρO gO P :=
      Subtype.ext h1.symm
    rw [this, Polynomial.hom_eval₂, Polynomial.aeval_def]
    rfl
  have hGP' : ∀ P : Polynomial R, ¬ Polynomial.C ϖ ∣ P → Polynomial.aeval gb P ≠ 0 := by
    intro P hP h0
    obtain ⟨hmem, hres⟩ := heval P
    rw [← hres, residue_eq_zero_iff] at h0
    exact hGP P hP ((ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal).mpr ⟨hmem, h0⟩)

  let s : ResidueField ↥O := gb⁻¹
  have hsg : s * gb = 1 := inv_mul_cancel₀ hgb0
  let S₀ : Subring (ResidueField ↥O) := (Algebra.adjoin R ({s} : Set (ResidueField ↥O))).toSubring
  have hsS : s ∈ S₀ := Algebra.subset_adjoin (Set.mem_singleton s)
  have hsnu : ¬ IsUnit (⟨s, hsS⟩ : ↥S₀) := by
    intro hu
    obtain ⟨⟨q, hq⟩, hsq⟩ := isUnit_iff_exists_inv.mp hu
    have hsq' : s * q = 1 := by
      have := congrArg (fun z : ↥S₀ => (z : ResidueField ↥O)) hsq
      simpa using this
    have hq' : q ∈ Algebra.adjoin R ({s} : Set (ResidueField ↥O)) := hq
    rw [Algebra.adjoin_singleton_eq_range_aeval] at hq'
    obtain ⟨Q, rfl⟩ := hq'

    haveI : Invertible s := invertibleOfNonzero (inv_ne_zero hgb0)
    have hinvs : (⅟ s : ResidueField ↥O) = gb := by
      rw [invOf_eq_inv]; exact inv_inv gb
    set N := Q.natDegree with hN
    have hrefl := Polynomial.eval₂_reflect_mul_pow ρ s N Q le_rfl
    rw [hinvs] at hrefl

    have hkill : Polynomial.aeval gb (Polynomial.X ^ (N + 1) - Polynomial.reflect N Q) = 0 := by
      rw [map_sub, map_pow, Polynomial.aeval_X, Polynomial.aeval_def, sub_eq_zero]

      have h2 : Polynomial.eval₂ ρ gb (Polynomial.reflect N Q) * s ^ (N + 1) = 1 := by
        rw [pow_succ, ← mul_assoc, hrefl, mul_comm]
        exact hsq'
      have h3 : s ^ (N + 1) * gb ^ (N + 1) = 1 := by rw [← mul_pow, hsg, one_pow]
      calc gb ^ (N + 1) = (Polynomial.eval₂ ρ gb (Polynomial.reflect N Q) * s ^ (N + 1)) * gb ^ (N + 1) := by
            rw [h2, one_mul]
        _ = Polynomial.eval₂ ρ gb (Polynomial.reflect N Q) := by rw [mul_assoc, h3, mul_one]
    refine hGP' _ (hndvd _ ⟨N + 1, ?_⟩) hkill
    rw [Polynomial.coeff_sub, Polynomial.coeff_X_pow, if_pos rfl, Polynomial.coeff_reflect]
    have : Q.coeff (Polynomial.revAt N (N + 1)) = 0 := by
      rw [Polynomial.revAt_eq_self_of_lt (Nat.lt_succ_self N)]
      exact Polynomial.coeff_eq_zero_of_natDegree_lt (by rw [← hN]; exact Nat.lt_succ_self N)
    rw [this, sub_zero]

  have hItop : Ideal.span ({⟨s, hsS⟩} : Set ↥S₀) ≠ ⊤ := fun h => hsnu (Ideal.span_singleton_eq_top.mp h)
  obtain ⟨W, hSW, hIW⟩ := Ideal.image_subset_nonunits_valuationSubring (Ideal.span ({⟨s, hsS⟩} : Set ↥S₀)) hItop
  have hsW : s ∈ W.nonunits := hIW ⟨⟨s, hsS⟩, Ideal.subset_span rfl, rfl⟩
  have hgbW : gb ∉ W := by
    intro hgbW
    obtain ⟨hsW', hsm⟩ := (ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal).mp hsW
    apply (mem_maximalIdeal _).mp hsm
    exact isUnit_iff_exists_inv.mpr ⟨⟨gb, hgbW⟩, Subtype.ext (by simpa using hsg)⟩
  have hρW : ∀ r : R, ρ r ∈ W := fun r => hSW (by
    show algebraMap R (ResidueField ↥O) r ∈ Algebra.adjoin R ({s} : Set (ResidueField ↥O))
    exact Subalgebra.algebraMap_mem _ r)

  let O' : ValuationSubring F := composite O W
  have hRO' : ∀ r : R, algebraMap R F r ∈ O' := fun r => ⟨hRO r, hρW r⟩
  have hgO' : g ∉ O' := fun h => hgbW h.2
  have hnuO' : ∀ x : F, x ∈ O.nonunits → x ∈ O'.nonunits := fun x hx => mem_nonunits_composite O W hx
  have hO'O : ∀ x : F, x ∈ O' → x ∈ O := fun x hx => mem_of_mem_composite O W hx

  have hcentre : ∀ (B : Subalgebra R F) (hB : ∀ b : ↥B, (b : F) ∈ O'),
      ∃ 𝔭 : Ideal ↥B, 𝔭.IsPrime ∧ ∀ b : ↥B, b ∈ 𝔭 ↔ (b : F) ∈ O'.nonunits := by
    intro B hB
    let incl : ↥B →+* ↥O' :=
      { toFun := fun b => ⟨(b : F), hB b⟩
        map_one' := Subtype.ext (by simp)
        map_mul' := fun a b => Subtype.ext (by simp)
        map_zero' := Subtype.ext (by simp)
        map_add' := fun a b => Subtype.ext (by simp) }
    refine ⟨(maximalIdeal ↥O').comap incl, Ideal.comap_isPrime incl _, fun b => ?_⟩
    rw [Ideal.mem_comap, ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal]
    exact ⟨fun h => ⟨hB b, h⟩, fun ⟨_, h⟩ => h⟩

  by_cases hfO' : f ∈ O'
  ·
    have hAO' : ∀ a : ↥(chartAlgFin R F f), (a : F) ∈ O' := fun a => chartAlg_le R F f O' hRO' hfO' a a.2
    obtain ⟨𝔭', h𝔭'p, h𝔭'⟩ := hcentre (chartAlgFin R F f) hAO'
    haveI := h𝔭'p
    have hle : 𝔮 ≤ 𝔭' := fun a ha => (h𝔭' a).mpr (hnuO' _ (h𝔮nu a ha))
    have hne : 𝔮 ≠ 𝔭' := by
      intro heq
      obtain ⟨b, c, hc, hgc⟩ := (hO g).mp hgO
      exact hgO' (hmem_of_mul O' g b c (hAO' b) (hAO' c) (fun h => hc (heq ▸ (h𝔭' c).mpr h)) hgc)
    obtain ⟨b, c, hc, hgc⟩ := hfin 𝔭' h𝔭'p (lt_of_le_of_ne hle hne)
    exact hgO' (hmem_of_mul O' g b c (hAO' b) (hAO' c) (fun h => hc ((h𝔭' c).mpr h)) hgc)
  ·
    have hfinv : f⁻¹ ∈ O' := (O'.mem_or_inv_mem f).resolve_left hfO'
    have hfinv_nu : f⁻¹ ∈ O'.nonunits := by
      rw [hnu_iff]
      exact ⟨hfinv, fun ⟨_, h⟩ => hfO' (by rwa [inv_inv] at h)⟩
    have hAO' : ∀ a : ↥(chartAlgInf R F f), (a : F) ∈ O' := fun a => chartAlg_le R F f⁻¹ O' hRO' hfinv a a.2
    obtain ⟨𝔭', h𝔭'p, h𝔭'⟩ := hcentre (chartAlgInf R F f) hAO'
    have hj : jInvChartInf R F f ∈ 𝔭' := (h𝔭' _).mpr (by rw [coe_jInvChartInf]; exact hfinv_nu)
    obtain ⟨b, c, hc, hgc⟩ := hinf 𝔭' h𝔭'p hj
    exact hgO' (hmem_of_mul O' g b c (hAO' b) (hAO' c) (fun h => hc ((h𝔭' c).mpr h)) hgc)
