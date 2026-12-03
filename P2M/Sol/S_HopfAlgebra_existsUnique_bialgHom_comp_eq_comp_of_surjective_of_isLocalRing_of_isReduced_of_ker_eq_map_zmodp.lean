import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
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
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.HopfAlgebra.Quotient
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.FiniteType
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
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
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Quotient
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_HopfAlgebra_existsUnique_bialgHom_comp_eq_comp_of_surjective_of_isLocalRing_of_isReduced_of_ker_eq_map_zmodp

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

open scoped TensorProduct

namespace FunctConn

theorem exists_pow_pow_eq (p : ℕ) [Fact p.Prime] (E : Type) [CommRing E] [Algebra (ZMod p) E] [Module.Finite (ZMod p) E]
    [IsReduced E] [Nontrivial E] : ∃ R : ℕ, 0 < R ∧ ∀ y : E, y ^ p ^ R = y := by
  haveI : CharP E p := charP_of_injective_algebraMap (algebraMap (ZMod p) E).injective p
  haveI : Finite E := Module.finite_of_finite (ZMod p)
  have hinj : Function.Injective (frobenius E p) := frobenius_inj E p
  have hbij : Function.Bijective (frobenius E p) := Finite.injective_iff_bijective.mp hinj
  let σ : Equiv.Perm E := Equiv.ofBijective _ hbij
  refine ⟨orderOf σ, orderOf_pos σ, fun y => ?_⟩
  have h1 : (σ ^ orderOf σ) y = y := by rw [pow_orderOf_eq_one]; rfl
  have h2 : ∀ n : ℕ, (σ ^ n) y = y ^ p ^ n := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ', Equiv.Perm.mul_apply, ih]; show (frobenius E p) (y ^ p ^ n) = _; rw [frobenius_def, ← pow_mul, ← pow_succ]
  rw [← h2, h1]

theorem eq_zero_of_pow_eq_of_isNilpotent {A : Type} [CommRing A] {n : A} (hn : IsNilpotent n) {q : ℕ} (hq : 2 ≤ q)
    (h : n ^ q = n) : n = 0 := by
  obtain ⟨m, hm⟩ := hn
  have hiter : ∀ k : ℕ, n ^ q ^ k = n := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => rw [pow_succ, pow_mul, ih, h]
  have hle : m ≤ q ^ m := by
    calc m ≤ 2 ^ m := Nat.le_of_lt (Nat.lt_two_pow_self)
      _ ≤ q ^ m := Nat.pow_le_pow_left hq m
  have : n ^ q ^ m = 0 := by
    obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hle
    rw [hd, pow_add, hm, zero_mul]
  rw [← hiter m, this]

theorem bialgHom_eq_counit (p : ℕ) [Fact p.Prime]
    (Ge : Type) [CommRing Ge] [HopfAlgebra (ZMod p) Ge] [Module.Finite (ZMod p) Ge]
    (Gc : Type) [CommRing Gc] [HopfAlgebra (ZMod p) Gc] [Module.Finite (ZMod p) Gc]
    (hGc : IsLocalRing Gc) (hGe : IsReduced Ge) (φ : Ge →ₐc[ZMod p] Gc) (y : Ge) :
    φ y = algebraMap (ZMod p) Gc (Coalgebra.counit (R := ZMod p) y) := by
  haveI := hGc; haveI := hGe
  haveI : Nontrivial Ge := (Bialgebra.counitAlgHom (ZMod p) Ge : Ge →+* ZMod p).domain_nontrivial
  haveI : Nontrivial Gc := (Bialgebra.counitAlgHom (ZMod p) Gc : Gc →+* ZMod p).domain_nontrivial
  haveI : CharP Gc p := charP_of_injective_algebraMap (algebraMap (ZMod p) Gc).injective p
  haveI : IsArtinianRing Gc := isArtinian_of_tower (ZMod p) inferInstance
  have hzmod : ∀ (k : ℕ) (a : ZMod p), a ^ p ^ k = a := by
    intro k
    induction k with
    | zero => intro a; simp
    | succ k ih => intro a; rw [pow_succ, pow_mul, ih, ZMod.pow_card]
  obtain ⟨R, hR, hfix⟩ := exists_pow_pow_eq p Ge
  set z := φ y with hz
  set c := algebraMap (ZMod p) Gc (Coalgebra.counit (R := ZMod p) z) with hc
  set n := z - c with hn

  have hnm : n ∈ IsLocalRing.maximalIdeal Gc := by
    have hker : n ∈ RingHom.ker (Bialgebra.counitAlgHom (ZMod p) Gc) := by
      rw [RingHom.mem_ker, hn, map_sub]
      show Coalgebra.counit (R := ZMod p) z - Bialgebra.counitAlgHom (ZMod p) Gc (algebraMap (ZMod p) Gc _) = 0
      rw [AlgHom.commutes]; exact sub_self _
    exact IsLocalRing.le_maximalIdeal (RingHom.ker_ne_top _) hker
  have hnil : IsNilpotent n := by
    have hJ : IsNilpotent (IsLocalRing.maximalIdeal Gc) := by
      rw [← IsLocalRing.jacobson_eq_maximalIdeal ⊥ bot_ne_top]
      exact IsArtinianRing.isNilpotent_jacobson_bot
    obtain ⟨m, hm⟩ := hJ
    refine ⟨m, ?_⟩
    have : n ^ m ∈ (IsLocalRing.maximalIdeal Gc) ^ m := Ideal.pow_mem_pow hnm m
    rw [hm] at this
    exact Ideal.mem_bot.mp this

  have hzq : z ^ p ^ R = z := by rw [hz, ← map_pow, hfix]
  have hcq : c ^ p ^ R = c := by
    rw [hc, ← map_pow, hzmod]
  have hnq : n ^ p ^ R = n := by
    rw [hn, sub_pow_char_pow, hzq, hcq]
  have hn0 : n = 0 := by
    refine eq_zero_of_pow_eq_of_isNilpotent hnil ?_ hnq
    calc 2 ≤ p := (Fact.out : p.Prime).two_le
      _ = p ^ 1 := (pow_one p).symm
      _ ≤ p ^ R := Nat.pow_le_pow_right (Fact.out : p.Prime).pos hR
  have hzc : z = c := by rw [← sub_eq_zero, ← hn, hn0]
  rw [hzc, hc, hz]
  congr 1
  exact CoalgHomClass.counit_comp_apply φ y

