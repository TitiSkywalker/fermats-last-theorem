module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.ExteriorPower
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.Cochain
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.Ring.StandardPart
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
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
public import Mathlib.Analysis.Normed.Algebra.TrivSqZeroExt
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.SemistandardTableau
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Convex.ConvexSpace.AffineMap
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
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
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.AddContent
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.ProbabilityMassFunction.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Descriptive.Tree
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.TopCat.Monoidal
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
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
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
namespace P2MW.S_CerednikDrinfeld_SpecialFormal_ModuliPackage_exists_ringEquiv_pullbackRing_self_dualNumber_of_span_singleton_of_mem

set_option autoImplicit false

open CerednikDrinfeld.SpecialFormal.ModuliPackage

theorem solution
    {O : Type} [CommRing O] {k : Type} [Field k]
    {B B' : Type} [CommRing B] [CommRing B'] (ψ' : O →+* B')
    (φ : B' →+* B) (hφ : Function.Surjective φ)
    (ρ' : B' →+* k) (hρ' : Function.Surjective ρ')
    (t : B') (ht : t ≠ 0) (hker : RingHom.ker φ = Ideal.span {t}) (htm : t ∈ RingHom.ker ρ')
    (hann : ∀ m ∈ RingHom.ker ρ', m * t = 0)
    (hfst : ((TrivSqZeroExt.fstHom k k k).toRingHom).comp ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) = ρ'.comp ψ') :
    ∃ e : pullbackRing φ φ ≃+* pullbackRing ρ' (TrivSqZeroExt.fstHom k k k).toRingHom,
      (pullbackFst ρ' (TrivSqZeroExt.fstHom k k k).toRingHom).comp e.toRingHom = pullbackFst φ φ ∧
      e.toRingHom.comp (pullbackStr φ φ ψ' ψ' rfl) =
        pullbackStr ρ' (TrivSqZeroExt.fstHom k k k).toRingHom ψ' ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) hfst.symm ∧
      ((pullbackSnd φ φ).comp e.symm.toRingHom).comp
        (pullbackStr ρ' (TrivSqZeroExt.fstHom k k k).toRingHom ψ' ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) hfst.symm) = ψ' := by
  classical

  set π : DualNumber k →+* k := (TrivSqZeroExt.fstHom k k k).toRingHom with hπ

  have hW : ∀ c c' : B', c * t = c' * t → ρ' c = ρ' c' := by
    intro c c' hcc
    have h0 : (c - c') * t = 0 := by rw [sub_mul, hcc, sub_self]
    by_contra hne
    have hnot : c - c' ∉ RingHom.ker ρ' := by
      rw [RingHom.mem_ker, map_sub, sub_eq_zero]; exact hne
    obtain ⟨y, m, hm, hym⟩ := (RingHom.ker_isMaximal_of_surjective ρ' hρ').exists_inv hnot
    apply ht
    calc t = (y * (c - c') + m) * t := by rw [hym, one_mul]
      _ = 0 := by rw [add_mul, mul_assoc, h0, mul_zero, zero_add, hann m hm]
  have hmemP : ∀ x : pullbackRing φ φ, φ x.1.1 = φ x.1.2 := fun x => x.2
  have hex : ∀ x : pullbackRing φ φ, ∃ c : B', c * t = x.1.2 - x.1.1 := by
    intro x
    have : x.1.2 - x.1.1 ∈ RingHom.ker φ := by
      rw [RingHom.mem_ker, map_sub, sub_eq_zero]; exact (hmemP x).symm
    rw [hker, Ideal.mem_span_singleton'] at this
    exact this
  choose cf hcf using hex

  have hρt : ∀ x : pullbackRing φ φ, ρ' x.1.2 = ρ' x.1.1 := by
    intro x
    have : ρ' (x.1.2 - x.1.1) = 0 := by rw [← hcf x, map_mul, show ρ' t = 0 from htm, mul_zero]
    rwa [map_sub, sub_eq_zero] at this

  let f₀ : pullbackRing φ φ → pullbackRing ρ' π := fun x =>
    ⟨(x.1.1, TrivSqZeroExt.inl (ρ' x.1.1) + TrivSqZeroExt.inr (ρ' (cf x))), by
      show ρ' x.1.1 = π (TrivSqZeroExt.inl (ρ' x.1.1) + TrivSqZeroExt.inr (ρ' (cf x)))
      simp [hπ]⟩
  have f₀_fst : ∀ x, (f₀ x).1.1 = x.1.1 := fun x => rfl
  have f₀_snd_fst : ∀ x, (f₀ x).1.2.fst = ρ' x.1.1 := fun x => by simp [f₀]
  have f₀_snd_snd : ∀ x, (f₀ x).1.2.snd = ρ' (cf x) := fun x => by simp [f₀]

  have extP : ∀ y y' : pullbackRing ρ' π, y.1.1 = y'.1.1 → y.1.2.fst = y'.1.2.fst → y.1.2.snd = y'.1.2.snd → y = y' := by
    intro y y' h1 h2 h3
    exact Subtype.ext (Prod.ext h1 (TrivSqZeroExt.ext h2 h3))
  let f : pullbackRing φ φ →+* pullbackRing ρ' π :=
    { toFun := f₀
      map_one' := by
        apply extP
        · rfl
        · rw [f₀_snd_fst]; show ρ' 1 = (1 : DualNumber k).fst; simp
        · rw [f₀_snd_snd]; show ρ' (cf 1) = (1 : DualNumber k).snd
          rw [TrivSqZeroExt.snd_one, hW (cf 1) 0 (by rw [hcf, zero_mul]; show (1 : B') - 1 = 0; simp)]
          simp
      map_mul' := by
        intro x y
        apply extP
        · rfl
        · rw [f₀_snd_fst]; show ρ' (x.1.1 * y.1.1) = ((f₀ x).1.2 * (f₀ y).1.2).fst
          rw [TrivSqZeroExt.fst_mul, f₀_snd_fst, f₀_snd_fst, map_mul]
        · rw [f₀_snd_snd]; show ρ' (cf (x * y)) = ((f₀ x).1.2 * (f₀ y).1.2).snd
          rw [TrivSqZeroExt.snd_mul, f₀_snd_fst, f₀_snd_fst, f₀_snd_snd, f₀_snd_snd]
          have : cf (x * y) * t = (cf x * y.1.2 + x.1.1 * cf y) * t := by
            rw [hcf, add_mul, mul_assoc, mul_comm y.1.2 t, ← mul_assoc, hcf, mul_assoc, hcf]
            show x.1.2 * y.1.2 - x.1.1 * y.1.1 = _
            ring
          rw [hW _ _ this, map_add, map_mul, map_mul, hρt y]
          simp [smul_eq_mul]
          ring
      map_zero' := by
        apply extP
        · rfl
        · rw [f₀_snd_fst]; show ρ' 0 = (0 : DualNumber k).fst; simp
        · rw [f₀_snd_snd]; show ρ' (cf 0) = (0 : DualNumber k).snd
          rw [TrivSqZeroExt.snd_zero, hW (cf 0) 0 (by rw [hcf, zero_mul]; show (0 : B') - 0 = 0; simp), map_zero]
      map_add' := by
        intro x y
        apply extP
        · rfl
        · rw [f₀_snd_fst]; show ρ' (x.1.1 + y.1.1) = ((f₀ x).1.2 + (f₀ y).1.2).fst
          rw [TrivSqZeroExt.fst_add, f₀_snd_fst, f₀_snd_fst, map_add]
        · rw [f₀_snd_snd]; show ρ' (cf (x + y)) = ((f₀ x).1.2 + (f₀ y).1.2).snd
          rw [TrivSqZeroExt.snd_add, f₀_snd_snd, f₀_snd_snd, ← map_add]
          apply hW
          rw [hcf, add_mul, hcf, hcf]
          show x.1.2 + y.1.2 - (x.1.1 + y.1.1) = _
          ring }

  have hinj : Function.Injective f := by
    intro x y hxy
    have h1 : x.1.1 = y.1.1 := by
      have := congrArg (fun z : pullbackRing ρ' π => z.1.1) hxy; exact this
    have h2 : ρ' (cf x) = ρ' (cf y) := by
      have := congrArg (fun z : pullbackRing ρ' π => z.1.2.snd) hxy
      simpa [f, f₀] using this
    have h3 : (cf x - cf y) * t = 0 := by
      apply hann; rw [RingHom.mem_ker, map_sub, h2, sub_self]
    apply Subtype.ext; apply Prod.ext h1
    have := hcf x; have := hcf y
    have : x.1.2 - x.1.1 = y.1.2 - y.1.1 := by
      rw [← hcf x, ← hcf y, ← sub_eq_zero, ← sub_mul, h3]
    rw [h1] at this
    exact sub_left_inj.mp this
  have hsurj : Function.Surjective f := by
    intro y
    obtain ⟨c, hc⟩ := hρ' y.1.2.snd
    have hmem : (y.1.1, y.1.1 + c * t) ∈ pullbackRing φ φ := by
      show φ y.1.1 = φ (y.1.1 + c * t)
      rw [map_add, show φ (c * t) = 0 from ?_, add_zero]
      rw [← RingHom.mem_ker, hker]; exact Ideal.mul_mem_left _ c (Ideal.mem_span_singleton_self t)
    refine ⟨⟨(y.1.1, y.1.1 + c * t), hmem⟩, ?_⟩
    apply extP
    · rfl
    · show (f₀ ⟨(y.1.1, y.1.1 + c * t), hmem⟩).1.2.fst = _
      rw [f₀_snd_fst]; exact y.2
    · show (f₀ ⟨(y.1.1, y.1.1 + c * t), hmem⟩).1.2.snd = _
      rw [f₀_snd_snd, ← hc]; apply hW; rw [hcf]; show y.1.1 + c * t - y.1.1 = c * t; ring
  let e : pullbackRing φ φ ≃+* pullbackRing ρ' π := RingEquiv.ofBijective f ⟨hinj, hsurj⟩

  have heStr : e.toRingHom.comp (pullbackStr φ φ ψ' ψ' rfl) =
      pullbackStr ρ' π ψ' ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) hfst.symm := by
    apply RingHom.ext; intro o
    apply extP
    · rfl
    · show (f₀ (pullbackStr φ φ ψ' ψ' rfl o)).1.2.fst = (algebraMap k (DualNumber k) (ρ' (ψ' o))).fst
      rw [f₀_snd_fst, TrivSqZeroExt.algebraMap_eq_inl]; rfl
    · show (f₀ (pullbackStr φ φ ψ' ψ' rfl o)).1.2.snd = (algebraMap k (DualNumber k) (ρ' (ψ' o))).snd
      rw [f₀_snd_snd, TrivSqZeroExt.algebraMap_eq_inl, TrivSqZeroExt.snd_inl,
        hW _ 0 (by rw [hcf, zero_mul]; show ψ' o - ψ' o = 0; simp), map_zero]
  refine ⟨e, RingHom.ext fun x => rfl, heStr, ?_⟩
  apply RingHom.ext; intro o
  show pullbackSnd φ φ (e.symm (pullbackStr ρ' π ψ' ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) hfst.symm o)) = ψ' o
  have : pullbackStr ρ' π ψ' ((algebraMap k (DualNumber k)).comp (ρ'.comp ψ')) hfst.symm o = e (pullbackStr φ φ ψ' ψ' rfl o) :=
    (congrArg (fun g : O →+* _ => g o) heStr).symm
  rw [this, e.symm_apply_apply]
  rfl
