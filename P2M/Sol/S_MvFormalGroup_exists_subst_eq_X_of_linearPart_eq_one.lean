module
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.Language
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.Sheaves.Presheaf
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.Category.AlgCat.Basic
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Limits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.CategoryTheory.Adjunction.Unique
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finset.MulAntidiagonal
import Mathlib.Data.Finset.SMulAntidiagonal
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Algebra.SMul
import Mathlib.Geometry.Manifold.Algebra.Structures
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Types.Defs
import Mathlib.RepresentationTheory.Subrepresentation
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.HahnSeries.Addition
import Mathlib.RingTheory.MvPowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.Category.TopCat.Limits.Products
import Mathlib.Topology.Category.TopCat.Opens
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Sheaves.Init
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
import Definitions.Def_MvFormalGroup_BasicV2
public import Definitions.Def_MvFormalGroup_NegV2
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
namespace P2MW.S_MvFormalGroup_exists_subst_eq_X_of_linearPart_eq_one

set_option autoImplicit false

open MvPowerSeries

universe u

namespace FormalInverse

variable {R : Type u} [CommRing R] {d : ℕ}

section Perturb

variable (φ : Fin d → MvPowerSeries (Fin d) R)

private noncomputable def tail (i : Fin d) : MvPowerSeries (Fin d) R := φ i - X i

private theorem coeff_tail_eq_zero (hφ0 : ∀ i, (φ i).constantCoeff = 0)
    (hφ1 : MvFormalGroup.linearPart φ = 1) (i : Fin d) {e : Fin d →₀ ℕ} (he : e.degree ≤ 1) :
    coeff e (tail φ i) = 0 := by
  classical
  rcases Nat.lt_or_ge e.degree 1 with h0 | h1
  · have he0 : e = 0 := (Finsupp.degree_eq_zero_iff e).mp (by omega)
    subst he0
    rw [tail, map_sub, coeff_zero_eq_constantCoeff_apply, hφ0 i, coeff_zero_X, sub_zero]
  · have he1 : e.degree = 1 := le_antisymm he h1
    have hne : e ≠ 0 := fun h => by rw [h, (Finsupp.degree_eq_zero_iff _).mpr rfl] at he1; omega
    obtain ⟨j, hj⟩ : ∃ j, e j ≠ 0 := by
      by_contra h
      push Not at h
      exact hne (Finsupp.ext h)
    have hj1 : e j = 1 := by
      have := Finsupp.le_degree j e
      omega
    have hej : e = Finsupp.single j 1 := by

      have hle : Finsupp.single j 1 ≤ e := by
        rw [Finsupp.single_le_iff]; omega
      obtain ⟨e', he'⟩ := exists_add_of_le hle
      have hdeg : e'.degree = 0 := by
        have := congrArg Finsupp.degree he'
        rw [map_add, Finsupp.degree_single] at this
        omega
      rw [(Finsupp.degree_eq_zero_iff _).mp hdeg, add_zero] at he'
      exact he'
    subst hej
    have hlin : (φ i).coeff (Finsupp.single j 1) = if i = j then 1 else 0 := by
      have := congrFun (congrFun hφ1 i) j
      simpa [MvFormalGroup.linearPart, Matrix.one_apply] using this
    rw [tail, map_sub, hlin, coeff_index_single_X]
    by_cases hij : i = j
    · subst hij; simp
    · simp [hij, Ne.symm hij]

private theorem subst_eq_add_subst_tail {τ : Type*} (ψ : Fin d → MvPowerSeries τ R)
    (hψ : ∀ j, (ψ j).constantCoeff = 0) (i : Fin d) :
    subst ψ (φ i) = ψ i + subst ψ (tail φ i) := by
  have hs := hasSubst_of_constantCoeff_zero hψ
  rw [tail, subst_sub hs, subst_X hs]
  ring

