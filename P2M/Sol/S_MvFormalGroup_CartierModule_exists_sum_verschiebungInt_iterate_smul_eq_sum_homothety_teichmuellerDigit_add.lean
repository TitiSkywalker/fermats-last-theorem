module
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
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
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Language
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Fintype.Shrink
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.Set.PowersetCard
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
import Mathlib.SetTheory.Ordinal.Notation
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
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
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
namespace P2MW.S_MvFormalGroup_CartierModule_exists_sum_verschiebungInt_iterate_smul_eq_sum_homothety_teichmuellerDigit_add

set_option autoImplicit false

universe u

open MvPowerSeries

namespace EngineAux

section W1

variable {p : ℕ} [hp : Fact p.Prime] {R : Type u} [CommRing R]

open MvFormalGroup MvFormalGroup.WittLaw in

theorem mulFam_verschiebung_eq (w : WittVector p R) (n : ℕ) :
    mulFam p (WittVector.verschiebung w) n =
      subst (fun k => subst (frobPolyFam p R) (mulFam p w k)) (verFam R n) := by
  have hcV : cVec p (τ := ℕ) (WittVector.verschiebung w) = WittVector.verschiebung (cVec p w) :=
    WittVector.map_verschiebung _ w
  have hL : mulFam p (WittVector.verschiebung w) n =
      (((WittVector.verschiebung (cVec p w * WittVector.frobenius (xTaut p R))).coeff n :
        MvPolynomial ℕ R) : MvPowerSeries ℕ R) := by
    rw [mulFam_apply, WittVector.verschiebung_mul_frobenius, ← hcV]
    rfl
  have hR : ∀ k, subst (frobPolyFam p R) (mulFam p w k) =
      (((cVec p w * WittVector.frobenius (xTaut p R)).coeff k : MvPolynomial ℕ R) :
        MvPowerSeries ℕ R) := by
    intro k
    have hf : frobPolyFam p R = fun m => (frobPoly p R m : MvPowerSeries ℕ R) := rfl
    rw [hf, mulFam_apply, ← WittLaw.coe_aeval, aeval_mulPoly, mk_frobPoly]
  have hS : HasSubst (fun k => subst (frobPolyFam p R) (mulFam p w k)) := by
    have h := (hasSubst_mulFam (p := p) w).comp (hasSubst_frobPolyFam (p := p) (R := R))
    simpa only [coe_substAlgHom] using h
  rw [hL]
  cases n with
  | zero =>
    rw [WittVector.verschiebung_coeff_zero, verFam_zero, MvPolynomial.coe_zero]
    rw [← coe_substAlgHom hS, map_zero]
  | succ k =>
    rw [WittVector.verschiebung_coeff_succ, verFam_succ, subst_X hS, hR]

open MvFormalGroup MvFormalGroup.CartierModule in

theorem verschiebung_smul_eq {d : ℕ} {Φ : MvFormalGroup d R} [Φ.IsComm]
    (w : WittVector p R) (f : CartierModule p Φ) :
    WittVector.verschiebung w • f = verschiebungInt (w • frobenius f) := by
  apply CartierModule.ext
  funext j
  show subst (WittLaw.mulFam p (WittVector.verschiebung w)) (f.toPowerSeries j) =
    subst (WittLaw.frobPolyFam p R) (subst (WittLaw.mulFam p w)
      (subst (WittLaw.verFam R) (f.toPowerSeries j)))
  have hS : HasSubst (fun k => subst (WittLaw.frobPolyFam p R) (WittLaw.mulFam p w k)) := by
    have h := (WittLaw.hasSubst_mulFam (p := p) w).comp (WittLaw.hasSubst_frobPolyFam (p := p) (R := R))
    simpa only [coe_substAlgHom] using h
  rw [subst_comp_subst_apply (WittLaw.hasSubst_mulFam w) WittLaw.hasSubst_frobPolyFam,
    subst_comp_subst_apply WittLaw.hasSubst_verFam hS]
  congr 1
  funext n
  exact mulFam_verschiebung_eq w n

end W1

section W2

variable {p : ℕ} [hp : Fact p.Prime] {R : Type u} [CommRing R]

