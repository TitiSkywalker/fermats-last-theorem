module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.AlgebraicGeometry.Morphisms.FormallyUnramified
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Galois.Prorepresentability
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.AbsoluteGaloisGroup
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Coxeter.Basic
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.HNNExtension
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.CliffordAlgebra.SpinGroup
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SpecialLinearGroup
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.SetTheory.Descriptive.Tree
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Mathlib
public import Definitions.Def_GroupCohomology_ContinuousH2
import Definitions.Def_GroupCohomology_LevelSubgroup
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
namespace P2MW.S_groupCohomology_exists_coind_mem_levelCocycles2_eval_one_eq

set_option autoImplicit false

universe u

open CategoryTheory

namespace P2mS26U5

open IntermediateField groupCohomology

section levels

variable {G : Type u} [Group G] {r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)}

theorem exists_isGalois_ge (F : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ F] :
    ∃ F' : IntermediateField ℚ (AlgebraicClosure ℚ),
      FiniteDimensional ℚ F' ∧ IsGalois ℚ F' ∧ F ≤ F' := by
  haveI : Normal ℚ (AlgebraicClosure ℚ) := by
    convert @IsAlgClosure.normal ℚ (AlgebraicClosure ℚ) _ _ (AlgebraicClosure.instAlgebra ℚ) inferInstance
    rfl
  let L : IntermediateField ℚ (AlgebraicClosure ℚ) := IntermediateField.normalClosure ℚ F (AlgebraicClosure ℚ)
  haveI : FiniteDimensional ℚ L := normalClosure.is_finiteDimensional ℚ F (AlgebraicClosure ℚ)
  haveI : Normal ℚ L := normalClosure.normal ℚ F (AlgebraicClosure ℚ)
  haveI : IsGalois ℚ L := ⟨⟩
  exact ⟨L, inferInstance, inferInstance, IntermediateField.le_normalClosure F⟩

theorem lc₂ {X : Type*} {f : G × G → X} (hf : IsLevelConstant₂ r f) :
    ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧ IsGalois ℚ F ∧
      ∀ g g' s : G, r s ∈ F.fixingSubgroup →
        f (g * s, g') = f (g, g') ∧ f (s * g, g') = f (g, g') ∧
        f (g, g' * s) = f (g, g') ∧ f (g, s * g') = f (g, g') := by
  obtain ⟨F₀, hF₀, h⟩ := hf
  haveI := hF₀
  obtain ⟨F, hF, hG, hle⟩ := exists_isGalois_ge F₀
  haveI := hG
  have hN : (F.fixingSubgroup.comap r).Normal := inferInstance
  refine ⟨F, hF, hG, fun g g' s hs => ?_⟩
  have h1 : r 1 ∈ F₀.fixingSubgroup := by rw [map_one]; exact one_mem _
  have hs₀ : r s ∈ F₀.fixingSubgroup := fixingSubgroup_antitone hle hs
  have hcg : r (g⁻¹ * s * g) ∈ F₀.fixingSubgroup :=
    fixingSubgroup_antitone hle (by simpa using hN.conj_mem s hs g⁻¹)
  have hcg' : r (g'⁻¹ * s * g') ∈ F₀.fixingSubgroup :=
    fixingSubgroup_antitone hle (by simpa using hN.conj_mem s hs g'⁻¹)
  refine ⟨?_, ?_, ?_, ?_⟩
  · simpa using h g g' s 1 hs₀ h1
  · simpa [show g * (g⁻¹ * s * g) = s * g by group] using h g g' (g⁻¹ * s * g) 1 hcg h1
  · simpa using h g g' 1 s h1 hs₀
  · simpa [show g' * (g'⁻¹ * s * g') = s * g' by group] using h g g' 1 (g'⁻¹ * s * g') h1 hcg'

end levels

section smooth

variable {k G : Type u} [CommRing k] [Group G]
  {r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)} {M : Rep k G}
  (hsm : ∀ m : M, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
      ∀ s, r s ∈ F.fixingSubgroup → M.ρ s m = m)
include hsm

end smooth

section qti

variable {k G : Type u} [CommRing k] [Group G] (M : Rep k G) (U : Subgroup G) [U.Normal]

end qti

end P2mS26U5

