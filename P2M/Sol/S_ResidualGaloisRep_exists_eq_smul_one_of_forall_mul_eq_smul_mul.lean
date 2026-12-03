import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.BaseChange
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.IntegralClosure.IntegralRestrict
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.TensorProduct
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finset.MulAntidiagonal
import Mathlib.Data.Finset.SMulAntidiagonal
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CuspFormSubmodule
import Mathlib.NumberTheory.ModularForms.Discriminant
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Action
import Mathlib.RepresentationTheory.Equiv
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HahnSeries.Addition
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ModCases
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_GaloisRep_Residual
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
namespace P2MW.S_ResidualGaloisRep_exists_eq_smul_one_of_forall_mul_eq_smul_mul

set_option autoImplicit false

open TensorProduct

namespace P2mK4NTwist

variable {k : Type} [Field k]

local notation "Γℚ" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

section general

variable {K : Type} [Field K] [Algebra k K]
variable {V : Type} [AddCommGroup V] [Module k V]

theorem toMatrix_baseChange_eq {ι : Type} [Fintype ι] [DecidableEq ι]
    (b : Module.Basis ι k V) (Y : Module.End k V) :
    LinearMap.toMatrix (Algebra.TensorProduct.basis K b) (Algebra.TensorProduct.basis K b)
      (Y.baseChange K) = (LinearMap.toMatrix b b Y).map (algebraMap k K) :=
  LinearMap.toMatrix_baseChange K Y b b

theorem exists_eq_smul_one_of_baseChange_eq {ι : Type} [Fintype ι] [DecidableEq ι]
    [Nonempty ι] (b : Module.Basis ι k V) (Y : Module.End k V) (μ : K)
    (h : Y.baseChange K = μ • (1 : Module.End K (K ⊗[k] V))) :
    ∃ c : k, Y = c • (1 : Module.End k V) ∧ algebraMap k K c = μ := by
  classical
  obtain ⟨i₀⟩ := ‹Nonempty ι›
  have hM := toMatrix_baseChange_eq (K := K) b Y
  rw [h, LinearEquiv.map_smul, LinearMap.toMatrix_one] at hM

  have hent : ∀ i j, algebraMap k K (LinearMap.toMatrix b b Y i j) =
      (μ • (1 : Matrix ι ι K)) i j := by
    intro i j
    have := congrFun (congrFun hM i) j
    simpa [Matrix.map_apply] using this.symm
  refine ⟨LinearMap.toMatrix b b Y i₀ i₀, ?_, ?_⟩
  · apply (LinearMap.toMatrix b b).injective
    rw [LinearEquiv.map_smul, LinearMap.toMatrix_one]
    ext i j
    have hij := hent i j
    have hii := hent i₀ i₀
    by_cases hd : i = j
    · subst hd
      simp only [Matrix.smul_apply, Matrix.one_apply_eq, smul_eq_mul, mul_one] at hij hii ⊢
      apply (algebraMap k K).injective
      rw [hij, hii]
    · simp only [Matrix.smul_apply, Matrix.one_apply_ne hd, smul_eq_mul, mul_zero,
        map_eq_zero] at hij ⊢
      exact hij
  · have hii := hent i₀ i₀
    simpa [Matrix.smul_apply] using hii

theorem eq_zero_of_baseChange_eq_zero {ι : Type} [Fintype ι] [DecidableEq ι]
    [Nonempty ι] (b : Module.Basis ι k V) (Y : Module.End k V)
    (h : Y.baseChange K = 0) : Y = 0 := by
  obtain ⟨c, hc, hc0⟩ := exists_eq_smul_one_of_baseChange_eq (K := K) b Y 0
    (by rw [h, zero_smul])
  have : c = 0 := by
    rw [map_eq_zero] at hc0
    exact hc0
  rw [hc, this, zero_smul]

end general

section main

variable (ρbar : ResidualGaloisRep k)

theorem baseChange_ρ_apply (K : Type) [Field K] [Algebra k K] (σ : Γℚ) :
    (ρbar.baseChange K).ρ σ = (ρbar.ρ σ).baseChange K := rfl

