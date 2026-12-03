import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Sifted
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.OrderOfVanishing.Noetherian
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.DiscreteValuationRing
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.SumsOfSquares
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
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.OrderOfVanishing.Basic
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.RingTheory.WittVector.Domain
import Mathlib.RingTheory.WittVector.MulCoeff
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WittVector_exists_det_eq_mul_pow_iff_length_quotient_range_mulVecLin_eq

set_option autoImplicit false

open scoped PadicInt Padic

namespace Ws23DescentIndex

open Module Matrix

section length_top

variable {R : Type*} [CommRing R]

theorem length_self_eq_top_of_irreducible {ϖ : R} [IsPrincipalIdealRing R]
    (hϖ : Irreducible ϖ) (h0 : ϖ ∈ nonZeroDivisors R) : Module.length R R = ⊤ := by
  by_contra hne
  obtain ⟨n, hn⟩ := ENat.ne_top_iff_exists.mp hne
  have key : ((n + 1 : ℕ) : ℕ∞) ≤ Module.length R R := by
    rw [← Ring.ord_zero R]
    calc ((n + 1 : ℕ) : ℕ∞) = (n + 1) • Ring.ord R ϖ := by
            rw [Ring.ord_of_irreducible hϖ]; simp
      _ = Ring.ord R (ϖ ^ (n + 1)) := (Ring.ord_pow h0 _).symm
      _ ≤ Ring.ord R 0 := Ring.ord_le_ord_of_dvd (dvd_zero _)
  rw [← hn] at key
  have : n + 1 ≤ n := by exact_mod_cast key
  omega

