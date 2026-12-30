module
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.AdicCompletion.LocalRing
import Mathlib.RingTheory.AdicCompletion.Noetherian
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.Valuation.AlgebraInstances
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib
public import Definitions.Def_AdicCompletionGaloisAction
import Definitions.Def_SemilocalAdicCompletion
import Definitions.Def_AdicCompletionTensorRing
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
namespace P2MW.S_AdicCompletion_isReduced_and_isSeparable_genericFibre_of_isInvariant

set_option autoImplicit false
open IsLocalRing
open scoped AdicCompletion.GaloisAction TensorProduct Polynomial

namespace BDescN3

theorem isSeparable_pi {K : Type*} [Field K] {ι : Type*} [Finite ι] (A : ι → Type*)
    [∀ i, Field (A i)] [∀ i, Algebra K (A i)] [h : ∀ i, Algebra.IsSeparable K (A i)] :
    Algebra.IsSeparable K (∀ i, A i) := by
  classical
  haveI := Fintype.ofFinite ι
  refine ⟨fun x => ?_⟩
  let f : ι → K[X] := fun i => minpoly K (x i)
  let s : Finset K[X] := Finset.univ.image f
  let g : K[X] := ∏ p ∈ s, p
  have hmem : ∀ p ∈ s, ∃ i, p = minpoly K (x i) := by
    intro p hp
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hp
    exact ⟨i, rfl⟩
  have hirr : ∀ p ∈ s, Irreducible p := by
    intro p hp
    obtain ⟨i, rfl⟩ := hmem p hp
    exact minpoly.irreducible (Algebra.IsSeparable.isIntegral K (x i))
  have hmonic : ∀ p ∈ s, p.Monic := by
    intro p hp
    obtain ⟨i, rfl⟩ := hmem p hp
    exact minpoly.monic (Algebra.IsSeparable.isIntegral K (x i))
  have hsep : ∀ p ∈ s, p.Separable := by
    intro p hp
    obtain ⟨i, rfl⟩ := hmem p hp
    exact Algebra.IsSeparable.isSeparable K (x i)
  have hg : g.Separable := by
    apply Polynomial.separable_prod'
    · intro p hp q hq hpq
      rw [(hirr p hp).coprime_iff_not_dvd]
      intro hdvd
      exact hpq (Polynomial.eq_of_monic_of_associated (hmonic p hp) (hmonic q hq)
        ((hirr p hp).associated_of_dvd (hirr q hq) hdvd))
    · exact hsep
  have hg0 : Polynomial.aeval x g = 0 := by
    funext i
    have h1 : (Polynomial.aeval x g) i = Polynomial.aeval (x i) g :=
      (Polynomial.aeval_algHom_apply (Pi.evalAlgHom K A i) x g).symm
    rw [h1, Pi.zero_apply]
    have hdvd : minpoly K (x i) ∣ g :=
      Finset.dvd_prod_of_mem _ (Finset.mem_image_of_mem f (Finset.mem_univ i))
    exact Polynomial.aeval_eq_zero_of_dvd_aeval_eq_zero hdvd (minpoly.aeval K (x i))
  show (minpoly K x).Separable
  exact Polynomial.Separable.of_dvd hg (minpoly.dvd K x hg0)

end BDescN3