open groupCohomology in
theorem solution {k G : Type u} [CommRing k] [Group G]
    (r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) (S : Subgroup G)
    (hS : ∃ F₀ : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F₀ ∧ F₀.fixingSubgroup.comap r ≤ S)
    (N : Rep.{u} k S) (b : S × S → N) (hb : b ∈ groupCohomology.levelCocycles₂ (r.comp S.subtype) N) :
    ∃ c : G × G → Rep.coind S.subtype N, c ∈ groupCohomology.levelCocycles₂ r (Rep.coind S.subtype N) ∧
      ∀ s s' : S, ((c ((s : G), (s' : G)) : Rep.coind S.subtype N) : G → N) 1 = b (s, s') := by
  classical

  let rep₀ : G → G := fun g => (Quotient.mk (QuotientGroup.rightRel S) g).out
  have rep₀_spec : ∀ g : G, g * (rep₀ g)⁻¹ ∈ S := fun g =>
    QuotientGroup.rightRel_apply.1 (Quotient.mk_out (s := QuotientGroup.rightRel S) g)
  have rep₀_mul : ∀ (s : G) (_ : s ∈ S) (g : G), rep₀ (s * g) = rep₀ g := fun s hs g => by
    show (Quotient.mk _ (s * g)).out = (Quotient.mk _ g).out
    congr 1
    apply Quotient.sound
    show @Setoid.r _ (QuotientGroup.rightRel S) (s * g) g
    rw [QuotientGroup.rightRel_apply]; simpa using hs
  have h1S : rep₀ 1 ∈ S := by simpa using rep₀_spec 1
  let rep : G → G := fun g => (rep₀ 1)⁻¹ * rep₀ g
  have rep_spec : ∀ g : G, g * (rep g)⁻¹ ∈ S := fun g => by
    show g * ((rep₀ 1)⁻¹ * rep₀ g)⁻¹ ∈ S
    rw [mul_inv_rev, inv_inv, ← mul_assoc]
    exact S.mul_mem (rep₀_spec g) h1S
  have rep_mul : ∀ (s : G) (_ : s ∈ S) (g : G), rep (s * g) = rep g := fun s hs g => by
    show (rep₀ 1)⁻¹ * rep₀ (s * g) = (rep₀ 1)⁻¹ * rep₀ g
    rw [rep₀_mul s hs g]
  have rep_one : rep 1 = 1 := by show (rep₀ 1)⁻¹ * rep₀ 1 = 1; exact inv_mul_cancel _
  let σ : G → S := fun x => ⟨x * (rep x)⁻¹, rep_spec x⟩
  have σ_mul : ∀ (s : S) (x : G), σ ((s : G) * x) = s * σ x := fun s x => by
    apply Subtype.ext
    show (s : G) * x * (rep ((s : G) * x))⁻¹ = s * (x * (rep x)⁻¹)
    rw [rep_mul _ s.2, mul_assoc]
  have σ_one : σ 1 = 1 := by apply Subtype.ext; show 1 * (rep 1)⁻¹ = 1; rw [rep_one]; simp
  have σ_S : ∀ s : S, σ s = s := fun s => by rw [← mul_one (s : G), σ_mul, σ_one, mul_one]

  let cfun : G → G → G → N := fun g h x =>
    N.ρ (σ x) (b ((σ x)⁻¹ * σ (x * g), (σ (x * g))⁻¹ * σ (x * g * h)))
  have cmem : ∀ g h, cfun g h ∈ Representation.coindV S.subtype N.ρ := fun g h s x => by
    show N.ρ (σ ((s : G) * x)) (b ((σ ((s : G) * x))⁻¹ * σ ((s : G) * x * g), (σ ((s : G) * x * g))⁻¹ * σ ((s : G) * x * g * h)))
      = N.ρ s (N.ρ (σ x) (b ((σ x)⁻¹ * σ (x * g), (σ (x * g))⁻¹ * σ (x * g * h))))
    rw [mul_assoc (s : G) x g, mul_assoc (s : G) (x * g) h, σ_mul, σ_mul, σ_mul, mul_inv_rev, mul_inv_rev,
      mul_assoc (σ x)⁻¹ s⁻¹, inv_mul_cancel_left, mul_assoc (σ (x * g))⁻¹ s⁻¹, inv_mul_cancel_left,
      map_mul, Module.End.mul_apply]
  let c : G × G → Rep.coind S.subtype N := fun p => ⟨cfun p.1 p.2, cmem p.1 p.2⟩
  have c_apply : ∀ g h x, ((c (g, h) : Rep.coind S.subtype N) : G → N) x
      = N.ρ (σ x) (b ((σ x)⁻¹ * σ (x * g), (σ (x * g))⁻¹ * σ (x * g * h))) := fun _ _ _ => rfl
  have hcoc : c ∈ cocycles₂ (Rep.coind S.subtype N) := by
    rw [mem_cocycles₂_iff]
    intro g h j
    apply Subtype.ext
    funext x
    show ((c (g * h, j) : Rep.coind S.subtype N) : G → N) x + ((c (g, h) : Rep.coind S.subtype N) : G → N) x
      = ((c (h, j) : Rep.coind S.subtype N) : G → N) (x * g) + ((c (g, h * j) : Rep.coind S.subtype N) : G → N) x
    rw [c_apply, c_apply, c_apply, c_apply, ← mul_assoc x g h, ← mul_assoc (x * g) h j]
    have e1 : (σ x)⁻¹ * σ (x * g * h) = ((σ x)⁻¹ * σ (x * g)) * ((σ (x * g))⁻¹ * σ (x * g * h)) := by group
    have e2 : (σ (x * g))⁻¹ * σ (x * g * h * j)
        = ((σ (x * g))⁻¹ * σ (x * g * h)) * ((σ (x * g * h))⁻¹ * σ (x * g * h * j)) := by group
    rw [e1, e2, ← map_add, (mem_cocycles₂_iff b).1 hb.1, map_add, ← Module.End.mul_apply, ← map_mul,
      mul_inv_cancel_left]
  have hev : ∀ s s' : S, ((c ((s : G), (s' : G)) : Rep.coind S.subtype N) : G → N) 1 = b (s, s') := by
    intro s s'
    rw [c_apply, one_mul, ← Subgroup.coe_mul, σ_one, σ_S, σ_S, inv_one, one_mul, inv_mul_cancel_left, map_one,
      Module.End.one_apply]

  obtain ⟨F₀, hF₀, hle₀⟩ := hS
  obtain ⟨Fb, hFb, hGb, hinv⟩ := P2mS26U5.lc₂ hb.2
  haveI := hF₀; haveI := hFb
  obtain ⟨F, hF, hG, hle⟩ := P2mS26U5.exists_isGalois_ge (F₀ ⊔ Fb)
  haveI := hF; haveI := hG
  have hN : (F.fixingSubgroup.comap r).Normal := inferInstance
  have hUS : F.fixingSubgroup.comap r ≤ S :=
    (Subgroup.comap_mono (IntermediateField.fixingSubgroup_antitone (le_sup_left.trans hle))).trans hle₀
  have hUb : ∀ (v : G) (hv : v ∈ F.fixingSubgroup.comap r), (r.comp S.subtype) ⟨v, hUS hv⟩ ∈ Fb.fixingSubgroup :=
    fun v hv => IntermediateField.fixingSubgroup_antitone (le_sup_right.trans hle) hv
  refine ⟨c, ⟨hcoc, F, hF, fun g h u u' hu hu' => ?_⟩, hev⟩
  apply Subtype.ext
  funext x
  show ((c (g * u, h * u') : Rep.coind S.subtype N) : G → N) x = ((c (g, h) : Rep.coind S.subtype N) : G → N) x
  rw [c_apply, c_apply]

  have hu₁ : rep (x * g) * u * (rep (x * g))⁻¹ ∈ F.fixingSubgroup.comap r := hN.conj_mem u hu _
  have hw : h⁻¹ * u * h * u' ∈ F.fixingSubgroup.comap r :=
    Subgroup.mul_mem _ (by simpa using hN.conj_mem u hu h⁻¹) hu'
  have hu₃ : rep (x * g * h) * (h⁻¹ * u * h * u') * (rep (x * g * h))⁻¹ ∈ F.fixingSubgroup.comap r :=
    hN.conj_mem _ hw _
  have hrep1 : rep (x * (g * u)) = rep (x * g) := by
    rw [show x * (g * u) = (x * g * u * (x * g)⁻¹) * (x * g) by group,
      rep_mul _ (hUS (hN.conj_mem u hu (x * g)))]
  have hrep2 : rep (x * (g * u) * (h * u')) = rep (x * g * h) := by
    rw [show x * (g * u) * (h * u') = (x * g * h * (h⁻¹ * u * h * u') * (x * g * h)⁻¹) * (x * g * h) by group,
      rep_mul _ (hUS (hN.conj_mem _ hw (x * g * h)))]
  set u₁ : S := ⟨_, hUS hu₁⟩ with hu₁def
  set u₃ : S := ⟨_, hUS hu₃⟩ with hu₃def
  have h1 : (r.comp S.subtype) u₁ ∈ Fb.fixingSubgroup := hUb _ hu₁
  have h3 : (r.comp S.subtype) u₃ ∈ Fb.fixingSubgroup := hUb _ hu₃
  have e1 : σ (x * (g * u)) = σ (x * g) * u₁ := by
    apply Subtype.ext
    show x * (g * u) * (rep (x * (g * u)))⁻¹ = x * g * (rep (x * g))⁻¹ * (rep (x * g) * u * (rep (x * g))⁻¹)
    rw [hrep1]; group
  have e2 : σ (x * (g * u) * (h * u')) = σ (x * g * h) * u₃ := by
    apply Subtype.ext
    show x * (g * u) * (h * u') * (rep (x * (g * u) * (h * u')))⁻¹
      = x * g * h * (rep (x * g * h))⁻¹ * (rep (x * g * h) * (h⁻¹ * u * h * u') * (rep (x * g * h))⁻¹)
    rw [hrep2]; group
  have e3 : (σ x)⁻¹ * (σ (x * g) * u₁) = ((σ x)⁻¹ * σ (x * g)) * u₁ := by group
  have e4 : (σ (x * g) * u₁)⁻¹ * (σ (x * g * h) * u₃) = u₁⁻¹ * (((σ (x * g))⁻¹ * σ (x * g * h)) * u₃) := by group
  have h1' : (r.comp S.subtype) u₁⁻¹ ∈ Fb.fixingSubgroup := by rw [map_inv]; exact Subgroup.inv_mem _ h1
  rw [e1, e2, e3, e4, (hinv _ _ u₁ h1).1, (hinv _ _ u₁⁻¹ h1').2.2.2, (hinv _ _ u₃ h3).2.2.1]
