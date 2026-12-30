module
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.ColimitFunctor
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.GradedModule
import Mathlib.Algebra.Module.Presentation.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.Modules.Tilde
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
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
import Mathlib.Computability.Language
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.Fin.Fin2
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Set.Finite.Monad
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.ExteriorAlgebra.OfAlternating
import Mathlib.LinearAlgebra.FreeModule.ModN
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
public import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Coalgebra.MulOpposite
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.Isocrystal
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.Tactic.Linarith.NNRealPreprocessor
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
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.WithTopology
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_HopfAlgebra_CartierDual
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
namespace P2MW.S_CartierDual_basisPairing_eq_and_map_convMul_and_comp_and_transpose

set_option autoImplicit false
set_option linter.unusedSectionVars false

open scoped TensorProduct

namespace CartierPairingLaws

variable {R : Type*} [CommRing R] {A : Type*} [CommRing A]

section Canonical

variable [Bialgebra R A] [Module.Finite R A] [Module.Free R A]
variable {L : Type*} [CommRing L] [Algebra R L]

theorem dualTensorHom_sum_coord_tmul {ι : Type*} [Fintype ι] (b : Module.Basis ι R A) :
    dualTensorHom R A A (∑ i, b.coord i ⊗ₜ[R] b i) = LinearMap.id := by
  classical
  apply LinearMap.ext
  intro m
  rw [map_sum, LinearMap.sum_apply, LinearMap.id_apply]
  simp_rw [dualTensorHom_apply, Module.Basis.coord_apply]
  rw [b.sum_repr m]

theorem sum_coord_tmul_eq {ι : Type*} [Fintype ι] (b : Module.Basis ι R A)
    {ι' : Type*} [Fintype ι'] (b' : Module.Basis ι' R A) :
    (∑ i, b.coord i ⊗ₜ[R] b i) = ∑ j, b'.coord j ⊗ₜ[R] b' j := by
  classical
  apply (dualTensorHomEquivOfBasis (N := A) b).injective
  rw [dualTensorHomEquivOfBasis_apply, dualTensorHomEquivOfBasis_apply, dualTensorHom_sum_coord_tmul,
    dualTensorHom_sum_coord_tmul]

