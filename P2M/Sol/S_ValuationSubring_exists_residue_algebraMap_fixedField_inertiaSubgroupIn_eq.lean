import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.BrauerGroup.Defs
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.GCDMonoid.PUnit
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ModCases
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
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
namespace P2MW.S_ValuationSubring_exists_residue_algebraMap_fixedField_inertiaSubgroupIn_eq

set_option autoImplicit false

open scoped Pointwise
open Polynomial

noncomputable section

namespace ResidueSurjAux

theorem exists_residue_apply_eq {L : Type*} [Field L] [Algebra ℚ L] (A : ValuationSubring L)
    {σ : L ≃ₐ[ℚ] L} (hσ : σ ∈ A.inertiaSubgroupIn ℚ) (a : ↥A) :
    ∃ h : σ (a : L) ∈ A, IsLocalRing.residue ↥A ⟨σ (a : L), h⟩ = IsLocalRing.residue ↥A a := by
  obtain ⟨d, hd, rfl⟩ := Subgroup.mem_map.mp hσ
  have hval : ((d • a : ↥A) : L) = ((A.decompositionSubgroup ℚ).subtype d) (a : L) := rfl
  refine ⟨hval ▸ (d • a).2, ?_⟩
  have h1 : (⟨((A.decompositionSubgroup ℚ).subtype d) (a : L), hval ▸ (d • a).2⟩ : ↥A) = d • a := Subtype.ext hval.symm
  rw [h1, IsLocalRing.ResidueField.residue_smul]
  have h2 := RingEquiv.congr_fun (MonoidHom.mem_ker.mp hd) (IsLocalRing.residue ↥A a)
  simpa using h2

theorem charP_residueField {L : Type*} [Field L] [CharZero L] (A : ValuationSubring L) {q : ℕ} (hq : q.Prime)
    (hA : A.LiesOverPrime q) : CharP (IsLocalRing.ResidueField ↥A) q := by
  refine (CharP.charP_iff_prime_eq_zero hq).mpr ?_
  have hmem : ((q : ↥A)) ∈ IsLocalRing.maximalIdeal ↥A := by
    rw [← ValuationSubring.coe_mem_nonunits_iff]; exact_mod_cast hA
  have : IsLocalRing.residue ↥A (q : ↥A) = 0 := (IsLocalRing.residue_eq_zero_iff _).mpr hmem
  simpa using this

theorem exists_int_poly_map_ne_zero {L : Type*} [Field L] [CharZero L] [Algebra ℚ L] (A : ValuationSubring L)
    {q : ℕ} (hq : q.Prime) (hA : A.LiesOverPrime q) (a : ↥A) (ha : IsAlgebraic ℚ (a : L)) :
    ∃ f : ℤ[X], f.map (Int.castRingHom (ZMod q)) ≠ 0 ∧ eval₂ (Int.castRingHom ↥A) a f = 0 := by
  haveI : Fact q.Prime := ⟨hq⟩
  obtain ⟨p, hp0, hp⟩ := (IsFractionRing.isAlgebraic_iff ℤ ℚ L).mpr ha
  refine ⟨p.primPart, ?_, ?_⟩
  · intro h0
    have hdvd : C (q : ℤ) ∣ p.primPart := by
      rw [C_dvd_iff_dvd_coeff]
      intro n
      have := congrArg (fun f => f.coeff n) h0
      simp only [coeff_map, coeff_zero, Int.coe_castRingHom, ZMod.intCast_zmod_eq_zero_iff_dvd] at this
      exact this
    have := p.isPrimitive_primPart (q : ℤ) hdvd
    exact (Nat.prime_iff_prime_int.mp hq).not_unit this
  · have h1 : aeval (a : L) p = aeval (a : L) (C p.content) * aeval (a : L) p.primPart := by
      rw [← map_mul, ← p.eq_C_content_mul_primPart]
    rw [hp, aeval_C, eq_comm, mul_eq_zero] at h1
    have hc : algebraMap ℤ L p.content ≠ 0 := by
      rw [Ne, map_eq_zero_iff _ (algebraMap ℤ L).injective_int, content_eq_zero_iff]
      exact hp0
    have h2 : aeval (a : L) p.primPart = 0 := h1.resolve_left hc
    apply Subtype.val_injective
    change A.subtype (eval₂ (Int.castRingHom ↥A) a p.primPart) = ((0 : ↥A) : L)
    rw [Polynomial.hom_eval₂, show A.subtype.comp (Int.castRingHom ↥A) = algebraMap ℤ L from RingHom.ext_int _ _,
      ← aeval_def, ZeroMemClass.coe_zero]
    exact h2

