import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.Isocrystal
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.AdicCompletion.RingHom
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
import Mathlib.Tactic.ModCases
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_EllipticCurve_TateModule
import Lean.Compiler.LCNF.Main
import Lean.Elab.BinderPredicates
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
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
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
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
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
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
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
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
namespace P2MW.S_TateModule_exists_baseChange_pi_torsionBy_ker_eq_pow_smul

set_option autoImplicit false

open TensorProduct IsLocalRing

namespace A2TateTorsion

variable {p : ℕ} [Fact p.Prime]

theorem mem_maximalIdeal_pow_smul_top_iff {V : Type*} [AddCommGroup V] [Module ℤ_[p] V] (n : ℕ)
    (x : V) : x ∈ (maximalIdeal ℤ_[p] ^ n) • (⊤ : Submodule ℤ_[p] V) ↔
      ∃ y : V, x = ((p : ℤ_[p]) ^ n) • y := by
  rw [PadicInt.maximalIdeal_eq_span_p, Ideal.span_singleton_pow, Submodule.ideal_span_singleton_smul]
  constructor
  · intro h
    obtain ⟨y, -, rfl⟩ := (Submodule.mem_smul_pointwise_iff_exists _ _ _).mp h
    exact ⟨y, rfl⟩
  · rintro ⟨y, rfl⟩
    exact (Submodule.mem_smul_pointwise_iff_exists _ _ _).mpr ⟨y, Submodule.mem_top, rfl⟩

end A2TateTorsion

