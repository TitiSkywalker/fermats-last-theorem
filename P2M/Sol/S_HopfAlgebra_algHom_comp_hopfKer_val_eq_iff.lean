module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.BialgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.BitVec
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.RingTheory.Bialgebra.Quotient
import Mathlib.RingTheory.Bialgebra.SymmetricAlgebra
import Mathlib.RingTheory.DedekindDomain.Instances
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
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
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
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Mathlib
public import Definitions.Def_HopfAlgebra_HopfKer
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
namespace P2MW.S_HopfAlgebra_algHom_comp_hopfKer_val_eq_iff

set_option autoImplicit false
set_option maxHeartbeats 3200000
set_option synthInstance.maxHeartbeats 800000

open scoped TensorProduct
open HopfAlgebra

universe u v w x

namespace S17KT5d

variable {R : Type u} [CommRing R] {A : Type v} [CommRing A] [Bialgebra R A] {B : Type w} [CommRing B] [Bialgebra R B]
variable {k : Type x} [CommRing k] [Algebra R k]
variable (π : A →ₐc[R] B)

noncomputable def act (ψ : A →ₐ[R] k) (χ : B →ₐ[R] k) : A →ₐ[R] k :=
  (Algebra.TensorProduct.lift ψ χ (fun _ _ => Commute.all _ _)).comp (coaction π)

theorem act_apply (ψ : A →ₐ[R] k) (χ : B →ₐ[R] k) (a : A) :
    act π ψ χ a = Algebra.TensorProduct.lift ψ χ (fun _ _ => Commute.all _ _) (coaction π a) := rfl

theorem act_apply_of_mem (ψ : A →ₐ[R] k) (χ : B →ₐ[R] k) {h : A} (hh : h ∈ hopfKer π) :
    act π ψ χ h = ψ h := by
  rw [act_apply, coaction_eq_of_mem π hh, Algebra.TensorProduct.lift_tmul, map_one, mul_one]

noncomputable def res (ψ : A →ₐ[R] k) : ↥(hopfKer π) →ₐ[R] k := ψ.comp (hopfKer π).val

theorem res_act (ψ : A →ₐ[R] k) (χ : B →ₐ[R] k) : res π (act π ψ χ) = res π ψ := by
  apply AlgHom.ext; intro h
  exact act_apply_of_mem π ψ χ h.2

theorem lift_comp_canAlgHom (ψ : A →ₐ[R] k) (χ : B →ₐ[R] k) :
    (Algebra.TensorProduct.lift ψ χ (fun _ _ => Commute.all _ _)).comp (canAlgHom π) =
      Algebra.TensorProduct.lift ψ (act π ψ χ) (fun _ _ => Commute.all _ _) := by
  apply Algebra.TensorProduct.ext'
  intro a a'
  rw [AlgHom.comp_apply, canAlgHom_tmul, map_mul, Algebra.TensorProduct.lift_tmul, Algebra.TensorProduct.lift_tmul,
    map_one, mul_one, act_apply]

