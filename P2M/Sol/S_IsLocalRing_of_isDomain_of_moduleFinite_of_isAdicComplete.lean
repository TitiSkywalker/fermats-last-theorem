import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.AdicCompletion.Noetherian
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_of_isDomain_of_moduleFinite_of_isAdicComplete

open Polynomial

namespace S10Card2
variable {R : Type*} [CommRing R] (I : Ideal R)

theorem isPrecomplete_of_surjective {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N]
    [Module R N] [IsPrecomplete I M] {f : M →ₗ[R] N}
    (hf : Function.Surjective f) : IsPrecomplete I N := by
  refine ⟨fun g hg => ?_⟩
  have hmap : ∀ k : ℕ, Submodule.map f (I ^ k • ⊤ : Submodule R M) =
      (I ^ k • ⊤ : Submodule R N) := by
    intro k
    rw [Submodule.map_smul'', Submodule.map_top, LinearMap.range_eq_top.mpr hf]
  have hstep : ∀ k : ℕ, ∃ d : M, d ∈ (I ^ k • ⊤ : Submodule R M) ∧ f d = g (k + 1) - g k := by
    intro k
    have h1 : g k - g (k + 1) ∈ (I ^ k • ⊤ : Submodule R N) := by
      have h2 := hg (Nat.le_succ k)
      rwa [SModEq.sub_mem] at h2
    have h3 : g (k + 1) - g k ∈ (I ^ k • ⊤ : Submodule R N) := by
      have := neg_mem h1
      rwa [neg_sub] at this
    rw [← hmap k] at h3
    obtain ⟨d, hd, hfd⟩ := h3
    exact ⟨d, hd, hfd⟩
  choose d hd hfd using hstep
  obtain ⟨m₀, hm₀⟩ := hf (g 0)
  obtain ⟨h, hh0, hhsucc⟩ : ∃ h : ℕ → M, h 0 = m₀ ∧ ∀ k, h (k + 1) = h k + d k :=
    ⟨fun k => Nat.rec (motive := fun _ => M) m₀ (fun k acc => acc + d k) k, rfl, fun _ => rfl⟩
  have hfh : ∀ k, f (h k) = g k := by
    intro k
    induction k with
    | zero => rw [hh0, hm₀]
    | succ k ih =>
      rw [hhsucc, map_add, ih, hfd]
      abel
  have hcauchy : ∀ {a b : ℕ}, a ≤ b → h a ≡ h b [SMOD (I ^ a • ⊤ : Submodule R M)] := by
    intro a b hab
    induction b, hab using Nat.le_induction with
    | base => exact SModEq.refl _
    | succ b hab ih =>
      refine ih.trans ?_
      rw [SModEq.sub_mem]
      have he : h b - h (b + 1) = -(d b) := by rw [hhsucc b]; abel
      rw [he]
      exact neg_mem (Submodule.pow_smul_top_le I M hab (hd b))
  obtain ⟨L, hL⟩ := IsPrecomplete.prec (inferInstance : IsPrecomplete I M) @hcauchy
  refine ⟨f L, fun k => ?_⟩
  rw [SModEq.sub_mem]
  have h1 : h k - L ∈ (I ^ k • ⊤ : Submodule R M) := by
    have h2 := hL k
    rwa [SModEq.sub_mem] at h2
  have h3 : g k - f L = f (h k - L) := by rw [map_sub, hfh k]
  rw [h3, ← hmap k]
  exact Submodule.mem_map_of_mem h1

variable {ι : Type*} (M : ι → Type*) [∀ i, AddCommGroup (M i)] [∀ i, Module R (M i)]

theorem apply_mem_smul_top {K : Ideal R} {x : ∀ i, M i}
    (hx : x ∈ (K • ⊤ : Submodule R (∀ i, M i))) (i : ι) :
    x i ∈ (K • ⊤ : Submodule R (M i)) := by
  have h2 : (LinearMap.proj (R := R) (φ := M) i) x ∈
      Submodule.map (LinearMap.proj (R := R) (φ := M) i) (K • ⊤ : Submodule R (∀ i, M i)) :=
    Submodule.mem_map_of_mem hx
  rw [Submodule.map_smul''] at h2
  have h3 : (LinearMap.proj (R := R) (φ := M) i) x ∈ (K • ⊤ : Submodule R (M i)) :=
    Submodule.smul_mono le_rfl le_top h2
  simpa using h3

