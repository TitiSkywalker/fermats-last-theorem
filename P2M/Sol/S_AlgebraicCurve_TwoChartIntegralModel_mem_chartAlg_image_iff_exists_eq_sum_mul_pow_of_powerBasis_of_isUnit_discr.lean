import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.Matrix.Charpoly.Disc
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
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
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Resultant.Basic
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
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
namespace P2MW.S_AlgebraicCurve_TwoChartIntegralModel_mem_chartAlg_image_iff_exists_eq_sum_mul_pow_of_powerBasis_of_isUnit_discr

set_option autoImplicit false

open Polynomial AlgebraicCurve AlgebraicCurve.TwoChartIntegralModel

universe u

open Algebra Polynomial Matrix

namespace W4R

open AlgebraicCurve.TwoChartIntegralModel

section clone
variable {A : Type u} [CommRing A] {K : Type u} [Field K] {L : Type u} [Field L]
  [Algebra A K] [Algebra K L] [Algebra A L] [IsScalarTower A K L]

theorem discr_smul_coord_mem_bot [FiniteDimensional K L] [Algebra.IsSeparable K L]
    (hcl : ∀ x : K, IsIntegral A x → x ∈ (⊥ : Subalgebra A K))
    {B : PowerBasis K L} (hint : IsIntegral A B.gen) {z : L} (hz : IsIntegral A z) (i : Fin B.dim) :
    discr K B.basis • (B.basis.equivFun z i) ∈ (⊥ : Subalgebra A K) := by
  classical
  have hinv : IsUnit (traceMatrix K B.basis).det := by
    simpa [← discr_def] using discr_isUnit_of_basis _ B.basis
  have H :
    (traceMatrix K B.basis).det • (traceMatrix K B.basis) *ᵥ (B.basis.equivFun z) =
      (traceMatrix K B.basis).det • fun i => trace K L (z * B.basis i) := by
    congr; exact traceMatrix_of_basis_mulVec _ _
  have cramer := mulVec_cramer (traceMatrix K B.basis) fun i => trace K L (z * B.basis i)
  rw [← H, ← mulVec_smul] at cramer
  replace cramer := congr_arg (mulVec (traceMatrix K B.basis)⁻¹) cramer
  rw [mulVec_mulVec, nonsing_inv_mul _ hinv, mulVec_mulVec, nonsing_inv_mul _ hinv, one_mulVec,
    one_mulVec] at cramer
  rw [discr_def, ← Pi.smul_apply, ← congr_fun cramer i, cramer_apply, det_apply]
  refine Subalgebra.sum_mem _ fun σ _ => Subalgebra.zsmul_mem _ (Subalgebra.prod_mem _ fun j _ => ?_) _
  by_cases hji : j = i
  · simp only [updateCol_apply, hji, PowerBasis.coe_basis]
    exact hcl _ (isIntegral_trace (hz.mul <| hint.pow _))
  · simp only [updateCol_apply, hji, PowerBasis.coe_basis]
    exact hcl _ (isIntegral_trace <| (hint.pow _).mul (hint.pow _))

end clone

theorem mem_bot_of_isIntegral_chartAlg (R : Type u) [CommRing R] (F : Type u) [Field F] [Algebra R F] (S : Set F)
    (x : F) (hx : IsIntegral (chartAlg R F S) x) : x ∈ (⊥ : Subalgebra (chartAlg R F S) F) := by
  letI : Algebra (Algebra.adjoin R S) (chartAlg R F S) := (Subalgebra.inclusion (adjoin_le_chartAlg R F S)).toRingHom.toAlgebra
  haveI : IsScalarTower (Algebra.adjoin R S) (chartAlg R F S) F := IsScalarTower.of_algebraMap_eq (fun y => rfl)
  haveI : Algebra.IsIntegral (Algebra.adjoin R S) (chartAlg R F S) := ⟨fun y =>
    (isIntegral_algHom_iff (IsScalarTower.toAlgHom (Algebra.adjoin R S) (chartAlg R F S) F) Subtype.val_injective).mp y.2⟩
  have : IsIntegral (Algebra.adjoin R S) x := isIntegral_trans x hx
  exact ⟨⟨x, this⟩, rfl⟩

end W4R

open AlgebraicCurve.TwoChartIntegralModel in

