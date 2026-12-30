module
public import Definitions.Def_AlgebraicGeometry_ThetaLevelGroup
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Homology.Additive
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.IdealSheaf.Basic
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Triangulated.Basic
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
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.RegularExpressions
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.FinEnum
import Mathlib.Data.Fintype.Shrink
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.Set.PowersetCard
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.QuadraticForm.Isometry
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Jordan
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basic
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Instances.ZMod
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.WithTopology
import Std.Time.DateTime.Timestamp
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
namespace P2MW.S_AlgebraicGeometry_ThetaLevel_exists_eq_smul_one_of_forall_mul_schrodMat_eq_schrodMat_mul

set_option autoImplicit false

open scoped BigOperators
open AlgebraicGeometry AlgebraicGeometry.ThetaLevel

namespace K77TH3
namespace HeisSchur

variable {g : ℕ} (δ : Fin g → ℕ) [∀ i, NeZero (δ i)] (d : ℕ) [NeZero d] (B : Type) [CommRing B] (ω : B) {n : ℕ}
  (e : Fin n ≃ HH δ)

theorem schrodMat_eta (k : HH δ) :
    schrodMat δ d B ω e (Heis.eta k) = Matrix.diagonal fun j => omegaPow d B ω (pair δ d k (e j)) := by
  ext i j
  rw [schrodMat_apply, Matrix.diagonal_apply]
  simp only [Heis.eta_h, Heis.eta_a, add_zero, zero_add, EmbeddingLike.apply_eq_iff_eq]
  by_cases hij : i = j
  · subst hij; simp
  · rw [if_neg hij, if_neg hij]

theorem schrodMat_theta (h : HH δ) (i j : Fin n) :
    schrodMat δ d B ω e (Heis.theta h) i j = if e i = e j + h then 1 else 0 := by
  rw [schrodMat_apply]
  simp only [Heis.theta_h, Heis.theta_a, Heis.theta_k, pair_zero_left, add_zero, omegaPow_zero]

theorem mul_theta_apply (T : Matrix (Fin n) (Fin n) B) (h : HH δ) (i j : Fin n) :
    (T * schrodMat δ d B ω e (Heis.theta h)) i j = T i (e.symm (e j + h)) := by
  rw [Matrix.mul_apply]
  simp_rw [schrodMat_theta]
  rw [Finset.sum_eq_single (e.symm (e j + h))]
  · simp
  · intro l _ hl
    rw [if_neg, mul_zero]
    intro hel
    exact hl (e.injective (by rw [hel, Equiv.apply_symm_apply]))
  · intro hh; exact absurd (Finset.mem_univ _) hh

theorem theta_mul_apply (T : Matrix (Fin n) (Fin n) B) (h : HH δ) (i j : Fin n) :
    (schrodMat δ d B ω e (Heis.theta h) * T) i j = T (e.symm (e i - h)) j := by
  rw [Matrix.mul_apply]
  simp_rw [schrodMat_theta]
  rw [Finset.sum_eq_single (e.symm (e i - h))]
  · simp
  · intro l _ hl
    rw [if_neg, zero_mul]
    intro hel
    exact hl (e.injective (by rw [Equiv.apply_symm_apply, hel, add_sub_cancel_right]))
  · intro hh; exact absurd (Finset.mem_univ _) hh

theorem exists_isUnit_one_sub_thetaChar (hδd : ∏ i, δ i = d) (ζ : B) (hζ : ζ ^ d = 1)
    (hζu : ∀ j : ℕ, 0 < j → j < d → IsUnit (1 - ζ ^ j)) (hω : ω ^ 2 = ζ) (x : HH δ) (hx : x ≠ 0) :
    ∃ k : HH δ, IsUnit (1 - omegaPow d B ω (pair δ d k x)) := by
  classical
  obtain ⟨i₀, hi₀⟩ : ∃ i, x i ≠ 0 := by
    by_contra hcon
    push Not at hcon
    exact hx (funext hcon)
  refine ⟨Pi.single i₀ 1, ?_⟩

  have hdvd : δ i₀ ∣ d := hδd ▸ Finset.dvd_prod_of_mem δ (Finset.mem_univ i₀)
  have hdvd2 : δ i₀ ∣ 2 * d := Dvd.dvd.mul_left hdvd 2
  have hpair : pair δ d (Pi.single i₀ 1) x = iota δ d i₀ (x i₀) := by
    rw [pair, Finset.sum_eq_single i₀]
    · simp
    · intro i _ hi
      simp [hi]
    · intro hh; exact absurd (Finset.mem_univ _) hh
  obtain ⟨m, hm⟩ := hdvd

  set v : ℕ := (x i₀).val with hv
  have hvpos : 0 < v := by
    rw [hv, Nat.pos_iff_ne_zero]; exact fun h0 => hi₀ ((ZMod.val_eq_zero _).mp h0)
  have hvlt : v < δ i₀ := ZMod.val_lt _
  have hcast : (x i₀ : ZMod (δ i₀)) = ((v : ℕ) : ZMod (δ i₀)) := by rw [hv, ZMod.natCast_zmod_val]
  have hq : 2 * d / δ i₀ = 2 * m := by
    rw [hm, show 2 * (δ i₀ * m) = (2 * m) * δ i₀ by ring, Nat.mul_div_cancel _ (Nat.pos_of_ne_zero (NeZero.ne _))]
  have hval : iota δ d i₀ (x i₀) = ((2 * (m * v) : ℕ) : ZMod (2 * d)) := by
    rw [hcast, iota_natCast δ d i₀ hdvd2, hq]; push_cast; ring
  have h2d : ω ^ (2 * d) = 1 := by rw [pow_mul, hω, hζ]
  rw [hpair, hval, omegaPow_natCast d B ω h2d, pow_mul, hω]
  have hm0 : m ≠ 0 := by rintro rfl; exact NeZero.ne d (by rw [hm, mul_zero])
  have hmv1 : 0 < m * v := Nat.mul_pos (Nat.pos_of_ne_zero hm0) hvpos
  have hmv2 : m * v < d := by
    calc m * v < m * δ i₀ := Nat.mul_lt_mul_of_pos_left hvlt (Nat.pos_of_ne_zero hm0)
      _ = d := by rw [hm, mul_comm]
  exact hζu _ hmv1 hmv2