theorem mem_smul_top_pi [Finite ι] {K : Ideal R} {x : ∀ i, M i}
    (hx : ∀ i, x i ∈ (K • ⊤ : Submodule R (M i))) :
    x ∈ (K • ⊤ : Submodule R (∀ i, M i)) := by
  classical
  have h1 : x ∈ Submodule.pi Set.univ (fun i => (K • ⊤ : Submodule R (M i))) :=
    Submodule.mem_pi.mpr fun i _ => hx i
  rw [← Submodule.iSup_map_single] at h1
  have hle : (⨆ i, Submodule.map (LinearMap.single R M i) (K • ⊤ : Submodule R (M i))) ≤
      (K • ⊤ : Submodule R (∀ i, M i)) := by
    refine iSup_le fun i => ?_
    rw [Submodule.map_smul'']
    exact Submodule.smul_mono le_rfl le_top
  exact hle h1

theorem isPrecomplete_pi [Finite ι] [∀ i, IsPrecomplete I (M i)] :
    IsPrecomplete I (∀ i, M i) := by
  refine ⟨fun g hg => ?_⟩
  have hcoord : ∀ i : ι, ∃ L : M i,
      ∀ k, g k i ≡ L [SMOD (I ^ k • ⊤ : Submodule R (M i))] := by
    intro i
    refine IsPrecomplete.prec (inferInstance : IsPrecomplete I (M i)) ?_
    intro a b hab
    have h1 := hg hab
    rw [SModEq.sub_mem] at h1 ⊢
    have h2 := apply_mem_smul_top M h1 i
    simpa using h2
  choose L hL using hcoord
  refine ⟨L, fun k => ?_⟩
  rw [SModEq.sub_mem]
  refine mem_smul_top_pi M fun i => ?_
  have h3 := hL i k
  rw [SModEq.sub_mem] at h3
  simpa using h3

theorem isPrecomplete_of_module_finite (M : Type*) [AddCommGroup M] [Module R M]
    [IsPrecomplete I R] [Module.Finite R M] :
    IsPrecomplete I M := by
  obtain ⟨n, f, hf⟩ := Module.Finite.exists_fin' (R := R) (M := M)
  haveI : ∀ i : Fin n, IsPrecomplete I ((fun _ : Fin n => R) i) := fun _ => ‹IsPrecomplete I R›
  haveI : IsPrecomplete I (Fin n → R) := isPrecomplete_pi I (fun _ : Fin n => R)
  exact isPrecomplete_of_surjective I hf
end S10Card2

theorem S10.adic_complete_of_finite {R : Type*} [CommRing R] (I : Ideal R)
    [IsNoetherianRing R] [IsAdicComplete I R] (M : Type*) [AddCommGroup M] [Module R M]
    [Module.Finite R M] : IsAdicComplete I M :=
  { toIsHausdorff := IsHausdorff.of_le_jacobson I M (IsAdicComplete.le_jacobson_bot (I := I))
    toIsPrecomplete := S10Card2.isPrecomplete_of_module_finite I M }

