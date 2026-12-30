module
import Batteries.Data.ByteArray
import Batteries.Tactic.OpenPrivate
import Mathlib.Algebra.BrauerGroup.Defs
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Field.Shrink
import Mathlib.Algebra.Field.ULift
import Mathlib.Algebra.Group.Action.Option
import Mathlib.Algebra.Group.Action.Pointwise.Finset
import Mathlib.Algebra.Group.Action.Sigma
import Mathlib.Algebra.Group.Action.Sum
import Mathlib.Algebra.Group.Equiv.Finite
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.Modules.Tilde
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.NerveCodiscrete
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Real.Hyperreal
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.Reflexive
import Mathlib.CategoryTheory.Limits.Shapes.WideEqualizers
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.ContextFreeGrammar
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.TwoPointing
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.CoprodI
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.GroupAction.Embedding
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.Lean.Thunk
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Graph
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
public import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Kaehler.TensorProduct
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Spectrum.Prime.ConstructibleSet
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.Tactic.ITauto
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Std.Async.Process
import Std.Async.Signal
import Std.Async.System
import Std.Http.Data.Chunk
import Std.Http.Data.Method
import Std.Sync.Broadcast
import Std.Sync.Channel
import Mathlib
public import Definitions.Def_WeierstrassCurve_CyclicQuotientJ
import Definitions.Def_WeierstrassCurve_VeluEquivariance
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
import Lean.Linter.EnvLinter.Frontend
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
import Lean.Linter.EnvLinter.Basic
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
import Aesop.Tree.Data
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_cyclicQuotientJ_baseChange_map_eq_of_isAlgClosed

open WeierstrassCurve

namespace P2MKcCQJbc

variable {A B : Type*} [Field A] [Field B] [DecidableEq A] [DecidableEq B] (f : A →+* B)

