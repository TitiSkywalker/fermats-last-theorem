module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Localization
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Quotient
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.Presentation.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.CoprodI
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.InformationTheory.Hamming
public import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.ExteriorAlgebra.OfAlternating
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SpecialLinearGroup
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.FunctionField
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.SlashInvariantForms
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.MvPowerSeries.Inverse
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_Submodule_LocalBox
import Definitions.Def_QuaternionAlgebra_Order_FiniteIdele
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
namespace P2MW.S_QuaternionAlgebra_exists_units_mem_localBox_nsmul_inv_mem_forall_mem_localBox_iff_of_generalLinearGroup_conj

set_option autoImplicit false
set_option linter.unusedVariables false

open scoped Quaternion TensorProduct
open IsDedekindDomain NumberField

namespace LocalEndNormal

theorem exists_entry_forall_inv_mul_apply_mem
    {K : Type*} [Field K] (𝒪 : ValuationSubring K) {n : Type*} [Fintype n] [DecidableEq n]
    [Nonempty n] (g : GL n K) :
    ∃ i₀ j₀ : n, (g : Matrix n n K) i₀ j₀ ≠ 0 ∧
      ∀ i j, ((g : Matrix n n K) i₀ j₀)⁻¹ * (g : Matrix n n K) i j ∈ 𝒪 := by
  classical
  obtain ⟨⟨i₀, j₀⟩, -, hmax⟩ :=
    Finset.exists_max_image (Finset.univ : Finset (n × n))
      (fun ij : n × n => 𝒪.valuation ((g : Matrix n n K) ij.1 ij.2)) Finset.univ_nonempty
  have hc : (g : Matrix n n K) i₀ j₀ ≠ 0 := by
    intro hc
    apply Units.ne_zero g
    ext i j
    have hij := hmax ⟨i, j⟩ (Finset.mem_univ _)
    simp only [hc, map_zero, le_zero_iff, map_eq_zero] at hij
    exact hij
  refine ⟨i₀, j₀, hc, fun i j => ?_⟩
  obtain ⟨a, ha⟩ := (𝒪.valuation_le_iff _ _).mp (hmax ⟨i, j⟩ (Finset.mem_univ _))
  simp only at ha
  rw [← ha, ← mul_assoc, mul_comm _ (a : K), mul_assoc, inv_mul_cancel₀ hc, mul_one]
  exact a.2

theorem conj_single_apply {K : Type*} [CommRing K] {n : Type*} [Fintype n] [DecidableEq n]
    (A B : Matrix n n K) (k l p q : n) (c : K) :
    (A * Matrix.single k l c * B) p q = A p k * c * B l q := by
  rw [Matrix.mul_assoc, Matrix.mul_apply, Finset.sum_eq_single k]
  · rw [Matrix.single_mul_apply_same, mul_assoc]
  · intro s _ hs
    rw [Matrix.single_mul_apply_of_ne _ _ _ _ _ hs, mul_zero]
  · intro h; exact absurd (Finset.mem_univ k) h