theorem S10.henselian_idem {D : Type*} [CommRing D]
    [IsDomain D] (J : Ideal D) [HenselianRing D J] (e : D ⧸ J) (he : IsIdempotentElem e) :
    e = 0 ∨ e = 1 := by
  classical
  obtain ⟨d, rfd⟩ := Ideal.Quotient.mk_surjective e
  set f : D[X] := X ^ 2 - X with hf
  have hmon : f.Monic := by
    rw [hf]
    exact Polynomial.monic_X_pow_sub (by simp [Polynomial.degree_X])
  have heval : f.eval d ∈ J := by
    rw [← Ideal.Quotient.eq_zero_iff_mem]
    have : Ideal.Quotient.mk J (f.eval d) = e ^ 2 - e := by
      rw [hf]; simp [rfd]
    rw [this, sq, he.eq, sub_self]
  have hder : IsUnit (Ideal.Quotient.mk J (f.derivative.eval d)) := by
    have h1 : Ideal.Quotient.mk J (f.derivative.eval d) = 2 * e - 1 := by
      rw [hf]; simp [rfd]; ring
    rw [h1]
    refine (isUnit_iff_exists_inv).mpr ⟨2 * e - 1, ?_⟩
    have : (2 * e - 1) * (2 * e - 1) = 4 * (e * e) - 4 * e + 1 := by ring
    rw [this, he.eq]; ring
  obtain ⟨a, ha, had⟩ := HenselianRing.is_henselian (I := J) f hmon d heval hder
  have ha' : a * a = a := by
    have : f.eval a = 0 := ha
    rw [hf] at this
    simp only [eval_sub, eval_pow, eval_X] at this
    rw [sq] at this
    exact sub_eq_zero.mp this
  have ha01 : a = 0 ∨ a = 1 := by
    have : a * (a - 1) = 0 := by rw [mul_sub, mul_one, ha', sub_self]
    rcases mul_eq_zero.mp this with h | h
    · exact Or.inl h
    · exact Or.inr (sub_eq_zero.mp h)
  have hae : Ideal.Quotient.mk J a = e := by
    rw [← rfd, Ideal.Quotient.eq]; exact had
  rcases ha01 with rfl | rfl
  · left; rw [← hae, map_zero]
  · right; rw [← hae, map_one]

theorem S10Card4.subsingleton_maximalSpectrum_quotient {D : Type*} [CommRing D]
    [IsDomain D] (J : Ideal D) [HenselianRing D J] [IsArtinianRing (D ⧸ J)] :
    Subsingleton (MaximalSpectrum (D ⧸ J)) := by
  classical
  by_contra hns
  rw [not_subsingleton_iff_nontrivial] at hns
  obtain ⟨m₁, m₂, hne⟩ := hns
  set A := D ⧸ J
  let δ : ∀ I : MaximalSpectrum A, A ⧸ I.asIdeal := fun I => if I = m₁ then 0 else 1
  have hδ : IsIdempotentElem δ := by
    show δ * δ = δ
    funext I
    simp only [δ, Pi.mul_apply]
    split_ifs <;> simp
  let ε : A ⧸ nilradical A := (IsArtinianRing.quotNilradicalEquivPi A).symm δ
  have hε : IsIdempotentElem ε := by
    show ε * ε = ε
    simp only [ε, ← map_mul, hδ.eq]
  obtain ⟨e, he, hee⟩ := exists_isIdempotentElem_eq_of_ker_isNilpotent
    (Ideal.Quotient.mk (nilradical A))
    (fun x hx => by rwa [Ideal.mk_ker, mem_nilradical] at hx) ε
    (Ideal.Quotient.mk_surjective ε) hε
  have hproj : IsArtinianRing.quotNilradicalEquivPi A (Ideal.Quotient.mk _ e) = δ := by
    rw [hee]; exact (IsArtinianRing.quotNilradicalEquivPi A).apply_symm_apply δ
  rcases S10.henselian_idem J e he with rfl | rfl
  · have := congrFun hproj m₂
    simp only [map_zero, Pi.zero_apply, δ, if_neg hne.symm] at this
    exact zero_ne_one this
  · have := congrFun hproj m₁
    simp only [map_one, Pi.one_apply, δ, if_pos rfl] at this
    exact one_ne_zero this

theorem S10.local_of_henselian_artinian {D : Type*} [CommRing D]
    [IsDomain D] (J : Ideal D) [HenselianRing D J] [IsArtinianRing (D ⧸ J)] [Nontrivial (D ⧸ J)] :
    IsLocalRing D := by
  classical
  haveI := S10Card4.subsingleton_maximalSpectrum_quotient J
  haveI : IsLocalRing (D ⧸ J) := by
    refine IsLocalRing.of_unique_max_ideal ?_
    obtain ⟨m, hm⟩ := Ideal.exists_maximal (D ⧸ J)
    refine ⟨m, hm, fun m' hm' => ?_⟩
    have := Subsingleton.elim (⟨m', hm'⟩ : MaximalSpectrum (D ⧸ J)) ⟨m, hm⟩
    exact congrArg MaximalSpectrum.asIdeal this
  haveI : IsLocalHom (Ideal.Quotient.mk J) := isLocalHom_of_le_jacobson_bot J HenselianRing.jac
  refine IsLocalRing.of_isUnit_or_isUnit_one_sub_self fun a => ?_
  rcases IsLocalRing.isUnit_or_isUnit_one_sub_self (Ideal.Quotient.mk J a) with h | h
  · exact Or.inl (isUnit_of_map_unit (Ideal.Quotient.mk J) a h)
  · refine Or.inr (isUnit_of_map_unit (Ideal.Quotient.mk J) (1 - a) ?_)
    rwa [map_sub, map_one]

theorem S10Card5.map_maximalIdeal_ne_top {R : Type*} [CommRing R] [IsLocalRing R]
    (D : Type*) [CommRing D] [Algebra R D] [Module.Finite R D] [Nontrivial D] :
    (IsLocalRing.maximalIdeal R).map (algebraMap R D) ≠ ⊤ := by
  intro htop
  have hsmul : (IsLocalRing.maximalIdeal R) • (⊤ : Submodule R D) = ⊤ := by
    rw [Ideal.smul_top_eq_map, htop]
    rfl
  have := Submodule.eq_bot_of_le_smul_of_le_jacobson_bot (IsLocalRing.maximalIdeal R) (⊤ : Submodule R D)
    Module.Finite.fg_top (by rw [hsmul]) (IsLocalRing.maximalIdeal_le_jacobson _)
  exact top_ne_bot this

theorem solution (R : Type*) [CommRing R]
    [IsLocalRing R] [IsNoetherianRing R] [IsAdicComplete (IsLocalRing.maximalIdeal R) R]
    (D : Type*) [CommRing D] [IsDomain D] [Algebra R D] [Module.Finite R D] : IsLocalRing D := by
  classical
  have hJ := S10Card5.map_maximalIdeal_ne_top (R := R) D
  set J : Ideal D := (IsLocalRing.maximalIdeal R).map (algebraMap R D) with hJdef
  haveI : IsAdicComplete (IsLocalRing.maximalIdeal R) D :=
    S10.adic_complete_of_finite (IsLocalRing.maximalIdeal R) D
  haveI : IsAdicComplete J D :=
    (IsAdicComplete.map_algebraMap_iff (I := IsLocalRing.maximalIdeal R) (S := D) (M := D)).mpr this
  haveI : HenselianRing D J := inferInstance
  haveI : Nontrivial (D ⧸ J) := Ideal.Quotient.nontrivial_iff.mpr hJ
  haveI : Module.Finite (R ⧸ IsLocalRing.maximalIdeal R) (D ⧸ J) :=
    Module.Finite.of_restrictScalars_finite R _ _
  letI : Field (R ⧸ IsLocalRing.maximalIdeal R) := Ideal.Quotient.field _
  haveI : IsArtinianRing (D ⧸ J) :=
    IsArtinianRing.of_finite (R ⧸ IsLocalRing.maximalIdeal R) (D ⧸ J)
  exact S10.local_of_henselian_artinian J

end S_IsLocalRing_of_isDomain_of_moduleFinite_of_isAdicComplete
end P2MW

-- merged from Theorems/Thm_IsLocalRing_of_isDomain_of_moduleFinite_of_isAdicComplete.lean
section
theorem IsLocalRing.of_isDomain_of_moduleFinite_of_isAdicComplete (R : Type*) [CommRing R] [IsLocalRing R] [IsNoetherianRing R] [IsAdicComplete (IsLocalRing.maximalIdeal R) R] (D : Type*) [CommRing D] [IsDomain D] [Algebra R D] [Module.Finite R D] : IsLocalRing D := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_of_isDomain_of_moduleFinite_of_isAdicComplete.solution

end
