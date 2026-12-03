import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Spectrum.Prime.IsOpenComapC
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_exists_faithfullyFlat_finitePresentation_forall_pow_eq

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    {R : Type u} [CommRing R] (m : ℕ) (hm : 0 < m) {ι : Type} [Finite ι] (u : ι → Rˣ) :
    ∃ (R' : Type u) (_ : CommRing R') (_ : Algebra R R'),
      Module.FaithfullyFlat R R' ∧ Algebra.FinitePresentation R R' ∧
      ∃ v : ι → R'ˣ, ∀ i, (v i : R') ^ m = algebraMap R R' (u i) := by
  classical
  rcases subsingleton_or_nontrivial R with hR | hR
  · exact ⟨R, inferInstance, inferInstance, Module.FaithfullyFlat.self R, Algebra.FinitePresentation.self R,
      fun _ => 1, fun i => Subsingleton.elim _ _⟩

  suffices h : ∀ (α : Type) [Finite α] (w : α → Rˣ), ∃ (R' : Type u) (_ : CommRing R') (_ : Algebra R R'),
      Nontrivial R' ∧ Module.FaithfullyFlat R R' ∧ Algebra.FinitePresentation R R' ∧
      ∃ v : α → R'ˣ, ∀ i, (v i : R') ^ m = algebraMap R R' (w i) by
    obtain ⟨R', _, _, -, hff, hfp, v, hv⟩ := h ι u
    exact ⟨R', _, _, hff, hfp, v, hv⟩
  intro α hα
  refine @Finite.induction_empty_option
    (fun α => ∀ w : α → Rˣ, ∃ (R' : Type u) (_ : CommRing R') (_ : Algebra R R'),
      Nontrivial R' ∧ Module.FaithfullyFlat R R' ∧ Algebra.FinitePresentation R R' ∧
      ∃ v : α → R'ˣ, ∀ i, (v i : R') ^ m = algebraMap R R' (w i)) ?_ ?_ ?_ α hα
  · intro α β e h w
    obtain ⟨R', _, _, hnt, hff, hfp, v, hv⟩ := h (w ∘ e)
    exact ⟨R', _, _, hnt, hff, hfp, fun b => v (e.symm b), fun b => by
      simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hv (e.symm b)⟩
  · intro w
    exact ⟨R, inferInstance, inferInstance, hR, Module.FaithfullyFlat.self R, Algebra.FinitePresentation.self R,
      fun i => i.elim, fun i => i.elim⟩
  · intro α _ ih w
    obtain ⟨R₁, _, _, hnt, hff, hfp, v, hv⟩ := ih (fun a => w (some a))
    haveI := hnt; haveI := hff; haveI := hfp
    let a : R₁ := algebraMap R R₁ (w none)
    let f : Polynomial R₁ := Polynomial.X ^ m - Polynomial.C a
    have hf : f.Monic := Polynomial.monic_X_pow_sub_C a hm.ne'
    have hdeg : f.natDegree = m := Polynomial.natDegree_X_pow_sub_C
    let pb := AdjoinRoot.powerBasis' hf
    haveI : Module.Free R₁ (AdjoinRoot f) := .of_basis pb.basis
    haveI : Module.Finite R₁ (AdjoinRoot f) := .of_basis pb.basis
    haveI : Nontrivial (AdjoinRoot f) := by
      have hdim : pb.dim = m := by rw [AdjoinRoot.powerBasis'_dim, hdeg]
      exact nontrivial_of_ne (pb.basis ⟨0, by omega⟩) 0 (pb.basis.ne_zero _)
    haveI : Module.FaithfullyFlat R₁ (AdjoinRoot f) := inferInstance
    haveI : Algebra.FinitePresentation R₁ (AdjoinRoot f) := inferInstance
    have hroot : (AdjoinRoot.root f) ^ m = algebraMap R (AdjoinRoot f) (w none) := by
      have h0 := AdjoinRoot.eval₂_root f
      simp only [f, Polynomial.eval₂_sub, Polynomial.eval₂_X_pow, Polynomial.eval₂_C, sub_eq_zero] at h0
      rw [h0, IsScalarTower.algebraMap_apply R R₁ (AdjoinRoot f), AdjoinRoot.algebraMap_eq]
    have hunit : IsUnit (AdjoinRoot.root f) := by
      rw [← isUnit_pow_iff hm.ne', hroot]
      exact (w none).isUnit.map _
    refine ⟨AdjoinRoot f, inferInstance, inferInstance, inferInstance, Module.FaithfullyFlat.trans R R₁ _,
      Algebra.FinitePresentation.trans R R₁ _,
      fun o => o.elim hunit.unit (fun b => (v b).map (algebraMap R₁ (AdjoinRoot f)).toMonoidHom), fun o => ?_⟩
    cases o with
    | none =>
        show (hunit.unit : AdjoinRoot f) ^ m = _
        rw [IsUnit.unit_spec, hroot]
    | some b =>
        show (algebraMap R₁ (AdjoinRoot f) (v b : R₁)) ^ m = _
        rw [← map_pow, hv b, ← IsScalarTower.algebraMap_apply]

end S_Algebra_exists_faithfullyFlat_finitePresentation_forall_pow_eq
end P2MW

-- merged from Theorems/Thm_Algebra_exists_faithfullyFlat_finitePresentation_forall_pow_eq.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem Algebra.exists_faithfullyFlat_finitePresentation_forall_pow_eq
    {R : Type u} [CommRing R] (m : ℕ) (hm : 0 < m) {ι : Type} [Finite ι] (u : ι → Rˣ) :
    ∃ (R' : Type u) (_ : CommRing R') (_ : Algebra R R'),
      Module.FaithfullyFlat R R' ∧ Algebra.FinitePresentation R R' ∧
      ∃ v : ι → R'ˣ, ∀ i, (v i : R') ^ m = algebraMap R R' (u i) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_exists_faithfullyFlat_finitePresentation_forall_pow_eq.solution

end
