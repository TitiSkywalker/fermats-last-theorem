module
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.BrauerGroup.Defs
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.BialgCat.Basic
import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.ModuleCat.Ext.Finite
import Mathlib.Algebra.Category.ModuleCat.ExteriorPower
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.GroupWithZero.Shrink
import Mathlib.Algebra.Lie.Cochain
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Young.SemistandardTableau
import Mathlib.Computability.Language
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.PEquiv
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.CardinalEmb
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.Geometry.Convex.ConvexSpace.AffineMap
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.GroupExtension.Defs
import Mathlib.GroupTheory.Perm.Centralizer
import Mathlib.GroupTheory.PushoutI
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.Basis.MulOpposite
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.DirectSum.Basis
import Mathlib.LinearAlgebra.ExteriorPower.Basis
import Mathlib.LinearAlgebra.FreeModule.ModN
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Multilinear.FiniteDimensional
import Mathlib.LinearAlgebra.PiTensorProduct.Finite
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basis
import Mathlib.LinearAlgebra.TensorAlgebra.Basis
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.AddContent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.ModelTheory.ElementaryMaps
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.FunctionField
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.Units.DirichletTheorem
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Nucleus
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.Probability.ProbabilityMassFunction.Basic
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.RingTheory.Bialgebra.Quotient
import Mathlib.RingTheory.Bialgebra.SymmetricAlgebra
import Mathlib.RingTheory.Coalgebra.MulOpposite
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Etale.Finite
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Finiteness.Lattice
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.Grassmannian
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Regular.Free
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
import Mathlib.RingTheory.WittVector.Isocrystal
import Mathlib.SetTheory.Ordinal.Notation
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.Profinite.Nobeling.Induction
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Convenient.ContinuousMapGeneratedBy
import Mathlib.Topology.Hom.Open
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Hom.Esakia
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Time.DateTime.Timestamp
import Mathlib
import Definitions.Def_HopfAlgebra_CartierDual
public import Definitions.Def_HopfAlgebra_CartierDualMap
import Definitions.Def_HopfAlgebra_CartierDualInstances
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
namespace P2MW.S_HopfAlgebra_exists_cartierDualMap_id_eq_frobenius_conv_verschiebung_of_comp_eq_idempotent_of_cartierDualMap_pow_eq

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

open scoped TensorProduct

namespace IdInFV

theorem charP_of_nontrivial (p : ℕ) [Fact p.Prime] (A : Type) [CommRing A] [Algebra (ZMod p) A] [Nontrivial A] :
    CharP A p :=
  charP_of_injective_algebraMap (algebraMap (ZMod p) A).injective p

noncomputable def frobAlgHom (p : ℕ) [Fact p.Prime] (A : Type) [CommRing A] [Algebra (ZMod p) A] [Nontrivial A] :
    A →ₐ[ZMod p] A :=
  haveI := charP_of_nontrivial p A
  { frobenius A p with
    commutes' := fun r => by
      show (frobenius A p) (algebraMap (ZMod p) A r) = algebraMap (ZMod p) A r
      rw [frobenius_def, ← map_pow, ZMod.pow_card] }

theorem frobAlgHom_apply (p : ℕ) [Fact p.Prime] (A : Type) [CommRing A] [Algebra (ZMod p) A] [Nontrivial A] (x : A) :
    frobAlgHom p A x = x ^ p := rfl

theorem nontrivial_of_bialgebra (p : ℕ) [Fact p.Prime] (B : Type) [CommRing B] [Bialgebra (ZMod p) B] : Nontrivial B :=
  (Bialgebra.counitAlgHom (ZMod p) B : B →+* ZMod p).domain_nontrivial

