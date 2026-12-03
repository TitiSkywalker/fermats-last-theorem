import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.CharP.MixedCharZero
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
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
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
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
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.EnoughRootsOfUnity
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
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

namespace P2MW.S_HopfAlgebra_exists_constant_and_rootsOfUnity_models_of_rank

open TensorProduct

set_option linter.unusedSectionVars false

namespace HopfAlgebra
p2m_export "HopfAlgebra" "mk ofAlgHom mul_antipode_rTensor_comul mul_antipode_lTensor_comul"
namespace ConstMultModelsOfRank
p2m_open "HopfAlgebra"

section Const

variable (R : Type) [CommRing R] (ι : Type) [AddCommGroup ι] [Fintype ι] [DecidableEq ι]

abbrev e (i : ι) : ι → R := Pi.single i 1

lemma e_mul_e (i j : ι) : e R ι i * e R ι j = if i = j then e R ι i else 0 := by
  ext k
  by_cases h : i = j
  · subst h
    by_cases hk : k = i <;> simp [hk]
  · simp only [Pi.mul_apply, Pi.single_apply, if_neg h, Pi.zero_apply]
    by_cases hk : k = i
    · subst hk; simp [h]
    · simp [hk]

lemma sum_e : ∑ i, e R ι i = 1 := by
  have := Finset.univ_sum_single (fun _ : ι => (1 : R))
  exact this

noncomputable def comulLin : (ι → R) →ₗ[R] (ι → R) ⊗[R] (ι → R) :=
  (Pi.basisFun R ι).constr R fun g => ∑ a, e R ι a ⊗ₜ[R] e R ι (g - a)

lemma comulLin_e (g : ι) :
    comulLin R ι (e R ι g) = ∑ a, e R ι a ⊗ₜ[R] e R ι (g - a) := by
  have h := (Pi.basisFun R ι).constr_basis R (fun g => ∑ a, e R ι a ⊗ₜ[R] e R ι (g - a)) g
  rw [Pi.basisFun_apply] at h
  exact h

lemma comulLin_one : comulLin R ι 1 = 1 := by
  rw [← sum_e R ι, map_sum]
  simp_rw [comulLin_e]
  rw [Finset.sum_comm]
  have : ∀ a : ι, ∑ g, e R ι a ⊗ₜ[R] e R ι (g - a) = e R ι a ⊗ₜ[R] 1 := by
    intro a
    rw [← TensorProduct.tmul_sum, ← sum_e R ι]
    congr 1
    exact Fintype.sum_equiv (Equiv.subRight a) _ _ (fun _ => rfl)
  simp_rw [this, ← TensorProduct.sum_tmul, sum_e]
  rfl

lemma comulLin_mul_e (a b : ι) :
    comulLin R ι (e R ι a * e R ι b) = comulLin R ι (e R ι a) * comulLin R ι (e R ι b) := by
  rw [comulLin_e, comulLin_e, Finset.sum_mul_sum]
  simp_rw [Algebra.TensorProduct.tmul_mul_tmul, e_mul_e, TensorProduct.ite_tmul,
    Finset.sum_ite_eq, Finset.mem_univ, if_true, sub_left_inj, TensorProduct.tmul_ite]
  by_cases h : a = b
  · subst h; simp [comulLin_e]
  · simp [h]

lemma comulLin_mul (f g : ι → R) :
    comulLin R ι (f * g) = comulLin R ι f * comulLin R ι g := by
  have key : (LinearMap.mul R (ι → R)).compr₂ (comulLin R ι)
      = (LinearMap.mul R ((ι → R) ⊗[R] (ι → R))).compl₁₂ (comulLin R ι) (comulLin R ι) := by
    refine (Pi.basisFun R ι).ext fun a => (Pi.basisFun R ι).ext fun b => ?_
    simp only [LinearMap.compr₂_apply, LinearMap.mul_apply', LinearMap.compl₁₂_apply,
      Pi.basisFun_apply]
    exact comulLin_mul_e R ι a b
  exact congr($key f g)

noncomputable def comulAlgHom : (ι → R) →ₐ[R] (ι → R) ⊗[R] (ι → R) :=
  AlgHom.ofLinearMap (comulLin R ι) (comulLin_one R ι) (comulLin_mul R ι)

