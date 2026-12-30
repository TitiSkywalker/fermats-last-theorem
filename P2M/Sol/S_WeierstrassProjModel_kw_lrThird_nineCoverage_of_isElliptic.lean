module
public import Definitions.Def_WeierstrassCurve_ProjModel_ThirdLawCharts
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
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.BaseChange
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Quiver.Subquiver
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Extremal.Turan
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Set.PowersetCard
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.Nilpotent
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.SetTheory.Descriptive.Tree
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassProjModel_kw_lrThird_nineCoverage_of_isElliptic

open MvPolynomial WeierstrassCurve HomogeneousLocalization WeierstrassProjModel
open scoped TensorProduct WeierstrassCurve.Projective

set_option autoImplicit false
set_option Elab.async false
set_option Elab.async true
set_option maxHeartbeats 6400000

noncomputable section

namespace ProjWeierstrassDehomog

section PointDictionary

variable {R : Type*} [CommRing R]

private theorem X_eq_zero_and_Y_ne_zero_of_Z_eq_zero [NoZeroDivisors R]
    {V : WeierstrassCurve.Projective R} {P : Fin 3 → R}
    (hP : eval P V.polynomial = 0) (hPz : P 2 = 0) (hP0 : P ≠ 0) :
    P 0 = 0 ∧ P 1 ≠ 0 := by
  have hx : P 0 = 0 := WeierstrassCurve.Projective.X_eq_zero_of_Z_eq_zero (W' := V) hP hPz
  refine ⟨hx, fun hy => hP0 ?_⟩
  funext i
  fin_cases i
  · exact hx
  · exact hy
  · exact hPz

private theorem eq_smul_pointAtInfinity [NoZeroDivisors R]
    {V : WeierstrassCurve.Projective R} {P : Fin 3 → R}
    (hP : eval P V.polynomial = 0) (hPz : P 2 = 0) :
    P = P 1 • ![0, 1, 0] := by
  have hx : P 0 = 0 := WeierstrassCurve.Projective.X_eq_zero_of_Z_eq_zero (W' := V) hP hPz
  funext i
  fin_cases i <;>
    simp [hx, hPz, Pi.smul_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons, Matrix.tail_cons]

end PointDictionary

end ProjWeierstrassDehomog

attribute [local instance] MvPolynomial.gradedAlgebra
attribute [local instance] kw_pbac_awayAlgebra

universe u

variable {R : Type u} [CommRing R] (W : WeierstrassCurve R)

set_option quotPrecheck false in
local notation "mk₃" => Ideal.Quotient.mk (projModelHomogeneousIdealCR W.toProjective).toIdeal
set_option quotPrecheck false in
local notation "𝒜" i => HomogeneousLocalization.Away (projModelGradingCR W.toProjective)
  (Ideal.Quotient.mk (projModelHomogeneousIdealCR W.toProjective).toIdeal
    (X i : MvPolynomial (Fin 3) R))
set_option quotPrecheck false in
local notation "gen" => kw_lrChart_gen W

set_option quotPrecheck false in
local notation "dehom" => kw_lrChart_dehom W

variable (F : Type u) [Field F] [Algebra R F]

set_option quotPrecheck false in
local notation "W_F" => kw_lrApt_WF W F

abbrev kw_lrBihom_wR : Fin 3 ⊕ Fin 3 → ℕ := Sum.elim (fun _ => 0) (fun _ => 1)

local notation "wR" => @kw_lrBihom_wR

theorem kw_lrBihom_isWeightedHomogeneous_Xl (k : Fin 3) :
    (X (Sum.inl k) : MvPolynomial (Fin 3 ⊕ Fin 3) R).IsWeightedHomogeneous kw_lrBihom_wR 0 :=
  isWeightedHomogeneous_X R kw_lrBihom_wR _

theorem kw_lrBihom_isWeightedHomogeneous_Xr (k : Fin 3) :
    (X (Sum.inr k) : MvPolynomial (Fin 3 ⊕ Fin 3) R).IsWeightedHomogeneous kw_lrBihom_wR 1 :=
  isWeightedHomogeneous_X R kw_lrBihom_wR _

theorem kw_lrBihom_isWeightedHomogeneous_Xl_pow (k : Fin 3) (n : ℕ) :
    (X (Sum.inl k) ^ n : MvPolynomial (Fin 3 ⊕ Fin 3) R).IsWeightedHomogeneous kw_lrBihom_wR 0 := (kw_lrBihom_isWeightedHomogeneous_Xl (R := R) k).pow n

theorem kw_lrBihom_isWeightedHomogeneous_Xr_pow (k : Fin 3) (n : ℕ) :
    (X (Sum.inr k) ^ n : MvPolynomial (Fin 3 ⊕ Fin 3) R).IsWeightedHomogeneous kw_lrBihom_wR n := by
  simpa using (kw_lrBihom_isWeightedHomogeneous_Xr (R := R) k).pow n

local macro "peel_bihom_R" : tactic =>
  `(tactic| repeat' first
    | with_reducible apply IsWeightedHomogeneous.add
    | with_reducible exact isWeightedHomogeneous_C _ _
    | with_reducible refine IsWeightedHomogeneous.mul ?_ (kw_lrBihom_isWeightedHomogeneous_Xl _)
    | with_reducible refine IsWeightedHomogeneous.mul ?_ (kw_lrBihom_isWeightedHomogeneous_Xr _)
    | with_reducible refine IsWeightedHomogeneous.mul ?_ (kw_lrBihom_isWeightedHomogeneous_Xl_pow _ _)
    | with_reducible refine IsWeightedHomogeneous.mul ?_ (kw_lrBihom_isWeightedHomogeneous_Xr_pow _ _))

private theorem kw_lrThirdBihom_X_wR : (kw_lrThird_X W).IsWeightedHomogeneous wR 2 := by
  unfold kw_lrThird_X; peel_bihom_R

private theorem kw_lrThirdBihom_Y_wR : (kw_lrThird_Y W).IsWeightedHomogeneous wR 2 := by
  unfold kw_lrThird_Y; peel_bihom_R

private theorem kw_lrThirdBihom_Z_wR : (kw_lrThird_Z W).IsWeightedHomogeneous wR 2 := by
  unfold kw_lrThird_Z; peel_bihom_R

set_option quotPrecheck false in
local notation "mk₆" => Ideal.Quotient.mk (kw_lrComul_biIdeal W).toIdeal

private theorem kw_lrChart_ev'_mk (i j : Fin 3) (a : MvPolynomial (Fin 3 ⊕ Fin 3) R) :
    kw_lrChart_ev' W i j (mk₆ a) = kw_lrChart_ev W i j a := by
  rfl

private theorem kw_lrSixU_inl (i j k : Fin 3) :
    kw_lrSixU W i j (Sum.inl k) = kw_lrChart_u W i j k := by
  rfl

private theorem kw_lrSixU_inr (i j k : Fin 3) :
    kw_lrSixU W i j (Sum.inr k) = kw_lrSymChart_u W i j k := by
  rfl

local notation "P₆" => MvPolynomial (Fin 3 ⊕ Fin 3) R

local notation "δ" => (aeval (Sum.elim X X) : P₆ →ₐ[R] MvPolynomial (Fin 3) R)

section Diag

end Diag

private theorem kw_lrApt_gen_self (i : Fin 3) : gen i i = 1 := by
  refine HomogeneousLocalization.val_injective _ ?_
  rw [kw_lrChart_gen_val, HomogeneousLocalization.val_one]
  exact Localization.mk_self
    (⟨mk₃ (X i : MvPolynomial (Fin 3) R), 1, pow_one _⟩ : Submonoid.powers _)

private theorem kw_lrApt_chartEval_self (i : Fin 3) (ψ : (𝒜 i) →ₐ[R] F) :
    kw_lrApt_chartEval W F i ψ i = 1 := by
  unfold kw_lrApt_chartEval
  rw [kw_lrApt_gen_self W i, map_one]

private theorem kw_lrApt_chartEval_ne_zero (i : Fin 3) (ψ : (𝒜 i) →ₐ[R] F) :
    kw_lrApt_chartEval W F i ψ ≠ 0 := by
  intro h
  exact one_ne_zero ((kw_lrApt_chartEval_self W F i ψ).symm.trans (congr_fun h i))

private theorem kw_lrApt_aeval_chartEval (i : Fin 3) (ψ : (𝒜 i) →ₐ[R] F) :
    (aeval (kw_lrApt_chartEval W F i ψ) : MvPolynomial (Fin 3) R →ₐ[R] F)
      = ψ.comp (dehom i) := by
  refine MvPolynomial.algHom_ext fun m => ?_
  show aeval _ (X m) = ψ (aeval _ (X m))
  rw [aeval_X, aeval_X]; rfl

private theorem kw_lrApt_eval_chartEval (i : Fin 3) (ψ : (𝒜 i) →ₐ[R] F)
    (p : MvPolynomial (Fin 3) R) :
    eval (kw_lrApt_chartEval W F i ψ) (MvPolynomial.map (algebraMap R F) p) = ψ (dehom i p) := by
  have h := congr_fun (congr_arg DFunLike.coe (kw_lrApt_aeval_chartEval W F i ψ)) p
  rw [AlgHom.comp_apply] at h
  rw [MvPolynomial.eval_map, ← aeval_def, h]

private theorem kw_lrApt_chartEval_equation (i : Fin 3) (ψ : (𝒜 i) →ₐ[R] F) :
    (W_F).Equation (kw_lrApt_chartEval W F i ψ) := by

  show eval _ (W_F).polynomial = 0
  rw [show (W_F).polynomial = MvPolynomial.map (algebraMap R F) W.toProjective.polynomial
        from Projective.map_polynomial (W' := W.toProjective) (f := algebraMap R F),
    kw_lrApt_eval_chartEval W F i ψ, kw_lrChart_dehom_polynomial W i, map_zero]

section SENonsingularInline

private theorem kw_lrApt_WF_Δ : (W.baseChange F).Δ = algebraMap R F W.Δ := W.map_Δ _

variable {F}

private theorem kw_lrApt_nonsingular_of_equation_of_ne_zero (hΔ : algebraMap R F W.Δ ≠ 0)
    {P : Fin 3 → F} (hP : (W_F).Equation P) (hne : P ≠ 0) : (W_F).Nonsingular P := by
  have hP' : eval P (W_F).polynomial = 0 := hP
  by_cases hPz : P 2 = 0
  ·

    obtain ⟨_hPx, hPy⟩ :=
      ProjWeierstrassDehomog.X_eq_zero_and_Y_ne_zero_of_Z_eq_zero (V := W_F) hP' hPz hne
    have hsmul := ProjWeierstrassDehomog.eq_smul_pointAtInfinity (V := W_F) hP' hPz
    rw [hsmul]
    exact (Projective.nonsingular_smul _ (isUnit_iff_ne_zero.mpr hPy)).mpr
      Projective.nonsingular_zero
  ·
    refine (Projective.nonsingular_of_Z_ne_zero hPz).mpr ?_
    refine (Affine.equation_iff_nonsingular_of_Δ_ne_zero ?_).mp ?_
    · exact (kw_lrApt_WF_Δ W F).symm ▸ hΔ
    · exact (Projective.equation_of_Z_ne_zero hPz).mp hP

end SENonsingularInline

private theorem kw_lrApt_ne_zero_of_nonsingular {P : Fin 3 → F} (hP : (W_F).Nonsingular P) : P ≠ 0 := by
  rintro rfl
  rcases hP with ⟨_, hX | hY | hZ⟩
  · exact hX (by rw [Projective.eval_polynomialX]; simp)
  · exact hY (by rw [Projective.eval_polynomialY]; simp)
  · exact hZ (by rw [Projective.eval_polynomialZ]; simp)

section Coeff

theorem kw_lrNineCov_WF_a₁ : (W_F).a₁ = algebraMap R F W.a₁ := rfl
theorem kw_lrNineCov_WF_a₂ : (W_F).a₂ = algebraMap R F W.a₂ := rfl
theorem kw_lrNineCov_WF_a₃ : (W_F).a₃ = algebraMap R F W.a₃ := rfl
theorem kw_lrNineCov_WF_a₄ : (W_F).a₄ = algebraMap R F W.a₄ := rfl
theorem kw_lrNineCov_WF_a₆ : (W_F).a₆ = algebraMap R F W.a₆ := rfl

end Coeff

section N1

local macro "simp_N1" : tactic =>
  `(tactic| simp only [kw_lrAdd_X, kw_lrAdd_Y, kw_lrAdd_Z, kw_lrAdd_starX,
      kw_lrAdd_starY, kw_lrAdd_starZ, kw_lrAdd_c₁₂, kw_lrAdd_c₂₁,
      Projective.addX, Projective.addY, Projective.addZ, Projective.negAddY, Projective.negY,
      kw_lrNineCov_WF_a₁, kw_lrNineCov_WF_a₂, kw_lrNineCov_WF_a₃, kw_lrNineCov_WF_a₄,
      kw_lrNineCov_WF_a₆,
      map_add, map_sub, map_neg, map_mul, map_pow, map_ofNat, aeval_X, aeval_C,
      Sum.elim_inl, Sum.elim_inr, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons,
      Matrix.cons_val_fin_one])

private theorem kw_lrNineCov_aeval_lrAdd_X (P Q : Fin 3 → F) :
    aeval (Sum.elim P Q) (kw_lrAdd_X W) = -(W_F).addX P Q := by
  simp_N1; ring

private theorem kw_lrNineCov_aeval_lrAdd_Y (P Q : Fin 3 → F) :
    aeval (Sum.elim P Q) (kw_lrAdd_Y W) = -(W_F).addY P Q := by
  rw [show (W_F).addY P Q
      = -(W_F).negAddY P Q - (W_F).a₁ * (W_F).addX P Q - (W_F).a₃ * (W_F).addZ P Q from
    (W_F).negY_eq _ _ _]
  simp only [kw_lrAdd_Y, kw_lrAdd_starY, kw_lrAdd_starX, kw_lrAdd_starZ,
    kw_lrAdd_c₁₂, kw_lrAdd_c₂₁, Projective.negAddY, Projective.addX, Projective.addZ,
    kw_lrNineCov_WF_a₁, kw_lrNineCov_WF_a₂, kw_lrNineCov_WF_a₃, kw_lrNineCov_WF_a₄,
    kw_lrNineCov_WF_a₆,
    map_add, map_sub, map_neg, map_mul, map_pow, map_ofNat, aeval_X, aeval_C,
    Sum.elim_inl, Sum.elim_inr]
  ring

private theorem kw_lrNineCov_aeval_lrAdd_Z (P Q : Fin 3 → F) :
    aeval (Sum.elim P Q) (kw_lrAdd_Z W) = -(W_F).addZ P Q := by
  simp_N1; ring

private theorem kw_lrNineCov_aeval_lrAdd_vec (P Q : Fin 3 → F) (k : Fin 3) :
    aeval (Sum.elim P Q) (kw_lrAdd_vec W k) = -(W_F).addXYZ P Q k := by
  fin_cases k
  · exact kw_lrNineCov_aeval_lrAdd_X W F P Q
  · exact kw_lrNineCov_aeval_lrAdd_Y W F P Q
  · exact kw_lrNineCov_aeval_lrAdd_Z W F P Q

end N1

section N3

local macro "simp_N3" : tactic =>
  `(tactic| simp only [kw_lrSym_dblX, kw_lrSym_dblY, kw_lrSym_dblZ,
      Projective.dblX, Projective.dblZ, Projective.negDblY, Projective.negY,
      kw_lrNineCov_WF_a₁, kw_lrNineCov_WF_a₂, kw_lrNineCov_WF_a₃, kw_lrNineCov_WF_a₄,
      kw_lrNineCov_WF_a₆,
      map_add, map_sub, map_neg, map_mul, map_pow, map_ofNat, map_one, aeval_X, aeval_C])

private theorem kw_lrNineCov_aeval_dblZ {P : Fin 3 → F} (hP : (W_F).Equation P) :
    aeval P (kw_lrSym_dblZ W) = (W_F).dblZ P := by
  have heq := (Projective.equation_iff P).mp hP
  simp only [kw_lrNineCov_WF_a₁, kw_lrNineCov_WF_a₃,
    kw_lrNineCov_WF_a₄, kw_lrNineCov_WF_a₆] at heq
  linear_combination (norm := (simp_N3; ring1))
    (-(3:F) * P 0 * (algebraMap R F W.a₁) - (6:F) * P 1
      - (3:F) * P 2 * (algebraMap R F W.a₃)) * heq

private theorem kw_lrNineCov_aeval_dblX {P : Fin 3 → F} (hP : (W_F).Equation P) :
    aeval P (kw_lrSym_dblX W) = (W_F).dblX P := by
  have heq := (Projective.equation_iff P).mp hP
  simp only [kw_lrNineCov_WF_a₁, kw_lrNineCov_WF_a₂, kw_lrNineCov_WF_a₃,
    kw_lrNineCov_WF_a₄] at heq
  linear_combination (norm := (simp_N3; ring1))
    ((P 0 * (algebraMap R F W.a₁)^3 + (4:F) * P 0 * (algebraMap R F W.a₁) * (algebraMap R F W.a₂)
      + (9:F) * P 0 * (algebraMap R F W.a₃) + (2:F) * P 1 * (algebraMap R F W.a₁)^2
      + (8:F) * P 1 * (algebraMap R F W.a₂) + P 2 * (algebraMap R F W.a₁)^2 * (algebraMap R F W.a₃)
      + (4:F) * P 2 * (algebraMap R F W.a₂) * (algebraMap R F W.a₃))) * heq

private theorem kw_lrNineCov_aeval_dblY {P : Fin 3 → F} (hP : (W_F).Equation P) :
    aeval P (kw_lrSym_dblY W) = (W_F).dblY P := by
  have heq := (Projective.equation_iff P).mp hP
  simp only [kw_lrNineCov_WF_a₁, kw_lrNineCov_WF_a₂, kw_lrNineCov_WF_a₃,
    kw_lrNineCov_WF_a₆] at heq
  rw [show (W_F).dblY P
      = -(W_F).negDblY P - (W_F).a₁ * (W_F).dblX P - (W_F).a₃ * (W_F).dblZ P from
    (W_F).negY_eq _ _ _]
  linear_combination (norm := (simp_N3; ring1))
    ((-(1:F)) * P 0 * (algebraMap R F W.a₁)^4
      - (6:F) * P 0 * (algebraMap R F W.a₁)^2 * (algebraMap R F W.a₂)
      - (8:F) * P 0 * (algebraMap R F W.a₂)^2 - (3:F) * P 0 * (algebraMap R F W.a₄)
      - P 1 * (algebraMap R F W.a₁)^3
      - (4:F) * P 1 * (algebraMap R F W.a₁) * (algebraMap R F W.a₂)
      + (12:F) * P 1 * (algebraMap R F W.a₃)
      - P 2 * (algebraMap R F W.a₁)^3 * (algebraMap R F W.a₃)
      - P 2 * (algebraMap R F W.a₁)^2 * (algebraMap R F W.a₄)
      - (4:F) * P 2 * (algebraMap R F W.a₁) * (algebraMap R F W.a₂) * (algebraMap R F W.a₃)
      - (4:F) * P 2 * (algebraMap R F W.a₂) * (algebraMap R F W.a₄)
      + (6:F) * P 2 * (algebraMap R F W.a₃)^2 + (9:F) * P 2 * (algebraMap R F W.a₆)) * heq

private theorem kw_lrNineCov_aeval_sym_dbl_vec {P : Fin 3 → F} (hP : (W_F).Equation P) (k : Fin 3) :
    aeval P (![kw_lrSym_dblX W, kw_lrSym_dblY W, kw_lrSym_dblZ W] k)
      = (W_F).dblXYZ P k := by
  fin_cases k
  · exact kw_lrNineCov_aeval_dblX W F hP
  · exact kw_lrNineCov_aeval_dblY W F hP
  · exact kw_lrNineCov_aeval_dblZ W F hP

end N3

section S

private theorem kw_lrNineCov_aeval_weighted_scaling {σ S : Type*} [CommSemiring S] [Algebra R S]
    (w : σ → ℕ) {φ : MvPolynomial σ R} {n : ℕ} (hφ : φ.IsWeightedHomogeneous w n)
    (t : S) (x : σ → S) :
    aeval (fun i => t ^ w i * x i) φ = t ^ n * aeval x φ := by
  classical
  rw [aeval_def, aeval_def]
  simp only [eval₂_eq]
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun d hd => ?_
  have hsum : ∑ i ∈ d.support, d i * w i = n := by
    have h := hφ (mem_support_iff.mp hd)
    rw [Finsupp.weight_apply] at h
    simpa [Finsupp.sum, nsmul_eq_mul] using h
  have hprod : (∏ i ∈ d.support, (t ^ w i * x i) ^ d i)
      = t ^ n * ∏ i ∈ d.support, x i ^ d i := by
    rw [← hsum, ← Finset.prod_pow_eq_pow_sum, ← Finset.prod_mul_distrib]
    exact Finset.prod_congr rfl fun i _ => by rw [mul_pow, ← pow_mul, Nat.mul_comm (w i) (d i)]
  rw [hprod]; exact mul_left_comm _ _ _

private theorem kw_lrNineCov_aeval_lrThird_scaleR (P : Fin 3 → F) (u : F) (k : Fin 3) :
    aeval (Sum.elim P (u • P)) (kw_lrThird_vec W k)
      = u ^ 2 * aeval (Sum.elim P P) (kw_lrThird_vec W k) := by
  have hwR : (kw_lrThird_vec W k).IsWeightedHomogeneous kw_lrBihom_wR 2 := by
    fin_cases k
    · exact kw_lrThirdBihom_X_wR W
    · exact kw_lrThirdBihom_Y_wR W
    · exact kw_lrThirdBihom_Z_wR W
  have h := kw_lrNineCov_aeval_weighted_scaling (R := R) kw_lrBihom_wR hwR u (Sum.elim P P)
  simp only [kw_lrBihom_wR, Sum.elim_inr, pow_one, pow_zero, one_mul] at h
  rw [← h]; congr 1; ext m; cases m <;> simp [smul_eq_mul]

end S

section Five

private theorem kw_lrNineCov_aeval_diag (P : Fin 3 → F) :
    (aeval (Sum.elim P P) : MvPolynomial (Fin 3 ⊕ Fin 3) R →ₐ[R] F)
      = (aeval P).comp (aeval (Sum.elim X X)) := by
  refine MvPolynomial.algHom_ext fun m => ?_
  cases m <;> simp [aeval_X, Sum.elim_inl]

private theorem kw_lrNineCov_aeval_lrThird_diag (P : Fin 3 → F) (k : Fin 3) :
    aeval (Sum.elim P P) (kw_lrThird_vec W k)
      = aeval P (![kw_lrSym_dblX W, kw_lrSym_dblY W, kw_lrSym_dblZ W] k) := by
  have h0 := DFunLike.congr_fun (kw_lrNineCov_aeval_diag (R := R) F P) (kw_lrThird_vec W k)
  rw [AlgHom.comp_apply] at h0
  rw [h0]
  fin_cases k
  · show aeval P (aeval (Sum.elim X X) (kw_lrThird_X W)) = aeval P (kw_lrSym_dblX W)
    rw [kw_lrThird_X_diag]
  · show aeval P (aeval (Sum.elim X X) (kw_lrThird_Y W)) = aeval P (kw_lrSym_dblY W)
    rw [kw_lrThird_Y_diag]
  · show aeval P (aeval (Sum.elim X X) (kw_lrThird_Z W)) = aeval P (kw_lrSym_dblZ W)
    rw [kw_lrThird_Z_diag]

end Five

section A

private theorem kw_lrNineCov_psiTens_comp_ev (i j : Fin 3)
    (ψᵢ : (𝒜 i) →ₐ[R] F) (ψⱼ : (𝒜 j) →ₐ[R] F) :
    (Algebra.TensorProduct.productMap ψᵢ ψⱼ).comp (kw_lrChart_ev W i j)
      = aeval (Sum.elim (kw_lrApt_chartEval W F i ψᵢ) (kw_lrApt_chartEval W F j ψⱼ)) := by
  refine MvPolynomial.algHom_ext fun v => ?_
  rcases v with m | m
  · simp only [AlgHom.comp_apply, kw_lrChart_ev, aeval_X, Sum.elim_inl, kw_lrChart_inL,
      Algebra.TensorProduct.includeLeft_apply, Algebra.TensorProduct.productMap_apply_tmul,
      map_one, mul_one, kw_lrApt_chartEval]
  · simp only [AlgHom.comp_apply, kw_lrChart_ev, aeval_X, Sum.elim_inr, kw_lrChart_inR,
      Algebra.TensorProduct.includeRight_apply, Algebra.TensorProduct.productMap_apply_tmul,
      map_one, one_mul, kw_lrApt_chartEval]

private theorem kw_lrNineCov_psiTens_sixU (i j : Fin 3)
    (ψᵢ : (𝒜 i) →ₐ[R] F) (ψⱼ : (𝒜 j) →ₐ[R] F) (l : Fin 3 ⊕ Fin 3) :
    (Algebra.TensorProduct.productMap ψᵢ ψⱼ) (kw_lrSixU W i j l)
      = aeval (Sum.elim (kw_lrApt_chartEval W F i ψᵢ) (kw_lrApt_chartEval W F j ψⱼ))
          (Sum.elim (kw_lrAdd_vec W) (kw_lrSym_vec W) l) := by
  have h := DFunLike.congr_fun (kw_lrNineCov_psiTens_comp_ev W F i j ψᵢ ψⱼ)
  rcases l with k | k
  · rw [kw_lrSixU_inl, kw_lrChart_u, kw_lrChart_ev'_mk, Sum.elim_inl]
    exact h (kw_lrAdd_vec W k)
  · rw [kw_lrSixU_inr, kw_lrSymChart_u, kw_lrChart_ev'_mk, Sum.elim_inr]
    exact h (kw_lrSym_vec W k)

private theorem kw_lrNineCov_psiTens_u₃ (i j : Fin 3)
    (ψᵢ : (𝒜 i) →ₐ[R] F) (ψⱼ : (𝒜 j) →ₐ[R] F) (k : Fin 3) :
    (Algebra.TensorProduct.productMap ψᵢ ψⱼ) (kw_lrThird_u₃ W i j k)
      = aeval (Sum.elim (kw_lrApt_chartEval W F i ψᵢ) (kw_lrApt_chartEval W F j ψⱼ))
          (kw_lrThird_vec W k) := by
  have h := DFunLike.congr_fun (kw_lrNineCov_psiTens_comp_ev W F i j ψᵢ ψⱼ)
  show (Algebra.TensorProduct.productMap ψᵢ ψⱼ) (kw_lrThirdChart_u W i j k) = _
  rw [kw_lrThirdChart_u, kw_lrChart_ev'_mk]
  exact h (kw_lrThird_vec W k)

end A

section W

variable [W.IsElliptic]

private theorem kw_lrNineCov_hDelta : algebraMap R F W.Δ ≠ 0 :=
  (W.isUnit_Δ.map (algebraMap R F)).ne_zero

private theorem kw_lrNineCoverage_proof (i j : Fin 3) :
    Ideal.span (Set.range (kw_lrSixU W i j) ∪ Set.range (kw_lrThird_u₃ W i j))
      = (⊤ : Ideal ((𝒜 i) ⊗[R] (𝒜 j))) := by
  by_contra hne
  obtain ⟨𝔪, h𝔪max, h𝔪le⟩ := Ideal.exists_le_maximal _ hne
  let κ : Type u := (𝒜 i) ⊗[R] (𝒜 j) ⧸ 𝔪
  letI : Field κ := Ideal.Quotient.field 𝔪
  letI : Algebra R κ := Ideal.Quotient.algebra R
  haveI : Nontrivial κ := GroupWithZero.toNontrivial
  let π : (𝒜 i) ⊗[R] (𝒜 j) →ₐ[R] κ := Ideal.Quotient.mkₐ R 𝔪
  have hz : ∀ l, π (kw_lrSixU W i j l) = 0 := fun l =>
    (Ideal.Quotient.eq_zero_iff_mem).mpr (h𝔪le (Ideal.subset_span (Set.mem_union_left _ ⟨l, rfl⟩)))
  have hz₃ : ∀ k, π (kw_lrThird_u₃ W i j k) = 0 := fun k =>
    (Ideal.Quotient.eq_zero_iff_mem).mpr (h𝔪le (Ideal.subset_span (Set.mem_union_right _ ⟨k, rfl⟩)))
  let ψᵢ : (𝒜 i) →ₐ[R] κ := π.comp (kw_lrChart_inL W i j)
  let ψⱼ : (𝒜 j) →ₐ[R] κ := π.comp (kw_lrChart_inR W i j)
  set P := kw_lrApt_chartEval W κ i ψᵢ with hPdef
  set Q := kw_lrApt_chartEval W κ j ψⱼ with hQdef
  have hPeq : (kw_lrApt_WF W κ).Equation P := kw_lrApt_chartEval_equation W κ i ψᵢ
  have hQeq : (kw_lrApt_WF W κ).Equation Q := kw_lrApt_chartEval_equation W κ j ψⱼ
  have hPnz : P ≠ 0 := kw_lrApt_chartEval_ne_zero W κ i ψᵢ
  have hQnz : Q ≠ 0 := kw_lrApt_chartEval_ne_zero W κ j ψⱼ
  have hΔ := kw_lrNineCov_hDelta W κ
  have hPns : (kw_lrApt_WF W κ).Nonsingular P :=
    kw_lrApt_nonsingular_of_equation_of_ne_zero W hΔ hPeq hPnz
  have hQns : (kw_lrApt_WF W κ).Nonsingular Q :=
    kw_lrApt_nonsingular_of_equation_of_ne_zero W hΔ hQeq hQnz
  have hprod : Algebra.TensorProduct.productMap ψᵢ ψⱼ = π := by
    apply Algebra.TensorProduct.ext
    · ext a
      simp only [ψᵢ, kw_lrChart_inL, AlgHom.comp_apply,
        Algebra.TensorProduct.includeLeft_apply,
        Algebra.TensorProduct.productMap_apply_tmul, map_one, mul_one]
    · ext b
      show (Algebra.TensorProduct.productMap ψᵢ ψⱼ) (1 ⊗ₜ[R] b) = π (1 ⊗ₜ[R] b)
      simp only [Algebra.TensorProduct.productMap_apply_tmul, map_one, one_mul, ψⱼ,
        kw_lrChart_inR, AlgHom.comp_apply, Algebra.TensorProduct.includeRight_apply]
  have haev : ∀ l, aeval (Sum.elim P Q) (Sum.elim (kw_lrAdd_vec W) (kw_lrSym_vec W) l) = 0 := by
    intro l
    rw [← kw_lrNineCov_psiTens_sixU W κ i j ψᵢ ψⱼ l, hprod]
    exact hz l
  have haev₃ : ∀ k, aeval (Sum.elim P Q) (kw_lrThird_vec W k) = 0 := by
    intro k
    rw [← kw_lrNineCov_psiTens_u₃ W κ i j ψᵢ ψⱼ k, hprod]
    exact hz₃ k
  have hadd0 : (kw_lrApt_WF W κ).addXYZ P Q = 0 := funext fun k => by
    have := haev (Sum.inl k)
    rw [Sum.elim_inl, kw_lrNineCov_aeval_lrAdd_vec W κ P Q k] at this
    exact neg_eq_zero.mp this
  have hequiv : P ≈ Q := by
    by_contra hne'
    have hns := Projective.nonsingular_add hPns hQns
    rw [Projective.add_of_not_equiv hne'] at hns
    exact kw_lrApt_ne_zero_of_nonsingular W κ hns hadd0
  obtain ⟨u, huQ⟩ := Setoid.symm hequiv
  have hu : IsUnit (u : κ) := u.isUnit

  have hTPP : ∀ k, aeval (Sum.elim P P) (kw_lrThird_vec W k) = 0 := by
    intro k
    have hs := haev₃ k
    simp only [← huQ, Units.smul_def] at hs
    have hsc := kw_lrNineCov_aeval_lrThird_scaleR W κ P (u : κ) k
    rw [hs] at hsc
    exact (mul_eq_zero.mp hsc.symm).resolve_left (pow_ne_zero 2 hu.ne_zero)

  have hdblP : ∀ k, aeval P (![kw_lrSym_dblX W, kw_lrSym_dblY W, kw_lrSym_dblZ W] k) = 0 := by
    intro k
    rw [← kw_lrNineCov_aeval_lrThird_diag W κ P k]
    exact hTPP k
  have hdbl0 : (kw_lrApt_WF W κ).dblXYZ P = 0 := funext fun k => by
    rw [← kw_lrNineCov_aeval_sym_dbl_vec W κ hPeq k]; exact hdblP k
  have hdblns : (kw_lrApt_WF W κ).Nonsingular ((kw_lrApt_WF W κ).dblXYZ P) := by
    have h := Projective.nonsingular_add hPns hPns
    rwa [Projective.add_of_equiv (Setoid.refl P)] at h
  exact kw_lrApt_ne_zero_of_nonsingular W κ hdblns hdbl0

end W

end

attribute [local instance] MvPolynomial.gradedAlgebra
attribute [local instance] WeierstrassProjModel.kw_pbac_awayAlgebra

theorem solution.{u} {R : Type u} [CommRing R]
    (W : WeierstrassCurve R) [W.IsElliptic] (i j : Fin 3) :
    Ideal.span (Set.range (WeierstrassProjModel.kw_lrSixU W i j)
        ∪ Set.range (WeierstrassProjModel.kw_lrThird_u₃ W i j))
      = (⊤ : Ideal ((HomogeneousLocalization.Away (projModelGradingCR W.toProjective)
          (Ideal.Quotient.mk (projModelHomogeneousIdealCR W.toProjective).toIdeal
            (MvPolynomial.X i : MvPolynomial (Fin 3) R)))
        ⊗[R] (HomogeneousLocalization.Away (projModelGradingCR W.toProjective)
          (Ideal.Quotient.mk (projModelHomogeneousIdealCR W.toProjective).toIdeal
            (MvPolynomial.X j : MvPolynomial (Fin 3) R))))) :=
  kw_lrNineCoverage_proof W i j