theorem solution
    (R : Type u) [CommRing R] (F : Type u) [Field F] [Algebra R F]
    (F' : Type u) [Field F'] [Algebra F F'] [Algebra R F'] [IsScalarTower R F F']
    [FiniteDimensional F F'] [Algebra.IsSeparable F F']
    (B : PowerBasis F F') (hgen : IsIntegral R B.gen)
    (hdisc : ∃ d : Rˣ, algebraMap R F (d : R) = Algebra.discr F (fun i : Fin B.dim => B.gen ^ (i : ℕ)))
    (S : Set F) :
    (∀ x : F', x ∈ chartAlg R F' (algebraMap F F' '' S) ↔
        ∃ b : Fin B.dim → ↥(chartAlg R F S), x = ∑ i, algebraMap F F' (b i : F) * B.gen ^ (i : ℕ)) ∧
    (∀ b b' : Fin B.dim → ↥(chartAlg R F S),
        (∑ i, algebraMap F F' (b i : F) * B.gen ^ (i : ℕ)) = ∑ i, algebraMap F F' (b' i : F) * B.gen ^ (i : ℕ) → b = b') := by
  classical
  obtain ⟨d, hd⟩ := hdisc
  have hdisc' : algebraMap R F (d : R) = Algebra.discr F B.basis := by rw [hd, PowerBasis.coe_basis]

  have hsum : ∀ c : Fin B.dim → F, (∑ i, algebraMap F F' (c i) * B.gen ^ (i : ℕ)) = ∑ i, c i • B.basis i := by
    intro c; refine Finset.sum_congr rfl fun i _ => ?_; rw [Algebra.smul_def, PowerBasis.coe_basis]

  have hmapS : ∀ y : F, y ∈ chartAlg R F S → algebraMap F F' y ∈ chartAlg R F' (algebraMap F F' '' S) := by
    intro y hy
    rw [mem_chartAlg_iff] at hy ⊢
    have hle : (Algebra.adjoin R S).map (IsScalarTower.toAlgHom R F F') ≤ Algebra.adjoin R (algebraMap F F' '' S) := by
      rw [AlgHom.map_adjoin]; rfl
    have h1 : IsIntegral ((Algebra.adjoin R S).map (IsScalarTower.toAlgHom R F F')) (algebraMap F F' y) :=
      hy.map_of_comp_eq (((IsScalarTower.toAlgHom R F F').subalgebraMap (Algebra.adjoin R S)).toRingHom)
        (algebraMap F F') (by ext; rfl)
    exact h1.map_of_comp_eq (Subalgebra.inclusion hle).toRingHom (RingHom.id F') (by ext; rfl)
  have hgen' : B.gen ∈ chartAlg R F' (algebraMap F F' '' S) := by
    rw [mem_chartAlg_iff]; exact hgen.tower_top
  refine ⟨fun x => ⟨fun hx => ?_, ?_⟩, ?_⟩
  ·
    rw [mem_chartAlg_iff] at hx

    have hRS : Algebra.adjoin R (algebraMap F F' '' S) ≤ (chartAlg R F' (algebraMap F F' '' S)).restrictScalars R := by
      rw [Algebra.adjoin_le_iff]; intro y hy; exact subset_chartAlg R F' _ hy
    have hxB : IsIntegral (chartAlg R F S) x := by

      have hle : Algebra.adjoin R (algebraMap F F' '' S) ≤ (⊥ : Subalgebra (chartAlg R F S) F').restrictScalars R := by
        rw [Algebra.adjoin_le_iff]
        rintro _ ⟨s, hs, rfl⟩
        rw [SetLike.mem_coe, Subalgebra.mem_restrictScalars, Algebra.mem_bot]
        exact ⟨⟨s, subset_chartAlg R F S hs⟩, (IsScalarTower.algebraMap_apply (chartAlg R F S) F F' _).symm⟩
      have h1 : IsIntegral ((⊥ : Subalgebra (chartAlg R F S) F').restrictScalars R) x :=
        hx.map_of_comp_eq (Subalgebra.inclusion hle).toRingHom (RingHom.id F') (by ext; rfl)
      have h2 : IsIntegral (⊥ : Subalgebra (chartAlg R F S) F') x := h1
      haveI : Algebra.IsIntegral (chartAlg R F S) (⊥ : Subalgebra (chartAlg R F S) F') :=
        ⟨fun y => by
          obtain ⟨r, hr⟩ := Algebra.mem_bot.mp y.2
          have hy : IsIntegral (chartAlg R F S) ((⊥ : Subalgebra (chartAlg R F S) F').val y) := by
            show IsIntegral (chartAlg R F S) (y : F')
            rw [← hr]; exact isIntegral_algebraMap
          exact (isIntegral_algHom_iff (⊥ : Subalgebra (chartAlg R F S) F').val Subtype.val_injective).mp hy⟩
      haveI : IsScalarTower (chartAlg R F S) (⊥ : Subalgebra (chartAlg R F S) F') F' := IsScalarTower.subalgebra' _ _ _ _
      exact isIntegral_trans x h2
    have hgenB : IsIntegral (chartAlg R F S) B.gen := hgen.tower_top
    refine ⟨fun i => ⟨B.basis.equivFun x i, ?_⟩, ?_⟩
    · have hmem := W4R.discr_smul_coord_mem_bot (W4R.mem_bot_of_isIntegral_chartAlg R F S) hgenB hxB i
      rw [← hdisc', Algebra.mem_bot] at hmem
      obtain ⟨r, hr⟩ := hmem

      have : B.basis.equivFun x i = algebraMap R F ((d⁻¹ : Rˣ) : R) * (r : F) := by
        have e : (r : F) = algebraMap R F (d : R) * B.basis.equivFun x i := by
          have := hr; rw [smul_eq_mul] at this; exact this
        rw [e, ← mul_assoc, ← map_mul, Units.inv_mul, map_one, one_mul]
      rw [this]
      exact Subalgebra.mul_mem _ (Subalgebra.algebraMap_mem _ _) r.2
    · rw [hsum]
      exact (B.basis.sum_equivFun x).symm
  ·
    rintro ⟨b, rfl⟩
    refine Subalgebra.sum_mem _ fun i _ => Subalgebra.mul_mem _ (hmapS _ (b i).2) (Subalgebra.pow_mem _ hgen' _)
  ·
    intro b b' h
    rw [hsum, hsum] at h
    have hc : (fun i => (b i : F)) = fun i => (b' i : F) := by
      have := B.basis.repr_sum_self (fun i => (b i : F))
      have h' := B.basis.repr_sum_self (fun i => (b' i : F))
      rw [h] at this
      exact (this.symm.trans h')
    funext i; exact Subtype.ext (congr_fun hc i)
