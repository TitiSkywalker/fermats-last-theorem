module
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Functor.Functorial
import Mathlib.CategoryTheory.Galois.Prorepresentability
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Data.BitVec
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.PNat.Factors
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.AbsoluteGaloisGroup
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Coxeter.Basic
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.HNNExtension
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.CliffordAlgebra.SpinGroup
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SpecialLinearGroup
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Functoriality
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Descriptive.Tree
import Mathlib.SetTheory.ZFC.Basic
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
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.Sets.Order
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
namespace P2MW.S_groupCohomology_finrank_continuous_res_subgroupOf_eq_res_inclusion

set_option autoImplicit false
set_option maxHeartbeats 1600000

universe u

open CategoryTheory

open groupCohomology in
theorem solution {k G : Type u} [Field k] [Group G]
    (r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) (S' S : Subgroup G) (hle : S' ≤ S) (N : Rep.{u} k S) :
    Module.finrank k (Rep.res (S'.subgroupOf S).subtype N).ρ.invariants
        = Module.finrank k (Rep.res (Subgroup.inclusion hle) N).ρ.invariants ∧
    Module.finrank k (groupCohomology.continuousH1 ((r.comp S.subtype).comp (S'.subgroupOf S).subtype)
          (Rep.res (S'.subgroupOf S).subtype N))
        = Module.finrank k (groupCohomology.continuousH1 (r.comp S'.subtype) (Rep.res (Subgroup.inclusion hle) N)) ∧
    Module.finrank k (groupCohomology.continuousH2 ((r.comp S.subtype).comp (S'.subgroupOf S).subtype)
          (Rep.res (S'.subgroupOf S).subtype N))
        = Module.finrank k (groupCohomology.continuousH2 (r.comp S'.subtype) (Rep.res (Subgroup.inclusion hle) N)) := by
  classical

  let H₁ := S'.subgroupOf S
  let N₁ : Rep.{u} k H₁ := Rep.res H₁.subtype N
  let N₂ : Rep.{u} k S' := Rep.res (Subgroup.inclusion hle) N
  let r₁ : H₁ →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) := (r.comp S.subtype).comp H₁.subtype
  let r₂ : S' →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) := r.comp S'.subtype
  let e : H₁ ≃* S' := Subgroup.subgroupOfEquivOfLe hle
  have he : ∀ g : H₁, r₂ (e g) = r₁ g := fun _ => rfl
  have he' : ∀ y : S', r₁ (e.symm y) = r₂ y := fun _ => rfl
  refine ⟨?_, ?_, ?_⟩
  ·
    have : N₁.ρ.invariants = N₂.ρ.invariants := by
      ext v
      simp only [Representation.mem_invariants]
      constructor
      · intro h y; exact h (e.symm y)
      · intro h x; exact h (e x)
    show Module.finrank k N₁.ρ.invariants = Module.finrank k N₂.ρ.invariants
    rw [this]
  ·
    let φ : Rep.res e.toMonoidHom N₂ ⟶ N₁ :=
      Rep.ofHom ((LinearMap.id : N →ₗ[k] N).intertwiningMap_of_isIntertwiningMap
        (Rep.res e.toMonoidHom N₂).ρ N₁.ρ (fun _ _ => rfl))
    let ψ : Rep.res e.symm.toMonoidHom N₁ ⟶ N₂ :=
      Rep.ofHom ((LinearMap.id : N →ₗ[k] N).intertwiningMap_of_isIntertwiningMap
        (Rep.res e.symm.toMonoidHom N₁).ρ N₂.ρ (fun _ _ => rfl))
    have cφ : ∀ c : cocycles₁ N₂, (mapCocycles₁ e.toMonoidHom φ c : H₁ → N) = fun g => c (e g) := fun _ => rfl
    have cψ : ∀ c : cocycles₁ N₁, (mapCocycles₁ e.symm.toMonoidHom ψ c : S' → N) = fun y => c (e.symm y) :=
      fun _ => rfl
    have Hφ : ∀ c : cocycles₁ N₂, (map e.toMonoidHom φ 1).hom ((H1π N₂).hom c)
        = (H1π N₁).hom (mapCocycles₁ e.toMonoidHom φ c) := fun c => H1π_comp_map_apply _ _ c
    have Hψ : ∀ c : cocycles₁ N₁, (map e.symm.toMonoidHom ψ 1).hom ((H1π N₁).hom c)
        = (H1π N₂).hom (mapCocycles₁ e.symm.toMonoidHom ψ c) := fun c => H1π_comp_map_apply _ _ c
    have mφ : ∀ x : continuousH1 r₂ N₂, (map e.toMonoidHom φ 1).hom (x : H1 N₂) ∈ continuousH1 r₁ N₁ := by
      intro x
      obtain ⟨c, ⟨F, hF, hc⟩, hx⟩ := (mem_continuousH1_iff r₂ N₂ _).1 x.2
      rw [← hx, Hφ]
      exact H1π_mem_continuousH1 r₁ N₁ ⟨F, hF, fun g s hs => by
        rw [cφ]; show c (e (g * s)) = c (e g); rw [map_mul]; exact hc (e g) (e s) hs⟩
    have mψ : ∀ x : continuousH1 r₁ N₁, (map e.symm.toMonoidHom ψ 1).hom (x : H1 N₁) ∈ continuousH1 r₂ N₂ := by
      intro x
      obtain ⟨c, ⟨F, hF, hc⟩, hx⟩ := (mem_continuousH1_iff r₁ N₁ _).1 x.2
      rw [← hx, Hψ]
      exact H1π_mem_continuousH1 r₂ N₂ ⟨F, hF, fun g s hs => by
        rw [cψ]; show c (e.symm (g * s)) = c (e.symm g); rw [map_mul]; exact hc (e.symm g) (e.symm s) hs⟩
    let Φ : continuousH1 r₂ N₂ →ₗ[k] continuousH1 r₁ N₁ :=
      ((map e.toMonoidHom φ 1).hom ∘ₗ (continuousH1 r₂ N₂).subtype).codRestrict _ mφ
    let Ψ : continuousH1 r₁ N₁ →ₗ[k] continuousH1 r₂ N₂ :=
      ((map e.symm.toMonoidHom ψ 1).hom ∘ₗ (continuousH1 r₁ N₁).subtype).codRestrict _ mψ
    have h1 : ∀ x, Φ (Ψ x) = x := by
      intro x
      obtain ⟨c, -, hx⟩ := (mem_continuousH1_iff r₁ N₁ _).1 x.2
      apply Subtype.ext
      show (map e.toMonoidHom φ 1).hom ((map e.symm.toMonoidHom ψ 1).hom (x : H1 N₁)) = x
      rw [← hx, Hψ, Hφ]
      congr 1
      all_goals
        apply cocycles₁_ext
        intro g
        exact ((congrFun (cφ _) g).trans (congrFun (cψ c) (e g))).trans (congrArg c (e.symm_apply_apply g))
    have h2 : ∀ x, Ψ (Φ x) = x := by
      intro x
      obtain ⟨c, -, hx⟩ := (mem_continuousH1_iff r₂ N₂ _).1 x.2
      apply Subtype.ext
      show (map e.symm.toMonoidHom ψ 1).hom ((map e.toMonoidHom φ 1).hom (x : H1 N₂)) = x
      rw [← hx, Hφ, Hψ]
      congr 1
      all_goals
        apply cocycles₁_ext
        intro y
        exact ((congrFun (cψ _) y).trans (congrFun (cφ c) (e.symm y))).trans (congrArg c (e.apply_symm_apply y))
    exact (LinearEquiv.ofLinear Ψ Φ (LinearMap.ext h2) (LinearMap.ext h1)).finrank_eq
  ·
    let Φ : continuousH2 r₂ N₂ →ₗ[k] continuousH2 r₁ N₁ :=
      continuousH2Map e.toMonoidHom he (LinearMap.id : N →ₗ[k] N) (fun _ _ => rfl)
    let Ψ : continuousH2 r₁ N₁ →ₗ[k] continuousH2 r₂ N₂ :=
      continuousH2Map e.symm.toMonoidHom he' (LinearMap.id : N →ₗ[k] N) (fun _ _ => rfl)
    have h1 : ∀ z, Φ (Ψ z) = z := by
      intro z
      induction z using Submodule.Quotient.induction_on with | _ x =>
      change continuousH2π r₁ N₁ _ = continuousH2π r₁ N₁ x
      congr 1
      all_goals
        apply Subtype.ext
        funext p
        change (x : H₁ × H₁ → N) (e.symm (e p.1), e.symm (e p.2)) = (x : H₁ × H₁ → N) p
        simp only [MulEquiv.symm_apply_apply, Prod.mk.eta]
    have h2 : ∀ z, Ψ (Φ z) = z := by
      intro z
      induction z using Submodule.Quotient.induction_on with | _ x =>
      change continuousH2π r₂ N₂ _ = continuousH2π r₂ N₂ x
      congr 1
      all_goals
        apply Subtype.ext
        funext p
        change (x : S' × S' → N) (e (e.symm p.1), e (e.symm p.2)) = (x : S' × S' → N) p
        simp only [MulEquiv.apply_symm_apply, Prod.mk.eta]
    exact (LinearEquiv.ofLinear Ψ Φ (LinearMap.ext h2) (LinearMap.ext h1)).finrank_eq
