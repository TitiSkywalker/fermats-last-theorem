import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_PhiGen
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
namespace P2MW.S_ModularCurve_finrank_adjoin_eq_of_map_eq_prod_X_sub_C_qTwist_mul_X_sub_C

set_option autoImplicit false

open ModularCurve Polynomial

universe u

namespace KummerQ

variable {κ : Type u} [Field κ]

theorem qTwist_pow_succ (ζ : κˣ) (k : ℕ) (f : LaurentSeries κ) :
    qTwist (ζ ^ (k + 1)) f = qTwist ζ (qTwist (ζ ^ k) f) := by
  rw [qTwist_qTwist, pow_succ']

theorem qTwist_pow_eq_self_of {ζ : κˣ} {f : LaurentSeries κ} (h : qTwist ζ f = f) (k : ℕ) : qTwist (ζ ^ k) f = f := by
  induction k with
  | zero => rw [pow_zero, qTwist_one_apply]
  | succ k ih => rw [qTwist_pow_succ, ih, h]

theorem units_pow_eq_one {ℓ : ℕ} {ζ : κˣ} (hζ : IsPrimitiveRoot (ζ : κ) ℓ) : ζ ^ ℓ = 1 :=
  Units.ext (by rw [Units.val_pow_eq_pow_val, hζ.pow_eq_one, Units.val_one])

theorem qTwist_eq_self_of_pow {ℓ : ℕ} (hℓ : ℓ.Prime) {ζ : κˣ} (hζ : IsPrimitiveRoot (ζ : κ) ℓ) {x : LaurentSeries κ}
    {e : ℕ} (he : ¬ ℓ ∣ e) (h : qTwist (ζ ^ e) x = x) : qTwist ζ x = x := by
  have hcop : Nat.Coprime e ℓ := Nat.Coprime.symm ((Nat.Prime.coprime_iff_not_dvd hℓ).mpr he)
  obtain ⟨a, -, ha⟩ := Nat.exists_mul_mod_eq_one_of_coprime hcop hℓ.one_lt
  have hζ1 : (ζ ^ e) ^ a = ζ := by
    rw [← pow_mul]
    conv_lhs => rw [← Nat.mod_add_div (e * a) ℓ]
    rw [pow_add, pow_mul, units_pow_eq_one hζ, one_pow, mul_one, ha, pow_one]
  rw [← hζ1]
  exact qTwist_pow_eq_self_of h a

theorem qTwist_pow_injOn {ℓ : ℕ} (hℓ : ℓ.Prime) {ζ : κˣ} (hζ : IsPrimitiveRoot (ζ : κ) ℓ) {x : LaurentSeries κ}
    (hx : qTwist ζ x ≠ x) : Set.InjOn (fun k : ℕ => qTwist (ζ ^ k) x) (Finset.range ℓ : Set ℕ) := by
  intro k₁ hk₁ k₂ hk₂ h
  rw [Finset.coe_range, Set.mem_Iio] at hk₁ hk₂
  simp only at h
  by_contra hne
  wlog hlt : k₁ < k₂ generalizing k₁ k₂
  · exact this hk₂ hk₁ h.symm (fun e => hne e.symm) (by omega)
  apply hx
  refine qTwist_eq_self_of_pow hℓ hζ (e := k₂ - k₁) (fun hd => ?_) ?_
  · have := Nat.le_of_dvd (by omega) hd; omega
  · apply qTwist_injective (ζ ^ k₁)
    rw [qTwist_qTwist, ← pow_add, Nat.add_sub_cancel' hlt.le]
    exact h.symm

end KummerQ

open KummerQ in
theorem solution
    (κ : Type u) [Field κ] (ℓ : ℕ) [Fact ℓ.Prime] (ζ : κˣ) (hζ : IsPrimitiveRoot (ζ : κ) ℓ)
    (F : IntermediateField κ (LaurentSeries κ))
    (hF : ∀ f : LaurentSeries κ, f ∈ F → ModularCurve.qTwist ζ f = f)
    (x r : LaurentSeries κ) (hx : ModularCurve.qTwist ζ x ≠ x)
    (P : Polynomial ↥F)
    (hP : P.map (algebraMap ↥F (LaurentSeries κ)) =
      (∏ k ∈ Finset.range ℓ, (Polynomial.X - Polynomial.C (ModularCurve.qTwist (ζ ^ k) x))) *
        (Polynomial.X - Polynomial.C r)) :
    (r ∉ F → Module.finrank ↥F ↥(IntermediateField.adjoin ↥F ({x} : Set (LaurentSeries κ))) = ℓ + 1) ∧
    (r ∈ F → Module.finrank ↥F ↥(IntermediateField.adjoin ↥F ({x} : Set (LaurentSeries κ))) = ℓ) := by
  classical
  have hℓ : ℓ.Prime := Fact.out
  set ι : ↥F →+* LaurentSeries κ := algebraMap ↥F (LaurentSeries κ) with hι
  have hιinj : Function.Injective ι := (algebraMap ↥F (LaurentSeries κ)).injective
  have hιapp : ∀ f : ↥F, ι f = (f : LaurentSeries κ) := fun f => rfl

  have hFk : ∀ (k : ℕ) (f : ↥F), qTwist (ζ ^ k) (f : LaurentSeries κ) = f := fun k f =>
    qTwist_pow_eq_self_of (hF f f.2) k
  let σ : ℕ → (LaurentSeries κ →ₐ[↥F] LaurentSeries κ) := fun k =>
    { qTwist (ζ ^ k) with commutes' := fun f => hFk k f }
  have hσ : ∀ (k : ℕ) (y : LaurentSeries κ), σ k y = qTwist (ζ ^ k) y := fun k y => rfl

  set PP : Polynomial (LaurentSeries κ) := ∏ k ∈ Finset.range ℓ, (X - C (qTwist (ζ ^ k) x)) with hPP
  have hPPmonic : PP.Monic := monic_prod_X_sub_C _ _
  have hPPdeg : PP.natDegree = ℓ := by
    rw [hPP, natDegree_prod_of_monic _ _ fun k _ => monic_X_sub_C _]
    simp
  have hPP0 : PP ≠ 0 := hPPmonic.ne_zero
  have hPmap0 : P.map ι ≠ 0 := by rw [hP]; exact mul_ne_zero hPP0 (X_sub_C_ne_zero r)
  have hP0 : P ≠ 0 := fun h => hPmap0 (by rw [h, Polynomial.map_zero])
  have hPdeg : P.natDegree = ℓ + 1 := by
    rw [← natDegree_map_eq_of_injective hιinj, hP, natDegree_mul hPP0 (X_sub_C_ne_zero r), hPPdeg, natDegree_X_sub_C]

  have hx0 : eval x (P.map ι) = 0 := by
    rw [hP, eval_mul, eval_prod]
    apply mul_eq_zero_of_left
    apply Finset.prod_eq_zero (Finset.mem_range.mpr hℓ.pos)
    rw [pow_zero, qTwist_one_apply, eval_sub, eval_X, eval_C, sub_self]
  have haeval : aeval x P = 0 := by rwa [aeval_def, ← eval_map]
  have hint : IsIntegral (↥F) x := (show IsAlgebraic (↥F) x from ⟨P, hP0, haeval⟩).isIntegral

  set m := minpoly (↥F) x with hm
  have hmdvd : m ∣ P := minpoly.dvd (↥F) x haeval
  have hm0 : m ≠ 0 := minpoly.ne_zero hint
  have hmmap0 : m.map ι ≠ 0 := (Polynomial.map_ne_zero_iff hιinj).mpr hm0
  have hfin : Module.finrank ↥F ↥(IntermediateField.adjoin ↥F ({x} : Set (LaurentSeries κ))) = m.natDegree :=
    IntermediateField.adjoin.finrank hint

  have hroots : ∀ k : ℕ, qTwist (ζ ^ k) x ∈ (m.map ι).roots := by
    intro k
    rw [mem_roots hmmap0, IsRoot.def, eval_map, ← aeval_def, ← hσ k x, aeval_algHom_apply, minpoly.aeval, map_zero]
  set Z : Finset (LaurentSeries κ) := (Finset.range ℓ).image fun k => qTwist (ζ ^ k) x with hZ
  have hZcard : Z.card = ℓ := by
    rw [hZ, Finset.card_image_of_injOn (qTwist_pow_injOn hℓ hζ hx), Finset.card_range]
  have hZsub : Z.val ⊆ (m.map ι).roots := by
    intro z hz
    rw [Finset.mem_val, hZ, Finset.mem_image] at hz
    obtain ⟨k, -, rfl⟩ := hz
    exact hroots k
  have hlow : ℓ ≤ m.natDegree := by
    have h := card_le_degree_of_subset_roots hZsub
    rwa [hZcard, natDegree_map_eq_of_injective hιinj] at h
  have hupp : m.natDegree ≤ ℓ + 1 := hPdeg ▸ natDegree_le_of_dvd hmdvd hP0

  have hPPeq : PP = (Z.val.map fun a => X - C a).prod := by
    rw [hZ, Finset.image_val_of_injOn (qTwist_pow_injOn hℓ hζ hx), Multiset.map_map, Function.comp_def,
      hPP, Finset.prod_eq_multiset_prod]
  have hPPdvd : PP ∣ m.map ι := by
    rw [hPPeq, Multiset.prod_X_sub_C_dvd_iff_le_roots hmmap0]
    exact (Multiset.le_iff_subset Z.nodup).mpr hZsub
  refine ⟨fun hr => ?_, fun hr => ?_⟩
  ·
    rw [hfin]
    by_contra hne
    have hdeg : m.natDegree = ℓ := by omega
    have hmeq : m.map ι = PP :=
      eq_of_monic_of_dvd_of_natDegree_le hPPmonic ((minpoly.monic hint).map ι) hPPdvd
        (by rw [natDegree_map_eq_of_injective hιinj, hdeg, hPPdeg])
    obtain ⟨Q, hQ⟩ := hmdvd
    have h1 : m.map ι * Q.map ι = PP * (X - C r) := by
      rw [← Polynomial.map_mul, ← hQ, hP]
    rw [hmeq] at h1
    have hQr : Q.map ι = X - C r := mul_left_cancel₀ hPP0 h1
    apply hr
    have h2 : ι (-(Q.coeff 0)) = r := by
      have := congrArg (fun p : Polynomial (LaurentSeries κ) => p.coeff 0) hQr
      simp only [coeff_map, coeff_sub, coeff_X_zero, coeff_C_zero, zero_sub] at this
      rw [map_neg, this, neg_neg]
    rw [← h2, hιapp]
    exact (-(Q.coeff 0)).2
  ·
    rw [hfin]
    set r' : ↥F := ⟨r, hr⟩ with hr'
    have hroot : P.IsRoot r' := by
      apply hιinj
      rw [map_zero, ← eval₂_hom, ← eval_map, hP, eval_mul, eval_sub, eval_X, eval_C, hιapp, sub_self, mul_zero]
    have hPfac : (X - C r') * (P /ₘ (X - C r')) = P := mul_divByMonic_eq_iff_isRoot.mpr hroot
    have hxr : x ≠ r := fun h => hx (by rw [h, hF r hr])
    have hQ : aeval x (P /ₘ (X - C r')) = 0 := by
      have h := haeval
      rw [← hPfac, map_mul, map_sub, aeval_X, aeval_C, hιapp] at h
      exact (mul_eq_zero.mp h).resolve_left (sub_ne_zero.mpr hxr)
    have hQ0 : P /ₘ (X - C r') ≠ 0 := fun h => hP0 (by rw [← hPfac, h, mul_zero])
    have hQdeg : (P /ₘ (X - C r')).natDegree = ℓ := by
      have h := congrArg natDegree hPfac
      rw [natDegree_mul (X_sub_C_ne_zero r') hQ0, natDegree_X_sub_C, hPdeg] at h
      omega
    have h5 : m.natDegree ≤ (P /ₘ (X - C r')).natDegree := natDegree_le_of_dvd (minpoly.dvd (↥F) x hQ) hQ0
    omega
