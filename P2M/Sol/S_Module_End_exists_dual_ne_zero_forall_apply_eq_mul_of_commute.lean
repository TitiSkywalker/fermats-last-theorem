import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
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
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_End_exists_dual_ne_zero_forall_apply_eq_mul_of_commute

set_option autoImplicit false

namespace WsF
namespace CommonEigen

open Module

variable {K : Type*} [Field K] [IsAlgClosed K]
variable {W : Type*} [AddCommGroup W] [Module K W] [FiniteDimensional K W]

theorem exists_forall_apply_eq_smul_of_commute [Nontrivial W]
    {ι : Type*} (T : ι → Module.End K W) (hT : ∀ i j, Commute (T i) (T j)) :
    ∃ v : W, v ≠ 0 ∧ ∃ c : ι → K, ∀ i, T i v = c i • v := by
  classical

  let P : ℕ → Prop := fun n => ∃ U : Submodule K W, U ≠ ⊥ ∧ (∀ i, ∀ u ∈ U, T i u ∈ U) ∧ finrank K U = n
  have hP : ∃ n, P n := ⟨finrank K (⊤ : Submodule K W), ⊤, top_ne_bot, fun _ _ _ => trivial, rfl⟩
  obtain ⟨U, hU0, hUinv, hUdim⟩ := Nat.find_spec hP
  have hmin : ∀ U' : Submodule K W, U' ≠ ⊥ → (∀ i, ∀ u ∈ U', T i u ∈ U') → Nat.find hP ≤ finrank K U' :=
    fun U' h0 hinv => Nat.find_min' hP ⟨U', h0, hinv, rfl⟩
  haveI : Nontrivial U := Submodule.nontrivial_iff_ne_bot.mpr hU0

  have hscalar : ∀ i, ∃ c : K, ∀ u ∈ U, T i u = c • u := by
    intro i
    let Ti : Module.End K U := (T i).restrict (hUinv i)
    obtain ⟨c, hc⟩ := Module.End.exists_eigenvalue Ti
    refine ⟨c, ?_⟩

    let E : Submodule K W := (Ti.eigenspace c).map U.subtype
    have hEle : E ≤ U := by
      rintro _ ⟨u, -, rfl⟩; exact u.2
    have hE0 : E ≠ ⊥ := by
      intro hE
      apply hc
      rw [eq_bot_iff]
      intro u hu
      have : (u : W) ∈ E := Submodule.mem_map.mpr ⟨u, hu, rfl⟩
      rw [hE, Submodule.mem_bot] at this
      rw [Submodule.mem_bot]
      exact Subtype.ext this
    have hTi : ∀ u : U, (Ti u : W) = T i (u : W) := fun u => rfl
    have hEinv : ∀ j, ∀ w ∈ E, T j w ∈ E := by
      intro j w hw
      obtain ⟨u, hu, rfl⟩ := Submodule.mem_map.mp hw
      refine Submodule.mem_map.mpr ⟨⟨T j u, hUinv j u u.2⟩, ?_, rfl⟩
      have hu' : T i (u : W) = c • (u : W) := by
        have := congrArg Subtype.val (Module.End.mem_eigenspace_iff.mp hu); rwa [hTi] at this
      refine Module.End.mem_eigenspace_iff.mpr (Subtype.ext ?_)
      show T i (T j u) = c • T j u
      rw [← Module.End.mul_apply, (hT i j).eq, Module.End.mul_apply, hu', map_smul]
    have hEeq : E = U := by
      refine Submodule.eq_of_le_of_finrank_le hEle ?_
      rw [hUdim]; exact hmin E hE0 hEinv
    intro u hu
    have huE : u ∈ E := hEeq ▸ hu
    obtain ⟨u', hu', rfl⟩ := Submodule.mem_map.mp huE
    have := congrArg Subtype.val (Module.End.mem_eigenspace_iff.mp hu')
    rwa [hTi] at this
  choose c hc using hscalar
  obtain ⟨v, hvU, hv0⟩ := (Submodule.ne_bot_iff U).mp hU0
  exact ⟨v, hv0, c, fun i => hc i v hvU⟩

theorem exists_dual_ne_zero_forall_comp_eq_smul_of_commute [Nontrivial W]
    {ι : Type*} (T : ι → Module.End K W) (hT : ∀ i j, Commute (T i) (T j)) :
    ∃ (μ : W →ₗ[K] K) (c : ι → K), μ ≠ 0 ∧ ∀ (i : ι) (w : W), μ (T i w) = c i * μ w := by

  let T' : ι → Module.End K (Module.Dual K W) := fun i => (T i).dualMap
  have hT' : ∀ i j, Commute (T' i) (T' j) := by
    intro i j
    show (T i).dualMap ∘ₗ (T j).dualMap = (T j).dualMap ∘ₗ (T i).dualMap
    rw [LinearMap.dualMap_comp_dualMap, LinearMap.dualMap_comp_dualMap]
    exact congrArg LinearMap.dualMap (hT j i).eq
  haveI : Nontrivial (Module.Dual K W) := by
    rw [← Module.finrank_pos_iff (R := K), Subspace.dual_finrank_eq]; exact Module.finrank_pos
  obtain ⟨μ, hμ0, c, hc⟩ := exists_forall_apply_eq_smul_of_commute T' hT'
  refine ⟨μ, c, hμ0, fun i w => ?_⟩
  have := congrArg (fun φ : Module.Dual K W => φ w) (hc i)
  simpa [T', LinearMap.dualMap_apply] using this

end WsF.CommonEigen

theorem solution
    {K : Type*} [Field K] [IsAlgClosed K]
    {W : Type*} [AddCommGroup W] [Module K W] [FiniteDimensional K W] [Nontrivial W]
    {ι : Type*} (T : ι → Module.End K W) (hT : ∀ i j : ι, Commute (T i) (T j)) :
    ∃ (μ : W →ₗ[K] K) (c : ι → K), μ ≠ 0 ∧ ∀ (i : ι) (w : W), μ (T i w) = c i * μ w :=
  WsF.CommonEigen.exists_dual_ne_zero_forall_comp_eq_smul_of_commute T hT

end S_Module_End_exists_dual_ne_zero_forall_apply_eq_mul_of_commute
end P2MW

-- merged from Theorems/Thm_Module_End_exists_dual_ne_zero_forall_apply_eq_mul_of_commute.lean
section
set_option autoImplicit false

theorem Module.End.exists_dual_ne_zero_forall_apply_eq_mul_of_commute
    {K : Type*} [Field K] [IsAlgClosed K]
    {W : Type*} [AddCommGroup W] [Module K W] [FiniteDimensional K W] [Nontrivial W]
    {ι : Type*} (T : ι → Module.End K W) (hT : ∀ i j : ι, Commute (T i) (T j)) :
    ∃ (μ : W →ₗ[K] K) (c : ι → K), μ ≠ 0 ∧ ∀ (i : ι) (w : W), μ (T i w) = c i * μ w := by p2m_exact_reverting @_root_.P2MW.S_Module_End_exists_dual_ne_zero_forall_apply_eq_mul_of_commute.solution

end
