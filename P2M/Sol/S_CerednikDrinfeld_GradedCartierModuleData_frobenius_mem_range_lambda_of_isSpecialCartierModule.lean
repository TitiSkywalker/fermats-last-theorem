module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.ColimitFunctor
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Quotient
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.Module.GradedModule
import Mathlib.Algebra.Module.Presentation.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Modules.Tilde
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.PushoutI
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.ExteriorAlgebra.OfAlternating
import Mathlib.LinearAlgebra.FreeModule.ModN
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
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
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.Isocrystal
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
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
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
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Definitions.Def_CerednikDrinfeld_GradedCartierModuleData
public import Definitions.Def_CerednikDrinfeld_GradedCartierNModule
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
namespace P2MW.S_CerednikDrinfeld_GradedCartierModuleData_frobenius_mem_range_lambda_of_isSpecialCartierModule

set_option autoImplicit false

namespace FSubPiVAux

open WittVector

variable (p : ℕ) [hp : Fact p.Prime]

local notation "𝕎" => WittVector p

noncomputable def zInt : 𝕎 ℤ := (p : 𝕎 ℤ) - teichmuller p (p : ℤ)

theorem zInt_coeff_zero : (zInt p).coeff 0 = 0 := by
  have h : constantCoeff (zInt p) = constantCoeff (p : 𝕎 ℤ) - constantCoeff (teichmuller p (p : ℤ)) := by
    rw [zInt, map_sub]
  rw [constantCoeff_apply, constantCoeff_apply, constantCoeff_apply, teichmuller_coeff_zero] at h
  rw [h, sub_eq_zero, ← constantCoeff_apply, map_natCast]