end ResidueSurjAux

end

open ResidueSurjAux in

theorem solution
    (A : ValuationSubring (AlgebraicClosure ℚ)) {q : ℕ} [Fact q.Prime] (hA : A.LiesOverPrime q)
    (x : IsLocalRing.ResidueField ↥A) :
    ∃ y : ↥(A.comap (algebraMap ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ)) (AlgebraicClosure ℚ))),
      (IsLocalRing.residue ↥A)
          ⟨algebraMap ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ)) (AlgebraicClosure ℚ)
              (y : ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ))), y.2⟩ = x := by
  classical
  haveI hchar : CharP (IsLocalRing.ResidueField ↥A) q := charP_residueField A (Fact.out) hA
  have hq : q.Prime := Fact.out

  let red' : ↥(A.comap (algebraMap ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ)) (AlgebraicClosure ℚ))) → (IsLocalRing.ResidueField ↥A) :=
    fun y => IsLocalRing.residue ↥A ⟨algebraMap ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ)) (AlgebraicClosure ℚ) (y : ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ))), y.2⟩
  have red'_mul : ∀ y y', red' (y * y') = red' y * red' y' := fun y y' => by
    simp only [red']; rw [← map_mul]; rfl
  have red'_add : ∀ y y', red' (y + y') = red' y + red' y' := fun y y' => by
    simp only [red']; rw [← map_add]; rfl
  have red'_one : red' 1 = 1 := by simp only [red']; rw [← (IsLocalRing.residue ↥A).map_one]; rfl
  have red'_zero : red' 0 = 0 := by simp only [red']; rw [← (IsLocalRing.residue ↥A).map_zero]; rfl
  have red'_neg : ∀ y, red' (-y) = -red' y := fun y => by simp only [red']; rw [← map_neg]; rfl
  suffices hsurj : ∃ y, red' y = x by obtain ⟨y, hy⟩ := hsurj; exact ⟨y, hy⟩

  let k' : Subfield (IsLocalRing.ResidueField ↥A) :=
    { carrier := Set.range red'
      mul_mem' := by rintro _ _ ⟨y, rfl⟩ ⟨y', rfl⟩; exact ⟨y * y', red'_mul y y'⟩
      one_mem' := ⟨1, red'_one⟩
      add_mem' := by rintro _ _ ⟨y, rfl⟩ ⟨y', rfl⟩; exact ⟨y + y', red'_add y y'⟩
      zero_mem' := ⟨0, red'_zero⟩
      neg_mem' := by rintro _ ⟨y, rfl⟩; exact ⟨-y, red'_neg y⟩
      inv_mem' := by
        rintro _ ⟨y, rfl⟩
        by_cases h0 : red' y = 0
        · exact ⟨y, by rw [h0, inv_zero]⟩
        · have hyu : IsUnit (⟨algebraMap ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ)) (AlgebraicClosure ℚ) (y : ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ))), y.2⟩ : ↥A) := by
            by_contra hnu
            exact h0 ((IsLocalRing.residue_eq_zero_iff _).mpr ((IsLocalRing.mem_maximalIdeal _).mpr hnu))
          have hy0 : (y : ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ))) ≠ 0 := by
            intro h; apply h0
            show IsLocalRing.residue ↥A ⟨algebraMap ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ)) (AlgebraicClosure ℚ) (y : ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ))), y.2⟩ = 0
            have : (⟨algebraMap ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ)) (AlgebraicClosure ℚ) (y : ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ))), y.2⟩ : ↥A) = 0 := Subtype.ext (by simp [h])
            rw [this, map_zero]
          obtain ⟨u, hu⟩ := hyu
          have hval : ((u : ↥A) : (AlgebraicClosure ℚ)) = algebraMap ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ)) (AlgebraicClosure ℚ) (y : ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ))) := congrArg Subtype.val hu
          have hmul : (((u⁻¹ : (↥A)ˣ) : ↥A) : (AlgebraicClosure ℚ)) * algebraMap ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ)) (AlgebraicClosure ℚ) (y : ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ))) = 1 := by
            rw [← hval, ← MulMemClass.coe_mul, Units.inv_mul, OneMemClass.coe_one]
          have hinvA : algebraMap ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ)) (AlgebraicClosure ℚ) ((y : ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ)))⁻¹) ∈ A := by
            rw [map_inv₀, inv_eq_of_mul_eq_one_left hmul]
            exact Subtype.coe_prop _
          refine ⟨⟨(y : ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ)))⁻¹, hinvA⟩, ?_⟩
          apply eq_inv_of_mul_eq_one_right
          rw [← red'_mul]
          have : y * ⟨(y : ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ)))⁻¹, hinvA⟩ = 1 := Subtype.ext (mul_inv_cancel₀ hy0)
          rw [this, red'_one] }
  have hk'mem : ∀ y, red' y ∈ k' := fun y => ⟨y, rfl⟩

  haveI : CharP ↥k' q := by
    refine (CharP.charP_iff_prime_eq_zero hq).mpr (k'.subtype.injective ?_)
    rw [map_natCast, map_zero, CharP.cast_eq_zero]
  letI : Algebra (ZMod q) ↥k' := ZMod.algebra _ q
  have halgL : ∀ b : (AlgebraicClosure ℚ), IsAlgebraic ℚ b := fun b => by
    convert (AlgebraicClosure.isAlgebraic ℚ).isAlgebraic b
    rfl
    rfl
  haveI : Algebra.IsAlgebraic (ZMod q) ↥k' := by
    refine ⟨fun z => ?_⟩
    obtain ⟨y, hy⟩ := z.2
    have halg : IsAlgebraic ℚ (algebraMap ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ)) (AlgebraicClosure ℚ) (y : ↥(IntermediateField.fixedField (A.inertiaSubgroupIn ℚ)))) := halgL _
    obtain ⟨f, hf0, hf⟩ := exists_int_poly_map_ne_zero A hq hA ⟨_, y.2⟩ halg
    refine ⟨f.map (Int.castRingHom (ZMod q)), hf0, ?_⟩
    apply k'.subtype.injective
    rw [map_zero, aeval_def, Polynomial.hom_eval₂, eval₂_map,
      show (k'.subtype.comp (algebraMap (ZMod q) ↥k')).comp (Int.castRingHom (ZMod q)) =
        (IsLocalRing.residue ↥A).comp (Int.castRingHom ↥A) from RingHom.ext_int _ _]
    have hz : k'.subtype z = IsLocalRing.residue ↥A ⟨_, y.2⟩ := hy.symm
    rw [hz, ← Polynomial.hom_eval₂, hf, map_zero]
  haveI : PerfectField ↥k' := Algebra.IsAlgebraic.perfectField (K := ZMod q)

  obtain ⟨a, rfl⟩ := IsLocalRing.residue_surjective x
  have haint : IsIntegral ℚ (a : (AlgebraicClosure ℚ)) := (halgL _).isIntegral
  have hfinL : {b : (AlgebraicClosure ℚ) | ∃ σ ∈ A.inertiaSubgroupIn ℚ, σ (a : (AlgebraicClosure ℚ)) = b}.Finite := by
    refine ((minpoly ℚ (a : (AlgebraicClosure ℚ))).rootSet_finite (AlgebraicClosure ℚ)).subset ?_
    rintro _ ⟨σ, -, rfl⟩
    rw [mem_rootSet]
    exact ⟨minpoly.ne_zero haint, by rw [aeval_algHom_apply, minpoly.aeval, map_zero]⟩
  have hfin : (Subtype.val ⁻¹' {b : (AlgebraicClosure ℚ) | ∃ σ ∈ A.inertiaSubgroupIn ℚ, σ (a : (AlgebraicClosure ℚ)) = b} : Set ↥A).Finite :=
    hfinL.preimage Subtype.val_injective.injOn
  set F := hfin.toFinset with hF
  have hmemF : ∀ b : ↥A, b ∈ F ↔ ∃ σ ∈ A.inertiaSubgroupIn ℚ, σ (a : (AlgebraicClosure ℚ)) = (b : (AlgebraicClosure ℚ)) := fun b => by
    rw [hF, Set.Finite.mem_toFinset, Set.mem_preimage, Set.mem_setOf_eq]
  have haF : a ∈ F := (hmemF a).mpr ⟨1, one_mem _, rfl⟩

  have hres : ∀ b ∈ F, IsLocalRing.residue ↥A b = IsLocalRing.residue ↥A a := by
    intro b hb
    obtain ⟨σ, hσ, hb⟩ := (hmemF b).mp hb
    obtain ⟨h, hres⟩ := exists_residue_apply_eq A hσ a
    rw [← hres]; congr 1; exact Subtype.ext hb.symm

  set PA : (↥A)[X] := ∏ b ∈ F, (X - C b) with hPA
  have hPAmonic : PA.Monic := monic_prod_of_monic _ _ fun b _ => monic_X_sub_C b
  have hPAres : PA.map (IsLocalRing.residue ↥A) = (X - C (IsLocalRing.residue ↥A a)) ^ F.card := by
    rw [hPA, Polynomial.map_prod]
    simp only [Polynomial.map_sub, map_X, map_C]
    rw [Finset.prod_congr rfl (fun b hb => by rw [hres b hb]), Finset.prod_const]

  have hstab : ∀ {τ : (AlgebraicClosure ℚ) ≃ₐ[ℚ] (AlgebraicClosure ℚ)} (hτ : τ ∈ A.inertiaSubgroupIn ℚ) (b : ↥A), τ (b : (AlgebraicClosure ℚ)) ∈ A :=
    fun hτ b => (exists_residue_apply_eq A hτ b).1
  have hcoeffKI : ∀ k, ((PA.coeff k : ↥A) : (AlgebraicClosure ℚ)) ∈ (IntermediateField.fixedField (A.inertiaSubgroupIn ℚ)) := by
    intro k
    rw [IntermediateField.mem_fixedField_iff]
    intro τ hτ
    have hτ' : τ⁻¹ ∈ A.inertiaSubgroupIn ℚ := inv_mem hτ

    have hP : (PA.map A.subtype).map (τ : (AlgebraicClosure ℚ) →+* (AlgebraicClosure ℚ)) = PA.map A.subtype := by
      rw [hPA, Polynomial.map_prod, Polynomial.map_prod]
      simp only [Polynomial.map_sub, map_X, map_C, RingHom.coe_coe]
      refine Finset.prod_nbij' (fun b => (⟨τ (b : (AlgebraicClosure ℚ)), hstab hτ b⟩ : ↥A)) (fun b => (⟨τ⁻¹ (b : (AlgebraicClosure ℚ)), hstab hτ' b⟩ : ↥A))
        ?_ ?_ ?_ ?_ ?_
      · intro b hb
        obtain ⟨σ, hσ, hb⟩ := (hmemF b).mp hb
        exact (hmemF _).mpr ⟨τ * σ, mul_mem hτ hσ, by rw [AlgEquiv.mul_apply, hb]⟩
      · intro b hb
        obtain ⟨σ, hσ, hb⟩ := (hmemF b).mp hb
        exact (hmemF _).mpr ⟨τ⁻¹ * σ, mul_mem hτ' hσ, by rw [AlgEquiv.mul_apply, hb]⟩
      · intro b _; apply Subtype.ext; simp
      · intro b _; apply Subtype.ext; simp
      · intro b _; rfl
    have := congrArg (fun f => f.coeff k) hP
    simp only [coeff_map, RingHom.coe_coe] at this
    exact this

  set n := F.card with hn
  have hn0 : n ≠ 0 := Finset.card_ne_zero_of_mem haF
  have hlifts : (X - C (IsLocalRing.residue ↥A a)) ^ n ∈ Polynomial.lifts (algebraMap ↥k' (IsLocalRing.ResidueField ↥A)) := by
    rw [lifts_iff_coeff_lifts]
    intro k
    refine ⟨⟨red' ⟨⟨_, hcoeffKI k⟩, (PA.coeff k).2⟩, hk'mem _⟩, ?_⟩
    rw [← hPAres, coeff_map]
    rfl
  obtain ⟨Q, hQmap, -, hQmonic⟩ := lifts_and_natDegree_eq_and_monic hlifts ((monic_X_sub_C _).pow n)

  set x := IsLocalRing.residue ↥A a with hx
  have hxint : IsIntegral ↥k' x := by
    refine ⟨Q, hQmonic, ?_⟩
    rw [eval₂_eq_eval_map, hQmap, eval_pow, eval_sub, eval_X, eval_C, sub_self, zero_pow hn0]
  have hsep : (minpoly ↥k' x).Separable := PerfectField.separable_of_irreducible (minpoly.irreducible hxint)
  have hdvd : (minpoly ↥k' x).map (algebraMap ↥k' (IsLocalRing.ResidueField ↥A)) ∣ (X - C x) ^ n := by
    rw [← hQmap]
    refine Polynomial.map_dvd _ (minpoly.dvd _ _ ?_)
    rw [aeval_def, eval₂_eq_eval_map, hQmap, eval_pow, eval_sub, eval_X, eval_C, sub_self, zero_pow hn0]
  have hpow0 : (X - C x) ^ n ≠ 0 := pow_ne_zero _ (X_sub_C_ne_zero x)
  have hsplit : ((minpoly ↥k' x).map (algebraMap ↥k' (IsLocalRing.ResidueField ↥A))).Splits :=
    ((Splits.X_sub_C x).pow n).of_dvd hpow0 hdvd
  have hroots : ((minpoly ↥k' x).map (algebraMap ↥k' (IsLocalRing.ResidueField ↥A))).roots = {x} := by
    have hle : ((minpoly ↥k' x).map (algebraMap ↥k' (IsLocalRing.ResidueField ↥A))).roots ≤ n • ({x} : Multiset (IsLocalRing.ResidueField ↥A)) := by
      have := roots.le_of_dvd hpow0 hdvd
      rwa [roots_pow, roots_X_sub_C] at this
    have hall : ∀ b ∈ ((minpoly ↥k' x).map (algebraMap ↥k' (IsLocalRing.ResidueField ↥A))).roots, b = x := fun b hb => by
      have := Multiset.mem_of_le hle hb
      rw [Multiset.mem_nsmul] at this
      exact Multiset.mem_singleton.mp this.2
    have hnodup : ((minpoly ↥k' x).map (algebraMap ↥k' (IsLocalRing.ResidueField ↥A))).roots.Nodup := nodup_roots hsep.map
    have hxmem : x ∈ ((minpoly ↥k' x).map (algebraMap ↥k' (IsLocalRing.ResidueField ↥A))).roots := by
      rw [mem_roots (Polynomial.map_ne_zero (minpoly.ne_zero hxint)), IsRoot.def, eval_map, ← aeval_def]
      exact minpoly.aeval _ _
    have hrep := Multiset.eq_replicate_of_mem hall
    have hle1 : Multiset.card ((minpoly ↥k' x).map (algebraMap ↥k' (IsLocalRing.ResidueField ↥A))).roots ≤ 1 := by
      have := Multiset.nodup_iff_count_le_one.mp hnodup x
      rwa [hrep, Multiset.count_replicate_self] at this
    have hge1 : 1 ≤ Multiset.card ((minpoly ↥k' x).map (algebraMap ↥k' (IsLocalRing.ResidueField ↥A))).roots :=
      Multiset.card_pos.mpr (fun h0 => by rw [h0] at hxmem; exact Multiset.notMem_zero _ hxmem)
    rw [hrep, le_antisymm hle1 hge1]
    rfl
  have hdeg : (minpoly ↥k' x).natDegree = 1 := by
    rw [← Polynomial.natDegree_map (algebraMap ↥k' (IsLocalRing.ResidueField ↥A)), hsplit.natDegree_eq_card_roots, hroots]
    rfl
  obtain ⟨z, hz⟩ := minpoly.natDegree_eq_one_iff.mp hdeg
  obtain ⟨y, hy⟩ := z.2
  exact ⟨y, hy.trans hz⟩
