module
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
public import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Sites.Types
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Set.PowersetCard
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Descriptive.Tree
import Mathlib.SetTheory.ZFC.Basic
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
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Definitions.Def_WeierstrassCurve_ProjModel
public import Definitions.Def_WeierstrassCurve_ProjModel_GroupLawVocabulary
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
namespace P2MW.S_WeierstrassProjModel_negMor_chartFactor

set_option autoImplicit false

noncomputable section

open AlgebraicGeometry CategoryTheory CategoryTheory.Limits NeronModelInfra
open MvPolynomial HomogeneousLocalization WeierstrassCurve WeierstrassProjModel

attribute [local instance] MvPolynomial.gradedAlgebra
attribute [local instance] WeierstrassProjModel.kw_pbac_awayAlgebra

universe u

variable {R : Type u} [CommRing R] (W : WeierstrassCurve R)

set_option quotPrecheck false in
local notation "𝒜" i => HomogeneousLocalization.Away (projModelGradingCR W.toProjective)
  (Ideal.Quotient.mk (projModelHomogeneousIdealCR W.toProjective).toIdeal
    (X i : MvPolynomial (Fin 3) R))
set_option quotPrecheck false in
local notation "π" => projModelStrCR W.toProjective
set_option quotPrecheck false in
local notation "mk₃" => Ideal.Quotient.mk (projModelHomogeneousIdealCR W.toProjective).toIdeal
set_option quotPrecheck false in
local notation "ℬ" => ProjModelRingCR W.toProjective
set_option quotPrecheck false in
local notation "coverE" => (projModelAffineOpenCoverCR R W.toProjective).openCover
set_option quotPrecheck false in
local notation "gen" => kw_lrChart_gen W
set_option quotPrecheck false in
local notation "dehom" => kw_lrChart_dehom W
set_option quotPrecheck false in
local notation "negGradedHom" => kw_lrAddNegDiag_negGradedHom W
set_option quotPrecheck false in
local notation "negMor" => kw_lrAddNegDiag_negMor W

private theorem sol_negGradedHom_mk_X (m : Fin 3) :
    negGradedHom (mk₃ (X m)) = mk₃ (kw_lrAddNegDiag_negSubstGen W m) := by
  show mk₃ (kw_lrAddNegDiag_negSubst W (X m)) = _
  rw [kw_lrAddNegDiag_negSubst, aeval_X]

private theorem sol_negGradedHom_fix (j : Fin 3) (hj : j = 0 ∨ j = 2) :
    negGradedHom (mk₃ (X j : MvPolynomial (Fin 3) R))
      = mk₃ (X j : MvPolynomial (Fin 3) R) := by
  rw [sol_negGradedHom_mk_X W j]
  rcases hj with rfl | rfl <;> rfl

private def sol_negChart (j : Fin 3)
    (hfix : negGradedHom (mk₃ (X j : MvPolynomial (Fin 3) R))
      = mk₃ (X j : MvPolynomial (Fin 3) R)) : (𝒜 j) →+* (𝒜 j) :=
  HomogeneousLocalization.map negGradedHom (by
    rintro y ⟨n, rfl⟩
    exact Submonoid.mem_comap.mpr ⟨n, by rw [map_pow, hfix]⟩)

private theorem sol_negChart_gen (j : Fin 3)
    (hfix : negGradedHom (mk₃ (X j : MvPolynomial (Fin 3) R))
      = mk₃ (X j : MvPolynomial (Fin 3) R)) (m : Fin 3) :
    sol_negChart W j hfix (gen j m)
      = kw_lrChart_dehom W j (kw_lrAddNegDiag_negSubstGen W m) := by
  refine HomogeneousLocalization.val_injective _ ?_
  rw [sol_negChart, kw_lrChart_gen, HomogeneousLocalization.map_mk,
    kw_lrChart_dehom_isHomogeneous_val W j 1 _
      (kw_lrAddNegDiag_negSubstGen_isHomogeneous W m),
    HomogeneousLocalization.val_mk]
  refine Localization.mk_eq_mk_iff.mpr (Localization.r_of_eq ?_)
  simp only [pow_one, sol_negGradedHom_mk_X W m, hfix]

