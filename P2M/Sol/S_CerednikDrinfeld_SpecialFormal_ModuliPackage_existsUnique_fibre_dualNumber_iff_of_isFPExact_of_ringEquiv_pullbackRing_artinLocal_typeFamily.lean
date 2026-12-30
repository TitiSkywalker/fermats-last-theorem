module
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.ExteriorPower
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.Cochain
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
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
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
public import Mathlib.Analysis.Normed.Algebra.TrivSqZeroExt
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Young.SemistandardTableau
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.RegularExpressions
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Convex.ConvexSpace.AffineMap
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.FreeGroup.IsFreeGroup
import Mathlib.GroupTheory.GroupExtension.Defs
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.Perm.Centralizer
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
public import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.AddContent
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Jordan
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.ProbabilityMassFunction.Basic
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Binomial
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.SetTheory.Descriptive.Tree
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Basic
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basic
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
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Convenient.ContinuousMapGeneratedBy
import Mathlib.Topology.Hom.Open
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Hom.Esakia
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Definitions.Def_CerednikDrinfeld_ModuliPackageDescent
public import Definitions.Def_CerednikDrinfeld_ModuliPackageDeformation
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
namespace P2MW.S_CerednikDrinfeld_SpecialFormal_ModuliPackage_existsUnique_fibre_dualNumber_iff_of_isFPExact_of_ringEquiv_pullbackRing_artinLocal_typeFamily

set_option autoImplicit false

open CerednikDrinfeld.SpecialFormal CerednikDrinfeld.SpecialFormal.ModuliPackage

universe u

namespace FibreDictAuxU
open CerednikDrinfeld.SpecialFormal CerednikDrinfeld.SpecialFormal.ModuliPackage

variable {p : ℕ} {O : Type} [CommRing O]
  (Fobj : ∀ (B : Type) [CommRing B] (ψ : O →+* B), IsNilpotent (p : B) → Type u)
  (Fmap : ∀ {B B' : Type} [CommRing B] [CommRing B'] {ψ : O →+* B} {ψ' : O →+* B'}
    (hB : IsNilpotent (p : B)) (hB' : IsNilpotent (p : B')) (f : B →+* B'),
    f.comp ψ = ψ' → Fobj B ψ hB → Fobj B' ψ' hB')

