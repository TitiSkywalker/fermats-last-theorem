import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LSeries.PrimesInAP
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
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
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Data.ZMod.Coprime
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LSeries.Linearity
import Mathlib.NumberTheory.LSeries.Nonvanishing
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Tactic.ModCases
import Mathlib.Topology.Algebra.TopologicallyNilpotent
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
namespace P2MW.S_ValuationSubring_exists_prime_isUnit_mul_sq_sub_one_and_isPrimitiveRoot_mul_of_henselian

set_option autoImplicit false

open IsLocalRing

theorem AUXaux_exists_emb (k₀ : IntermediateField ℚ (AlgebraicClosure ℚ)) (m : ℕ) [NeZero m]
    (ξ : ↥k₀) (hξ : IsPrimitiveRoot ξ m) :
    ∃ ι : ↥k₀ →+* ℂ, ι ξ = Complex.exp (2 * Real.pi * Complex.I / m) := by
  haveI hQbar : Algebra.IsAlgebraic ℚ (AlgebraicClosure ℚ) := by
    have h := AlgebraicClosure.isAlgebraic ℚ
    convert h
    rfl
    rfl
  haveI : Algebra.IsAlgebraic ℚ ↥k₀ :=
    Algebra.IsAlgebraic.of_injective (k₀.val) (k₀.val).toRingHom.injective
  have hmin : minpoly ℚ ξ = Polynomial.cyclotomic m ℚ :=
    (Polynomial.cyclotomic_eq_minpoly_rat hξ (Nat.pos_of_ne_zero (NeZero.ne m))).symm
  have hroot : Complex.exp (2 * Real.pi * Complex.I / m) ∈ (minpoly ℚ ξ).rootSet ℂ := by
    rw [hmin, Polynomial.mem_rootSet]
    refine ⟨Polynomial.cyclotomic_ne_zero m ℚ, ?_⟩
    rw [Polynomial.aeval_def, Polynomial.eval₂_eq_eval_map, Polynomial.map_cyclotomic]
    exact (Polynomial.isRoot_cyclotomic_iff.mpr (Complex.isPrimitiveRoot_exp m (NeZero.ne m))).eq_zero
  rw [← Algebra.IsAlgebraic.range_eval_eq_rootSet_minpoly ℂ ξ] at hroot
  obtain ⟨ψ, hψ⟩ := hroot
  exact ⟨ψ.toRingHom, hψ⟩