theorem act_injective (hsurj : Function.Surjective (canMap π)) (ψ : A →ₐ[R] k) :
    Function.Injective (act π ψ) := by
  intro χ χ' h
  have hl : Algebra.TensorProduct.lift ψ χ (fun _ _ => Commute.all _ _) =
      Algebra.TensorProduct.lift ψ χ' (fun _ _ => Commute.all _ _) := by
    apply AlgHom.ext; intro z
    obtain ⟨y, rfl⟩ := hsurj z
    have e1 := congrArg (fun F : A ⊗[R] A →ₐ[R] k => F y) (lift_comp_canAlgHom π ψ χ)
    have e2 := congrArg (fun F : A ⊗[R] A →ₐ[R] k => F y) (lift_comp_canAlgHom π ψ χ')
    simp only [AlgHom.comp_apply] at e1 e2
    rw [canMap_apply, e1, e2, h]
  apply AlgHom.ext; intro b
  have := congrArg (fun F : A ⊗[R] B →ₐ[R] k => F (1 ⊗ₜ[R] b)) hl
  simpa using this

theorem exists_act_eq (hHG : IsHopfGalois π) (ψ ψ' : A →ₐ[R] k) (hres : res π ψ = res π ψ') :
    ∃ χ : B →ₐ[R] k, act π ψ χ = ψ' := by

  let Θ : A ⊗[R] A →ₐ[R] k := Algebra.TensorProduct.lift ψ ψ' (fun _ _ => Commute.all _ _)
  have hΘ : ∀ z, canAlgHom π z = 0 → Θ z = 0 := by
    intro z hz
    have hz' : z ∈ Submodule.span R (balancingRelations π) := hHG.2 z hz
    have key : ∀ x ∈ balancingRelations π, Θ x = 0 := by
      rintro x ⟨a, h, a', hh, rfl⟩
      have e : ψ h = ψ' h := by
        have := congrArg (fun F : ↥(hopfKer π) →ₐ[R] k => F ⟨h, hh⟩) hres
        exact this
      simp only [Θ, map_sub, Algebra.TensorProduct.lift_tmul, map_mul, e]
      ring

    have hle : Submodule.span R (balancingRelations π) ≤ LinearMap.ker Θ.toLinearMap :=
      Submodule.span_le.mpr fun x hx => key x hx
    exact hle hz'

  have hker : ∀ z ∈ RingHom.ker (canAlgHom π).toRingHom, Θ z = 0 := fun z hz => hΘ z hz
  let e : (A ⊗[R] A ⧸ RingHom.ker (canAlgHom π).toRingHom) ≃ₐ[R] A ⊗[R] B :=
    Ideal.quotientKerAlgEquivOfSurjective hHG.1
  let θ : A ⊗[R] B →ₐ[R] k := (Ideal.Quotient.liftₐ _ Θ hker).comp e.symm.toAlgHom
  have hθ : ∀ z, θ (canAlgHom π z) = Θ z := by
    intro z
    have h1 : e.symm (canAlgHom π z) = Ideal.Quotient.mk _ z := by
      apply e.injective
      rw [AlgEquiv.apply_symm_apply]
      rfl
    show (Ideal.Quotient.liftₐ _ Θ hker) (e.symm (canAlgHom π z)) = Θ z
    rw [h1]
    rfl

  let χ : B →ₐ[R] k := θ.comp Algebra.TensorProduct.includeRight
  have hθL : ∀ a, θ (a ⊗ₜ[R] 1) = ψ a := by
    intro a
    rw [← canMap_tmul_one π a, canMap_apply, hθ]
    simp only [Θ, Algebra.TensorProduct.lift_tmul, map_one, mul_one]
  have hθ' : θ = Algebra.TensorProduct.lift ψ χ (fun _ _ => Commute.all _ _) := by
    apply Algebra.TensorProduct.ext'
    intro a b
    rw [Algebra.TensorProduct.lift_tmul]
    have : a ⊗ₜ[R] b = (a ⊗ₜ[R] (1 : B)) * ((1 : A) ⊗ₜ[R] b) := by
      rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
    rw [this, map_mul, hθL]
    rfl
  refine ⟨χ, ?_⟩
  apply AlgHom.ext; intro a'
  rw [act_apply, ← hθ', ← canMap_one_tmul, canMap_apply, hθ]
  simp only [Θ, Algebra.TensorProduct.lift_tmul, map_one, one_mul]

end S17KT5d

open S17KT5d in
theorem solution {R : Type u} [CommRing R] {A : Type v} [CommRing A] [Bialgebra R A]
    {B : Type w} [CommRing B] [Bialgebra R B] (π : A →ₐc[R] B) (hπ : HopfAlgebra.IsHopfGalois π)
    {k : Type x} [CommRing k] [Algebra R k] (ψ ψ' : A →ₐ[R] k) :
    ψ.comp (HopfAlgebra.hopfKer π).val = ψ'.comp (HopfAlgebra.hopfKer π).val
      ↔ ∃! χ : B →ₐ[R] k,
          (Algebra.TensorProduct.lift ψ χ (fun _ _ => Commute.all _ _)).comp (HopfAlgebra.coaction π) = ψ' := by
  constructor
  · intro h
    obtain ⟨χ, hχ⟩ := exists_act_eq π hπ ψ ψ' h
    exact ⟨χ, hχ, fun χ' hχ' => act_injective π hπ.1 ψ (hχ'.trans hχ.symm)⟩
  · rintro ⟨χ, hχ, -⟩
    rw [← hχ]
    exact (res_act π ψ χ).symm
