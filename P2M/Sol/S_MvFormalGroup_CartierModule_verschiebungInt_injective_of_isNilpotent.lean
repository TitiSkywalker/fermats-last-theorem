module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Homology.Additive
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.PartrecCode
import Mathlib.Computability.RegularExpressions
import Mathlib.Data.BitVec
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Jordan
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Binomial
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
import Definitions.Def_MvFormalGroup_CartierModule
import Definitions.Def_MvFormalGroup_CartierModuleHomothety
import Definitions.Def_MvFormalGroup_CartierModuleWittAction
public import Definitions.Def_MvFormalGroup_CartierModuleIntVerschiebung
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
namespace P2MW.S_MvFormalGroup_CartierModule_verschiebungInt_injective_of_isNilpotent

set_option autoImplicit false

universe u

noncomputable section

open MvPowerSeries

namespace VInjNilpSol

variable {R : Type u} [CommRing R]

theorem map_eq_of_forall_coeff_sub_mem {σ : Type*} (I : Ideal R) {a b : MvPowerSeries σ R}
    (h : ∀ e, coeff e a - coeff e b ∈ I) :
    map (Ideal.Quotient.mk I) a = map (Ideal.Quotient.mk I) b := by
  ext e
  rw [coeff_map, coeff_map, Ideal.Quotient.eq]
  exact h e

theorem coeff_sub_mem_of_map_eq {σ : Type*} (I : Ideal R) {a b : MvPowerSeries σ R}
    (h : map (Ideal.Quotient.mk I) a = map (Ideal.Quotient.mk I) b) (e : σ →₀ ℕ) :
    coeff e a - coeff e b ∈ I := by
  have h' := congrArg (coeff e) h
  rw [coeff_map, coeff_map, Ideal.Quotient.eq] at h'
  exact h'

theorem coeff_subst_sub_coeff_subst_mem {σ τ : Type*} (I : Ideal R)
    {a b : σ → MvPowerSeries τ R} (ha : HasSubst a) (hb : HasSubst b)
    (h : ∀ s e, coeff e (a s) - coeff e (b s) ∈ I) (f : MvPowerSeries σ R) (e : τ →₀ ℕ) :
    coeff e (subst a f) - coeff e (subst b f) ∈ I := by
  apply coeff_sub_mem_of_map_eq I
  rw [map_subst ha, map_subst hb]
  congr 1
  funext s
  exact map_eq_of_forall_coeff_sub_mem I (h s)

variable {p : ℕ} [hp : Fact p.Prime]

theorem coeff_frobPolyFam_sub_mem (n : ℕ) (e : ℕ →₀ ℕ) :
    coeff e (MvFormalGroup.WittLaw.frobPolyFam p R n) - coeff e (MvFormalGroup.WittLaw.frobFam p R n) ∈
      Ideal.span {(p : R)} := by
  rw [MvFormalGroup.WittLaw.frobPolyFam_apply, MvFormalGroup.WittLaw.frobPoly_eq_map,
    MvFormalGroup.WittLaw.frobFam_apply, MvPolynomial.coeff_coe, MvPolynomial.coeff_map,
    WittVector.frobeniusPoly, MvPolynomial.coeff_add, MvPolynomial.coeff_C_mul, map_add, map_mul]
  have hX : coeff e ((X n : MvPowerSeries ℕ R) ^ p) =
      Int.castRingHom R (MvPolynomial.coeff e ((MvPolynomial.X n : MvPolynomial ℕ ℤ) ^ p)) := by
    rw [← MvPolynomial.coeff_map, map_pow (MvPolynomial.map (Int.castRingHom R)), MvPolynomial.map_X,
      ← MvPolynomial.coeff_coe, MvPolynomial.coe_pow, MvPolynomial.coe_X]
  rw [hX, add_sub_cancel_left, eq_intCast, Int.cast_natCast]
  exact Ideal.mul_mem_right _ _ (Ideal.mem_span_singleton_self _)

