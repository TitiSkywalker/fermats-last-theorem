import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.ModCases
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_IgusaScheme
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
namespace P2MW.S_ModularCurve_IgusaScheme_forall_mem_asIdeal_iff_mem_nonunits_of_iotaFin_eq_of_iotaInf_eq

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry ModularCurve

theorem solution
    (M ℓ : ℕ) [NeZero M] [Fact ℓ.Prime]
    (𝔮 : PrimeSpectrum ↥(IgusaScheme.chartAlgFin M ℓ)) (𝔯 : PrimeSpectrum ↥(IgusaScheme.chartAlgInf M ℓ))
    (h : (IgusaScheme.ιFin M ℓ).base 𝔮 = (IgusaScheme.ιInf M ℓ).base 𝔯)
    (V : ValuationSubring ↥(modularFunctionFieldFull M))

    (hAV : ∀ b : ↥(IgusaScheme.chartAlgInf M ℓ), ((b : ↥(modularFunctionFieldFull M)) ∈ V))
    (hV : ∀ b : ↥(IgusaScheme.chartAlgInf M ℓ), b ∈ 𝔯.asIdeal ↔ ((b : ↥(modularFunctionFieldFull M)) ∈ V.nonunits)) :
    ∀ a : ↥(IgusaScheme.chartAlgFin M ℓ), a ∈ 𝔮.asIdeal ↔ ((a : ↥(modularFunctionFieldFull M)) ∈ V.nonunits) := by
  classical
  intro a

  have h' : (pushout.inl (IgusaScheme.fFin M ℓ) (IgusaScheme.fInf M ℓ)).base 𝔮 =
      (pushout.inr (IgusaScheme.fFin M ℓ) (IgusaScheme.fInf M ℓ)).base 𝔯 := h
  obtain ⟨k, fi, fj, 𝔭, h𝔮, h𝔯⟩ := (Scheme.IsLocallyDirected.ι_eq_ι_iff (F := span (IgusaScheme.fFin M ℓ) (IgusaScheme.fInf M ℓ))).mp h'
  obtain (_ | _ | _) := k
  rotate_left
  · rcases fj with ⟨⟩ | ⟨⟩
  · rcases fi with ⟨⟩ | ⟨⟩
  rcases fi with ⟨⟩ | ⟨_⟩
  rcases fj with ⟨⟩ | ⟨_⟩
  simp only [span_map_fst, span_map_snd] at h𝔮 h𝔯

  have h𝔮' : (IgusaScheme.fFin M ℓ).base 𝔭 = 𝔮 := h𝔮
  have h𝔯' : (IgusaScheme.fInf M ℓ).base 𝔭 = 𝔯 := h𝔯
  have hq : ∀ x : ↥(IgusaScheme.chartAlgFin M ℓ), x ∈ 𝔮.asIdeal ↔ IgusaScheme.inclFin M ℓ x ∈ 𝔭.asIdeal := fun x => by
    rw [← h𝔮', IgusaScheme.fFin, Spec.map_apply, PrimeSpectrum.comap_asIdeal, Ideal.mem_comap, CommRingCat.hom_ofHom]
    exact Iff.rfl
  have hr : ∀ x : ↥(IgusaScheme.chartAlgInf M ℓ), x ∈ 𝔯.asIdeal ↔ IgusaScheme.inclInf M ℓ x ∈ 𝔭.asIdeal := fun x => by
    rw [← h𝔯', IgusaScheme.fInf, Spec.map_apply, PrimeSpectrum.comap_asIdeal, Ideal.mem_comap, CommRingCat.hom_ofHom]
    exact Iff.rfl

  have haMid : (a : ↥(modularFunctionFieldFull M)) ∈ IgusaScheme.chartAlgMid M ℓ := by
    have hmem := (IgusaScheme.inclFin M ℓ a).2
    rwa [IgusaScheme.coe_chartIncl] at hmem
  obtain ⟨m, hm⟩ : ∃ m : ℕ, ((IgusaScheme.jFull M)⁻¹) ^ m * (a : ↥(modularFunctionFieldFull M)) ∈ IgusaScheme.chartAlgInf M ℓ := by
    have hz : (a : ↥(modularFunctionFieldFull M)) ∈ IgusaScheme.chartAlg M ℓ (insert (IgusaScheme.jFull M)⁻¹⁻¹ {(IgusaScheme.jFull M)⁻¹}) := by
      rw [inv_inv]; exact haMid
    exact IgusaScheme.exists_pow_mul_mem_chartAlg (Set.mem_singleton _) (inv_ne_zero (IgusaScheme.jFull_ne_zero M)) hz
  let b : ↥(IgusaScheme.chartAlgInf M ℓ) := ⟨((IgusaScheme.jFull M)⁻¹) ^ m * (a : ↥(modularFunctionFieldFull M)), hm⟩
  have hmid : IgusaScheme.inclInf M ℓ b = IgusaScheme.inclInf M ℓ (IgusaScheme.jInvChartInf M ℓ) ^ m * IgusaScheme.inclFin M ℓ a := by
    apply Subtype.ext
    rw [MulMemClass.coe_mul, SubmonoidClass.coe_pow, IgusaScheme.coe_chartIncl, IgusaScheme.coe_chartIncl,
      IgusaScheme.coe_chartIncl, IgusaScheme.coe_jInvChartInf]
  have hunit : IsUnit (IgusaScheme.inclInf M ℓ (IgusaScheme.jInvChartInf M ℓ) ^ m) := (IgusaScheme.isUnit_inclInf_jInvChartInf M ℓ).pow m
  have hjnot : IgusaScheme.inclInf M ℓ (IgusaScheme.jInvChartInf M ℓ) ∉ 𝔭.asIdeal := fun hs =>
    𝔭.2.ne_top (Ideal.eq_top_of_isUnit_mem _ hs (IgusaScheme.isUnit_inclInf_jInvChartInf M ℓ))
  have hsnot : IgusaScheme.inclInf M ℓ (IgusaScheme.jInvChartInf M ℓ) ^ m ∉ 𝔭.asIdeal := fun hs =>
    𝔭.2.ne_top (Ideal.eq_top_of_isUnit_mem _ hs hunit)

  have hab : a ∈ 𝔮.asIdeal ↔ b ∈ 𝔯.asIdeal := by
    rw [hq, hr, hmid]
    exact ⟨fun ha => 𝔭.asIdeal.mul_mem_left _ ha, fun hab => (𝔭.2.mem_or_mem hab).resolve_left hsnot⟩

  have hF : ((b : ↥(IgusaScheme.chartAlgInf M ℓ)) : ↥(modularFunctionFieldFull M)) =
      ((IgusaScheme.jFull M)⁻¹) ^ m * (a : ↥(modularFunctionFieldFull M)) := rfl
  have hjV : V.valuation ((IgusaScheme.jFull M)⁻¹ : ↥(modularFunctionFieldFull M)) = 1 := by
    have hle : V.valuation ((IgusaScheme.jFull M)⁻¹ : ↥(modularFunctionFieldFull M)) ≤ 1 :=
      (V.valuation_le_one_iff _).mpr (hAV (IgusaScheme.jInvChartInf M ℓ))
    have hnot : ¬ V.valuation ((IgusaScheme.jFull M)⁻¹ : ↥(modularFunctionFieldFull M)) < 1 := fun hlt =>
      hjnot ((hr _).mp ((hV (IgusaScheme.jInvChartInf M ℓ)).mpr ((ValuationSubring.mem_nonunits_iff V).mpr hlt)))
    exact le_antisymm hle (not_lt.mp hnot)
  rw [hab, hV b, ValuationSubring.mem_nonunits_iff, ValuationSubring.mem_nonunits_iff, hF, map_mul, map_pow, hjV, one_pow, one_mul]