theorem AUXaux_mem_of_pow_eq_one {K : Type} [Field K] (A : ValuationSubring K) {x : K} {n : ℕ} (hn : 0 < n)
    (hx : x ^ n = 1) : x ∈ A := by
  rcases A.mem_or_inv_mem x with h | h
  · exact h
  · have hx0 : x ≠ 0 := by rintro rfl; rw [zero_pow hn.ne'] at hx; exact zero_ne_one hx
    have : x = (x⁻¹) ^ (n - 1) := by
      have e : x * x ^ (n - 1) = 1 := by rw [← pow_succ', Nat.sub_add_cancel hn]; exact hx
      rw [inv_pow]; exact eq_inv_of_mul_eq_one_left e
    rw [this]; exact pow_mem h _

theorem solution
    (q : ℕ) [Fact q.Prime] (hq : 5 ≤ q) (M' : ℕ) [NeZero M']
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime q)
    (k₀ : IntermediateField ℚ (AlgebraicClosure ℚ))
    (hhens : HenselianLocalRing ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))))
    (hres : IsAlgClosed (ResidueField ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))))
    (ζq : ↥k₀) (hζq : IsPrimitiveRoot ((ζq : ↥k₀) : AlgebraicClosure ℚ) q)

    (ϖt : ↥k₀) (hϖtA : (ϖt : AlgebraicClosure ℚ) ∈ A)
    (hϖt : ∃ u : ↥A, IsUnit u ∧ (ϖt : AlgebraicClosure ℚ) ^ (q ^ 2 - 1) = (q : AlgebraicClosure ℚ) * (u : AlgebraicClosure ℚ)) :

    (∃ u : ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))), IsUnit u ∧
      (⟨ϖt, hϖtA⟩ : ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) ^ (q ^ 2 - 1) = (q : _) * u) ∧
    ∃ (ℓ : ℕ), ℓ.Prime ∧ 3 ≤ ℓ ∧ ℓ ≠ q ∧ ¬ ℓ ∣ M' ∧
      IsUnit ((ℓ * (ℓ ^ 2 - 1) : ℕ) : ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) ∧
      ∃ ξ : ↥k₀, IsPrimitiveRoot ξ (q * ℓ) ∧ ((ξ : ↥k₀) : AlgebraicClosure ℚ) ∈ A ∧
        ∃ ι : ↥k₀ →+* ℂ, ι ξ = Complex.exp (2 * Real.pi * Complex.I / (q * ℓ)) := by
  classical
  have hqp : q.Prime := Fact.out
  set R₀ := A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)) with hR₀def
  haveI := hhens

  have hqmem : ((q : ℕ) : ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) ∈ maximalIdeal ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) := by
    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
    intro hu
    have hu' := hu.map (algebraMap ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥k₀)

    have hqA : ((q : ℕ) : ↥A) ∈ maximalIdeal ↥A := by
      have hq' : (((q : ℕ) : ↥A) : AlgebraicClosure ℚ) = (q : AlgebraicClosure ℚ) := by norm_cast
      rw [← ValuationSubring.coe_mem_nonunits_iff, hq']; exact hA
    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff] at hqA
    apply hqA
    obtain ⟨v, hv⟩ := hu
    refine isUnit_iff_exists_inv.mpr ⟨⟨(((v⁻¹ : (↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))))ˣ) : ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) : ↥k₀), ((v⁻¹ : (↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))))ˣ) : ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))).2⟩, Subtype.ext ?_⟩
    have e := congrArg (fun z : ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) => (((z : ↥k₀)) : AlgebraicClosure ℚ)) v.mul_inv
    rw [hv] at e
    push_cast at e ⊢
    simpa using e
  haveI hchar : CharP (ResidueField ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) q := by
    have h0 : ((q : ℕ) : ResidueField ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) = 0 := by
      rw [← map_natCast (IsLocalRing.residue ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))), IsLocalRing.residue_eq_zero_iff]; exact hqmem
    exact (CharP.charP_iff_prime_eq_zero hqp).mpr h0

  have hunit_of_not_dvd : ∀ n : ℕ, ¬ q ∣ n → IsUnit ((n : ℕ) : ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) := by
    intro n hn
    by_contra hnu
    have hmem : ((n : ℕ) : ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) ∈ maximalIdeal ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) := (IsLocalRing.mem_maximalIdeal _).mpr hnu
    have h0 : ((n : ℕ) : ResidueField ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) = 0 := by
      rw [← map_natCast (IsLocalRing.residue ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))), IsLocalRing.residue_eq_zero_iff]; exact hmem
    exact hn ((CharP.cast_eq_zero_iff (ResidueField ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) q n).mp h0)
  refine ⟨?_, ?_⟩
  ·
    obtain ⟨u, hu, hϖ⟩ := hϖt
    have hq0 : (q : AlgebraicClosure ℚ) ≠ 0 := by exact_mod_cast hqp.ne_zero
    have huval : (u : AlgebraicClosure ℚ) = ((ϖt ^ (q ^ 2 - 1) / (q : ↥k₀) : ↥k₀) : AlgebraicClosure ℚ) := by
      push_cast
      rw [hϖ, mul_div_cancel_left₀ _ hq0]
    have huk : ((ϖt ^ (q ^ 2 - 1) / (q : ↥k₀) : ↥k₀) : AlgebraicClosure ℚ) ∈ A := by rw [← huval]; exact u.2
    obtain ⟨w, hw⟩ := hu
    have hwinv : (((w⁻¹ : (↥A)ˣ) : ↥A) : AlgebraicClosure ℚ) = ((u : AlgebraicClosure ℚ))⁻¹ := by
      rw [← hw]
      have e := congrArg (fun z : ↥A => (z : AlgebraicClosure ℚ)) w.inv_mul
      push_cast at e
      exact eq_inv_of_mul_eq_one_left e
    have huinvk : (((ϖt ^ (q ^ 2 - 1) / (q : ↥k₀))⁻¹ : ↥k₀) : AlgebraicClosure ℚ) ∈ A := by
      push_cast
      rw [← show (u : AlgebraicClosure ℚ) = (ϖt : AlgebraicClosure ℚ) ^ (q ^ 2 - 1) / (q : AlgebraicClosure ℚ) from by
        rw [huval]; push_cast; rfl, ← hwinv]
      exact ((w⁻¹ : (↥A)ˣ) : ↥A).2
    refine ⟨⟨ϖt ^ (q ^ 2 - 1) / (q : ↥k₀), huk⟩, ?_, ?_⟩
    · refine isUnit_iff_exists_inv.mpr ⟨⟨(ϖt ^ (q ^ 2 - 1) / (q : ↥k₀))⁻¹, huinvk⟩, Subtype.ext ?_⟩
      change ϖt ^ (q ^ 2 - 1) / (q : ↥k₀) * (ϖt ^ (q ^ 2 - 1) / (q : ↥k₀))⁻¹ = 1
      apply mul_inv_cancel₀
      intro h0
      have : (u : AlgebraicClosure ℚ) = 0 := by rw [huval, h0]; rfl
      exact w.ne_zero (by rw [hw]; exact Subtype.ext this)
    · apply Subtype.ext
      change ϖt ^ (q ^ 2 - 1) = (((q : ℕ) : ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) : ↥k₀) * (ϖt ^ (q ^ 2 - 1) / (q : ↥k₀))
      have hqk : (q : ↥k₀) ≠ 0 := by exact_mod_cast hqp.ne_zero
      push_cast
      rw [← mul_div_assoc, mul_div_cancel_left₀ _ hqk]
  ·
    have h2unit : IsUnit ((2 : ℕ) : ZMod q) := by
      haveI : Fact (1 < q) := ⟨hqp.one_lt⟩
      rw [isUnit_iff_ne_zero, ne_eq, ZMod.natCast_eq_zero_iff]
      intro h; have := Nat.le_of_dvd two_pos h; omega
    obtain ⟨ℓ, hℓgt, hℓp, hℓmod⟩ := Nat.forall_exists_prime_gt_and_eq_mod h2unit (max M' q)
    have hℓq : ℓ ≠ q := by intro h; rw [h] at hℓgt; exact absurd hℓgt (by simp)
    have hℓM : ¬ ℓ ∣ M' := by
      intro h; have := Nat.le_of_dvd (Nat.pos_of_ne_zero (NeZero.ne M')) h
      have : M' < ℓ := lt_of_le_of_lt (le_max_left _ _) hℓgt
      omega
    have hℓ3 : 3 ≤ ℓ := by
      have : q < ℓ := lt_of_le_of_lt (le_max_right _ _) hℓgt
      omega
    haveI : Fact ℓ.Prime := ⟨hℓp⟩

    have hndvd : ¬ q ∣ ℓ * (ℓ ^ 2 - 1) := by
      intro hd
      have hcast : ((ℓ * (ℓ ^ 2 - 1) : ℕ) : ZMod q) = 6 := by
        have h1 : 1 ≤ ℓ ^ 2 := Nat.one_le_pow _ _ hℓp.pos
        push_cast [h1]
        rw [hℓmod]; norm_num
      have h6 : ((6 : ℕ) : ZMod q) = 0 := by
        rw [← (ZMod.natCast_eq_zero_iff _ _).mpr hd]
        push_cast at hcast ⊢
        exact hcast.symm
      rw [ZMod.natCast_eq_zero_iff] at h6
      have := (Nat.Prime.dvd_mul hqp).mp (show q ∣ 2 * 3 from h6)
      rcases this with h | h
      · have := Nat.le_of_dvd two_pos h; omega
      · have := Nat.le_of_dvd (by norm_num) h; omega
    refine ⟨ℓ, hℓp, hℓ3, hℓq, hℓM, hunit_of_not_dvd _ hndvd, ?_⟩

    haveI : NeZero ((ℓ : ℕ) : ResidueField ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) := ⟨by
      rw [Ne, CharP.cast_eq_zero_iff (ResidueField ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) q]
      intro h; exact hℓq ((Nat.prime_dvd_prime_iff_eq hqp hℓp).mp h).symm⟩
    obtain ⟨ab, hab⟩ : ∃ ab : ResidueField ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))), (Polynomial.cyclotomic ℓ (ResidueField ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))))).IsRoot ab :=
      IsAlgClosed.exists_root _ (by rw [Polynomial.degree_cyclotomic]; exact_mod_cast (Nat.totient_pos.mpr hℓp.pos).ne')
    obtain ⟨a₀, ha₀⟩ := IsLocalRing.residue_surjective ab
    have hf : (Polynomial.cyclotomic ℓ ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))).Monic := Polynomial.cyclotomic.monic ℓ _
    have heval : (Polynomial.cyclotomic ℓ ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))).eval a₀ ∈ maximalIdeal ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) := by
      rw [← IsLocalRing.residue_eq_zero_iff, ← Polynomial.eval₂_at_apply, ← Polynomial.eval_map, Polynomial.map_cyclotomic, ha₀]
      exact hab
    have hder : IsUnit ((Polynomial.cyclotomic ℓ ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))).derivative.eval a₀) := by
      by_contra hnu
      have hmem : (Polynomial.cyclotomic ℓ ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))).derivative.eval a₀ ∈ maximalIdeal ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) := (IsLocalRing.mem_maximalIdeal _).mpr hnu
      rw [← IsLocalRing.residue_eq_zero_iff, ← Polynomial.eval₂_at_apply, ← Polynomial.eval_map, ← Polynomial.derivative_map,
        Polynomial.map_cyclotomic, ha₀] at hmem
      have hsep := Polynomial.separable_cyclotomic ℓ (ResidueField ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))))
      exact hsep.aeval_derivative_ne_zero (x := ab) (by rw [Polynomial.coe_aeval_eq_eval]; exact hab)
        (by rw [Polynomial.coe_aeval_eq_eval]; exact hmem)
    obtain ⟨a, ha, -⟩ := HenselianLocalRing.is_henselian (Polynomial.cyclotomic ℓ ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) hf a₀ heval hder

    have haK : IsPrimitiveRoot ((a : ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) : ↥k₀) ℓ := by
      haveI : NeZero ((ℓ : ℕ) : ↥k₀) := ⟨by exact_mod_cast hℓp.ne_zero⟩
      rw [← Polynomial.isRoot_cyclotomic_iff]
      have := ha.map (f := algebraMap ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥k₀)
      rwa [Polynomial.map_cyclotomic] at this

    have hζqK : IsPrimitiveRoot ζq q :=
      hζq.of_map_of_injective (f := (algebraMap ↥k₀ (AlgebraicClosure ℚ))) (algebraMap ↥k₀ (AlgebraicClosure ℚ)).injective
    have hζqA : ((ζq : ↥k₀) : AlgebraicClosure ℚ) ∈ A := AUXaux_mem_of_pow_eq_one A hqp.pos hζq.pow_eq_one

    refine ⟨ζq * ((a : ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) : ↥k₀), ?_, ?_, ?_⟩
    · rw [IsPrimitiveRoot.iff_orderOf, (Commute.all _ _).orderOf_mul_eq_mul_orderOf_of_coprime]
      · rw [hζqK.eq_orderOf.symm, haK.eq_orderOf.symm]
      · rw [← hζqK.eq_orderOf, ← haK.eq_orderOf]
        exact (Nat.coprime_primes hqp hℓp).mpr hℓq.symm
    · push_cast
      exact mul_mem hζqA a.2
    · haveI : NeZero (q * ℓ) := ⟨Nat.mul_ne_zero hqp.ne_zero hℓp.ne_zero⟩
      have hprim : IsPrimitiveRoot (ζq * ((a : ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) : ↥k₀)) (q * ℓ) := by
        rw [IsPrimitiveRoot.iff_orderOf, (Commute.all _ _).orderOf_mul_eq_mul_orderOf_of_coprime]
        · rw [hζqK.eq_orderOf.symm, haK.eq_orderOf.symm]
        · rw [← hζqK.eq_orderOf, ← haK.eq_orderOf]
          exact (Nat.coprime_primes hqp hℓp).mpr hℓq.symm
      obtain ⟨ι, hι⟩ := AUXaux_exists_emb k₀ (q * ℓ) _ hprim
      exact ⟨ι, by rw [hι]; simp only [Nat.cast_mul]⟩