theorem exists_generalLinearGroup_mem_nsmul_inv_mem_conj_eq
    {K : Type*} [Field K] (𝒪 : ValuationSubring K) {n : Type*} [Fintype n] [DecidableEq n]
    [Nonempty n] (H : GL n K) (N : ℕ)
    (hN : ∀ X : Matrix n n K, (∀ i j, X i j ∈ 𝒪) →
      ∀ i j, (N • (((H⁻¹ : GL n K) : Matrix n n K) * X * (H : Matrix n n K))) i j ∈ 𝒪) :
    ∃ M : GL n K, (∀ i j, (M : Matrix n n K) i j ∈ 𝒪) ∧
      (∀ i j, (N • ((M⁻¹ : GL n K) : Matrix n n K)) i j ∈ 𝒪) ∧
      ∀ Y : Matrix n n K, ((M⁻¹ : GL n K) : Matrix n n K) * Y * (M : Matrix n n K) =
        ((H⁻¹ : GL n K) : Matrix n n K) * Y * (H : Matrix n n K) := by
  obtain ⟨i₀, j₀, hc, hdiv⟩ := exists_entry_forall_inv_mul_apply_mem 𝒪 H

  let M : GL n K :=
    ⟨((H : Matrix n n K) i₀ j₀)⁻¹ • (H : Matrix n n K),
      (H : Matrix n n K) i₀ j₀ • ((H⁻¹ : GL n K) : Matrix n n K),
      by rw [smul_mul_smul_comm, inv_mul_cancel₀ hc, one_smul, Units.mul_inv],
      by rw [smul_mul_smul_comm, mul_inv_cancel₀ hc, one_smul, Units.inv_mul]⟩
  have hM : (M : Matrix n n K) = ((H : Matrix n n K) i₀ j₀)⁻¹ • (H : Matrix n n K) := rfl
  have hM' : ((M⁻¹ : GL n K) : Matrix n n K) =
      (H : Matrix n n K) i₀ j₀ • ((H⁻¹ : GL n K) : Matrix n n K) := rfl
  refine ⟨M, ?_, ?_, ?_⟩
  · intro i j
    rw [hM, Matrix.smul_apply, smul_eq_mul]
    exact hdiv i j
  · intro i j
    rw [hM', Matrix.smul_apply, Matrix.smul_apply, smul_eq_mul, mul_comm]

    have h1 := hN (Matrix.single j i₀ 1) (fun k l => by
      show (if j = k ∧ i₀ = l then (1 : K) else 0) ∈ 𝒪
      split_ifs
      exacts [one_mem _, zero_mem _]) i j₀
    rwa [Matrix.smul_apply, conj_single_apply, mul_one] at h1
  · intro Y
    rw [hM, hM', smul_mul_assoc, mul_smul_comm, smul_mul_assoc, smul_smul, inv_mul_cancel₀ hc,
      one_smul]

end LocalEndNormal

open LocalEndNormal in
theorem solution
    {a b : ℚ} (v : HeightOneSpectrum (𝓞 ℚ))
    (φ : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ ≃+* Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ))
    (hφ : ∀ r : v.adicCompletion ℚ,
      φ ((1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] r) = r • (1 : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)))
    {Λ₁ Λ₂ : Submodule ℤ ℍ[ℚ, a, b]}
    (h₁ : ∀ x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ,
      x ∈ Submodule.localBox Λ₁ v ↔ ∀ i j, φ x i j ∈ v.adicCompletionIntegers ℚ)
    (H : GL (Fin 2) (v.adicCompletion ℚ))
    (h₂ : ∀ x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ,
      x ∈ Submodule.localBox Λ₂ v ↔
        ∀ i j, (((H⁻¹ : GL (Fin 2) (v.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) *
          φ x * (H : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ))) i j ∈ v.adicCompletionIntegers ℚ)
    (N : ℕ) (hN : ∀ x ∈ Submodule.localBox Λ₁ v, N • x ∈ Submodule.localBox Λ₂ v) :
    ∃ m : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ,
      (m : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) ∈ Submodule.localBox Λ₁ v ∧
      N • ((m⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) ∈
        Submodule.localBox Λ₁ v ∧
      ∀ x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ,
        x ∈ Submodule.localBox Λ₂ v ↔
          ((m⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) * x * m ∈
            Submodule.localBox Λ₁ v := by
  have hφN : ∀ y : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ, φ (N • y) = N • φ y := map_nsmul φ N

  have hN' : ∀ X : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ),
      (∀ i j, X i j ∈ v.adicCompletionIntegers ℚ) →
      ∀ i j, (N • (((H⁻¹ : GL (Fin 2) (v.adicCompletion ℚ)) :
          Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) * X *
        (H : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)))) i j ∈ v.adicCompletionIntegers ℚ := by
    intro X hX i j
    have hx : φ.symm X ∈ Submodule.localBox Λ₁ v :=
      (h₁ _).mpr fun k l => by rw [RingEquiv.apply_symm_apply]; exact hX k l
    have := (h₂ _).mp (hN _ hx) i j
    rwa [hφN, RingEquiv.apply_symm_apply, Matrix.mul_smul, Matrix.smul_mul] at this

  obtain ⟨M, hM, hNM, hconj⟩ :=
    exists_generalLinearGroup_mem_nsmul_inv_mem_conj_eq (v.adicCompletionIntegers ℚ) H N hN'

  let m : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ :=
    Units.map (φ.symm : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ) ≃+* _).toRingHom.toMonoidHom M
  have hm : (m : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) =
      φ.symm (M : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) := rfl
  have hm' : ((m⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) =
      φ.symm ((M⁻¹ : GL (Fin 2) (v.adicCompletion ℚ)) :
        Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) := rfl
  refine ⟨m, ?_, ?_, ?_⟩
  ·
    rw [h₁, hm, RingEquiv.apply_symm_apply]; exact hM
  ·
    rw [h₁, hm', hφN, RingEquiv.apply_symm_apply]; exact hNM
  ·
    intro x
    rw [h₂, h₁, hm, hm', map_mul φ, map_mul φ, RingEquiv.apply_symm_apply,
      RingEquiv.apply_symm_apply, hconj]
