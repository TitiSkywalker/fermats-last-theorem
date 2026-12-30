module
public import Definitions.Def_WeierstrassCurve_ProjModel_GroupLawVocabulary
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.AffineMonoid.UniqueSums
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Group.UniqueProds.VectorSpace
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Set.PowersetCard
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Subrepresentation
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.SetTheory.Descriptive.Tree
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Basic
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
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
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
namespace P2MW.S_WeierstrassProjModel_kw_lrChart_negY_gen_ne_zero

set_option autoImplicit false
set_option maxHeartbeats 6400000
set_option synthInstance.maxHeartbeats 1600000
set_option linter.unusedSimpArgs false

noncomputable section

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra WeierstrassProjModel
open MvPolynomial WeierstrassCurve HomogeneousLocalization
open scoped TensorProduct

universe u

attribute [local instance] MvPolynomial.gradedAlgebra
attribute [local instance] WeierstrassProjModel.kw_pbac_awayAlgebra

variable {R : Type u} [CommRing R] (W : WeierstrassCurve R)

set_option quotPrecheck false in
local notation "𝒜" i => HomogeneousLocalization.Away (projModelGradingCR W.toProjective)
  (Ideal.Quotient.mk (projModelHomogeneousIdealCR W.toProjective).toIdeal
    (X i : MvPolynomial (Fin 3) R))

set_option quotPrecheck false in
local notation "mk₃" => Ideal.Quotient.mk (projModelHomogeneousIdealCR W.toProjective).toIdeal

theorem aux_not_X2_dvd [Nontrivial R] :
    ¬ (X 2 : MvPolynomial (Fin 3) R) ∣ W.toProjective.polynomial := by
  intro hd
  have h := map_dvd (MvPolynomial.eval ![(1:R), 0, 0]) hd
  rw [show (MvPolynomial.eval ![(1:R), 0, 0]) (X 2 : MvPolynomial (Fin 3) R) = 0 from by simp,
    zero_dvd_iff,
    show (MvPolynomial.eval ![(1:R), 0, 0]) W.toProjective.polynomial = -1 from by
      rw [WeierstrassCurve.Projective.polynomial]; simp] at h
  exact neg_ne_zero.mpr one_ne_zero h

theorem aux_cancel_X2 [IsDomain R] (L : MvPolynomial (Fin 3) R) :
    ∀ n, W.toProjective.polynomial ∣ (X 2)^n * L → W.toProjective.polynomial ∣ L := by
  intro n
  induction n with
  | zero => rw [pow_zero, one_mul]; exact id
  | succ n ih =>
    rintro ⟨f, hf⟩
    have hXf : (X 2 : MvPolynomial (Fin 3) R) ∣ f :=
      ((MvPolynomial.X_prime (i := (2:Fin 3))).dvd_mul.mp
        ⟨(X 2)^n * L, by rw [← hf]; ring⟩).resolve_left (aux_not_X2_dvd W)
    obtain ⟨g, rfl⟩ := hXf
    refine ih ⟨g, mul_left_cancel₀ (MvPolynomial.X_ne_zero (2:Fin 3)) ?_⟩
    rw [pow_succ] at hf; linear_combination hf

theorem aux_eq_zero_of_coeff_two_one_dvd [IsDomain R] {p q : Polynomial R}
    (hp2 : p.coeff 2 = 1) (hq1 : q.natDegree ≤ 1) (hd : p ∣ q) : q = 0 := by
  by_contra hq0
  have hle := Polynomial.natDegree_le_of_dvd hd hq0
  have hp2' : 2 ≤ p.natDegree := Polynomial.le_natDegree_of_ne_zero (hp2 ▸ one_ne_zero)
  omega

