module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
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
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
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
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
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
namespace P2MW.S_AdicCompletion_mem_nonZeroDivisors_algebraMap_of_mem_nonZeroDivisors_of_liesOver

set_option autoImplicit false
open IsLocalRing
open scoped AdicCompletion.GaloisAction TensorProduct

namespace BDescN1

theorem exists_injective_linearMap_pi {R : Type*} [CommRing R] [IsDomain R]
    (M : Type*) [AddCommGroup M] [Module R M] [Module.Finite R M] [NoZeroSMulDivisors R M] :
    ∃ (n : ℕ) (ψ : M →ₗ[R] (Fin n → R)), Function.Injective ψ := by
  classical
  let K := FractionRing R
  let N := K ⊗[R] M
  let ι : M →ₗ[R] N := TensorProduct.mk R K M 1
  have hι : Function.Injective ι := by
    rw [IsLocalizedModule.injective_iff_isRegular (S := nonZeroDivisors R) (f := ι)]
    rintro ⟨c, hc⟩
    have hc0 : c ≠ 0 := nonZeroDivisors.ne_zero hc
    intro m m' h
    have h' : c • m = c • m' := h
    rw [← sub_eq_zero, ← smul_sub, smul_eq_zero] at h'
    exact sub_eq_zero.mp (h'.resolve_left hc0)
  haveI : Module.Finite K N := inferInstance
  let n := Module.finrank K N
  let b := Module.finBasis K N
  let e : N ≃ₗ[K] (Fin n → K) := b.equivFun

  let φ : M →ₗ[R] (Fin n → K) := (e.toLinearMap.restrictScalars R).comp ι
  have hφ : Function.Injective φ := e.injective.comp hι
  have hφapp : ∀ m, φ m = e (ι m) := fun m => rfl
  obtain ⟨k, s, hs⟩ := Module.Finite.exists_fin (R := R) (M := M)
  obtain ⟨d, hd⟩ := IsLocalization.exist_integer_multiples_of_finite (nonZeroDivisors R)
    (fun ji : Fin k × Fin n => φ (s ji.1) ji.2)

  let W : Submodule R (Fin n → K) :=
    { carrier := {v | ∀ i, IsLocalization.IsInteger R ((d : R) • v i)}
      add_mem' := fun {v w} hv hw i => by
        simp only [Pi.add_apply, smul_add]; exact IsLocalization.isInteger_add (hv i) (hw i)
      zero_mem' := fun i => by simp only [Pi.zero_apply, smul_zero]; exact IsLocalization.isInteger_zero
      smul_mem' := fun a {v} hv i => by
        rw [Pi.smul_apply, smul_comm (d : R) a (v i)]; exact IsLocalization.isInteger_smul (hv i) }
  have hW : ∀ m : M, φ m ∈ W := by
    intro m
    have hm : m ∈ Submodule.span R (Set.range s) := by rw [hs]; trivial
    have : Submodule.span R (Set.range s) ≤ W.comap φ := by
      rw [Submodule.span_le]
      rintro _ ⟨j, rfl⟩
      show φ (s j) ∈ W
      exact fun i => hd ⟨j, i⟩
    exact this hm

  have hinj : Function.Injective (algebraMap R K) := IsFractionRing.injective R K
  choose c hc using fun (m : M) (i : Fin n) => hW m i

  refine ⟨n, { toFun := fun m i => c m i, map_add' := ?_, map_smul' := ?_ }, ?_⟩
  · intro x y; funext i; apply hinj
    rw [hc, map_add φ, Pi.add_apply, smul_add, Pi.add_apply, map_add (algebraMap R K), hc, hc]
  · intro a x; funext i; apply hinj
    rw [hc, LinearMap.map_smul, Pi.smul_apply, smul_comm (d : R) a, RingHom.id_apply, Pi.smul_apply, smul_eq_mul, map_mul, hc,
      Algebra.smul_def]
  · intro x y hxy
    apply hφ
    funext i
    have h1 : algebraMap R K (c x i) = algebraMap R K (c y i) := by
      have := congrFun hxy i; exact congrArg (algebraMap R K) this
    rw [hc, hc] at h1
    have hd0 : (algebraMap R K (d : R)) ≠ 0 :=
      IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors d.2
    rw [Algebra.smul_def, Algebra.smul_def] at h1
    exact mul_left_cancel₀ hd0 h1

theorem smul_eq_zero_of_mem_nonZeroDivisors_of_flat {R : Type*} [CommRing R] [IsDomain R]
    (M : Type*) [AddCommGroup M] [Module R M] [Module.Finite R M] [NoZeroSMulDivisors R M]
    (R' : Type*) [CommRing R'] [Algebra R R'] [Module.Flat R R']
    {r : R'} (hr : r ∈ nonZeroDivisors R') {z : R' ⊗[R] M} (hz : r • z = 0) : z = 0 := by
  classical
  obtain ⟨n, ψ, hψ⟩ := exists_injective_linearMap_pi (R := R) M
  let f : R' ⊗[R] M →ₗ[R'] R' ⊗[R] (Fin n → R) := ψ.baseChange R'
  have hf : Function.Injective f := Module.Flat.lTensor_preserves_injective_linearMap (M := R') ψ hψ
  let g : R' ⊗[R] (Fin n → R) ≃ₗ[R'] (Fin n → R') := TensorProduct.piScalarRight R R' R' (Fin n)
  apply hf
  apply g.injective
  rw [map_zero, map_zero]
  have h1 : r • g (f z) = 0 := by rw [← map_smul, ← map_smul, hz, map_zero, map_zero]
  funext i
  have h2 : r * g (f z) i = 0 := by
    have := congrFun h1 i
    rwa [Pi.smul_apply, smul_eq_mul] at this
  exact (mem_nonZeroDivisors_iff.mp hr).1 _ h2

end BDescN1

theorem solution {O : Type} [CommRing O] [IsNoetherianRing O] [IsLocalRing O]
    {C : Type} [CommRing C] [IsDomain C] [Algebra O C] [Module.Finite O C] [FaithfulSMul O C]
    (𝔫 : Ideal C) [𝔫.IsMaximal] [𝔫.LiesOver (maximalIdeal O)] :
    ∀ r : AdicCompletion (maximalIdeal O) O, r ∈ nonZeroDivisors (AdicCompletion (maximalIdeal O) O) →
      algebraMap (AdicCompletion (maximalIdeal O) O) (AdicCompletion 𝔫 C) r ∈ nonZeroDivisors (AdicCompletion 𝔫 C) := by
  classical
  haveI : IsNoetherianRing C := IsNoetherianRing.of_finite O C
  set 𝔪 := maximalIdeal O with h𝔪
  set I : Ideal C := 𝔪.map (algebraMap O C) with hI
  have hI𝔫 : I ≤ 𝔫 := by
    rw [hI, Ideal.map_le_iff_le_comap]
    intro o ho
    have h := Ideal.LiesOver.over (P := 𝔫) (p := 𝔪)
    rw [h] at ho
    exact ho
  haveI : IsArtinianRing (C ⧸ I) := by
    letI : Field (O ⧸ 𝔪) := Ideal.Quotient.field 𝔪
    haveI : Module.Finite (O ⧸ 𝔪) (C ⧸ I) := inferInstance
    exact IsArtinianRing.of_finite (O ⧸ 𝔪) (C ⧸ I)
  let Φ := AdicCompletion.semilocalPiEquiv I
  let T := AdicCompletion.tensorRingEquiv C 𝔪
  have hT : ∀ (x : AdicCompletion 𝔪 O) (c : C), T (x ⊗ₜ[O] c) = AdicCompletion.completionBaseChangeHom C 𝔪 x * AdicCompletion.of I C c :=
    fun x c => AdicCompletion.tensorRingEquiv_tmul C 𝔪 x c
  let 𝔫' : {P : Ideal C // P.IsMaximal ∧ I ≤ P} := ⟨𝔫, inferInstance, hI𝔫⟩
  have hΦ : ∀ y, Φ y 𝔫' = AdicCompletion.semilocalComponent I hI𝔫 y := fun y => rfl

  have hcompat : ∀ x : AdicCompletion 𝔪 O, AdicCompletion.semilocalComponent I hI𝔫 (AdicCompletion.completionBaseChangeHom C 𝔪 x)
      = algebraMap (AdicCompletion 𝔪 O) (AdicCompletion 𝔫 C) x := by
    intro x
    apply AdicCompletion.ext_evalₐ
    intro n
    obtain ⟨o, ho⟩ := Ideal.Quotient.mk_surjective (AdicCompletion.evalₐ 𝔪 n x)
    rw [AdicCompletion.evalₐ_algebraMap_of_liesOver 𝔪 𝔫 n o x ho.symm]
    rw [AdicCompletion.semilocalComponent, AdicCompletion.evalₐ_mapₐ, AdicCompletion.completionBaseChangeHom, AdicCompletion.evalₐ_mapₐ, ← ho,
      AdicCompletion.levelMapₐ_mk, AdicCompletion.levelMapₐ_mk]
    rfl
  haveI : NoZeroSMulDivisors O C := by
    refine ⟨fun {o c} h => ?_⟩
    rw [Algebra.smul_def, mul_eq_zero] at h
    rcases h with h | h
    · left; exact (faithfulSMul_iff_algebraMap_injective O C).mp inferInstance (by rw [h, map_zero])
    · right; exact h
  haveI : IsDomain O := Function.Injective.isDomain (algebraMap O C) ((faithfulSMul_iff_algebraMap_injective O C).mp inferInstance)
  haveI : Module.Flat O (AdicCompletion 𝔪 O) := inferInstance
  intro r hr
  have key : ∀ x : AdicCompletion 𝔫 C, algebraMap (AdicCompletion 𝔪 O) (AdicCompletion 𝔫 C) r * x = 0 → x = 0 := by
    intro x hx
    let x0 : ∀ P : {P : Ideal C // P.IsMaximal ∧ I ≤ P}, AdicCompletion (P : Ideal C) C := Function.update (0 : ∀ P : {P : Ideal C // P.IsMaximal ∧ I ≤ P}, AdicCompletion (P : Ideal C) C) 𝔫' x
    let X := Φ.symm x0
    have hX : Φ X = x0 := Φ.apply_symm_apply _
    have h1 : Φ (AdicCompletion.completionBaseChangeHom C 𝔪 r * X) = 0 := by
      funext P
      rw [map_mul, Pi.mul_apply, hX, Pi.zero_apply]
      by_cases hP : P = 𝔫'
      · subst hP
        show Φ _ 𝔫' * Function.update (0 : ∀ P : {P : Ideal C // P.IsMaximal ∧ I ≤ P}, AdicCompletion (P : Ideal C) C) 𝔫' x 𝔫' = 0
        rw [Function.update_self, hΦ, hcompat]; exact hx
      · show Φ _ P * Function.update (0 : ∀ P : {P : Ideal C // P.IsMaximal ∧ I ≤ P}, AdicCompletion (P : Ideal C) C) 𝔫' x P = 0
        rw [Function.update_of_ne hP, Pi.zero_apply, mul_zero]
    have h2 : AdicCompletion.completionBaseChangeHom C 𝔪 r * X = 0 := Φ.injective (by rw [h1, map_zero])
    have hsm : ∀ z : AdicCompletion 𝔪 O ⊗[O] C, r • z = (r ⊗ₜ[O] (1 : C)) * z := by
      intro z
      induction z using TensorProduct.induction_on with
      | zero => rw [smul_zero, mul_zero]
      | tmul a c => rw [TensorProduct.smul_tmul', Algebra.TensorProduct.tmul_mul_tmul, one_mul, smul_eq_mul]
      | add x y hx hy => rw [smul_add, mul_add, hx, hy]
    have hof1 : AdicCompletion.of I C (1 : C) = 1 := by
      have := (AdicCompletion.algebraMap_apply I (R := C) (S := C) (1 : C)).symm
      rw [Algebra.algebraMap_self, RingHom.id_apply] at this
      rw [this, map_one]
    have h3 : r • T.symm X = 0 := by
      apply T.injective
      rw [hsm, map_mul, hT, hof1, mul_one, AlgEquiv.apply_symm_apply, h2, map_zero]
    have h4 : T.symm X = 0 :=
      BDescN1.smul_eq_zero_of_mem_nonZeroDivisors_of_flat C (AdicCompletion 𝔪 O) hr h3
    have h5 : X = 0 := by
      have := congrArg T h4
      rwa [AlgEquiv.apply_symm_apply, map_zero] at this
    have h6 : x0 = 0 := by rw [← hX, h5, map_zero]
    have := congrFun h6 𝔫'
    change Function.update (0 : ∀ P : {P : Ideal C // P.IsMaximal ∧ I ≤ P}, AdicCompletion (P : Ideal C) C) 𝔫' x 𝔫' = 0 at this
    rwa [Function.update_self] at this
  exact mem_nonZeroDivisors_iff.mpr ⟨key, fun x hx => key x (by rwa [mul_comm] at hx)⟩