@[scoped simp] lemma comulAlgHom_apply (f : ι → R) : comulAlgHom R ι f = comulLin R ι f := rfl

noncomputable def counitAlgHom : (ι → R) →ₐ[R] R := Pi.evalAlgHom R (fun _ : ι => R) 0

@[scoped simp] lemma counitAlgHom_apply (f : ι → R) : counitAlgHom R ι f = f 0 := rfl

lemma counit_e (a : ι) : counitAlgHom R ι (e R ι a) = if a = 0 then 1 else 0 := by
  simp [Pi.single_apply, eq_comm]

lemma coassoc_e (g : ι) :
    (Algebra.TensorProduct.assoc R R R (ι → R) (ι → R) (ι → R))
        (Algebra.TensorProduct.map (comulAlgHom R ι) (AlgHom.id R (ι → R))
          (comulAlgHom R ι (e R ι g)))
      = Algebra.TensorProduct.map (AlgHom.id R (ι → R)) (comulAlgHom R ι)
          (comulAlgHom R ι (e R ι g)) := by
  simp only [comulAlgHom_apply, comulLin_e, map_sum, Algebra.TensorProduct.map_tmul,
    AlgHom.id_apply, TensorProduct.sum_tmul, Algebra.TensorProduct.assoc_tmul,
    TensorProduct.tmul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun c _ => ?_
  refine Fintype.sum_equiv (Equiv.subRight c) _ _ (fun a => ?_)
  simp only [Equiv.subRight_apply]
  congr 3
  abel

lemma rTensor_counit_e (g : ι) :
    Algebra.TensorProduct.map (counitAlgHom R ι) (AlgHom.id R (ι → R)) (comulAlgHom R ι (e R ι g))
      = (Algebra.TensorProduct.lid R (ι → R)).symm (e R ι g) := by
  simp only [comulAlgHom_apply, comulLin_e, map_sum, Algebra.TensorProduct.map_tmul,
    AlgHom.id_apply, counit_e, TensorProduct.ite_tmul, Finset.sum_ite_eq', Finset.mem_univ,
    if_true, sub_zero, Algebra.TensorProduct.lid_symm_apply]

lemma lTensor_counit_e (g : ι) :
    Algebra.TensorProduct.map (AlgHom.id R (ι → R)) (counitAlgHom R ι) (comulAlgHom R ι (e R ι g))
      = (Algebra.TensorProduct.rid R R (ι → R)).symm (e R ι g) := by
  simp only [comulAlgHom_apply, comulLin_e, map_sum, Algebra.TensorProduct.map_tmul,
    AlgHom.id_apply, counit_e, sub_eq_zero, TensorProduct.tmul_ite]
  simp_rw [show ∀ a : ι, (g = a) = (a = g) from fun a => propext eq_comm]
  rw [Finset.sum_ite_eq' Finset.univ g, if_pos (Finset.mem_univ _)]
  simp [Algebra.TensorProduct.rid_symm_apply]

lemma algHom_ext_e {B : Type*} [Semiring B] [Algebra R B] {φ ψ : (ι → R) →ₐ[R] B}
    (h : ∀ g, φ (e R ι g) = ψ (e R ι g)) : φ = ψ := by
  apply AlgHom.toLinearMap_injective
  refine (Pi.basisFun R ι).ext fun g => ?_
  simpa [Pi.basisFun_apply] using h g

@[reducible] noncomputable def constBialgebra : Bialgebra R (ι → R) :=
  Bialgebra.ofAlgHom (comulAlgHom R ι) (counitAlgHom R ι)
    (algHom_ext_e R ι fun g => by simpa using coassoc_e R ι g)
    (algHom_ext_e R ι fun g => by simpa using rTensor_counit_e R ι g)
    (algHom_ext_e R ι fun g => by simpa using lTensor_counit_e R ι g)

noncomputable def antipodeLin : (ι → R) →ₗ[R] (ι → R) := LinearMap.funLeft R R fun i : ι => -i

lemma antipodeLin_e (a : ι) : antipodeLin R ι (e R ι a) = e R ι (-a) := by
  ext i
  simp [antipodeLin, LinearMap.funLeft_apply, Pi.single_apply, neg_eq_iff_eq_neg]

lemma sum_e_neg : ∑ a, e R ι (-a) = 1 := by
  rw [← sum_e R ι]
  exact Fintype.sum_equiv (Equiv.neg ι) _ _ (fun _ => rfl)

lemma antipode_rTensor :
    LinearMap.mul' R (ι → R) ∘ₗ (antipodeLin R ι).rTensor (ι → R) ∘ₗ (comulAlgHom R ι).toLinearMap
      = Algebra.linearMap R (ι → R) ∘ₗ (counitAlgHom R ι).toLinearMap := by
  refine (Pi.basisFun R ι).ext fun g => ?_
  simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, Pi.basisFun_apply,
    comulAlgHom_apply, comulLin_e, map_sum, LinearMap.rTensor_tmul, LinearMap.mul'_apply,
    antipodeLin_e, e_mul_e, counit_e, Algebra.linearMap_apply]
  simp_rw [show ∀ a : ι, (-a = g - a) = (g = 0) from fun a => propext
    ⟨fun h => by have := congrArg (· + a) h; simpa using this.symm, fun h => by simp [h]⟩]
  by_cases hg : g = 0
  · simp [hg, sum_e_neg]
  · simp [hg]

lemma antipode_lTensor :
    LinearMap.mul' R (ι → R) ∘ₗ (antipodeLin R ι).lTensor (ι → R) ∘ₗ (comulAlgHom R ι).toLinearMap
      = Algebra.linearMap R (ι → R) ∘ₗ (counitAlgHom R ι).toLinearMap := by
  refine (Pi.basisFun R ι).ext fun g => ?_
  simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, Pi.basisFun_apply,
    comulAlgHom_apply, comulLin_e, map_sum, LinearMap.lTensor_tmul, LinearMap.mul'_apply,
    antipodeLin_e, e_mul_e, counit_e, neg_sub, Algebra.linearMap_apply]
  simp_rw [show ∀ a : ι, (a = a - g) = (g = 0) from fun a => propext
    ⟨fun h => by have := congrArg (fun x => a - x) h; simpa using this.symm, fun h => by simp [h]⟩]
  by_cases hg : g = 0
  · simp [hg, sum_e]
  · simp [hg]

