module
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Bicategory.CatEnriched
import Mathlib.CategoryTheory.Bicategory.Free
import Mathlib.CategoryTheory.Category.Factorisation
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Sites.Descent.DescentDataPrime
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Language
import Mathlib.Data.NNRat.Floor
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.GroupTheory.PushoutI
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib
public import Definitions.Def_GroupCohomology_LocallyConstantClasses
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
namespace P2MW.S_groupCohomology_map_inflationImage_le

open CategoryTheory Module groupCohomology

universe u

theorem solution {k : Type u} [CommRing k] {G : Type u} [Group G] {Δ : Type u} [Group Δ] (f : Δ →* G) {M : Rep k G} {N : Rep k Δ}
    (φ : Rep.res f M ⟶ N) (T : Subgroup G) [T.Normal] (S : Subgroup Δ) [S.Normal]
    (hST : S ≤ T.comap f) :
    (inflationImage M T).map (groupCohomology.map f φ 1).hom ≤ inflationImage N S := by
  rw [Submodule.map_le_iff_le_comap]
  rintro x ⟨y, rfl⟩
  rw [Submodule.mem_comap]

  induction y using H1_induction_on with | h z =>

  set π : Δ ⧸ S →* G ⧸ T := QuotientGroup.map S T f hST with hπdef
  have hπ : ∀ δ : Δ, π (δ : Δ ⧸ S) = ((f δ : G) : G ⧸ T) := fun δ => rfl

  have hinv : ∀ q : G ⧸ T,
      φ.hom (z q).1 ∈ Representation.invariants (N.ρ.comp S.subtype) := by
    intro q
    rw [Representation.mem_invariants]
    intro s
    have h1 : M.ρ (f s.1) (z q).1 = (z q).1 := (z q).2 (⟨f s.1, hST s.2⟩ : T)
    have h2 := Rep.hom_comm_apply φ s.1 (z q).1
    show N.ρ s.1 (φ.hom (z q).1) = φ.hom (z q).1
    rw [← h2]
    exact congrArg φ.hom h1

  set w : (Δ ⧸ S) → (N.quotientToInvariants S) :=
    fun q => ⟨φ.hom (z (π q)).1, hinv (π q)⟩ with hwdef
  have hwcoc : w ∈ cocycles₁ (N.quotientToInvariants S) := by
    rw [mem_cocycles₁_iff]
    intro q₁ q₂
    refine QuotientGroup.induction_on q₁ fun δ₁ => ?_
    refine QuotientGroup.induction_on q₂ fun δ₂ => ?_

    refine Subtype.ext ?_
    show φ.hom (z (π ((δ₁ : Δ ⧸ S) * (δ₂ : Δ ⧸ S)))).1
      = N.ρ δ₁ (φ.hom (z (π (δ₂ : Δ ⧸ S))).1) + φ.hom (z (π (δ₁ : Δ ⧸ S))).1
    have hπmul : π ((δ₁ : Δ ⧸ S) * (δ₂ : Δ ⧸ S))
        = ((f δ₁ : G) : G ⧸ T) * ((f δ₂ : G) : G ⧸ T) := by
      rw [map_mul, hπ δ₁, hπ δ₂]

    have hz := (mem_cocycles₁_iff (A := M.quotientToInvariants T) ⇑z).1 z.2
      ((f δ₁ : G) : G ⧸ T) ((f δ₂ : G) : G ⧸ T)
    have hz1 : (z (((f δ₁ : G) : G ⧸ T) * ((f δ₂ : G) : G ⧸ T))).1
        = M.ρ (f δ₁) (z ((f δ₂ : G) : G ⧸ T)).1 + (z ((f δ₁ : G) : G ⧸ T)).1 :=
      congrArg Subtype.val hz
    rw [hπmul, hπ δ₁, hπ δ₂, hz1, map_add]
    congr 1
    exact Rep.hom_comm_apply φ δ₁ (z ((f δ₂ : G) : G ⧸ T)).1

  refine ⟨H1π _ ⟨w, hwcoc⟩, ?_⟩

  rw [show (inflation N S).hom (H1π (N.quotientToInvariants S) ⟨w, hwcoc⟩)
      = H1π N (mapCocycles₁ (QuotientGroup.mk' S)
          (Rep.ofHom (N.ρ.quotientToInvariants_lift S)) ⟨w, hwcoc⟩) from
    H1π_comp_map_apply _ _ _]
  rw [show (inflation M T).hom (H1π (M.quotientToInvariants T) z)
      = H1π M (mapCocycles₁ (QuotientGroup.mk' T)
          (Rep.ofHom (M.ρ.quotientToInvariants_lift T)) z) from
    H1π_comp_map_apply _ _ _]
  rw [show (groupCohomology.map f φ 1).hom (H1π M (mapCocycles₁ (QuotientGroup.mk' T)
          (Rep.ofHom (M.ρ.quotientToInvariants_lift T)) z))
      = H1π N (mapCocycles₁ f φ (mapCocycles₁ (QuotientGroup.mk' T)
          (Rep.ofHom (M.ρ.quotientToInvariants_lift T)) z)) from
    H1π_comp_map_apply _ _ _]
  rw [show (mapCocycles₁ (QuotientGroup.mk' S)
      (Rep.ofHom (N.ρ.quotientToInvariants_lift S)) ⟨w, hwcoc⟩ : cocycles₁ N)
    = mapCocycles₁ f φ (mapCocycles₁ (QuotientGroup.mk' T)
        (Rep.ofHom (M.ρ.quotientToInvariants_lift T)) z) from
    cocycles₁_ext fun δ => rfl]