end FunctConn

open FunctConn in
theorem solution
    (p : ℕ) [Fact p.Prime]
    (B : Type) [CommRing B] [HopfAlgebra (ZMod p) B] [Coalgebra.IsCocomm (ZMod p) B] [Module.Finite (ZMod p) B]
    (Gc : Type) [CommRing Gc] [HopfAlgebra (ZMod p) Gc] [Coalgebra.IsCocomm (ZMod p) Gc] [Module.Finite (ZMod p) Gc]
    (Ge : Type) [CommRing Ge] [HopfAlgebra (ZMod p) Ge] [Coalgebra.IsCocomm (ZMod p) Ge] [Module.Finite (ZMod p) Ge]

    (qc : B →ₐc[ZMod p] Gc) (σ : Ge →ₐc[ZMod p] B)
    (hGc : IsLocalRing Gc) (hGe : IsReduced Ge) (hqc : Function.Surjective qc)
    (hkerqc : RingHom.ker (qc : B →ₐ[ZMod p] Gc) =
      Ideal.map (σ : Ge →ₐ[ZMod p] B) (RingHom.ker (Bialgebra.counitAlgHom (ZMod p) Ge)))
    (g : B →ₐc[ZMod p] B) :
    ∃! gc : Gc →ₐc[ZMod p] Gc, gc.comp qc = qc.comp g := by
  classical
  haveI := hGc

  have hgI : RingHom.ker (qc : B →ₐ[ZMod p] Gc) ≤ (RingHom.ker (qc : B →ₐ[ZMod p] Gc)).comap (g : B →ₐ[ZMod p] B) := by
    rw [hkerqc, Ideal.map_le_iff_le_comap]
    intro y hy
    rw [Ideal.mem_comap, Ideal.mem_comap, ← hkerqc, RingHom.mem_ker]
    show qc (g (σ y)) = 0
    have := bialgHom_eq_counit p Ge Gc hGc hGe (qc.comp (g.comp σ)) y
    rw [BialgHom.comp_apply, BialgHom.comp_apply] at this
    rw [this]
    have hy0 : Coalgebra.counit (R := ZMod p) y = 0 := hy
    rw [hy0, map_zero]
  have hvan : ∀ x ∈ RingHom.ker (qc : B →ₐ[ZMod p] Gc), ((qc : B →ₐ[ZMod p] Gc).comp (g : B →ₐ[ZMod p] B)) x = 0 := by
    intro x hx
    have := hgI hx
    rwa [Ideal.mem_comap, RingHom.mem_ker] at this

  let e : (B ⧸ RingHom.ker (qc : B →ₐ[ZMod p] Gc)) ≃ₐ[ZMod p] Gc := Ideal.quotientKerAlgEquivOfSurjective hqc
  have he : ∀ b : B, e (Ideal.Quotient.mk _ b) = qc b := fun b => rfl
  let ga : Gc →ₐ[ZMod p] Gc :=
    (Ideal.Quotient.liftₐ (RingHom.ker (qc : B →ₐ[ZMod p] Gc)) ((qc : B →ₐ[ZMod p] Gc).comp (g : B →ₐ[ZMod p] B)) hvan).comp
      (e.symm : Gc →ₐ[ZMod p] B ⧸ RingHom.ker (qc : B →ₐ[ZMod p] Gc))
  have hga : ∀ b : B, ga (qc b) = qc (g b) := by
    intro b
    have h1 : e.symm (qc b) = Ideal.Quotient.mk _ b := by rw [← he, AlgEquiv.symm_apply_apply]
    show (Ideal.Quotient.liftₐ (RingHom.ker (qc : B →ₐ[ZMod p] Gc)) ((qc : B →ₐ[ZMod p] Gc).comp (g : B →ₐ[ZMod p] B)) hvan)
      (e.symm (qc b)) = qc (g b)
    rw [h1]
    rfl

  have hext : ∀ {T : Type} [CommRing T] [Algebra (ZMod p) T] (f f' : Gc →ₐ[ZMod p] T),
      (∀ b : B, f (qc b) = f' (qc b)) → f = f' := by
    intro T _ _ f f' hff'
    apply AlgHom.ext; intro z
    obtain ⟨b, rfl⟩ := hqc z
    exact hff' b
  have hqΔ : ∀ x : B, Bialgebra.comulAlgHom (ZMod p) Gc (qc x) =
      Algebra.TensorProduct.map (qc : B →ₐ[ZMod p] Gc) (qc : B →ₐ[ZMod p] Gc) (Bialgebra.comulAlgHom (ZMod p) B x) := by
    intro x
    have := DFunLike.congr_fun (BialgHomClass.map_comp_comulAlgHom qc) x
    exact this.symm
  have hgΔ : ∀ x : B, Bialgebra.comulAlgHom (ZMod p) B (g x) =
      Algebra.TensorProduct.map (g : B →ₐ[ZMod p] B) (g : B →ₐ[ZMod p] B) (Bialgebra.comulAlgHom (ZMod p) B x) := by
    intro x
    have := DFunLike.congr_fun (BialgHomClass.map_comp_comulAlgHom g) x
    exact this.symm

  let gc : Gc →ₐc[ZMod p] Gc :=
    BialgHom.ofAlgHom ga
      (by
        refine hext _ _ fun b => ?_
        rw [AlgHom.comp_apply, hga]
        show Coalgebra.counit (R := ZMod p) (qc (g b)) = Coalgebra.counit (R := ZMod p) (qc b)
        rw [CoalgHomClass.counit_comp_apply, CoalgHomClass.counit_comp_apply, CoalgHomClass.counit_comp_apply])
      (by
        refine hext _ _ fun b => ?_
        rw [AlgHom.comp_apply, AlgHom.comp_apply, hga, hqΔ, hqΔ, hgΔ, ← AlgHom.comp_apply (Algebra.TensorProduct.map ga ga),
          ← Algebra.TensorProduct.map_comp,
          ← AlgHom.comp_apply (Algebra.TensorProduct.map (qc : B →ₐ[ZMod p] Gc) (qc : B →ₐ[ZMod p] Gc)),
          ← Algebra.TensorProduct.map_comp]
        congr 2 <;> exact AlgHom.ext hga)
  refine ⟨gc, ?_, ?_⟩
  · apply BialgHom.coe_algHom_injective
    exact AlgHom.ext hga
  · intro gc' hgc'
    apply BialgHom.coe_algHom_injective
    refine hext _ _ fun b => ?_
    have := DFunLike.congr_fun hgc' b
    simp only [BialgHom.comp_apply] at this
    rw [show ((gc : Gc →ₐc[ZMod p] Gc) : Gc →ₐ[ZMod p] Gc) (qc b) = qc (g b) from hga b]
    exact this

end S_HopfAlgebra_existsUnique_bialgHom_comp_eq_comp_of_surjective_of_isLocalRing_of_isReduced_of_ker_eq_map_zmodp
end P2MW

-- merged from Theorems/Thm_HopfAlgebra_existsUnique_bialgHom_comp_eq_comp_of_surjective_of_isLocalRing_of_isReduced_of_ker_eq_map_zmodp.lean
section
set_option autoImplicit false

theorem HopfAlgebra.existsUnique_bialgHom_comp_eq_comp_of_surjective_of_isLocalRing_of_isReduced_of_ker_eq_map_zmodp
    (p : ℕ) [Fact p.Prime]
    (B : Type) [CommRing B] [HopfAlgebra (ZMod p) B] [Coalgebra.IsCocomm (ZMod p) B] [Module.Finite (ZMod p) B]
    (Gc : Type) [CommRing Gc] [HopfAlgebra (ZMod p) Gc] [Coalgebra.IsCocomm (ZMod p) Gc] [Module.Finite (ZMod p) Gc]
    (Ge : Type) [CommRing Ge] [HopfAlgebra (ZMod p) Ge] [Coalgebra.IsCocomm (ZMod p) Ge] [Module.Finite (ZMod p) Ge]

    (qc : B →ₐc[ZMod p] Gc) (σ : Ge →ₐc[ZMod p] B)
    (hGc : IsLocalRing Gc) (hGe : IsReduced Ge) (hqc : Function.Surjective qc)
    (hkerqc : RingHom.ker (qc : B →ₐ[ZMod p] Gc) =
      Ideal.map (σ : Ge →ₐ[ZMod p] B) (RingHom.ker (Bialgebra.counitAlgHom (ZMod p) Ge)))
    (g : B →ₐc[ZMod p] B) :
    ∃! gc : Gc →ₐc[ZMod p] Gc, gc.comp qc = qc.comp g := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_existsUnique_bialgHom_comp_eq_comp_of_surjective_of_isLocalRing_of_isReduced_of_ker_eq_map_zmodp.solution

end