theorem coeff_mem_span_pow_succ (k : ℕ) (φ : MvPowerSeries ℕ R)
    (hφ : ∀ e, coeff e φ ∈ Ideal.span {(p : R) ^ k})
    (hV : subst (MvFormalGroup.WittLaw.frobPolyFam p R) φ = 0) (e : ℕ →₀ ℕ) :
    coeff e φ ∈ Ideal.span {(p : R) ^ (k + 1)} := by

  have hc : ∀ e', ∃ c : R, c * (p : R) ^ k = coeff e' φ := fun e' =>
    Ideal.mem_span_singleton'.mp (hφ e')
  choose c hc using hc
  let g : MvPowerSeries ℕ R := fun e' => c e'
  have hg : φ = ((p : R) ^ k) • g := by
    ext e'
    rw [coeff_smul, ← hc e', mul_comm]
    rfl

  have hF := MvFormalGroup.WittLaw.hasSubst_frobPolyFam (p := p) (R := R)
  have hXp := MvFormalGroup.WittLaw.hasSubst_frobFam (p := p) (R := R)
  have h1 : subst (MvFormalGroup.WittLaw.frobPolyFam p R) φ =
      ((p : R) ^ k) • subst (MvFormalGroup.WittLaw.frobPolyFam p R) g := by
    rw [hg, subst_smul hF]

  obtain ⟨w, hw⟩ : ∃ w : R, coeff (p • e) (subst (MvFormalGroup.WittLaw.frobPolyFam p R) g) =
      coeff (p • e) (subst (MvFormalGroup.WittLaw.frobFam p R) g) + (p : R) * w := by
    have hmem := coeff_subst_sub_coeff_subst_mem (Ideal.span {(p : R)}) hF hXp
      (fun s e' => coeff_frobPolyFam_sub_mem (p := p) s e') g (p • e)
    obtain ⟨w, hw⟩ := Ideal.mem_span_singleton'.mp hmem
    exact ⟨w, by rw [mul_comm] at hw; rw [hw]; ring⟩

  have hexp : coeff (p • e) (subst (MvFormalGroup.WittLaw.frobFam p R) g) = coeff e g := by
    rw [MvFormalGroup.WittLaw.subst_frobFam, coeff_expand_smul]

  have h0 : ((p : R) ^ k) * (coeff e g + (p : R) * w) = 0 := by
    have h := congrArg (coeff (p • e)) h1
    rw [hV, map_zero, coeff_smul, hw, hexp] at h
    exact h.symm

  have hφe : coeff e φ = (p : R) ^ k * coeff e g := by
    rw [hg, coeff_smul]
  rw [hφe]
  have : (p : R) ^ k * coeff e g = -(w * (p : R) ^ (k + 1)) := by
    have h0' : (p : R) ^ k * coeff e g + (p : R) ^ (k + 1) * w = 0 := by
      rw [pow_succ]; linear_combination h0
    linear_combination h0'
  rw [this]
  exact Submodule.neg_mem _ (Ideal.mem_span_singleton'.mpr ⟨w, rfl⟩)

theorem coeff_mem_span_pow (φ : MvPowerSeries ℕ R)
    (hV : subst (MvFormalGroup.WittLaw.frobPolyFam p R) φ = 0) (k : ℕ) (e : ℕ →₀ ℕ) :
    coeff e φ ∈ Ideal.span {(p : R) ^ k} := by
  induction k generalizing e with
  | zero => rw [pow_zero, Ideal.span_singleton_one]; exact Submodule.mem_top
  | succ k ih => exact coeff_mem_span_pow_succ k φ ih hV e

theorem eq_zero_of_subst_frobPolyFam_eq_zero (hpn : IsNilpotent (p : R)) (φ : MvPowerSeries ℕ R)
    (hV : subst (MvFormalGroup.WittLaw.frobPolyFam p R) φ = 0) : φ = 0 := by
  obtain ⟨n, hn⟩ := hpn
  ext e
  have h := coeff_mem_span_pow φ hV n e
  rw [hn, Ideal.span_singleton_eq_bot.mpr rfl, Ideal.mem_bot] at h
  rw [h, coeff_zero]

end VInjNilpSol

end

open VInjNilpSol in
theorem solution
    (p : ℕ) [Fact p.Prime] {R : Type u} [CommRing R] (hp : IsNilpotent (p : R))
    {d : ℕ} (Φ : MvFormalGroup d R) [Φ.IsComm] :
    Function.Injective (MvFormalGroup.CartierModule.verschiebungInt (p := p) (Φ := Φ)) := by
  intro f g hfg
  have hV : MvFormalGroup.CartierModule.verschiebungInt (p := p) (Φ := Φ) (f - g) = 0 := by
    rw [map_sub, hfg, sub_self]
  have hzero : f - g = 0 := by
    apply MvFormalGroup.CartierModule.ext
    funext j
    have hj := congrArg (fun x => MvFormalGroup.CartierModule.toPowerSeries x j) hV
    simp only [MvFormalGroup.CartierModule.toPowerSeries_zero] at hj
    rw [MvFormalGroup.CartierModule.toPowerSeries_zero]
    exact eq_zero_of_subst_frobPolyFam_eq_zero hp _ hj
  exact sub_eq_zero.mp hzero

