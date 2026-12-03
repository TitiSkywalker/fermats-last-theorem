import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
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
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.PicardGroup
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Std.Sync.Broadcast
import Std.Sync.Channel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.NonUnitalNonAssocAlgebra
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.Schreier
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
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
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Async.IO
import Std.Data
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_CohCarrier_Inst
import Definitions.Def_IharaLemma_IdempotentSplitting
import Theorems.Thm_CohCarrier_jDeg_heckeT_comm_flat
import Theorems.Thm_CohCarrier_H1_moduleFinite
namespace P2MW.S_CohCarrier_jDeg_apply_eq_zero_of_mem_cornerSubmodule_of_forall_notMem

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 3200000

noncomputable section

namespace TraceVanishSol

open CohCarrier IharaLemma Polynomial
open scoped IsMulCommutative MatrixGroups
open CongruenceSubgroup

section Abstract

variable {B : Type} [CommRing B] (S : IdempotentSplitting B)

theorem one_sub_e_mem_iff (i j : Fin S.n) : 1 - S.e i ∈ S.𝔪 j ↔ j = i := by
  constructor
  · intro h
    by_contra hji
    have hei : S.e i ∈ S.𝔪 j := S.mem_of_ne (fun h' => hji h'.symm)
    have : (1 : B) ∈ S.𝔪 j := by
      have := (S.𝔪 j).add_mem h hei
      rwa [sub_add_cancel] at this
    exact (S.isMaximal j).ne_top ((Ideal.eq_top_iff_one _).mpr this)
  · rintro rfl
    have hsum : ∑ i, S.e i = 1 := S.coi.complete
    classical
    have : 1 - S.e j = ∑ i ∈ Finset.univ.erase j, S.e i := by
      rw [← hsum, ← Finset.sum_erase_add _ _ (Finset.mem_univ j), add_sub_cancel_right]
    rw [this]
    refine Ideal.sum_mem _ fun i hi => ?_
    exact S.mem_of_ne (Finset.ne_of_mem_erase hi)

variable {M : Type} [AddCommGroup M] [Module B M]

theorem mem_cornerSubmodule_iff (e : B) (he : IsIdempotentElem e) (v : M) :
    v ∈ cornerSubmodule (M := M) e ↔ e • v = v := by
  constructor
  · rintro ⟨v₀, rfl⟩
    show e • (e • v₀) = e • v₀
    rw [smul_smul, he.eq]
  · intro h
    exact ⟨v, h⟩

theorem e_smul_eq_zero_of_smul_eq_zero (j : Fin S.n) {s : B} (hs : s ∉ S.𝔪 j) {v : M}
    (hv : s • v = 0) : S.e j • v = 0 := by
  obtain ⟨t, ht⟩ := exists_mul_mul_eq_of_notMem (S.idem j) (S.𝔪 j) (S.mem_of_isMaximal_of_ne j) hs
  rw [← ht, mul_comm t s, mul_assoc, mul_comm s, mul_smul, hv, smul_zero]

variable {F : Type} [CommRing F] {B' : Type} [CommRing B'] (S' : IdempotentSplitting B')
  {M' : Type} [AddCommGroup M'] [Module B' M']

