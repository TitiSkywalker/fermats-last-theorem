module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Field.Shrink
import Mathlib.Algebra.Field.ULift
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Real.Hyperreal
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.WithTerminal.FinCategory
import Mathlib.Combinatorics.Additive.VerySmallDoubling
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Derangements.Finite
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Encoding
import Mathlib.Computability.Language
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.Fin.Fin2
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Fintype.Shrink
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.Set.PowersetCard
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.CompletePartialOrder
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.WittVector.Truncated
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.WithTopology
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Mathlib
public import Definitions.Def_AlgebraicCurve_RegularProlongation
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
namespace P2MW.S_AlgebraicCurve_RegularProlongation_coeff_mem_of_sum_aeval_mul_mem_of_unique_pi_residue_repr

set_option autoImplicit false
set_option maxHeartbeats 12800000

open AlgebraicCurve IsLocalRing Polynomial

theorem solution
    {L : Type*} [Field L] (A : ValuationSubring L)
    {F : Type*} [Field F] [Algebra L F]
    {ι : Type*} [Fintype ι] [Nonempty ι] (Fb : ι → Type*) [∀ i, Field (Fb i)]
    [∀ i, Algebra (IsLocalRing.ResidueField A) (Fb i)]
    (R : ∀ i, RegularProlongation A F (Fb i))
    (f : F) (hf : ∀ i, f ∈ (R i).integers)
    (d : ℕ) (z : Fin d → F) (hzO : ∀ τ i, z τ ∈ (R i).integers)
    (huniqres : ∀ q q' : Fin d → Polynomial (IsLocalRing.ResidueField A),
      (∀ i, ∑ τ, Polynomial.aeval ((R i).residue ⟨f, hf i⟩) (q τ)
          * (R i).residue ⟨z τ, hzO τ i⟩
        = ∑ τ, Polynomial.aeval ((R i).residue ⟨f, hf i⟩) (q' τ)
          * (R i).residue ⟨z τ, hzO τ i⟩) →
      q = q')
    (r : Fin d → Polynomial L)
    (hsum : ∀ i, ∑ τ, Polynomial.aeval f (r τ) * z τ ∈ (R i).integers) :
    ∀ τ j, (r τ).coeff j ∈ A := by
  classical
  by_contra hcon
  push_neg at hcon
  obtain ⟨τ₁, j₁, hτj₁⟩ := hcon

  set S : Finset (Σ _ : Fin d, ℕ) := Finset.univ.sigma fun τ => (r τ).support with hSdef
  have hS_mem : ∀ τ j, (⟨τ, j⟩ : Σ _ : Fin d, ℕ) ∈ S ↔ (r τ).coeff j ≠ 0 := fun τ j => by
    simp only [hSdef, Finset.mem_sigma, Finset.mem_univ, true_and, mem_support_iff]
  have hτj₁ne : (r τ₁).coeff j₁ ≠ 0 := fun h => hτj₁ (h ▸ A.zero_mem)
  have hSne : S.Nonempty := ⟨⟨τ₁, j₁⟩, (hS_mem τ₁ j₁).mpr hτj₁ne⟩

  obtain ⟨s₀, hs₀S, hs₀max⟩ :=
    S.exists_max_image (fun s => A.valuation ((r s.1).coeff s.2)) hSne
  set c₀ : L := (r s₀.1).coeff s₀.2 with hc₀def
  have hc₀ne : c₀ ≠ 0 := (hS_mem s₀.1 s₀.2).mp (hs₀S)

  have hscale : ∀ τ j, (r τ).coeff j * c₀⁻¹ ∈ A := by
    intro τ j
    by_cases hj : (r τ).coeff j = 0
    · simp [hj, A.zero_mem]
    · have hle := hs₀max ⟨τ, j⟩ ((hS_mem τ j).mpr hj)
      simp only at hle

      have hvc₀ : A.valuation c₀ ≠ 0 := by
        simp only [ne_eq, map_eq_zero]; exact hc₀ne
      rw [← A.valuation_le_one_iff, map_mul, map_inv₀]
      calc A.valuation ((r τ).coeff j) * (A.valuation c₀)⁻¹
          ≤ A.valuation c₀ * (A.valuation c₀)⁻¹ := by gcongr
        _ = 1 := mul_inv_cancel₀ hvc₀

  have hc₀notA : c₀ ∉ A := by
    intro hA
    exact hτj₁ (by
      have h := mul_mem (hscale τ₁ j₁) hA
      rwa [inv_mul_cancel_right₀ hc₀ne] at h)
  have hc₀invA : c₀⁻¹ ∈ A := (A.mem_or_inv_mem c₀).resolve_left hc₀notA
  have hc₀invM : (⟨c₀⁻¹, hc₀invA⟩ : A) ∈ maximalIdeal A := by
    rw [mem_maximalIdeal, mem_nonunits_iff, isUnit_iff_exists_inv]
    push_neg
    intro b hb
    refine absurd ?_ hc₀notA
    have hbL : c₀⁻¹ * (b : L) = 1 := by exact_mod_cast congrArg A.subtype hb
    have hcb : c₀ = (b : L) := (inv_mul_eq_one₀ hc₀ne).mp hbL
    exact hcb ▸ b.2

  have hpscale : ∀ τ j, (C c₀⁻¹ * r τ).coeff j ∈ A := by
    intro τ j; rw [coeff_C_mul, mul_comm]; exact hscale τ j

  set p : Fin d → Polynomial A := fun τ =>
    ∑ j ∈ (C c₀⁻¹ * r τ).support, C (⟨(C c₀⁻¹ * r τ).coeff j, hpscale τ j⟩ : A) * X ^ j
    with hpdef
  have hpmap : ∀ τ, (p τ).map A.subtype = C c₀⁻¹ * r τ := by
    intro τ
    rw [hpdef]
    simp only [Polynomial.map_sum, Polynomial.map_mul, Polynomial.map_pow, map_C, map_X,
      ValuationSubring.coe_subtype]
    exact ((C c₀⁻¹ * r τ).as_sum_support_C_mul_X_pow).symm

  set u' : F := algebraMap L F c₀⁻¹ * ∑ τ, aeval f (r τ) * z τ with hu'def

  have hu'eq : u' = ∑ τ, aeval f ((p τ).map A.subtype) * z τ := by
    simp only [hpmap, hu'def, Finset.mul_sum]
    refine Finset.sum_congr rfl fun τ _ => ?_
    rw [map_mul, aeval_C, ← mul_assoc]

  have hc₀invO : ∀ i, algebraMap L F c₀⁻¹ ∈ (R i).integers :=
    fun i => ((R i).algebraMap_mem_iff c₀⁻¹).mpr hc₀invA
  have hu'O : ∀ i, u' ∈ (R i).integers := fun i =>
    hu'def ▸ mul_mem (hc₀invO i) (hsum i)
  have hu'res0 : ∀ i, (R i).residue ⟨u', hu'O i⟩ = 0 := by
    intro i
    have hlift : (⟨u', hu'O i⟩ : (R i).integers)
        = ⟨algebraMap L F c₀⁻¹, hc₀invO i⟩ * ⟨_, hsum i⟩ := Subtype.ext hu'def
    rw [hlift, map_mul, (R i).residue_algebraMap ⟨c₀⁻¹, hc₀invA⟩]
    have hres0 : IsLocalRing.residue A ⟨c₀⁻¹, hc₀invA⟩ = 0 :=
      (Ideal.Quotient.eq_zero_iff_mem).mpr hc₀invM
    rw [hres0, map_zero, zero_mul]

  set pbar : Fin d → Polynomial (ResidueField A) :=
    fun τ => (p τ).map (IsLocalRing.residue A) with hpbar

  have hφ : ∀ i, ∃ φ : A →+* (R i).integers,
      (R i).integers.subtype.comp φ = (algebraMap L F).comp A.subtype ∧
      (R i).residue.comp φ =
        (algebraMap (ResidueField A) (Fb i)).comp (IsLocalRing.residue A) := by
    intro i
    refine ⟨{ toFun := fun a => ⟨algebraMap L F a, ((R i).algebraMap_mem_iff a).mpr a.2⟩
              map_one' := Subtype.ext (map_one _)
              map_mul' := fun _ _ => Subtype.ext (map_mul _ _ _)
              map_zero' := Subtype.ext (map_zero _)
              map_add' := fun _ _ => Subtype.ext (map_add _ _ _) }, ?_, ?_⟩
    · exact RingHom.ext fun _ => rfl
    · exact RingHom.ext fun a => (R i).residue_algebraMap a
  have hterm : ∀ i τ, ∃ t : (R i).integers,
      (t : F) = aeval f ((p τ).map A.subtype) ∧
      (R i).residue t = aeval ((R i).residue ⟨f, hf i⟩) (pbar τ) := by
    intro i τ
    obtain ⟨φ, hsub, hres'⟩ := hφ i
    refine ⟨Polynomial.eval₂ φ ⟨f, hf i⟩ (p τ), ?_, ?_⟩
    · calc ((Polynomial.eval₂ φ ⟨f, hf i⟩ (p τ) : (R i).integers) : F)
          = Polynomial.eval₂ ((R i).integers.subtype.comp φ) f (p τ) :=
            Polynomial.hom_eval₂ (p τ) φ (R i).integers.subtype ⟨f, hf i⟩
        _ = Polynomial.eval₂ ((algebraMap L F).comp A.subtype) f (p τ) := by rw [hsub]
        _ = Polynomial.eval₂ (algebraMap L F) f ((p τ).map A.subtype) :=
            (Polynomial.eval₂_map A.subtype (algebraMap L F) f).symm
        _ = aeval f ((p τ).map A.subtype) := by rw [aeval_def]
    · calc (R i).residue (Polynomial.eval₂ φ ⟨f, hf i⟩ (p τ))
          = Polynomial.eval₂ ((R i).residue.comp φ) ((R i).residue ⟨f, hf i⟩) (p τ) :=
            Polynomial.hom_eval₂ (p τ) φ (R i).residue ⟨f, hf i⟩
        _ = Polynomial.eval₂ ((algebraMap (ResidueField A) (Fb i)).comp
              (IsLocalRing.residue A)) ((R i).residue ⟨f, hf i⟩) (p τ) := by rw [hres']
        _ = Polynomial.eval₂ (algebraMap (ResidueField A) (Fb i))
              ((R i).residue ⟨f, hf i⟩) ((p τ).map (IsLocalRing.residue A)) :=
            (Polynomial.eval₂_map (IsLocalRing.residue A)
              (algebraMap (ResidueField A) (Fb i)) ((R i).residue ⟨f, hf i⟩)).symm
        _ = aeval ((R i).residue ⟨f, hf i⟩) (pbar τ) := by rw [aeval_def, hpbar]
  have hu'red : ∀ i, (R i).residue ⟨u', hu'O i⟩
      = ∑ τ, aeval ((R i).residue ⟨f, hf i⟩) (pbar τ) * (R i).residue ⟨z τ, hzO τ i⟩ := by
    intro i
    choose t ht htres using hterm i
    have hlift : (⟨u', hu'O i⟩ : (R i).integers) = ∑ τ, t τ * ⟨z τ, hzO τ i⟩ := by
      refine Subtype.ext ?_; push_cast; simp only [ht]; exact hu'eq
    calc (R i).residue ⟨u', hu'O i⟩ = (R i).residue (∑ τ, t τ * ⟨z τ, hzO τ i⟩) := by rw [hlift]
      _ = ∑ τ, (R i).residue (t τ) * (R i).residue ⟨z τ, hzO τ i⟩ := by
          simp only [map_sum, map_mul]
      _ = ∑ τ, aeval ((R i).residue ⟨f, hf i⟩) (pbar τ) * (R i).residue ⟨z τ, hzO τ i⟩ := by
          simp only [htres]

  have hpbar0 : pbar = 0 := by
    apply huniqres pbar 0
    intro i
    simp only [Pi.zero_apply, map_zero, zero_mul, Finset.sum_const_zero]
    rw [← hu'red i, hu'res0 i]

  have hcontra : (pbar s₀.1).coeff s₀.2 = 1 := by
    rw [hpbar, coeff_map]

    have h1 : A.subtype ((p s₀.1).coeff s₀.2) = 1 := by
      rw [← coeff_map, hpmap, coeff_C_mul, ← hc₀def, inv_mul_cancel₀ hc₀ne]
    have h2 : (p s₀.1).coeff s₀.2 = 1 :=
      A.subtype_injective (h1.trans (map_one A.subtype).symm)
    rw [h2, map_one]
  rw [hpbar0] at hcontra
  exact one_ne_zero hcontra.symm
