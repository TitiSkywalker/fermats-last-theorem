import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.Kaehler.TensorProduct
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_ker_algebraMap_eq_bot_of_formallySmooth_of_finrank_le

set_option autoImplicit false

open TensorProduct

universe u

theorem solution
    {k P S : Type u} [Field k] [CommRing P] [CommRing S] [IsLocalRing P] [IsLocalRing S] [IsNoetherianRing P]
    [Algebra k P] [Algebra k S] [Algebra P S] [IsScalarTower k P S]
    [Algebra.FormallySmooth k P] [Algebra.FormallySmooth k S] [Module.Finite P Ω[P⁄k]]
    (hPS : Function.Surjective (algebraMap P S))
    (hrank : Module.finrank (IsLocalRing.ResidueField S) (IsLocalRing.ResidueField S ⊗[S] (S ⊗[P] Ω[P⁄k])) ≤
      Module.finrank (IsLocalRing.ResidueField S) (IsLocalRing.ResidueField S ⊗[S] Ω[S⁄k])) :
    RingHom.ker (algebraMap P S) = ⊥ := by
  classical
  letI _acg : AddCommGroup (S ⊗[P] Ω[P⁄k]) := inferInstance
  set ι := KaehlerDifferential.kerCotangentToTensor k P S with hι
  set g := KaehlerDifferential.mapBaseChange k P S with hg
  have hex : Function.Exact ι g := KaehlerDifferential.exact_kerCotangentToTensor_mapBaseChange k P S hPS
  have hgs : Function.Surjective g := KaehlerDifferential.mapBaseChange_surjective k P S hPS
  obtain ⟨l, hl⟩ := (Algebra.FormallySmooth.iff_split_injection hPS).mp ‹Algebra.FormallySmooth k S›
  have hlι : ∀ c, l (ι c) = c := fun c => by
    have := congrArg (fun f => f c) hl; simpa using this
  have hιinj : Function.Injective ι := fun a b h => by rw [← hlι a, ← hlι b, h]

  set N : Submodule S (S ⊗[P] Ω[P⁄k]) := LinearMap.ker g with hN
  have hmemN : ∀ x, x ∈ N ↔ ∃ c, ι c = x := fun x => by rw [hN, LinearMap.mem_ker]; exact hex x

  have hsmul : ∀ (p : P) (x : S ⊗[P] Ω[P⁄k]), algebraMap P S p • x = p • x := fun p x => algebraMap_smul S p x
  let r : (S ⊗[P] Ω[P⁄k]) →ₗ[S] N :=
    { toFun := fun x => ⟨ι (l x), (hmemN _).mpr ⟨_, rfl⟩⟩
      map_add' := fun x y => by ext; simp
      map_smul' := fun s x => by
        obtain ⟨p, rfl⟩ := hPS s
        apply Subtype.ext
        show ι (l (algebraMap P S p • x)) = algebraMap P S p • ι (l x)
        rw [hsmul, map_smul, map_smul, hsmul] }
  have hr : ∀ n : N, r n = n := by
    rintro ⟨x, hx⟩
    obtain ⟨c, rfl⟩ := (hmemN x).mp hx
    ext
    show ι (l (ι c)) = ι c
    rw [hlι]
  have hrincl : r ∘ₗ N.subtype = LinearMap.id := by ext n; exact congrArg Subtype.val (hr n) ▸ rfl

  haveI : IsNoetherianRing S := isNoetherianRing_of_surjective P S (algebraMap P S) hPS
  haveI : Module.Finite S (S ⊗[P] Ω[P⁄k]) := inferInstance
  haveI : Module.Finite (IsLocalRing.ResidueField S) ((IsLocalRing.ResidueField S) ⊗[S] (S ⊗[P] Ω[P⁄k])) := inferInstance

  set gK := g.baseChange (IsLocalRing.ResidueField S) with hgK
  set iK := N.subtype.baseChange (IsLocalRing.ResidueField S) with hiK
  have hgKs : Function.Surjective gK := by
    have := LinearMap.lTensor_surjective (IsLocalRing.ResidueField S) hgs
    intro y; obtain ⟨x, hx⟩ := this y; exact ⟨x, hx⟩
  have hexK : Function.Exact iK gK := by
    have := lTensor_exact (IsLocalRing.ResidueField S) (f := N.subtype) (g := g) (LinearMap.exact_subtype_ker_map g) hgs
    intro y; exact this y
  have hiKinj : Function.Injective iK := by
    intro a b hab
    have := congrArg (r.baseChange (IsLocalRing.ResidueField S)) hab
    rw [← LinearMap.comp_apply, ← LinearMap.comp_apply, ← LinearMap.baseChange_comp, hrincl,
      LinearMap.baseChange_id, LinearMap.id_apply, LinearMap.id_apply] at this
    exact this

  have hdim := LinearMap.finrank_range_add_finrank_ker gK
  rw [LinearMap.range_eq_top.mpr hgKs, finrank_top, LinearMap.exact_iff.mp hexK] at hdim
  have hrange0 : Module.finrank (IsLocalRing.ResidueField S) (LinearMap.range iK) = 0 := by omega
  have hrange : LinearMap.range iK = ⊥ := Submodule.finrank_eq_zero.mp hrange0
  have hKN : ∀ x : (IsLocalRing.ResidueField S) ⊗[S] N, x = 0 := by
    intro x
    apply hiKinj
    rw [map_zero]
    have : iK x ∈ LinearMap.range iK := ⟨x, rfl⟩
    rwa [hrange, Submodule.mem_bot] at this

  have hNfg : N.FG := IsNoetherian.noetherian N
  have hNbot : N = ⊥ := by
    apply Submodule.eq_bot_of_le_smul_of_le_jacobson_bot (IsLocalRing.maximalIdeal S) N hNfg
    ·
      have htop : (IsLocalRing.maximalIdeal S • ⊤ : Submodule S N) = ⊤ := by
        rw [eq_top_iff]
        intro n _
        have e := TensorProduct.quotTensorEquivQuotSMul N (IsLocalRing.maximalIdeal S)
        have h0 : e.symm (Submodule.Quotient.mk n) = 0 := hKN _
        have h1 : (Submodule.Quotient.mk n : N ⧸ (IsLocalRing.maximalIdeal S • ⊤ : Submodule S N)) = 0 := by
          simpa using congrArg e h0
        exact (Submodule.Quotient.mk_eq_zero _).mp h1
      intro x hx
      have : (⟨x, hx⟩ : N) ∈ (IsLocalRing.maximalIdeal S • ⊤ : Submodule S N) := by rw [htop]; exact Submodule.mem_top
      have := Submodule.mem_map_of_mem (f := N.subtype) this
      rwa [Submodule.map_smul'', Submodule.map_top, Submodule.range_subtype] at this
    · rw [IsLocalRing.jacobson_eq_maximalIdeal ⊥ bot_ne_top]

  have hcot : ∀ c : (RingHom.ker (algebraMap P S)).Cotangent, c = 0 := by
    intro c
    apply hιinj
    rw [map_zero]
    have : ι c ∈ N := (hmemN _).mpr ⟨c, rfl⟩
    rwa [hNbot, Submodule.mem_bot] at this
  set K : Ideal P := RingHom.ker (algebraMap P S) with hK
  have hKsq : K ≤ K • K := by
    intro x hx
    have := (Ideal.toCotangent_eq_zero K ⟨x, hx⟩).mp (hcot _)
    rwa [pow_two, ← Ideal.smul_eq_mul] at this
  have hKtop : K ≠ ⊤ := by
    intro h
    have : (1 : P) ∈ K := h ▸ Submodule.mem_top
    rw [hK, RingHom.mem_ker, map_one] at this
    exact one_ne_zero this
  exact Submodule.eq_bot_of_le_smul_of_le_jacobson_bot K K (IsNoetherian.noetherian K) hKsq
    (by rw [IsLocalRing.jacobson_eq_maximalIdeal ⊥ bot_ne_top]; exact IsLocalRing.le_maximalIdeal hKtop)