theorem map_frob_frob_apply (p : ℕ) [Fact p.Prime] (B : Type) [CommRing B] [Bialgebra (ZMod p) B] [Nontrivial B]
    (z : B ⊗[ZMod p] B) :
    Algebra.TensorProduct.map (frobAlgHom p B) (frobAlgHom p B) z = z ^ p := by
  haveI : Nontrivial (B ⊗[ZMod p] B) :=
    (Algebra.TensorProduct.lmul' (ZMod p) (S := B)).toRingHom.domain_nontrivial
  haveI := charP_of_nontrivial p (B ⊗[ZMod p] B)
  induction z with
  | zero => rw [map_zero, zero_pow (Fact.out : p.Prime).ne_zero]
  | tmul a b => rw [Algebra.TensorProduct.map_tmul, frobAlgHom_apply, frobAlgHom_apply, Algebra.TensorProduct.tmul_pow]
  | add x y hx hy => rw [map_add, hx, hy, add_pow_char]

noncomputable def frobBialgHom (p : ℕ) [Fact p.Prime] (B : Type) [CommRing B] [Bialgebra (ZMod p) B] [Nontrivial B] :
    B →ₐc[ZMod p] B :=
  BialgHom.ofAlgHom (frobAlgHom p B)
    (by
      apply AlgHom.ext; intro x
      rw [AlgHom.comp_apply, frobAlgHom_apply, map_pow, ZMod.pow_card])
    (by
      apply AlgHom.ext; intro x
      rw [AlgHom.comp_apply, AlgHom.comp_apply, map_frob_frob_apply, frobAlgHom_apply, map_pow])

section Iterates

variable {R : Type} [CommRing R] {B : Type} [CommRing B] [Bialgebra R B]

def itR (u : B →ₐc[R] B) : ℕ → (B →ₐc[R] B)
  | 0 => BialgHom.id R B
  | n + 1 => (itR u n).comp u

def itL (w : B →ₐc[R] B) : ℕ → (B →ₐc[R] B)
  | 0 => BialgHom.id R B
  | n + 1 => w.comp (itL w n)

theorem itR_zero (u : B →ₐc[R] B) : itR u 0 = BialgHom.id R B := rfl
theorem itR_succ (u : B →ₐc[R] B) (n : ℕ) : itR u (n + 1) = (itR u n).comp u := rfl
theorem itL_succ (w : B →ₐc[R] B) (n : ℕ) : itL w (n + 1) = w.comp (itL w n) := rfl

variable [Module.Finite R B] [Module.Free R B]

theorem map_pow_eq (u : B →ₐc[R] B) (n : ℕ) :
    (CartierDual.map u : CartierDual R B →ₗ[R] CartierDual R B) ^ n =
      (CartierDual.map (itR u n) : CartierDual R B →ₗ[R] CartierDual R B) := by
  induction n with
  | zero =>
    rw [pow_zero, itR_zero, CartierDual.map_id]
    rfl
  | succ n ih =>
    rw [pow_succ', ih, itR_succ, CartierDual.map_comp]
    rfl

theorem itL_comp_itR_comp_eq (u ε w : B →ₐc[R] B) (hεu : ε.comp u = u.comp ε) (hwuε : w.comp (u.comp ε) = ε) (n : ℕ) :
    (itL w n).comp ((itR u n).comp ε) = ε := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [itL_succ, itR_succ]
    calc (w.comp (itL w n)).comp (((itR u n).comp u).comp ε)
        = (w.comp (itL w n)).comp (((itR u n).comp ε).comp u) := by
          rw [BialgHom.comp_assoc (itR u n) u ε, ← hεu, ← BialgHom.comp_assoc (itR u n) ε u]
      _ = (w.comp ((itL w n).comp ((itR u n).comp ε))).comp u := by
          rw [← BialgHom.comp_assoc, BialgHom.comp_assoc w]
      _ = ε := by rw [ih, BialgHom.comp_assoc, hεu, hwuε]

end Iterates

end IdInFV

open IdInFV in
theorem solution
    (p : ℕ) [Fact p.Prime]
    (B : Type) [CommRing B] [HopfAlgebra (ZMod p) B] [Coalgebra.IsCocomm (ZMod p) B]
    [Module.Finite (ZMod p) B] [Module.Free (ZMod p) B]
    (u ε w : B →ₐc[ZMod p] B)
    (hεε : ε.comp ε = ε) (hεu : ε.comp u = u.comp ε)
    (hεw : ε.comp w = w) (hwε : w.comp ε = w)
    (hwuε : w.comp (u.comp ε) = ε) (huεw : (u.comp ε).comp w = ε)
    (hFV : ∀ Fk : B →ₐc[ZMod p] B, (∀ x, Fk x = x ^ p) →
      ∀ FD : CartierDual (ZMod p) B →ₐ[ZMod p] CartierDual (ZMod p) B, (∀ ψ, FD ψ = ψ ^ p) →
      ∃ (n : ℕ) (a b : CartierDual (ZMod p) B →ₐc[ZMod p] CartierDual (ZMod p) B),
        (CartierDual.map u : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) B) ^ n =
          (WithConv.toConv ((FD : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) B) ∘ₗ
              (a : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) B)) *
            WithConv.toConv ((b : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) B) ∘ₗ
              (CartierDual.map Fk : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) B))).ofConv)
    (C : Type) [CommRing C] [HopfAlgebra (ZMod p) C] [Coalgebra.IsCocomm (ZMod p) C]
    [Module.Finite (ZMod p) C] [Module.Free (ZMod p) C]
    (q : B →ₐc[ZMod p] C) (i : C →ₐc[ZMod p] B)
    (hq : Function.Surjective q) (hqi : q.comp i = BialgHom.id (ZMod p) C) (hiq : i.comp q = ε) :
    ∀ Fk : C →ₐc[ZMod p] C, (∀ x, Fk x = x ^ p) →
      ∀ FD : CartierDual (ZMod p) C →ₐ[ZMod p] CartierDual (ZMod p) C, (∀ ψ, FD ψ = ψ ^ p) →
      ∃ (a b : CartierDual (ZMod p) C →ₐc[ZMod p] CartierDual (ZMod p) C),
        (CartierDual.map (BialgHom.id (ZMod p) C) :
            CartierDual (ZMod p) C →ₗ[ZMod p] CartierDual (ZMod p) C) =
          (WithConv.toConv ((FD : CartierDual (ZMod p) C →ₗ[ZMod p] CartierDual (ZMod p) C) ∘ₗ
              (a : CartierDual (ZMod p) C →ₗ[ZMod p] CartierDual (ZMod p) C)) *
            WithConv.toConv ((b : CartierDual (ZMod p) C →ₗ[ZMod p] CartierDual (ZMod p) C) ∘ₗ
              (CartierDual.map Fk : CartierDual (ZMod p) C →ₗ[ZMod p] CartierDual (ZMod p) C))).ofConv := by
  intro FkC hFkC FDC hFDC
  classical

  haveI : Nontrivial B := nontrivial_of_bialgebra p B
  haveI : Nontrivial (CartierDual (ZMod p) B) := nontrivial_of_bialgebra p (CartierDual (ZMod p) B)
  let FkB : B →ₐc[ZMod p] B := frobBialgHom p B
  have hFkB : ∀ x, FkB x = x ^ p := fun x => rfl
  let FDB : CartierDual (ZMod p) B →ₐ[ZMod p] CartierDual (ZMod p) B := frobAlgHom p (CartierDual (ZMod p) B)
  have hFDB : ∀ ψ, FDB ψ = ψ ^ p := fun ψ => rfl
  obtain ⟨n, a, b, hab⟩ := hFV FkB hFkB FDB hFDB

  set G : CartierDual (ZMod p) B →ₐc[ZMod p] CartierDual (ZMod p) C := (CartierDual.map i).comp (CartierDual.map ε) with hG
  set Hh : CartierDual (ZMod p) C →ₐc[ZMod p] CartierDual (ZMod p) B := (CartierDual.map (itL w n)).comp (CartierDual.map q) with hHh

  have hqε : q = q.comp ε := by rw [← hiq, ← BialgHom.comp_assoc, hqi, BialgHom.id_comp]
  have hεpow : ε = (itL w n).comp ((itR u n).comp ε) := (itL_comp_itR_comp_eq u ε w hεu hwuε n).symm
  have h1 : (CartierDual.map (BialgHom.id (ZMod p) C) : CartierDual (ZMod p) C →ₗ[ZMod p] CartierDual (ZMod p) C) =
      (G : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) C) ∘ₗ
        ((CartierDual.map u : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) B) ^ n) ∘ₗ
        (Hh : CartierDual (ZMod p) C →ₗ[ZMod p] CartierDual (ZMod p) B) := by
    have hb : CartierDual.map (BialgHom.id (ZMod p) C) = (G.comp (CartierDual.map (itR u n))).comp Hh := by
      rw [hG, hHh, ← hqi, CartierDual.map_comp]
      conv_lhs => rw [hqε, hεpow]
      rw [CartierDual.map_comp, CartierDual.map_comp, CartierDual.map_comp]
      simp only [BialgHom.comp_assoc]
    rw [hb, map_pow_eq]
    rfl

  have h2 : (G : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) C) ∘ₗ
        ((CartierDual.map u : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) B) ^ n) ∘ₗ
        (Hh : CartierDual (ZMod p) C →ₗ[ZMod p] CartierDual (ZMod p) B) =
      (WithConv.toConv ((G : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) C) ∘ₗ
          ((FDB : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) B) ∘ₗ
            (a : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) B)) ∘ₗ
          (Hh : CartierDual (ZMod p) C →ₗ[ZMod p] CartierDual (ZMod p) B)) *
        WithConv.toConv ((G : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) C) ∘ₗ
          ((b : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) B) ∘ₗ
            (CartierDual.map FkB : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) B)) ∘ₗ
          (Hh : CartierDual (ZMod p) C →ₗ[ZMod p] CartierDual (ZMod p) B))).ofConv := by
    rw [hab]
    have hH := @LinearMap.convMul_comp_coalgHom_distrib (ZMod p) (CartierDual (ZMod p) B)
      (CartierDual (ZMod p) C) (CartierDual (ZMod p) B) _ _ Algebra.toModule _ _ _ _ _ _ _ _
      (WithConv.toConv ((FDB : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) B) ∘ₗ
        (a : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) B)))
      (WithConv.toConv ((b : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) B) ∘ₗ
        (CartierDual.map FkB : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) B)))
      Hh.toCoalgHom
    have hGd := LinearMap.algHom_comp_convMul_distrib (G : CartierDual (ZMod p) B →ₐ[ZMod p] CartierDual (ZMod p) C)
      (WithConv.toConv (((FDB : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) B) ∘ₗ
        (a : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) B)) ∘ₗ
        (Hh : CartierDual (ZMod p) C →ₗ[ZMod p] CartierDual (ZMod p) B)))
      (WithConv.toConv (((b : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) B) ∘ₗ
        (CartierDual.map FkB : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) B)) ∘ₗ
        (Hh : CartierDual (ZMod p) C →ₗ[ZMod p] CartierDual (ZMod p) B)))
    rw [LinearMap.comp_assoc]
    erw [hH]
    erw [hGd]
    rfl

  have h3a : (G : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) C) ∘ₗ
        (FDB : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) B) =
      (FDC : CartierDual (ZMod p) C →ₗ[ZMod p] CartierDual (ZMod p) C) ∘ₗ
        (G : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) C) := by
    apply LinearMap.ext; intro ψ
    show G (FDB ψ) = FDC (G ψ)
    rw [hFDB, hFDC, map_pow]
  have hcommF : q.comp ((itL w n).comp FkB) = FkC.comp (q.comp (itL w n)) := by
    apply BialgHom.coe_algHom_injective
    apply AlgHom.ext; intro x
    show q ((itL w n) (FkB x)) = FkC (q ((itL w n) x))
    rw [hFkB, hFkC, map_pow, map_pow]
  have h3b : (CartierDual.map FkB : CartierDual (ZMod p) B →ₗ[ZMod p] CartierDual (ZMod p) B) ∘ₗ
        (Hh : CartierDual (ZMod p) C →ₗ[ZMod p] CartierDual (ZMod p) B) =
      (Hh : CartierDual (ZMod p) C →ₗ[ZMod p] CartierDual (ZMod p) B) ∘ₗ
        (CartierDual.map FkC : CartierDual (ZMod p) C →ₗ[ZMod p] CartierDual (ZMod p) C) := by
    have : (CartierDual.map FkB).comp Hh = Hh.comp (CartierDual.map FkC) := by
      rw [hHh, ← BialgHom.comp_assoc, ← CartierDual.map_comp, ← CartierDual.map_comp, hcommF, CartierDual.map_comp,
        CartierDual.map_comp, BialgHom.comp_assoc]
    exact congrArg (fun f : CartierDual (ZMod p) C →ₐc[ZMod p] CartierDual (ZMod p) B =>
      (f : CartierDual (ZMod p) C →ₗ[ZMod p] CartierDual (ZMod p) B)) this
  refine ⟨G.comp (a.comp Hh), G.comp (b.comp Hh), ?_⟩
  rw [h1, h2]
  congr 2
  ·
    refine congrArg WithConv.toConv ?_
    rw [← LinearMap.comp_assoc, ← LinearMap.comp_assoc, h3a, LinearMap.comp_assoc, LinearMap.comp_assoc]
    exact LinearMap.ext fun _ => rfl
  ·
    refine congrArg WithConv.toConv ?_
    rw [LinearMap.comp_assoc, h3b, ← LinearMap.comp_assoc, ← LinearMap.comp_assoc]
    exact LinearMap.ext fun _ => rfl
