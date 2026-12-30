module
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Language
import Mathlib.Data.BitVec
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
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
import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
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
namespace P2MW.S_CerednikDrinfeld_FormalODModule_isODHom_of_comp_eq_act_pow_of_subst_injective

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal

namespace K3Cancel

open MvPowerSeries (subst HasSubst constantCoeff subst_comp_subst_apply subst_X hasSubst_of_constantCoeff_zero
  constantCoeff_subst_eq_zero constantCoeff_X)

variable {B : Type} [CommRing B]

noncomputable def inlX (B : Type) [CommRing B] : Fin 2 → MvPowerSeries (Fin 2 ⊕ Fin 2) B :=
  fun l => (MvPowerSeries.X (Sum.inl l) : MvPowerSeries (Fin 2 ⊕ Fin 2) B)

noncomputable def inrX (B : Type) [CommRing B] : Fin 2 → MvPowerSeries (Fin 2 ⊕ Fin 2) B :=
  fun l => (MvPowerSeries.X (Sum.inr l) : MvPowerSeries (Fin 2 ⊕ Fin 2) B)

noncomputable def dbl (φ : Series B) : Fin 2 ⊕ Fin 2 → MvPowerSeries (Fin 2 ⊕ Fin 2) B :=
  Sum.elim (fun j => subst (inlX B) (φ j)) (fun j => subst (inrX B) (φ j))

theorem hasSubst_inlX : HasSubst (inlX B) := hasSubst_of_constantCoeff_zero (fun l => constantCoeff_X _)
theorem hasSubst_inrX : HasSubst (inrX B) := hasSubst_of_constantCoeff_zero (fun l => constantCoeff_X _)

theorem constantCoeff_dbl {φ : Series B} (hφ : ∀ i, constantCoeff (φ i) = 0) :
    ∀ s, constantCoeff (dbl φ s) = 0 := by
  rintro (j | j)
  · exact constantCoeff_subst_eq_zero hasSubst_inlX (fun l => constantCoeff_X _) (hφ j)
  · exact constantCoeff_subst_eq_zero hasSubst_inrX (fun l => constantCoeff_X _) (hφ j)

theorem hasSubst_dbl {φ : Series B} (hφ : ∀ i, constantCoeff (φ i) = 0) : HasSubst (dbl φ) :=
  hasSubst_of_constantCoeff_zero (constantCoeff_dbl hφ)

theorem hasSubst_series {φ : Series B} (hφ : ∀ i, constantCoeff (φ i) = 0) : HasSubst φ :=
  hasSubst_of_constantCoeff_zero hφ

theorem dbl_comp {β ρ : Series B} (hβ : ∀ i, constantCoeff (β i) = 0) (hρ : ∀ i, constantCoeff (ρ i) = 0) :
    (fun s => subst (dbl ρ) (dbl β s)) = dbl (β.comp ρ) := by
  funext s
  rcases s with j | j
  · show subst (dbl ρ) (subst (inlX B) (β j)) = subst (inlX B) (subst ρ (β j))
    rw [subst_comp_subst_apply hasSubst_inlX (hasSubst_dbl hρ), subst_comp_subst_apply (hasSubst_series hρ) hasSubst_inlX]
    congr 1
    funext l
    rw [show inlX B l = MvPowerSeries.X (Sum.inl l) from rfl, subst_X (hasSubst_dbl hρ)]
    rfl
  · show subst (dbl ρ) (subst (inrX B) (β j)) = subst (inrX B) (subst ρ (β j))
    rw [subst_comp_subst_apply hasSubst_inrX (hasSubst_dbl hρ), subst_comp_subst_apply (hasSubst_series hρ) hasSubst_inrX]
    congr 1
    funext l
    rw [show inrX B l = MvPowerSeries.X (Sum.inr l) from rfl, subst_X (hasSubst_dbl hρ)]
    rfl

