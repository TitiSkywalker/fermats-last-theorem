module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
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
import Mathlib.Algebra.Tropical.Lattice
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Convex.SimplicialComplex.Basic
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
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Graph.Lattice
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.Sum.Lattice
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.AbsoluteGaloisGroup
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
public import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Coxeter.Basic
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.HNNExtension
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.ModelTheory.Order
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
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Concept
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.SetTheory.Descriptive.Tree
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.DiscreteQuotient
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
import Definitions.Def_GroupCohomology_ContinuousH2
public import Definitions.Def_GroupCohomology_ContinuousH2Map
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
namespace P2MW.S_groupCohomology_exists_forall_restrict_comap_mem_levelCoboundaries2_of_finiteDimensional

set_option autoImplicit false
set_option maxHeartbeats 3200000
open groupCohomology

theorem solution
    {p : ℕ} [Fact p.Prime] {Γ : Type} [Group Γ]
    (r : Γ →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ))
    (T : ℕ → Subgroup Γ) (hT : ∀ N M : ℕ, 0 < N → N ∣ M → T M ≤ T N)
    (S : Subgroup Γ) (B : Rep.{0} (ZMod p) S) (N₀ : ℕ) (hN₀ : 0 < N₀)
    (hfin : FiniteDimensional (ZMod p)
      (continuousH2 (r.comp (S ⊓ T N₀).subtype) (Rep.res (Subgroup.inclusion (inf_le_left : S ⊓ T N₀ ≤ S)) B)))
    (hvanish : ∀ z : ↥(S ⊓ T N₀) × ↥(S ⊓ T N₀) → B,
      z ∈ levelCocycles₂ (r.comp (S ⊓ T N₀).subtype) (Rep.res (Subgroup.inclusion (inf_le_left : S ⊓ T N₀ ≤ S)) B) →
      ∃ (N : ℕ) (_ : 0 < N),
        (fun g : ↥((T N).comap (S ⊓ T N₀).subtype) × ↥((T N).comap (S ⊓ T N₀).subtype) =>
            z (((T N).comap (S ⊓ T N₀).subtype).subtype g.1, ((T N).comap (S ⊓ T N₀).subtype).subtype g.2))
          ∈ levelCoboundaries₂ ((r.comp (S ⊓ T N₀).subtype).comp ((T N).comap (S ⊓ T N₀).subtype).subtype)
              (Rep.res ((T N).comap (S ⊓ T N₀).subtype).subtype (Rep.res (Subgroup.inclusion (inf_le_left : S ⊓ T N₀ ≤ S)) B))) :
    ∃ (N : ℕ) (hle : (T N).comap S.subtype ≤ (T N₀).comap S.subtype), 0 < N ∧ N₀ ∣ N ∧
      ∀ b : ↥((T N₀).comap S.subtype) × ↥((T N₀).comap S.subtype) → B,
        b ∈ levelCocycles₂ ((r.comp S.subtype).comp ((T N₀).comap S.subtype).subtype) (Rep.res ((T N₀).comap S.subtype).subtype B) →
        (fun g : ↥((T N).comap S.subtype) × ↥((T N).comap S.subtype) => b (Subgroup.inclusion hle g.1, Subgroup.inclusion hle g.2))
          ∈ levelCoboundaries₂ ((r.comp S.subtype).comp ((T N).comap S.subtype).subtype) (Rep.res ((T N).comap S.subtype).subtype B) := by
  classical

  let U : ℕ → Subgroup S := fun M => (T M).comap S.subtype
  let S' : Subgroup Γ := S ⊓ T N₀
  let U' : ℕ → Subgroup S' := fun M => (T M).comap S'.subtype
  let ι : ↥S' →* ↥S := Subgroup.inclusion (inf_le_left : S ⊓ T N₀ ≤ S)
  let B' : Rep.{0} (ZMod p) ↥S' := Rep.res ι B
  haveI := hfin

  let toU : ↥S' →* ↥(U N₀) :=
    { toFun := fun g => ⟨⟨g.1, g.2.1⟩, g.2.2⟩, map_one' := rfl, map_mul' := fun _ _ => rfl }

  let bs := Module.finBasis (ZMod p) (continuousH2 (r.comp S'.subtype) B')
  have hrep : ∀ i, ∃ z : levelCocycles₂ (r.comp S'.subtype) B', continuousH2π _ B' z = bs i :=
    fun i => Submodule.mkQ_surjective _ (bs i)
  choose z hz using hrep

  have hdie := fun i => hvanish (z i) (z i).2
  choose Ni hNi hzi using hdie

  let N : ℕ := N₀ * ∏ i, Ni i
  have hN : 0 < N := Nat.mul_pos hN₀ (Finset.prod_pos fun i _ => hNi i)
  have hN₀N : N₀ ∣ N := dvd_mul_right _ _
  have hNiN : ∀ i, Ni i ∣ N := fun i => (Finset.dvd_prod_of_mem _ (Finset.mem_univ i)).mul_left N₀
  have hle : U N ≤ U N₀ := Subgroup.comap_mono (hT N₀ N hN₀ hN₀N)
  have hj : ∀ i, U' N ≤ U' (Ni i) := fun i => Subgroup.comap_mono (hT (Ni i) N (hNi i) (hNiN i))

  let RN : (↥S' × ↥S' → B') →ₗ[ZMod p] (↥(U' N) × ↥(U' N) → Rep.res (U' N).subtype B') :=
    cochainsPullPush₂ (A := B') (B := Rep.res (U' N).subtype B') (U' N).subtype LinearMap.id
  have hRNcob : ∀ x : ↥S' × ↥S' → B', x ∈ levelCoboundaries₂ (r.comp S'.subtype) B' →
      RN x ∈ levelCoboundaries₂ ((r.comp S'.subtype).comp (U' N).subtype) (Rep.res (U' N).subtype B') := fun x hx =>
    cochainsPullPush₂_mem_levelCoboundaries₂ (rH := r.comp S'.subtype) (rG := (r.comp S'.subtype).comp (U' N).subtype)
      (A := B') (B := Rep.res (U' N).subtype B') (U' N).subtype (fun _ => rfl) LinearMap.id (fun _ _ => rfl) hx
  have hzN : ∀ i, RN (z i : ↥S' × ↥S' → B') ∈ levelCoboundaries₂ ((r.comp S'.subtype).comp (U' N).subtype) (Rep.res (U' N).subtype B') := by
    intro i
    have h := cochainsPullPush₂_mem_levelCoboundaries₂ (rH := (r.comp S'.subtype).comp (U' (Ni i)).subtype)
      (rG := (r.comp S'.subtype).comp (U' N).subtype) (A := Rep.res (U' (Ni i)).subtype B') (B := Rep.res (U' N).subtype B')
      (Subgroup.inclusion (hj i)) (fun _ => rfl) LinearMap.id (fun _ _ => rfl) (hzi i)
    have heq : (cochainsPullPush₂ (A := Rep.res (U' (Ni i)).subtype B') (B := Rep.res (U' N).subtype B')
          (Subgroup.inclusion (hj i)) LinearMap.id
          (fun g : ↥(U' (Ni i)) × ↥(U' (Ni i)) => (z i : ↥S' × ↥S' → B') ((U' (Ni i)).subtype g.1, (U' (Ni i)).subtype g.2)))
        = RN (z i : ↥S' × ↥S' → B') := by
      funext g
      rfl
    rw [heq] at h
    exact h
  refine ⟨N, hle, hN, hN₀N, fun b hb => ?_⟩

  let b' : ↥S' × ↥S' → B' := fun g => b (toU g.1, toU g.2)
  have hb' : b' ∈ levelCocycles₂ (r.comp S'.subtype) B' :=
    cochainsPullPush₂_mem_levelCocycles₂ (rH := (r.comp S.subtype).comp (U N₀).subtype) (rG := r.comp S'.subtype)
      (A := Rep.res (U N₀).subtype B) (B := B') toU (fun _ => rfl) LinearMap.id (fun _ _ => rfl) hb

  let x : levelCocycles₂ (r.comp S'.subtype) B' := ⟨b', hb'⟩
  let c := bs.repr (continuousH2π _ B' x)
  let w : levelCocycles₂ (r.comp S'.subtype) B' := ∑ i, c i • z i
  have hxw : ((x - w : levelCocycles₂ (r.comp S'.subtype) B') : ↥S' × ↥S' → B') ∈ levelCoboundaries₂ (r.comp S'.subtype) B' := by
    rw [← continuousH2π_eq_zero_iff, map_sub, sub_eq_zero]
    show continuousH2π _ B' x = continuousH2π _ B' (∑ i, c i • z i)
    rw [map_sum]
    simp_rw [map_smul, hz]
    exact (bs.sum_repr _).symm

  have hRNw : RN (w : ↥S' × ↥S' → B') ∈ levelCoboundaries₂ ((r.comp S'.subtype).comp (U' N).subtype) (Rep.res (U' N).subtype B') := by
    have : (w : ↥S' × ↥S' → B') = ∑ i, c i • (z i : ↥S' × ↥S' → B') := by
      show ((∑ i, c i • z i : levelCocycles₂ (r.comp S'.subtype) B') : ↥S' × ↥S' → B') = _
      rw [Submodule.coe_sum]
      rfl
    rw [this, map_sum]
    refine Submodule.sum_mem _ fun i _ => ?_
    rw [map_smul]
    exact Submodule.smul_mem _ _ (hzN i)
  have hRNb : RN b' ∈ levelCoboundaries₂ ((r.comp S'.subtype).comp (U' N).subtype) (Rep.res (U' N).subtype B') := by
    have hsplit : b' = ((x - w : levelCocycles₂ (r.comp S'.subtype) B') : ↥S' × ↥S' → B') + (w : ↥S' × ↥S' → B') := by
      rw [Submodule.coe_sub, sub_add_cancel]
    rw [hsplit, map_add]
    exact Submodule.add_mem _ (hRNcob _ hxw) hRNw

  let θ : ↥(U N) →* ↥(U' N) :=
    { toFun := fun v => ⟨⟨(v.1 : Γ), ⟨v.1.2, hle v.2⟩⟩, v.2⟩
      map_one' := rfl
      map_mul' := fun _ _ => rfl }
  have key := cochainsPullPush₂_mem_levelCoboundaries₂ (rH := (r.comp S'.subtype).comp (U' N).subtype)
    (rG := (r.comp S.subtype).comp (U N).subtype) (A := Rep.res (U' N).subtype B') (B := Rep.res (U N).subtype B)
    θ (fun _ => rfl) LinearMap.id (fun _ _ => rfl) hRNb
  have hfun : (fun g : ↥(U N) × ↥(U N) => b (Subgroup.inclusion hle g.1, Subgroup.inclusion hle g.2))
      = cochainsPullPush₂ (A := Rep.res (U' N).subtype B') (B := Rep.res (U N).subtype B) θ LinearMap.id (RN b') :=
    funext fun _ => rfl
  show (fun g : ↥(U N) × ↥(U N) => b (Subgroup.inclusion hle g.1, Subgroup.inclusion hle g.2)) ∈ _
  rw [hfun]
  exact key