noncomputable def ptMap (V : WeierstrassCurve A) : V.toAffine.Point →+ (V.map f).toAffine.Point :=
  letI : Algebra A B := f.toAlgebra
  (WeierstrassCurve.Affine.Point.map (W' := V) (Algebra.ofId A B) :
    (V.baseChange A).toAffine.Point →+ (V.baseChange B).toAffine.Point)

theorem ptMap_zero (V : WeierstrassCurve A) : ptMap f V 0 = 0 := rfl

theorem ptMap_some (V : WeierstrassCurve A) {x y : A} (h : V.toAffine.Nonsingular x y) :
    ptMap f V (.some x y h) = .some (f x) (f y) ((Affine.map_nonsingular _ f.injective x y).2 h) := rfl

theorem ptMap_injective (V : WeierstrassCurve A) : Function.Injective (ptMap f V) := by
  letI : Algebra A B := f.toAlgebra
  exact WeierstrassCurve.Affine.Point.map_injective (W' := V) (Algebra.ofId A B)

theorem coordsOrZero_ptMap (V : WeierstrassCurve A) (P : V.toAffine.Point) :
    (ptMap f V P).coordsOrZero = Prod.map f f P.coordsOrZero := by
  rcases P with _ | ⟨x, y, h⟩
  · change (ptMap f V 0).coordsOrZero = Prod.map f f (0, 0)
    rw [ptMap_zero]
    change ((0, 0) : B × B) = (f 0, f 0)
    rw [map_zero]
  · rfl

theorem ptMap_ne_zero (V : WeierstrassCurve A) {P : V.toAffine.Point} :
    ptMap f V P ≠ 0 ↔ P ≠ 0 := by
  rw [Ne, Ne, ← ptMap_zero f V, (ptMap_injective f V).eq_iff]

theorem kernelXSet_map (V : WeierstrassCurve A) (H : AddSubgroup V.toAffine.Point) (ℓ : ℕ) :
    (V.map f).kernelXSet (H.map (ptMap f V)) ℓ = f '' V.kernelXSet H ℓ := by
  ext x'
  simp only [kernelXSet, Set.mem_image, Set.mem_setOf_eq]
  constructor
  · rintro ⟨P', ⟨⟨P, hP, rfl⟩, hne, hsm⟩, rfl⟩
    refine ⟨P.coordsOrZero.1, ⟨P, ⟨hP, (ptMap_ne_zero f V).1 hne, ?_⟩, rfl⟩, ?_⟩
    · apply ptMap_injective f V
      rw [map_nsmul, hsm, map_zero]
    · rw [coordsOrZero_ptMap]; rfl
  · rintro ⟨x, ⟨P, ⟨hP, hne, hsm⟩, rfl⟩, rfl⟩
    refine ⟨ptMap f V P, ⟨⟨P, hP, rfl⟩, (ptMap_ne_zero f V).2 hne, ?_⟩, ?_⟩
    · rw [← map_nsmul, hsm, map_zero]
    · rw [coordsOrZero_ptMap]; rfl

theorem coKernelXSet_map (V : WeierstrassCurve A) (H : AddSubgroup V.toAffine.Point) (ℓ : ℕ) :
    (V.map f).coKernelXSet (H.map (ptMap f V)) ℓ = f '' V.coKernelXSet H ℓ := by
  ext x'
  simp only [coKernelXSet, Set.mem_image, Set.mem_setOf_eq]
  constructor
  · rintro ⟨P', ⟨⟨P, hP, rfl⟩, hsm⟩, rfl⟩
    refine ⟨P.coordsOrZero.1, ⟨P, ⟨hP, fun h => hsm ?_⟩, rfl⟩, ?_⟩
    · rw [← map_nsmul, h, map_zero]
    · rw [coordsOrZero_ptMap]; rfl
  · rintro ⟨x, ⟨P, ⟨hP, hsm⟩, rfl⟩, rfl⟩
    refine ⟨ptMap f V P, ⟨⟨P, hP, rfl⟩, fun h => hsm ?_⟩, ?_⟩
    · apply ptMap_injective f V
      rw [map_nsmul, h, map_zero]
    · rw [coordsOrZero_ptMap]; rfl

omit [DecidableEq A] [DecidableEq B] in
theorem xVeluT_map (V : WeierstrassCurve A) (x : A) : (V.map f).xVeluT (f x) = f (V.xVeluT x) := by
  simp only [xVeluT, map_b₂, map_b₄, map_add, map_mul, map_pow, map_ofNat]

omit [DecidableEq A] [DecidableEq B] in
theorem xVeluU_map (V : WeierstrassCurve A) (x : A) : (V.map f).xVeluU (f x) = f (V.xVeluU x) := by
  simp only [xVeluU, map_b₂, map_b₄, map_b₆, map_add, map_mul, map_pow, map_ofNat]

omit [DecidableEq A] [DecidableEq B] in
theorem xVeluW_map (V : WeierstrassCurve A) (x : A) : (V.map f).xVeluW (f x) = f (V.xVeluW x) := by
  simp [xVeluW, xVeluT_map, xVeluU_map]

omit [DecidableEq A] [DecidableEq B] in
theorem twoTorsionY_map (V : WeierstrassCurve A) (x : A) :
    (V.map f).twoTorsionY (f x) = f (V.twoTorsionY x) := by
  simp only [twoTorsionY, map_a₁, map_a₃, map_div₀, map_neg, map_add, map_mul, map_ofNat]

omit [DecidableEq A] [DecidableEq B] in
theorem xVeluG_map (V : WeierstrassCurve A) (x : A) : (V.map f).xVeluG (f x) = f (V.xVeluG x) := by
  rw [xVeluG, xVeluG, twoTorsionY_map, map_veluGx]

omit [DecidableEq A] [DecidableEq B] in

theorem absSum_image_eq {TA : A → A} {TB : B → B} (hT : ∀ x, TB (f x) = f (TA x)) (X : Set A) :
    absSum (f '' X) TB = f (absSum X TA) := by
  by_cases hX : X.Finite
  · have hX' : (f '' X).Finite := hX.image f
    rw [absSum, if_pos hX', absSum, if_pos hX, finsum_mem_image f.injective.injOn]
    simp_rw [hT]
    exact ((f : A →+ B).map_finsum_mem' (hX.inter_of_left _)).symm
  · have hX' : ¬ (f '' X).Finite := fun h => hX (Set.Finite.of_finite_image h f.injective.injOn)
    rw [absSum, if_neg hX', absSum, if_neg hX, map_zero]

omit [DecidableEq A] [DecidableEq B] in
theorem xVeluCurve_map (V : WeierstrassCurve A) (X : Set A) :
    (V.map f).xVeluCurve (f '' X) = (V.xVeluCurve X).map f := by
  have hT := absSum_image_eq f (xVeluT_map f V) X
  have hW := absSum_image_eq f (xVeluW_map f V) X
  ext
  · rfl
  · rfl
  · rfl
  · simp only [xVeluCurve_a₄, map_a₄, hT, map_sub, map_mul, map_ofNat]
  · simp only [xVeluCurve_a₆, map_a₆, map_b₂, hT, hW, map_sub, map_mul, map_ofNat]

omit [DecidableEq A] [DecidableEq B] in
theorem twoVeluCurve_map (V : WeierstrassCurve A) (X : Set A) :
    (V.map f).twoVeluCurve (f '' X) = (V.twoVeluCurve X).map f := by
  have hG := absSum_image_eq f (xVeluG_map f V) X
  have hXG := absSum_image_eq f (TA := fun x => x * V.xVeluG x)
    (TB := fun y => y * (V.map f).xVeluG y) (fun x => by simp only [xVeluG_map, map_mul]) X
  ext
  · rfl
  · rfl
  · rfl
  · simp only [twoVeluCurve_a₄, map_a₄, hG, map_sub, map_mul, map_ofNat]
  · simp only [twoVeluCurve_a₆, map_a₆, map_b₂, hG, hXG, map_sub, map_mul, map_ofNat]

omit [DecidableEq A] [DecidableEq B] in
theorem xVeluX_map (V : WeierstrassCurve A) (X : Set A) (x : A) :
    (V.map f).xVeluX (f '' X) (f x) = f (V.xVeluX X x) := by
  rw [xVeluX, xVeluX, map_add, absSum_image_eq f
    (TA := fun x₀ => V.xVeluT x₀ / (x - x₀) + V.xVeluU x₀ / (x - x₀) ^ 2)
    (TB := fun y₀ => (V.map f).xVeluT y₀ / (f x - y₀) + (V.map f).xVeluU y₀ / (f x - y₀) ^ 2)]
  intro x₀
  simp only [xVeluT_map, xVeluU_map, map_add, map_div₀, map_sub, map_pow]

omit [DecidableEq A] [DecidableEq B] in
theorem twoVeluX_map (V : WeierstrassCurve A) (X : Set A) (x : A) :
    (V.map f).twoVeluX (f '' X) (f x) = f (V.twoVeluX X x) := by
  rw [twoVeluX, twoVeluX, map_add, absSum_image_eq f
    (TA := fun x₀ => V.xVeluG x₀ / (x - x₀)) (TB := fun y₀ => (V.map f).xVeluG y₀ / (f x - y₀))]
  intro x₀
  simp only [xVeluG_map, map_div₀, map_sub]

theorem stepCurve_map (V : WeierstrassCurve A) (H : AddSubgroup V.toAffine.Point) (ℓ : ℕ) :
    (V.map f).stepCurve (H.map (ptMap f V)) ℓ = (V.stepCurve H ℓ).map f := by
  by_cases hℓ : ℓ = 2
  · subst hℓ
    rw [stepCurve_two, stepCurve_two, kernelXSet_map, twoVeluCurve_map]
  · rw [stepCurve_of_ne_two _ _ hℓ, stepCurve_of_ne_two _ _ hℓ, kernelXSet_map, xVeluCurve_map]

theorem stepX_map (V : WeierstrassCurve A) (H : AddSubgroup V.toAffine.Point) (ℓ : ℕ) (x : A) :
    (V.map f).stepX (H.map (ptMap f V)) ℓ (f x) = f (V.stepX H ℓ x) := by
  by_cases hℓ : ℓ = 2
  · subst hℓ
    rw [stepX_two, stepX_two, kernelXSet_map, twoVeluX_map]
  · rw [stepX_of_ne_two _ _ hℓ, stepX_of_ne_two _ _ hℓ, kernelXSet_map, xVeluX_map]

theorem subgroupOfX_map [IsAlgClosed A] (V : WeierstrassCurve A) (Y : Set A) :
    subgroupOfX (V.map f) (f '' Y) = (subgroupOfX V Y).map (ptMap f V) := by
  rw [subgroupOfX, subgroupOfX, AddMonoidHom.map_closure]
  congr 1
  ext P'
  simp only [Set.mem_setOf_eq]
  constructor
  · rintro ⟨hne, ⟨x, hxY, hx⟩⟩
    rcases P' with _ | ⟨x', y', h'⟩
    · exact absurd rfl hne
    · simp only [Affine.Point.coordsOrZero] at hx
      subst hx

      have heq : (V.map f).toAffine.Equation (f x) y' := h'.1
      set q : Polynomial A := Polynomial.X ^ 2 + Polynomial.C (V.a₁ * x + V.a₃) * Polynomial.X -
        Polynomial.C (x ^ 3 + V.a₂ * x ^ 2 + V.a₄ * x + V.a₆) with hq
      have hqm : q.Monic := by
        rw [hq]
        refine (Polynomial.monic_X_pow 2).add_of_left ?_ |>.sub_of_left ?_
        · exact (Polynomial.degree_C_mul_X_le _).trans_lt (by
            rw [Polynomial.degree_X_pow]; exact WithBot.coe_lt_coe.2 (by norm_num))
        · refine (Polynomial.degree_C_le).trans_lt ?_
          rw [Polynomial.degree_add_eq_left_of_degree_lt] <;> rw [Polynomial.degree_X_pow]
          · exact WithBot.coe_lt_coe.2 (by norm_num)
          · exact (Polynomial.degree_C_mul_X_le _).trans_lt (WithBot.coe_lt_coe.2 (by norm_num))
      have hsplit : (q.map f).Splits := (IsAlgClosed.splits q).map f
      have hroot : (q.map f).IsRoot y' := by
        rw [Affine.equation_iff] at heq
        simp only [map_a₁, map_a₂, map_a₃, map_a₄, map_a₆] at heq
        rw [Polynomial.IsRoot.def, Polynomial.eval_map, hq]
        simp only [Polynomial.eval₂_add, Polynomial.eval₂_sub, Polynomial.eval₂_mul,
          Polynomial.eval₂_pow, Polynomial.eval₂_X, Polynomial.eval₂_C, map_add, map_mul, map_pow]
        linear_combination heq
      have hy' : y' ∈ (q.map f).roots := (Polynomial.mem_roots (Polynomial.map_ne_zero hqm.ne_zero)).2 hroot
      rw [(IsAlgClosed.splits q).roots_map f, Multiset.mem_map] at hy'
      obtain ⟨y, -, rfl⟩ := hy'
      have h : V.toAffine.Nonsingular x y := (Affine.map_nonsingular _ f.injective x y).1 h'
      exact ⟨.some x y h, ⟨Affine.Point.some_ne_zero h, hxY⟩, ptMap_some f V h⟩
  · rintro ⟨P, ⟨hne, hY⟩, rfl⟩
    refine ⟨(ptMap_ne_zero f V).2 hne, ⟨P.coordsOrZero.1, hY, ?_⟩⟩
    rw [coordsOrZero_ptMap]; rfl

noncomputable def stMap (s : CQJState A) : CQJState B :=
  ⟨⟨s.1.1.map f, s.1.2.map (ptMap f s.1.1)⟩, s.2⟩

theorem sigma_eq_of_eq {V₁ V₂ : WeierstrassCurve B} (h : V₁ = V₂) {Y₁ Y₂ : Set B} (hY : Y₁ = Y₂) :
    (⟨V₁, subgroupOfX V₁ Y₁⟩ : Σ V : WeierstrassCurve B, AddSubgroup V.toAffine.Point) =
      ⟨V₂, subgroupOfX V₂ Y₂⟩ := by
  subst h hY; rfl

theorem cqjStep_stMap [IsAlgClosed A] (s : CQJState A) : cqjStep (stMap f s) = stMap f (cqjStep s) := by
  obtain ⟨⟨V, H⟩, n⟩ := s
  change (⟨⟨(V.map f).stepCurve (H.map (ptMap f V)) n.minFac,
      (V.map f).stepSubgroup (H.map (ptMap f V)) n.minFac⟩, n / n.minFac⟩ : CQJState B) =
    ⟨⟨(V.stepCurve H n.minFac).map f, (V.stepSubgroup H n.minFac).map (ptMap f _)⟩, n / n.minFac⟩
  congr 1
  rw [stepSubgroup, stepSubgroup, ← subgroupOfX_map]
  refine sigma_eq_of_eq (stepCurve_map f V H _) ?_
  rw [coKernelXSet_map, Set.image_image, Set.image_image]
  refine Set.image_congr fun x _ => ?_
  exact stepX_map f V H _ x

theorem iterate_cqjStep_stMap [IsAlgClosed A] (n : ℕ) (s : CQJState A) :
    cqjStep^[n] (stMap f s) = stMap f (cqjStep^[n] s) := by
  induction n generalizing s with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply, Function.iterate_succ_apply, cqjStep_stMap, ih]

theorem cyclicQuotientJ_map [IsAlgClosed A] (V : WeierstrassCurve A) (H : AddSubgroup V.toAffine.Point)
    (N : ℕ) : (V.map f).cyclicQuotientJ (H.map (ptMap f V)) N = f (V.cyclicQuotientJ H N) := by
  have h := iterate_cqjStep_stMap f N.primeFactorsList.length ⟨⟨V, H⟩, N⟩
  have hc : (V.map f).cyclicQuotientCurve (H.map (ptMap f V)) N = (V.cyclicQuotientCurve H N).map f := by
    rw [cyclicQuotientCurve_def, cyclicQuotientCurve_def, cqjIterate_def, cqjIterate_def]
    exact congrArg (fun s : CQJState B => s.1.1) h
  rw [cyclicQuotientJ_def, cyclicQuotientJ_def, hc, map_c₄, map_Δ, map_div₀, map_pow]

theorem cyclicQuotientJ_map' [IsAlgClosed A] (V : WeierstrassCurve A) (VB : WeierstrassCurve B)
    (hVB : V.map f = VB) (φ : V.toAffine.Point →+ VB.toAffine.Point)
    (hφ : ∀ (x y : A) (h : V.toAffine.Nonsingular x y), ∃ h', φ (.some x y h) = .some (f x) (f y) h')
    (H : AddSubgroup V.toAffine.Point) (N : ℕ) :
    VB.cyclicQuotientJ (H.map φ) N = f (V.cyclicQuotientJ H N) := by
  subst hVB
  have hφ' : φ = ptMap f V := by
    ext P
    rcases P with _ | ⟨x, y, h⟩
    · exact (map_zero φ).trans (map_zero _).symm
    · obtain ⟨h', e⟩ := hφ x y h
      rw [e, ptMap_some]
  rw [hφ']
  exact cyclicQuotientJ_map f V H N

end P2MKcCQJbc

open P2MKcCQJbc in
universe u v w in
theorem solution
    {R : Type u} [CommRing R] (E : WeierstrassCurve R)
    {A : Type v} {B : Type w} [Field A] [DecidableEq A] [IsAlgClosed A] [Field B] [DecidableEq B]
    [Algebra R A] [Algebra R B] (f : A →ₐ[R] B)
    (H : AddSubgroup (E.baseChange A).toAffine.Point) (N : ℕ) :
    (E.baseChange B).cyclicQuotientJ (H.map (WeierstrassCurve.Affine.Point.map f)) N =
      f ((E.baseChange A).cyclicQuotientJ H N) := by
  refine cyclicQuotientJ_map' (f : A →+* B) (E.baseChange A) (E.baseChange B) ?_ _ ?_ H N
  · exact E.map_baseChange f
  · intro x y h
    exact ⟨_, WeierstrassCurve.Affine.Point.map_some f h⟩