private theorem sol_negChart_comp_algebraMap (j : Fin 3)
    (hfix : negGradedHom (mk₃ (X j : MvPolynomial (Fin 3) R))
      = mk₃ (X j : MvPolynomial (Fin 3) R)) :
    (sol_negChart W j hfix).comp (algebraMap R (𝒜 j)) = algebraMap R (𝒜 j) := by
  refine RingHom.ext fun r => HomogeneousLocalization.val_injective _ ?_
  have halg : algebraMap R (𝒜 j) r
      = HomogeneousLocalization.mk
          ⟨0, algebraMap R (projModelGradingCR W.toProjective 0) r, 1, one_mem _⟩ := rfl
  rw [RingHom.comp_apply, halg, sol_negChart, HomogeneousLocalization.map_mk,
    HomogeneousLocalization.val_mk, HomogeneousLocalization.val_mk]
  congr 1
  · show negGradedHom (↑(algebraMap R (projModelGradingCR W.toProjective 0) r) : ℬ) = _
    show mk₃ (kw_lrAddNegDiag_negSubst W (C r)) = mk₃ (C r)
    exact congrArg mk₃ ((kw_lrAddNegDiag_negSubst W).commutes r)
  · exact Subtype.ext (map_one _)

private def sol_negChartA (j : Fin 3)
    (hfix : negGradedHom (mk₃ (X j : MvPolynomial (Fin 3) R))
      = mk₃ (X j : MvPolynomial (Fin 3) R)) : (𝒜 j) →ₐ[R] (𝒜 j) :=
  { sol_negChart W j hfix with
    commutes' := fun r =>
      RingHom.congr_fun (sol_negChart_comp_algebraMap W j hfix) r }

private theorem sol_awayi_comp_negMor (j : Fin 3)
    (hfix : negGradedHom (mk₃ (X j : MvPolynomial (Fin 3) R))
      = mk₃ (X j : MvPolynomial (Fin 3) R)) :
    ((coverE).f j : (coverE).X j ⟶ _) ≫ negMor
      = Spec.map (CommRingCat.ofHom (sol_negChart W j hfix)) ≫ (coverE).f j := by
  have key : ∀ (t : ℬ) (ht : t ∈ projModelGradingCR W.toProjective 1)
      (hst : negGradedHom (mk₃ (X j : MvPolynomial (Fin 3) R)) = t)
      (hpow : Submonoid.powers (mk₃ (X j : MvPolynomial (Fin 3) R))
        ≤ (Submonoid.powers t).comap negGradedHom),
      Proj.awayι (projModelGradingCR W.toProjective) t ht one_pos ≫ negMor
      = Spec.map (CommRingCat.ofHom
          (HomogeneousLocalization.map negGradedHom hpow
            : HomogeneousLocalization.Away (projModelGradingCR W.toProjective)
                (mk₃ (X j : MvPolynomial (Fin 3) R))
              →+* HomogeneousLocalization.Away (projModelGradingCR W.toProjective) t))
        ≫ Proj.awayι (projModelGradingCR W.toProjective) _
            (kw_lrChart_mkX_mem_one W j) one_pos := by
    intro t ht hst hpow
    subst hst
    exact Proj.awayι_comp_map negGradedHom
      (kw_lrAddNegDiag_negGradedHom_irrelevant_le W) one_pos
      (mk₃ (X j : MvPolynomial (Fin 3) R)) (kw_lrChart_mkX_mem_one W j)
  exact key _ (kw_lrChart_mkX_mem_one W j) hfix (by
    rintro y ⟨n, rfl⟩; exact Submonoid.mem_comap.mpr ⟨n, by rw [map_pow, hfix]⟩)

private theorem sol_hfix2 :
    negGradedHom (mk₃ (X 2 : MvPolynomial (Fin 3) R)) = mk₃ (X 2 : MvPolynomial (Fin 3) R) :=
  sol_negGradedHom_fix W 2 (Or.inr rfl)

section Field

variable (F : Type u) [Field F] [Algebra R F]

private theorem sol_aeval_chartEval (i : Fin 3) (ψ : (𝒜 i) →ₐ[R] F) :
    (aeval (kw_lrApt_chartEval W F i ψ) : MvPolynomial (Fin 3) R →ₐ[R] F)
      = ψ.comp (dehom i) := by
  refine MvPolynomial.algHom_ext fun m => ?_
  show aeval _ (X m) = ψ (aeval _ (X m))
  rw [aeval_X, aeval_X]; rfl