@[reducible] noncomputable def constHopf : HopfAlgebra R (ι → R) :=
  letI := constBialgebra R ι
  { antipode := antipodeLin R ι
    mul_antipode_rTensor_comul := antipode_rTensor R ι
    mul_antipode_lTensor_comul := antipode_lTensor R ι }

lemma finrank_const [Nontrivial R] : Module.finrank R (ι → R) = Fintype.card ι :=
  Module.finrank_fintype_fun_eq_card R

noncomputable def evalPoint (L : Type*) [CommRing L] [Algebra R L] (i : ι) : (ι → R) →ₐ[R] L :=
  (Algebra.ofId R L).comp (Pi.evalAlgHom R (fun _ : ι => R) i)

lemma evalPoint_e (L : Type*) [CommRing L] [Algebra R L] (i g : ι) :
    evalPoint R ι L i (e R ι g) = if g = i then 1 else 0 := by
  simp only [evalPoint, AlgHom.coe_comp, Function.comp_apply, Pi.evalAlgHom_apply,
    Pi.single_apply, Algebra.ofId_apply]
  split_ifs <;> simp_all

lemma evalPoint_bijective (L : Type*) [Field L] [Algebra R L] :
    Function.Bijective (evalPoint R ι L) := by
  constructor
  · intro i j hij
    by_contra hne
    have := congr($hij (e R ι i))
    rw [evalPoint_e, evalPoint_e, if_pos rfl, if_neg hne] at this
    exact one_ne_zero this
  · intro φ

    have hidem : ∀ g, φ (e R ι g) = 0 ∨ φ (e R ι g) = 1 := by
      intro g
      have h2 : φ (e R ι g) * φ (e R ι g) = φ (e R ι g) := by
        rw [← map_mul, e_mul_e, if_pos rfl]
      rcases eq_or_ne (φ (e R ι g)) 0 with h | h
      · exact Or.inl h
      · exact Or.inr (mul_left_cancel₀ h (by rw [h2, mul_one]))

    have hsum : ∑ g, φ (e R ι g) = 1 := by rw [← map_sum, sum_e, map_one]
    obtain ⟨i, hi⟩ : ∃ i, φ (e R ι i) = 1 := by
      by_contra hnone
      push Not at hnone
      have : ∑ g, φ (e R ι g) = 0 :=
        Finset.sum_eq_zero fun g _ => (hidem g).resolve_right (hnone g)
      rw [hsum] at this
      exact one_ne_zero this

    have hother : ∀ g, g ≠ i → φ (e R ι g) = 0 := by
      intro g hg
      have := congrArg φ (e_mul_e R ι g i)
      rw [if_neg hg, map_mul, hi, mul_one, map_zero] at this
      exact this
    refine ⟨i, algHom_ext_e R ι fun g => ?_⟩
    rw [evalPoint_e]
    split_ifs with h
    · rw [h, hi]
    · exact (hother g h).symm ▸ rfl