theorem map_congr {R S : Type} [CommRing R] [CommRing S] {ψR : O →+* R} {ψS : O →+* S}
    (hR : IsNilpotent (p : R)) (hS : IsNilpotent (p : S)) (g g' : R →+* S) (hg : g.comp ψR = ψS) (hg' : g'.comp ψR = ψS)
    (h : g = g') (z : Fobj R ψR hR) : Fmap hR hS g hg z = Fmap hR hS g' hg' z := by
  subst h; rfl

theorem map_map
    (Fmap_comp : ∀ {B B' B'' : Type} [CommRing B] [CommRing B'] [CommRing B'']
      {ψ : O →+* B} {ψ' : O →+* B'} {ψ'' : O →+* B''}
      (hB : IsNilpotent (p : B)) (hB' : IsNilpotent (p : B')) (hB'' : IsNilpotent (p : B''))
      (g : B' →+* B'') (f : B →+* B') (hf : f.comp ψ = ψ') (hg : g.comp ψ' = ψ'') (x : Fobj B ψ hB),
      Fmap hB hB'' (g.comp f) (by rw [RingHom.comp_assoc, hf, hg]) x = Fmap hB' hB'' g hg (Fmap hB hB' f hf x))
    {R S T : Type} [CommRing R] [CommRing S] [CommRing T] {ψR : O →+* R} {ψS : O →+* S} {ψT : O →+* T}
    (hR : IsNilpotent (p : R)) (hS : IsNilpotent (p : S)) (hT : IsNilpotent (p : T))
    (f : R →+* S) (g : S →+* T) (g' : R →+* T) (hf : f.comp ψR = ψS) (hg : g.comp ψS = ψT) (hg' : g'.comp ψR = ψT)
    (h : g.comp f = g') (z : Fobj R ψR hR) : Fmap hS hT g hg (Fmap hR hS f hf z) = Fmap hR hT g' hg' z := by
  rw [← Fmap_comp hR hS hT g f hf hg z]
  exact map_congr Fobj Fmap hR hT _ _ _ _ h z

theorem map_symm_map
    (Fmap_id : ∀ {B : Type} [CommRing B] {ψ : O →+* B} (hB : IsNilpotent (p : B)) (x : Fobj B ψ hB),
      Fmap hB hB (RingHom.id B) (RingHom.id_comp ψ) x = x)
    (Fmap_comp : ∀ {B B' B'' : Type} [CommRing B] [CommRing B'] [CommRing B'']
      {ψ : O →+* B} {ψ' : O →+* B'} {ψ'' : O →+* B''}
      (hB : IsNilpotent (p : B)) (hB' : IsNilpotent (p : B')) (hB'' : IsNilpotent (p : B''))
      (g : B' →+* B'') (f : B →+* B') (hf : f.comp ψ = ψ') (hg : g.comp ψ' = ψ'') (x : Fobj B ψ hB),
      Fmap hB hB'' (g.comp f) (by rw [RingHom.comp_assoc, hf, hg]) x = Fmap hB' hB'' g hg (Fmap hB hB' f hf x))
    {R S : Type} [CommRing R] [CommRing S] {ψR : O →+* R} {ψS : O →+* S}
    (hR : IsNilpotent (p : R)) (hS : IsNilpotent (p : S)) (e : R ≃+* S) (he : e.toRingHom.comp ψR = ψS)
    (he' : e.symm.toRingHom.comp ψS = ψR) (w : Fobj S ψS hS) :
    Fmap hR hS e.toRingHom he (Fmap hS hR e.symm.toRingHom he' w) = w := by
  rw [← Fmap_comp hS hR hS e.toRingHom e.symm.toRingHom he' he w]
  have : ∀ (g : S →+* S) (hg : g.comp ψS = ψS), g = RingHom.id S → Fmap hS hS g hg w = w := by
    intro g hg h; subst h; exact Fmap_id hS w
  exact this _ _ (RingHom.ext fun v => e.apply_symm_apply v)

end FibreDictAuxU

namespace FibreDictAux2U

theorem moduleFinite_dualNumber (k : Type) [Field k] : Module.Finite k (DualNumber k) := by
  classical
  refine Module.finite_def.mpr ⟨{1, DualNumber.eps}, ?_⟩
  rw [eq_top_iff]
  rintro x -
  have hx : x = x.fst • (1 : DualNumber k) + x.snd • (DualNumber.eps : DualNumber k) := by
    ext <;> simp
  rw [hx]
  exact Submodule.add_mem _ (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
    (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))

theorem isLocalRing_dualNumber (k : Type) [Field k] : IsLocalRing (DualNumber k) := by
  refine IsLocalRing.of_isUnit_or_isUnit_one_sub_self fun a => ?_
  by_cases h : a.fst = 0
  · right
    rw [TrivSqZeroExt.isUnit_iff_isUnit_fst]
    simp [h]
  · left
    rw [TrivSqZeroExt.isUnit_iff_isUnit_fst]
    exact isUnit_iff_ne_zero.mpr h

theorem isArtinianRing_dualNumber (k : Type) [Field k] : IsArtinianRing (DualNumber k) :=
  haveI := moduleFinite_dualNumber k
  IsArtinianRing.of_finite k (DualNumber k)

end FibreDictAux2U

set_option maxHeartbeats 1600000 in
theorem solution
    (p : ℕ) [Fact p.Prime] {O : Type} [CommRing O]
    (Fobj : ∀ (B : Type) [CommRing B] (ψ : O →+* B), IsNilpotent (p : B) → Type u)
    (Fmap : ∀ {B B' : Type} [CommRing B] [CommRing B'] {ψ : O →+* B} {ψ' : O →+* B'}
      (hB : IsNilpotent (p : B)) (hB' : IsNilpotent (p : B')) (f : B →+* B'),
      f.comp ψ = ψ' → Fobj B ψ hB → Fobj B' ψ' hB')
    (Fmap_id : ∀ {B : Type} [CommRing B] {ψ : O →+* B} (hB : IsNilpotent (p : B)) (x : Fobj B ψ hB),
      Fmap hB hB (RingHom.id B) (RingHom.id_comp ψ) x = x)
    (Fmap_comp : ∀ {B B' B'' : Type} [CommRing B] [CommRing B'] [CommRing B'']
      {ψ : O →+* B} {ψ' : O →+* B'} {ψ'' : O →+* B''}
      (hB : IsNilpotent (p : B)) (hB' : IsNilpotent (p : B')) (hB'' : IsNilpotent (p : B''))
      (g : B' →+* B'') (f : B →+* B') (hf : f.comp ψ = ψ') (hg : g.comp ψ' = ψ'') (x : Fobj B ψ hB),
      Fmap hB hB'' (g.comp f) (by rw [RingHom.comp_assoc, hf, hg]) x = Fmap hB' hB'' g hg (Fmap hB hB' f hf x))

    (hF : ∀ (B B' B'' : Type) [CommRing B] [CommRing B'] [CommRing B'']
      [IsLocalRing B] [IsLocalRing B'] [IsLocalRing B''] [IsArtinianRing B] [IsArtinianRing B'] [IsArtinianRing B'']
      (ψ : O →+* B) (ψ' : O →+* B') (ψ'' : O →+* B'')
      (hB : IsNilpotent (p : B)) (hB' : IsNilpotent (p : B')) (hB'' : IsNilpotent (p : B''))
      (φ' : B' →+* B) (φ'' : B'' →+* B) (hφ' : φ'.comp ψ' = ψ) (hφ'' : φ''.comp ψ'' = ψ)
      (_ : Function.Surjective φ') (_ : Function.Surjective φ'')
      (_ : IsNilpotent (RingHom.ker φ')) (_ : IsNilpotent (RingHom.ker φ''))
      (hP : IsNilpotent (p : pullbackRing φ' φ'')),
      ∀ (x' : Fobj B' ψ' hB') (x'' : Fobj B'' ψ'' hB''),
        Fmap hB' hB φ' hφ' x' = Fmap hB'' hB φ'' hφ'' x'' →
        ∃! z : Fobj (pullbackRing φ' φ'') (pullbackStr φ' φ'' ψ' ψ'' (hφ'.trans hφ''.symm)) hP,
          Fmap hP hB' (pullbackFst φ' φ'') (pullbackFst_comp_pullbackStr φ' φ'' ψ' ψ'' _) z = x' ∧
          Fmap hP hB'' (pullbackSnd φ' φ'') (pullbackSnd_comp_pullbackStr φ' φ'' ψ' ψ'' _) z = x'')
    (k : Type) [Field k]
    {B B' : Type} [CommRing B] [CommRing B'] [IsLocalRing B'] [IsArtinianRing B'] [IsLocalRing B] [IsArtinianRing B]
    (ψ' : O →+* B') (hB' : IsNilpotent (p : B'))
    (φ : B' →+* B) (hφ : Function.Surjective φ) (hφnil : IsNilpotent (RingHom.ker φ)) (hB : IsNilpotent (p : B))
    (ρ' : B' →+* k) (hρ' : Function.Surjective ρ') (hρ'nil : IsNilpotent (RingHom.ker ρ'))
    (hk : IsNilpotent (p : k)) (hkε : IsNilpotent (p : DualNumber k))

    (hfst : ((TrivSqZeroExt.fstHom k k k).toRingHom).comp ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) = ρ'.comp ψ')
    (hP : IsNilpotent (p : pullbackRing ρ' (TrivSqZeroExt.fstHom k k k).toRingHom))
    (hQ : IsNilpotent (p : pullbackRing φ φ))

    (e : pullbackRing φ φ ≃+* pullbackRing ρ' (TrivSqZeroExt.fstHom k k k).toRingHom)
    (he₁ : (pullbackFst ρ' (TrivSqZeroExt.fstHom k k k).toRingHom).comp e.toRingHom = pullbackFst φ φ)
    (heStr : e.toRingHom.comp (pullbackStr φ φ ψ' ψ' rfl) =
      pullbackStr ρ' (TrivSqZeroExt.fstHom k k k).toRingHom ψ' ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) hfst.symm)
    (hsnd : ((pullbackSnd φ φ).comp e.symm.toRingHom).comp
      (pullbackStr ρ' (TrivSqZeroExt.fstHom k k k).toRingHom ψ' ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) hfst.symm) = ψ')
    (x₀' : Fobj B' ψ' hB') :
    let P := pullbackRing ρ' (TrivSqZeroExt.fstHom k k k).toRingHom
    let ψP := pullbackStr ρ' (TrivSqZeroExt.fstHom k k k).toRingHom ψ' ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) hfst.symm
    let x := Fmap hB' hB φ rfl x₀'
    let xbar := Fmap hB' hk ρ' rfl x₀'
    let Rel : Fobj B' ψ' hB' → Fobj (DualNumber k) ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) hkε → Prop :=
      fun x' τ => ∃ w : Fobj P ψP hP,
        Fmap hP hB' (pullbackFst ρ' (TrivSqZeroExt.fstHom k k k).toRingHom)
          (pullbackFst_comp_pullbackStr ρ' _ ψ' _ hfst.symm) w = x₀' ∧
        Fmap hP hB' ((pullbackSnd φ φ).comp e.symm.toRingHom) hsnd w = x' ∧
        Fmap hP hkε (pullbackSnd ρ' (TrivSqZeroExt.fstHom k k k).toRingHom)
          (pullbackSnd_comp_pullbackStr ρ' _ ψ' _ hfst.symm) w = τ
    (∀ x' : Fobj B' ψ' hB', Fmap hB' hB φ rfl x' = x →
        ∃! τ : Fobj (DualNumber k) ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) hkε,
          Fmap hkε hk (TrivSqZeroExt.fstHom k k k).toRingHom hfst τ = xbar ∧ Rel x' τ) ∧
    (∀ τ : Fobj (DualNumber k) ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) hkε,
        Fmap hkε hk (TrivSqZeroExt.fstHom k k k).toRingHom hfst τ = xbar →
        ∃! x' : Fobj B' ψ' hB', Fmap hB' hB φ rfl x' = x ∧ Rel x' τ) := by
  intro P ψP x xbar Rel
  dsimp only [P, ψP, x, xbar, Rel]
  clear Rel xbar x ψP
  classical

  have cfstQ : (pullbackFst φ φ).comp (pullbackStr φ φ ψ' ψ' rfl) = ψ' := pullbackFst_comp_pullbackStr φ φ ψ' ψ' rfl
  have csndQ : (pullbackSnd φ φ).comp (pullbackStr φ φ ψ' ψ' rfl) = ψ' := pullbackSnd_comp_pullbackStr φ φ ψ' ψ' rfl
  have cfstP : (pullbackFst ρ' (TrivSqZeroExt.fstHom k k k).toRingHom).comp (pullbackStr ρ' (TrivSqZeroExt.fstHom k k k).toRingHom ψ' ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) hfst.symm) = ψ' := pullbackFst_comp_pullbackStr ρ' (TrivSqZeroExt.fstHom k k k).toRingHom ψ' ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) hfst.symm
  have csndP : (pullbackSnd ρ' (TrivSqZeroExt.fstHom k k k).toRingHom).comp (pullbackStr ρ' (TrivSqZeroExt.fstHom k k k).toRingHom ψ' ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) hfst.symm) = ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) := pullbackSnd_comp_pullbackStr ρ' (TrivSqZeroExt.fstHom k k k).toRingHom ψ' ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) hfst.symm
  have cesymm : e.symm.toRingHom.comp (pullbackStr ρ' (TrivSqZeroExt.fstHom k k k).toRingHom ψ' ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) hfst.symm) = (pullbackStr φ φ ψ' ψ' rfl) := by
    rw [← heStr]
    exact RingHom.ext fun o => e.symm_apply_apply _
  have eq1 : ((TrivSqZeroExt.fstHom k k k).toRingHom).comp (pullbackSnd ρ' (TrivSqZeroExt.fstHom k k k).toRingHom) = ρ'.comp (pullbackFst ρ' (TrivSqZeroExt.fstHom k k k).toRingHom) := RingHom.ext fun w => w.2.symm
  have eq2 : φ.comp (pullbackSnd φ φ) = φ.comp (pullbackFst φ φ) := RingHom.ext fun w => w.2.symm
  have eq3 : (pullbackFst φ φ).comp e.symm.toRingHom = pullbackFst ρ' (TrivSqZeroExt.fstHom k k k).toRingHom := by
    refine RingHom.ext fun w => ?_
    have h : (pullbackFst ρ' (TrivSqZeroExt.fstHom k k k).toRingHom).comp e.toRingHom (e.symm w) = pullbackFst φ φ (e.symm w) := RingHom.congr_fun he₁ (e.symm w)
    have h2 : e.toRingHom (e.symm w) = w := e.apply_symm_apply w
    rw [RingHom.comp_apply, h2] at h
    exact h.symm
  have eq4 : ((pullbackSnd φ φ).comp e.symm.toRingHom).comp e.toRingHom = pullbackSnd φ φ := by
    refine RingHom.ext fun w => ?_
    show pullbackSnd φ φ (e.symm (e w)) = pullbackSnd φ φ w
    rw [e.symm_apply_apply]
  have EQ : φ.comp ((pullbackSnd φ φ).comp e.symm.toRingHom) = φ.comp (pullbackFst ρ' (TrivSqZeroExt.fstHom k k k).toRingHom) := by
    rw [← RingHom.comp_assoc, eq2, RingHom.comp_assoc, eq3]

  have hπsurj : Function.Surjective (TrivSqZeroExt.fstHom k k k).toRingHom := fun a => ⟨TrivSqZeroExt.inl a, by simp⟩
  have hπnil : IsNilpotent (RingHom.ker (TrivSqZeroExt.fstHom k k k).toRingHom) := by
    have hsq : RingHom.ker (TrivSqZeroExt.fstHom k k k).toRingHom * RingHom.ker (TrivSqZeroExt.fstHom k k k).toRingHom = 0 := by
      rw [Ideal.zero_eq_bot, eq_bot_iff, Ideal.mul_le]
      intro a ha b hb
      rw [RingHom.mem_ker] at ha hb
      rw [Submodule.mem_bot]
      apply TrivSqZeroExt.ext
      · rw [TrivSqZeroExt.fst_mul, show a.fst = 0 from ha, zero_mul, TrivSqZeroExt.fst_zero]
      · rw [TrivSqZeroExt.snd_mul, show a.fst = 0 from ha, show b.fst = 0 from hb, TrivSqZeroExt.snd_zero]
        simp
    exact ⟨2, by rw [Submodule.pow_succ, Submodule.pow_one]; exact hsq⟩

  have FPQ := hF B B' B' (φ.comp ψ') ψ' ψ' hB hB' hB' φ φ rfl rfl hφ hφ hφnil hφnil hQ
  haveI : IsLocalRing (DualNumber k) := FibreDictAux2U.isLocalRing_dualNumber k
  haveI : IsArtinianRing (DualNumber k) := FibreDictAux2U.isArtinianRing_dualNumber k
  haveI : IsArtinianRing k := inferInstance
  have FPP := hF k B' (DualNumber k) (ρ'.comp ψ') ψ' ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) hk hB' hkε ρ' (TrivSqZeroExt.fstHom k k k).toRingHom rfl hfst hρ' hπsurj hρ'nil hπnil hP

  have ΦΦi : ∀ w : Fobj (pullbackRing ρ' (TrivSqZeroExt.fstHom k k k).toRingHom) (pullbackStr ρ' (TrivSqZeroExt.fstHom k k k).toRingHom ψ' ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) hfst.symm) hP,
      Fmap hQ hP e.toRingHom heStr (Fmap hP hQ e.symm.toRingHom cesymm w) = w :=
    fun w => FibreDictAuxU.map_symm_map Fobj Fmap Fmap_id Fmap_comp hQ hP e heStr cesymm w
  have Φ_fst : ∀ z : Fobj (pullbackRing φ φ) (pullbackStr φ φ ψ' ψ' rfl) hQ,
      Fmap hP hB' (pullbackFst ρ' (TrivSqZeroExt.fstHom k k k).toRingHom) cfstP (Fmap hQ hP e.toRingHom heStr z) = Fmap hQ hB' (pullbackFst φ φ) cfstQ z :=
    fun z => FibreDictAuxU.map_map Fobj Fmap Fmap_comp hQ hP hB' e.toRingHom (pullbackFst ρ' (TrivSqZeroExt.fstHom k k k).toRingHom) (pullbackFst φ φ) heStr cfstP cfstQ he₁ z
  have Φ_snd : ∀ z : Fobj (pullbackRing φ φ) (pullbackStr φ φ ψ' ψ' rfl) hQ,
      Fmap hP hB' ((pullbackSnd φ φ).comp e.symm.toRingHom) hsnd (Fmap hQ hP e.toRingHom heStr z) =
        Fmap hQ hB' (pullbackSnd φ φ) csndQ z :=
    fun z => FibreDictAuxU.map_map Fobj Fmap Fmap_comp hQ hP hB' e.toRingHom ((pullbackSnd φ φ).comp e.symm.toRingHom) (pullbackSnd φ φ)
      heStr hsnd csndQ eq4 z
  have hπsnd : ∀ w : Fobj (pullbackRing ρ' (TrivSqZeroExt.fstHom k k k).toRingHom) (pullbackStr ρ' (TrivSqZeroExt.fstHom k k k).toRingHom ψ' ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) hfst.symm) hP, Fmap hP hB' (pullbackFst ρ' (TrivSqZeroExt.fstHom k k k).toRingHom) cfstP w = x₀' →
      Fmap hkε hk (TrivSqZeroExt.fstHom k k k).toRingHom hfst (Fmap hP hkε (pullbackSnd ρ' (TrivSqZeroExt.fstHom k k k).toRingHom) csndP w) = Fmap hB' hk ρ' rfl x₀' := by
    intro w hw
    rw [← hw, FibreDictAuxU.map_map Fobj Fmap Fmap_comp hP hB' hk (pullbackFst ρ' (TrivSqZeroExt.fstHom k k k).toRingHom) ρ' (ρ'.comp (pullbackFst ρ' (TrivSqZeroExt.fstHom k k k).toRingHom)) cfstP rfl
      (by rw [RingHom.comp_assoc, cfstP]) rfl w]
    exact FibreDictAuxU.map_map Fobj Fmap Fmap_comp hP hkε hk (pullbackSnd ρ' (TrivSqZeroExt.fstHom k k k).toRingHom) (TrivSqZeroExt.fstHom k k k).toRingHom (ρ'.comp (pullbackFst ρ' (TrivSqZeroExt.fstHom k k k).toRingHom)) csndP hfst
      (by rw [RingHom.comp_assoc, cfstP]) eq1 w
  refine ⟨?_, ?_⟩
  ·
    intro x' hx'
    obtain ⟨z, ⟨hz1, hz2⟩, hzu⟩ := FPQ x₀' x' hx'.symm
    refine ⟨Fmap hP hkε (pullbackSnd ρ' (TrivSqZeroExt.fstHom k k k).toRingHom) csndP (Fmap hQ hP e.toRingHom heStr z),
      ⟨hπsnd _ (by rw [Φ_fst, hz1]), ?_⟩, ?_⟩
    · exact ⟨Fmap hQ hP e.toRingHom heStr z, by rw [Φ_fst, hz1], by rw [Φ_snd, hz2], rfl⟩
    · rintro τ' ⟨-, w', hw'1, hw'2, hw'3⟩
      have hz' : Fmap hP hQ e.symm.toRingHom cesymm w' = z := by
        apply hzu
        refine ⟨?_, ?_⟩
        · rw [← Φ_fst (Fmap hP hQ e.symm.toRingHom cesymm w'), ΦΦi]; exact hw'1
        · rw [← Φ_snd (Fmap hP hQ e.symm.toRingHom cesymm w'), ΦΦi]; exact hw'2
      rw [← hw'3, ← ΦΦi w', hz']
  ·
    intro τ hτ
    obtain ⟨w, ⟨hw1, hw2⟩, hwu⟩ := FPP x₀' τ hτ.symm
    refine ⟨Fmap hP hB' ((pullbackSnd φ φ).comp e.symm.toRingHom) hsnd w, ⟨?_, ⟨w, hw1, rfl, hw2⟩⟩, ?_⟩
    · rw [← hw1, FibreDictAuxU.map_map Fobj Fmap Fmap_comp hP hB' hB (pullbackFst ρ' (TrivSqZeroExt.fstHom k k k).toRingHom) φ (φ.comp (pullbackFst ρ' (TrivSqZeroExt.fstHom k k k).toRingHom)) cfstP rfl
        (by rw [RingHom.comp_assoc, cfstP]) rfl w]
      exact FibreDictAuxU.map_map Fobj Fmap Fmap_comp hP hB' hB ((pullbackSnd φ φ).comp e.symm.toRingHom) φ (φ.comp (pullbackFst ρ' (TrivSqZeroExt.fstHom k k k).toRingHom))
        hsnd rfl (by rw [RingHom.comp_assoc, cfstP]) EQ w
    · rintro x'' ⟨-, w'', hw''1, hw''2, hw''3⟩
      have : w'' = w := hwu w'' ⟨hw''1, hw''3⟩
      rw [← hw''2, this]
