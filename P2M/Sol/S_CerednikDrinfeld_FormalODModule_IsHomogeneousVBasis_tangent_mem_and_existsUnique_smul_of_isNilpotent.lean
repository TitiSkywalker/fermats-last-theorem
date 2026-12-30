module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.CommHopfAlgCat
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
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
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
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.PartrecCode
import Mathlib.Computability.RegularExpressions
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.IsPerfect
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Jordan
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Defs
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Binomial
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.DiscreteValuationRing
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
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
import Definitions.Def_MvFormalGroup_CartierModule
import Definitions.Def_MvFormalGroup_CartierModuleHomothety
import Definitions.Def_MvFormalGroup_CartierModuleWittAction
import Definitions.Def_MvFormalGroup_CartierModuleIntVerschiebung
import Definitions.Def_MvFormalGroup_CartierModuleBaseChange
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Definitions.Def_CerednikDrinfeld_CartierGradedPiece
public import Definitions.Def_CerednikDrinfeld_CartierStructureConstants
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
namespace P2MW.S_CerednikDrinfeld_FormalODModule_IsHomogeneousVBasis_tangent_mem_and_existsUnique_smul_of_isNilpotent

set_option autoImplicit false

universe u

open Matrix MvFormalGroup MvFormalGroup.CartierModule CerednikDrinfeld

namespace LieVBasisAux

theorem frobenius_teichmuller {p : ℕ} [Fact p.Prime] {k : Type*} [CommRing k] [CharP k p] (c : k) :
    WittVector.frobenius (WittVector.teichmuller p c) = WittVector.teichmuller p (c ^ p) := by
  ext n
  rw [WittVector.coeff_frobenius_charP]
  cases n with
  | zero => rw [WittVector.teichmuller_coeff_zero, WittVector.teichmuller_coeff_zero]
  | succ n =>
    rw [WittVector.teichmuller_coeff_pos p _ _ (Nat.succ_pos n),
      WittVector.teichmuller_coeff_pos p _ _ (Nat.succ_pos n), zero_pow (Fact.out : p.Prime).ne_zero]

theorem exists_pow_ne (p : ℕ) [hp : Fact p.Prime] : ∃ ζ : GaloisField p 2, ζ ^ p ≠ ζ := by
  by_contra hall
  push Not at hall
  letI : Fintype (GaloisField p 2) := Fintype.ofFinite _
  have hcard : Fintype.card (GaloisField p 2) = p ^ 2 := by
    rw [Fintype.card_eq_nat_card, GaloisField.card p 2 two_ne_zero]
  have hdeg : (Polynomial.X ^ p - Polynomial.X : Polynomial (GaloisField p 2)).natDegree = p := by
    rw [Polynomial.natDegree_sub_eq_left_of_natDegree_lt, Polynomial.natDegree_X_pow]
    rw [Polynomial.natDegree_X_pow, Polynomial.natDegree_X]
    exact hp.out.one_lt
  have hf0 : (Polynomial.X ^ p - Polynomial.X : Polynomial (GaloisField p 2)) ≠ 0 := by
    intro h
    rw [h, Polynomial.natDegree_zero] at hdeg
    exact hp.out.ne_zero hdeg.symm
  have hsub : (Finset.univ : Finset (GaloisField p 2)).val ⊆
      (Polynomial.X ^ p - Polynomial.X : Polynomial (GaloisField p 2)).roots := by
    intro x _
    rw [Polynomial.mem_roots hf0, Polynomial.IsRoot, Polynomial.eval_sub, Polynomial.eval_pow,
      Polynomial.eval_X, hall x, sub_self]
  have hle := Polynomial.card_le_degree_of_subset_roots hsub
  rw [Finset.card_univ, hcard, hdeg, pow_two] at hle
  have h1 := hp.out.one_lt
  nlinarith

