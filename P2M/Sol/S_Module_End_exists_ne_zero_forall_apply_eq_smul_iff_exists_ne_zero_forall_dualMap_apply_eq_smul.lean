import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.NonUnitalNonAssocAlgebra
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.AssociatedPrime.Localization
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.Ideal.NatInt
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Nilpotent.Exp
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
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Sol.S_Module_exists_ne_zero_forall_smul_eq_smul_of_algHom

namespace P2MW.S_Module_End_exists_ne_zero_forall_apply_eq_smul_iff_exists_ne_zero_forall_dualMap_apply_eq_smul

set_option autoImplicit false
set_option maxHeartbeats 1600000
set_option synthInstance.maxHeartbeats 160000

namespace DualEigen

open Module

variable {K : Type*} [Field K] {V : Type*} [AddCommGroup V] [Module K V]

abbrev alg {ι : Type*} (T : ι → Module.End K V) : Subalgebra K (Module.End K V) :=
  Algebra.adjoin K (Set.range T)

theorem T_mem {ι : Type*} (T : ι → Module.End K V) (i : ι) : T i ∈ alg T :=
  Algebra.subset_adjoin ⟨i, rfl⟩

theorem dualMap_eq_smul_of_mem {ι : Type*} (T : ι → Module.End K V) (μ : ι → K)
    (φ : Module.Dual K V) (hφ : ∀ i, (T i).dualMap φ = μ i • φ) (v₀ : V) (hv₀ : φ v₀ = 1) :
    ∀ a ∈ alg T, a.dualMap φ = (φ (a v₀)) • φ := by
  intro a ha
  induction ha using Algebra.adjoin_induction with
  | mem a ha =>
    obtain ⟨i, rfl⟩ := ha
    rw [hφ i]
    congr 1
    have := congrArg (fun ψ : Module.Dual K V => ψ v₀) (hφ i)
    simp only [LinearMap.dualMap_apply, LinearMap.smul_apply, smul_eq_mul, hv₀, mul_one] at this
    exact this.symm
  | algebraMap c =>
    ext v
    simp [Algebra.algebraMap_eq_smul_one, LinearMap.dualMap_apply, hv₀]
  | add a b _ _ ha hb =>
    have hadd : (a + b).dualMap φ = a.dualMap φ + b.dualMap φ := by
      ext v; simp [LinearMap.dualMap_apply, map_add]
    rw [hadd, LinearMap.add_apply, map_add, add_smul, ← ha, ← hb]
  | mul a b _ _ ha hb =>

    have hcomp : (a * b).dualMap φ = b.dualMap (a.dualMap φ) := by
      ext v; rfl
    rw [hcomp, ha, LinearMap.map_smul, hb, smul_smul, Module.End.mul_apply]
    congr 1
    have := congrArg (fun ψ : Module.Dual K V => ψ (b v₀)) ha
    simp only [LinearMap.dualMap_apply, LinearMap.smul_apply, smul_eq_mul] at this
    rw [this, mul_comm]