variable {ρbar}

theorem exists_baseChange_eq_smul_one
    (K : Type) [Field K] [Algebra k K] [IsAlgClosed K]
    (G : Subgroup Γℚ)
    (hirr : ∀ W : Submodule K (ρbar.baseChange K).V,
      (∀ σ ∈ G, ∀ x ∈ W, (ρbar.baseChange K).ρ σ x ∈ W) → W = ⊥ ∨ W = ⊤)
    (Z : Module.End K (ρbar.baseChange K).V)
    (hZ : ∀ σ ∈ G, Z * (ρbar.baseChange K).ρ σ = (ρbar.baseChange K).ρ σ * Z) :
    ∃ μ : K, Z = μ • (1 : Module.End K (ρbar.baseChange K).V) := by
  haveI : Module.Finite K (ρbar.baseChange K).V := inferInstance
  haveI : Nontrivial (ρbar.baseChange K).V := by
    apply Module.nontrivial_of_finrank_pos (R := K)
    rw [(ρbar.baseChange K).finrank_eq]; norm_num
  obtain ⟨μ, hμ⟩ := Module.End.exists_eigenvalue Z
  refine ⟨μ, ?_⟩
  set W : Submodule K (ρbar.baseChange K).V := Z.eigenspace μ with hW
  have hstab : ∀ σ ∈ G, ∀ x ∈ W, (ρbar.baseChange K).ρ σ x ∈ W := by
    intro σ hσ x hx
    rw [hW, Module.End.mem_eigenspace_iff] at hx ⊢
    have h1 : Z ((ρbar.baseChange K).ρ σ x) = (ρbar.baseChange K).ρ σ (Z x) := by
      have := congrArg (fun f : Module.End K (ρbar.baseChange K).V => f x) (hZ σ hσ)
      simpa using this
    rw [h1, hx, map_smul]
  rcases hirr W hstab with hbot | htop
  · exact absurd hbot (Module.End.hasEigenvalue_iff.mp hμ)
  · apply LinearMap.ext
    intro x
    have hx : x ∈ W := by rw [htop]; exact Submodule.mem_top
    rw [hW, Module.End.mem_eigenspace_iff] at hx
    simpa using hx

