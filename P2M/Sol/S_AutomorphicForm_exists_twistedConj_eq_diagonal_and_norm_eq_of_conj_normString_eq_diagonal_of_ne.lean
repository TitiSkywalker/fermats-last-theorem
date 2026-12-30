module
import Batteries.Data.ByteArray
import Batteries.Tactic.OpenPrivate
public import Definitions.Def_DedekindDomain_Completion_BaseChange
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Free
import Mathlib.Algebra.Group.Equiv.Finite
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.End
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.NerveCodiscrete
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Bicategory.LocallyDiscrete
import Mathlib.CategoryTheory.Galois.Prorepresentability
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.Limits.Shapes.Reflexive
import Mathlib.CategoryTheory.Limits.Shapes.WideEqualizers
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.CategoryTheory.WithTerminal.FinCategory
import Mathlib.Combinatorics.Additive.VerySmallDoubling
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Derangements.Finite
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.ContextFreeGrammar
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Fintype.Shrink
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.TwoPointing
import Mathlib.Data.UInt
import Mathlib.FieldTheory.AbsoluteGaloisGroup
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.Coxeter.Basic
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.HNNExtension
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.Lean.Thunk
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.CliffordAlgebra.SpinGroup
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SpecialLinearGroup
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Graph
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Inverse
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Spectrum.Prime.ConstructibleSet
import Mathlib.RingTheory.TotallySplit
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.Tactic.ITauto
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Std.Async.Process
import Std.Async.Signal
import Std.Async.System
import Std.Http.Data.Chunk
import Std.Http.Data.Method
import Std.Sync.Broadcast
import Std.Sync.Channel
import Definitions.Def_DedekindDomain_AdicValuation_InlineSpecific
import Definitions.Def_Mathlib_Algebra_Algebra_Hom
import Definitions.Def_Mathlib_IsModuleTopology
import Definitions.Def_Mathlib_RightActionInstances
import Definitions.Def_Mathlib_RingTheory_Localization_BaseChange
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
namespace P2MW.S_AutomorphicForm_exists_twistedConj_eq_diagonal_and_norm_eq_of_conj_normString_eq_diagonal_of_ne

set_option autoImplicit false

namespace TwistedConjDiag

open Matrix

section General

variable {F E : Type*} [Field F] [Field E] [Algebra F E]

theorem algEquiv_pow_finrank_eq_one (θ : E ≃ₐ[F] E) : θ ^ Module.finrank F E = 1 := by
  rcases Nat.eq_zero_or_pos (Module.finrank F E) with h0 | hpos
  · rw [h0, pow_zero]
  · haveI : FiniteDimensional F E := Module.finite_of_finrank_pos hpos
    apply orderOf_dvd_iff_pow_eq_one.mp
    have h1 : Module.finrank (IntermediateField.fixedField (Subgroup.zpowers θ)) E =
        Nat.card (Subgroup.zpowers θ) := IntermediateField.finrank_fixedField_eq_card _
    have h2 := Module.finrank_mul_finrank F (IntermediateField.fixedField (Subgroup.zpowers θ)) E
    rw [Nat.card_zpowers] at h1
    exact Dvd.intro_left _ (by rw [← h1]; exact h2)

end General

section GroupNorm

variable {G : Type*} [Group G] (φ : G →* G)

def normStr (n : ℕ) (g : G) : G := ((List.range n).map fun i => (⇑φ)^[i] g).prod

theorem normStr_zero (g : G) : normStr φ 0 g = 1 := by simp [normStr]

theorem normStr_succ (n : ℕ) (g : G) : normStr φ (n + 1) g = normStr φ n g * (⇑φ)^[n] g := by
  simp [normStr, List.range_succ]

theorem iterate_map_mul (i : ℕ) (a b : G) : (⇑φ)^[i] (a * b) = (⇑φ)^[i] a * (⇑φ)^[i] b := by
  induction i with
  | zero => simp
  | succ i ih => simp [ih]

