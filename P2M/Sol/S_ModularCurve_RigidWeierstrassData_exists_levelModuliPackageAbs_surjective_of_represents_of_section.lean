module
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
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
import Mathlib.Data.BitVec
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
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
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Time.DateTime.Timestamp
import Mathlib
import Definitions.Def_ModularCurve_LevelModuliPackage
public import Definitions.Def_ModularCurve_LevelModuliPackageAbs
public import Definitions.Def_ModularCurve_WeierstrassLevelModuliDatum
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
namespace P2MW.S_ModularCurve_RigidWeierstrassData_exists_levelModuliPackageAbs_surjective_of_represents_of_section

set_option autoImplicit false

universe u

open ModularCurve

theorem solution
    {A : Type u} [CommRing A] (R : RigidWeierstrassData.{u} A)

    (C : Type u) [CommRing C] [Algebra A C] (xᵤ : R.Raw C)
    (hrep : ∀ (T : Type u) [CommRing T] [Algebra A T] (x : R.Raw T),
        ∃! ψ : C →ₐ[A] T, R.mapRing ψ xᵤ = x)

    (hrigid : ∀ (T : Type u) [CommRing T] [Algebra A T] (x : R.Raw T) (C : WeierstrassCurve.VariableChange T),
      R.act C x = x → C = 1)

    (NF : ∀ (T : Type u) [CommRing T] [Algebra A T], R.Raw T → Prop)
    (hNF_map : ∀ (T T' : Type u) [CommRing T] [Algebra A T] [CommRing T'] [Algebra A T'] (f : T →ₐ[A] T')
      (x : R.Raw T), NF T x → NF T' (R.mapRing f x))
    (hNF_sec : ∀ (T : Type u) [CommRing T] [Algebra A T] (x : R.Raw T),
      ∃! C : WeierstrassCurve.VariableChange T, NF T (R.act C x)) :
    ∃ (P : LevelModuliPackageAbs A R.toLevelModuliDatum) (π : C →ₐ[A] P.B₀), Function.Surjective π := by
  classical

  let Cn : ∀ (T : Type u) [CommRing T] [Algebra A T], R.Raw T → WeierstrassCurve.VariableChange T :=
    fun T _ _ x => (hNF_sec T x).exists.choose
  have hCn : ∀ (T : Type u) [CommRing T] [Algebra A T] (x : R.Raw T), NF T (R.act (Cn T x) x) :=
    fun T _ _ x => (hNF_sec T x).exists.choose_spec
  have hCu : ∀ (T : Type u) [CommRing T] [Algebra A T] (x : R.Raw T) (C' : WeierstrassCurve.VariableChange T),
      NF T (R.act C' x) → C' = Cn T x := fun T _ _ x C' h => (hNF_sec T x).unique h (hCn T x)
  let ν : ∀ (T : Type u) [CommRing T] [Algebra A T], R.Raw T → R.Raw T := fun T _ _ x => R.act (Cn T x) x
  have hν : ∀ (T : Type u) [CommRing T] [Algebra A T] (x : R.Raw T), ν T x = R.act (Cn T x) x := fun T _ _ x => rfl
  have hνNF : ∀ (T : Type u) [CommRing T] [Algebra A T] (x : R.Raw T), NF T (ν T x) := hCn

  have hνfix : ∀ (T : Type u) [CommRing T] [Algebra A T] (x : R.Raw T), NF T x → ν T x = x := by
    intro T _ _ x hx
    have : (1 : WeierstrassCurve.VariableChange T) = Cn T x := hCu T x 1 (by rw [R.act_one]; exact hx)
    rw [hν, ← this, R.act_one]

  have hνact : ∀ (T : Type u) [CommRing T] [Algebra A T] (C' : WeierstrassCurve.VariableChange T) (x : R.Raw T),
      ν T (R.act C' x) = ν T x := by
    intro T _ _ C' x
    have h1 : NF T (R.act (Cn T (R.act C' x) * C') x) := by rw [R.act_mul]; exact hCn T (R.act C' x)
    have := hCu T x _ h1
    rw [hν, hν, ← R.act_mul, this]

  have hνmap : ∀ (T T' : Type u) [CommRing T] [Algebra A T] [CommRing T'] [Algebra A T'] (f : T →ₐ[A] T')
      (x : R.Raw T), ν T' (R.mapRing f x) = R.mapRing f (ν T x) := by
    intro T T' _ _ _ _ f x
    have h1 : NF T' (R.act ((Cn T x).map f.toRingHom) (R.mapRing f x)) := by
      rw [← R.mapRing_act]; exact hNF_map T T' f _ (hCn T x)
    have := hCu T' (R.mapRing f x) _ h1
    rw [hν, hν, ← this, R.mapRing_act]

  have hνν : ∀ (T : Type u) [CommRing T] [Algebra A T] (x : R.Raw T), ν T (ν T x) = ν T x :=
    fun T _ _ x => hνfix T _ (hνNF T x)
  have hrel : ∀ (T : Type u) [CommRing T] [Algebra A T] (x : R.Raw T), R.Rel x (ν T x) :=
    fun T _ _ x => ⟨Cn T x, rfl⟩

  let νbar : ∀ (T : Type u) [CommRing T] [Algebra A T], R.Pt T → R.Raw T := fun T _ _ =>
    Quot.lift (ν T) (by rintro x y ⟨C', rfl⟩; exact (hνact T C' x).symm)
  have hνbar : ∀ (T : Type u) [CommRing T] [Algebra A T] (x : R.Raw T), νbar T (Quot.mk _ x) = ν T x :=
    fun T _ _ x => rfl

  let ψ : ∀ (T : Type u) [CommRing T] [Algebra A T], R.Raw T → (C →ₐ[A] T) := fun T _ _ x => (hrep T x).exists.choose
  have hψ : ∀ (T : Type u) [CommRing T] [Algebra A T] (x : R.Raw T), R.mapRing (ψ T x) xᵤ = x :=
    fun T _ _ x => (hrep T x).exists.choose_spec
  have hψu : ∀ (T : Type u) [CommRing T] [Algebra A T] (x : R.Raw T) (φ : C →ₐ[A] T),
      R.mapRing φ xᵤ = x → φ = ψ T x := fun T _ _ x φ h => (hrep T x).unique h (hψ T x)

  let e : C →ₐ[A] C := ψ C (ν C xᵤ)
  have he : R.mapRing e xᵤ = ν C xᵤ := hψ C _
  have hcompe : ∀ (T : Type u) [CommRing T] [Algebra A T] (g : C →ₐ[A] T),
      R.mapRing (g.comp e) xᵤ = ν T (R.mapRing g xᵤ) := by
    intro T _ _ g
    rw [R.mapRing_comp, he, ← hνmap]

  let I : Ideal C := Ideal.span (Set.range fun c : C => e c - c)
  let π : C →ₐ[A] C ⧸ I := Ideal.Quotient.mkₐ A I
  have hπe : π.comp e = π := by
    apply AlgHom.ext; intro c
    show Ideal.Quotient.mk I (e c) = Ideal.Quotient.mk I c
    rw [Ideal.Quotient.eq]
    exact Ideal.subset_span ⟨c, rfl⟩
  have hfac : ∀ (T : Type u) [CommRing T] [Algebra A T] (g : C →ₐ[A] T), g.comp e = g →
      ∃ φ : C ⧸ I →ₐ[A] T, φ.comp π = g := by
    intro T _ _ g hg
    have hI : ∀ a ∈ I, g a = 0 := by
      intro a ha
      have : I ≤ RingHom.ker g.toRingHom := by
        rw [Ideal.span_le]
        rintro _ ⟨c, rfl⟩
        rw [SetLike.mem_coe, RingHom.mem_ker]
        show g (e c - c) = 0
        rw [map_sub, ← AlgHom.comp_apply, hg, sub_self]
      exact this ha
    refine ⟨Ideal.Quotient.liftₐ I g hI, ?_⟩
    apply AlgHom.ext; intro c; rfl

  refine ⟨{ B₀ := C ⧸ I
            univ := Quot.mk _ (R.mapRing π xᵤ)
            represents := ?_ }, π, Ideal.Quotient.mkₐ_surjective A I⟩
  intro T _ _ xbar
  induction xbar using Quot.ind with
  | mk x =>

    have hfix : (ψ T (ν T x)).comp e = ψ T (ν T x) := by
      apply hψu
      rw [hcompe, hψ, hνν]
    obtain ⟨φ, hφ⟩ := hfac T (ψ T (ν T x)) hfix
    have hmapφ : R.toLevelModuliDatum.map φ (Quot.mk _ (R.mapRing π xᵤ)) = Quot.mk _ x := by
      show R.map φ (Quot.mk _ (R.mapRing π xᵤ)) = Quot.mk _ x
      rw [R.map_mk, ← R.mapRing_comp, hφ, hψ]
      exact (Quot.sound (hrel T x)).symm
    refine ⟨φ, hmapφ, ?_⟩
    intro φ' hφ'

    have h1 : R.mapRing (φ'.comp π) xᵤ = ν T x := by
      have h2 : R.map φ' (Quot.mk _ (R.mapRing π xᵤ)) = Quot.mk _ x := hφ'
      rw [R.map_mk, ← R.mapRing_comp] at h2
      have h3 := congrArg (νbar T) h2
      rw [hνbar, hνbar] at h3

      rw [← h3, ← hcompe, AlgHom.comp_assoc, hπe]
    have h4 : φ'.comp π = φ.comp π := by
      rw [hψu T _ _ h1, hφ]
    apply AlgHom.ext
    intro b
    obtain ⟨c, rfl⟩ := Ideal.Quotient.mkₐ_surjective A I b
    exact AlgHom.congr_fun h4 c