theorem exists_of_dual {ι : Type*} [FiniteDimensional K V] (T : ι → Module.End K V) (hT : ∀ i j, Commute (T i) (T j))
    (μ : ι → K) (φ : Module.Dual K V) (hφ0 : φ ≠ 0) (hφ : ∀ i, (T i).dualMap φ = μ i • φ) :
    ∃ v : V, v ≠ 0 ∧ ∀ i, T i v = μ i • v := by
  classical

  obtain ⟨v₁, hv₁⟩ : ∃ v, φ v ≠ 0 := by
    by_contra h
    push_neg at h
    exact hφ0 (LinearMap.ext h)
  set v₀ : V := (φ v₁)⁻¹ • v₁ with hv₀def
  have hv₀ : φ v₀ = 1 := by rw [hv₀def, map_smul, smul_eq_mul, inv_mul_cancel₀ hv₁]
  have key := dualMap_eq_smul_of_mem T μ φ hφ v₀ hv₀

  let A : Subalgebra K (Module.End K V) := alg T
  have hc : ∀ x ∈ Set.range T, ∀ y ∈ Set.range T, x * y = y * x := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact (hT i j).eq
  letI : CommRing A := Algebra.adjoinCommRingOfComm K hc
  have hmulcomm : ∀ a b : A, ((a * b : A) : Module.End K V) = ((b * a : A) : Module.End K V) := fun a b =>
    congrArg Subtype.val (mul_comm a b)
  letI : Module A V := Module.compHom V (A.val.toRingHom)
  have hsmul : ∀ (a : A) (v : V), a • v = (a : Module.End K V) v := fun _ _ => rfl
  have hst : IsScalarTower K A V := ⟨fun c a v => by
    rw [hsmul, hsmul, Subalgebra.coe_smul, LinearMap.smul_apply]⟩
  have hfs : FaithfulSMul A V := ⟨fun {a b} h => by
    apply Subtype.ext
    ext v
    have := h v
    rwa [hsmul, hsmul] at this⟩

  let χ : A →ₐ[K] K :=
    { toFun := fun a => φ ((a : Module.End K V) v₀)
      map_one' := by simp [hv₀]
      map_mul' := fun a b => by
        have hb := key b b.2
        have := congrArg (fun ψ : Module.Dual K V => ψ ((a : Module.End K V) v₀)) hb
        simp only [LinearMap.dualMap_apply, LinearMap.smul_apply, smul_eq_mul] at this

        have hab : ((a * b : A) : Module.End K V) v₀ = (b : Module.End K V) ((a : Module.End K V) v₀) := by
          rw [hmulcomm a b]
          rfl
        rw [hab, this, mul_comm]
      map_zero' := by simp
      map_add' := fun a b => by simp
      commutes' := fun c => by
        simp [Algebra.algebraMap_eq_smul_one, hv₀] }
  obtain ⟨v, hv0, hv⟩ := @Module.exists_ne_zero_forall_smul_eq_smul_of_algHom K A V _ _ (Subalgebra.algebra A) _ _ _ hst _ hfs χ
  refine ⟨v, hv0, fun i => ?_⟩
  have h := hv ⟨T i, T_mem T i⟩

  have h' : (T i) v = (φ ((T i) v₀)) • v := h
  have hχ : φ ((T i) v₀) = μ i := by
    have := congrArg (fun ψ : Module.Dual K V => ψ v₀) (hφ i)
    simp only [LinearMap.dualMap_apply, LinearMap.smul_apply, smul_eq_mul, hv₀, mul_one] at this
    exact this
  rw [hχ] at h'
  exact h'

end DualEigen

open DualEigen in
theorem solution
    {K : Type*} [Field K] {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    {ι : Type*} (T : ι → Module.End K V) (hT : ∀ i j, Commute (T i) (T j)) (μ : ι → K) :
    (∃ v : V, v ≠ 0 ∧ ∀ i, T i v = μ i • v) ↔
      ∃ φ : Module.Dual K V, φ ≠ 0 ∧ ∀ i, (T i).dualMap φ = μ i • φ := by
  constructor
  · rintro ⟨v, hv0, hv⟩

    have hT' : ∀ i j, Commute ((T i).dualMap) ((T j).dualMap) := fun i j => by
      show (T i).dualMap * (T j).dualMap = (T j).dualMap * (T i).dualMap
      apply LinearMap.ext
      intro ψ
      apply LinearMap.ext
      intro w
      show ψ (T j (T i w)) = ψ (T i (T j w))
      rw [← Module.End.mul_apply, (hT j i).eq, Module.End.mul_apply]
    have hev0 : Module.Dual.eval K V v ≠ 0 := fun h => hv0 ((Module.eval_apply_eq_zero_iff K v).mp h)
    have hev : ∀ i, ((T i).dualMap).dualMap (Module.Dual.eval K V v) = μ i • Module.Dual.eval K V v := by
      intro i
      ext ψ
      simp [LinearMap.dualMap_apply, hv i]
    obtain ⟨φ, hφ0, hφ⟩ := exists_of_dual (V := Module.Dual K V) (fun i => (T i).dualMap) hT' μ
      (Module.Dual.eval K V v) hev0 hev
    exact ⟨φ, hφ0, hφ⟩
  · rintro ⟨φ, hφ0, hφ⟩
    exact exists_of_dual T hT μ φ hφ0 hφ

end S_Module_End_exists_ne_zero_forall_apply_eq_smul_iff_exists_ne_zero_forall_dualMap_apply_eq_smul
end P2MW

-- merged from Theorems/Thm_Module_End_exists_ne_zero_forall_apply_eq_smul_iff_exists_ne_zero_forall_dualMap_apply_eq_smul.lean
section
set_option autoImplicit false

theorem Module.End.exists_ne_zero_forall_apply_eq_smul_iff_exists_ne_zero_forall_dualMap_apply_eq_smul
    {K : Type*} [Field K] {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    {ι : Type*} (T : ι → Module.End K V) (hT : ∀ i j, Commute (T i) (T j)) (μ : ι → K) :
    (∃ v : V, v ≠ 0 ∧ ∀ i, T i v = μ i • v) ↔
      ∃ φ : Module.Dual K V, φ ≠ 0 ∧ ∀ i, (T i).dualMap φ = μ i • φ := by p2m_exact_reverting @_root_.P2MW.S_Module_End_exists_ne_zero_forall_apply_eq_smul_iff_exists_ne_zero_forall_dualMap_apply_eq_smul.solution

end
