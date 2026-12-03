import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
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
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.Finite
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.Category.Profinite.Nobeling.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_exists_finite_etale_faithfullyFlat_isLocalRing_sub_mem_maximalIdeal_imp_eq

set_option autoImplicit false

universe u

p2m_open "Polynomial IsLocalRing P2MW.S_IsLocalRing_exists_finite_etale_faithfullyFlat_isLocalRing_sub_mem_maximalIdeal_imp_eq.IsLocalRing"

namespace IsLocalRing
p2m_export "IsLocalRing" "eq_maximalIdeal ResidueField maximalIdeal mem_maximalIdeal of_unique_max_ideal residue"
namespace ResidueExtImpl
p2m_open "IsLocalRing"

section AdjoinRoot

variable {R : Type u} [CommRing R] [IsLocalRing R] (P : R[X])

noncomputable def m0 : Ideal (AdjoinRoot P) := (maximalIdeal R).map (AdjoinRoot.of P)

noncomputable def quotEquiv :
    AdjoinRoot P ⧸ m0 P ≃+* AdjoinRoot (P.map (residue R)) :=
  (AdjoinRoot.quotEquivQuotMap P (maximalIdeal R)).toRingEquiv

theorem quotEquiv_mk (g : R[X]) :
    quotEquiv P (Ideal.Quotient.mk (m0 P) (AdjoinRoot.mk P g)) =
      AdjoinRoot.mk (P.map (residue R)) (g.map (residue R)) :=
  AdjoinRoot.quotEquivQuotMap_apply_mk P g (maximalIdeal R)

variable {P}

theorem m0_isMaximal (hirr : Irreducible (P.map (residue R))) : (m0 P).IsMaximal := by
  haveI := Fact.mk hirr
  apply Ideal.Quotient.maximal_of_isField
  exact MulEquiv.isField (Field.toIsField (AdjoinRoot (P.map (residue R))))
    (quotEquiv P).toMulEquiv

theorem nontrivial (hirr : Irreducible (P.map (residue R))) :
    Nontrivial (AdjoinRoot P) :=
  nontrivial_of_ne 0 1 fun h => (m0_isMaximal hirr).ne_top
    ((Ideal.eq_top_iff_one _).mpr (h ▸ (m0 P).zero_mem))

