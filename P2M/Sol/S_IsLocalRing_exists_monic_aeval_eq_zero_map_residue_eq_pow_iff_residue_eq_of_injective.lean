import Mathlib.Algebra.Lie.BaseChange
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.Eigenspace.Zero
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Basic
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
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.TensorProduct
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
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_exists_monic_aeval_eq_zero_map_residue_eq_pow_iff_residue_eq_of_injective

set_option autoImplicit false

open Polynomial IsLocalRing
open scoped TensorProduct

namespace Ws50RT

section engine

variable {𝒪 : Type} [CommRing 𝒪] [IsLocalRing 𝒪]
  {A : Type} [CommRing A] [IsLocalRing A] [Algebra 𝒪 A] [Module.Finite 𝒪 A] [Module.Free 𝒪 A]
  [IsLocalHom (algebraMap 𝒪 A)]

theorem exists_pow_mem_map_maximalIdeal (m : A) (hm : m ∈ maximalIdeal A) :
    ∃ n : ℕ, m ^ n ∈ (maximalIdeal 𝒪).map (algebraMap 𝒪 A) := by
  have hrad : m ∈ ((maximalIdeal 𝒪).map (algebraMap 𝒪 A)).radical := by
    rw [Ideal.radical_eq_sInf, Ideal.mem_sInf]
    rintro P ⟨hIP, hP⟩
    have hcomap : maximalIdeal 𝒪 ≤ P.comap (algebraMap 𝒪 A) := Ideal.map_le_iff_le_comap.mp hIP
    have hne : P.comap (algebraMap 𝒪 A) ≠ ⊤ := Ideal.comap_ne_top _ hP.ne_top
    have heq : P.comap (algebraMap 𝒪 A) = maximalIdeal 𝒪 :=
      ((IsLocalRing.maximalIdeal.isMaximal 𝒪).eq_of_le hne hcomap).symm
    have hmax' : (P.comap (algebraMap 𝒪 A)).IsMaximal := heq ▸ IsLocalRing.maximalIdeal.isMaximal 𝒪
    haveI := hP
    have hPmax : P.IsMaximal := Ideal.isMaximal_of_isIntegral_of_isMaximal_comap P hmax'
    rw [IsLocalRing.eq_maximalIdeal hPmax]
    exact hm
  exact hrad

variable (𝒪 A) in

theorem baseChange_lmul_eq_zero_of_mem {a : A} (ha : a ∈ (maximalIdeal 𝒪).map (algebraMap 𝒪 A)) :
    (Algebra.lmul 𝒪 A a).baseChange (ResidueField 𝒪) = 0 := by
  refine Submodule.span_induction (p := fun a _ => (Algebra.lmul 𝒪 A a).baseChange (ResidueField 𝒪) = 0)
    ?_ ?_ ?_ ?_ ha
  · rintro _ ⟨r, hr, rfl⟩
    have h1 : Algebra.lmul 𝒪 A (algebraMap 𝒪 A r) = r • (1 : Module.End 𝒪 A) := by
      ext b
      simp [Algebra.smul_def]
    rw [h1, LinearMap.baseChange_smul, LinearMap.baseChange_one, ← algebraMap_smul (ResidueField 𝒪) r,
      ResidueField.algebraMap_eq, (IsLocalRing.residue_eq_zero_iff r).mpr hr, zero_smul]
  · show (Algebra.lmul 𝒪 A 0).baseChange (ResidueField 𝒪) = 0
    rw [map_zero, LinearMap.baseChange_zero]
  · intro a b _ _ ha hb
    rw [map_add, LinearMap.baseChange_add, ha, hb, add_zero]
  · intro a b _ hb
    rw [smul_eq_mul, map_mul, Module.End.mul_eq_comp, LinearMap.baseChange_comp, hb, LinearMap.comp_zero]