theorem eq_teichmuller_add_verschiebung_shift (w : WittVector p R) :
    w = WittVector.teichmuller p (w.coeff 0) + WittVector.verschiebung (w.shift 1) := by
  have h := WittVector.init_add_tail w 1
  have hi : WittVector.init 1 w = WittVector.teichmuller p (w.coeff 0) := by
    ext n
    simp only [WittVector.init, WittVector.select, WittVector.coeff_mk]
    cases n with
    | zero => simp
    | succ n => simp [WittVector.teichmuller_coeff_pos p (w.coeff 0) (n + 1) (Nat.succ_pos n)]
  have ht : WittVector.tail 1 w = WittVector.verschiebung (w.shift 1) := by
    ext n
    simp only [WittVector.tail, WittVector.select, WittVector.coeff_mk]
    cases n with
    | zero => simp
    | succ n => simp [WittVector.shift_coeff, Nat.add_comm]
  rw [hi, ht] at h
  exact h.symm

open MvFormalGroup MvFormalGroup.CartierModule in

theorem smul_eq_homothety_add {d : ℕ} {Φ : MvFormalGroup d R} [Φ.IsComm]
    (w : WittVector p R) (f : CartierModule p Φ) :
    w • f = homothety (w.coeff 0) f + verschiebungInt (w.shift 1 • frobenius f) := by
  conv_lhs => rw [eq_teichmuller_add_verschiebung_shift w]
  rw [add_smul, teichmuller_smul, verschiebung_smul_eq]

end W2

section Iter

variable {p : ℕ} [hp : Fact p.Prime] {R : Type u} [CommRing R] {d : ℕ} {Φ : MvFormalGroup d R} [Φ.IsComm]

open MvFormalGroup MvFormalGroup.CartierModule