private theorem coeff_subst_tail_congr (hφ0 : ∀ i, (φ i).constantCoeff = 0)
    (hφ1 : MvFormalGroup.linearPart φ = 1) {τ : Type*}
    {ψ ψ' : Fin d → MvPowerSeries τ R}
    (hψ : ∀ j, (ψ j).constantCoeff = 0) (hψ' : ∀ j, (ψ' j).constantCoeff = 0)
    {N : ℕ} (hN : 1 ≤ N) (hcc : ∀ j, ∀ e : τ →₀ ℕ, e.degree < N → coeff e (ψ j) = coeff e (ψ' j))
    (i : Fin d) {e : τ →₀ ℕ} (he : e.degree ≤ N) :
    coeff e (subst ψ (tail φ i)) = coeff e (subst ψ' (tail φ i)) := by
  classical
  rw [coeff_subst (hasSubst_of_constantCoeff_zero hψ),
    coeff_subst (hasSubst_of_constantCoeff_zero hψ')]
  refine finsum_congr fun m => ?_
  rcases Nat.lt_or_ge m.degree 2 with hm | hm
  · rw [coeff_tail_eq_zero φ hφ0 hφ1 i (by omega), zero_smul, zero_smul]
  · rw [MvFormalGroup.coeff_finsuppProd_pow_sub_congr hN hψ hψ' hcc (by omega)]

end Perturb

section Newton

variable (φ : Fin d → MvPowerSeries (Fin d) R)

private noncomputable def invApprox : ℕ → Fin d → MvPowerSeries (Fin d) R
  | 0 => fun i => X i
  | n + 1 => fun i =>
      invApprox n i - homogeneousComponent (n + 2) (subst (invApprox n) (φ i) - X i)

private theorem invApprox_succ (n : ℕ) (i : Fin d) :
    invApprox φ (n + 1) i =
      invApprox φ n i - homogeneousComponent (n + 2) (subst (invApprox φ n) (φ i) - X i) := rfl

private theorem coeff_invApprox_of_degree_le_one (n : ℕ) (i : Fin d) {e : Fin d →₀ ℕ}
    (he : e.degree ≤ 1) : coeff e (invApprox φ n i) = coeff e (X i : MvPowerSeries (Fin d) R) := by
  induction n with
  | zero => rfl
  | succ n IH =>
    rw [invApprox_succ, map_sub, coeff_homogeneousComponent, if_neg (by omega), sub_zero, IH]

private theorem constantCoeff_invApprox (n : ℕ) (i : Fin d) :
    (invApprox φ n i).constantCoeff = 0 := by
  rw [← coeff_zero_eq_constantCoeff_apply,
    coeff_invApprox_of_degree_le_one φ n i (by rw [(Finsupp.degree_eq_zero_iff _).mpr rfl]; omega),
    coeff_zero_X]

private theorem coeff_invApprox_stable {n m : ℕ} (hnm : n ≤ m) (i : Fin d) {e : Fin d →₀ ℕ}
    (he : e.degree ≤ n + 1) : coeff e (invApprox φ m i) = coeff e (invApprox φ n i) := by
  induction m with
  | zero =>
    have : n = 0 := by omega
    subst this; rfl
  | succ m IH =>
    rcases Nat.lt_or_ge n (m + 1) with hlt | hge
    · rw [invApprox_succ, map_sub, coeff_homogeneousComponent, if_neg (by omega), sub_zero]
      exact IH (by omega)
    · have : n = m + 1 := by omega
      subst this; rfl

private theorem coeff_error_invApprox (hφ0 : ∀ i, (φ i).constantCoeff = 0)
    (hφ1 : MvFormalGroup.linearPart φ = 1) (n : ℕ) (i : Fin d) {e : Fin d →₀ ℕ}
    (he : e.degree ≤ n + 1) : coeff e (subst (invApprox φ n) (φ i) - X i) = 0 := by
  induction n generalizing e i with
  | zero =>
    have h0 : ∀ j, (invApprox φ 0 j).constantCoeff = 0 := constantCoeff_invApprox φ 0
    rw [subst_eq_add_subst_tail φ _ h0, map_sub, map_add]
    show coeff e (X i) + coeff e (subst (fun j => (X j : MvPowerSeries (Fin d) R)) (tail φ i))
      - coeff e (X i) = 0
    rw [show (fun j => (X j : MvPowerSeries (Fin d) R)) = X from rfl, subst_self]
    simp only [add_sub_cancel_left]
    exact coeff_tail_eq_zero φ hφ0 hφ1 i he
  | succ n IH =>
    have hn : ∀ j, (invApprox φ n j).constantCoeff = 0 := constantCoeff_invApprox φ n
    have hn1 : ∀ j, (invApprox φ (n + 1) j).constantCoeff = 0 := constantCoeff_invApprox φ (n + 1)
    have hcc : ∀ j, ∀ e : Fin d →₀ ℕ, e.degree < n + 2 →
        coeff e (invApprox φ n j) = coeff e (invApprox φ (n + 1) j) := fun j e he =>
      (coeff_invApprox_stable φ (Nat.le_succ n) j (by omega)).symm
    rw [subst_eq_add_subst_tail φ _ hn1, map_sub, map_add,
      ← coeff_subst_tail_congr φ hφ0 hφ1 hn hn1 (by omega) hcc i (by omega), invApprox_succ,
      map_sub, coeff_homogeneousComponent]
    have herr : coeff e (subst (invApprox φ n) (φ i) - X i)
        = coeff e (invApprox φ n i) + coeff e (subst (invApprox φ n) (tail φ i)) - coeff e (X i) := by
      rw [subst_eq_add_subst_tail φ _ hn, map_sub, map_add]
    split_ifs with hdeg
    · rw [herr]; ring
    · have h := IH i (e := e) (by omega)
      rw [herr] at h
      rw [sub_zero]
      exact h

private noncomputable def invSeries (i : Fin d) : MvPowerSeries (Fin d) R :=
  fun e => coeff e (invApprox φ e.degree i)

private theorem coeff_invSeries {n : ℕ} (i : Fin d) {e : Fin d →₀ ℕ} (he : e.degree ≤ n + 1) :
    coeff e (invSeries φ i) = coeff e (invApprox φ n i) := by
  show coeff e (invApprox φ e.degree i) = _
  rcases Nat.lt_or_ge e.degree (n + 1) with h | h
  · exact (coeff_invApprox_stable φ (show e.degree ≤ n by omega) i (Nat.le_succ _)).symm
  · have hdeg : e.degree = n + 1 := by omega
    rw [hdeg]
    exact coeff_invApprox_stable φ (Nat.le_succ n) i he

private theorem coeff_invSeries_of_degree_le_one (i : Fin d) {e : Fin d →₀ ℕ} (he : e.degree ≤ 1) :
    coeff e (invSeries φ i) = coeff e (X i : MvPowerSeries (Fin d) R) := by
  rw [coeff_invSeries φ (n := 0) i he, coeff_invApprox_of_degree_le_one φ 0 i he]

private theorem constantCoeff_invSeries (i : Fin d) : (invSeries φ i).constantCoeff = 0 := by
  rw [← coeff_zero_eq_constantCoeff_apply,
    coeff_invSeries_of_degree_le_one φ i (by rw [(Finsupp.degree_eq_zero_iff _).mpr rfl]; omega),
    coeff_zero_X]

private theorem linearPart_invSeries : MvFormalGroup.linearPart (invSeries φ) = 1 := by
  ext i j
  rw [MvFormalGroup.linearPart, Matrix.of_apply, coeff_invSeries_of_degree_le_one φ i
    (by rw [Finsupp.degree_single]), coeff_index_single_X, Matrix.one_apply]
  by_cases hij : i = j
  · subst hij; simp
  · simp [hij, Ne.symm hij]

private theorem subst_invSeries (hφ0 : ∀ i, (φ i).constantCoeff = 0)
    (hφ1 : MvFormalGroup.linearPart φ = 1) (i : Fin d) :
    subst (invSeries φ) (φ i) = X i := by
  ext e
  have h0 : ∀ j, (invSeries φ j).constantCoeff = 0 := constantCoeff_invSeries φ
  have hn : ∀ j, (invApprox φ e.degree j).constantCoeff = 0 := constantCoeff_invApprox φ _
  have hcc : ∀ j, ∀ e' : Fin d →₀ ℕ, e'.degree < e.degree + 1 →
      coeff e' (invSeries φ j) = coeff e' (invApprox φ e.degree j) := fun j e' he' =>
    coeff_invSeries φ j (by omega)
  have herr := coeff_error_invApprox φ hφ0 hφ1 e.degree i (e := e) (Nat.le_succ _)
  rw [map_sub, subst_eq_add_subst_tail φ _ hn, map_add, sub_eq_zero] at herr
  rw [subst_eq_add_subst_tail φ _ h0, map_add,
    coeff_subst_tail_congr φ hφ0 hφ1 h0 hn (by omega) hcc i (Nat.le_succ _),
    coeff_invSeries φ i (Nat.le_succ _), herr]

end Newton

end FormalInverse

open FormalInverse in
theorem solution
    {𝓞 : Type u} [CommRing 𝓞] {d : ℕ}
    (φ : Fin d → MvPowerSeries (Fin d) 𝓞)
    (hφ0 : ∀ i, (φ i).constantCoeff = 0)
    (hφ1 : MvFormalGroup.linearPart φ = 1) :
    ∃ ψ : Fin d → MvPowerSeries (Fin d) 𝓞,
      (∀ i, (ψ i).constantCoeff = 0) ∧
      (∀ i, subst φ (ψ i) = X i) ∧
      (∀ i, subst ψ (φ i) = X i) := by
  classical

  have hψ0 : ∀ i, (FormalInverse.invSeries φ i).constantCoeff = 0 :=
    FormalInverse.constantCoeff_invSeries φ
  have hψ1 : MvFormalGroup.linearPart (FormalInverse.invSeries φ) = 1 :=
    FormalInverse.linearPart_invSeries φ
  have hφψ : ∀ i, subst (FormalInverse.invSeries φ) (φ i) = X i :=
    FormalInverse.subst_invSeries φ hφ0 hφ1
  set ψ := FormalInverse.invSeries φ with hψdef
  set χ := FormalInverse.invSeries ψ with hχdef
  have hχ0 : ∀ i, (χ i).constantCoeff = 0 := FormalInverse.constantCoeff_invSeries ψ
  have hψχ : ∀ i, subst χ (ψ i) = X i := FormalInverse.subst_invSeries ψ hψ0 hψ1

  have hχφ : ∀ i, χ i = φ i := fun i => by
    have h := congrArg (subst χ) (hφψ i)
    rw [subst_comp_subst_apply (hasSubst_of_constantCoeff_zero hψ0)
      (hasSubst_of_constantCoeff_zero hχ0), subst_X (hasSubst_of_constantCoeff_zero hχ0)] at h
    have hfun : (fun s => subst χ (ψ s)) = (X : Fin d → MvPowerSeries (Fin d) 𝓞) := funext hψχ
    rw [hfun, subst_self] at h
    exact h.symm
  refine ⟨ψ, hψ0, fun i => ?_, hφψ⟩
  rw [← funext hχφ]
  exact hψχ i