theorem exists_monic_aeval_eq_zero_map_residue_eq_pow
    {F : Type} [CommRing F] [Algebra 𝒪 F]
    (φ : A →ₐ[𝒪] F) (x : A) (c : ResidueField 𝒪)
    (hx : residue A x = ResidueField.map (algebraMap 𝒪 A) c) :
    ∃ R : Polynomial 𝒪, R.Monic ∧ aeval (φ x) R = 0 ∧
        R.map (residue 𝒪) = (X - C c) ^ R.natDegree := by
  classical
  set f : Module.End 𝒪 A := Algebra.lmul 𝒪 A x with hf

  have hCH : aeval x f.charpoly = 0 := by
    have h1 : aeval f f.charpoly = 0 := f.aeval_self_charpoly
    have h2 := congrArg (fun g : Module.End 𝒪 A => g 1) h1
    simp only [LinearMap.zero_apply, hf, aeval_algHom_apply] at h2
    simpa [hf] using h2
  refine ⟨f.charpoly, f.charpoly_monic, by rw [aeval_algHom_apply, hCH, map_zero], ?_⟩

  obtain ⟨c₀, rfl⟩ := Ideal.Quotient.mk_surjective c
  change residue A x = ResidueField.map (algebraMap 𝒪 A) (residue 𝒪 c₀) at hx
  rw [ResidueField.map_residue] at hx
  set m : A := x - algebraMap 𝒪 A c₀ with hm
  have hmmem : m ∈ maximalIdeal A := by
    rw [← IsLocalRing.residue_eq_zero_iff, hm, map_sub, hx, sub_self]
  obtain ⟨n, hn⟩ := exists_pow_mem_map_maximalIdeal (𝒪 := 𝒪) m hmmem
  have hnil : IsNilpotent ((Algebra.lmul 𝒪 A m).baseChange (ResidueField 𝒪)) := by
    refine ⟨n, ?_⟩
    rw [← LinearMap.baseChange_pow, ← map_pow]
    exact baseChange_lmul_eq_zero_of_mem 𝒪 A hn
  have hkey : (Algebra.lmul 𝒪 A m).baseChange (ResidueField 𝒪) = f.baseChange (ResidueField 𝒪) - (residue 𝒪 c₀) • 1 := by
    have h1 : Algebra.lmul 𝒪 A (algebraMap 𝒪 A c₀) = c₀ • (1 : Module.End 𝒪 A) := by
      ext b
      simp [Algebra.smul_def]
    rw [hm, map_sub, LinearMap.baseChange_sub, hf, h1, LinearMap.baseChange_smul, LinearMap.baseChange_one,
      ← algebraMap_smul (ResidueField 𝒪) c₀, ResidueField.algebraMap_eq]
  have hchar : (f.baseChange (ResidueField 𝒪) - (residue 𝒪 c₀) • 1).charpoly = X ^ Module.finrank (ResidueField 𝒪) (ResidueField 𝒪 ⊗[𝒪] A) := by
    rw [← hkey]
    exact hnil.charpoly_eq_X_pow_finrank
  rw [LinearMap.charpoly_sub_smul] at hchar
  have hbc : (f.baseChange (ResidueField 𝒪)).charpoly = (X - C (residue 𝒪 c₀)) ^ Module.finrank (ResidueField 𝒪) (ResidueField 𝒪 ⊗[𝒪] A) := by
    have h := congrArg (fun p : Polynomial (ResidueField 𝒪) => p.comp (X - C (residue 𝒪 c₀))) hchar
    simp only [Polynomial.comp_assoc, add_comp, X_comp, C_comp, sub_add_cancel, Polynomial.comp_X,
      X_pow_comp] at h
    exact h
  rw [LinearMap.charpoly_baseChange, ResidueField.algebraMap_eq] at hbc
  rw [hbc]
  congr 1
  have hdeg := congrArg natDegree hbc
  rwa [(f.charpoly_monic).natDegree_map, natDegree_pow, natDegree_X_sub_C, mul_one, eq_comm] at hdeg

