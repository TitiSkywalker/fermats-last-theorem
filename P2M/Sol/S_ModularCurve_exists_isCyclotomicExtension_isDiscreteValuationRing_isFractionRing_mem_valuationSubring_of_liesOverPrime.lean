import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.LocalSubring
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.Integral
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ModCases
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_FLTPrelim_FreyPackage
import Definitions.Def_FLTPrelim_GaloisRep
import Definitions.Def_FLTPrelim_Ramification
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
namespace P2MW.S_ModularCurve_exists_isCyclotomicExtension_isDiscreteValuationRing_isFractionRing_mem_valuationSubring_of_liesOverPrime

set_option autoImplicit false
set_option maxHeartbeats 1600000
set_option synthInstance.maxHeartbeats 80000
set_option Elab.async false

open scoped TensorProduct

theorem solution (p : ℕ) [Fact p.Prime] (P : ValuationSubring (AlgebraicClosure ℚ)) (hP : P.LiesOverPrime p) :
    ∃ (L : Type) (_ : Field L) (_ : CharZero L) (_ : IsCyclotomicExtension {p} ℚ L) (ζ : L) (_ : IsPrimitiveRoot ζ p)
      (A : Type) (_ : CommRing A) (_ : IsDomain A) (_ : IsDiscreteValuationRing A) (_ : Algebra A L) (_ : IsFractionRing A L)
      (_ : (p : A) ∈ IsLocalRing.maximalIdeal A) (_ : ∃ z : A, algebraMap A L z = ζ)
      (_ : Algebra A (AlgebraicClosure ℚ)) (_ : Algebra L (AlgebraicClosure ℚ)) (_ : IsScalarTower A L (AlgebraicClosure ℚ)),
      (∀ a : A, algebraMap A (AlgebraicClosure ℚ) a ∈ P) ∧
      (∀ a : A, a ∈ IsLocalRing.maximalIdeal A ↔ P.valuation (algebraMap A (AlgebraicClosure ℚ) a) < 1) := by
  classical
  have hp : p.Prime := Fact.out
  haveI : NeZero ((p : ℕ) : ℚ) := ⟨Nat.cast_ne_zero.2 hp.ne_zero⟩
  haveI : IsCyclotomicExtension {p} ℚ (CyclotomicField p ℚ) := CyclotomicField.isCyclotomicExtension p ℚ

  let ζ : (CyclotomicField p ℚ) := IsCyclotomicExtension.zeta p ℚ (CyclotomicField p ℚ)
  have hζ : IsPrimitiveRoot ζ p := IsCyclotomicExtension.zeta_spec p ℚ (CyclotomicField p ℚ)
  let σ : (CyclotomicField p ℚ) →ₐ[ℚ] AlgebraicClosure ℚ := IsAlgClosed.lift
  letI instL : Algebra (CyclotomicField p ℚ) (AlgebraicClosure ℚ) := σ.toRingHom.toAlgebra
  have hσ : ∀ x : (CyclotomicField p ℚ), algebraMap (CyclotomicField p ℚ) (AlgebraicClosure ℚ) x = σ x := fun _ => rfl

  haveI hT : IsScalarTower ℤ P (AlgebraicClosure ℚ) :=
    IsScalarTower.of_algebraMap_eq fun n => by
      rw [show algebraMap ℤ P n = (n : P) from rfl, map_intCast]; rfl
  have hint : ∀ x : AlgebraicClosure ℚ, IsIntegral ℤ x → x ∈ P := by
    intro x hx
    have hx' : IsIntegral P x := @IsIntegral.tower_top ℤ P (AlgebraicClosure ℚ) _ _ _ _ _ _ hT _ hx
    obtain ⟨y, hy⟩ := (IsIntegrallyClosed.isIntegral_iff (R := P) (K := AlgebraicClosure ℚ)).1 hx'
    rw [← hy]; exact y.2

  let O := NumberField.RingOfIntegers (CyclotomicField p ℚ)
  have hOP : ∀ x : O, σ (x : (CyclotomicField p ℚ)) ∈ P := fun x =>
    hint _ (map_isIntegral_int σ (NumberField.RingOfIntegers.isIntegral_coe x))
  let φO : O →+* P :=
    { toFun := fun x => ⟨σ (x : (CyclotomicField p ℚ)), hOP x⟩
      map_one' := Subtype.ext (by simp)
      map_mul' := fun x y => Subtype.ext (by simp)
      map_zero' := Subtype.ext (by simp)
      map_add' := fun x y => Subtype.ext (by simp) }
  have hφO : ∀ x : O, ((φO x : P) : AlgebraicClosure ℚ) = σ (x : (CyclotomicField p ℚ)) := fun _ => rfl
  let 𝔭 : Ideal O := (IsLocalRing.maximalIdeal P).comap φO
  haveI h𝔭p : 𝔭.IsPrime := Ideal.comap_isPrime φO _
  have hmem𝔭 : ∀ x : O, x ∈ 𝔭 ↔ P.valuation (σ (x : (CyclotomicField p ℚ))) < 1 := by
    intro x
    rw [Ideal.mem_comap, ValuationSubring.valuation_lt_one_iff]; rfl
  have hpval : P.valuation (p : AlgebraicClosure ℚ) < 1 := (ValuationSubring.mem_nonunits_iff P).1 hP
  have hp𝔭 : (p : O) ∈ 𝔭 := by rw [hmem𝔭]; simpa using hpval
  have h𝔭0 : 𝔭 ≠ ⊥ := fun h => by
    have : (p : O) = 0 := by rw [← Ideal.mem_bot, ← h]; exact hp𝔭
    exact hp.ne_zero (by exact_mod_cast this)

  let A := Localization.AtPrime 𝔭
  haveI : IsDiscreteValuationRing A := IsLocalization.AtPrime.isDiscreteValuationRing_of_dedekind_domain O h𝔭0 A
  have hs0 : ∀ s : 𝔭.primeCompl, (s : O) ≠ 0 := fun s h0 => s.2 (by rw [h0]; exact 𝔭.zero_mem)
  have hOL : ∀ s : 𝔭.primeCompl, IsUnit (algebraMap O (CyclotomicField p ℚ) s) := fun s =>
    IsUnit.mk0 _ (NumberField.RingOfIntegers.coe_ne_zero_iff.mpr (hs0 s))
  let jL : A →+* (CyclotomicField p ℚ) := IsLocalization.lift (M := 𝔭.primeCompl) (S := A) hOL
  letI instAL : Algebra A (CyclotomicField p ℚ) := jL.toAlgebra
  have hjL : ∀ x : O, algebraMap A (CyclotomicField p ℚ) (algebraMap O A x) = (x : (CyclotomicField p ℚ)) := fun x => IsLocalization.lift_eq hOL x
  haveI : IsScalarTower O A (CyclotomicField p ℚ) := IsScalarTower.of_algebraMap_eq fun x => (hjL x).symm
  haveI : IsFractionRing A (CyclotomicField p ℚ) :=
    IsFractionRing.isFractionRing_of_isDomain_of_isLocalization 𝔭.primeCompl A (CyclotomicField p ℚ)
  letI instAQ : Algebra A (AlgebraicClosure ℚ) := ((algebraMap (CyclotomicField p ℚ) (AlgebraicClosure ℚ)).comp (algebraMap A (CyclotomicField p ℚ))).toAlgebra
  haveI : IsScalarTower A (CyclotomicField p ℚ) (AlgebraicClosure ℚ) := IsScalarTower.of_algebraMap_eq fun _ => rfl
  have hAQ : ∀ a : A, algebraMap A (AlgebraicClosure ℚ) a = σ (algebraMap A (CyclotomicField p ℚ) a) := fun _ => rfl

  have hval1 : ∀ s : 𝔭.primeCompl, P.valuation (σ ((s : O) : (CyclotomicField p ℚ))) = 1 := by
    intro s
    have hle : P.valuation (σ ((s : O) : (CyclotomicField p ℚ))) ≤ 1 := (P.valuation_le_one_iff _).2 (hOP s)
    have hnlt : ¬ P.valuation (σ ((s : O) : (CyclotomicField p ℚ))) < 1 := fun hlt => s.2 ((hmem𝔭 s).2 hlt)
    exact le_antisymm hle (not_lt.1 hnlt)

  have hmk : ∀ a : A, ∃ (x : O) (s : 𝔭.primeCompl), IsLocalization.mk' A x s = a := fun a =>
    by obtain ⟨⟨x, s⟩, h⟩ := IsLocalization.mk'_surjective 𝔭.primeCompl a; exact ⟨x, s, h⟩
  have hmk' : ∀ (x : O) (s : 𝔭.primeCompl), σ (algebraMap A (CyclotomicField p ℚ) (IsLocalization.mk' A x s)) * σ ((s : O) : (CyclotomicField p ℚ)) = σ ((x : O) : (CyclotomicField p ℚ)) := by
    intro x s
    rw [← map_mul, ← hjL s, ← map_mul, IsLocalization.mk'_spec, hjL]
  have hσs0 : ∀ s : 𝔭.primeCompl, σ ((s : O) : (CyclotomicField p ℚ)) ≠ 0 := fun s =>
    (map_ne_zero σ).2 (NumberField.RingOfIntegers.coe_ne_zero_iff.mpr (hs0 s))

  have hAP : ∀ a : A, algebraMap A (AlgebraicClosure ℚ) a ∈ P := by
    intro a
    obtain ⟨x, s, rfl⟩ := hmk a
    rw [hAQ, ← P.valuation_le_one_iff]
    have h := congrArg P.valuation (hmk' x s)
    rw [map_mul, hval1, mul_one] at h
    rw [h]; exact (P.valuation_le_one_iff _).2 (hOP x)

  have hAmax : ∀ a : A, a ∈ IsLocalRing.maximalIdeal A ↔ P.valuation (algebraMap A (AlgebraicClosure ℚ) a) < 1 := by
    intro a
    obtain ⟨x, s, rfl⟩ := hmk a
    rw [IsLocalization.AtPrime.mk'_mem_maximal_iff A 𝔭 x s, hmem𝔭, hAQ]
    have h := congrArg P.valuation (hmk' x s)
    rw [map_mul, hval1, mul_one] at h
    rw [h]

  have hpA : (p : A) ∈ IsLocalRing.maximalIdeal A := by
    have : (p : A) = algebraMap O A (p : O) := (map_natCast (algebraMap O A) p).symm
    rw [this, IsLocalization.AtPrime.to_map_mem_maximal_iff A 𝔭]; exact hp𝔭
  have hζint : IsIntegral ℤ ζ := hζ.isIntegral hp.pos
  let z : O := ⟨ζ, hζint⟩
  have hζA : ∃ a : A, algebraMap A (CyclotomicField p ℚ) a = ζ := ⟨algebraMap O A z, hjL z⟩
  exact ⟨(CyclotomicField p ℚ), inferInstance, inferInstance, inferInstance, ζ, hζ, A, inferInstance, inferInstance, inferInstance, instAL,
    inferInstance, hpA, hζA, instAQ, instL, inferInstance, hAP, hAmax⟩