lemma natCard_points_const (L : Type*) [Field L] [Algebra R L] :
    Nat.card ((ι → R) →ₐ[R] L) = Fintype.card ι := by
  rw [← Nat.card_eq_fintype_card,
    Nat.card_eq_of_bijective _ (evalPoint_bijective R ι L)]

end Const

section Mult

variable (q : ℕ) [NeZero q]

lemma pow_mod_eq {M : Type*} [Monoid M] {x : M} (hx : x ^ q = 1) (n : ℕ) :
    x ^ (n % q) = x ^ n := by
  conv_rhs => rw [← Nat.mod_add_div n q, pow_add, pow_mul, hx, one_pow, mul_one]

def powHom {M : Type*} [Monoid M] (x : M) (hx : x ^ q = 1) : Multiplicative (ZMod q) →* M where
  toFun a := x ^ (Multiplicative.toAdd a).val
  map_one' := by simp
  map_mul' a b := by
    rw [toAdd_mul, ZMod.val_add, pow_mod_eq q hx, pow_add]

lemma powHom_apply {M : Type*} [Monoid M] (x : M) (hx : x ^ q = 1) (a : Multiplicative (ZMod q)) :
    powHom q x hx a = x ^ (Multiplicative.toAdd a).val := rfl

lemma powHom_ofAdd_one {M : Type*} [Monoid M] (x : M) (hx : x ^ q = 1) :
    powHom q x hx (Multiplicative.ofAdd 1) = x := by
  rw [powHom_apply, toAdd_ofAdd, ZMod.val_one_eq_one_mod, pow_mod_eq q hx, pow_one]

lemma eq_gen_pow (a : Multiplicative (ZMod q)) :
    a = Multiplicative.ofAdd (1 : ZMod q) ^ (Multiplicative.toAdd a).val := by
  rw [← ofAdd_nsmul, nsmul_one, ZMod.natCast_zmod_val, ofAdd_toAdd]

lemma monoidHom_apply_eq_pow {M : Type*} [Monoid M] (f : Multiplicative (ZMod q) →* M)
    (a : Multiplicative (ZMod q)) :
    f a = f (Multiplicative.ofAdd 1) ^ (Multiplicative.toAdd a).val := by
  conv_lhs => rw [eq_gen_pow q a, map_pow]

lemma gen_pow_q : Multiplicative.ofAdd (1 : ZMod q) ^ q = 1 := by
  rw [← ofAdd_nsmul, nsmul_one, ZMod.natCast_self, ofAdd_zero]

variable (R : Type) [CommRing R]

open Polynomial in

noncomputable abbrev muIdeal : Ideal R[X] := Ideal.span {(X : R[X]) ^ q - 1}

open Polynomial in

noncomputable abbrev xbar : R[X] ⧸ muIdeal q R := Ideal.Quotient.mk (muIdeal q R) X

open Polynomial in
lemma xbar_pow_q : xbar q R ^ q = 1 := by
  rw [← map_pow, ← (Ideal.Quotient.mk (muIdeal q R)).map_one, Ideal.Quotient.eq]
  exact Ideal.subset_span rfl

abbrev MuAlg : Type := MonoidAlgebra R (Multiplicative (ZMod q))