theorem main (h2 : (2 : k) ≠ 0)
    (habs : ρbar.IsAbsolutelyIrreducible)
    (hTW : ∀ (K : Type) [Field K] [Algebra k K]
      (G : Subgroup Γℚ), G.index = 2 →
      ∀ V : Submodule K (ρbar.baseChange K).V,
        (∀ σ ∈ G, ∀ x ∈ V, (ρbar.baseChange K).ρ σ x ∈ V) → V = ⊥ ∨ V = ⊤)
    (χ : Γℚ →* kˣ) (Y : Module.End k ρbar.V)
    (hY : ∀ σ, Y * ρbar.ρ σ = ((χ σ : kˣ) : k) • (ρbar.ρ σ * Y)) :
    ∃ c : k, Y = c • (1 : Module.End k ρbar.V) ∧ (χ ≠ 1 → c = 0) := by
  classical

  let K : Type := AlgebraicClosure k
  let b : Module.Basis (Fin 2) k ρbar.V := Module.finBasisOfFinrankEq k ρbar.V ρbar.finrank_eq
  set Z : Module.End K (ρbar.baseChange K).V := Y.baseChange K with hZdef
  have h2K : (2 : K) ≠ 0 := by
    intro h
    apply h2
    apply (algebraMap k K).injective
    rw [map_ofNat, h, map_zero]

  have hZ' : ∀ σ, Z * (ρbar.baseChange K).ρ σ =
      ((χ σ : kˣ) : k) • ((ρbar.baseChange K).ρ σ * Z) := by
    intro σ
    rw [baseChange_ρ_apply, hZdef, ← LinearMap.baseChange_mul, hY σ, LinearMap.baseChange_smul,
      LinearMap.baseChange_mul]
  have hZ : ∀ σ, Z * (ρbar.baseChange K).ρ σ =
      (algebraMap k K ((χ σ : kˣ) : k)) • ((ρbar.baseChange K).ρ σ * Z) := by
    intro σ
    rw [hZ' σ, algebraMap_smul]

  by_cases hχ : χ = 1
  ·
    have hcomm : ∀ σ ∈ (⊤ : Subgroup Γℚ), Z * (ρbar.baseChange K).ρ σ =
        (ρbar.baseChange K).ρ σ * Z := by
      intro σ _
      rw [hZ σ, hχ]
      simp
    have hirr : ∀ W : Submodule K (ρbar.baseChange K).V,
        (∀ σ ∈ (⊤ : Subgroup Γℚ), ∀ x ∈ W, (ρbar.baseChange K).ρ σ x ∈ W) → W = ⊥ ∨ W = ⊤ := by
      intro W hW
      exact habs W (fun σ x hx => hW σ (Subgroup.mem_top σ) x hx)
    obtain ⟨μ, hμ⟩ := exists_baseChange_eq_smul_one K ⊤ hirr Z hcomm
    obtain ⟨c, hc, -⟩ := exists_eq_smul_one_of_baseChange_eq (K := K) b Y μ (by rw [← hZdef, hμ])
    exact ⟨c, hc, fun h => absurd hχ h⟩
  ·
    suffices hY0 : Y = 0 by exact ⟨0, by rw [hY0, zero_smul], fun _ => rfl⟩

    by_cases hdet : LinearMap.det Z = 0
    ·
      have hker : LinearMap.ker Z ≠ ⊥ := LinearMap.det_eq_zero_iff_ker_ne_bot.mp hdet
      have hstab : ∀ σ : Γℚ, ∀ x ∈ LinearMap.ker Z, (ρbar.baseChange K).ρ σ x ∈ LinearMap.ker Z := by
        intro σ x hx
        rw [LinearMap.mem_ker] at hx ⊢
        have := congrArg (fun f : Module.End K (ρbar.baseChange K).V => f x) (hZ σ)
        simp only [Module.End.mul_apply, LinearMap.smul_apply, hx, map_zero, smul_zero] at this
        exact this
      rcases habs (LinearMap.ker Z) hstab with hbot | htop
      · exact absurd hbot hker
      · have hZ0 : Z = 0 := LinearMap.ker_eq_top.mp htop
        exact eq_zero_of_baseChange_eq_zero (K := K) b Y (by rw [← hZdef, hZ0])
    ·
      have hsq : ∀ σ, ((χ σ : kˣ) : k) ^ 2 = 1 := by
        intro σ
        have hdetρ : LinearMap.det ((ρbar.baseChange K).ρ σ) ≠ 0 := by
          have hu : IsUnit ((ρbar.baseChange K).ρ σ) := by
            refine ⟨⟨(ρbar.baseChange K).ρ σ, (ρbar.baseChange K).ρ σ⁻¹, ?_, ?_⟩, rfl⟩
            · rw [← map_mul, mul_inv_cancel, map_one]
            · rw [← map_mul, inv_mul_cancel, map_one]
          exact (LinearMap.isUnit_det _ hu).ne_zero
        have hd := congrArg LinearMap.det (hZ σ)
        rw [map_mul, LinearMap.det_smul, map_mul, (ρbar.baseChange K).finrank_eq] at hd

        have h' : (algebraMap k K ((χ σ : kˣ) : k)) ^ 2 = 1 := by
          have hne : LinearMap.det ((ρbar.baseChange K).ρ σ) * LinearMap.det Z ≠ 0 :=
            mul_ne_zero hdetρ hdet
          rw [mul_comm (LinearMap.det Z) (LinearMap.det ((ρbar.baseChange K).ρ σ))] at hd
          have : (1 : K) * (LinearMap.det ((ρbar.baseChange K).ρ σ) * LinearMap.det Z) =
              (algebraMap k K ((χ σ : kˣ) : k)) ^ 2 *
                (LinearMap.det ((ρbar.baseChange K).ρ σ) * LinearMap.det Z) := by
            rw [one_mul]
            exact hd
          exact (mul_right_cancel₀ hne this).symm
        apply (algebraMap k K).injective
        rw [map_pow, h', map_one]

      have hpm : ∀ σ, ((χ σ : kˣ) : k) = 1 ∨ ((χ σ : kˣ) : k) = -1 := fun σ =>
        sq_eq_one_iff.mp (hsq σ)

      obtain ⟨σ₀, hσ₀⟩ : ∃ σ₀, χ σ₀ ≠ 1 := by
        by_contra hcon
        push Not at hcon
        exact hχ (MonoidHom.ext hcon)
      have hσ₀' : ((χ σ₀ : kˣ) : k) = -1 := by
        rcases hpm σ₀ with h | h
        · exact absurd (Units.val_eq_one.mp h) hσ₀
        · exact h

      have hindex : χ.ker.index = 2 := by
        rw [Subgroup.index_eq_two_iff_exists_notMem_and]
        refine ⟨σ₀, ?_, fun τ => ?_⟩
        · rwa [MonoidHom.mem_ker]
        · rcases hpm τ with h | h
          · right
            rw [MonoidHom.mem_ker]
            exact Units.val_eq_one.mp h
          · left
            rw [MonoidHom.mem_ker, ← Units.val_eq_one, map_mul, Units.val_mul, h, hσ₀']
            ring

      have hcomm : ∀ σ ∈ χ.ker, Z * (ρbar.baseChange K).ρ σ = (ρbar.baseChange K).ρ σ * Z := by
        intro σ hσ
        rw [MonoidHom.mem_ker] at hσ
        rw [hZ σ, hσ]
        simp
      obtain ⟨μ, hμ⟩ := exists_baseChange_eq_smul_one K χ.ker (hTW K χ.ker hindex) Z hcomm

      have hrel := hZ σ₀
      rw [hσ₀', hμ, smul_mul_assoc, one_mul, mul_smul_comm, mul_one, map_neg, map_one,
        neg_smul, one_smul] at hrel

      have hρne : (ρbar.baseChange K).ρ σ₀ ≠ 0 := by
        haveI : Nontrivial (ρbar.baseChange K).V := by
          apply Module.nontrivial_of_finrank_pos (R := K)
          rw [(ρbar.baseChange K).finrank_eq]; norm_num
        intro h0
        have h1 : (ρbar.baseChange K).ρ σ₀ * (ρbar.baseChange K).ρ σ₀⁻¹ = 1 := by
          rw [← map_mul, mul_inv_cancel, map_one]
        rw [h0, zero_mul] at h1
        exact zero_ne_one h1
      have h2μ : (2 * μ) • (ρbar.baseChange K).ρ σ₀ = 0 := by
        rw [mul_smul, two_smul]
        nth_rewrite 1 [hrel]
        rw [neg_add_cancel]
      have hμ0 : μ = 0 := by
        rcases smul_eq_zero.mp h2μ with h | h
        · rcases mul_eq_zero.mp h with h' | h'
          · exact absurd h' h2K
          · exact h'
        · exact absurd h hρne
      rw [hμ0, zero_smul] at hμ
      exact eq_zero_of_baseChange_eq_zero (K := K) b Y (by rw [← hZdef, hμ])

end main

end P2mK4NTwist

theorem solution
    {k : Type} [Field k] (h2 : (2 : k) ≠ 0) (ρbar : ResidualGaloisRep k)
    (habs : ρbar.IsAbsolutelyIrreducible)
    (hTW : ∀ (K : Type) [Field K] [Algebra k K]
      (G : Subgroup (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)), G.index = 2 →
      ∀ V : Submodule K (ρbar.baseChange K).V,
        (∀ σ ∈ G, ∀ x ∈ V, (ρbar.baseChange K).ρ σ x ∈ V) → V = ⊥ ∨ V = ⊤)
    (χ : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →* kˣ)
    (Y : Module.End k ρbar.V)
    (hY : ∀ σ, Y * ρbar.ρ σ = ((χ σ : kˣ) : k) • (ρbar.ρ σ * Y)) :
    ∃ c : k, Y = c • (1 : Module.End k ρbar.V) ∧ (χ ≠ 1 → c = 0) :=
  P2mK4NTwist.main h2 habs hTW χ Y hY