theorem cancel {ρ S S' : Series B}
    (hinj : ∀ H H' : MvPowerSeries (Fin 2) B, subst ρ H = subst ρ H' → H = H')
    (h : S.comp ρ = S'.comp ρ) : S = S' :=
  funext fun i => hinj _ _ (congrFun h i)

end K3Cancel

open K3Cancel in
theorem solution
    (p : ℕ) [Fact p.Prime] {B : Type} [CommRing B] (X Y : FormalODModule p B) (ρ β : Series B) (N : ℕ)
    (hρ : FormalODModule.IsODHom X Y ρ)
    (hinj : ∀ H H' : MvPowerSeries (Fin 2) B, MvPowerSeries.subst ρ H = MvPowerSeries.subst ρ H' → H = H')
    (hinj2 : ∀ H H' : MvPowerSeries (Fin 2 ⊕ Fin 2) B,
      MvPowerSeries.subst (Sum.elim
        (fun j => MvPowerSeries.subst (fun l => (MvPowerSeries.X (Sum.inl l) : MvPowerSeries (Fin 2 ⊕ Fin 2) B)) (ρ j))
        (fun j => MvPowerSeries.subst (fun l => (MvPowerSeries.X (Sum.inr l) : MvPowerSeries (Fin 2 ⊕ Fin 2) B)) (ρ j))) H =
      MvPowerSeries.subst (Sum.elim
        (fun j => MvPowerSeries.subst (fun l => (MvPowerSeries.X (Sum.inl l) : MvPowerSeries (Fin 2 ⊕ Fin 2) B)) (ρ j))
        (fun j => MvPowerSeries.subst (fun l => (MvPowerSeries.X (Sum.inr l) : MvPowerSeries (Fin 2 ⊕ Fin 2) B)) (ρ j))) H' → H = H')
    (hβ0 : ∀ i, MvPowerSeries.constantCoeff (β i) = 0)
    (hβρ : β.comp ρ = X.act ((p : Zp2 p) ^ N)) :
    FormalODModule.IsODHom Y X β := by

  have hρ0 : ∀ i, MvPowerSeries.constantCoeff (ρ i) = 0 := hρ.constantCoeff
  have hP : FormalODModule.IsODHom X X (X.act ((p : Zp2 p) ^ N)) := FormalODModule.IsODHom.act_natCast_pow X N
  have hP0 : ∀ i, MvPowerSeries.constantCoeff (X.act ((p : Zp2 p) ^ N) i) = 0 := hP.constantCoeff
  refine ⟨⟨hβ0, fun i => ?_⟩, fun a => ?_, ?_⟩
  ·
    apply hinj2
    change MvPowerSeries.subst (dbl ρ) (MvPowerSeries.subst Y.F.toPowerSeries (β i)) =
      MvPowerSeries.subst (dbl ρ) (MvPowerSeries.subst (dbl β) (X.F.toPowerSeries i))
    have hρlaw : ∀ k, MvPowerSeries.subst X.F.toPowerSeries (ρ k) = MvPowerSeries.subst (dbl ρ) (Y.F.toPowerSeries k) :=
      hρ.1.2
    have hPlaw : MvPowerSeries.subst X.F.toPowerSeries (X.act ((p : Zp2 p) ^ N) i) =
        MvPowerSeries.subst (dbl (X.act ((p : Zp2 p) ^ N))) (X.F.toPowerSeries i) := hP.1.2 i
    have hβρi : MvPowerSeries.subst ρ (β i) = X.act ((p : Zp2 p) ^ N) i := congrFun hβρ i
    rw [MvPowerSeries.subst_comp_subst_apply Y.F.hasSubst_toPowerSeries (hasSubst_dbl hρ0),
      MvPowerSeries.subst_comp_subst_apply (hasSubst_dbl hβ0) (hasSubst_dbl hρ0), dbl_comp hβ0 hρ0, hβρ]
    have : (fun k => MvPowerSeries.subst (dbl ρ) (Y.F.toPowerSeries k)) = fun k => MvPowerSeries.subst X.F.toPowerSeries (ρ k) :=
      funext fun k => (hρlaw k).symm
    rw [this, ← MvPowerSeries.subst_comp_subst_apply (hasSubst_series hρ0) X.F.hasSubst_toPowerSeries, hβρi, hPlaw]
  ·
    apply cancel hinj
    rw [Series.comp_assoc _ _ _ (Y.isLawHom_act a).1 hρ0, ← hρ.2.1 a, ← Series.comp_assoc _ _ _ hρ0 (X.isLawHom_act a).1,
      hβρ, hP.2.1 a, ← hβρ, ← Series.comp_assoc _ _ _ hβ0 hρ0]
  ·
    apply cancel hinj
    rw [Series.comp_assoc _ _ _ Y.isLawHom_varpi.1 hρ0, ← hρ.2.2, ← Series.comp_assoc _ _ _ hρ0 X.isLawHom_varpi.1,
      hβρ, hP.2.2, ← hβρ, ← Series.comp_assoc _ _ _ hβ0 hρ0]