theorem zInt_coeff_one : (zInt p).coeff 1 = 1 - (p : ℤ) ^ (p - 1) := by

  have h1 : ghostComponent 1 (zInt p) = (p : ℤ) - (p : ℤ) ^ p := by
    rw [zInt, map_sub, map_natCast, ghostComponent_teichmuller, pow_one]
  have h2 : ghostComponent 1 (zInt p) = (zInt p).coeff 0 ^ p + (p : ℤ) * (zInt p).coeff 1 := by
    rw [ghostComponent_apply, wittPolynomial_one]
    simp [map_add, map_mul, map_pow, MvPolynomial.algebraMap_eq]
    ring
  rw [zInt_coeff_zero, zero_pow hp.out.ne_zero, zero_add] at h2
  have h3 : (p : ℤ) * (zInt p).coeff 1 = (p : ℤ) * (1 - (p : ℤ) ^ (p - 1)) := by
    rw [← h2, h1, mul_sub, mul_one, ← pow_succ', Nat.sub_add_cancel hp.out.one_le]
  exact mul_left_cancel₀ (by exact_mod_cast hp.out.ne_zero) h3

variable {p}

theorem natCast_eq_teichmuller_add_verschiebung (B : Type) [CommRing B] :
    ∃ η : 𝕎 B, (p : 𝕎 B) = teichmuller p (p : B) + verschiebung η ∧ η.coeff 0 = 1 - (p : B) ^ (p - 1) := by
  let z : 𝕎 B := map (Int.castRingHom B) (zInt p)
  have hz : z = (p : 𝕎 B) - teichmuller p (p : B) := by
    simp only [z, zInt, map_sub, map_natCast, map_teichmuller]
  have hz0 : z.coeff 0 = 0 := by rw [map_coeff, zInt_coeff_zero, map_zero]
  refine ⟨z.shift 1, ?_, ?_⟩
  · rw [verschiebung_shift z 0 (fun i hi => by interval_cases i; exact hz0)]
    have : z.shift 0 = z := by ext n; rw [shift_coeff, zero_add]
    rw [this, hz, add_sub_cancel]
  · rw [shift_coeff, add_zero, map_coeff, zInt_coeff_one]
    simp

theorem eq_teichmuller_add_verschiebung {B : Type} [CommRing B] (w : 𝕎 B) :
    ∃ w' : 𝕎 B, w = teichmuller p (w.coeff 0) + verschiebung w' := by
  let z : 𝕎 B := w - teichmuller p (w.coeff 0)
  have hz0 : z.coeff 0 = 0 := by
    have h : constantCoeff z = constantCoeff w - constantCoeff (teichmuller p (w.coeff 0)) := by rw [map_sub]
    rw [constantCoeff_apply, constantCoeff_apply, constantCoeff_apply, teichmuller_coeff_zero, sub_self] at h
    exact h
  refine ⟨z.shift 1, ?_⟩
  rw [verschiebung_shift z 0 (fun i hi => by interval_cases i; exact hz0)]
  have : z.shift 0 = z := by ext n; rw [shift_coeff, zero_add]
  rw [this, add_sub_cancel]

theorem frobenius_teichmuller_coeff_zero {B : Type} [CommRing B] (b : B) :
    (frobenius (teichmuller p b)).coeff 0 = b ^ p := by
  have h1 : ghostComponent 0 (frobenius (teichmuller p b)) = ghostComponent 1 (teichmuller p b) :=
    ghostComponent_frobenius 0 _
  rw [ghostComponent_teichmuller, pow_one, ghostComponent_apply, wittPolynomial_zero, MvPolynomial.aeval_X] at h1
  exact h1

section ModulePart

open CerednikDrinfeld CerednikDrinfeld.GradedCartierModuleData

variable {B : Type} [CommRing B] {j : CerednikDrinfeld.Zp2 p →+* B} (D : CerednikDrinfeld.GradedCartierModuleData p B j)

theorem fin2_add_one_add_one (i : Fin 2) : i + 1 + 1 = i := by fin_cases i <;> rfl

theorem isUnit_one_sub_pow (j : CerednikDrinfeld.Zp2 p →+* B) : IsUnit (1 - (p : B) ^ (p - 1)) := by
  have h : IsUnit (1 - (p : CerednikDrinfeld.Zp2 p) ^ (p - 1)) := by
    apply isUnit_of_coeff_zero_ne_zero
    rw [← constantCoeff_apply, map_sub, map_one, map_pow, map_natCast, CharP.cast_eq_zero,
      zero_pow (Nat.sub_ne_zero_of_lt hp.out.one_lt), sub_zero]
    exact one_ne_zero
  have := h.map j
  rwa [map_sub, map_one, map_pow, map_natCast] at this

theorem verschiebung_smul_mem_vRange (w : 𝕎 B) (x : D.M) : verschiebung w • x ∈ D.vRange := by
  rw [← D.verschiebung_smul_frobenius]
  exact ⟨_, rfl⟩

theorem smul_sub_teichmuller_smul_mem_vRange (w : 𝕎 B) (x : D.M) :
    w • x - teichmuller p (w.coeff 0) • x ∈ D.vRange := by
  obtain ⟨w', hw⟩ := eq_teichmuller_add_verschiebung w
  have : w • x = teichmuller p (w.coeff 0) • x + verschiebung w' • x := by
    conv_lhs => rw [hw]
    rw [add_smul]
  rw [this, add_sub_cancel_left]
  exact verschiebung_smul_mem_vRange D w' x

theorem main (hD : D.IsSpecialCartierModule) (x : D.M) : D.frobenius x ∈ LinearMap.range D.lambda := by
  classical
  obtain ⟨⟨γ, hγmem, hγ⟩, -⟩ := hD

  let T : (Fin 2 → B) → D.M := fun c => ∑ i : Fin 2, teichmuller p (c i) • γ i
  have hT : ∀ c, T c = teichmuller p (c 0) • γ 0 + teichmuller p (c 1) • γ 1 := fun c => Fin.sum_univ_two _
  let S : Submodule (𝕎 B) D.M := LinearMap.range D.lambda
  have hPiS : ∀ m, D.varpi m ∈ S := fun m => ⟨D.nMk (m, 0), by rw [lambda_nMk, map_zero, add_zero]⟩
  have hVS : ∀ m, D.verschiebung m ∈ S := fun m => ⟨D.nMk (0, m), by rw [lambda_nMk, map_zero, zero_add]⟩
  have hVMS : D.vRange ≤ S := fun y ⟨m, hm⟩ => hm ▸ hVS m

  have uniq : ∀ (c c' : Fin 2 → B) (y y' : D.M), T c + D.verschiebung y = T c' + D.verschiebung y' → c = c' ∧ y = y' := by
    intro c c' y y' h
    have := (hγ (T c + D.verschiebung y)).unique (y₁ := (c, y)) (y₂ := (c', y')) rfl h
    exact ⟨congrArg Prod.fst this, congrArg Prod.snd this⟩
  have hT0 : T 0 = 0 := by simp [T]
  have Vinj : ∀ y y' : D.M, D.verschiebung y = D.verschiebung y' → y = y' := by
    intro y y' h
    exact (uniq 0 0 y y' (by rw [h])).2

  have decomp : ∀ y : D.M, ∃ y₀ ∈ D.piece 0, ∃ y₁ ∈ D.piece 1, y = y₀ + y₁ := by
    intro y
    have : y ∈ D.piece 0 ⊔ D.piece 1 := by rw [D.isCompl_piece.sup_eq_top]; trivial
    obtain ⟨y₀, h₀, y₁, h₁, h⟩ := Submodule.mem_sup.1 this
    exact ⟨y₀, h₀, y₁, h₁, h.symm⟩
  have disj : ∀ z : D.M, z ∈ D.piece 0 → z ∈ D.piece 1 → z = 0 := fun z h0 h1 =>
    (Submodule.disjoint_def.1 D.isCompl_piece.disjoint) z h0 h1

  have hTsingle : ∀ (k : Fin 2) (b : B), T (Pi.single k b) = teichmuller p b • γ k := by
    intro k b; fin_cases k <;> simp [hT]

  have graded : ∀ (k : Fin 2) (c : Fin 2 → B) (y : D.M), T c + D.verschiebung y ∈ D.piece k →
      c (k + 1) = 0 ∧ y ∈ D.piece (k + 1) := by
    intro k c y hx
    obtain ⟨y₀, hy₀, y₁, hy₁, rfl⟩ := decomp y

    fin_cases k
    ·
      have hA : teichmuller p (c 0) • γ 0 + D.verschiebung y₁ ∈ D.piece 0 :=
        Submodule.add_mem _ (Submodule.smul_mem _ _ (hγmem 0)) (D.verschiebung_mem 1 y₁ hy₁)
      have hA' : teichmuller p (c 1) • γ 1 + D.verschiebung y₀ ∈ D.piece 1 :=
        Submodule.add_mem _ (Submodule.smul_mem _ _ (hγmem 1)) (D.verschiebung_mem 0 y₀ hy₀)
      have hsum : T c + D.verschiebung (y₀ + y₁) =
          (teichmuller p (c 0) • γ 0 + D.verschiebung y₁) + (teichmuller p (c 1) • γ 1 + D.verschiebung y₀) := by
        rw [hT, map_add]; abel
      have hzero : teichmuller p (c 1) • γ 1 + D.verschiebung y₀ = 0 := by
        apply disj _ _ hA'
        have : teichmuller p (c 1) • γ 1 + D.verschiebung y₀ = (T c + D.verschiebung (y₀ + y₁)) - (teichmuller p (c 0) • γ 0 + D.verschiebung y₁) := by
          rw [hsum]; abel
        rw [this]; exact Submodule.sub_mem _ hx hA
      have := uniq (Pi.single 1 (c 1)) 0 y₀ 0 (by rw [hTsingle, hT0, map_zero, zero_add]; exact hzero)
      refine ⟨congrFun this.1 1, ?_⟩
      rw [this.2, zero_add]; exact hy₁
    · have hA : teichmuller p (c 1) • γ 1 + D.verschiebung y₀ ∈ D.piece 1 :=
        Submodule.add_mem _ (Submodule.smul_mem _ _ (hγmem 1)) (D.verschiebung_mem 0 y₀ hy₀)
      have hA' : teichmuller p (c 0) • γ 0 + D.verschiebung y₁ ∈ D.piece 0 :=
        Submodule.add_mem _ (Submodule.smul_mem _ _ (hγmem 0)) (D.verschiebung_mem 1 y₁ hy₁)
      have hsum : T c + D.verschiebung (y₀ + y₁) =
          (teichmuller p (c 1) • γ 1 + D.verschiebung y₀) + (teichmuller p (c 0) • γ 0 + D.verschiebung y₁) := by
        rw [hT, map_add]; abel
      have hzero : teichmuller p (c 0) • γ 0 + D.verschiebung y₁ = 0 := by
        apply disj _ hA'
        have : teichmuller p (c 0) • γ 0 + D.verschiebung y₁ = (T c + D.verschiebung (y₀ + y₁)) - (teichmuller p (c 1) • γ 1 + D.verschiebung y₀) := by
          rw [hsum]; abel
        rw [this]; exact Submodule.sub_mem _ hx hA
      have := uniq (Pi.single 0 (c 0)) 0 y₁ 0 (by rw [hTsingle, hT0, map_zero, zero_add]; exact hzero)
      refine ⟨congrFun this.1 0, ?_⟩
      rw [this.2, add_zero]; exact hy₀

  have vgraded : ∀ (k : Fin 2) (h : D.M), D.verschiebung h ∈ D.piece k → h ∈ D.piece (k + 1) := by
    intro k h hh
    have := graded k 0 h (by rwa [hT0, zero_add])
    exact this.2

  have stepA : ∀ i : Fin 2, ∃ (α : B) (h : D.M), D.varpi (γ i) = teichmuller p α • γ (i + 1) + D.verschiebung h ∧ h ∈ D.piece i := by
    intro i
    obtain ⟨⟨c, h⟩, hch, -⟩ := hγ (D.varpi (γ i))
    have hmem : T c + D.verschiebung h ∈ D.piece (i + 1) := hch ▸ D.varpi_mem i _ (hγmem i)
    obtain ⟨hc, hh⟩ := graded (i + 1) c h hmem
    rw [fin2_add_one_add_one] at hc hh
    refine ⟨c (i + 1), h, ?_, hh⟩
    rw [hch]
    show T c + D.verschiebung h = _
    rw [hT]
    have hi : i = 0 ∨ i = 1 := by fin_cases i <;> simp
    rcases hi with rfl | rfl
    · rw [hc, teichmuller_zero, zero_smul, zero_add]; rfl
    · rw [hc, teichmuller_zero, zero_smul, add_zero]; rfl
  choose α hh hA hhmem using stepA

  obtain ⟨η, hη, hη0⟩ := natCast_eq_teichmuller_add_verschiebung (p := p) B
  have hpsmul : ∀ y : D.M, (p : ℕ) • y = teichmuller p (p : B) • y + D.verschiebung (η • D.frobenius y) := by
    intro y
    rw [← Nat.cast_smul_eq_nsmul (𝕎 B), hη, add_smul, D.verschiebung_smul_frobenius]

  have stepB : ∀ i : Fin 2, η • D.frobenius (γ i) =
      frobenius (teichmuller p (α i)) • hh (i + 1) + D.varpi (hh i) ∧ α i * α (i + 1) = (p : B) := by
    intro i
    have h1 : (p : ℕ) • γ i = D.varpi (D.varpi (γ i)) := (D.varpi_varpi (γ i)).symm
    have h2 : D.varpi (D.varpi (γ i)) =
        teichmuller p (α i * α (i + 1)) • γ i + D.verschiebung (frobenius (teichmuller p (α i)) • hh (i + 1) + D.varpi (hh i)) := by
      conv_lhs => rw [hA i]
      rw [map_add, D.varpi_smul, D.varpi_verschiebung, hA (i + 1), fin2_add_one_add_one, smul_add, smul_smul,
        ← map_mul, D.smul_verschiebung, map_add, add_assoc]
    have h3 := hpsmul (γ i)
    rw [h1, h2] at h3

    have h4 := uniq (Pi.single i (α i * α (i + 1))) (Pi.single i (p : B))
      (frobenius (teichmuller p (α i)) • hh (i + 1) + D.varpi (hh i)) (η • D.frobenius (γ i))
      (by rw [hTsingle, hTsingle]; exact h3)
    refine ⟨h4.2.symm, ?_⟩
    have := congrFun h4.1 i
    simpa using this

  have hη0u : IsUnit (η.coeff 0) := by rw [hη0]; exact isUnit_one_sub_pow (p := p) j
  have stepC : ∀ i : Fin 2, D.frobenius (γ i) ∈ S := by
    intro i

    have hmem1 : η • D.frobenius (γ i) ∈ S := by
      rw [(stepB i).1]
      refine Submodule.add_mem _ ?_ (hPiS _)

      obtain ⟨⟨d, y⟩, hdy, -⟩ := hγ (hh (i + 1))
      have hd : d i = 0 := by
        have := (graded (i + 1) d y (hdy ▸ hhmem (i + 1))).1
        rwa [fin2_add_one_add_one] at this
      have hdy' : hh (i + 1) = teichmuller p (d (i + 1)) • γ (i + 1) + D.verschiebung y := by
        rw [hdy]; show T d + D.verschiebung y = _; rw [hT]
        have hi : i = 0 ∨ i = 1 := by fin_cases i <;> simp
        rcases hi with rfl | rfl
        · rw [hd, teichmuller_zero, zero_smul, zero_add]; rfl
        · rw [hd, teichmuller_zero, zero_smul, add_zero]; rfl
      rw [hdy', smul_add, D.smul_verschiebung]
      refine Submodule.add_mem _ ?_ (hVS _)

      have hmod := smul_sub_teichmuller_smul_mem_vRange D (frobenius (teichmuller p (α i))) (teichmuller p (d (i + 1)) • γ (i + 1))
      rw [frobenius_teichmuller_coeff_zero] at hmod
      have hmain : teichmuller p (α i ^ p) • (teichmuller p (d (i + 1)) • γ (i + 1)) ∈ S := by
        have : teichmuller p (α i ^ p) • (teichmuller p (d (i + 1)) • γ (i + 1)) =
            teichmuller p (α i ^ (p - 1) * d (i + 1)) • (D.varpi (γ i) - D.verschiebung (hh i)) := by
          rw [hA i, add_sub_cancel_right, smul_smul, smul_smul, ← map_mul, ← map_mul]
          congr 1; congr 1
          rw [mul_right_comm, ← pow_succ, Nat.sub_add_cancel hp.out.one_le]
        rw [this]
        exact Submodule.smul_mem _ _ (Submodule.sub_mem _ (hPiS _) (hVS _))
      have := Submodule.add_mem _ (hVMS hmod) hmain
      rwa [sub_add_cancel] at this

    have hmem2 : teichmuller p (η.coeff 0) • D.frobenius (γ i) ∈ S := by
      have := Submodule.sub_mem _ hmem1 (hVMS (smul_sub_teichmuller_smul_mem_vRange D η (D.frobenius (γ i))))
      rwa [sub_sub_cancel] at this
    obtain ⟨u, hu⟩ := hη0u
    have : D.frobenius (γ i) = teichmuller p (↑u⁻¹ : B) • (teichmuller p (η.coeff 0) • D.frobenius (γ i)) := by
      rw [smul_smul, ← map_mul, ← hu, Units.inv_mul, (teichmuller p).map_one, one_smul]
    rw [this]
    exact Submodule.smul_mem _ _ hmem2

  obtain ⟨⟨c, y⟩, hcy, -⟩ := hγ x
  rw [hcy]
  show D.frobenius (T c + D.verschiebung y) ∈ S
  rw [map_add, D.frobenius_verschiebung, hT, map_add, D.frobenius_smul, D.frobenius_smul, ← D.varpi_varpi]
  exact Submodule.add_mem _ (Submodule.add_mem _ (Submodule.smul_mem _ _ (stepC 0)) (Submodule.smul_mem _ _ (stepC 1))) (hPiS _)

end ModulePart

end FSubPiVAux

theorem solution
    (p : ℕ) [Fact p.Prime] {B : Type} [CommRing B] (j : CerednikDrinfeld.Zp2 p →+* B)
    (D : CerednikDrinfeld.GradedCartierModuleData p B j) (hD : D.IsSpecialCartierModule) (x : D.M) :
    D.frobenius x ∈ LinearMap.range D.lambda := FSubPiVAux.main (p := p) D hD x