theorem iterate_map_inv (i : ℕ) (a : G) : (⇑φ)^[i] a⁻¹ = ((⇑φ)^[i] a)⁻¹ := by
  induction i with
  | zero => simp
  | succ i ih => simp [ih]

theorem normStr_twistedConj (n : ℕ) (g x : G) :
    normStr φ n (x⁻¹ * g * φ x) = x⁻¹ * normStr φ n g * (⇑φ)^[n] x := by
  induction n with
  | zero => simp [normStr_zero]
  | succ n ih =>
    rw [normStr_succ, normStr_succ, ih, iterate_map_mul, iterate_map_mul, iterate_map_inv,
      ← Function.iterate_succ_apply (⇑φ) n x]
    group

theorem mul_map_normStr (n : ℕ) (g : G) :
    g * φ (normStr φ n g) = normStr φ n g * (⇑φ)^[n] g := by
  induction n with
  | zero => simp [normStr_zero]
  | succ n ih =>
    rw [normStr_succ, map_mul, ← mul_assoc, ih, ← Function.iterate_succ_apply' (⇑φ) n g]

end GroupNorm

section GLTwo

variable {F E : Type*} [Field F] [Field E] [Algebra F E]

theorem val_glMap {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (g : GL (Fin 2) R) :
    ((Matrix.GeneralLinearGroup.map f g : GL (Fin 2) S) : Matrix (Fin 2) (Fin 2) S) =
      (g : Matrix (Fin 2) (Fin 2) R).map f := by
  ext i j
  rw [Matrix.GeneralLinearGroup.map_apply, Matrix.map_apply]

theorem map_diag_two {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (a b : R) :
    (!![a, 0; 0, b] : Matrix (Fin 2) (Fin 2) R).map f = !![f a, 0; 0, f b] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp

theorem glMap_pow (θ : E ≃ₐ[F] E) (i : ℕ) (g : GL (Fin 2) E) :
    Matrix.GeneralLinearGroup.map (θ ^ i).toAlgHom.toRingHom g =
      (⇑(Matrix.GeneralLinearGroup.map θ.toAlgHom.toRingHom))^[i] g := by
  induction i with
  | zero =>
    ext i j
    simp [Matrix.GeneralLinearGroup.map_apply]
  | succ i ih =>
    rw [Function.iterate_succ_apply', ← ih]
    ext a b
    simp [pow_succ', AlgEquiv.mul_apply]

theorem normStr_diag_val (θ : E ≃ₐ[F] E) (n : ℕ) (g : GL (Fin 2) E) (a b : E)
    (hg : (g : Matrix (Fin 2) (Fin 2) E) = !![a, 0; 0, b]) :
    ((normStr (Matrix.GeneralLinearGroup.map θ.toAlgHom.toRingHom) n g : GL (Fin 2) E) :
        Matrix (Fin 2) (Fin 2) E) =
      !![∏ i ∈ Finset.range n, (θ ^ i) a, 0; 0, ∏ i ∈ Finset.range n, (θ ^ i) b] := by
  induction n with
  | zero =>
    rw [normStr_zero]
    simp [Matrix.one_fin_two]
  | succ n ih =>
    rw [normStr_succ, Units.val_mul, ih, ← glMap_pow, Finset.prod_range_succ,
      Finset.prod_range_succ, val_glMap, hg, map_diag_two]
    simp

theorem main (F E : Type*) [Field F] [Field E] [Algebra F E] (θ : E ≃ₐ[F] E)
    (α β : Fˣ) (hαβ : α ≠ β) (δ y : GL (Fin 2) E)
    (hy : ((y⁻¹ * ((List.range (Module.finrank F E)).map
          fun i : ℕ => Matrix.GeneralLinearGroup.map (θ ^ i).toAlgHom.toRingHom δ).prod * y :
            GL (Fin 2) E) : Matrix (Fin 2) (Fin 2) E) =
      !![algebraMap F E (α : F), 0; 0, algebraMap F E (β : F)]) :
    ∃ (x : GL (Fin 2) E) (a b : Eˣ),
      ((x⁻¹ * δ * Matrix.GeneralLinearGroup.map θ.toAlgHom.toRingHom x : GL (Fin 2) E) :
          Matrix (Fin 2) (Fin 2) E) = !![(a : E), 0; 0, (b : E)] ∧
      (algebraMap F E (α : F) = ∏ i ∈ Finset.range (Module.finrank F E), (θ ^ i) (a : E)) ∧
      (algebraMap F E (β : F) = ∏ i ∈ Finset.range (Module.finrank F E), (θ ^ i) (b : E)) := by
  classical

  set n := Module.finrank F E with hn
  set φ : GL (Fin 2) E →* GL (Fin 2) E := Matrix.GeneralLinearGroup.map θ.toAlgHom.toRingHom
    with hφ
  set α' : E := algebraMap F E (α : F) with hα'
  set β' : E := algebraMap F E (β : F) with hβ'
  have hα'β' : α' ≠ β' := fun h => hαβ (Units.ext ((algebraMap F E).injective h))

  have hprod : ((List.range n).map
      fun i : ℕ => Matrix.GeneralLinearGroup.map (θ ^ i).toAlgHom.toRingHom δ).prod =
        normStr φ n δ := by
    unfold normStr
    congr 1
    refine List.map_congr_left fun i _ => ?_
    rw [glMap_pow]
  rw [hprod] at hy

  have hθn : θ ^ n = 1 := algEquiv_pow_finrank_eq_one θ
  have hφn : ∀ g, (⇑φ)^[n] g = g := fun g => by
    rw [hφ, ← glMap_pow, hθn]
    ext i j
    simp

  set δ' : GL (Fin 2) E := y⁻¹ * δ * φ y with hδ'
  have hN : normStr φ n δ' = y⁻¹ * normStr φ n δ * y := by
    rw [hδ', normStr_twistedConj, hφn]

  have hND : ((normStr φ n δ' : GL (Fin 2) E) : Matrix (Fin 2) (Fin 2) E) = !![α', 0; 0, β'] := by
    rw [hN]; exact hy

  have hφD : ((φ (normStr φ n δ') : GL (Fin 2) E) : Matrix (Fin 2) (Fin 2) E) =
      !![α', 0; 0, β'] := by
    rw [hφ, val_glMap, ← hφ, hND, map_diag_two]
    simp [hα', hβ']

  have hcomm : (δ' : Matrix (Fin 2) (Fin 2) E) * !![α', 0; 0, β'] =
      !![α', 0; 0, β'] * (δ' : Matrix (Fin 2) (Fin 2) E) := by
    have h := mul_map_normStr φ n δ'
    rw [hφn] at h
    have h' := congrArg (fun g : GL (Fin 2) E => (g : Matrix (Fin 2) (Fin 2) E)) h
    simp only [Units.val_mul] at h'
    rw [hφD, hND] at h'
    exact h'

  have h01 : (δ' : Matrix (Fin 2) (Fin 2) E) 0 1 = 0 := by
    have h := congrFun (congrFun hcomm 0) 1
    simp [Matrix.mul_apply, Fin.sum_univ_two] at h
    have : (β' - α') * (δ' : Matrix (Fin 2) (Fin 2) E) 0 1 = 0 := by linear_combination h
    exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr hα'β'.symm)
  have h10 : (δ' : Matrix (Fin 2) (Fin 2) E) 1 0 = 0 := by
    have h := congrFun (congrFun hcomm 1) 0
    simp [Matrix.mul_apply, Fin.sum_univ_two] at h
    have : (α' - β') * (δ' : Matrix (Fin 2) (Fin 2) E) 1 0 = 0 := by linear_combination h
    exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr hα'β')

  have hdet : (δ' : Matrix (Fin 2) (Fin 2) E).det ≠ 0 :=
    ((Matrix.isUnit_iff_isUnit_det _).mp δ'.isUnit).ne_zero
  rw [Matrix.det_fin_two, h01, zero_mul, sub_zero] at hdet
  have ha : (δ' : Matrix (Fin 2) (Fin 2) E) 0 0 ≠ 0 := left_ne_zero_of_mul hdet
  have hb : (δ' : Matrix (Fin 2) (Fin 2) E) 1 1 ≠ 0 := right_ne_zero_of_mul hdet
  have hdiag : (δ' : Matrix (Fin 2) (Fin 2) E) =
      !![(δ' : Matrix (Fin 2) (Fin 2) E) 0 0, 0; 0, (δ' : Matrix (Fin 2) (Fin 2) E) 1 1] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [h01, h10]

  refine ⟨y, Units.mk0 _ ha, Units.mk0 _ hb, ?_, ?_⟩
  · rw [Units.val_mk0, Units.val_mk0, ← hdiag]
  · have hv := normStr_diag_val θ n δ' _ _ hdiag
    rw [← hφ, hND] at hv
    have hαv := congrFun (congrFun hv 0) 0
    have hβv := congrFun (congrFun hv 1) 1
    simp only [Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_fin_one] at hαv hβv
    exact ⟨by rw [Units.val_mk0]; exact hαv, by rw [Units.val_mk0]; exact hβv⟩

end GLTwo

end TwistedConjDiag

open NumberField IsDedekindDomain

theorem solution
    (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))
    (L : Type) [Field L] [NumberField L] [Algebra K L] (w : v.Extension (𝓞 L))
    (θ : w.1.adicCompletion L ≃ₐ[v.adicCompletion K] w.1.adicCompletion L)
    (α β : (v.adicCompletion K)ˣ) (hαβ : α ≠ β) (δ y : GL (Fin 2) (w.1.adicCompletion L))
    (hy : ((y⁻¹ *
      ((List.range (Module.finrank (v.adicCompletion K) (w.1.adicCompletion L))).map
          fun i : ℕ => Matrix.GeneralLinearGroup.map (θ ^ i).toAlgHom.toRingHom δ).prod *
        y : GL (Fin 2) (w.1.adicCompletion L)) : Matrix (Fin 2) (Fin 2) (w.1.adicCompletion L)) =
      !![algebraMap (v.adicCompletion K) (w.1.adicCompletion L) (α : v.adicCompletion K), 0;
        0, algebraMap (v.adicCompletion K) (w.1.adicCompletion L) (β : v.adicCompletion K)]) :
    ∃ (x : GL (Fin 2) (w.1.adicCompletion L)) (a b : (w.1.adicCompletion L)ˣ),
      ((x⁻¹ * δ * Matrix.GeneralLinearGroup.map θ.toAlgHom.toRingHom x :
            GL (Fin 2) (w.1.adicCompletion L)) :
          Matrix (Fin 2) (Fin 2) (w.1.adicCompletion L)) =
          !![(a : w.1.adicCompletion L), 0; 0, (b : w.1.adicCompletion L)] ∧
        (algebraMap (v.adicCompletion K) (w.1.adicCompletion L) (α : v.adicCompletion K) =
      ∏ i ∈ Finset.range (Module.finrank (v.adicCompletion K) (w.1.adicCompletion L)),
        (θ ^ i) (a : w.1.adicCompletion L)) ∧
        (algebraMap (v.adicCompletion K) (w.1.adicCompletion L) (β : v.adicCompletion K) =
      ∏ i ∈ Finset.range (Module.finrank (v.adicCompletion K) (w.1.adicCompletion L)),
        (θ ^ i) (b : w.1.adicCompletion L)) :=
  TwistedConjDiag.main (v.adicCompletion K) (w.1.adicCompletion L) θ α β hαβ δ y hy