theorem sum_eq_mul'_map {ι : Type*} [Fintype ι] (b : Module.Basis ι R A)
    (f : A →ₗ[R] L) (Ψ : Module.Dual R A →ₗ[R] L) :
    ∑ i, f (b i) * Ψ (b.coord i) =
      LinearMap.mul' R L (TensorProduct.map Ψ f (∑ i, b.coord i ⊗ₜ[R] b i)) := by
  rw [map_sum, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [TensorProduct.map_tmul, LinearMap.mul'_apply, mul_comm]

theorem indep {ι : Type*} [Fintype ι] (b : Module.Basis ι R A)
    {ι' : Type*} [Fintype ι'] (b' : Module.Basis ι' R A)
    (f : A →ₗ[R] L) (Ψ : Module.Dual R A →ₗ[R] L) :
    ∑ i, f (b i) * Ψ (b.coord i) = ∑ j, f (b' j) * Ψ (b'.coord j) := by
  rw [sum_eq_mul'_map b f Ψ, sum_eq_mul'_map b' f Ψ, sum_coord_tmul_eq b b']

theorem natural {ι : Type*} [Fintype ι] (b : Module.Basis ι R A)
    {L' : Type*} [CommRing L'] [Algebra R L'] (φ : L →ₐ[R] L')
    (f : A →ₗ[R] L) (Ψ : Module.Dual R A →ₗ[R] L) :
    φ (∑ i, f (b i) * Ψ (b.coord i)) = ∑ i, φ (f (b i)) * φ (Ψ (b.coord i)) := by
  rw [map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_mul]

theorem transpose {ι : Type*} [Fintype ι] (b : Module.Basis ι R A)
    {A' : Type*} [AddCommGroup A'] [Module R A'] {ι' : Type*} [Fintype ι'] (b' : Module.Basis ι' R A')
    (t : A' →ₗ[R] A) (ht : Function.Surjective t) (N : A' →ₗ[R] A')
    (u : Module.Dual R A' →ₗ[R] Module.Dual R A)
    (hu : ∀ (φ' : Module.Dual R A') (a' : A'), u φ' (t a') = φ' (N a'))
    (f : A →ₗ[R] L) (F : A' →ₗ[R] L) (hF : ∀ a' : A', F (N a') = f (t a'))
    (Ψ : Module.Dual R A →ₗ[R] L) :
    ∑ k, F (b' k) * Ψ (u (b'.coord k)) = ∑ i, f (b i) * Ψ (b.coord i) := by
  classical

  choose a ha using fun i => ht (b i)

  have hexp : ∀ k, u (b'.coord k) = ∑ i, (b'.coord k) (N (a i)) • b.coord i := by
    intro k
    conv_lhs => rw [← b.sum_dual_apply_smul_coord (u (b'.coord k))]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← ha i, hu]

  have hΨ : ∀ k, Ψ (u (b'.coord k)) = ∑ i, (b'.coord k) (N (a i)) • Ψ (b.coord i) := by
    intro k
    rw [hexp k, map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_smul]
  simp_rw [hΨ, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => ?_

  have hcollect : ∑ k, F (b' k) * ((b'.coord k) (N (a i)) • Ψ (b.coord i)) =
      F (∑ k, (b'.coord k) (N (a i)) • b' k) * Ψ (b.coord i) := by
    rw [map_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [map_smul, mul_smul_comm, smul_mul_assoc]
  rw [hcollect]
  have hsum : ∑ k, (b'.coord k) (N (a i)) • b' k = N (a i) := by
    simp_rw [Module.Basis.coord_apply]
    exact b'.sum_repr (N (a i))
  rw [hsum, hF, ha]

end Canonical

section MulLeft

variable [Bialgebra R A] [Module.Finite R A] [Module.Free R A]
variable {L : Type*} [CommRing L] [Algebra R L]
variable {ι : Type*} [Fintype ι] (b : Module.Basis ι R A)

noncomputable def cst (i : ι) (x : ι × ι) : R := (b.tensorProduct b).repr (Coalgebra.comul (R := R) (b i)) x

theorem comul_basis_eq (i : ι) :
    Coalgebra.comul (R := R) (b i) = ∑ x : ι × ι, cst b i x • (b x.1 ⊗ₜ[R] b x.2) := by
  conv_lhs => rw [← (b.tensorProduct b).sum_repr (Coalgebra.comul (R := R) (b i))]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Module.Basis.tensorProduct_apply']
  rfl

theorem convMul_basis (f g : WithConv (A →ₐ[R] L)) (i : ι) :
    (f * g) (b i) = ∑ x : ι × ι, cst b i x • (f (b x.1) * g (b x.2)) := by
  rw [AlgHom.convMul_apply, comul_basis_eq b i, map_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [map_smul, Algebra.TensorProduct.lift_tmul]

theorem coord_basis [DecidableEq ι] (i j : ι) : b.coord i (b j) = if j = i then 1 else 0 := by
  rw [Module.Basis.coord_apply, b.repr_self, Finsupp.single_apply]

theorem coord_mul_coord_basis [DecidableEq ι] (j k i : ι) :
    (CartierDual.ofDual R A (b.coord j) * CartierDual.ofDual R A (b.coord k)) (b i) = cst b i (j, k) := by
  rw [CartierDual.mul_apply, CartierDual.toDual_ofDual, CartierDual.toDual_ofDual, comul_basis_eq b i,
    map_sum]
  simp_rw [map_smul, TensorProduct.dualDistrib_apply, coord_basis b, mul_ite, mul_one, mul_zero,
    smul_eq_mul]
  rw [Finset.sum_eq_single (j, k)]
  · simp
  · rintro ⟨j', k'⟩ - hne
    by_cases hj : j' = j
    · subst hj
      have hk : k' ≠ k := fun h => hne (by rw [h])
      simp [hk]
    · simp [hj]
  · intro h
    exact absurd (Finset.mem_univ _) h

theorem coord_mul_coord [DecidableEq ι] (j k : ι) :
    CartierDual.ofDual R A (b.coord j) * CartierDual.ofDual R A (b.coord k) =
      ∑ i, cst b i (j, k) • CartierDual.ofDual R A (b.coord i) := by
  apply (CartierDual.toDual R A).injective
  apply b.ext
  intro i'
  rw [CartierDual.toDual_apply, coord_mul_coord_basis b j k i', map_sum, LinearMap.sum_apply]
  simp_rw [map_smul, LinearMap.smul_apply, CartierDual.toDual_ofDual, coord_basis b, smul_eq_mul,
    mul_ite, mul_one, mul_zero]
  rw [Finset.sum_ite_eq Finset.univ i']
  simp

theorem mul_left [DecidableEq ι] (f g : WithConv (A →ₐ[R] L)) (ψ : CartierDual R A →ₐ[R] L) :
    ∑ i, (f * g) (b i) * ψ (CartierDual.ofDual R A (b.coord i)) =
      (∑ i, f (b i) * ψ (CartierDual.ofDual R A (b.coord i))) *
        ∑ i, g (b i) * ψ (CartierDual.ofDual R A (b.coord i)) := by

  rw [Finset.sum_mul_sum]
  have hrhs : ∀ j k, f (b j) * ψ (CartierDual.ofDual R A (b.coord j)) *
      (g (b k) * ψ (CartierDual.ofDual R A (b.coord k))) =
        ∑ i, cst b i (j, k) • (f (b j) * g (b k) * ψ (CartierDual.ofDual R A (b.coord i))) := by
    intro j k
    have hψ : ψ (CartierDual.ofDual R A (b.coord j)) * ψ (CartierDual.ofDual R A (b.coord k)) =
        ∑ i, cst b i (j, k) • ψ (CartierDual.ofDual R A (b.coord i)) := by
      rw [← map_mul, coord_mul_coord b j k, map_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [map_smul]
    calc f (b j) * ψ (CartierDual.ofDual R A (b.coord j)) * (g (b k) * ψ (CartierDual.ofDual R A (b.coord k)))
        = f (b j) * g (b k) *
            (ψ (CartierDual.ofDual R A (b.coord j)) * ψ (CartierDual.ofDual R A (b.coord k))) := by ring
      _ = ∑ i, cst b i (j, k) • (f (b j) * g (b k) * ψ (CartierDual.ofDual R A (b.coord i))) := by
          rw [hψ, Finset.mul_sum]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [mul_smul_comm]
  simp_rw [hrhs]

  calc ∑ i, (f * g) (b i) * ψ (CartierDual.ofDual R A (b.coord i))
      = ∑ i, ∑ x : ι × ι, cst b i x • (f (b x.1) * g (b x.2) * ψ (CartierDual.ofDual R A (b.coord i))) := by
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [convMul_basis b f g i, Finset.sum_mul]
        refine Finset.sum_congr rfl fun x _ => ?_
        rw [smul_mul_assoc]
    _ = ∑ x : ι × ι, ∑ i, cst b i x • (f (b x.1) * g (b x.2) * ψ (CartierDual.ofDual R A (b.coord i))) :=
        Finset.sum_comm
    _ = ∑ j, ∑ k, ∑ i, cst b i (j, k) •
          (f (b j) * g (b k) * ψ (CartierDual.ofDual R A (b.coord i))) := by
        rw [Fintype.sum_prod_type]

end MulLeft

section MulRight

variable [Bialgebra R A] [Module.Finite R A] [Module.Free R A]
variable {L : Type*} [CommRing L] [Algebra R L]
variable {ι : Type*} [Fintype ι] (b : Module.Basis ι R A)

theorem repr_mul_eq (a a' : A) (i : ι) :
    b.repr (a * a') i = ∑ x : ι × ι, b.repr (b x.1 * b x.2) i * (b.repr a x.1 * b.repr a' x.2) := by
  have hmul : a * a' = ∑ x : ι × ι, (b.repr a x.1 * b.repr a' x.2) • (b x.1 * b x.2) := by
    conv_lhs => rw [← b.sum_repr a, ← b.sum_repr a']
    rw [Finset.sum_mul_sum, Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => ?_
    rw [smul_mul_smul_comm]
  have h := congrArg (b.coord i) hmul
  rw [map_sum] at h
  simp_rw [map_smul, Module.Basis.coord_apply, smul_eq_mul] at h
  rw [h]
  refine Finset.sum_congr rfl fun x _ => ?_
  ring

theorem comul_coordDual (i : ι) :
    Coalgebra.comul (R := R) (CartierDual.ofDual R A (b.coord i)) =
      ∑ x : ι × ι, (b.repr (b x.1 * b x.2) i • CartierDual.ofDual R A (b.coord x.1)) ⊗ₜ[R]
        CartierDual.ofDual R A (b.coord x.2) := by
  apply CartierDual.tmul_eq_of_pairing_eq
  intro a a'
  rw [CartierDual.comul_pairing, CartierDual.ofDual_apply, Module.Basis.coord_apply, repr_mul_eq b a a' i,
    map_sum, map_sum, LinearMap.sum_apply]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [TensorProduct.map_tmul, LinearEquiv.coe_toLinearMap, map_smul,
    CartierDual.toDual_ofDual, CartierDual.toDual_ofDual, TensorProduct.dualDistrib_apply, LinearMap.smul_apply,
    Module.Basis.coord_apply, Module.Basis.coord_apply, smul_eq_mul, mul_assoc]

theorem convMul_coordDual (ψ ψ' : WithConv (CartierDual R A →ₐ[R] L)) (i : ι) :
    (ψ * ψ') (CartierDual.ofDual R A (b.coord i)) =
      ∑ x : ι × ι, b.repr (b x.1 * b x.2) i •
        (ψ (CartierDual.ofDual R A (b.coord x.1)) * ψ' (CartierDual.ofDual R A (b.coord x.2))) := by
  rw [AlgHom.convMul_apply]

  erw [comul_coordDual b i]
  erw [map_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  erw [Algebra.TensorProduct.lift_tmul]
  rw [map_smul, smul_mul_assoc]

theorem mul_right (f : A →ₐ[R] L) (ψ ψ' : WithConv (CartierDual R A →ₐ[R] L)) :
    ∑ i, f (b i) * (ψ * ψ') (CartierDual.ofDual R A (b.coord i)) =
      (∑ i, f (b i) * ψ (CartierDual.ofDual R A (b.coord i))) *
        ∑ i, f (b i) * ψ' (CartierDual.ofDual R A (b.coord i)) := by
  calc ∑ i, f (b i) * (ψ * ψ') (CartierDual.ofDual R A (b.coord i))
      = ∑ i, ∑ x : ι × ι, b.repr (b x.1 * b x.2) i •
          (f (b i) * (ψ (CartierDual.ofDual R A (b.coord x.1)) * ψ' (CartierDual.ofDual R A (b.coord x.2)))) := by
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [convMul_coordDual b ψ ψ' i, Finset.mul_sum]
        refine Finset.sum_congr rfl fun x _ => ?_
        rw [mul_smul_comm]
    _ = ∑ x : ι × ι, ∑ i, b.repr (b x.1 * b x.2) i •
          (f (b i) * (ψ (CartierDual.ofDual R A (b.coord x.1)) * ψ' (CartierDual.ofDual R A (b.coord x.2)))) :=
        Finset.sum_comm
    _ = ∑ x : ι × ι, f (b x.1 * b x.2) *
          (ψ (CartierDual.ofDual R A (b.coord x.1)) * ψ' (CartierDual.ofDual R A (b.coord x.2))) := by
        refine Finset.sum_congr rfl fun x _ => ?_
        have hf : f (b x.1 * b x.2) = ∑ i, b.repr (b x.1 * b x.2) i • f (b i) := by
          conv_lhs => rw [← b.sum_repr (b x.1 * b x.2)]
          rw [map_sum]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [map_smul]
        rw [hf, Finset.sum_mul]
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [smul_mul_assoc]
    _ = ∑ j, ∑ k, f (b j) * ψ (CartierDual.ofDual R A (b.coord j)) *
          (f (b k) * ψ' (CartierDual.ofDual R A (b.coord k))) := by
        rw [Fintype.sum_prod_type]
        refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => ?_
        rw [map_mul]
        ring
    _ = (∑ i, f (b i) * ψ (CartierDual.ofDual R A (b.coord i))) *
          ∑ i, f (b i) * ψ' (CartierDual.ofDual R A (b.coord i)) := by
        rw [Finset.sum_mul_sum]

end MulRight

section Units

variable [Bialgebra R A] [Module.Finite R A] [Module.Free R A]
variable {L : Type*} [CommRing L] [Algebra R L]
variable {ι : Type*} [Fintype ι] (b : Module.Basis ι R A)

theorem unit_left (ψ : CartierDual R A →ₐ[R] L) :
    ∑ i, (1 : WithConv (A →ₐ[R] L)) (b i) * ψ (CartierDual.ofDual R A (b.coord i)) = 1 := by
  have hterm : ∀ i, (1 : WithConv (A →ₐ[R] L)) (b i) * ψ (CartierDual.ofDual R A (b.coord i)) =
      ψ (Coalgebra.counit (R := R) (b i) • CartierDual.ofDual R A (b.coord i)) := by
    intro i
    rw [AlgHom.convOne_apply, map_smul, Algebra.smul_def]
  simp_rw [hterm]
  rw [← map_sum]
  have hsum : ∑ i, Coalgebra.counit (R := R) (b i) • CartierDual.ofDual R A (b.coord i) =
      CartierDual.ofDual R A (Coalgebra.counit (R := R) (A := A)) := by
    conv_rhs => rw [← b.sum_dual_apply_smul_coord (Coalgebra.counit (R := R) (A := A))]
    rw [map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_smul]
  rw [hsum, ← CartierDual.one_def, map_one]

theorem unit_right (f : A →ₐ[R] L) :
    ∑ i, f (b i) * (1 : WithConv (CartierDual R A →ₐ[R] L)) (CartierDual.ofDual R A (b.coord i)) = 1 := by
  have hterm : ∀ i, f (b i) * (1 : WithConv (CartierDual R A →ₐ[R] L)) (CartierDual.ofDual R A (b.coord i)) =
      f (b.repr 1 i • b i) := by
    intro i
    rw [AlgHom.convOne_apply]
    erw [CartierDual.counit_apply]
    rw [CartierDual.ofDual_apply, Module.Basis.coord_apply, map_smul, Algebra.smul_def, mul_comm]
  simp_rw [hterm]
  rw [← map_sum, b.sum_repr, map_one]

theorem torsion [DecidableEq ι] (f : WithConv (A →ₐ[R] L)) (ψ : CartierDual R A →ₐ[R] L) (n : ℕ) :
    ∑ i, (f ^ n) (b i) * ψ (CartierDual.ofDual R A (b.coord i)) =
      (∑ i, f (b i) * ψ (CartierDual.ofDual R A (b.coord i))) ^ n := by
  induction n with
  | zero =>
    rw [pow_zero, pow_zero]
    exact unit_left b ψ
  | succ n ih =>
    rw [pow_succ, pow_succ, mul_left b (f ^ n) f ψ, ih]

end Units

end CartierPairingLaws

theorem solution
    {R : Type*} [CommRing R] {A : Type*} [CommRing A] [HopfAlgebra R A]
    [Module.Finite R A] [Module.Free R A]
    {ι : Type*} [Fintype ι] (b : Module.Basis ι R A)
    (L : Type*) [CommRing L] [Algebra R L] :

    (∀ {ι' : Type*} [Fintype ι'] (b' : Module.Basis ι' R A)
        (f : A →ₗ[R] L) (Ψ : Module.Dual R A →ₗ[R] L),
        ∑ i, f (b i) * Ψ (b.coord i) = ∑ j, f (b' j) * Ψ (b'.coord j)) ∧

    (∀ {L' : Type*} [CommRing L'] [Algebra R L'] (φ : L →ₐ[R] L')
        (f : A →ₗ[R] L) (Ψ : Module.Dual R A →ₗ[R] L),
        φ (∑ i, f (b i) * Ψ (b.coord i)) = ∑ i, φ (f (b i)) * φ (Ψ (b.coord i))) ∧

    (∀ {A' : Type*} [AddCommGroup A'] [Module R A'] {ι' : Type*} [Fintype ι'] (b' : Module.Basis ι' R A')
        (t : A' →ₗ[R] A) (_ : Function.Surjective t) (N : A' →ₗ[R] A')
        (u : Module.Dual R A' →ₗ[R] Module.Dual R A) (_ : ∀ (φ' : Module.Dual R A') (a' : A'), u φ' (t a') = φ' (N a'))
        (f : A →ₗ[R] L) (F : A' →ₗ[R] L) (_ : ∀ a' : A', F (N a') = f (t a'))
        (Ψ : Module.Dual R A →ₗ[R] L),
        ∑ k, F (b' k) * Ψ (u (b'.coord k)) = ∑ i, f (b i) * Ψ (b.coord i)) ∧

    (∀ (f g : WithConv (A →ₐ[R] L)) (ψ : CartierDual R A →ₐ[R] L),
        ∑ i, (f * g) (b i) * ψ (CartierDual.ofDual R A (b.coord i)) =
          (∑ i, f (b i) * ψ (CartierDual.ofDual R A (b.coord i))) *
            ∑ i, g (b i) * ψ (CartierDual.ofDual R A (b.coord i))) ∧

    (∀ (f : A →ₐ[R] L) (ψ ψ' : WithConv (CartierDual R A →ₐ[R] L)),
        ∑ i, f (b i) * (ψ * ψ') (CartierDual.ofDual R A (b.coord i)) =
          (∑ i, f (b i) * ψ (CartierDual.ofDual R A (b.coord i))) *
            ∑ i, f (b i) * ψ' (CartierDual.ofDual R A (b.coord i))) ∧

    (∀ ψ : CartierDual R A →ₐ[R] L,
        ∑ i, (1 : WithConv (A →ₐ[R] L)) (b i) * ψ (CartierDual.ofDual R A (b.coord i)) = 1) ∧
    (∀ f : A →ₐ[R] L,
        ∑ i, f (b i) * (1 : WithConv (CartierDual R A →ₐ[R] L)) (CartierDual.ofDual R A (b.coord i)) = 1) ∧

    (∀ (f : WithConv (A →ₐ[R] L)) (ψ : CartierDual R A →ₐ[R] L) (n : ℕ),
        ∑ i, (f ^ n) (b i) * ψ (CartierDual.ofDual R A (b.coord i)) =
          (∑ i, f (b i) * ψ (CartierDual.ofDual R A (b.coord i))) ^ n) := by
  classical
  refine ⟨fun {ι'} _ b' f Ψ => CartierPairingLaws.indep b b' f Ψ,
    fun {L'} _ _ φ f Ψ => CartierPairingLaws.natural b φ f Ψ,
    fun {A'} _ _ {ι'} _ b' t ht N u hu f F hF Ψ => CartierPairingLaws.transpose b b' t ht N u hu f F hF Ψ,
    fun f g ψ => CartierPairingLaws.mul_left b f g ψ,
    fun f ψ ψ' => CartierPairingLaws.mul_right b f ψ ψ',
    fun ψ => CartierPairingLaws.unit_left b ψ,
    fun f => CartierPairingLaws.unit_right b f,
    fun f ψ n => CartierPairingLaws.torsion b f ψ n⟩