theorem mulVec_eq_smul_of_teichmuller {p : ℕ} [Fact p.Prime] {k : Type*} [CommRing k] [CharP k p]
    [PerfectRing k p] {B : Type*} [CommRing B] {n : Type*} [Fintype n] [DecidableEq n]
    (ρ : WittVector p k →+* Matrix n n B) (χ : WittVector p k →+* B) (hB : IsNilpotent (p : B))
    (v : n → B)
    (h : ∀ c : k, ρ (WittVector.teichmuller p c) *ᵥ v = χ (WittVector.teichmuller p c) • v)
    (a : WittVector p k) : ρ a *ᵥ v = χ a • v := by
  let S : Subring (WittVector p k) :=
    { carrier := {a | ρ a *ᵥ v = χ a • v}
      mul_mem' := fun {a b} ha hb => by
        simp only [Set.mem_setOf_eq] at ha hb ⊢
        rw [map_mul, map_mul, ← Matrix.mulVec_mulVec, hb, Matrix.mulVec_smul, ha, smul_smul,
          mul_comm]
      one_mem' := by simp only [Set.mem_setOf_eq, map_one, Matrix.one_mulVec, one_smul]
      add_mem' := fun {a b} ha hb => by
        simp only [Set.mem_setOf_eq] at ha hb ⊢
        rw [map_add, map_add, Matrix.add_mulVec, ha, hb, add_smul]
      zero_mem' := by simp only [Set.mem_setOf_eq, map_zero, Matrix.zero_mulVec, zero_smul]
      neg_mem' := fun {a} ha => by
        simp only [Set.mem_setOf_eq] at ha ⊢
        rw [map_neg, map_neg, Matrix.neg_mulVec, ha, neg_smul] }
  obtain ⟨N, hN⟩ := hB
  have hpB : (p : B) ^ (N + 1) = 0 := by rw [pow_succ, hN, zero_mul]
  have hpS : (p : WittVector p k) ∈ S := natCast_mem S p
  have hrest : ∀ c : WittVector p k, (p : WittVector p k) ^ (N + 1) * c ∈ S := by
    intro c
    show ρ _ *ᵥ v = χ _ • v
    rw [map_mul, map_pow, map_natCast, ← Matrix.mulVec_mulVec, ← Nat.cast_pow, Matrix.natCast_mulVec,
      Nat.cast_pow, hpB, zero_smul, map_mul, map_pow, map_natCast, hpB, zero_mul, zero_smul]
  obtain ⟨c, hc⟩ := WittVector.dvd_sub_sum_teichmuller_iterateFrobeniusEquiv_coeff a N
  rw [sub_eq_iff_eq_add] at hc
  change a ∈ S
  rw [hc]
  exact S.add_mem (hrest c)
    (S.sum_mem fun i _ => S.mul_mem (h _) (S.pow_mem hpS i))

end LieVBasisAux

