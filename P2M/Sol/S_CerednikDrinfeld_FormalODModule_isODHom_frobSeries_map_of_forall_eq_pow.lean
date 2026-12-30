module
public import Definitions.Def_CerednikDrinfeld_SpecialFormalFunctorG
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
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
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Language
import Mathlib.Data.BitVec
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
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
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Expand
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Ordinal.Notation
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
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.LocallyConstant.Algebra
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
namespace P2MW.S_CerednikDrinfeld_FormalODModule_isODHom_frobSeries_map_of_forall_eq_pow

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal

namespace FrobODHom

variable {p : ℕ} [Fact p.Prime] {C D : Type} [CommRing C] [CommRing D]

theorem map_pow_eq_subst_X_pow {σ : Type} (f g : C →+* D) (j : ℕ) (hp : (p : D) = 0)
    (hg : ∀ x : C, g x = (f x) ^ (p ^ j)) (φ : MvPowerSeries σ C) :
    (MvPowerSeries.map f φ) ^ (p ^ j) =
      MvPowerSeries.subst (fun s => (MvPowerSeries.X s : MvPowerSeries σ D) ^ (p ^ j)) (MvPowerSeries.map g φ) := by
  classical
  have hpp : p.Prime := Fact.out
  rcases subsingleton_or_nontrivial D with hD | hD
  · ext m; exact Subsingleton.elim _ _
  haveI : CharP D p := (CharP.charP_iff_prime_eq_zero hpp).mpr hp
  have hgf : g = (iterateFrobenius D p j).comp f :=
    RingHom.ext fun x => by rw [RingHom.comp_apply, iterateFrobenius_def, hg]
  have hR : MvPowerSeries.subst (fun s => (MvPowerSeries.X s : MvPowerSeries σ D) ^ (p ^ j)) (MvPowerSeries.map g φ) =
      MvPowerSeries.expand (p ^ j) (pow_ne_zero j hpp.ne_zero) (MvPowerSeries.map g φ) := by
    rw [MvPowerSeries.expand, MvPowerSeries.substAlgHom_apply]
  rw [hR, hgf, ← MvPowerSeries.map_iterateFrobenius_expand p hpp.ne_zero (MvPowerSeries.map f φ) j,
    MvPowerSeries.map_expand]
  congr 1

theorem subst_X_pow {τ : Type} (a : Fin 2 → MvPowerSeries τ D)
    (ha : ∀ i, MvPowerSeries.constantCoeff (a i) = 0) (i : Fin 2) (n : ℕ) :
    MvPowerSeries.subst a ((MvPowerSeries.X i : MvPowerSeries (Fin 2) D) ^ n) = (a i) ^ n := by
  rw [← MvPowerSeries.substAlgHom_apply (MvPowerSeries.hasSubst_of_constantCoeff_zero ha), map_pow,
    MvPowerSeries.substAlgHom_X]

theorem constantCoeff_map_eq_zero (f : C →+* D) {φ : Series C}
    (hφ0 : ∀ i, MvPowerSeries.constantCoeff (φ i) = 0) (i : Fin 2) :
    MvPowerSeries.constantCoeff ((φ.map f) i) = 0 := by
  show MvPowerSeries.constantCoeff (MvPowerSeries.map f (φ i)) = 0
  rw [MvPowerSeries.constantCoeff_map, hφ0, map_zero]

end FrobODHom

open FrobODHom in
theorem solution
    {p : ℕ} [Fact p.Prime] {C : Type} [CommRing C] {D : Type} [CommRing D]
    (f g : C →+* D) (j : ℕ) (hp : (p : D) = 0) (hg : ∀ x : C, g x = (f x) ^ (p ^ j))
    (G : FormalODModule p C) :
    FormalODModule.IsODHom (G.map f) (G.map g) (Rigidified.frobSeries (p := p) D j) := by
  classical
  have hpp : p.Prime := Fact.out
  have hq : p ^ j ≠ 0 := pow_ne_zero j hpp.ne_zero
  have h0 : ∀ i, MvPowerSeries.constantCoeff (Rigidified.frobSeries (p := p) D j i) = 0 := fun i => by
    show MvPowerSeries.constantCoeff ((MvPowerSeries.X i : MvPowerSeries (Fin 2) D) ^ (p ^ j)) = 0
    rw [map_pow, MvPowerSeries.constantCoeff_X, zero_pow hq]
  refine ⟨⟨h0, fun i => ?_⟩, fun a => ?_, ?_⟩
  ·
    have hF0 : ∀ l, MvPowerSeries.constantCoeff ((G.map f).F.toPowerSeries l) = 0 :=
      (G.map f).F.constantCoeff_eq_zero
    show MvPowerSeries.subst (G.map f).F.toPowerSeries ((MvPowerSeries.X i : MvPowerSeries (Fin 2) D) ^ (p ^ j)) = _
    rw [subst_X_pow _ hF0 i]
    show (MvPowerSeries.map f (G.F.toPowerSeries i)) ^ (p ^ j) = _
    rw [map_pow_eq_subst_X_pow f g j hp hg]
    show _ = MvPowerSeries.subst _ (MvPowerSeries.map g (G.F.toPowerSeries i))
    congr 1
    funext s
    rcases s with l | l
    · simp only [Sum.elim_inl]
      show _ = MvPowerSeries.subst _ ((MvPowerSeries.X l : MvPowerSeries (Fin 2) D) ^ (p ^ j))
      rw [subst_X_pow _ (fun l => MvPowerSeries.constantCoeff_X _) l]
    · simp only [Sum.elim_inr]
      show _ = MvPowerSeries.subst _ ((MvPowerSeries.X l : MvPowerSeries (Fin 2) D) ^ (p ^ j))
      rw [subst_X_pow _ (fun l => MvPowerSeries.constantCoeff_X _) l]
  ·
    funext i
    show MvPowerSeries.subst ((G.act a).map f) ((MvPowerSeries.X i : MvPowerSeries (Fin 2) D) ^ (p ^ j)) =
      MvPowerSeries.subst (Rigidified.frobSeries (p := p) D j) (MvPowerSeries.map g (G.act a i))
    rw [subst_X_pow _ (constantCoeff_map_eq_zero f (G.isLawHom_act a).1) i]
    show (MvPowerSeries.map f (G.act a i)) ^ (p ^ j) = _
    rw [map_pow_eq_subst_X_pow f g j hp hg]
    rfl
  ·
    funext i
    show MvPowerSeries.subst (G.varpi.map f) ((MvPowerSeries.X i : MvPowerSeries (Fin 2) D) ^ (p ^ j)) =
      MvPowerSeries.subst (Rigidified.frobSeries (p := p) D j) (MvPowerSeries.map g (G.varpi i))
    rw [subst_X_pow _ (constantCoeff_map_eq_zero f G.isLawHom_varpi.1) i]
    show (MvPowerSeries.map f (G.varpi i)) ^ (p ^ j) = _
    rw [map_pow_eq_subst_X_pow f g j hp hg]
    rfl