theorem aux_eq_zero_of_coeff_three_dvd [IsDomain R] {p q : Polynomial R}
    (hp3 : p.coeff 3 = 1 ∨ p.coeff 3 = -1) (hq1 : q.natDegree ≤ 1) (hd : p ∣ q) : q = 0 := by
  by_contra hq0
  have hle := Polynomial.natDegree_le_of_dvd hd hq0
  have hc3 : p.coeff 3 ≠ 0 := by
    rcases hp3 with h | h
    · exact h ▸ one_ne_zero
    · exact h ▸ neg_ne_zero.mpr one_ne_zero
  have hp3' : 3 ≤ p.natDegree := Polynomial.le_natDegree_of_ne_zero hc3
  omega

theorem solution [IsDomain R] [W.IsElliptic] :
    (2 : (𝒜 (2 : Fin 3))) * kw_lrChart_gen W 2 1
      + (algebraMap R (𝒜 (2 : Fin 3)) W.a₁) * kw_lrChart_gen W 2 0
      + algebraMap R (𝒜 (2 : Fin 3)) W.a₃ ≠ 0 := by

  set L : MvPolynomial (Fin 3) R := C 2 * X 1 + C W.a₁ * X 0 + C W.a₃ * X 2 with hL
  have hg22 : kw_lrChart_gen W 2 (2:Fin 3) = 1 := by
    apply HomogeneousLocalization.val_injective
    rw [kw_lrChart_gen_val, HomogeneousLocalization.val_one]
    exact Localization.mk_self
      (⟨mk₃ (X 2 : MvPolynomial (Fin 3) R), 1, pow_one _⟩
        : Submonoid.powers (mk₃ (X 2 : MvPolynomial (Fin 3) R)))
  have hrewrite : (2 : (𝒜 (2:Fin 3))) * kw_lrChart_gen W 2 1
      + (algebraMap R (𝒜 (2:Fin 3)) W.a₁) * kw_lrChart_gen W 2 0
      + algebraMap R (𝒜 (2:Fin 3)) W.a₃
    = kw_lrChart_dehom W 2 L := by
    simp only [hL, kw_lrChart_dehom, map_add, map_mul, aeval_C, aeval_X, hg22, mul_one,
      map_ofNat]
  rw [hrewrite]

  have hLhom : L.IsHomogeneous 1 := by
    rw [hL]
    refine IsHomogeneous.add (IsHomogeneous.add ?_ ?_) ?_
    · exact (isHomogeneous_C (Fin 3) (2:R)).mul (isHomogeneous_X R 1)
    · exact (isHomogeneous_C (Fin 3) W.a₁).mul (isHomogeneous_X R 0)
    · exact (isHomogeneous_C (Fin 3) W.a₃).mul (isHomogeneous_X R 2)

  intro h
  have hval := congrArg
    (algebraMap (𝒜 (2:Fin 3)) (Localization.Away (mk₃ (X 2 : MvPolynomial (Fin 3) R)))) h
  rw [map_zero, HomogeneousLocalization.algebraMap_apply,
    kw_lrChart_dehom_isHomogeneous_val W 2 1 L hLhom,
    Localization.mk_eq_mk', IsLocalization.mk'_eq_zero_iff] at hval
  obtain ⟨⟨_, n, rfl⟩, hn⟩ := hval
  simp only at hn
  rw [← map_pow, ← map_mul, Ideal.Quotient.eq_zero_iff_mem,
    projModelHomogeneousIdealCR_toIdeal, Ideal.mem_span_singleton] at hn

  have hdvd : W.toProjective.polynomial ∣ L := aux_cancel_X2 W L n hn

  have hev1 := map_dvd (MvPolynomial.eval₂Hom Polynomial.C
      ![(0:Polynomial R), Polynomial.X, 1]) hdvd
  rw [show (MvPolynomial.eval₂Hom Polynomial.C ![(0:Polynomial R), Polynomial.X, 1])
        W.toProjective.polynomial
      = Polynomial.X^2 + Polynomial.C W.a₃ * Polynomial.X - Polynomial.C W.a₆ from by
        rw [WeierstrassCurve.Projective.polynomial]
        simp only [map_sub, map_add, map_mul, map_pow, MvPolynomial.eval₂Hom_X',
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons,
          Matrix.cons_val_two, Matrix.tail_cons, MvPolynomial.eval₂Hom_C]
        ring,
    show (MvPolynomial.eval₂Hom Polynomial.C ![(0:Polynomial R), Polynomial.X, 1]) L
      = Polynomial.C (2:R) * Polynomial.X + Polynomial.C W.a₃ from by
        rw [hL]
        simp only [map_add, map_mul, MvPolynomial.eval₂Hom_C, MvPolynomial.eval₂Hom_X',
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons,
          Matrix.cons_val_two, Matrix.tail_cons, mul_zero, zero_add, add_zero, mul_one]] at hev1
  have hL1z : Polynomial.C (2:R) * Polynomial.X + Polynomial.C W.a₃ = 0 :=
    aux_eq_zero_of_coeff_two_one_dvd
      (by simp [Polynomial.coeff_X_pow])
      (by
        refine (Polynomial.natDegree_add_le _ _).trans (max_le ?_ ?_)
        · exact (Polynomial.natDegree_C_mul_le _ _).trans Polynomial.natDegree_X.le
        · exact (Polynomial.natDegree_C _).trans_le (Nat.zero_le 1))
      hev1
  have h2 : (2 : R) = 0 := by
    have := congrArg (Polynomial.coeff · 1) hL1z
    simpa using this
  have ha₃ : W.a₃ = 0 := by
    have := congrArg (Polynomial.coeff · 0) hL1z
    simpa using this

  have hev2 := map_dvd (MvPolynomial.eval₂Hom Polynomial.C
      ![Polynomial.X, (0:Polynomial R), 0]) hdvd
  rw [show (MvPolynomial.eval₂Hom Polynomial.C ![Polynomial.X, (0:Polynomial R), 0])
        W.toProjective.polynomial
      = -Polynomial.X^3 from by
        rw [WeierstrassCurve.Projective.polynomial]
        simp only [map_sub, map_add, map_mul, map_pow, MvPolynomial.eval₂Hom_X',
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons,
          Matrix.cons_val_two, Matrix.tail_cons]
        ring,
    show (MvPolynomial.eval₂Hom Polynomial.C ![Polynomial.X, (0:Polynomial R), 0]) L
      = Polynomial.C W.a₁ * Polynomial.X from by
        rw [hL]
        simp only [map_add, map_mul, MvPolynomial.eval₂Hom_C, MvPolynomial.eval₂Hom_X',
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons,
          Matrix.cons_val_two, Matrix.tail_cons, mul_zero, add_zero, zero_add]] at hev2
  have hL2z : Polynomial.C W.a₁ * Polynomial.X = 0 :=
    aux_eq_zero_of_coeff_three_dvd
      (Or.inr (by simp))
      ((Polynomial.natDegree_C_mul_le _ _).trans Polynomial.natDegree_X.le)
      hev2
  have ha₁ : W.a₁ = 0 := by
    have := congrArg (Polynomial.coeff · 1) hL2z
    simpa using this

  have hΔ : W.Δ = 0 := by
    have hb : W.Δ = -64*W.a₂^3*W.a₆ + 16*W.a₂^2*W.a₄^2 - 64*W.a₄^3 - 432*W.a₆^2
        + 288*W.a₂*W.a₄*W.a₆ := by
      simp only [WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
        WeierstrassCurve.b₆, WeierstrassCurve.b₈, ha₁, ha₃]
      ring
    rw [hb]
    linear_combination (-32*W.a₂^3*W.a₆ + 8*W.a₂^2*W.a₄^2 - 32*W.a₄^3 - 216*W.a₆^2
      + 144*W.a₂*W.a₄*W.a₆) * h2
  exact W.isUnit_Δ.ne_zero hΔ

end