theorem iterV_add (m : ℕ) (x y : CartierModule p Φ) :
    (⇑(verschiebungInt (p := p) (Φ := Φ)))^[m] (x + y) =
      (⇑(verschiebungInt (p := p) (Φ := Φ)))^[m] x + (⇑(verschiebungInt (p := p) (Φ := Φ)))^[m] y := by
  induction m generalizing x y with
  | zero => rfl
  | succ m ih => rw [Function.iterate_succ_apply', Function.iterate_succ_apply',
      Function.iterate_succ_apply', ih, map_add]

theorem iterV_zero (m : ℕ) : (⇑(verschiebungInt (p := p) (Φ := Φ)))^[m] (0 : CartierModule p Φ) = 0 := by
  induction m with
  | zero => rfl
  | succ m ih => rw [Function.iterate_succ_apply', ih, map_zero]

theorem iterV_sum {ι : Type*} (s : Finset ι) (g : ι → CartierModule p Φ) (m : ℕ) :
    (⇑(verschiebungInt (p := p) (Φ := Φ)))^[m] (∑ i ∈ s, g i) =
      ∑ i ∈ s, (⇑(verschiebungInt (p := p) (Φ := Φ)))^[m] (g i) := by
  classical
  induction s using Finset.induction_on with
  | empty => rw [Finset.sum_empty, Finset.sum_empty, iterV_zero]
  | insert a s ha ih => rw [Finset.sum_insert ha, Finset.sum_insert ha, iterV_add, ih]

theorem smul_iterV (w : WittVector p R) (y : CartierModule p Φ) (m : ℕ) :
    w • (⇑(verschiebungInt (p := p) (Φ := Φ)))^[m] y =
      (⇑(verschiebungInt (p := p) (Φ := Φ)))^[m] ((⇑(WittVector.frobenius (p := p) (R := R)))^[m] w • y) := by
  induction m generalizing w with
  | zero => rfl
  | succ m ih =>
    rw [Function.iterate_succ_apply', smul_verschiebungInt, ih, ← Function.iterate_succ_apply,
      Function.iterate_succ_apply' (⇑(verschiebungInt (p := p) (Φ := Φ)))]

end Iter

end EngineAux

open EngineAux MvFormalGroup MvFormalGroup.CartierModule in

theorem solution
    (p : ℕ) [Fact p.Prime] {B : Type u} [CommRing B] {d : ℕ}
    (Φ : MvFormalGroup d B) [Φ.IsComm]
    (f : Fin d → MvFormalGroup.CartierModule p Φ)
    (c : ℕ → Fin d → Fin d → B)
    (h : ℕ → Fin d → MvFormalGroup.CartierModule p Φ)
    (hexp : ∀ (N : ℕ) (i : Fin d), MvFormalGroup.CartierModule.frobenius (f i) =
      (∑ m ∈ Finset.range N, (⇑(MvFormalGroup.CartierModule.verschiebungInt (p := p) (Φ := Φ)))^[m]
          (∑ l : Fin d, MvFormalGroup.CartierModule.homothety (c m i l) (f l))) +
        (⇑(MvFormalGroup.CartierModule.verschiebungInt (p := p) (Φ := Φ)))^[N] (h N i))
    (N : ℕ) (S : ℕ → Fin d → WittVector p B) :
    ∃ r : MvFormalGroup.CartierModule p Φ,
      (∑ m ∈ Finset.range N, (⇑(MvFormalGroup.CartierModule.verschiebungInt (p := p) (Φ := Φ)))^[m]
          (∑ l : Fin d, S m l • f l)) =
      (∑ n ∈ Finset.range N, (⇑(MvFormalGroup.CartierModule.verschiebungInt (p := p) (Φ := Φ)))^[n]
          (∑ l : Fin d, MvFormalGroup.CartierModule.homothety
            ((((fun T : ℕ → Fin d → WittVector p B => fun (m : ℕ) (l' : Fin d) =>
                  T (m + 1) l' + ∑ l : Fin d,
                    (⇑(WittVector.frobenius (p := p) (R := B)))^[m] ((T 0 l).shift 1) *
                      WittVector.teichmuller p (c m l l'))^[n] S) 0 l).coeff 0) (f l))) +
        (⇑(MvFormalGroup.CartierModule.verschiebungInt (p := p) (Φ := Φ)))^[N] r := by
  obtain ⟨step, hstep⟩ : ∃ step : (ℕ → Fin d → WittVector p B) → (ℕ → Fin d → WittVector p B),
      step = (fun T : ℕ → Fin d → WittVector p B => fun (m : ℕ) (l' : Fin d) =>
        T (m + 1) l' + ∑ l : Fin d,
          (⇑(WittVector.frobenius (p := p) (R := B)))^[m] ((T 0 l).shift 1) *
            WittVector.teichmuller p (c m l l')) := ⟨_, rfl⟩
  rw [← hstep]
  have hstepv : ∀ (T : ℕ → Fin d → WittVector p B) (m : ℕ) (l' : Fin d), step T m l' =
      T (m + 1) l' + ∑ l : Fin d,
        (⇑(WittVector.frobenius (p := p) (R := B)))^[m] ((T 0 l).shift 1) *
          WittVector.teichmuller p (c m l l') := fun T m l' => by rw [hstep]
  induction N generalizing S with
  | zero => exact ⟨0, by simp⟩
  | succ N ih =>
    obtain ⟨r', hr'⟩ := ih (step S)
    have hV1 : ∀ (x : CartierModule p Φ) (m : ℕ),
        (⇑(verschiebungInt (p := p) (Φ := Φ)))^[m + 1] x =
          verschiebungInt ((⇑(verschiebungInt (p := p) (Φ := Φ)))^[m] x) :=
      fun x m => Function.iterate_succ_apply' _ m x

    obtain ⟨P, hP⟩ : ∃ P : Fin d → CartierModule p Φ, ∀ l, (∑ m ∈ Finset.range N,
        (⇑(verschiebungInt (p := p) (Φ := Φ)))^[m]
          (∑ l' : Fin d, ((⇑(WittVector.frobenius (p := p) (R := B)))^[m] ((S 0 l).shift 1) *
            WittVector.teichmuller p (c m l l')) • f l')) = P l := ⟨_, fun l => rfl⟩
    obtain ⟨Q, hQ⟩ : ∃ Q : Fin d → CartierModule p Φ, ∀ l,
        (⇑(WittVector.frobenius (p := p) (R := B)))^[N] ((S 0 l).shift 1) • h N l = Q l :=
      ⟨_, fun l => rfl⟩

    have h0 : ∀ l : Fin d, S 0 l • f l = homothety ((S 0 l).coeff 0) (f l) +
        verschiebungInt (P l + (⇑(verschiebungInt (p := p) (Φ := Φ)))^[N] (Q l)) := by
      intro l
      have hX : (∑ m ∈ Finset.range N, (S 0 l).shift 1 •
          (⇑(verschiebungInt (p := p) (Φ := Φ)))^[m] (∑ l' : Fin d, homothety (c m l l') (f l'))) =
          ∑ m ∈ Finset.range N, (⇑(verschiebungInt (p := p) (Φ := Φ)))^[m]
            (∑ l' : Fin d, ((⇑(WittVector.frobenius (p := p) (R := B)))^[m] ((S 0 l).shift 1) *
              WittVector.teichmuller p (c m l l')) • f l') := by
        refine Finset.sum_congr rfl fun m _ => ?_
        rw [smul_iterV, Finset.smul_sum]
        exact congrArg _ (Finset.sum_congr rfl fun l' _ => by rw [← teichmuller_smul, smul_smul])
      rw [smul_eq_homothety_add, hexp N l, smul_add, Finset.smul_sum, smul_iterV, hQ, hX, hP]

    have hstepS : (∑ m ∈ Finset.range N, (⇑(verschiebungInt (p := p) (Φ := Φ)))^[m]
        (∑ l : Fin d, step S m l • f l)) =
        (∑ l : Fin d, P l) + ∑ m ∈ Finset.range N, (⇑(verschiebungInt (p := p) (Φ := Φ)))^[m]
          (∑ l : Fin d, S (m + 1) l • f l) := by
      simp only [← hP]
      rw [Finset.sum_comm, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun m _ => ?_
      rw [← iterV_sum, ← iterV_add]
      refine congrArg _ ?_
      simp only [hstepv, add_smul, Finset.sum_smul, Finset.sum_add_distrib]
      rw [add_comm, Finset.sum_comm]
    have hdig : (∑ n ∈ Finset.range N, (⇑(verschiebungInt (p := p) (Φ := Φ)))^[n]
        (∑ l : Fin d, homothety (((step^[n] (step S)) 0 l).coeff 0) (f l))) =
        ∑ n ∈ Finset.range N, (⇑(verschiebungInt (p := p) (Φ := Φ)))^[n]
          (∑ l : Fin d, homothety (((step^[n + 1] S) 0 l).coeff 0) (f l)) := by
      refine Finset.sum_congr rfl fun n _ => ?_
      rw [Function.iterate_succ_apply]
    rw [hstepS, hdig] at hr'

    have key := congrArg (⇑(verschiebungInt (p := p) (Φ := Φ))) hr'
    rw [map_add, map_add, map_sum, map_sum, map_sum] at key
    refine ⟨r' + ∑ l : Fin d, Q l, ?_⟩
    rw [Finset.sum_range_succ', Finset.sum_range_succ' (fun n =>
      (⇑(verschiebungInt (p := p) (Φ := Φ)))^[n]
        (∑ l : Fin d, homothety (((step^[n] S) 0 l).coeff 0) (f l)))]
    simp only [Function.iterate_zero, id_eq]
    rw [Finset.sum_congr rfl (fun l _ => h0 l), Finset.sum_add_distrib]
    have hB : (∑ l : Fin d, verschiebungInt (P l + (⇑(verschiebungInt (p := p) (Φ := Φ)))^[N] (Q l))) =
        (∑ l : Fin d, verschiebungInt (P l)) +
          (⇑(verschiebungInt (p := p) (Φ := Φ)))^[N + 1] (∑ l : Fin d, Q l) := by
      rw [hV1, iterV_sum, map_sum, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun l _ => by rw [map_add]
    rw [hB, iterV_add]
    simp only [hV1] at key ⊢
    have e := congrArg (fun z => z + ((∑ l : Fin d, homothety ((S 0 l).coeff 0) (f l)) +
      verschiebungInt ((⇑(verschiebungInt (p := p) (Φ := Φ)))^[N] (∑ l : Fin d, Q l)))) key
    refine Eq.trans ?_ (e.trans ?_) <;> abel