theorem solution {O : Type} [CommRing O] [IsNoetherianRing O] [IsLocalRing O]
    {C : Type} [CommRing C] [IsDomain C] [Algebra O C] [Module.Finite O C] [FaithfulSMul O C]
    {G : Type} [Group G] [Finite G] [MulSemiringAction G C] [SMulCommClass G O C] [FaithfulSMul G C]
    [Algebra.IsInvariant O C G]
    (𝔫 : Ideal C) [𝔫.IsMaximal] [𝔫.LiesOver (maximalIdeal O)]
    (K₀ : Type) [Field K₀] [Algebra (AdicCompletion (maximalIdeal O) O) K₀] [IsFractionRing (AdicCompletion (maximalIdeal O) O) K₀]
    (F : Type) [CommRing F] [Algebra (AdicCompletion 𝔫 C) F] [Algebra (AdicCompletion (maximalIdeal O) O) F] [Algebra K₀ F]
    [IsScalarTower (AdicCompletion (maximalIdeal O) O) (AdicCompletion 𝔫 C) F]
    [IsScalarTower (AdicCompletion (maximalIdeal O) O) K₀ F]
    [IsLocalization (Algebra.algebraMapSubmonoid (AdicCompletion 𝔫 C) (nonZeroDivisors (AdicCompletion (maximalIdeal O) O))) F] :
    IsReduced F ∧ Algebra.IsSeparable K₀ F := by
  classical

  haveI : IsNoetherianRing C := IsNoetherianRing.of_finite O C
  have hOC : Function.Injective (algebraMap O C) :=
    (faithfulSMul_iff_algebraMap_injective O C).mp inferInstance
  haveI : IsDomain O := Function.Injective.isDomain (algebraMap O C) hOC
  haveI : Module.IsTorsionFree O C := Module.IsTorsionFree.of_smul_eq_zero (fun o c h => by
    rw [Algebra.smul_def, mul_eq_zero] at h
    rcases h with h | h
    · left; exact hOC (by rw [h, map_zero])
    · right; exact h)

  letI : Algebra (FractionRing O) (FractionRing C) := FractionRing.liftAlgebra O (FractionRing C)
  haveI : IsScalarTower O (FractionRing O) (FractionRing C) := inferInstance
  letI : MulSemiringAction G (FractionRing C) :=
    IsFractionRing.mulSemiringAction G C (FractionRing C)
  haveI : IsGaloisGroup G O C := ⟨inferInstance, inferInstance, inferInstance⟩
  haveI : IsGaloisGroup G (FractionRing O) (FractionRing C) := IsGaloisGroup.toFractionRing G O C
  haveI : IsGalois (FractionRing O) (FractionRing C) :=
    IsGaloisGroup.isGalois G (FractionRing O) (FractionRing C)
  haveI : FiniteDimensional (FractionRing O) (FractionRing C) :=
    IsGaloisGroup.finiteDimensional G (FractionRing O) (FractionRing C)
  haveI : Algebra.FormallyUnramified (FractionRing O) (FractionRing C) :=
    Algebra.FormallyUnramified.of_isSeparable (FractionRing O) (FractionRing C)

  have hinjK₀ : Function.Injective (algebraMap (AdicCompletion (maximalIdeal O) O) K₀) :=
    IsFractionRing.injective (AdicCompletion (maximalIdeal O) O) K₀
  haveI : IsDomain (AdicCompletion (maximalIdeal O) O) := Function.Injective.isDomain _ hinjK₀
  have hinjO : Function.Injective (algebraMap O (AdicCompletion (maximalIdeal O) O)) := by
    have : (algebraMap O (AdicCompletion (maximalIdeal O) O) : O → AdicCompletion (maximalIdeal O) O)
        = AdicCompletion.of (maximalIdeal O) O := by
      funext o
      rw [AdicCompletion.algebraMap_apply (maximalIdeal O), Algebra.algebraMap_self, RingHom.id_apply]
    rw [this]
    exact AdicCompletion.of_injective (maximalIdeal O) O
  letI algOK₀ : Algebra O K₀ :=
    ((algebraMap (AdicCompletion (maximalIdeal O) O) K₀).comp
      (algebraMap O (AdicCompletion (maximalIdeal O) O))).toAlgebra
  haveI : IsScalarTower O (AdicCompletion (maximalIdeal O) O) K₀ :=
    IsScalarTower.of_algebraMap_eq (fun _ => rfl)
  haveI : FaithfulSMul O K₀ :=
    (faithfulSMul_iff_algebraMap_injective O K₀).mpr (hinjK₀.comp hinjO)
  letI algKK₀ : Algebra (FractionRing O) K₀ := FractionRing.liftAlgebra O K₀
  haveI : IsScalarTower O (FractionRing O) K₀ := inferInstance
  letI algOF : Algebra O F :=
    ((algebraMap (AdicCompletion (maximalIdeal O) O) F).comp
      (algebraMap O (AdicCompletion (maximalIdeal O) O))).toAlgebra
  haveI : IsScalarTower O (AdicCompletion (maximalIdeal O) O) F :=
    IsScalarTower.of_algebraMap_eq (fun _ => rfl)
  haveI : IsScalarTower O K₀ F := IsScalarTower.of_algebraMap_eq (fun o => by
    show algebraMap (AdicCompletion (maximalIdeal O) O) F (algebraMap O _ o) =
      algebraMap K₀ F (algebraMap (AdicCompletion (maximalIdeal O) O) K₀ (algebraMap O _ o))
    rw [← IsScalarTower.algebraMap_apply (AdicCompletion (maximalIdeal O) O) K₀ F])
  letI algKF : Algebra (FractionRing O) F :=
    ((algebraMap K₀ F).comp (algebraMap (FractionRing O) K₀)).toAlgebra
  haveI : IsScalarTower (FractionRing O) K₀ F := IsScalarTower.of_algebraMap_eq (fun _ => rfl)
  haveI : IsScalarTower O (FractionRing O) F := IsScalarTower.of_algebraMap_eq (fun o => by
    show algebraMap O F o = algebraMap K₀ F (algebraMap (FractionRing O) K₀ (algebraMap O (FractionRing O) o))
    rw [← IsScalarTower.algebraMap_apply O (FractionRing O) K₀, ← IsScalarTower.algebraMap_apply O K₀ F])

  let gCF : C →+* F := (algebraMap (AdicCompletion 𝔫 C) F).comp (algebraMap C (AdicCompletion 𝔫 C))
  have hCĈ : ∀ c : C, algebraMap C (AdicCompletion 𝔫 C) c = AdicCompletion.of 𝔫 C c := by
    intro c
    rw [AdicCompletion.algebraMap_apply 𝔫, Algebra.algebraMap_self, RingHom.id_apply]
  have hsq : ∀ o : O, gCF (algebraMap O C o) = algebraMap O F o := by
    intro o
    show algebraMap (AdicCompletion 𝔫 C) F (algebraMap C (AdicCompletion 𝔫 C) (algebraMap O C o)) =
      algebraMap (AdicCompletion (maximalIdeal O) O) F (algebraMap O (AdicCompletion (maximalIdeal O) O) o)
    rw [IsScalarTower.algebraMap_apply (AdicCompletion (maximalIdeal O) O) (AdicCompletion 𝔫 C) F,
      ← IsScalarTower.algebraMap_apply O (AdicCompletion (maximalIdeal O) O) (AdicCompletion 𝔫 C),
      AdicCompletion.algebraMap_apply 𝔫, AdicCompletion.algebraMap_apply 𝔫, Algebra.algebraMap_self,
      RingHom.id_apply]
  have hunit : ∀ y : nonZeroDivisors C, IsUnit (gCF y) := by
    intro y
    have hy0 : (y : C) ≠ 0 := nonZeroDivisors.ne_zero y.2
    haveI : Algebra.IsIntegral O C := Algebra.IsIntegral.of_finite O C
    obtain ⟨b, a, ha, hab⟩ := Algebra.IsAlgebraic.exists_smul_eq_mul O (1 : C) hy0

    have h1 : gCF (algebraMap O C a) = gCF y * gCF b := by
      rw [← map_mul, ← hab, Algebra.smul_def, mul_one]
    have hu : IsUnit (gCF (algebraMap O C a)) := by
      rw [hsq, IsScalarTower.algebraMap_apply O K₀ F]
      refine (IsUnit.mk0 _ ?_).map _
      exact (map_ne_zero_iff (algebraMap O K₀) (hinjK₀.comp hinjO)).mpr ha
    rw [h1] at hu
    exact isUnit_of_mul_isUnit_left hu
  let φ₀ : FractionRing C →+* F := IsLocalization.lift (M := nonZeroDivisors C) hunit
  have hφ₀C : ∀ c : C, φ₀ (algebraMap C (FractionRing C) c) = gCF c :=
    fun c => IsLocalization.lift_eq hunit c
  have hφ₀K : ∀ k : FractionRing O, φ₀ (algebraMap (FractionRing O) (FractionRing C) k) =
      algebraMap (FractionRing O) F k := by
    have : φ₀.comp (algebraMap (FractionRing O) (FractionRing C)) = algebraMap (FractionRing O) F := by
      apply IsLocalization.ringHom_ext (nonZeroDivisors O)
      ext o
      simp only [RingHom.comp_apply]
      rw [← IsScalarTower.algebraMap_apply O (FractionRing O) (FractionRing C),
        IsScalarTower.algebraMap_apply O C (FractionRing C), hφ₀C, hsq,
        ← IsScalarTower.algebraMap_apply O (FractionRing O) F]
    intro k
    exact congrArg (fun f : FractionRing O →+* F => f k) this
  let φ : FractionRing C →ₐ[FractionRing O] F := { toRingHom := φ₀, commutes' := hφ₀K }
  have hφC : ∀ c : C, φ (algebraMap C (FractionRing C) c) = gCF c := hφ₀C
  let ψ : K₀ ⊗[FractionRing O] FractionRing C →ₐ[K₀] F :=
    Algebra.TensorProduct.lift (Algebra.ofId K₀ F) φ (fun _ _ => Commute.all _ _)
  have hψ : ∀ (k : K₀) (l : FractionRing C), ψ (k ⊗ₜ l) = algebraMap K₀ F k * φ l :=
    fun k l => Algebra.TensorProduct.lift_tmul _ _ _ k l

  set I : Ideal C := (maximalIdeal O).map (algebraMap O C) with hI
  have hI𝔫 : I ≤ 𝔫 := by
    rw [hI, Ideal.map_le_iff_le_comap]
    intro o ho
    have h := Ideal.LiesOver.over (P := 𝔫) (p := maximalIdeal O)
    rw [h] at ho
    exact ho
  haveI : IsArtinianRing (C ⧸ I) := by
    letI : Field (O ⧸ maximalIdeal O) := Ideal.Quotient.field (maximalIdeal O)
    haveI : Module.Finite (O ⧸ maximalIdeal O) (C ⧸ I) := inferInstance
    exact IsArtinianRing.of_finite (O ⧸ maximalIdeal O) (C ⧸ I)
  let Φ := AdicCompletion.semilocalPiEquiv I
  let T := AdicCompletion.tensorRingEquiv C (maximalIdeal O)
  let 𝔫' : {P : Ideal C // P.IsMaximal ∧ I ≤ P} := ⟨𝔫, inferInstance, hI𝔫⟩
  have hΦ : ∀ y, Φ y 𝔫' = AdicCompletion.semilocalComponent I hI𝔫 y := fun y => rfl
  have hcompat : ∀ x : AdicCompletion (maximalIdeal O) O,
      AdicCompletion.semilocalComponent I hI𝔫 (AdicCompletion.completionBaseChangeHom C (maximalIdeal O) x)
      = algebraMap (AdicCompletion (maximalIdeal O) O) (AdicCompletion 𝔫 C) x := by
    intro x
    apply AdicCompletion.ext_evalₐ
    intro n
    obtain ⟨o, ho⟩ := Ideal.Quotient.mk_surjective (AdicCompletion.evalₐ (maximalIdeal O) n x)
    rw [AdicCompletion.evalₐ_algebraMap_of_liesOver (maximalIdeal O) 𝔫 n o x ho.symm]
    rw [AdicCompletion.semilocalComponent, AdicCompletion.evalₐ_mapₐ, AdicCompletion.completionBaseChangeHom,
      AdicCompletion.evalₐ_mapₐ, ← ho, AdicCompletion.levelMapₐ_mk, AdicCompletion.levelMapₐ_mk]
    rfl
  have hrange : ∀ c : AdicCompletion 𝔫 C, algebraMap (AdicCompletion 𝔫 C) F c ∈ ψ.range := by
    intro c
    obtain ⟨y, hy⟩ := Φ.surjective (Function.update 0 𝔫' c)
    obtain ⟨d, hd⟩ := T.surjective y
    have hc : Φ (T d) 𝔫' = c := by rw [hd, hy, Function.update_self]
    suffices h : ∀ d', algebraMap (AdicCompletion 𝔫 C) F (Φ (T d') 𝔫') ∈ ψ.range by
      rw [← hc]; exact h d
    intro d'
    induction d' using TensorProduct.induction_on with
    | zero =>
      rw [map_zero, map_zero, Pi.zero_apply, map_zero]
      exact zero_mem _
    | add x y hx hy =>
      rw [map_add, map_add, Pi.add_apply, map_add]
      exact add_mem hx hy
    | tmul x c₀ =>
      rw [AdicCompletion.tensorRingEquiv_tmul, map_mul, Pi.mul_apply, map_mul]
      refine mul_mem ?_ ?_
      · rw [hΦ, hcompat, ← IsScalarTower.algebraMap_apply (AdicCompletion (maximalIdeal O) O) (AdicCompletion 𝔫 C) F,
          IsScalarTower.algebraMap_apply (AdicCompletion (maximalIdeal O) O) K₀ F]
        exact Subalgebra.algebraMap_mem _ _
      · rw [AdicCompletion.semilocalPiEquiv_of]
        have : algebraMap (AdicCompletion 𝔫 C) F (AdicCompletion.of 𝔫 C c₀) =
            ψ ((1 : K₀) ⊗ₜ algebraMap C (FractionRing C) c₀) := by
          rw [hψ, map_one, one_mul, hφC, ← hCĈ]
          rfl
        rw [this]
        exact ⟨_, rfl⟩
  have hsurj : Function.Surjective ψ := by
    intro z
    obtain ⟨⟨c, s⟩, hz⟩ :=
      IsLocalization.surj (Algebra.algebraMapSubmonoid (AdicCompletion 𝔫 C) (nonZeroDivisors (AdicCompletion (maximalIdeal O) O))) z
    obtain ⟨s₀, hs₀, hs₀eq⟩ := Submonoid.mem_map.mp s.2
    have hs₀K : algebraMap (AdicCompletion (maximalIdeal O) O) K₀ s₀ ≠ 0 :=
      IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors hs₀
    have hsF : algebraMap (AdicCompletion 𝔫 C) F s =
        algebraMap K₀ F (algebraMap (AdicCompletion (maximalIdeal O) O) K₀ s₀) := by
      rw [← IsScalarTower.algebraMap_apply, ← hs₀eq, ← IsScalarTower.algebraMap_apply]
    have hz' : z = algebraMap (AdicCompletion 𝔫 C) F c *
        algebraMap K₀ F (algebraMap (AdicCompletion (maximalIdeal O) O) K₀ s₀)⁻¹ := by
      rw [← hz, hsF, mul_assoc, ← map_mul, mul_inv_cancel₀ hs₀K, map_one, mul_one]
    have hmem : z ∈ ψ.range := by
      rw [hz']
      exact mul_mem (hrange c) (Subalgebra.algebraMap_mem _ _)
    exact (AlgHom.mem_range ψ).mp hmem

  haveI : Algebra.FormallyUnramified K₀ (K₀ ⊗[FractionRing O] FractionRing C) := inferInstance
  haveI : Module.Finite K₀ (K₀ ⊗[FractionRing O] FractionRing C) := inferInstance
  haveI : Algebra.FormallyUnramified K₀ F := Algebra.FormallyUnramified.of_surjective ψ hsurj
  haveI : Module.Finite K₀ F := Module.Finite.of_surjective ψ.toLinearMap hsurj
  haveI : Algebra.EssFiniteType K₀ F := inferInstance
  refine ⟨Algebra.FormallyUnramified.isReduced_of_field K₀ F, ?_⟩
  haveI : Algebra.FormallyEtale K₀ F := Algebra.FormallyEtale.of_formallyUnramified_of_field K₀ F
  obtain ⟨ι, hfin, Ai, _, _, e, hAi⟩ :=
    (Algebra.FormallyEtale.iff_exists_algEquiv_prod K₀ F).mp inferInstance
  haveI := hfin
  haveI : Algebra.IsSeparable K₀ (∀ i, Ai i) := BDescN3.isSeparable_pi Ai
  exact AlgEquiv.Algebra.isSeparable e.symm