private theorem sol_eval_chartEval (i : Fin 3) (ψ : (𝒜 i) →ₐ[R] F)
    (p : MvPolynomial (Fin 3) R) :
    eval (kw_lrApt_chartEval W F i ψ) (MvPolynomial.map (algebraMap R F) p)
      = ψ (dehom i p) := by
  have h := congr_fun (congr_arg DFunLike.coe (sol_aeval_chartEval W F i ψ)) p
  rw [AlgHom.comp_apply] at h
  rw [MvPolynomial.eval_map, ← aeval_def, h]

end Field

theorem solution {R : Type u} [CommRing R]
    (W : WeierstrassCurve R) (F : Type u) [Field F] [Algebra R F] :
    ∃ ν : (HomogeneousLocalization.Away (projModelGradingCR W.toProjective)
          (Ideal.Quotient.mk (projModelHomogeneousIdealCR W.toProjective).toIdeal
            (MvPolynomial.X (2 : Fin 3) : MvPolynomial (Fin 3) R)))
        →ₐ[R] (HomogeneousLocalization.Away (projModelGradingCR W.toProjective)
          (Ideal.Quotient.mk (projModelHomogeneousIdealCR W.toProjective).toIdeal
            (MvPolynomial.X (2 : Fin 3) : MvPolynomial (Fin 3) R))),
      (∀ (ψ : (HomogeneousLocalization.Away (projModelGradingCR W.toProjective)
            (Ideal.Quotient.mk (projModelHomogeneousIdealCR W.toProjective).toIdeal
              (MvPolynomial.X (2 : Fin 3) : MvPolynomial (Fin 3) R))) →ₐ[R] F)
        (φ : SchemeHomOver (kw_lrAptb_tF (R := R) F) (projModelStrCR W.toProjective)),
        φ.1 = Spec.map (CommRingCat.ofHom ψ.toRingHom)
            ≫ (projModelAffineOpenCoverCR R W.toProjective).openCover.f (2 : Fin 3) →
        φ.1 ≫ kw_lrAddNegDiag_negMor W
          = Spec.map (CommRingCat.ofHom (ψ.comp ν).toRingHom)
            ≫ (projModelAffineOpenCoverCR R W.toProjective).openCover.f (2 : Fin 3))
      ∧ ∀ (ψ : (HomogeneousLocalization.Away (projModelGradingCR W.toProjective)
            (Ideal.Quotient.mk (projModelHomogeneousIdealCR W.toProjective).toIdeal
              (MvPolynomial.X (2 : Fin 3) : MvPolynomial (Fin 3) R))) →ₐ[R] F),
        kw_lrApt_chartEval W F 2 (ψ.comp ν)
          = (kw_lrApt_WF W F).neg (kw_lrApt_chartEval W F 2 ψ) := by
  refine ⟨sol_negChartA W 2 (sol_hfix2 W), fun ψ φ hfac => ?_, fun ψ => ?_⟩
  · rw [hfac, Category.assoc]
    refine (congrArg (Spec.map (CommRingCat.ofHom ψ.toRingHom) ≫ ·)
      (sol_awayi_comp_negMor W 2 (sol_hfix2 W))).trans ?_
    rw [← Category.assoc, ← Spec.map_comp, ← CommRingCat.ofHom_comp]
    rfl
  · funext k
    have h1 : (ψ.comp (sol_negChartA W 2 (sol_hfix2 W))) (kw_lrChart_gen W 2 k)
        = ψ (kw_lrChart_dehom W 2 (kw_lrAddNegDiag_negSubstGen W k)) := by
      show ψ (sol_negChart W 2 (sol_hfix2 W) (kw_lrChart_gen W 2 k)) = _
      rw [sol_negChart_gen]
    show (ψ.comp (sol_negChartA W 2 (sol_hfix2 W))) (kw_lrChart_gen W 2 k) = _
    rw [h1, ← sol_eval_chartEval W F 2 ψ]
    fin_cases k
    · simp [kw_lrAddNegDiag_negSubstGen, WeierstrassCurve.Projective.neg]
    · simp [kw_lrAddNegDiag_negSubstGen, WeierstrassCurve.Projective.neg,
        WeierstrassCurve.Projective.negY]
    · simp [kw_lrAddNegDiag_negSubstGen, WeierstrassCurve.Projective.neg]

end
