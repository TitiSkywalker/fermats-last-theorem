module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.BitVec
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.Semilat
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.SetTheory.Lists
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_MvFormalGroup_CartierModule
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
namespace P2MW.S_MvFormalGroup_CartierModule_map_injective_of_finite_quotient

set_option autoImplicit false

noncomputable section

universe u

namespace P2mKcCartierIsogInj

open MvPowerSeries

theorem exists_X_pow_mem {k : Type u} [Field k] {σ : Type*} (I : Ideal (MvPowerSeries σ k))
    (hfin : Module.Finite k (MvPowerSeries σ k ⧸ I)) (i : σ) :
    ∃ r : ℕ, (X i : MvPowerSeries σ k) ^ r ∈ I := by
  classical
  set A := MvPowerSeries σ k

  haveI : Algebra.IsIntegral k (A ⧸ I) := Algebra.IsIntegral.of_finite k (A ⧸ I)
  have hint : IsIntegral k (Ideal.Quotient.mk I (X i : A)) := Algebra.IsIntegral.isIntegral _
  obtain ⟨P, hPmonic, hP⟩ := hint
  have hP0 : P ≠ 0 := hPmonic.ne_zero

  have hPmem : Polynomial.aeval (X i : A) P ∈ I := by
    rw [← Ideal.Quotient.eq_zero_iff_mem]
    have h := Polynomial.aeval_algHom_apply (Ideal.Quotient.mkₐ k I) (X i : A) P
    rw [Ideal.Quotient.mkₐ_eq_mk] at h
    rw [← h]
    rwa [← Polynomial.aeval_def] at hP

  set r := P.natTrailingDegree with hr
  have hdvd : (Polynomial.X : Polynomial k) ^ r ∣ P := by
    rw [Polynomial.X_pow_dvd_iff]
    intro m hm
    exact Polynomial.coeff_eq_zero_of_lt_natTrailingDegree hm
  obtain ⟨U, hU⟩ := hdvd
  have hU0 : U.coeff 0 ≠ 0 := by
    have h1 : P.coeff r = U.coeff 0 := by
      rw [hU, Polynomial.coeff_X_pow_mul', if_pos le_rfl, Nat.sub_self]
    rw [← h1]
    exact Polynomial.trailingCoeff_nonzero_iff_nonzero.mpr hP0

  have hunit : IsUnit (Polynomial.aeval (X i : A) U) := by
    rw [MvPowerSeries.isUnit_iff_constantCoeff]
    have hc : constantCoeff (Polynomial.aeval (X i : A) U) = U.coeff 0 := by
      rw [Polynomial.aeval_def, Polynomial.hom_eval₂, constantCoeff_X, Polynomial.eval₂_at_zero]
      have hcomp : (constantCoeff : A →+* k).comp (algebraMap k A) = RingHom.id k := by
        ext c
        show constantCoeff (algebraMap k (MvPowerSeries σ k) c) = c
        rw [MvPowerSeries.algebraMap_apply, Algebra.algebraMap_self, RingHom.id_apply, constantCoeff_C]
      rw [hcomp, RingHom.id_apply]
    rw [hc]
    exact isUnit_iff_ne_zero.mpr hU0
  refine ⟨r, ?_⟩
  have hmem : (X i : A) ^ r * Polynomial.aeval (X i : A) U ∈ I := by
    have : Polynomial.aeval (X i : A) P = (X i : A) ^ r * Polynomial.aeval (X i : A) U := by
      rw [hU, map_mul, map_pow, Polynomial.aeval_X]
    rw [← this]
    exact hPmem
  exact (Ideal.mul_unit_mem_iff_mem I hunit).mp hmem

theorem exists_forall_X_pow_mem {k : Type u} [Field k] {σ : Type*} [Fintype σ]
    (I : Ideal (MvPowerSeries σ k)) (hfin : Module.Finite k (MvPowerSeries σ k ⧸ I)) :
    ∃ s : ℕ, ∀ i : σ, (X i : MvPowerSeries σ k) ^ s ∈ I := by
  classical
  choose r hr using exists_X_pow_mem I hfin
  refine ⟨Finset.univ.sup r, fun i => ?_⟩
  exact Ideal.pow_mem_of_pow_mem I (hr i) (Finset.le_sup (Finset.mem_univ i))

variable {p : ℕ} [Fact p.Prime] {R : Type u} [CommRing R] {d d' : ℕ}

theorem map_injective_of_X_pow_mem [IsDomain R] {Φ : MvFormalGroup d R} [Φ.IsComm]
    {Φ' : MvFormalGroup d' R} [Φ'.IsComm] (φ : Φ.Hom Φ') (s : ℕ)
    (hs : ∀ i : Fin d, (X i : MvPowerSeries (Fin d) R) ^ s ∈ Ideal.span (Set.range φ.toPowerSeries)) :
    Function.Injective (MvFormalGroup.CartierModule.map (p := p) φ) := by
  rw [injective_iff_map_eq_zero]
  intro f hf

  set S : MvPowerSeries (Fin d) R →ₐ[R] MvPowerSeries ℕ R := substAlgHom f.hasSubst_toPowerSeries
    with hSdef
  have hφ : ∀ j : Fin d', S (φ.toPowerSeries j) = 0 := by
    intro j
    have h := congrArg (fun g : MvFormalGroup.CartierModule p Φ' => g.toPowerSeries j) hf
    simp only [MvFormalGroup.CartierModule.toPowerSeries_map] at h
    rw [hSdef, substAlgHom_apply]
    exact h
  have hker : Ideal.span (Set.range φ.toPowerSeries) ≤ RingHom.ker S.toRingHom := by
    rw [Ideal.span_le]
    rintro _ ⟨j, rfl⟩
    exact hφ j
  apply MvFormalGroup.CartierModule.ext
  funext i
  have hi : S ((X i : MvPowerSeries (Fin d) R) ^ (s + 1)) = 0 := by
    apply hker
    rw [pow_succ']
    exact Ideal.mul_mem_left _ _ (hs i)
  rw [map_pow, hSdef, substAlgHom_apply, subst_X f.hasSubst_toPowerSeries] at hi
  exact (pow_eq_zero_iff (Nat.succ_ne_zero s)).mp hi

end P2mKcCartierIsogInj

open P2mKcCartierIsogInj in

theorem solution
    (p : ℕ) [Fact p.Prime] {k : Type u} [Field k] {d d' : ℕ}
    (Φ : MvFormalGroup d k) [Φ.IsComm] (Φ' : MvFormalGroup d' k) [Φ'.IsComm] (φ : Φ.Hom Φ')
    (hfin : Module.Finite k
      (MvPowerSeries (Fin d) k ⧸ Ideal.span (Set.range φ.toPowerSeries))) :
    Function.Injective (MvFormalGroup.CartierModule.map (p := p) φ) := by
  obtain ⟨s, hs⟩ := exists_forall_X_pow_mem _ hfin
  exact map_injective_of_X_pow_mem φ s hs

end