theorem isLocalRing (hP : P.Monic) (hirr : Irreducible (P.map (residue R))) :
    IsLocalRing (AdjoinRoot P) := by
  haveI : Module.Finite R (AdjoinRoot P) := (AdjoinRoot.powerBasis' hP).finite
  haveI : Algebra.IsIntegral R (AdjoinRoot P) := Algebra.IsIntegral.of_finite R _
  refine IsLocalRing.of_unique_max_ideal ⟨m0 P, m0_isMaximal hirr, fun M hM => ?_⟩
  haveI := hM
  have hc : (M.comap (algebraMap R (AdjoinRoot P))) = maximalIdeal R :=
    IsLocalRing.eq_maximalIdeal (Ideal.isMaximal_comap_of_isIntegral_of_isMaximal M)
  have hle : m0 P ≤ M := by
    rw [m0, ← AdjoinRoot.algebraMap_eq, ← hc]
    exact Ideal.map_comap_le
  exact ((m0_isMaximal hirr).eq_of_le hM.ne_top hle).symm

theorem maximalIdeal_eq (hP : P.Monic) (hirr : Irreducible (P.map (residue R))) :
    letI := isLocalRing hP hirr
    maximalIdeal (AdjoinRoot P) = m0 P :=
  letI := isLocalRing hP hirr
  (IsLocalRing.eq_maximalIdeal (m0_isMaximal hirr)).symm

theorem isLocalHom (hP : P.Monic) (hirr : Irreducible (P.map (residue R))) :
    IsLocalHom (algebraMap R (AdjoinRoot P)) := by
  letI := isLocalRing hP hirr
  refine ⟨fun a ha => ?_⟩
  by_contra hna
  have hmem : algebraMap R (AdjoinRoot P) a ∈ maximalIdeal (AdjoinRoot P) := by
    rw [maximalIdeal_eq hP hirr, m0, ← AdjoinRoot.algebraMap_eq]
    exact Ideal.mem_map_of_mem _ ((mem_maximalIdeal _).mpr hna)
  exact (mem_maximalIdeal _).mp hmem ha

theorem etale (hP : P.Monic) (hirr : Irreducible (P.map (residue R)))
    (hsep : (P.map (residue R)).Separable) : Algebra.Etale R (AdjoinRoot P) := by
  letI := isLocalRing hP hirr
  haveI := nontrivial hirr

  obtain ⟨a, b, hab⟩ := hsep
  obtain ⟨b', hb'⟩ := Polynomial.map_surjective (residue R) Ideal.Quotient.mk_surjective b
  haveI := Fact.mk hirr

  have hg1 : quotEquiv P (Ideal.Quotient.mk (m0 P) (AdjoinRoot.mk P (derivative P * b'))) = 1 := by
    rw [quotEquiv_mk, Polynomial.map_mul, ← Polynomial.derivative_map, hb',
      ← map_one (AdjoinRoot.mk (P.map (residue R))), eq_comm, ← sub_eq_zero,
      ← map_sub, AdjoinRoot.mk_eq_zero]
    exact ⟨a, by linear_combination -hab⟩
  have hgu : IsUnit (AdjoinRoot.mk P (derivative P * b')) := by
    by_contra hnu
    have hmem : AdjoinRoot.mk P (derivative P * b') ∈ maximalIdeal (AdjoinRoot P) :=
      (mem_maximalIdeal _).mpr hnu
    rw [maximalIdeal_eq hP hirr] at hmem
    have h0 : Ideal.Quotient.mk (m0 P) (AdjoinRoot.mk P (derivative P * b')) = 0 :=
      Ideal.Quotient.eq_zero_iff_mem.mpr hmem
    rw [h0, map_zero] at hg1
    exact zero_ne_one hg1

  let Q : StandardEtalePair R :=
    { f := P, monic_f := hP, g := derivative P * b', cond := ⟨b', 0, 1, by ring⟩ }
  let e₁ : Q.Ring ≃ₐ[R] Localization.Away (AdjoinRoot.mk P (derivative P * b')) := Q.equivAwayAdjoinRoot
  let e₂ : AdjoinRoot P ≃ₐ[AdjoinRoot P] Localization.Away (AdjoinRoot.mk P (derivative P * b')) :=
    IsLocalization.atUnit (R := AdjoinRoot P) (S := Localization.Away (AdjoinRoot.mk P (derivative P * b'))) _ hgu
  exact Algebra.Etale.of_equiv (e₁.trans (e₂.restrictScalars R).symm)

theorem exists_residues {n : ℕ}
    (y : Fin (n + 1) → AdjoinRoot (P.map (residue R))) (hy : Function.Injective y) :
    ∃ x : Fin (n + 1) → AdjoinRoot P, ∀ i j, x i - x j ∈ m0 P → i = j := by
  have hsurj : Function.Surjective (fun z : AdjoinRoot P => quotEquiv P (Ideal.Quotient.mk (m0 P) z)) :=
    (quotEquiv P).surjective.comp Ideal.Quotient.mk_surjective
  choose x hx using fun i => hsurj (y i)
  refine ⟨x, fun i j hij => hy ?_⟩
  rw [← Ideal.Quotient.eq] at hij
  rw [← hx i, ← hx j]
  exact congrArg (quotEquiv P) hij

end AdjoinRoot

section Field

variable (k : Type u) [Field k] [Fintype k]

theorem exists_irreducible_card_gt (n : ℕ) :
    ∃ Pb : k[X], Pb.Monic ∧ Irreducible Pb ∧ Pb.Separable ∧
      ∃ y : Fin (n + 1) → AdjoinRoot Pb, Function.Injective y := by
  classical

  obtain ⟨p, hchar⟩ := CharP.exists k
  haveI := hchar
  set q := Fintype.card k with hq
  set N := q ^ (n + 1) with hN
  have hq2 : 2 ≤ q := by rw [hq]; exact Fintype.one_lt_card
  have hnN : n + 1 < N := by
    rw [hN]
    calc n + 1 < 2 ^ (n + 1) := Nat.lt_two_pow_self
      _ ≤ q ^ (n + 1) := Nat.pow_le_pow_left hq2 _
  have hpN : p ∣ N := by
    obtain ⟨m, hprime, hm⟩ := FiniteField.card k p
    rw [hN, hq, hm, ← pow_mul]
    exact dvd_pow_self p (Nat.mul_ne_zero (PNat.ne_zero m) (Nat.succ_ne_zero n))
  let F : k[X] := X ^ N - X
  have hFsep : F.Separable := galois_poly_separable p N hpN
  have hFdeg : F.natDegree = N := FiniteField.X_pow_card_sub_X_natDegree_eq k (by omega)
  let K := F.SplittingField
  haveI : Finite K := Module.finite_of_finite k
  letI : Fintype K := Fintype.ofFinite K
  have hcardK : n + 1 ≤ Fintype.card K := by
    have h1 : Fintype.card (F.rootSet K) = F.natDegree :=
      card_rootSet_eq_natDegree hFsep (SplittingField.splits F)
    have h2 : Fintype.card (F.rootSet K) ≤ Fintype.card K := Fintype.card_subtype_le _
    omega

  obtain ⟨θ, hθ⟩ := Field.exists_primitive_element_of_finite_bot k K
  have hθi : IsIntegral k θ := .of_finite k θ
  refine ⟨minpoly k θ, minpoly.monic hθi, minpoly.irreducible hθi,
    PerfectField.separable_of_irreducible (minpoly.irreducible hθi), ?_⟩

  let e : AdjoinRoot (minpoly k θ) ≃ K :=
    ((IntermediateField.adjoinRootEquivAdjoin k hθi).trans
      ((IntermediateField.equivOfEq hθ).trans IntermediateField.topEquiv)).toEquiv
  letI : Fintype (AdjoinRoot (minpoly k θ)) := Fintype.ofEquiv K e.symm
  have hcard : Fintype.card (Fin (n + 1)) ≤ Fintype.card (AdjoinRoot (minpoly k θ)) := by
    rw [Fintype.card_fin, Fintype.card_congr e]; exact hcardK
  obtain ⟨emb⟩ := Function.Embedding.nonempty_of_card_le hcard
  exact ⟨emb, emb.injective⟩

end Field

theorem main (R : Type u) [CommRing R] [IsLocalRing R] [IsNoetherianRing R] (n : ℕ) :
    ∃ (R₀ : Type u) (_ : CommRing R₀) (_ : Algebra R R₀) (_ : Module.Finite R R₀)
      (_ : Algebra.Etale R R₀) (_ : Module.FaithfullyFlat R R₀) (_ : IsLocalRing R₀) (_ : IsNoetherianRing R₀)
      (_ : IsLocalHom (algebraMap R R₀)) (x : Fin (n + 1) → R₀),
      ∀ i j, x i - x j ∈ IsLocalRing.maximalIdeal R₀ → i = j := by
  classical
  rcases finite_or_infinite (ResidueField R) with hfin | hinf
  ·
    letI : Fintype (ResidueField R) := Fintype.ofFinite _
    obtain ⟨Pb, hPbm, hirr, hsep, y, hy⟩ := exists_irreducible_card_gt (ResidueField R) n
    obtain ⟨P, hPmap, -, hP⟩ :=
      Polynomial.lifts_and_natDegree_eq_and_monic
        ((Polynomial.mem_lifts _).mpr (Polynomial.map_surjective _ Ideal.Quotient.mk_surjective Pb)) hPbm
    subst hPmap
    letI := isLocalRing hP hirr
    haveI : Module.Finite R (AdjoinRoot P) := (AdjoinRoot.powerBasis' hP).finite
    haveI : Module.Free R (AdjoinRoot P) := .of_basis (AdjoinRoot.powerBasis' hP).basis
    haveI := nontrivial hirr
    haveI : Module.FaithfullyFlat R (AdjoinRoot P) := inferInstance
    haveI : IsNoetherianRing (AdjoinRoot P) := isNoetherian_of_tower R inferInstance
    obtain ⟨x, hx⟩ := exists_residues y hy
    refine ⟨AdjoinRoot P, inferInstance, inferInstance, inferInstance, etale hP hirr hsep, inferInstance,
      inferInstance, inferInstance, isLocalHom hP hirr, x, fun i j hij => hx i j ?_⟩
    rwa [maximalIdeal_eq hP hirr] at hij
  ·
    obtain ⟨x, hx⟩ : ∃ x : Fin (n + 1) → R, ∀ i j, x i - x j ∈ maximalIdeal R → i = j := by
      let y : Fin (n + 1) → ResidueField R := fun i => Infinite.natEmbedding (ResidueField R) i
      have hy : Function.Injective y := fun i j h =>
        Fin.ext ((Infinite.natEmbedding (ResidueField R)).injective h)
      choose x hx using fun i => (Ideal.Quotient.mk_surjective : Function.Surjective (residue R)) (y i)
      refine ⟨x, fun i j hij => hy ?_⟩
      rw [← hx i, ← hx j]
      exact (Ideal.Quotient.eq).mpr hij
    exact ⟨R, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
      inferInstance, ⟨fun a ha => ha⟩, x, hx⟩

end IsLocalRing.ResidueExtImpl

theorem solution
    (R : Type u) [CommRing R] [IsLocalRing R] [IsNoetherianRing R] (n : ℕ) :
    ∃ (R₀ : Type u) (_ : CommRing R₀) (_ : Algebra R R₀) (_ : Module.Finite R R₀)
      (_ : Algebra.Etale R R₀) (_ : Module.FaithfullyFlat R R₀) (_ : IsLocalRing R₀) (_ : IsNoetherianRing R₀)
      (_ : IsLocalHom (algebraMap R R₀)) (x : Fin (n + 1) → R₀),
      ∀ i j, x i - x j ∈ IsLocalRing.maximalIdeal R₀ → i = j :=
  IsLocalRing.ResidueExtImpl.main R n

end S_IsLocalRing_exists_finite_etale_faithfullyFlat_isLocalRing_sub_mem_maximalIdeal_imp_eq
end P2MW

-- merged from Theorems/Thm_IsLocalRing_exists_finite_etale_faithfullyFlat_isLocalRing_sub_mem_maximalIdeal_imp_eq.lean
section
universe u

theorem IsLocalRing.exists_finite_etale_faithfullyFlat_isLocalRing_sub_mem_maximalIdeal_imp_eq
    (R : Type u) [CommRing R] [IsLocalRing R] [IsNoetherianRing R] (n : ℕ) :
    ∃ (R₀ : Type u) (_ : CommRing R₀) (_ : Algebra R R₀) (_ : Module.Finite R R₀)
      (_ : Algebra.Etale R R₀) (_ : Module.FaithfullyFlat R R₀) (_ : IsLocalRing R₀) (_ : IsNoetherianRing R₀)
      (_ : IsLocalHom (algebraMap R R₀)) (x : Fin (n + 1) → R₀),
      ∀ i j, x i - x j ∈ IsLocalRing.maximalIdeal R₀ → i = j := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_exists_finite_etale_faithfullyFlat_isLocalRing_sub_mem_maximalIdeal_imp_eq.solution

end
