module
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Language
import Mathlib.Data.BitVec
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SpecialLinearGroup
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Inverse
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
namespace P2MW.S_CerednikDrinfeld_FormalODModule_nthSeries_pow_comp_comp_act_inv_eq_of_nthSeries_mul_comp_eq

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal

namespace P2mWs44UR

variable {p : ℕ} [Fact p.Prime] {B S : Type} [CommRing B] [CommRing S]

noncomputable abbrev A (X : FormalODModule p B) (f : B →+* S) (a : Zp2 p) : Series S := (X.act a).map f

theorem A_const (X : FormalODModule p B) (f : B →+* S) (a : Zp2 p) (i : Fin 2) :
    MvPowerSeries.constantCoeff (A X f a i) = 0 := by
  show MvPowerSeries.constantCoeff (MvPowerSeries.map f (X.act a i)) = 0
  rw [MvPowerSeries.constantCoeff_map, (X.isLawHom_act a).1 i, map_zero]

theorem A_mul (X : FormalODModule p B) (f : B →+* S) (a b : Zp2 p) :
    A X f (a * b) = (A X f a).comp (A X f b) := by
  show (X.act (a * b)).map f = ((X.act a).map f).comp ((X.act b).map f)
  rw [X.act_mul, Series.map_comp f _ _ (X.isLawHom_act b).1]

theorem A_one (X : FormalODModule p B) (f : B →+* S) : A X f 1 = Series.id S := by
  show (X.act 1).map f = Series.id S
  rw [X.act_one, Series.map_id]

theorem A_natCast (X : FormalODModule p B) (f : B →+* S) (n : ℕ) :
    Series.map f (X.F.nthSeries n) = A X f (n : Zp2 p) := by
  show Series.map f (X.F.nthSeries n) = (X.act (n : Zp2 p)).map f
  rw [X.act_natCast]

theorem A_inv_comp (X : FormalODModule p B) (f : B →+* S) (w : (Zp2 p)ˣ) (φ : Series S)
    (hφ : ∀ i, MvPowerSeries.constantCoeff (φ i) = 0) :
    (A X f ((w⁻¹ : (Zp2 p)ˣ) : Zp2 p)).comp ((A X f (w : Zp2 p)).comp φ) = φ := by
  rw [← Series.comp_assoc _ _ _ (A_const X f _) hφ, ← A_mul, Units.inv_mul, A_one,
    Series.id_comp _ hφ]

end P2mWs44UR

open P2mWs44UR in
theorem solution
    {p : ℕ} [Fact p.Prime] {B R₀ S : Type} [CommRing B] [CommRing R₀] [CommRing S]
    (X : FormalODModule p B) (X₀ : FormalODModule p R₀) (f : B →+* S) (g : R₀ →+* S)
    (σ σf ε : Series S)
    (hσ0 : ∀ i, MvPowerSeries.constantCoeff (σ i) = 0) (hσf0 : ∀ i, MvPowerSeries.constantCoeff (σf i) = 0)
    (hε0 : ∀ i, MvPowerSeries.constantCoeff (ε i) = 0)
    (hlin : ∀ m : ℕ, (Series.map f (X.F.nthSeries m)).comp σf = σf.comp (Series.map g (X₀.F.nthSeries m)))
    (u v α β : ℕ) (hu : IsUnit ((u : ℕ) : Zp2 p)) (hv : IsUnit ((v : ℕ) : Zp2 p))
    (h : (Series.map f (X.F.nthSeries (u * p ^ α))).comp (σ.comp ε) =
      (Series.map f (X.F.nthSeries (u * v * p ^ β))).comp σf) :
    (Series.map f (X.F.nthSeries (p ^ α))).comp (σ.comp (ε.comp (Series.map g (X₀.act ((hv.unit⁻¹ : (Zp2 p)ˣ) : Zp2 p))))) =
      (Series.map f (X.F.nthSeries (p ^ β))).comp σf := by

  have hσε0 : ∀ i, MvPowerSeries.constantCoeff ((σ.comp ε) i) = 0 :=
    Series.constantCoeff_comp hσ0 hε0
  have hGc : ∀ (a : Zp2 p) (i : Fin 2), MvPowerSeries.constantCoeff (A X₀ g a i) = 0 :=
    fun a i => A_const X₀ g a i

  have hcast1 : ((u * p ^ α : ℕ) : Zp2 p) = (hu.unit : Zp2 p) * ((p ^ α : ℕ) : Zp2 p) := by
    rw [IsUnit.unit_spec]; push_cast; ring
  have hcast2 : ((u * v * p ^ β : ℕ) : Zp2 p) =
      (hu.unit : Zp2 p) * (((p ^ β : ℕ) : Zp2 p) * (hv.unit : Zp2 p)) := by
    rw [IsUnit.unit_spec, IsUnit.unit_spec]; push_cast; ring

  rw [A_natCast, A_natCast, hcast1, hcast2, A_mul, A_mul,
    Series.comp_assoc _ _ _ (A_const X f _) hσε0, Series.comp_assoc _ _ _ (A_const X f _) hσf0] at h
  have h1 := congrArg (fun ψ => (A X f ((hu.unit⁻¹ : (Zp2 p)ˣ) : Zp2 p)).comp ψ) h
  rw [A_inv_comp X f hu.unit _ (Series.constantCoeff_comp (A_const X f _) hσε0),
    A_inv_comp X f hu.unit _ (Series.constantCoeff_comp (A_const X f _) hσf0),
    A_mul, Series.comp_assoc _ _ _ (A_const X f _) hσf0] at h1

  have hv' : (A X f (hv.unit : Zp2 p)).comp σf = σf.comp (A X₀ g (hv.unit : Zp2 p)) := by
    rw [IsUnit.unit_spec, ← A_natCast, ← A_natCast]
    exact hlin v
  rw [hv'] at h1

  have h2 := congrArg (fun ψ => ψ.comp (A X₀ g ((hv.unit⁻¹ : (Zp2 p)ˣ) : Zp2 p))) h1
  rw [Series.comp_assoc _ _ _ hσε0 (hGc _), Series.comp_assoc _ _ _ hε0 (hGc _),
    Series.comp_assoc _ _ _ (Series.constantCoeff_comp hσf0 (hGc _)) (hGc _),
    Series.comp_assoc _ _ _ (hGc _) (hGc _), ← A_mul, Units.mul_inv, A_one, Series.comp_id] at h2
  rw [A_natCast, A_natCast]
  exact h2