variable [IsDomain R] {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem length_quotient_range_mulVecLin_eq_top (A : Matrix ι ι R) (hA : A.det = 0)
    (hR : Module.length R R = ⊤) :
    Module.length R ((ι → R) ⧸ LinearMap.range A.mulVecLin) = ⊤ := by
  classical
  obtain ⟨w, hw0, hw⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr
    (show A.transpose.det = 0 by rw [Matrix.det_transpose]; exact hA)
  have hwA : Matrix.vecMul w A = 0 := by rwa [Matrix.mulVec_transpose] at hw
  obtain ⟨i, hi⟩ : ∃ i, w i ≠ 0 := by
    by_contra h
    push Not at h
    exact hw0 (funext h)
  let φ : (ι → R) →ₗ[R] R :=
    { toFun := fun v => w ⬝ᵥ v
      map_add' := fun x y => dotProduct_add w x y
      map_smul' := fun r x => by simp [dotProduct_smul] }
  have hφ : ∀ v, φ v = w ⬝ᵥ v := fun _ => rfl
  have hφN : LinearMap.range A.mulVecLin ≤ LinearMap.ker φ := by
    rintro _ ⟨v, rfl⟩
    rw [LinearMap.mem_ker, hφ, Matrix.mulVecLin_apply, dotProduct_mulVec, hwA,
      zero_dotProduct]
  let ψ := (LinearMap.range A.mulVecLin).liftQ φ hφN
  have hsub : Submodule.span R {w i} ≤ LinearMap.range ψ := by
    rw [Submodule.span_le]
    rintro _ rfl
    refine ⟨Submodule.Quotient.mk (Pi.single i 1), ?_⟩
    simp only [ψ, Submodule.liftQ_apply, hφ, dotProduct_single, mul_one]
  have e1 : R ≃ₗ[R] Submodule.span R {w i} := LinearEquiv.toSpanNonzeroSingleton R R (w i) hi
  have hle : Module.length R R ≤ Module.length R ((ι → R) ⧸ LinearMap.range A.mulVecLin) :=
    calc Module.length R R = Module.length R (Submodule.span R {w i}) := e1.length_eq
      _ ≤ Module.length R (LinearMap.range ψ) :=
          Module.length_le_of_injective (Submodule.inclusion hsub) (Submodule.inclusion_injective hsub)
      _ ≤ Module.length R ((ι → R) ⧸ LinearMap.range A.mulVecLin) :=
          Module.length_le_of_surjective ψ.rangeRestrict ψ.surjective_rangeRestrict
  rw [hR, top_le_iff] at hle
  exact hle

end length_top

section PID

variable {R : Type*} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem sum_ord_eq_ord_prod (a : ι → R) (ha : ∀ i, a i ≠ 0) (s : Finset ι) :
    ∑ i ∈ s, Ring.ord R (a i) = Ring.ord R (∏ i ∈ s, a i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert j s hj ih =>
    rw [Finset.sum_insert hj, Finset.prod_insert hj, ih,
      Ring.ord_mul' R (mem_nonZeroDivisors_of_ne_zero (ha j))]

theorem associated_det_prod_smithNormalFormCoeffs {M : Type*} [AddCommGroup M] [Module R M]
    (b : Basis ι R M) (f : M →ₗ[R] M) (hf : Function.Injective f)
    (h : Module.finrank R (LinearMap.range f) = Module.finrank R M) :
    Associated (LinearMap.det f) (∏ i, Submodule.smithNormalFormCoeffs b h i) := by
  classical
  set a := Submodule.smithNormalFormCoeffs b h with ha
  set bM := Submodule.smithNormalFormTopBasis b h with hbM
  set bN := Submodule.smithNormalFormBotBasis b h with hbN
  have hbN' : ∀ i, (bN i : M) = a i • bM i := Submodule.smithNormalFormBotBasis_def b h
  let φ : M ≃ₗ[R] LinearMap.range f := LinearEquiv.ofInjective f hf
  let b'' : Basis ι R M := bN.map φ.symm
  let e : M ≃ₗ[R] M := bM.equiv b'' (Equiv.refl ι)
  have hfφ : ∀ y : LinearMap.range f, f (φ.symm y) = (y : M) := by
    intro y
    have := LinearEquiv.ofInjective_apply f (h := hf) (φ.symm y)
    rw [LinearEquiv.apply_symm_apply] at this
    exact this.symm
  have key : ∀ x, (Matrix.toLin bM bM (Matrix.diagonal a)) x = f (e x) := by
    suffices hh : Matrix.toLin bM bM (Matrix.diagonal a) = f ∘ₗ (e : M →ₗ[R] M) from
      fun x => by rw [hh]; rfl
    refine bM.ext fun i => ?_
    rw [LinearMap.comp_apply, LinearEquiv.coe_coe, Matrix.toLin_self]
    have : ∑ j, Matrix.diagonal a j i • bM j = a i • bM i := by
      rw [Finset.sum_eq_single i]
      · rw [Matrix.diagonal_apply_eq]
      · intro j _ hji
        rw [Matrix.diagonal_apply_ne _ hji, zero_smul]
      · intro hi
        exact absurd (Finset.mem_univ i) hi
    rw [this, show e (bM i) = b'' i from bM.equiv_apply i b'' (Equiv.refl ι),
      show b'' i = φ.symm (bN i) from bN.map_apply φ.symm i, hfφ, hbN']
  have := LinearMap.associated_det_of_eq_comp e (Matrix.toLin bM bM (Matrix.diagonal a)) f key
  rw [LinearMap.det_toLin, Matrix.det_diagonal] at this
  exact this.symm

theorem length_quotient_range_mulVecLin_eq_ord (A : Matrix ι ι R) (hA : A.det ≠ 0) :
    Module.length R ((ι → R) ⧸ LinearMap.range A.mulVecLin) = Ring.ord R A.det := by
  classical
  have hinj : Function.Injective A.mulVecLin := by
    rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff]
    intro v hv
    by_contra hv0
    exact hA (Matrix.exists_mulVec_eq_zero_iff.mp ⟨v, hv0, by simpa using hv⟩)
  have hrank : Module.finrank R (LinearMap.range A.mulVecLin) = Module.finrank R (ι → R) :=
    LinearMap.finrank_range_of_inj hinj
  let b : Basis ι R (ι → R) := Pi.basisFun R ι
  have e := Submodule.quotientEquivPiSpan (LinearMap.range A.mulVecLin) b hrank
  have h1 : Module.length R ((ι → R) ⧸ LinearMap.range A.mulVecLin) =
      ∑ i, Ring.ord R (Submodule.smithNormalFormCoeffs b hrank i) := by
    rw [e.length_eq, Module.length_pi_of_fintype]
    rfl
  have h2 := sum_ord_eq_ord_prod (Submodule.smithNormalFormCoeffs b hrank)
    (Submodule.smithNormalFormCoeffs_ne_zero b hrank) Finset.univ
  have h3 : Associated A.det (∏ i, Submodule.smithNormalFormCoeffs b hrank i) := by
    have := associated_det_prod_smithNormalFormCoeffs b A.mulVecLin hinj hrank
    have hdet : LinearMap.det A.mulVecLin = A.det := by
      rw [← Matrix.toLin'_apply', LinearMap.det_toLin']
    rwa [hdet] at this
  rw [h1, h2, Ring.ord_eq_of_associated h3]

end PID

end Ws23DescentIndex

open Ws23DescentIndex

theorem solution
    (p : ℕ) [Fact p.Prime] (K : Type) [Field K] [CharP K p] [PerfectRing K p]
    (c : ℤ_[p] →+* WittVector p K) (γ : Matrix (Fin 2) (Fin 2) ℤ_[p]) (h : ℕ) :
    (∃ u : ℤ_[p]ˣ, γ.det = (u : ℤ_[p]) * (p : ℤ_[p]) ^ h) ↔
      Module.length (WittVector p K)
        ((Fin 2 → WittVector p K) ⧸ LinearMap.range (Matrix.mulVecLin (γ.map c))) = h := by
  have hp : Irreducible (p : WittVector p K) := WittVector.irreducible p
  have hp0 : (p : WittVector p K) ≠ 0 := hp.ne_zero
  have hp0' : (p : WittVector p K) ∈ nonZeroDivisors (WittVector p K) :=
    mem_nonZeroDivisors_of_ne_zero hp0
  have hdetmap : (γ.map c).det = c γ.det := by
    rw [← RingHom.mapMatrix_apply, RingHom.map_det]
  have fwd : ∀ (u : ℤ_[p]ˣ) (m : ℕ), γ.det = (u : ℤ_[p]) * (p : ℤ_[p]) ^ m →
      Module.length (WittVector p K)
        ((Fin 2 → WittVector p K) ⧸ LinearMap.range (Matrix.mulVecLin (γ.map c))) = m := by
    intro u m hγ
    have hd : (γ.map c).det = c u * (p : WittVector p K) ^ m := by
      rw [hdetmap, hγ, map_mul, map_pow, map_natCast]
    have hu : IsUnit (c (u : ℤ_[p])) := (Units.isUnit u).map c
    have hne : (γ.map c).det ≠ 0 := by
      rw [hd]; exact mul_ne_zero hu.ne_zero (pow_ne_zero _ hp0)
    rw [length_quotient_range_mulVecLin_eq_ord _ hne, hd, Ring.ord_mul_of_isUnit_left hu,
      Ring.ord_pow hp0', Ring.ord_of_irreducible hp]
    simp
  constructor
  · rintro ⟨u, hu⟩
    exact fwd u h hu
  · intro hlen
    by_cases hγ : γ.det = 0
    · exfalso
      have htop := length_quotient_range_mulVecLin_eq_top (γ.map c)
        (by rw [hdetmap, hγ, map_zero]) (length_self_eq_top_of_irreducible hp hp0')
      rw [htop] at hlen
      exact (ENat.coe_ne_top h) hlen.symm
    · refine ⟨PadicInt.unitCoeff hγ, ?_⟩
      have hspec := PadicInt.unitCoeff_spec hγ
      have hm := fwd _ _ hspec
      rw [hm] at hlen
      have hv : γ.det.valuation = h := by exact_mod_cast hlen
      rw [← hv]
      exact hspec

end S_WittVector_exists_det_eq_mul_pow_iff_length_quotient_range_mulVecLin_eq
end P2MW

-- merged from Theorems/Thm_WittVector_exists_det_eq_mul_pow_iff_length_quotient_range_mulVecLin_eq.lean
section
set_option autoImplicit false

open scoped PadicInt Padic

theorem WittVector.exists_det_eq_mul_pow_iff_length_quotient_range_mulVecLin_eq
    (p : ℕ) [Fact p.Prime] (K : Type) [Field K] [CharP K p] [PerfectRing K p]
    (c : ℤ_[p] →+* WittVector p K) (γ : Matrix (Fin 2) (Fin 2) ℤ_[p]) (h : ℕ) :
    (∃ u : ℤ_[p]ˣ, γ.det = (u : ℤ_[p]) * (p : ℤ_[p]) ^ h) ↔
      Module.length (WittVector p K)
        ((Fin 2 → WittVector p K) ⧸ LinearMap.range (Matrix.mulVecLin (γ.map c))) = h := by p2m_exact_reverting @_root_.P2MW.S_WittVector_exists_det_eq_mul_pow_iff_length_quotient_range_mulVecLin_eq.solution

end