end S_Algebra_ker_algebraMap_eq_bot_of_formallySmooth_of_finrank_le
end P2MW

-- merged from Theorems/Thm_Algebra_ker_algebraMap_eq_bot_of_formallySmooth_of_finrank_le.lean
section
set_option autoImplicit false

open TensorProduct

universe u

theorem Algebra.ker_algebraMap_eq_bot_of_formallySmooth_of_finrank_le
    {k P S : Type u} [Field k] [CommRing P] [CommRing S] [IsLocalRing P] [IsLocalRing S] [IsNoetherianRing P]
    [Algebra k P] [Algebra k S] [Algebra P S] [IsScalarTower k P S]
    [Algebra.FormallySmooth k P] [Algebra.FormallySmooth k S] [Module.Finite P Ω[P⁄k]]
    (hPS : Function.Surjective (algebraMap P S))
    (hrank : Module.finrank (IsLocalRing.ResidueField S) (IsLocalRing.ResidueField S ⊗[S] (S ⊗[P] Ω[P⁄k])) ≤
      Module.finrank (IsLocalRing.ResidueField S) (IsLocalRing.ResidueField S ⊗[S] Ω[S⁄k])) :
    RingHom.ker (algebraMap P S) = ⊥ := by p2m_exact_reverting @_root_.P2MW.S_Algebra_ker_algebraMap_eq_bot_of_formallySmooth_of_finrank_le.solution

end
