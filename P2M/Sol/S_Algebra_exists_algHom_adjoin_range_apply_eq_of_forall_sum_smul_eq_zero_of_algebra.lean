import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_exists_algHom_adjoin_range_apply_eq_of_forall_sum_smul_eq_zero_of_algebra

set_option autoImplicit false

theorem solution
    {K : Type*} [Field K] {F : Type*} [CommRing F] [Algebra K F]
    (L : Type*) [CommRing L] [Algebra K L]
    {ι : Type*} (t : ι → F) (a : ι → L)
    (hone : ∃ i₀, t i₀ = 1 ∧ a i₀ = 1)
    (hmul : ∀ i j, ∃ k, t k = t i * t j ∧ a k = a i * a j)
    (hcons : ∀ (n : ℕ) (idx : Fin n → ι) (c : Fin n → K),
      ∑ l, c l • t (idx l) = 0 → ∑ l, c l • a (idx l) = 0) :
    ∃ χ : ↥(Algebra.adjoin K (Set.range t)) →ₐ[K] L,
      ∀ i, χ ⟨t i, Algebra.subset_adjoin (Set.mem_range_self i)⟩ = a i := by
  classical
  obtain ⟨i₀, ht₀, ha₀⟩ := hone
  set S : Subalgebra K F := Algebra.adjoin K (Set.range t) with hS

  have hclos : ((Submonoid.closure (Set.range t)) : Set F) = Set.range t := by
    let M : Submonoid F :=
      { carrier := Set.range t
        mul_mem' := by
          rintro _ _ ⟨i, rfl⟩ ⟨j, rfl⟩
          obtain ⟨k, hk, -⟩ := hmul i j
          exact ⟨k, hk⟩
        one_mem' := ⟨i₀, ht₀⟩ }
    show ((Submonoid.closure (M : Set F)) : Set F) = (M : Set F)
    rw [Submonoid.closure_eq]
  have hSspan : S.toSubmodule = Submodule.span K (Set.range t) := by
    rw [hS, Algebra.adjoin_eq_span, hclos]

  let Lt : (ι →₀ K) →ₗ[K] F := Finsupp.linearCombination K t
  let La : (ι →₀ K) →ₗ[K] L := Finsupp.linearCombination K a
  have hLt : ∀ l : ι →₀ K, Lt l = ∑ i ∈ l.support, l i • t i := fun l => by
    simp only [Lt, Finsupp.linearCombination_apply, Finsupp.sum]
  have hLa : ∀ l : ι →₀ K, La l = ∑ i ∈ l.support, l i • a i := fun l => by
    simp only [La, Finsupp.linearCombination_apply, Finsupp.sum]

  have hker : LinearMap.ker Lt ≤ LinearMap.ker La := by
    intro l hl
    rw [LinearMap.mem_ker] at hl ⊢
    rw [hLt] at hl
    rw [hLa]
    let e := l.support.equivFin
    have h1 : ∑ m : Fin l.support.card, l (e.symm m : ι) • t (e.symm m : ι) = ∑ i ∈ l.support, l i • t i := by
      rw [← Finset.sum_coe_sort l.support (fun i => l i • t i)]
      exact Fintype.sum_equiv e.symm (fun m => l (e.symm m : ι) • t (e.symm m : ι)) (fun i => l (i : ι) • t (i : ι)) (fun _ => rfl)
    have h2 : ∑ m : Fin l.support.card, l (e.symm m : ι) • a (e.symm m : ι) = ∑ i ∈ l.support, l i • a i := by
      rw [← Finset.sum_coe_sort l.support (fun i => l i • a i)]
      exact Fintype.sum_equiv e.symm (fun m => l (e.symm m : ι) • a (e.symm m : ι)) (fun i => l (i : ι) • a (i : ι)) (fun _ => rfl)
    rw [← h2]
    exact hcons _ (fun m => (e.symm m : ι)) (fun m => l (e.symm m : ι)) (by rw [h1, hl])
  have hrange : LinearMap.range Lt = S.toSubmodule := by
    rw [hSspan]; exact Finsupp.range_linearCombination K
  have hmemS : ∀ s : ↥S, (s : F) ∈ LinearMap.range Lt := fun s => by rw [hrange]; exact s.2

  let φ₀ : ((ι →₀ K) ⧸ LinearMap.ker Lt) →ₗ[K] L := (LinearMap.ker Lt).liftQ La hker
  let eqv := Lt.quotKerEquivRange
  let φ : ↥S →ₗ[K] L :=
    { toFun := fun s => φ₀ (eqv.symm ⟨(s : F), hmemS s⟩)
      map_add' := fun x y => by
        rw [← map_add φ₀, ← map_add eqv.symm]; rfl
      map_smul' := fun c x => by
        rw [RingHom.id_apply, ← map_smul φ₀, ← map_smul eqv.symm]; rfl }
  have hφ : ∀ (s : ↥S) (l : ι →₀ K), (s : F) = Lt l → φ s = La l := by
    intro s l hsl
    show φ₀ (eqv.symm ⟨(s : F), hmemS s⟩) = La l
    have : eqv.symm ⟨(s : F), hmemS s⟩ = Submodule.Quotient.mk l := by
      rw [LinearEquiv.symm_apply_eq]
      apply Subtype.ext
      show (s : F) = (Lt.quotKerEquivRange (Submodule.Quotient.mk l) : F)
      rw [LinearMap.quotKerEquivRange_apply_mk]
      exact hsl
    rw [this]
    exact Submodule.liftQ_apply _ _ l
  let v : ι → ↥S := fun i => ⟨t i, Algebra.subset_adjoin (Set.mem_range_self i)⟩
  have hφv : ∀ i, φ (v i) = a i := by
    intro i
    rw [hφ (v i) (Finsupp.single i 1) ?_]
    · simp [La, Finsupp.linearCombination_single]
    · simp [Lt, v, Finsupp.linearCombination_single]

  have hval : LinearMap.range (S.val.toLinearMap) = S.toSubmodule := by
    ext x
    constructor
    · rintro ⟨s, rfl⟩; exact s.2
    · intro hx; exact ⟨⟨x, hx⟩, rfl⟩
  have hv : Submodule.span K (Set.range v) = ⊤ := by
    apply Submodule.map_injective_of_injective (f := S.val.toLinearMap) (fun x y h => Subtype.ext h)
    rw [Submodule.map_span, Submodule.map_top, hval, hSspan, ← Set.range_comp]
    rfl

  have hmul' : ∀ x y : ↥S, φ (x * y) = φ x * φ y := by
    let B₁ : ↥S →ₗ[K] ↥S →ₗ[K] L := (LinearMap.mul K ↥S).compr₂ φ
    let B₂ : ↥S →ₗ[K] ↥S →ₗ[K] L := (LinearMap.mul K L).compl₁₂ φ φ
    have hB : B₁ = B₂ := by
      refine LinearMap.ext_on_range hv (fun i => LinearMap.ext_on_range hv (fun j => ?_))
      obtain ⟨k, hk, hak⟩ := hmul i j
      have hvk : v i * v j = v k := Subtype.ext hk.symm
      show φ (v i * v j) = φ (v i) * φ (v j)
      rw [hvk, hφv, hφv, hφv, hak]
    intro x y
    have := congrArg (fun B : ↥S →ₗ[K] ↥S →ₗ[K] L => B x y) hB
    exact this
  have hone' : φ 1 = 1 := by
    have : (1 : ↥S) = v i₀ := Subtype.ext ht₀.symm
    rw [this, hφv, ha₀]
  exact ⟨AlgHom.ofLinearMap φ hone' hmul', hφv⟩

end S_Algebra_exists_algHom_adjoin_range_apply_eq_of_forall_sum_smul_eq_zero_of_algebra
end P2MW

-- merged from Theorems/Thm_Algebra_exists_algHom_adjoin_range_apply_eq_of_forall_sum_smul_eq_zero_of_algebra.lean
section
set_option autoImplicit false

theorem Algebra.exists_algHom_adjoin_range_apply_eq_of_forall_sum_smul_eq_zero_of_algebra
    {K : Type*} [Field K] {F : Type*} [CommRing F] [Algebra K F]
    (L : Type*) [CommRing L] [Algebra K L]
    {ι : Type*} (t : ι → F) (a : ι → L)
    (hone : ∃ i₀, t i₀ = 1 ∧ a i₀ = 1)
    (hmul : ∀ i j, ∃ k, t k = t i * t j ∧ a k = a i * a j)
    (hcons : ∀ (n : ℕ) (idx : Fin n → ι) (c : Fin n → K),
      ∑ l, c l • t (idx l) = 0 → ∑ l, c l • a (idx l) = 0) :
    ∃ χ : ↥(Algebra.adjoin K (Set.range t)) →ₐ[K] L,
      ∀ i, χ ⟨t i, Algebra.subset_adjoin (Set.mem_range_self i)⟩ = a i := by p2m_exact_reverting @_root_.P2MW.S_Algebra_exists_algHom_adjoin_range_apply_eq_of_forall_sum_smul_eq_zero_of_algebra.solution

end
