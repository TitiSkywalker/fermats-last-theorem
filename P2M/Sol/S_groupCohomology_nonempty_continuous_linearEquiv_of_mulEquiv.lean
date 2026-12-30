module
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.End
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Functor.Functorial
import Mathlib.CategoryTheory.Galois.Prorepresentability
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Language
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.FieldTheory.AbsoluteGaloisGroup
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Coxeter.Basic
import Mathlib.GroupTheory.HNNExtension
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.CliffordAlgebra.SpinGroup
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SpecialLinearGroup
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Functoriality
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib
import Definitions.Def_GroupCohomology_ContinuousH2
import Definitions.Def_GroupCohomology_ContinuousH2Map
public import Definitions.Def_GroupCohomology_ContinuousH1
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
namespace P2MW.S_groupCohomology_nonempty_continuous_linearEquiv_of_mulEquiv

set_option autoImplicit false
set_option maxHeartbeats 1600000

universe u

open CategoryTheory

open groupCohomology in
theorem solution {k G H : Type u} [CommRing k] [Group G] [Group H]
    (rG : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) (rH : H →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ))
    (e : G ≃* H) (he : ∀ g, rH (e g) = rG g) (NG : Rep.{u} k G) (NH : Rep.{u} k H)
    (φ : NG ≃ₗ[k] NH) (hφ : ∀ (g : G) (x : NG), φ (NG.ρ g x) = NH.ρ (e g) (φ x)) :
    Nonempty (NG.ρ.invariants ≃ₗ[k] NH.ρ.invariants) ∧
    Nonempty (groupCohomology.continuousH1 rG NG ≃ₗ[k] groupCohomology.continuousH1 rH NH) ∧
    Nonempty (groupCohomology.continuousH2 rG NG ≃ₗ[k] groupCohomology.continuousH2 rH NH) := by
  classical
  have he' : ∀ h : H, rG (e.symm h) = rH h := fun h => by rw [← he, MulEquiv.apply_symm_apply]

  have hφ' : ∀ (h : H) (y : NH), φ.symm (NH.ρ h y) = NG.ρ (e.symm h) (φ.symm y) := by
    intro h y
    apply φ.injective
    rw [hφ, MulEquiv.apply_symm_apply, LinearEquiv.apply_symm_apply, LinearEquiv.apply_symm_apply]

  have hφG : ∀ (g : G) (y : NH), φ.symm (NH.ρ (e g) y) = NG.ρ g (φ.symm y) := by
    intro g y; rw [hφ', MulEquiv.symm_apply_apply]
  have hφH : ∀ (h : H) (x : NG), φ (NG.ρ (e.symm h) x) = NH.ρ h (φ x) := by
    intro h x; rw [hφ, MulEquiv.apply_symm_apply]
  refine ⟨?_, ?_, ?_⟩
  ·
    have m₁ : ∀ x : NG.ρ.invariants, φ (x : NG) ∈ NH.ρ.invariants := by
      intro x
      rw [Representation.mem_invariants]
      intro h
      rw [← hφH, x.2 (e.symm h)]
    have m₂ : ∀ y : NH.ρ.invariants, φ.symm (y : NH) ∈ NG.ρ.invariants := by
      intro y
      rw [Representation.mem_invariants]
      intro g
      rw [← hφG, y.2 (e g)]
    refine ⟨LinearEquiv.ofLinear
      ((φ.toLinearMap ∘ₗ NG.ρ.invariants.subtype).codRestrict NH.ρ.invariants m₁)
      ((φ.symm.toLinearMap ∘ₗ NH.ρ.invariants.subtype).codRestrict NG.ρ.invariants m₂) ?_ ?_⟩
    · apply LinearMap.ext; intro y; apply Subtype.ext
      simp
    · apply LinearMap.ext; intro x; apply Subtype.ext
      simp
  ·
    let ψH : Rep.res e.symm.toMonoidHom NG ⟶ NH :=
      Rep.ofHom (φ.toLinearMap.intertwiningMap_of_isIntertwiningMap
        (Rep.res e.symm.toMonoidHom NG).ρ NH.ρ (fun h x => hφH h x))
    let ψG : Rep.res e.toMonoidHom NH ⟶ NG :=
      Rep.ofHom (φ.symm.toLinearMap.intertwiningMap_of_isIntertwiningMap
        (Rep.res e.toMonoidHom NH).ρ NG.ρ (fun g y => hφG g y))
    have cH : ∀ c : cocycles₁ NG, (mapCocycles₁ e.symm.toMonoidHom ψH c : H → NH) = fun h => φ (c (e.symm h)) :=
      fun _ => rfl
    have cG : ∀ c : cocycles₁ NH, (mapCocycles₁ e.toMonoidHom ψG c : G → NG) = fun g => φ.symm (c (e g)) :=
      fun _ => rfl
    have HH : ∀ c : cocycles₁ NG, (map e.symm.toMonoidHom ψH 1).hom ((H1π NG).hom c)
        = (H1π NH).hom (mapCocycles₁ e.symm.toMonoidHom ψH c) := fun c => H1π_comp_map_apply _ _ c
    have HG : ∀ c : cocycles₁ NH, (map e.toMonoidHom ψG 1).hom ((H1π NH).hom c)
        = (H1π NG).hom (mapCocycles₁ e.toMonoidHom ψG c) := fun c => H1π_comp_map_apply _ _ c
    have mH : ∀ x : continuousH1 rG NG, (map e.symm.toMonoidHom ψH 1).hom (x : H1 NG) ∈ continuousH1 rH NH := by
      intro x
      obtain ⟨c, ⟨F, hF, hc⟩, hx⟩ := (mem_continuousH1_iff rG NG _).1 x.2
      rw [← hx, HH]
      exact H1π_mem_continuousH1 rH NH ⟨F, hF, fun g s hs => by
        rw [cH]; show φ (c (e.symm (g * s))) = φ (c (e.symm g))
        rw [map_mul, hc (e.symm g) (e.symm s) (by rw [he']; exact hs)]⟩
    have mG : ∀ x : continuousH1 rH NH, (map e.toMonoidHom ψG 1).hom (x : H1 NH) ∈ continuousH1 rG NG := by
      intro x
      obtain ⟨c, ⟨F, hF, hc⟩, hx⟩ := (mem_continuousH1_iff rH NH _).1 x.2
      rw [← hx, HG]
      exact H1π_mem_continuousH1 rG NG ⟨F, hF, fun g s hs => by
        rw [cG]; show φ.symm (c (e (g * s))) = φ.symm (c (e g))
        rw [map_mul, hc (e g) (e s) (by rw [he]; exact hs)]⟩
    let Φ : continuousH1 rG NG →ₗ[k] continuousH1 rH NH :=
      ((map e.symm.toMonoidHom ψH 1).hom ∘ₗ (continuousH1 rG NG).subtype).codRestrict _ mH
    let Ψ : continuousH1 rH NH →ₗ[k] continuousH1 rG NG :=
      ((map e.toMonoidHom ψG 1).hom ∘ₗ (continuousH1 rH NH).subtype).codRestrict _ mG
    have h1 : ∀ x, Φ (Ψ x) = x := by
      intro x
      obtain ⟨c, -, hx⟩ := (mem_continuousH1_iff rH NH _).1 x.2
      apply Subtype.ext
      show (map e.symm.toMonoidHom ψH 1).hom ((map e.toMonoidHom ψG 1).hom (x : H1 NH)) = x
      rw [← hx, HG, HH]
      congr 1
      apply cocycles₁_ext
      intro h
      rw [cH]
      show φ ((mapCocycles₁ e.toMonoidHom ψG c : G → NG) (e.symm h)) = c h
      rw [cG]
      show φ (φ.symm (c (e (e.symm h)))) = c h
      rw [LinearEquiv.apply_symm_apply, MulEquiv.apply_symm_apply]
    have h2 : ∀ x, Ψ (Φ x) = x := by
      intro x
      obtain ⟨c, -, hx⟩ := (mem_continuousH1_iff rG NG _).1 x.2
      apply Subtype.ext
      show (map e.toMonoidHom ψG 1).hom ((map e.symm.toMonoidHom ψH 1).hom (x : H1 NG)) = x
      rw [← hx, HH, HG]
      congr 1
      apply cocycles₁_ext
      intro g
      rw [cG]
      show φ.symm ((mapCocycles₁ e.symm.toMonoidHom ψH c : H → NH) (e g)) = c g
      rw [cH]
      show φ.symm (φ (c (e.symm (e g)))) = c g
      rw [LinearEquiv.symm_apply_apply, MulEquiv.symm_apply_apply]
    exact ⟨LinearEquiv.ofLinear Φ Ψ (LinearMap.ext h1) (LinearMap.ext h2)⟩
  ·
    let Φ : continuousH2 rG NG →ₗ[k] continuousH2 rH NH :=
      continuousH2Map e.symm.toMonoidHom he' φ.toLinearMap (fun h x => hφH h x)
    let Ψ : continuousH2 rH NH →ₗ[k] continuousH2 rG NG :=
      continuousH2Map e.toMonoidHom he φ.symm.toLinearMap (fun g y => hφG g y)
    have h1 : ∀ z, Φ (Ψ z) = z := by
      intro z
      induction z using Submodule.Quotient.induction_on with | _ x =>
      change continuousH2π rH NH _ = continuousH2π rH NH x
      congr 1
      apply Subtype.ext
      funext p
      change φ (φ.symm ((x : H × H → NH) (e (e.symm p.1), e (e.symm p.2)))) = (x : H × H → NH) p
      simp only [LinearEquiv.apply_symm_apply, MulEquiv.apply_symm_apply]
    have h2 : ∀ z, Ψ (Φ z) = z := by
      intro z
      induction z using Submodule.Quotient.induction_on with | _ x =>
      change continuousH2π rG NG _ = continuousH2π rG NG x
      congr 1
      apply Subtype.ext
      funext p
      change φ.symm (φ ((x : G × G → NG) (e.symm (e p.1), e.symm (e p.2)))) = (x : G × G → NG) p
      simp only [LinearEquiv.symm_apply_apply, MulEquiv.symm_apply_apply, Prod.mk.eta]
    exact ⟨LinearEquiv.ofLinear Φ Ψ (LinearMap.ext h1) (LinearMap.ext h2)⟩
