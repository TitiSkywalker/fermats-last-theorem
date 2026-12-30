module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.ExteriorPower
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Lie.Cochain
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Convex.SimplicialComplex.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.WithTerminal.FinCategory
import Mathlib.Combinatorics.Additive.VerySmallDoubling
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Derangements.Finite
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Hypergraph.Basic
import Mathlib.Combinatorics.Quiver.Subquiver
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.SemistandardTableau
import Mathlib.Computability.Language
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Fintype.Shrink
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Convex.ConvexSpace.AffineMap
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.FreeGroup.IsFreeGroup
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.GroupExtension.Defs
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.Perm.Centralizer
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.AddContent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Definability
import Mathlib.ModelTheory.ElementaryMaps
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Nucleus
import Mathlib.Order.Shrink
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.ProbabilityMassFunction.Basic
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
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
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Convenient.ContinuousMapGeneratedBy
import Mathlib.Topology.Hom.Open
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Hom.Esakia
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Definitions.Def_CerednikDrinfeld_GradedCartierModuleData
public import Definitions.Def_CerednikDrinfeld_GradedCartierNModule
import Definitions.Def_MvFormalGroup_CartierModuleIntVerschiebung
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
namespace P2MW.S_CerednikDrinfeld_GradedCartierModuleData_phi_iterate_three_eq_zero_of_nMap_eq_zero_of_sq_eq_zero

set_option autoImplicit false

namespace C7Proof

open CerednikDrinfeld CerednikDrinfeld.GradedCartierModuleData

variable {p : ℕ} [hp : Fact p.Prime] {B B' : Type} [CommRing B] [CommRing B']