open A2TateTorsion in
theorem solution
    (p : ℕ) [Fact p.Prime] (M : Type) [AddCommGroup M]
    (R : Type) [CommRing R] [Algebra ℤ_[p] R] [Module.Finite ℤ_[p] R] [Module.Free ℤ_[p] R]
    (n : ℕ) :
    ∃ lam : R ⊗[ℤ_[p]] ↥(TateModule p M) →+
        (Fin (Module.finrank ℤ_[p] R) → ↥(Submodule.torsionBy ℤ M ((p ^ n : ℕ) : ℤ))),
      (∀ z : R ⊗[ℤ_[p]] ↥(TateModule p M),
        lam z = 0 ↔ ∃ w : R ⊗[ℤ_[p]] ↥(TateModule p M), z = ((p : R) ^ n) • w) ∧
      ∀ (G : Type) [Monoid G] [DistribMulAction G M] (g : G) (z : R ⊗[ℤ_[p]] ↥(TateModule p M))
        (i : Fin (Module.finrank ℤ_[p] R)),
        ((lam ((TateModule.rep p M G g).baseChange R z) i :
            ↥(Submodule.torsionBy ℤ M ((p ^ n : ℕ) : ℤ))) : M) =
          g • ((lam z i : ↥(Submodule.torsionBy ℤ M ((p ^ n : ℕ) : ℤ))) : M) := by
  classical

  set b := Module.finrank ℤ_[p] R
  let bR : Module.Basis (Fin b) ℤ_[p] R := Module.finBasis ℤ_[p] R
  let κ : R ⊗[ℤ_[p]] ↥(TateModule p M) ≃ₗ[ℤ_[p]] (Fin b → ↥(TateModule p M)) :=
    (TensorProduct.congr bR.repr (LinearEquiv.refl ℤ_[p] _)) ≪≫ₗ
      (TensorProduct.finsuppScalarLeft ℤ_[p] ↥(TateModule p M) (Fin b)) ≪≫ₗ
      (Finsupp.linearEquivFunOnFinite ℤ_[p] ↥(TateModule p M) (Fin b))
  have hκ_tmul : ∀ (a : R) (x : ↥(TateModule p M)) (i : Fin b), κ (a ⊗ₜ x) i = (bR.repr a i) • x := by
    intro a x i
    show Finsupp.linearEquivFunOnFinite ℤ_[p] _ (Fin b)
      (TensorProduct.finsuppScalarLeft ℤ_[p] _ (Fin b)
        (TensorProduct.congr bR.repr (LinearEquiv.refl ℤ_[p] _) (a ⊗ₜ x))) i = _
    rw [TensorProduct.congr_tmul, LinearEquiv.refl_apply, Finsupp.linearEquivFunOnFinite_apply,
      TensorProduct.finsuppScalarLeft_apply_tmul_apply]

  have hκ_nat : ∀ (f : Module.End ℤ_[p] ↥(TateModule p M)) (z : R ⊗[ℤ_[p]] ↥(TateModule p M))
      (i : Fin b), κ (f.baseChange R z) i = f (κ z i) := by
    intro f z i
    induction z using TensorProduct.induction_on with
    | zero => rw [map_zero, map_zero, Pi.zero_apply, map_zero]
    | tmul a x => rw [LinearMap.baseChange_tmul, hκ_tmul, hκ_tmul, map_smul]
    | add z z' hz hz' => rw [map_add, map_add, Pi.add_apply, hz, hz', map_add, Pi.add_apply, map_add]

  let lam : R ⊗[ℤ_[p]] ↥(TateModule p M) →+
      (Fin b → ↥(Submodule.torsionBy ℤ M ((p ^ n : ℕ) : ℤ))) :=
    { toFun := fun z i => ⟨TateModule.proj p M n (κ z i), TateModule.proj_mem_torsionBy n _⟩
      map_zero' := by
        funext i; apply Subtype.ext
        show TateModule.proj p M n (κ 0 i) = 0
        rw [map_zero, Pi.zero_apply, map_zero]
      map_add' := fun z z' => by
        funext i; apply Subtype.ext
        show TateModule.proj p M n (κ (z + z') i) = TateModule.proj p M n (κ z i) + TateModule.proj p M n (κ z' i)
        rw [map_add, Pi.add_apply, map_add] }
  have hlam : ∀ z i, ((lam z i : ↥(Submodule.torsionBy ℤ M ((p ^ n : ℕ) : ℤ))) : M) =
      TateModule.proj p M n (κ z i) := fun _ _ => rfl
  have hpR : ∀ w : R ⊗[ℤ_[p]] ↥(TateModule p M), ((p : R) ^ n) • w = ((p : ℤ_[p]) ^ n) • w :=
    fun w => by rw [← algebraMap_smul R ((p : ℤ_[p]) ^ n) w, map_pow, map_natCast]
  refine ⟨lam, fun z => ?_, ?_⟩
  ·
    constructor
    · intro hz

      have hcoord : ∀ i, ∃ y : ↥(TateModule p M), κ z i = ((p : ℤ_[p]) ^ n) • y := by
        intro i
        have hi : TateModule.proj p M n (κ z i) = 0 := by
          rw [← hlam]
          have := congrArg (fun x : Fin b → ↥(Submodule.torsionBy ℤ M ((p ^ n : ℕ) : ℤ)) =>
            ((x i : ↥(Submodule.torsionBy ℤ M ((p ^ n : ℕ) : ℤ))) : M)) hz
          simpa using this
        exact (mem_maximalIdeal_pow_smul_top_iff n _).mp ((TateModule.proj_eq_zero_iff n _).mp hi)
      choose y hy using hcoord
      refine ⟨κ.symm (fun i => y i), ?_⟩
      apply κ.injective
      rw [hpR, map_smul, LinearEquiv.apply_symm_apply]
      funext i
      rw [Pi.smul_apply, hy i]
    · rintro ⟨w, rfl⟩
      funext i; apply Subtype.ext
      rw [hlam, hpR, map_smul, Pi.smul_apply, (TateModule.proj_eq_zero_iff n _).mpr]
      · rfl
      · exact (mem_maximalIdeal_pow_smul_top_iff n _).mpr ⟨κ w i, rfl⟩
  ·
    intro G _ _ g z i
    rw [hlam, hlam, hκ_nat]
    rfl