theorem apply_eq_zero_of_ne (hδd : ∏ i, δ i = d) (ζ : B) (hζ : ζ ^ d = 1)
    (hζu : ∀ j : ℕ, 0 < j → j < d → IsUnit (1 - ζ ^ j)) (hω : ω ^ 2 = ζ)
    (T : Matrix (Fin n) (Fin n) B) (hT : ∀ k : HH δ, T * schrodMat δ d B ω e (Heis.eta k) = schrodMat δ d B ω e (Heis.eta k) * T)
    (i j : Fin n) (hij : i ≠ j) : T i j = 0 := by
  have h2d : ω ^ (2 * d) = 1 := by rw [pow_mul, hω, hζ]
  have hx : e j - e i ≠ 0 := fun h0 => hij (e.injective (sub_eq_zero.mp h0)).symm
  obtain ⟨k, hk⟩ := exists_isUnit_one_sub_thetaChar δ d B ω hδd ζ hζ hζu hω (e j - e i) hx
  have hent := congrFun (congrFun (hT k) i) j
  rw [schrodMat_eta, Matrix.mul_diagonal, Matrix.diagonal_mul] at hent

  have hsplit : omegaPow d B ω (pair δ d k (e j)) =
      omegaPow d B ω (pair δ d k (e i)) * omegaPow d B ω (pair δ d k (e j - e i)) := by
    rw [← omegaPow_add d B ω h2d, ← pair_add_right, add_sub_cancel]
  have hωu : IsUnit ω := IsUnit.of_pow_eq_one h2d (mul_ne_zero two_ne_zero (NeZero.ne d))
  have hu : IsUnit (omegaPow d B ω (pair δ d k (e i))) := by unfold omegaPow; exact hωu.pow _

  have key : T i j * (omegaPow d B ω (pair δ d k (e i)) * (1 - omegaPow d B ω (pair δ d k (e j - e i)))) = 0 := by
    rw [hsplit] at hent
    linear_combination (-1 : B) * hent
  rw [mul_comm] at key
  exact (hu.mul hk).mul_right_eq_zero.mp key |> fun h => h

theorem apply_eq_apply (T : Matrix (Fin n) (Fin n) B)
    (hT : ∀ h : HH δ, T * schrodMat δ d B ω e (Heis.theta h) = schrodMat δ d B ω e (Heis.theta h) * T)
    (i j : Fin n) : T i i = T j j := by
  have hent := congrFun (congrFun (hT (e i - e j)) i) j
  rw [mul_theta_apply, theta_mul_apply] at hent
  have h1 : e.symm (e j + (e i - e j)) = i := by rw [add_sub_cancel, Equiv.symm_apply_apply]
  have h2 : e.symm (e i - (e i - e j)) = j := by rw [sub_sub_cancel, Equiv.symm_apply_apply]
  rwa [h1, h2] at hent

end K77TH3.HeisSchur

open K77TH3.HeisSchur in
theorem solution
    {g : ℕ} (δ : Fin g → ℕ) [∀ i, NeZero (δ i)] (d : ℕ) [NeZero d] (hδd : ∏ i, δ i = d)
    (B : Type) [CommRing B] (ζ ω : B) (hζ : ζ ^ d = 1) (hζu : ∀ j : ℕ, 0 < j → j < d → IsUnit (1 - ζ ^ j))
    (hω : ω ^ 2 = ζ) {n : ℕ} (e : Fin n ≃ HH δ)
    (T : Matrix (Fin n) (Fin n) B) (hT : ∀ z : Heis δ d, T * schrodMat δ d B ω e z = schrodMat δ d B ω e z * T) :
    ∃ c : B, T = c • (1 : Matrix (Fin n) (Fin n) B) := by
  rcases isEmpty_or_nonempty (Fin n) with hn | ⟨⟨i₀⟩⟩
  · exact ⟨0, Matrix.ext fun i _ => (IsEmpty.false i).elim⟩
  · refine ⟨T i₀ i₀, Matrix.ext fun i j => ?_⟩
    by_cases hij : i = j
    · subst hij
      rw [Matrix.smul_apply, Matrix.one_apply_eq, smul_eq_mul, mul_one]
      exact apply_eq_apply δ d B ω e T (fun h => hT _) i i₀
    · rw [Matrix.smul_apply, Matrix.one_apply_ne hij, smul_zero]
      exact apply_eq_zero_of_ne δ d B ω e hδd ζ hζ hζu hω T (fun k => hT _) i j hij