theorem residue_eq_of_monic_aeval_eq_zero_map_residue_eq_pow
    {F : Type} [CommRing F] [Algebra 𝒪 F]
    (j : A →ₐ[𝒪] F) (hj : Function.Injective j) (x : A) (c : ResidueField 𝒪)
    (R : Polynomial 𝒪) (hR : R.Monic) (hRx : aeval (j x) R = 0)
    (hRc : R.map (residue 𝒪) = (X - C c) ^ R.natDegree) :
    residue A x = ResidueField.map (algebraMap 𝒪 A) c := by

  have hRA : aeval x R = 0 := by
    apply hj
    rw [← aeval_algHom_apply, hRx, map_zero]

  have hn : R.natDegree ≠ 0 := by
    intro h0
    have hR1 : R = 1 := Polynomial.eq_one_of_monic_natDegree_zero hR h0
    rw [hR1, map_one] at hRA
    exact one_ne_zero hRA

  set ψ : 𝒪 →+* ResidueField A := (residue A).comp (algebraMap 𝒪 A) with hψ
  have hfac : ψ = (ResidueField.map (algebraMap 𝒪 A)).comp (residue 𝒪) := by
    ext r
    change residue A (algebraMap 𝒪 A r) = ResidueField.map (algebraMap 𝒪 A) (residue 𝒪 r)
    rw [ResidueField.map_residue]
  have h1 : residue A (aeval x R) = R.eval₂ ψ (residue A x) := by
    rw [aeval_def, Polynomial.hom_eval₂]
  rw [hRA, map_zero, hfac, ← Polynomial.eval₂_map, hRc, eval₂_pow, eval₂_sub, eval₂_X, eval₂_C] at h1
  have h2 := (pow_eq_zero_iff hn).mp h1.symm
  exact (sub_eq_zero.mp h2)

end engine

end Ws50RT

theorem solution
    {𝒪 : Type} [CommRing 𝒪] [IsLocalRing 𝒪]
    {A : Type} [CommRing A] [IsLocalRing A] [Algebra 𝒪 A] [Module.Finite 𝒪 A] [Module.Free 𝒪 A]
    [IsLocalHom (algebraMap 𝒪 A)]
    {F : Type} [CommRing F] [Algebra 𝒪 F]
    (j : A →ₐ[𝒪] F) (hj : Function.Injective j) (x : A) (c : IsLocalRing.ResidueField 𝒪) :
    (∃ R : Polynomial 𝒪, R.Monic ∧ Polynomial.aeval (j x) R = 0 ∧
        R.map (IsLocalRing.residue 𝒪) = (Polynomial.X - Polynomial.C c) ^ R.natDegree) ↔
      IsLocalRing.residue A x = IsLocalRing.ResidueField.map (algebraMap 𝒪 A) c :=
  ⟨fun ⟨R, hR, hRx, hRc⟩ => Ws50RT.residue_eq_of_monic_aeval_eq_zero_map_residue_eq_pow j hj x c R hR hRx hRc,
   fun hx => Ws50RT.exists_monic_aeval_eq_zero_map_residue_eq_pow j x c hx⟩

end S_IsLocalRing_exists_monic_aeval_eq_zero_map_residue_eq_pow_iff_residue_eq_of_injective
end P2MW

-- merged from Theorems/Thm_IsLocalRing_exists_monic_aeval_eq_zero_map_residue_eq_pow_iff_residue_eq_of_injective.lean
section
set_option autoImplicit false

open Polynomial IsLocalRing

theorem IsLocalRing.exists_monic_aeval_eq_zero_map_residue_eq_pow_iff_residue_eq_of_injective
    {𝒪 : Type} [CommRing 𝒪] [IsLocalRing 𝒪]
    {A : Type} [CommRing A] [IsLocalRing A] [Algebra 𝒪 A] [Module.Finite 𝒪 A] [Module.Free 𝒪 A]
    [IsLocalHom (algebraMap 𝒪 A)]
    {F : Type} [CommRing F] [Algebra 𝒪 F]
    (j : A →ₐ[𝒪] F) (hj : Function.Injective j) (x : A) (c : IsLocalRing.ResidueField 𝒪) :
    (∃ R : Polynomial 𝒪, R.Monic ∧ Polynomial.aeval (j x) R = 0 ∧
        R.map (IsLocalRing.residue 𝒪) = (Polynomial.X - Polynomial.C c) ^ R.natDegree) ↔
      IsLocalRing.residue A x = IsLocalRing.ResidueField.map (algebraMap 𝒪 A) c := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_exists_monic_aeval_eq_zero_map_residue_eq_pow_iff_residue_eq_of_injective.solution

end
