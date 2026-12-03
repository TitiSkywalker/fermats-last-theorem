import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.FintypeCat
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IntermediateField_exists_algHom_adjoin_pair_of_transcendental_of_minpoly_eq_map
set_option autoImplicit false

p2m_open "Polynomial IntermediateField P2MW.S_IntermediateField_exists_algHom_adjoin_pair_of_transcendental_of_minpoly_eq_map.IntermediateField"

namespace MinpolyOfConjugates

end MinpolyOfConjugates

namespace IntermediateField p2m_export "IntermediateField" "toAlgebra val AdjoinSimple.gen algHomAdjoinIntegralEquiv_symm_apply_gen ext algHomAdjoinIntegralEquiv equivOfEq adjoin.finrank adjoin adjoin_simple_adjoin_simple map_map restrictScalars mem_adjoin_simple_self subset_adjoin map" end IntermediateField
theorem solution
    {L F A : Type*} [Field L] [Field F] [Field A] [Algebra L F] [Algebra L A]
    (x y : F) (hx : Transcendental L x) (P : Polynomial (Polynomial ℤ)) (hP : P.Monic)
    (hmin : minpoly (↥(IntermediateField.adjoin L ({x} : Set F))) y =
      P.map (Polynomial.eval₂RingHom (Int.castRingHom (↥(IntermediateField.adjoin L ({x} : Set F))))
        ⟨x, IntermediateField.mem_adjoin_simple_self L x⟩))
    (c z : A) (hc : Transcendental L c)
    (hz : (P.map (Polynomial.eval₂RingHom (Int.castRingHom A) c)).IsRoot z) :
    ∃ ψ : ↥(IntermediateField.adjoin L ({x, y} : Set F)) →ₐ[L] A,
      ψ ⟨x, IntermediateField.subset_adjoin L _ (Set.mem_insert x {y})⟩ = c ∧
      ψ ⟨y, IntermediateField.subset_adjoin L _ (Set.mem_insert_of_mem x rfl)⟩ = z := by
  set K := IntermediateField.adjoin L ({x} : Set F) with hK
  set xK : K := ⟨x, IntermediateField.mem_adjoin_simple_self L x⟩

  let φ₀ : K →ₐ[L] A :=
    ((IntermediateField.adjoin L ({c} : Set A)).val.comp (RatFunc.algEquivOfTranscendental c hc).toAlgHom).comp
      (RatFunc.algEquivOfTranscendental x hx).symm.toAlgHom
  have hφ₀x : φ₀ xK = c := by
    have h1 : (RatFunc.algEquivOfTranscendental x hx).symm xK = RatFunc.X :=
      RatFunc.algEquivOfTranscendental_symm_gen x hx
    show (IntermediateField.adjoin L ({c} : Set A)).val ((RatFunc.algEquivOfTranscendental c hc)
      ((RatFunc.algEquivOfTranscendental x hx).symm xK)) = c
    rw [h1]
    exact RatFunc.algEquivOfTranscendental_X c hc
  letI : Algebra K A := φ₀.toRingHom.toAlgebra
  have hamap : ∀ t, algebraMap K A t = φ₀ t := fun _ => rfl
  haveI : IsScalarTower L K A := IsScalarTower.of_algebraMap_eq' (by ext t; exact (φ₀.commutes t).symm)
  have hmonicK : (P.map (Polynomial.eval₂RingHom (Int.castRingHom K) xK)).Monic := hP.map _
  have hint : IsIntegral K y := by
    rw [← minpoly.ne_zero_iff, hmin]; exact hmonicK.ne_zero
  have hminmap : (minpoly K y).map (algebraMap K A) = P.map (Polynomial.eval₂RingHom (Int.castRingHom A) c) := by
    rw [hmin, Polynomial.map_map]
    congr 1
    refine Polynomial.ringHom_ext' (RingHom.ext_int _ _) ?_
    simp only [RingHom.coe_comp, Function.comp_apply, Polynomial.coe_eval₂RingHom, Polynomial.eval₂_X, hamap]
    exact hφ₀x
  have hzroots : z ∈ (minpoly K y).aroots A := by
    rw [Polynomial.mem_aroots', Polynomial.aeval_def, ← Polynomial.eval_map, hminmap]
    exact ⟨(hP.map _).ne_zero, hz⟩
  let ψ₁ : K⟮y⟯ →ₐ[K] A := (algHomAdjoinIntegralEquiv K hint).symm ⟨z, hzroots⟩
  have hψ₁ : ψ₁ (AdjoinSimple.gen K y) = z := algHomAdjoinIntegralEquiv_symm_apply_gen K hint ⟨z, hzroots⟩
  have hadj : (K⟮y⟯).restrictScalars L = IntermediateField.adjoin L ({x, y} : Set F) := by
    rw [hK, IntermediateField.adjoin_simple_adjoin_simple]
  let ψ : ↥(IntermediateField.adjoin L ({x, y} : Set F)) →ₐ[L] A :=
    (ψ₁.restrictScalars L).comp (IntermediateField.equivOfEq hadj).symm.toAlgHom
  refine ⟨ψ, ?_, ?_⟩
  · have hamb : ((IntermediateField.equivOfEq hadj).symm
          ⟨x, IntermediateField.subset_adjoin L _ (Set.mem_insert x {y})⟩ : K⟮y⟯) =
        algebraMap K K⟮y⟯ xK := Subtype.ext rfl
    show ψ₁ ((IntermediateField.equivOfEq hadj).symm ⟨x, _⟩) = c
    rw [hamb, ψ₁.commutes, hamap, hφ₀x]
  · have hamb : ((IntermediateField.equivOfEq hadj).symm
          ⟨y, IntermediateField.subset_adjoin L _ (Set.mem_insert_of_mem x rfl)⟩ : K⟮y⟯) =
        AdjoinSimple.gen K y := Subtype.ext rfl
    show ψ₁ ((IntermediateField.equivOfEq hadj).symm ⟨y, _⟩) = z
    rw [hamb, hψ₁]

end S_IntermediateField_exists_algHom_adjoin_pair_of_transcendental_of_minpoly_eq_map
end P2MW

-- merged from Theorems/Thm_IntermediateField_exists_algHom_adjoin_pair_of_transcendental_of_minpoly_eq_map.lean
section
set_option autoImplicit false

theorem IntermediateField.exists_algHom_adjoin_pair_of_transcendental_of_minpoly_eq_map
    {L F A : Type*} [Field L] [Field F] [Field A] [Algebra L F] [Algebra L A]
    (x y : F) (hx : Transcendental L x) (P : Polynomial (Polynomial ℤ)) (hP : P.Monic)
    (hmin : minpoly (↥(IntermediateField.adjoin L ({x} : Set F))) y =
      P.map (Polynomial.eval₂RingHom (Int.castRingHom (↥(IntermediateField.adjoin L ({x} : Set F))))
        ⟨x, IntermediateField.mem_adjoin_simple_self L x⟩))
    (c z : A) (hc : Transcendental L c)
    (hz : (P.map (Polynomial.eval₂RingHom (Int.castRingHom A) c)).IsRoot z) :
    ∃ ψ : ↥(IntermediateField.adjoin L ({x, y} : Set F)) →ₐ[L] A,
      ψ ⟨x, IntermediateField.subset_adjoin L _ (Set.mem_insert x {y})⟩ = c ∧
      ψ ⟨y, IntermediateField.subset_adjoin L _ (Set.mem_insert_of_mem x rfl)⟩ = z := by p2m_exact_reverting @_root_.P2MW.S_IntermediateField_exists_algHom_adjoin_pair_of_transcendental_of_minpoly_eq_map.solution

end
