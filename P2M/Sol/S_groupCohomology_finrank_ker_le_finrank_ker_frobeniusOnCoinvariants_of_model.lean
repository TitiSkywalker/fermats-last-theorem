module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.ColimitFunctor
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Action.Option
import Mathlib.Algebra.Group.Action.Sigma
import Mathlib.Algebra.Group.Action.Sum
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Quotient
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.Module.GradedModule
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.Module.Presentation.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.End
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Lattice
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.AlgebraicGeometry.Modules.Tilde
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Galois.Prorepresentability
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.AbsoluteGaloisGroup
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Coxeter.Basic
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.HNNExtension
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.CliffordAlgebra.SpinGroup
import Mathlib.LinearAlgebra.ExteriorAlgebra.OfAlternating
import Mathlib.LinearAlgebra.FreeModule.ModN
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.CompleteLattice.PiLex
public import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Concept
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.AdicCompletion.Algebra
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_GroupCohomology_TateTwist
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
namespace P2MW.S_groupCohomology_finrank_ker_le_finrank_ker_frobeniusOnCoinvariants_of_model

set_option autoImplicit false
open CategoryTheory Module groupCohomology

universe u

theorem solution
    {k G : Type u} [Field k] [Group G] (M : Rep k G) [FiniteDimensional k M]
    (U W : Subgroup G) [U.Normal] [W.Normal] [U.FiniteIndex] [W.FiniteIndex]
    (hU : ∀ u ∈ U, M.ρ u = 1)
    (q : ℕ) [Fact q.Prime] (hq : (q : k) ≠ 0) (hW : ∀ w ∈ W, ∃ a : ℕ, w ^ (q ^ a) ∈ U)
    (t φ : G)
    (hst : (QuotientGroup.mk φ : G ⧸ W) * QuotientGroup.mk t * (QuotientGroup.mk φ)⁻¹
      ∈ Subgroup.zpowers (QuotientGroup.mk t : G ⧸ W))
    (D : Type u) [AddCommGroup D] [Module k D] [FiniteDimensional k D]
    (π : M →ₗ[k] D)
    (hker : LinearMap.ker π ≤ (⨆ w ∈ W, LinearMap.range (M.ρ w - 1)) ⊔ LinearMap.range (M.ρ t - 1))
    (hπt : LinearMap.range (M.ρ t - 1) ≤ LinearMap.ker π)
    (hπ : Function.Surjective π)
    (hkerW : (⨆ w ∈ W, LinearMap.range (M.ρ w - 1)) ≤ LinearMap.ker π)
    (φD : D →ₗ[k] D) (hφD : φD ∘ₗ π = π ∘ₗ M.ρ φ)
    (m : ℕ) (b : k) (hmb : (m : k) * b = 1) :
    finrank k (LinearMap.ker (φD - b • 1))
      ≤ finrank k (LinearMap.ker (m • frobeniusOnCoinvariants (M.quotientToInvariants W)
        (QuotientGroup.mk t) (QuotientGroup.mk φ) hst - 1)) := by
  classical
  set A := M.quotientToInvariants W with hA
  set F := frobeniusOnCoinvariants A (QuotientGroup.mk t) (QuotientGroup.mk φ) hst with hF
  let V : Submodule k M := Representation.invariants (M.ρ.comp W.subtype)
  let R : Submodule k A := LinearMap.range (A.ρ (QuotientGroup.mk t) - 1)

  have hR : R ≤ LinearMap.ker (π ∘ₗ V.subtype) := by
    rintro _ ⟨v, rfl⟩
    rw [LinearMap.mem_ker, LinearMap.comp_apply]
    refine hπt ⟨v.1, ?_⟩
    rfl
  let ι : (A ⧸ R) →ₗ[k] D := R.liftQ (π ∘ₗ V.subtype) hR
  have hι : ∀ v : A, ι (Submodule.Quotient.mk v) = π (v : M) := fun v => rfl
  have hφDπ : ∀ y, φD (π y) = π (M.ρ φ y) := fun y => LinearMap.congr_fun hφD y
  have hιF : ∀ c, ι (F c) = φD (ι c) := by
    intro c
    induction c using Submodule.Quotient.induction_on with | H v =>
    rw [hF, frobeniusOnCoinvariants_mk, hι, hι, hφDπ]
    rfl

  let U' : Subgroup W := U.subgroupOf W
  haveI : U'.Normal := inferInstance
  haveI : U'.FiniteIndex := inferInstance
  haveI : Fintype (W ⧸ U') := Fintype.ofFinite _
  have hP : IsPGroup q (W ⧸ U') := by
    intro y
    induction y using QuotientGroup.induction_on with | H w =>
    obtain ⟨a, ha⟩ := hW w.1 w.2
    refine ⟨a, ?_⟩
    rw [← QuotientGroup.mk_pow, QuotientGroup.eq_one_iff]
    change ((w ^ q ^ a : W) : G) ∈ U
    rw [Subgroup.coe_pow]
    exact ha
  have hcard : (Fintype.card (W ⧸ U') : k) ≠ 0 := by
    obtain ⟨n, hn⟩ := hP.exists_card_eq
    rw [← Nat.card_eq_fintype_card, hn, Nat.cast_pow]
    exact pow_ne_zero _ hq
  let ρW : W →* Module.End k M := M.ρ.comp W.subtype
  have hU' : U' ≤ ρW.ker := fun u hu => (MonoidHom.mem_ker).2 (hU u.1 hu)
  let ρQ : (W ⧸ U') →* Module.End k M := QuotientGroup.lift U' ρW hU'
  have hρQ : ∀ w : W, ρQ (QuotientGroup.mk w) = M.ρ (w : G) := fun w => rfl
  let e : Module.End k M := (Fintype.card (W ⧸ U') : k)⁻¹ • ∑ x : W ⧸ U', ρQ x
  have he_apply : ∀ y, e y = (Fintype.card (W ⧸ U') : k)⁻¹ • ∑ x : W ⧸ U', ρQ x y := by
    intro y
    rw [LinearMap.smul_apply, LinearMap.sum_apply]

  have he1 : ∀ w ∈ W, ∀ y, e (M.ρ w y) = e y := by
    intro w hw y
    rw [he_apply, he_apply]
    congr 1
    have : ∀ x : W ⧸ U', ρQ x (M.ρ w y) = ρQ (x * QuotientGroup.mk ⟨w, hw⟩) y := by
      intro x
      rw [map_mul, Module.End.mul_apply, hρQ]
    simp_rw [this]
    exact Fintype.sum_equiv (Equiv.mulRight (QuotientGroup.mk ⟨w, hw⟩)) _ _ (fun x => rfl)

  have he2 : ∀ y, e y ∈ V := by
    intro y w
    change M.ρ (w : G) (e y) = e y
    rw [he_apply, map_smul, map_sum]
    congr 1
    have : ∀ x : W ⧸ U', M.ρ (w : G) (ρQ x y) = ρQ (QuotientGroup.mk w * x) y := by
      intro x
      rw [map_mul, Module.End.mul_apply, hρQ]
    simp_rw [this]
    exact Fintype.sum_equiv (Equiv.mulLeft (QuotientGroup.mk w)) _ _ (fun x => rfl)

  have he3 : ∀ y ∈ V, e y = y := by
    intro y hy
    rw [he_apply]
    have : ∀ x : W ⧸ U', ρQ x y = y := by
      intro x
      induction x using QuotientGroup.induction_on with | H w =>
      rw [hρQ]
      exact hy w
    simp_rw [this, Finset.sum_const, Finset.card_univ, ← Nat.cast_smul_eq_nsmul k, smul_smul,
      inv_mul_cancel₀ hcard, one_smul]

  let augW : Submodule k M := ⨆ w ∈ W, LinearMap.range (M.ρ w - 1)
  have he4 : augW ≤ LinearMap.ker e := by
    refine iSup₂_le fun w hw => ?_
    rintro _ ⟨y, rfl⟩
    rw [LinearMap.mem_ker, LinearMap.sub_apply, Module.End.one_apply, map_sub, he1 w hw y, sub_self]

  have he5 : ∀ y, y - e y ∈ augW := by
    intro y
    have hy : y - e y = (Fintype.card (W ⧸ U') : k)⁻¹ • ∑ x : W ⧸ U', (y - ρQ x y) := by
      rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, smul_sub,
        ← Nat.cast_smul_eq_nsmul k, smul_smul, inv_mul_cancel₀ hcard, one_smul, he_apply]
    rw [hy]
    refine augW.smul_mem _ (augW.sum_mem fun x _ => ?_)
    induction x using QuotientGroup.induction_on with | H w =>
    rw [hρQ]
    have : y - M.ρ (w : G) y = -((M.ρ (w : G) - 1) y) := by
      rw [LinearMap.sub_apply, Module.End.one_apply, neg_sub]
    rw [this]
    exact augW.neg_mem (Submodule.mem_iSup_of_mem (w : G) (Submodule.mem_iSup_of_mem w.2 ⟨y, rfl⟩))

  have he6 : ∀ j ∈ augW, M.ρ t j - j ∈ augW := by
    intro j hj
    refine augW.sub_mem ?_ hj
    have hle : augW ≤ augW.comap (M.ρ t) := by
      refine iSup₂_le fun w hw => ?_
      rintro _ ⟨y, rfl⟩
      rw [Submodule.mem_comap]
      have hconj : t * w * t⁻¹ ∈ W := Subgroup.Normal.conj_mem inferInstance w hw t
      have : M.ρ t ((M.ρ w - 1) y) = (M.ρ (t * w * t⁻¹) - 1) (M.ρ t y) := by
        simp only [LinearMap.sub_apply, Module.End.one_apply, map_sub, map_mul, Module.End.mul_apply]
        rw [← Module.End.mul_apply (M.ρ t⁻¹), ← map_mul, inv_mul_cancel, map_one, Module.End.one_apply]
      rw [this]
      exact Submodule.mem_iSup_of_mem (t * w * t⁻¹) (Submodule.mem_iSup_of_mem hconj ⟨_, rfl⟩)
    exact hle hj

  have hVt : ∀ v ∈ V, M.ρ t v ∈ V := fun v hv => Representation.le_comap_invariants M.ρ W t hv

  have hιinj : Function.Injective ι := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro c hc
    induction c using Submodule.Quotient.induction_on with | H v =>
    rw [hι] at hc
    have hv : (v : M) ∈ LinearMap.ker π := hc
    obtain ⟨j, hj, r, ⟨y, rfl⟩, hjr⟩ := Submodule.mem_sup.1 (hker hv)

    have hdecomp : (v : M) - (M.ρ t (e y) - e y) ∈ augW := by
      have : (v : M) - (M.ρ t (e y) - e y) = j + (M.ρ t (y - e y) - (y - e y)) := by
        rw [← hjr, LinearMap.sub_apply, Module.End.one_apply, map_sub]
        abel
      rw [this]
      exact augW.add_mem hj (he6 _ (he5 y))
    have hinV : (v : M) - (M.ρ t (e y) - e y) ∈ V :=
      V.sub_mem v.2 (V.sub_mem (hVt _ (he2 y)) (he2 y))
    have hzero : (v : M) - (M.ρ t (e y) - e y) = 0 := by
      rw [← he3 _ hinV]
      exact he4 hdecomp
    rw [sub_eq_zero] at hzero

    refine (Submodule.Quotient.mk_eq_zero R).2 ⟨⟨e y, he2 y⟩, Subtype.ext ?_⟩
    rw [hzero]
    rfl

  have hιsurj : Function.Surjective ι := by
    intro d
    obtain ⟨y, rfl⟩ := hπ d
    refine ⟨Submodule.Quotient.mk ⟨e y, he2 y⟩, ?_⟩
    rw [hι]
    change π (e y) = π y
    have h := hkerW (he5 y)
    rw [LinearMap.mem_ker, map_sub, sub_eq_zero] at h
    exact h.symm
  let ιe := LinearEquiv.ofBijective ι ⟨hιinj, hιsurj⟩

  have hmap : ∀ d ∈ LinearMap.ker (φD - b • 1), ιe.symm d ∈ LinearMap.ker (m • F - 1) := by
    intro d hd
    rw [LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.one_apply,
      sub_eq_zero] at hd
    rw [LinearMap.mem_ker, LinearMap.sub_apply, Module.End.one_apply, sub_eq_zero,
      ← Nat.cast_smul_eq_nsmul k, LinearMap.smul_apply]
    apply hιinj
    rw [map_smul]
    change (m : k) • ι (F (ιe.symm d)) = ι (ιe.symm d)
    rw [hιF]
    change (m : k) • φD (ιe (ιe.symm d)) = ιe (ιe.symm d)
    rw [LinearEquiv.apply_symm_apply, hd, smul_smul, hmb, one_smul]
  let κ : LinearMap.ker (φD - b • 1) →ₗ[k] LinearMap.ker (m • F - 1) :=
    (ιe.symm.toLinearMap ∘ₗ (LinearMap.ker (φD - b • 1)).subtype).codRestrict _ (fun d => hmap d.1 d.2)
  have hκinj : Function.Injective κ := by
    intro x y hxy
    apply Subtype.ext
    have h := congrArg Subtype.val hxy
    exact ιe.symm.injective h
  exact LinearMap.finrank_le_finrank_of_injective hκinj