theorem comap_eq_of_span_le (ψ : F →+* B)
    (hψ : ∀ b : B, ∃ p : Polynomial F, p.Monic ∧ Polynomial.eval₂ ψ b p = 0) (i : Fin S.n)
    (P : Ideal F) [hP : P.IsMaximal] (hle : (Ideal.span {1 - S.e i}).comap ψ ≤ P) :
    (S.𝔪 i).comap ψ = P := by
  set I : Ideal B := Ideal.span {1 - S.e i} with hI
  letI : Algebra F (B ⧸ I) := ((Ideal.Quotient.mk I).comp ψ).toAlgebra
  have halg : algebraMap F (B ⧸ I) = (Ideal.Quotient.mk I).comp ψ := rfl
  haveI : Algebra.IsIntegral F (B ⧸ I) := ⟨fun x => by
    obtain ⟨b, rfl⟩ := Ideal.Quotient.mk_surjective x
    obtain ⟨p, hp, hpb⟩ := hψ b
    refine ⟨p, hp, ?_⟩
    rw [halg, ← Polynomial.hom_eval₂, hpb, map_zero]⟩
  have hker : RingHom.ker (algebraMap F (B ⧸ I)) ≤ P := by
    intro g hg
    apply hle
    rw [Ideal.mem_comap, ← Ideal.Quotient.eq_zero_iff_mem]
    rw [RingHom.mem_ker, halg] at hg
    exact hg
  obtain ⟨Q, hQmax, hQ⟩ := Ideal.exists_ideal_over_maximal_of_isIntegral P hker
  set Q' : Ideal B := Q.comap (Ideal.Quotient.mk I) with hQ'
  haveI hQ'max : Q'.IsMaximal := Ideal.comap_isMaximal_of_surjective _ Ideal.Quotient.mk_surjective
  have h1e : 1 - S.e i ∈ Q' := by
    have h0 : (Ideal.Quotient.mk I) (1 - S.e i) = 0 :=
      Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.subset_span rfl)
    rw [hQ', Ideal.mem_comap, h0]
    exact Q.zero_mem
  obtain ⟨j₀, hj₀⟩ := S.exists_eq Q' hQ'max
  have hj₀i : j₀ = i := (one_sub_e_mem_iff S i j₀).mp (hj₀ ▸ h1e)
  subst hj₀i
  rw [hj₀, hQ', Ideal.comap_comap, ← halg, hQ]

end Abstract

section DiamondTop

variable (M : ℕ) [NeZero M] (A : Type) [AddCommGroup A]

end DiamondTop

section Hecke

variable (M : ℕ) [NeZero M] (S : Set ℕ) (𝒪 : Type) [CommRing 𝒪] (k : Type) [Field k] [Algebra 𝒪 k]
  (hcomm : ∀ g g' : Gen M S,
      opFamily M ⊤ S 𝒪 g * opFamily M ⊤ S 𝒪 g' = opFamily M ⊤ S 𝒪 g' * opFamily M ⊤ S 𝒪 g)
  (θbar : Gen M S → k)

local notation3 "𝕋" => (CohCarrier.hdata M ⊤ S 𝒪 k hcomm θbar).opSubalgebra

noncomputable def gOp (g : Gen M S) : ↥𝕋 :=
  ⟨(hdata M ⊤ S 𝒪 k hcomm θbar).op g, Algebra.subset_adjoin (Set.mem_range_self g)⟩

@[scoped simp] theorem coe_gOp (g : Gen M S) :
    ((gOp M S 𝒪 k hcomm θbar g : ↥𝕋) : Module.End 𝒪 (H1 M ⊤ 𝒪)) = opFamily M ⊤ S 𝒪 g := rfl

theorem subalg_smul_def (b : ↥𝕋) (m : H1 M ⊤ 𝒪) :
    b • m = (b : Module.End 𝒪 (H1 M ⊤ 𝒪)) m := rfl

theorem isIntegral_of_algHom [IsNoetherianRing 𝒪] {F : Type} [CommRing F] [Algebra 𝒪 F]
    (ψ : F →ₐ[𝒪] ↥𝕋) :
    ∀ b : ↥𝕋, ∃ p : Polynomial F, p.Monic ∧ Polynomial.eval₂ (ψ : F →+* ↥𝕋) b p = 0 := by
  haveI : Module.Finite 𝒪 (H1 M ⊤ 𝒪) := H1_moduleFinite M ⊤ 𝒪 𝒪
  intro b
  obtain ⟨p, hp, hpb⟩ := LinearMap.exists_monic_and_aeval_eq_zero 𝒪 (b : Module.End 𝒪 (H1 M ⊤ 𝒪))
  have hb : Polynomial.aeval b p = 0 := by
    apply Subtype.ext
    show (Subalgebra.val _) (Polynomial.aeval b p) = 0
    rw [← Polynomial.aeval_algHom_apply]
    exact hpb
  refine ⟨p.map (algebraMap 𝒪 F), hp.map _, ?_⟩
  rw [Polynomial.eval₂_map, AlgHom.comp_algebraMap, ← Polynomial.aeval_def, hb]

variable (Sp : IharaLemma.IdempotentSplitting ↥(CohCarrier.hdata M ⊤ S 𝒪 k hcomm θbar).opSubalgebra)
  (i₀ : Fin Sp.n)

noncomputable def toCornerAlg : ↥𝕋 →ₐ[𝒪] Sp.CornerRing i₀ where
  toFun := Sp.toCornerRing i₀
  map_one' := map_one _
  map_mul' := map_mul _
  map_zero' := map_zero _
  map_add' := map_add _
  commutes' _ := rfl

@[scoped simp] theorem toCornerAlg_apply (b : ↥𝕋) : toCornerAlg M S 𝒪 k hcomm θbar Sp i₀ b = Sp.toCornerRing i₀ b := rfl

variable (πk : Sp.CornerRing i₀ →ₐ[𝒪] k)

theorem toCornerRing_one_sub_e : Sp.toCornerRing i₀ (1 - Sp.e i₀) = 0 := by
  apply Subtype.ext
  rw [IdempotentSplitting.coe_toCornerRing]
  show Sp.e i₀ * (1 - Sp.e i₀) * Sp.e i₀ = 0
  linear_combination (-Sp.e i₀) * (Sp.idem i₀).eq

theorem 𝔪_eq_ker (hk : Function.Surjective (algebraMap 𝒪 k)) :
    Sp.𝔪 i₀ = RingHom.ker (πk.comp (toCornerAlg M S 𝒪 k hcomm θbar Sp i₀)) := by
  set χ : ↥𝕋 →ₐ[𝒪] k := πk.comp (toCornerAlg M S 𝒪 k hcomm θbar Sp i₀) with hχ
  have hsurj : Function.Surjective χ := fun x => by
    obtain ⟨r, rfl⟩ := hk x
    exact ⟨algebraMap 𝒪 _ r, χ.commutes r⟩
  haveI hmax : (RingHom.ker χ).IsMaximal := RingHom.ker_isMaximal_of_surjective χ hsurj
  obtain ⟨j, hj⟩ := Sp.exists_eq _ hmax
  have h1e : (1 : ↥𝕋) - Sp.e i₀ ∈ RingHom.ker χ := by
    rw [RingHom.mem_ker, hχ, AlgHom.comp_apply, toCornerAlg_apply, toCornerRing_one_sub_e, map_zero]
  rw [← hj] at h1e ⊢
  rw [(one_sub_e_mem_iff Sp i₀ j).mp h1e]

theorem comap_𝔪_eq_ker_aeval (hk : Function.Surjective (algebraMap 𝒪 k)) {G : Type}
    (ψ : MvPolynomial G 𝒪 →ₐ[𝒪] ↥𝕋) :
    (Sp.𝔪 i₀).comap ψ =
      RingHom.ker (MvPolynomial.aeval (R := 𝒪)
        (fun g => πk (Sp.toCornerRing i₀ (ψ (MvPolynomial.X g))))) := by
  have hfun : (πk.comp (toCornerAlg M S 𝒪 k hcomm θbar Sp i₀)).comp ψ =
      MvPolynomial.aeval (R := 𝒪) (fun g => πk (Sp.toCornerRing i₀ (ψ (MvPolynomial.X g)))) := by
    apply MvPolynomial.algHom_ext
    intro g
    rw [MvPolynomial.aeval_X, AlgHom.comp_apply, AlgHom.comp_apply, toCornerAlg_apply]
  rw [𝔪_eq_ker M S 𝒪 k hcomm θbar Sp i₀ πk hk, ← hfun]
  ext f
  simp only [Ideal.mem_comap, RingHom.mem_ker, AlgHom.comp_apply]

end Hecke

section Vanish

open IharaLemma Polynomial

variable {B : Type} [CommRing B] (S : IdempotentSplitting B)
  {M : Type} [AddCommGroup M] [Module B M]
  {F : Type} [CommRing F] {B' : Type} [CommRing B'] (S' : IdempotentSplitting B')
  {M' : Type} [AddCommGroup M'] [Module B' M']

theorem map_eq_zero_of_forall_comap_ne (ψ : F →+* B) (ψ' : F →+* B')
    (hψ : ∀ b : B, ∃ p : Polynomial F, p.Monic ∧ Polynomial.eval₂ ψ b p = 0)
    (hψ' : ∀ b : B', ∃ p : Polynomial F, p.Monic ∧ Polynomial.eval₂ ψ' b p = 0)
    (i : Fin S.n) (hne : ∀ j : Fin S'.n, (S'.𝔪 j).comap ψ' ≠ (S.𝔪 i).comap ψ)
    (w : M →+ M') (hw : ∀ (f : F) (v : M), w (ψ f • v) = ψ' f • w v)
    (v : M) (hv : v ∈ cornerSubmodule (M := M) (S.e i)) :
    w v = 0 := by

  have hkill : ∀ j : Fin S'.n, S'.e j • w v = 0 := by
    intro j
    have hex : ∃ g : F, ψ g ∈ Ideal.span {1 - S.e i} ∧ ψ' g ∉ S'.𝔪 j := by
      by_contra hne'
      push Not at hne'
      have hle : (Ideal.span {1 - S.e i}).comap ψ ≤ (S'.𝔪 j).comap ψ' := fun g hg => hne' g hg
      haveI hPmax : ((S'.𝔪 j).comap ψ').IsMaximal :=
        Ideal.isMaximal_comap_of_isIntegral_of_isMaximal' ψ' hψ' (S'.𝔪 j)
      exact hne j (comap_eq_of_span_le S ψ hψ i ((S'.𝔪 j).comap ψ') hle).symm
    obtain ⟨g, hg, hg'⟩ := hex
    obtain ⟨b, hb⟩ := Ideal.mem_span_singleton'.mp hg
    refine e_smul_eq_zero_of_smul_eq_zero S' j hg' ?_
    rw [← hw, ← hb]
    have hv' : (1 - S.e i) • v = 0 := by
      rw [sub_smul, one_smul, (mem_cornerSubmodule_iff _ (S.idem i) v).mp hv, sub_self]
    rw [mul_smul, hv', smul_zero, map_zero]
  have hsum : ∑ j, S'.e j = 1 := S'.coi.complete
  calc w v = (∑ j, S'.e j) • w v := by rw [hsum, one_smul]
    _ = ∑ j, S'.e j • w v := Finset.sum_smul
    _ = 0 := Finset.sum_eq_zero fun j _ => hkill j

end Vanish

section TwoLevels

open CohCarrier

variable (M q : ℕ) [NeZero M] [NeZero q]
  (h1 : LevelLE M (M * q) (⊤ : Subgroup (ZMod M)ˣ) (⊤ : Subgroup (ZMod (M * q))ˣ) 1)
  (hq' : LevelLE M (M * q) (⊤ : Subgroup (ZMod M)ˣ) (⊤ : Subgroup (ZMod (M * q))ˣ) q)
  (S : Set ℕ) (𝒪 : Type) [CommRing 𝒪] (k : Type) [Field k] [Algebra 𝒪 k]
  (hcomm : ∀ g g' : Gen (M * q) S,
      opFamily (M * q) ⊤ S 𝒪 g * opFamily (M * q) ⊤ S 𝒪 g' =
        opFamily (M * q) ⊤ S 𝒪 g' * opFamily (M * q) ⊤ S 𝒪 g)
  (hcommM : ∀ g g' : Gen M S,
      opFamily M ⊤ S 𝒪 g * opFamily M ⊤ S 𝒪 g' = opFamily M ⊤ S 𝒪 g' * opFamily M ⊤ S 𝒪 g)
  (θbar : Gen (M * q) S → k) (θbarM : Gen M S → k)

local notation3 "𝕋" => (CohCarrier.hdata (M * q) ⊤ S 𝒪 k hcomm θbar).opSubalgebra
local notation3 "𝕋M" => (CohCarrier.hdata M ⊤ S 𝒪 k hcommM θbarM).opSubalgebra

noncomputable def τ : Gen (M * q) S → ↥𝕋
  | .T ℓ hℓ hℓS hℓM => gOp (M * q) S 𝒪 k hcomm θbar (.T ℓ hℓ hℓS hℓM)
  | .U _ _ _ => 0
  | .dia _ => 1

noncomputable def τM : Gen (M * q) S → ↥𝕋M
  | .T ℓ hℓ hℓS hℓM => gOp M S 𝒪 k hcommM θbarM (.T ℓ hℓ hℓS (fun h => hℓM (h.mul_right _)))
  | .U _ _ _ => 0
  | .dia _ => 1

noncomputable def ψ : MvPolynomial (Gen (M * q) S) 𝒪 →ₐ[𝒪] ↥𝕋 := MvPolynomial.aeval (τ M q S 𝒪 k hcomm θbar)

noncomputable def ψM : MvPolynomial (Gen (M * q) S) 𝒪 →ₐ[𝒪] ↥𝕋M :=
  MvPolynomial.aeval (τM M q S 𝒪 k hcommM θbarM)

theorem ψ_X (g : Gen (M * q) S) : ψ M q S 𝒪 k hcomm θbar (MvPolynomial.X g) = τ M q S 𝒪 k hcomm θbar g := by
  simp [ψ]

theorem ψM_X (g : Gen (M * q) S) :
    ψM M q S 𝒪 k hcommM θbarM (MvPolynomial.X g) = τM M q S 𝒪 k hcommM θbarM g := by
  simp [ψM]

theorem ψ_C (r : 𝒪) : ψ M q S 𝒪 k hcomm θbar (MvPolynomial.C r) = algebraMap 𝒪 ↥𝕋 r :=
  MvPolynomial.aeval_C _ r

theorem ψM_C (r : 𝒪) : ψM M q S 𝒪 k hcommM θbarM (MvPolynomial.C r) = algebraMap 𝒪 ↥𝕋M r :=
  MvPolynomial.aeval_C _ r

def θan : Gen (M * q) S → k
  | .T ℓ hℓ hℓS hℓM => θbar (.T ℓ hℓ hℓS hℓM)
  | .U _ _ _ => 0
  | .dia _ => 1

variable (Sp : IharaLemma.IdempotentSplitting ↥(CohCarrier.hdata (M * q) ⊤ S 𝒪 k hcomm θbar).opSubalgebra)
  (i₀ : Fin Sp.n) (πk : Sp.CornerRing i₀ →ₐ[𝒪] k)
  (hπk : ∀ g : Gen (M * q) S, πk (Sp.toCornerRing i₀
    ⟨(hdata (M * q) ⊤ S 𝒪 k hcomm θbar).op g, Algebra.subset_adjoin (Set.mem_range_self g)⟩) = θbar g)

include hπk in
theorem πk_τ_eq (g : Gen (M * q) S) :
    πk (Sp.toCornerRing i₀ (τ M q S 𝒪 k hcomm θbar g)) = θan M q S k θbar g := by
  cases g with
  | T ℓ hℓ hℓS hℓM => exact hπk _
  | U ℓ hℓ hℓM =>
    show πk (Sp.toCornerRing i₀ 0) = 0
    rw [RingHom.map_zero, map_zero]
  | dia d =>
    show πk (Sp.toCornerRing i₀ 1) = 1
    rw [RingHom.map_one, map_one]

include hπk in

theorem comap_ψ_eq (hk : Function.Surjective (algebraMap 𝒪 k)) :
    (Sp.𝔪 i₀).comap (ψ M q S 𝒪 k hcomm θbar).toRingHom =
      RingHom.ker (MvPolynomial.aeval (R := 𝒪) (θan M q S k θbar)).toRingHom := by
  have H := comap_𝔪_eq_ker_aeval (M * q) S 𝒪 k hcomm θbar Sp i₀ πk hk (ψ M q S 𝒪 k hcomm θbar)
  have hfg : (fun g => πk (Sp.toCornerRing i₀ (ψ M q S 𝒪 k hcomm θbar (MvPolynomial.X g)))) =
      θan M q S k θbar := by
    funext g
    rw [ψ_X, πk_τ_eq M q S 𝒪 k hcomm θbar Sp i₀ πk hπk]
  rw [hfg] at H
  ext f
  exact SetLike.ext_iff.mp H f

theorem jDeg_τ_smul (d : ℕ) [NeZero d] (hd : LevelLE M (M * q) ⊤ ⊤ d) (hdq : d ∣ q)
    (g : Gen (M * q) S) (y : H1 (M * q) ⊤ 𝒪) :
    jDeg M (M * q) ⊤ ⊤ d 𝒪 hd ((τ M q S 𝒪 k hcomm θbar g) • y) =
      (τM M q S 𝒪 k hcommM θbarM g) • jDeg M (M * q) ⊤ ⊤ d 𝒪 hd y := by
  cases g with
  | T ℓ hℓ hℓS hℓMq =>
    haveI : NeZero ℓ := ⟨hℓ.ne_zero⟩
    have hℓq : ¬ ℓ ∣ q := fun h => hℓMq (Dvd.dvd.mul_left h M)
    have hcop : Nat.Coprime ℓ d :=
      (Nat.Coprime.coprime_dvd_right hdq ((Nat.Prime.coprime_iff_not_dvd hℓ).mpr hℓq))
    show jDeg M (M * q) ⊤ ⊤ d 𝒪 hd (heckeT (M * q) ⊤ ℓ 𝒪 y) = heckeT M ⊤ ℓ 𝒪 (jDeg M (M * q) ⊤ ⊤ d 𝒪 hd y)
    exact (jDeg_heckeT_comm_flat hd hcop hℓ hℓMq y).symm
  | U ℓ hℓ hℓM =>
    show jDeg M (M * q) ⊤ ⊤ d 𝒪 hd ((0 : ↥𝕋) • y) = (0 : ↥𝕋M) • _
    rw [zero_smul, zero_smul, map_zero]
  | dia e =>
    show jDeg M (M * q) ⊤ ⊤ d 𝒪 hd ((1 : ↥𝕋) • y) = (1 : ↥𝕋M) • _
    rw [one_smul, one_smul]

set_option maxHeartbeats 16000000 in

theorem jDeg_ψ_smul (d : ℕ) [NeZero d] (hd : LevelLE M (M * q) ⊤ ⊤ d) (hdq : d ∣ q)
    (f : MvPolynomial (Gen (M * q) S) 𝒪) (y : H1 (M * q) ⊤ 𝒪) :
    jDeg M (M * q) ⊤ ⊤ d 𝒪 hd ((ψ M q S 𝒪 k hcomm θbar f) • y) =
      (ψM M q S 𝒪 k hcommM θbarM f) • jDeg M (M * q) ⊤ ⊤ d 𝒪 hd y := by
  induction f using MvPolynomial.induction_on generalizing y with
  | C r =>
    rw [ψ_C, ψM_C, algebraMap_smul, algebraMap_smul]
    exact (jDegL M (M * q) ⊤ ⊤ d 𝒪 𝒪 hd).map_smul r y
  | add p p' hp hp' =>
    rw [map_add, map_add, add_smul, add_smul, map_add, hp, hp']
  | mul_X p g hp =>
    rw [map_mul, map_mul, ψ_X, ψM_X, subalg_smul_def, Subalgebra.coe_mul, Module.End.mul_apply,
      ← subalg_smul_def, ← subalg_smul_def, hp, jDeg_τ_smul M q S 𝒪 k hcomm hcommM θbar θbarM d hd hdq,
      subalg_smul_def, subalg_smul_def _ _ _ _ _ _ (_ * _), Subalgebra.coe_mul, Module.End.mul_apply]
    rfl

variable (SpM : IharaLemma.IdempotentSplitting ↥(CohCarrier.hdata M ⊤ S 𝒪 k hcommM θbarM).opSubalgebra)

set_option maxHeartbeats 16000000 in
include hπk in

theorem jDeg_eq_zero [IsNoetherianRing 𝒪] (hk : Function.Surjective (algebraMap 𝒪 k))
    (hne : ∀ i' : Fin SpM.n, ∃ f : MvPolynomial (Gen (M * q) S) 𝒪,
      MvPolynomial.aeval (θan M q S k θbar) f = 0 ∧ ψM M q S 𝒪 k hcommM θbarM f ∉ SpM.𝔪 i')
    (d : ℕ) [NeZero d] (hd : LevelLE M (M * q) ⊤ ⊤ d) (hdq : d ∣ q)
    (v : H1 (M * q) ⊤ 𝒪) (hv : v ∈ IharaLemma.cornerSubmodule (M := H1 (M * q) ⊤ 𝒪) (Sp.e i₀)) :
    jDeg M (M * q) ⊤ ⊤ d 𝒪 hd v = 0 := by
  refine map_eq_zero_of_forall_comap_ne Sp SpM (ψ M q S 𝒪 k hcomm θbar).toRingHom
    (ψM M q S 𝒪 k hcommM θbarM).toRingHom
    (isIntegral_of_algHom (M * q) S 𝒪 k hcomm θbar (ψ M q S 𝒪 k hcomm θbar))
    (isIntegral_of_algHom M S 𝒪 k hcommM θbarM (ψM M q S 𝒪 k hcommM θbarM))
    i₀ ?_ (jDegL M (M * q) ⊤ ⊤ d 𝒪 𝒪 hd).toAddMonoidHom
    (fun f y => jDeg_ψ_smul M q S 𝒪 k hcomm hcommM θbar θbarM d hd hdq f y) v hv
  intro j hj
  obtain ⟨f, hf0, hfj⟩ := hne j
  apply hfj
  have : f ∈ (Sp.𝔪 i₀).comap (ψ M q S 𝒪 k hcomm θbar).toRingHom := by
    rw [comap_ψ_eq M q S 𝒪 k hcomm θbar Sp i₀ πk hπk hk]
    exact hf0
  rw [← hj] at this
  exact this

end TwoLevels

end TraceVanishSol
p2m_reactivate "P2MW.S_CohCarrier_jDeg_apply_eq_zero_of_mem_cornerSubmodule_of_forall_notMem.TraceVanishSol"

set_option maxHeartbeats 16000000 in
open scoped IsMulCommutative in
theorem solution
    (M q : ℕ) [NeZero M] [NeZero q]
    (h1 : CohCarrier.LevelLE M (M * q) (⊤ : Subgroup (ZMod M)ˣ) (⊤ : Subgroup (ZMod (M * q))ˣ) 1)
    (hq' : CohCarrier.LevelLE M (M * q) (⊤ : Subgroup (ZMod M)ˣ) (⊤ : Subgroup (ZMod (M * q))ˣ) q)
    (S : Set ℕ)
    (𝒪 : Type) [CommRing 𝒪] [IsLocalRing 𝒪] [IsNoetherianRing 𝒪]
    (hcomm : ∀ g g' : CohCarrier.Gen (M * q) S,
      CohCarrier.opFamily (M * q) ⊤ S 𝒪 g * CohCarrier.opFamily (M * q) ⊤ S 𝒪 g' =
        CohCarrier.opFamily (M * q) ⊤ S 𝒪 g' * CohCarrier.opFamily (M * q) ⊤ S 𝒪 g)
    (hcommM : ∀ g g' : CohCarrier.Gen M S,
      CohCarrier.opFamily M ⊤ S 𝒪 g * CohCarrier.opFamily M ⊤ S 𝒪 g' =
        CohCarrier.opFamily M ⊤ S 𝒪 g' * CohCarrier.opFamily M ⊤ S 𝒪 g)
    (θbar : CohCarrier.Gen (M * q) S → IsLocalRing.ResidueField 𝒪)
    (θbarM : CohCarrier.Gen M S → IsLocalRing.ResidueField 𝒪)

    (Sp : IharaLemma.IdempotentSplitting
      ↥(CohCarrier.hdata (M * q) ⊤ S 𝒪 (IsLocalRing.ResidueField 𝒪) hcomm θbar).opSubalgebra)
    (i₀ : Fin Sp.n) (πk : Sp.CornerRing i₀ →ₐ[𝒪] IsLocalRing.ResidueField 𝒪)
    (hπk : ∀ g : CohCarrier.Gen (M * q) S, πk (Sp.toCornerRing i₀
      ⟨(CohCarrier.hdata (M * q) ⊤ S 𝒪 (IsLocalRing.ResidueField 𝒪) hcomm θbar).op g,
        Algebra.subset_adjoin (Set.mem_range_self g)⟩) = θbar g)

    (SpM : IharaLemma.IdempotentSplitting
      ↥(CohCarrier.hdata M ⊤ S 𝒪 (IsLocalRing.ResidueField 𝒪) hcommM θbarM).opSubalgebra)
    (hne : ∀ i' : Fin SpM.n,
      ∃ f : MvPolynomial {ℓ : ℕ // ℓ.Prime ∧ ℓ ∉ S ∧ ¬ ℓ ∣ M * q} 𝒪,
        MvPolynomial.aeval (R := 𝒪)
            (fun ℓ => θbar (CohCarrier.Gen.T ℓ.1 ℓ.2.1 ℓ.2.2.1 ℓ.2.2.2)) f = 0 ∧
        MvPolynomial.aeval (R := 𝒪)
            (fun ℓ => (⟨(CohCarrier.hdata M ⊤ S 𝒪 (IsLocalRing.ResidueField 𝒪) hcommM θbarM).op
                (CohCarrier.Gen.T ℓ.1 ℓ.2.1 ℓ.2.2.1 (fun h => ℓ.2.2.2 (Dvd.dvd.mul_right h q))),
              Algebra.subset_adjoin (Set.mem_range_self _)⟩ :
              ↥(CohCarrier.hdata M ⊤ S 𝒪 (IsLocalRing.ResidueField 𝒪) hcommM θbarM).opSubalgebra)) f
          ∉ SpM.𝔪 i')
    (v : CohCarrier.H1 (M * q) ⊤ 𝒪)
    (hv : v ∈ IharaLemma.cornerSubmodule (M := CohCarrier.H1 (M * q) ⊤ 𝒪) (Sp.e i₀)) :
    CohCarrier.jDeg M (M * q) ⊤ ⊤ 1 𝒪 h1 v = 0 ∧ CohCarrier.jDeg M (M * q) ⊤ ⊤ q 𝒪 hq' v = 0 := by

  have hne' : ∀ i' : Fin SpM.n, ∃ f : MvPolynomial (CohCarrier.Gen (M * q) S) 𝒪,
      MvPolynomial.aeval (TraceVanishSol.θan M q S (IsLocalRing.ResidueField 𝒪) θbar) f = 0 ∧
        TraceVanishSol.ψM M q S 𝒪 (IsLocalRing.ResidueField 𝒪) hcommM θbarM f ∉ SpM.𝔪 i' := by
    intro i'
    obtain ⟨f, hf0, hfj⟩ := hne i'
    let ren : MvPolynomial {ℓ : ℕ // ℓ.Prime ∧ ℓ ∉ S ∧ ¬ ℓ ∣ M * q} 𝒪 →ₐ[𝒪]
        MvPolynomial (CohCarrier.Gen (M * q) S) 𝒪 :=
      MvPolynomial.rename (fun ℓ => CohCarrier.Gen.T ℓ.1 ℓ.2.1 ℓ.2.2.1 ℓ.2.2.2)
    refine ⟨ren f, ?_, ?_⟩
    · rw [MvPolynomial.aeval_rename]
      exact hf0
    · show MvPolynomial.aeval _ (MvPolynomial.rename _ f) ∉ _
      rw [MvPolynomial.aeval_rename]
      exact hfj
  exact ⟨TraceVanishSol.jDeg_eq_zero M q S 𝒪 (IsLocalRing.ResidueField 𝒪) hcomm hcommM θbar θbarM
      Sp i₀ πk hπk SpM IsLocalRing.residue_surjective hne' 1 h1 (one_dvd q) v hv,
    TraceVanishSol.jDeg_eq_zero M q S 𝒪 (IsLocalRing.ResidueField 𝒪) hcomm hcommM θbar θbarM
      Sp i₀ πk hπk SpM IsLocalRing.residue_surjective hne' q hq' (dvd_refl q) v hv⟩

end
p2m_reactivate "P2MW.S_CohCarrier_jDeg_apply_eq_zero_of_mem_cornerSubmodule_of_forall_notMem.TraceVanishSol"
