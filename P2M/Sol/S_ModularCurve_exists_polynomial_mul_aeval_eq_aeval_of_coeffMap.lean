import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_LaurentCoeff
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
namespace P2MW.S_ModularCurve_exists_polynomial_mul_aeval_eq_aeval_of_coeffMap
set_option autoImplicit false
set_option linter.unusedSectionVars false

open ModularCurve Polynomial

namespace QDescent

variable {K₀ k : Type*} [Field K₀] [Field k] (ι : K₀ →+* k)

theorem linearIndependent_coeffMap {I : Type*} [Fintype I] (v : I → LaurentSeries K₀) (hv : LinearIndependent K₀ v) :
    LinearIndependent k (fun i => coeffMap ι (v i)) := by
  classical
  letI : Algebra K₀ k := ι.toAlgebra
  rw [Fintype.linearIndependent_iff]
  intro c hc i₀
  let B := Module.Free.chooseBasis K₀ k
  suffices h : ∀ l, B.repr (c i₀) l = 0 by
    have : B.repr (c i₀) = 0 := Finsupp.ext h
    simpa using this
  intro l
  have hrel : ∑ i, (B.repr (c i) l) • v i = 0 := by
    ext n
    have hn := congrArg (fun f : LaurentSeries k => B.repr (f.coeff n) l) hc
    simp only [HahnSeries.coeff_sum, HahnSeries.coeff_smul, coeffMap_coeff, smul_eq_mul, map_sum,
      HahnSeries.coeff_zero, map_zero, Finsupp.coe_zero, Pi.zero_apply, Finsupp.coe_finset_sum,
      Finset.sum_apply] at hn
    rw [HahnSeries.coeff_sum]
    simp only [HahnSeries.coeff_smul, smul_eq_mul, HahnSeries.coeff_zero]
    rw [← hn]
    refine Finset.sum_congr rfl fun i _ => ?_
    have : c i * ι ((v i).coeff n) = ((v i).coeff n) • c i := by
      rw [Algebra.smul_def, mul_comm]; rfl
    rw [this, map_smul, Finsupp.smul_apply, smul_eq_mul, mul_comm]
  exact (Fintype.linearIndependent_iff.mp hv) (fun i => B.repr (c i) l) hrel i₀

theorem exists_rel_of_rel_coeffMap {I : Type*} [Fintype I] (v : I → LaurentSeries K₀) (c : I → k)
    (hc : ∑ i, c i • coeffMap ι (v i) = 0) (hc0 : c ≠ 0) :
    ∃ d : I → K₀, d ≠ 0 ∧ ∑ i, d i • v i = 0 := by
  classical
  by_contra h
  push Not at h
  have hv : LinearIndependent K₀ v := by
    rw [Fintype.linearIndependent_iff]
    intro d hd
    by_contra hne
    push Not at hne
    obtain ⟨i, hi⟩ := hne
    exact (h d (fun h0 => hi (by rw [h0]; rfl))) hd
  have := (Fintype.linearIndependent_iff.mp (linearIndependent_coeffMap ι v hv)) c hc
  exact hc0 (funext this)

theorem coeff_sum_monomial {R : Type*} [Semiring R] (n : ℕ) (e : Fin (n + 1) → R) (j : Fin (n + 1)) :
    (∑ i : Fin (n + 1), monomial (i : ℕ) (e i)).coeff (j : ℕ) = e j := by
  rw [finsetSum_coeff, Finset.sum_eq_single j]
  · rw [coeff_monomial, if_pos rfl]
  · intro i _ hij
    rw [coeff_monomial, if_neg (fun h => hij (Fin.ext h))]
  · intro h; exact absurd (Finset.mem_univ j) h

