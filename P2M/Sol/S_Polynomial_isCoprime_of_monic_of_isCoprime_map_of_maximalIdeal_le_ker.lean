import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Polynomial_isCoprime_of_monic_of_isCoprime_map_of_maximalIdeal_le_ker
set_option autoImplicit false

p2m_open_scoped "Polynomial P2MW.S_Polynomial_isCoprime_of_monic_of_isCoprime_map_of_maximalIdeal_le_ker.Polynomial"

namespace Ws31
namespace N5

private theorem isCoprime_of_monic_of_isCoprime_map_residue
    {R : Type*} [CommRing R] [IsLocalRing R]
    (f g : R[X]) (hf : f.Monic)
    (h : IsCoprime (f.map (IsLocalRing.residue R)) (g.map (IsLocalRing.residue R))) :
    IsCoprime f g := by
  classical

  obtain ⟨A, B, hAB⟩ := h
  obtain ⟨a, rfl⟩ := Polynomial.map_surjective (IsLocalRing.residue R) Ideal.Quotient.mk_surjective A
  obtain ⟨b, rfl⟩ := Polynomial.map_surjective (IsLocalRing.residue R) Ideal.Quotient.mk_surjective B
  set e : R[X] := a * f + b * g - 1 with he
  have hecoeff : ∀ i, e.coeff i ∈ IsLocalRing.maximalIdeal R := by
    intro i
    have h0 : e.map (IsLocalRing.residue R) = 0 := by
      simp only [he, Polynomial.map_sub, Polynomial.map_add, Polynomial.map_mul, Polynomial.map_one, hAB, sub_self]
    have := congrArg (fun p => p.coeff i) h0
    simpa [Polynomial.coeff_map, IsLocalRing.residue_eq_zero_iff] using this
  have hemem : e ∈ (IsLocalRing.maximalIdeal R).map (Polynomial.C : R →+* R[X]) :=
    Ideal.mem_map_C_iff.mpr hecoeff

  let S := AdjoinRoot f
  haveI : Module.Finite R S := (AdjoinRoot.powerBasis' hf).finite
  let N : Submodule R S := (Ideal.span {AdjoinRoot.mk f g}).restrictScalars R
  have hkey : (⊤ : Submodule R S) ≤ N ⊔ (IsLocalRing.maximalIdeal R) • ⊤ := by
    intro s _
    have h1 : (1 : S) = AdjoinRoot.mk f b * AdjoinRoot.mk f g - AdjoinRoot.mk f e := by
      have : AdjoinRoot.mk f (a * f + b * g - e) = 1 := by
        simp [he]
      rw [← this]
      simp [map_sub, map_add, map_mul, AdjoinRoot.mk_self]
    have hs : s = s * AdjoinRoot.mk f b * AdjoinRoot.mk f g - s * AdjoinRoot.mk f e := by
      calc s = s * 1 := (mul_one s).symm
        _ = _ := by rw [h1]; ring
    rw [hs]
    refine Submodule.sub_mem _ ?_ ?_
    · exact Submodule.mem_sup_left (Ideal.mul_mem_left _ _ (Ideal.subset_span rfl))
    · refine Submodule.mem_sup_right ?_
      rw [Ideal.smul_top_eq_map]
      change s * AdjoinRoot.mk f e ∈ (IsLocalRing.maximalIdeal R).map (algebraMap R S)
      refine Ideal.mul_mem_left _ _ ?_
      have : (IsLocalRing.maximalIdeal R).map (algebraMap R S) =
          ((IsLocalRing.maximalIdeal R).map (Polynomial.C : R →+* R[X])).map (AdjoinRoot.mk f) := by
        rw [Ideal.map_map]; rfl
      rw [this]
      exact Ideal.mem_map_of_mem _ hemem
  have htop : (⊤ : Submodule R S) ≤ N :=
    Submodule.le_of_le_smul_of_le_jacobson_bot Module.Finite.fg_top
      (IsLocalRing.maximalIdeal_le_jacobson ⊥) hkey

  have h1N : (1 : S) ∈ Ideal.span {AdjoinRoot.mk f g} := htop Submodule.mem_top
  obtain ⟨c, hc⟩ := Ideal.mem_span_singleton'.mp h1N
  obtain ⟨c', rfl⟩ := AdjoinRoot.mk_surjective c
  have : AdjoinRoot.mk f (c' * g - 1) = 0 := by simp [map_sub, map_mul, hc]
  rw [AdjoinRoot.mk_eq_zero] at this
  obtain ⟨d, hd⟩ := this
  refine ⟨-d, c', ?_⟩
  linear_combination hd

end Ws31.N5

namespace Polynomial p2m_export "Polynomial" "C X coeff_map coeff map_surjective factor map_map map Monic comp algebra module mod ext isCoprime_map ring lifts" end Polynomial
p2m_open_scoped "Polynomial" in

private theorem Polynomial.isCoprime_of_monic_of_isCoprime_map_of_maximalIdeal_le_ker
    {R k : Type*} [CommRing R] [IsLocalRing R] [Field k] (φ : R →+* k)
    (hφ : IsLocalRing.maximalIdeal R ≤ RingHom.ker φ)
    (f g : R[X]) (hf : f.Monic) (h : IsCoprime (f.map φ) (g.map φ)) :
    IsCoprime f g := by
  classical

  let ι : IsLocalRing.ResidueField R →+* k :=
    Ideal.Quotient.lift (IsLocalRing.maximalIdeal R) φ (fun a ha => hφ ha)
  have hφι : φ = ι.comp (IsLocalRing.residue R) := by
    ext a; rfl
  rw [hφι, ← Polynomial.map_map, ← Polynomial.map_map, Polynomial.isCoprime_map] at h
  exact Ws31.N5.isCoprime_of_monic_of_isCoprime_map_residue f g hf h

theorem solution
    {R k : Type*} [CommRing R] [IsLocalRing R] [Field k] (φ : R →+* k)
    (hφ : IsLocalRing.maximalIdeal R ≤ RingHom.ker φ)
    (f g : R[X]) (hf : f.Monic) (h : IsCoprime (f.map φ) (g.map φ)) :
    IsCoprime f g :=
  Polynomial.isCoprime_of_monic_of_isCoprime_map_of_maximalIdeal_le_ker φ hφ f g hf h

end S_Polynomial_isCoprime_of_monic_of_isCoprime_map_of_maximalIdeal_le_ker
end P2MW

-- merged from Theorems/Thm_Polynomial_isCoprime_of_monic_of_isCoprime_map_of_maximalIdeal_le_ker.lean
section
set_option autoImplicit false

open scoped Polynomial

theorem Polynomial.isCoprime_of_monic_of_isCoprime_map_of_maximalIdeal_le_ker
    {R k : Type*} [CommRing R] [IsLocalRing R] [Field k] (φ : R →+* k)
    (hφ : IsLocalRing.maximalIdeal R ≤ RingHom.ker φ)
    (f g : R[X]) (hf : f.Monic) (h : IsCoprime (f.map φ) (g.map φ)) :
    IsCoprime f g := by p2m_exact_reverting @_root_.P2MW.S_Polynomial_isCoprime_of_monic_of_isCoprime_map_of_maximalIdeal_le_ker.solution

end