noncomputable def gen : MuAlg q R :=
  MonoidAlgebra.of R (Multiplicative (ZMod q)) (Multiplicative.ofAdd 1)

lemma gen_eq_single : gen q R = MonoidAlgebra.single (Multiplicative.ofAdd 1) 1 := rfl

lemma gen_pow_val (a : Multiplicative (ZMod q)) :
    gen q R ^ (Multiplicative.toAdd a).val = MonoidAlgebra.single a 1 := by
  rw [gen, ← map_pow, ← eq_gen_pow q a, MonoidAlgebra.of_apply]

lemma gen_pow_q' : gen q R ^ q = 1 := by
  rw [gen, ← map_pow, gen_pow_q, map_one]

open Polynomial in

noncomputable def toQuot : MuAlg q R →ₐ[R] R[X] ⧸ muIdeal q R :=
  MonoidAlgebra.lift R (R[X] ⧸ muIdeal q R) (Multiplicative (ZMod q))
    (powHom q (xbar q R) (xbar_pow_q q R))

open Polynomial in
lemma aeval_gen_vanishes : ∀ a ∈ muIdeal q R, Polynomial.aeval (gen q R) a = 0 := by
  intro a ha
  obtain ⟨r, rfl⟩ := Ideal.mem_span_singleton'.1 ha
  rw [map_mul, map_sub, map_pow, Polynomial.aeval_X, gen_pow_q', map_one, sub_self, mul_zero]

open Polynomial in

noncomputable def ofQuot : (R[X] ⧸ muIdeal q R) →ₐ[R] MuAlg q R :=
  Ideal.Quotient.liftₐ (muIdeal q R) (Polynomial.aeval (gen q R)) (aeval_gen_vanishes q R)

open Polynomial in
lemma ofQuot_xbar : ofQuot q R (xbar q R) = gen q R := by
  rw [ofQuot, xbar, Ideal.Quotient.liftₐ_apply, Ideal.Quotient.lift_mk, AlgHom.coe_toRingHom,
    Polynomial.aeval_X]

lemma toQuot_single (a : Multiplicative (ZMod q)) :
    toQuot q R (MonoidAlgebra.single a 1) = xbar q R ^ (Multiplicative.toAdd a).val := by
  simp [toQuot, MonoidAlgebra.lift_single, powHom_apply]

open Polynomial in

noncomputable def muAlgEquiv : MuAlg q R ≃ₐ[R] (R[X] ⧸ muIdeal q R) :=
  AlgEquiv.ofAlgHom (toQuot q R) (ofQuot q R)
    (by
      refine Ideal.Quotient.algHom_ext R (Polynomial.algHom_ext ?_)
      simp only [AlgHom.coe_comp, Function.comp_apply, Ideal.Quotient.mkₐ_eq_mk, AlgHom.id_apply]
      rw [ofQuot_xbar, gen_eq_single, toQuot_single, toAdd_ofAdd,
        ZMod.val_one_eq_one_mod, pow_mod_eq q (xbar_pow_q q R), pow_one])
    (by
      refine MonoidAlgebra.algHom_ext (fun a => ?_) (Algebra.ext_id _ _ _)
      simp only [AlgHom.coe_comp, Function.comp_apply, AlgHom.id_apply]
      rw [toQuot_single, map_pow, ofQuot_xbar, gen_pow_val])

lemma finrank_muAlg [Nontrivial R] : Module.finrank R (MuAlg q R) = q := by
  rw [Module.finrank_eq_card_basis (MonoidAlgebra.basis (Multiplicative (ZMod q)) R)]
  simp

noncomputable def monoidHomEquivRootsOfUnity (L : Type*) [CommMonoid L] :
    (Multiplicative (ZMod q) →* L) ≃ rootsOfUnity q L where
  toFun f := ⟨f.toHomUnits (Multiplicative.ofAdd 1), by
    rw [mem_rootsOfUnity, ← map_pow, gen_pow_q, map_one]⟩
  invFun ζ := powHom q ((ζ : Lˣ) : L) (by
    rw [← Units.val_pow_eq_pow_val, (mem_rootsOfUnity q _).1 ζ.2, Units.val_one])
  left_inv f := by
    refine MonoidHom.ext fun a => ?_
    dsimp only
    rw [powHom_apply, MonoidHom.coe_toHomUnits, ← monoidHom_apply_eq_pow]
  right_inv ζ := by
    apply Subtype.ext
    apply Units.ext
    rw [MonoidHom.coe_toHomUnits, powHom_ofAdd_one]

lemma natCard_points_muAlg (L : Type*) [Field L] [CharZero L] [IsAlgClosed L] [Algebra R L] :
    Nat.card (MuAlg q R →ₐ[R] L) = q := by
  rw [Nat.card_congr ((MonoidAlgebra.lift R L (Multiplicative (ZMod q))).symm.trans
    (monoidHomEquivRootsOfUnity q L))]
  haveI := IsSepClosed.hasEnoughRootsOfUnity L q
  exact HasEnoughRootsOfUnity.natCard_rootsOfUnity L q

end Mult

end HopfAlgebra.ConstMultModelsOfRank
p2m_reactivate "P2MW.S_HopfAlgebra_exists_constant_and_rootsOfUnity_models_of_rank.HopfAlgebra P2MW.S_HopfAlgebra_exists_constant_and_rootsOfUnity_models_of_rank.HopfAlgebra.ConstMultModelsOfRank"
p2m_reactivate "P2MW.S_HopfAlgebra_exists_constant_and_rootsOfUnity_models_of_rank.HopfAlgebra"

open HopfAlgebra.ConstMultModelsOfRank in
theorem solution
    (R : Type) [CommRing R] [Nontrivial R] (q : ℕ) [NeZero q]
    (L : Type) [Field L] [CharZero L] [IsAlgClosed L] [Algebra R L] :
    (∃ (K : Type) (_ : CommRing K) (_ : HopfAlgebra R K),
        Module.Finite R K ∧ Module.Flat R K ∧ Module.finrank R K = q ∧
        Nat.card (K →ₐ[R] L) = q ∧ Nonempty (K ≃ₐ[R] (Fin q → R))) ∧
    (∃ (K : Type) (_ : CommRing K) (_ : HopfAlgebra R K),
        Module.Finite R K ∧ Module.Flat R K ∧ Module.finrank R K = q ∧
        Nat.card (K →ₐ[R] L) = q ∧
        Nonempty (K ≃ₐ[R]
          (Polynomial R ⧸ Ideal.span {(Polynomial.X : Polynomial R) ^ q - 1}))) := by
  classical
  refine ⟨⟨Fin q → R, inferInstance, constHopf R (Fin q), inferInstance, inferInstance,
    by rw [finrank_const, Fintype.card_fin], by rw [natCard_points_const, Fintype.card_fin],
    ⟨AlgEquiv.refl⟩⟩, ?_⟩
  exact ⟨MuAlg q R, inferInstance, inferInstance, inferInstance, inferInstance,
    finrank_muAlg q R, natCard_points_muAlg q R L, ⟨muAlgEquiv q R⟩⟩

end S_HopfAlgebra_exists_constant_and_rootsOfUnity_models_of_rank
end P2MW

-- merged from Theorems/Thm_HopfAlgebra_exists_constant_and_rootsOfUnity_models_of_rank.lean
section
theorem HopfAlgebra.exists_constant_and_rootsOfUnity_models_of_rank
    (R : Type) [CommRing R] [Nontrivial R] (q : ℕ) [NeZero q]
    (L : Type) [Field L] [CharZero L] [IsAlgClosed L] [Algebra R L] :
    (∃ (K : Type) (_ : CommRing K) (_ : HopfAlgebra R K),
        Module.Finite R K ∧ Module.Flat R K ∧ Module.finrank R K = q ∧
        Nat.card (K →ₐ[R] L) = q ∧ Nonempty (K ≃ₐ[R] (Fin q → R))) ∧
    (∃ (K : Type) (_ : CommRing K) (_ : HopfAlgebra R K),
        Module.Finite R K ∧ Module.Flat R K ∧ Module.finrank R K = q ∧
        Nat.card (K →ₐ[R] L) = q ∧
        Nonempty (K ≃ₐ[R]
          (Polynomial R ⧸ Ideal.span {(Polynomial.X : Polynomial R) ^ q - 1}))) := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_exists_constant_and_rootsOfUnity_models_of_rank.solution

end