variable {K : Type*} [Field K] in
theorem aeval_eq_sum_single (x : LaurentSeries K) (P : Polynomial K) {n : ℕ} (hn : P.natDegree < n + 1) :
    aeval x P = ∑ i : Fin (n + 1), HahnSeries.C (P.coeff i) * x ^ (i : ℕ) := by
  rw [aeval_def, eval₂_eq_sum_range' _ hn, Finset.sum_range]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [algebraMap_laurentSeries_eq_single, ← HahnSeries.C_apply]

variable {K : Type*} [Field K] in
theorem aeval_sum_monomial (n : ℕ) (e : Fin (n + 1) → K) (x : LaurentSeries K) :
    aeval x (∑ i : Fin (n + 1), monomial (i : ℕ) (e i)) = ∑ i : Fin (n + 1), HahnSeries.C (e i) * x ^ (i : ℕ) := by
  rw [map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [aeval_monomial, algebraMap_laurentSeries_eq_single, ← HahnSeries.C_apply]

variable {K : Type*} [Field K] in
theorem smul_eq_single_mul (a : K) (x : LaurentSeries K) : a • x = HahnSeries.C a * x := by
  rw [← HahnSeries.C_mul_eq_smul]

theorem exists_polynomial_mul_aeval_eq_aeval (t r : LaurentSeries K₀) (ht : Transcendental K₀ t)
    (hr : ∃ P Q : Polynomial k, aeval (coeffMap ι t) Q ≠ 0 ∧
      coeffMap ι r * aeval (coeffMap ι t) Q = aeval (coeffMap ι t) P) :
    ∃ P Q : Polynomial K₀, Q ≠ 0 ∧ r * aeval t Q = aeval t P := by
  classical
  obtain ⟨P, Q, hQ, hPQ⟩ := hr
  have hQ0 : Q ≠ 0 := by rintro rfl; simp at hQ
  set n : ℕ := max P.natDegree Q.natDegree with hn
  set t' := coeffMap ι t with ht'
  set r' := coeffMap ι r with hr'
  let v : Fin (n + 1) ⊕ Fin (n + 1) → LaurentSeries K₀ :=
    fun s => Sum.elim (fun i : Fin (n + 1) => r * t ^ (i : ℕ)) (fun i : Fin (n + 1) => t ^ (i : ℕ)) s
  let c : Fin (n + 1) ⊕ Fin (n + 1) → k :=
    fun s => Sum.elim (fun i : Fin (n + 1) => Q.coeff i) (fun i : Fin (n + 1) => -P.coeff i) s
  have hP' := aeval_eq_sum_single t' P (show P.natDegree < n + 1 by omega)
  have hQ' := aeval_eq_sum_single t' Q (show Q.natDegree < n + 1 by omega)
  have hc : ∑ s, c s • coeffMap ι (v s) = 0 := by
    simp only [smul_eq_single_mul]
    rw [Fintype.sum_sum_type]
    simp only [v, c, Sum.elim_inl, Sum.elim_inr, map_mul, map_pow]
    rw [← ht', ← hr']
    have h1 : ∑ i : Fin (n + 1), HahnSeries.C (Q.coeff ↑i) * (r' * t' ^ (i : ℕ)) = r' * aeval t' Q := by
      rw [hQ', Finset.mul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      ring
    have h2 : ∑ i : Fin (n + 1), HahnSeries.C (-P.coeff ↑i) * t' ^ (i : ℕ) = -aeval t' P := by
      rw [hP', ← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [map_neg]; ring
    rw [h1, h2, hPQ, add_neg_cancel]
  have hc0 : c ≠ 0 := by
    intro h0
    have hlead : Q.coeff Q.natDegree ≠ 0 := by
      rw [coeff_natDegree]; exact leadingCoeff_ne_zero.mpr hQ0
    have := congrFun h0 (Sum.inl ⟨Q.natDegree, by omega⟩)
    simp only [c, Sum.elim_inl, Pi.zero_apply] at this
    exact hlead this
  obtain ⟨d, hd0, hd⟩ := exists_rel_of_rel_coeffMap ι v c hc hc0
  let Qb : Polynomial K₀ := ∑ i : Fin (n + 1), monomial (i : ℕ) (d (Sum.inl i))
  let Pb : Polynomial K₀ := ∑ i : Fin (n + 1), monomial (i : ℕ) (-d (Sum.inr i))
  have hrel : r * aeval t Qb = aeval t Pb := by
    simp only [smul_eq_single_mul] at hd
    rw [Fintype.sum_sum_type] at hd
    simp only [v, Sum.elim_inl, Sum.elim_inr] at hd
    rw [aeval_sum_monomial, aeval_sum_monomial, Finset.mul_sum]
    have h2 : ∑ i : Fin (n + 1), HahnSeries.C (-d (Sum.inr i)) * t ^ (i : ℕ)
        = -∑ i : Fin (n + 1), HahnSeries.C (d (Sum.inr i)) * t ^ (i : ℕ) := by
      rw [← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [map_neg]; ring
    rw [h2, eq_neg_iff_add_eq_zero, ← hd]
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    ring
  refine ⟨Pb, Qb, ?_, hrel⟩
  intro hQb
  have hPb : aeval t Pb = 0 := by rw [← hrel, hQb, map_zero, mul_zero]
  have hPb0 : Pb ≠ 0 := by
    intro hPb0
    apply hd0
    funext s
    rcases s with i | i
    · have := congrArg (fun P : Polynomial K₀ => P.coeff (i : ℕ)) hQb
      simp only [Qb, coeff_sum_monomial, coeff_zero] at this
      exact this
    · have := congrArg (fun P : Polynomial K₀ => P.coeff (i : ℕ)) hPb0
      simp only [Pb, coeff_sum_monomial, coeff_zero, neg_eq_zero] at this
      exact this
  exact ht ⟨Pb, hPb0, hPb⟩

end QDescent

theorem solution
    {K₀ k : Type*} [Field K₀] [Field k] (ι : K₀ →+* k)
    (t r : LaurentSeries K₀) (ht : Transcendental K₀ t)
    (hr : ∃ P Q : Polynomial k, Polynomial.aeval (coeffMap ι t) Q ≠ 0 ∧
      coeffMap ι r * Polynomial.aeval (coeffMap ι t) Q = Polynomial.aeval (coeffMap ι t) P) :
    ∃ P Q : Polynomial K₀, Q ≠ 0 ∧ r * Polynomial.aeval t Q = Polynomial.aeval t P :=
  QDescent.exists_polynomial_mul_aeval_eq_aeval ι t r ht hr