open LieVBasisAux in
theorem solution
    (p : ℕ) [Fact p.Prime] {B : Type u} [CommRing B] (j : CerednikDrinfeld.Zp2 p →+* B) (hB : IsNilpotent (p : B))
    (X : CerednikDrinfeld.FormalODModule p B)
    (γ : Fin 2 → MvFormalGroup.CartierModule p X.F) (hγ : X.IsHomogeneousVBasis j γ) :
    (MvFormalGroup.CartierModule.tangent (γ 0) ∈ X.lieZero j ∧
      MvFormalGroup.CartierModule.tangent (γ 1) ∈ X.lieOne j) ∧
    (∀ v ∈ X.lieZero j, ∃! b : B, v = b • MvFormalGroup.CartierModule.tangent (γ 0)) ∧
    (∀ v ∈ X.lieOne j, ∃! b : B, v = b • MvFormalGroup.CartierModule.tangent (γ 1)) ∧
    IsCompl (X.lieZero j) (X.lieOne j) := by
  classical

  obtain ⟨ρ, hρ⟩ : ∃ ρ : Zp2 p →+* Matrix (Fin 2) (Fin 2) B, ∀ a, ρ a = linearPart (X.act a) :=
    ⟨(linearPartHom X.F).comp X.actRingHom, fun _ => rfl⟩
  have hlie : ∀ a v, X.lieAct a v = ρ a *ᵥ v := fun a v => by rw [hρ]; rfl
  have mem0 : ∀ v, v ∈ X.lieZero j ↔ ∀ a, ρ a *ᵥ v = j a • v := fun v => by
    rw [FormalODModule.lieZero, Submodule.mem_iInf]
    refine forall_congr' fun a => ?_
    rw [LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply,
      sub_eq_zero, hlie]
  have mem1 : ∀ v, v ∈ X.lieOne j ↔ ∀ a, ρ a *ᵥ v = j (WittVector.frobenius a) • v := fun v => by
    rw [FormalODModule.lieOne, Submodule.mem_iInf]
    refine forall_congr' fun a => ?_
    rw [LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply,
      sub_eq_zero, hlie]

  obtain ⟨T, hTdef⟩ : ∃ T : Matrix (Fin 2) (Fin 2) B, T = Matrix.of (fun i k => tangent (γ i) k) :=
    ⟨_, rfl⟩
  have hT : IsUnit T.det := by rw [hTdef]; exact hγ.2
  have hrow : ∀ i, tangent (γ i) = T i := fun i => by rw [hTdef]; rfl
  rw [hrow 0, hrow 1]

  have eig : ∀ (i : Fin 2) (c : GaloisField p 2),
      ρ (WittVector.teichmuller p c) *ᵥ T i =
        (j (WittVector.teichmuller p c) ^ p ^ (i : ℕ)) • T i := by
    intro i c
    have h := congrArg tangent ((FormalODModule.mem_gradedPiece_iff X j i (γ i)).mp (hγ.1 i) c)
    rw [endAct_apply, tangent_map, tangent_homothety, FormalODModule.actEnd_toPowerSeries,
      hrow i] at h
    rw [hρ]
    exact h

  have h0 : ∀ a, ρ a *ᵥ T 0 = j a • T 0 :=
    mulVec_eq_smul_of_teichmuller ρ j hB (T 0) fun c => by
      have e := eig 0 c
      simp only [Fin.val_zero, pow_zero, pow_one] at e
      exact e
  have h1 : ∀ a, ρ a *ᵥ T 1 = j (WittVector.frobenius a) • T 1 := fun a =>
    mulVec_eq_smul_of_teichmuller ρ (j.comp WittVector.frobenius) hB (T 1) (fun c => by
      have e := eig 1 c
      simp only [Fin.val_one, pow_one] at e
      rw [RingHom.comp_apply, frobenius_teichmuller, map_pow, map_pow]
      exact e) a
  have ht0mem : T 0 ∈ X.lieZero j := (mem0 _).mpr h0
  have ht1mem : T 1 ∈ X.lieOne j := (mem1 _).mpr h1

  obtain ⟨ζ, hζ⟩ := exists_pow_ne p
  have hd : IsUnit (j (WittVector.teichmuller p ζ) -
      j (WittVector.frobenius (WittVector.teichmuller p ζ))) := by
    rw [← map_sub]
    refine IsUnit.map j (WittVector.isUnit_of_coeff_zero_ne_zero _ ?_)
    rw [← WittVector.constantCoeff_apply, map_sub, WittVector.constantCoeff_apply,
      WittVector.constantCoeff_apply, frobenius_teichmuller, WittVector.teichmuller_coeff_zero,
      WittVector.teichmuller_coeff_zero]
    exact sub_ne_zero.mpr hζ.symm
  set a0 := WittVector.teichmuller p ζ with ha0

  have vecMul2 : ∀ b : Fin 2 → B, b ᵥ* T = b 0 • T 0 + b 1 • T 1 := fun b => by
    ext k
    simp [Matrix.vecMul, Fin.sum_univ_two]
  have hspan : ∀ v : Fin 2 → B, v = (v ᵥ* T⁻¹) 0 • T 0 + (v ᵥ* T⁻¹) 1 • T 1 := fun v => by
    rw [← vecMul2, Matrix.vecMul_vecMul, Matrix.nonsing_inv_mul T hT, Matrix.vecMul_one]
  have huniq : ∀ x0 x1 y0 y1 : B, x0 • T 0 + x1 • T 1 = y0 • T 0 + y1 • T 1 →
      x0 = y0 ∧ x1 = y1 := by
    intro x0 x1 y0 y1 h
    have e1 : ![x0, x1] ᵥ* T = x0 • T 0 + x1 • T 1 := by rw [vecMul2]; simp
    have e2 : ![y0, y1] ᵥ* T = y0 • T 0 + y1 • T 1 := by rw [vecMul2]; simp
    have h' : ![x0, x1] ᵥ* T ᵥ* T⁻¹ = ![y0, y1] ᵥ* T ᵥ* T⁻¹ := by rw [e1, e2, h]
    rw [Matrix.vecMul_vecMul, Matrix.vecMul_vecMul, Matrix.mul_nonsing_inv T hT, Matrix.vecMul_one,
      Matrix.vecMul_one] at h'
    exact ⟨congrFun h' 0, congrFun h' 1⟩

  have cl2 : ∀ v ∈ X.lieZero j, ∃! b : B, v = b • T 0 := by
    intro v hv
    rw [mem0] at hv
    have hv' := hspan v
    have lhs : ρ a0 *ᵥ v = ((v ᵥ* T⁻¹) 0 * j a0) • T 0 +
        ((v ᵥ* T⁻¹) 1 * j (WittVector.frobenius a0)) • T 1 := by
      conv_lhs => rw [hv']
      rw [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul, h0, h1, smul_smul, smul_smul]
    have rhs : j a0 • v = (j a0 * (v ᵥ* T⁻¹) 0) • T 0 + (j a0 * (v ᵥ* T⁻¹) 1) • T 1 := by
      conv_lhs => rw [hv']
      rw [smul_add, smul_smul, smul_smul]
    obtain ⟨-, h2⟩ := huniq _ _ _ _ (lhs.symm.trans ((hv a0).trans rhs))
    have hb1 : (v ᵥ* T⁻¹) 1 = 0 := by
      have : (j a0 - j (WittVector.frobenius a0)) * (v ᵥ* T⁻¹) 1 = 0 := by
        rw [sub_mul, mul_comm (j (WittVector.frobenius a0)), h2, sub_self]
      exact hd.mul_right_eq_zero.mp this
    have hv0 : v = (v ᵥ* T⁻¹) 0 • T 0 := by
      rw [hb1, zero_smul, add_zero] at hv'
      exact hv'
    refine ⟨(v ᵥ* T⁻¹) 0, hv0, fun b' hb' => ?_⟩
    exact (huniq b' 0 _ 0 (by rw [zero_smul, add_zero, add_zero, ← hb', ← hv0])).1

  have cl3 : ∀ v ∈ X.lieOne j, ∃! b : B, v = b • T 1 := by
    intro v hv
    rw [mem1] at hv
    have hv' := hspan v
    have lhs : ρ a0 *ᵥ v = ((v ᵥ* T⁻¹) 0 * j a0) • T 0 +
        ((v ᵥ* T⁻¹) 1 * j (WittVector.frobenius a0)) • T 1 := by
      conv_lhs => rw [hv']
      rw [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul, h0, h1, smul_smul, smul_smul]
    have rhs : j (WittVector.frobenius a0) • v = (j (WittVector.frobenius a0) * (v ᵥ* T⁻¹) 0) • T 0 +
        (j (WittVector.frobenius a0) * (v ᵥ* T⁻¹) 1) • T 1 := by
      conv_lhs => rw [hv']
      rw [smul_add, smul_smul, smul_smul]
    obtain ⟨h2, -⟩ := huniq _ _ _ _ (lhs.symm.trans ((hv a0).trans rhs))
    have hb0 : (v ᵥ* T⁻¹) 0 = 0 := by
      have : (j a0 - j (WittVector.frobenius a0)) * (v ᵥ* T⁻¹) 0 = 0 := by
        rw [sub_mul, mul_comm (j a0), h2, sub_self]
      exact hd.mul_right_eq_zero.mp this
    have hv1 : v = (v ᵥ* T⁻¹) 1 • T 1 := by
      rw [hb0, zero_smul, zero_add] at hv'
      exact hv'
    refine ⟨(v ᵥ* T⁻¹) 1, hv1, fun b' hb' => ?_⟩
    exact (huniq 0 b' 0 _ (by rw [zero_smul, zero_add, zero_add, ← hb', ← hv1])).2

  have cl4 : IsCompl (X.lieZero j) (X.lieOne j) := by
    refine isCompl_iff.mpr ⟨?_, ?_⟩
    · rw [Submodule.disjoint_def]
      intro v hv0 hv1
      rw [mem0] at hv0
      rw [mem1] at hv1
      have : (j a0 - j (WittVector.frobenius a0)) • v = 0 := by
        rw [sub_smul, ← hv0 a0, ← hv1 a0, sub_self]
      exact hd.smul_left_cancel.mp (by rw [this, smul_zero])
    · rw [codisjoint_iff, Submodule.eq_top_iff']
      intro v
      rw [Submodule.mem_sup]
      exact ⟨_, Submodule.smul_mem _ _ ht0mem, _, Submodule.smul_mem _ _ ht1mem, (hspan v).symm⟩
  exact ⟨⟨ht0mem, ht1mem⟩, cl2, cl3, cl4⟩