theorem sq_eq_zero_of_mem {φ : B →+* B'} (hI2 : RingHom.ker φ * RingHom.ker φ = ⊥) {a : B}
    (ha : a ∈ RingHom.ker φ) : a * a = 0 := by
  have h : a * a ∈ RingHom.ker φ * RingHom.ker φ := Ideal.mul_mem_mul ha ha
  rw [hI2] at h
  exact (Submodule.mem_bot B).mp h

theorem pow_p_eq_zero {a : B} (ha : a * a = 0) : a ^ p = 0 :=
  pow_eq_zero_of_le hp.out.two_le (by rw [pow_two]; exact ha)

theorem frobenius_teichmuller_eq_zero {a : B} (ha : a * a = 0) :
    WittVector.frobenius (WittVector.teichmuller p a) = 0 := by
  rw [WittVector.frobenius_teichmuller_eq, pow_p_eq_zero ha, WittVector.teichmuller_zero]

theorem natCast_mul_teichmuller_eq_zero {a : B} (hpa : (p : B) * a = 0) (ha : a * a = 0) :
    (p : WittVector p B) * WittVector.teichmuller p a = 0 := by
  set q : WittVector p B := (p : WittVector p B) - WittVector.teichmuller p (p : B) with hq
  have hq0 : q.coeff 0 = 0 := by
    have h1 : (p : WittVector p B).coeff 0 = (p : B) :=
      map_natCast (WittVector.constantCoeff : WittVector p B →+* B) p
    have h2 : q.coeff 0 = (p : WittVector p B).coeff 0 - (WittVector.teichmuller p (p : B)).coeff 0 :=
      map_sub (WittVector.constantCoeff : WittVector p B →+* B) _ _
    rw [h2, h1, WittVector.teichmuller_coeff_zero, sub_self]
  have hqV : WittVector.verschiebung (q.shift 1) = q := by
    rw [WittVector.verschiebung_shift q 0 (fun i hi => by
      have hi0 : i = 0 := by omega
      subst hi0
      exact hq0)]
    ext k
    rw [WittVector.shift_coeff, zero_add]
  have hp' : (p : WittVector p B) = WittVector.teichmuller p (p : B) + q := by
    rw [hq]; abel
  rw [hp', add_mul, ← map_mul, hpa, WittVector.teichmuller_zero, zero_add, ← hqV,
    ← WittVector.verschiebung_mul_frobenius, frobenius_teichmuller_eq_zero ha, mul_zero, map_zero]

section Datum

variable {j : Zp2 p →+* B} {φ : B →+* B'}
variable {D : GradedCartierModuleData p B j} {D' : GradedCartierModuleData p B' (φ.comp j)}

theorem iterate_verschiebung_zero (N : ℕ) : (⇑D.verschiebung)^[N] (0 : D.M) = 0 :=
  iterate_map_zero D.verschiebung N

theorem ker_step {f : D.M →+ D'.M} (hf : IsBaseChangeAlong φ D D' f) {γ : Fin 2 → D.M}
    (hγ : D.IsHomogeneousVBasis γ) (hγ' : D'.IsHomogeneousVBasis (fun i => f (γ i)))
    (m : D.M) (y' : D'.M) (h : f m = D'.verschiebung y') :
    ∃ (a : Fin 2 → B) (x' : D.M), (∀ i, φ (a i) = 0) ∧ f x' = y' ∧
      m = (∑ i : Fin 2, WittVector.teichmuller p (a i) • γ i) + D.verschiebung x' := by
  obtain ⟨⟨c, y⟩, hm, -⟩ := hγ.2 m

  have hfm : f m = (∑ i : Fin 2, WittVector.teichmuller p (φ (c i)) • f (γ i)) +
      D'.verschiebung (f y) := by
    rw [hm, map_add, map_sum, hf.2.2.1]
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [hf.1, WittVector.map_teichmuller]

  have hfm' : f m = (∑ i : Fin 2, WittVector.teichmuller p ((fun _ => (0 : B')) i) • f (γ i)) +
      D'.verschiebung y' := by
    rw [h]
    simp only [WittVector.teichmuller_zero, zero_smul, Finset.sum_const_zero, zero_add]
  obtain ⟨cy, hcy, huniq⟩ := hγ'.2 (f m)
  have e1 : ((fun i => φ (c i)), f y) = cy := huniq _ hfm
  have e2 : ((fun _ => (0 : B')), y') = cy := huniq _ hfm'
  have e := e1.trans e2.symm
  refine ⟨c, y, fun i => ?_, ?_, hm⟩
  · exact congrFun (congrArg Prod.fst e) i
  · exact congrArg Prod.snd e

theorem L_teichmuller_smul_eq_zero {L : D.M →+ D.NMod} (hL : D.IsCartierLMap L) {a : B}
    (ha : a * a = 0) (x : D.M) : L (WittVector.teichmuller p a • x) = 0 := by
  rw [hL.map_smul, frobenius_teichmuller_eq_zero ha, zero_smul]

theorem L_ker_shape {L : D.M →+ D.NMod} (hL : D.IsCartierLMap L) {γ : Fin 2 → D.M}
    {a : Fin 2 → B} (ha : ∀ i, a i * a i = 0) (x' : D.M) :
    L ((∑ i : Fin 2, WittVector.teichmuller p (a i) • γ i) + D.verschiebung x') =
      D.nMk (D.varpi x', 0) := by
  rw [map_add, map_sum, hL.map_verschiebung]
  have h0 : ∑ i : Fin 2, L (WittVector.teichmuller p (a i) • γ i) = 0 :=
    Finset.sum_eq_zero fun i _ => L_teichmuller_smul_eq_zero hL (ha i) (γ i)
  rw [h0, zero_add]

theorem nsmul_p_eq_zero_of_ker {f : D.M →+ D'.M} (hf : IsBaseChangeAlong φ D D' f)
    (hI2 : RingHom.ker φ * RingHom.ker φ = ⊥) (hIp : ∀ x ∈ RingHom.ker φ, (p : B) * x = 0)
    (hD : D.IsSpecialCartierModule) {γ : Fin 2 → D.M}
    (hγ : D.IsHomogeneousVBasis γ) (hγ' : D'.IsHomogeneousVBasis (fun i => f (γ i)))
    (x : D.M) (hx : f x = 0) : (p : ℕ) • x = 0 := by

  have key : ∀ N : ℕ, ∀ x : D.M, f x = 0 → ∃ t : D.M, (p : ℕ) • x = (⇑D.verschiebung)^[N] t := by
    intro N
    induction N with
    | zero => exact fun x _ => ⟨(p : ℕ) • x, rfl⟩
    | succ N ih =>
      intro x hx
      obtain ⟨a, x', ha, hx', hxe⟩ :=
        ker_step hf hγ hγ' x 0 (by rw [hx, map_zero])
      obtain ⟨t, ht⟩ := ih x' hx'
      refine ⟨t, ?_⟩
      have hdig : ∀ i, (p : ℕ) • (WittVector.teichmuller p (a i) • γ i) = 0 := fun i => by
        rw [← Nat.cast_smul_eq_nsmul (WittVector p B), smul_smul,
          natCast_mul_teichmuller_eq_zero (hIp _ (ha i)) (sq_eq_zero_of_mem hI2 (ha i)), zero_smul]
      rw [hxe, smul_add, Finset.smul_sum, Finset.sum_eq_zero (fun i _ => hdig i), zero_add,
        ← map_nsmul, ht, Function.iterate_succ_apply']

  obtain ⟨s, hs, huniq⟩ := hD.2 (fun _ => (0 : D.M))
  have h1 : (p : ℕ) • x = s := huniq _ (fun N => by
    obtain ⟨t, ht⟩ := key N x hx
    refine ⟨t, ?_⟩
    rw [ht, Finset.sum_eq_zero (fun m _ => iterate_verschiebung_zero m), zero_add])
  have h2 : (0 : D.M) = s := huniq _ (fun N => ⟨0, by
    rw [Finset.sum_eq_zero (fun m _ => iterate_verschiebung_zero m), iterate_verschiebung_zero,
      zero_add]⟩)
  rw [h1, ← h2]

end Datum

end C7Proof

open CerednikDrinfeld CerednikDrinfeld.GradedCartierModuleData C7Proof in
theorem solution
    (p : ℕ) [Fact p.Prime] {B B' : Type} [CommRing B] [CommRing B']
    (j : CerednikDrinfeld.Zp2 p →+* B) (φ : B →+* B') (hφ : Function.Surjective φ)
    (hI2 : RingHom.ker φ * RingHom.ker φ = ⊥) (hIp : ∀ x ∈ RingHom.ker φ, (p : B) * x = 0)
    (D : CerednikDrinfeld.GradedCartierModuleData p B j) (hD : D.IsSpecialCartierModule)
    (D' : CerednikDrinfeld.GradedCartierModuleData p B' (φ.comp j)) (hD' : D'.IsSpecialCartierModule)
    (f : D.M →+ D'.M) (hf : CerednikDrinfeld.GradedCartierModuleData.IsBaseChangeAlong φ D D' f)
    (L : D.M →+ D.NMod) (hL : D.IsCanonicalLMap L)
    (z : D.NMod) (hz : D.nMap D' f hf.2.2.1 hf.2.2.2.1 z = 0) :
    D.nMap D' f hf.2.2.1 hf.2.2.2.1 (D.phi L hL.isCartierLMap.map_verschiebung z) = 0 ∧
      D.phi L hL.isCartierLMap.map_verschiebung
        (D.phi L hL.isCartierLMap.map_verschiebung (D.phi L hL.isCartierLMap.map_verschiebung z)) = 0 := by
  obtain ⟨γ, hγ, hγ'⟩ := hf.2.2.2.2.2
  have hLc := hL.isCartierLMap
  set hLV := hL.isCartierLMap.map_verschiebung

  obtain ⟨⟨m, m'⟩, rfl⟩ := D.nMk_surjective z

  have hz' : ∃ y' : D'.M, f m = D'.verschiebung y' ∧ f m' = -D'.varpi y' := by
    rw [nMap_nMk, nMk_apply, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero] at hz
    obtain ⟨y, hy⟩ := LinearMap.mem_range.mp hz
    rw [nRelMap_apply, Prod.mk.injEq] at hy
    refine ⟨D'.ofSigma y, hy.1.symm, ?_⟩
    have := congrArg D'.ofSigma hy.2
    rw [ofSigma_toSigma, ofSigma_toSigma] at this
    exact this.symm
  obtain ⟨y', hmy, hm'y⟩ := hz'

  obtain ⟨a, x', ha, hx', hme⟩ := ker_step hf hγ hγ' m y' hmy
  have ha2 : ∀ i, a i * a i = 0 := fun i => sq_eq_zero_of_mem hI2 (ha i)

  set n : D.M := D.varpi x' + m' with hn
  have h1 : D.phi L hLV (D.nMk (m, m')) = D.nMk (n, 0) := by
    rw [phi_nMk, hme, L_ker_shape hLc ha2, ← map_add, Prod.mk_add_mk, add_zero]
  have hfn : f n = 0 := by
    rw [hn, map_add, hf.2.2.2.1, hx', hm'y, add_neg_cancel]
  have hnMk0 : D.nMk (0, 0) = 0 := map_zero _
  refine ⟨?_, ?_⟩
  ·
    rw [h1, nMap_nMk, hfn, map_zero]
    exact map_zero D'.nMk
  ·
    obtain ⟨b, n', hb, hn', hne⟩ := ker_step hf hγ hγ' n 0 (by rw [hfn, map_zero])
    have hb2 : ∀ i, b i * b i = 0 := fun i => sq_eq_zero_of_mem hI2 (hb i)
    have h2 : D.phi L hLV (D.nMk (n, 0)) = D.nMk (D.varpi n', 0) := by
      rw [phi_nMk, hne, L_ker_shape hLc hb2, hnMk0, add_zero]

    obtain ⟨c, n'', hc, hn'', hn'e⟩ := ker_step hf hγ hγ' n' 0 (by rw [hn', map_zero])
    have hc2 : ∀ i, c i * c i = 0 := fun i => sq_eq_zero_of_mem hI2 (hc i)
    have hPi : D.varpi n' = (∑ i : Fin 2, WittVector.teichmuller p (c i) • D.varpi (γ i)) +
        D.verschiebung (D.varpi n'') := by
      rw [hn'e, map_add, map_sum, D.varpi_verschiebung]
      congr 1
      exact Finset.sum_congr rfl (fun i _ => map_smul _ _ _)
    have h3 : D.phi L hLV (D.nMk (D.varpi n', 0)) = 0 := by
      rw [phi_nMk, hPi, L_ker_shape hLc hc2, D.varpi_varpi,
        nsmul_p_eq_zero_of_ker hf hI2 hIp hD hγ hγ' n'' hn'', hnMk0, add_zero]
    rw [h1, h2, h3]
