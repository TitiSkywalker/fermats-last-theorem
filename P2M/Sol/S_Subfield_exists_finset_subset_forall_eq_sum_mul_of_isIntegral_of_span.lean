import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.GradedAlgebra.Noetherian
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.Isocrystal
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
import Mathlib.Tactic.Algebra.AlgebraNF
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Subfield_exists_finset_subset_forall_eq_sum_mul_of_isIntegral_of_span
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 3200000
set_option autoImplicit false

noncomputable section
namespace L2FinCore
variable {Ω : Type*} [Field Ω]

def intClosureIn (R : Subring Ω) (F : Subfield Ω) : Subring Ω where
  carrier := {x | x ∈ F ∧ IsIntegral ↥R x}
  zero_mem' := ⟨zero_mem _, isIntegral_zero⟩
  one_mem' := ⟨one_mem _, isIntegral_one⟩
  add_mem' := fun hx hy => ⟨add_mem hx.1 hy.1, hx.2.add hy.2⟩
  neg_mem' := fun hx => ⟨neg_mem hx.1, hx.2.neg⟩
  mul_mem' := fun hx hy => ⟨mul_mem hx.1 hy.1, hx.2.mul hy.2⟩

end L2FinCore
end

open L2FinCore in
set_option maxHeartbeats 25600000 in
set_option synthInstance.maxHeartbeats 3200000 in
theorem solution
    {Ω : Type*} [Field Ω] [CharZero Ω]
    (R : Subring Ω) (hR : IsNoetherianRing ↥R)
    (F₀ L : Subfield Ω) (hRF : R ≤ F₀.toSubring) (hFL : F₀ ≤ L)
    (hfrac : ∀ x ∈ F₀, ∃ r ∈ R, ∃ d ∈ R, d ≠ 0 ∧ x * d = r)
    (N B : Set Ω) (hN : ∀ x, x ∈ N ↔ x ∈ F₀ ∧ IsIntegral ↥R x) (hB : ∀ x, x ∈ B ↔ x ∈ L ∧ IsIntegral ↥R x)
    (s : Finset Ω) (hs : ∀ x ∈ N, x ∈ Submodule.span ↥R (↑s : Set Ω))
    (u : Finset Ω) (hu : ∀ x ∈ L, x ∈ Submodule.span ↥F₀ (↑u : Set Ω)) :
    ∃ t : Finset Ω, (↑t : Set Ω) ⊆ B ∧
      ∀ x ∈ B, ∃ f : Ω → Ω, (∀ c ∈ t, f c ∈ N) ∧ x = ∑ c ∈ t, f c * c := by
  classical
  haveI := hR

  let N' : Subring Ω := intClosureIn R F₀
  let B' : Subring Ω := intClosureIn R L
  have hNN' : ∀ x, x ∈ N ↔ x ∈ N' := fun x => hN x
  have hBB' : ∀ x, x ∈ B ↔ x ∈ B' := fun x => hB x
  have hFL' : F₀.toSubring ≤ L.toSubring := hFL
  have hRN : R ≤ N' := fun x hx => ⟨hRF hx, isIntegral_algebraMap (R := ↥R) (A := Ω) (x := ⟨x, hx⟩)⟩
  have hNF : N' ≤ F₀.toSubring := fun _ hx => hx.1
  have hNB : N' ≤ B' := fun _ hx => ⟨hFL hx.1, hx.2⟩
  have hBL : B' ≤ L.toSubring := fun _ hx => hx.1

  letI iRN : Algebra ↥R ↥N' := (Subring.inclusion hRN).toAlgebra
  letI iNF : Algebra ↥N' ↥F₀ := (Subring.inclusion hNF).toAlgebra
  letI iNB : Algebra ↥N' ↥B' := (Subring.inclusion hNB).toAlgebra
  letI iBL : Algebra ↥B' ↥L := (Subring.inclusion hBL).toAlgebra
  letI iFL : Algebra ↥F₀ ↥L := (Subring.inclusion hFL').toAlgebra
  letI iNL : Algebra ↥N' ↥L := (Subring.inclusion (hNF.trans hFL')).toAlgebra
  letI iRL : Algebra ↥R ↥L := (Subring.inclusion (hRF.trans hFL')).toAlgebra
  haveI : IsScalarTower ↥N' ↥F₀ ↥L := IsScalarTower.of_algebraMap_eq (fun _ => rfl)
  haveI : IsScalarTower ↥N' ↥B' ↥L := IsScalarTower.of_algebraMap_eq (fun _ => rfl)
  haveI : IsScalarTower ↥R ↥N' ↥L := IsScalarTower.of_algebraMap_eq (fun _ => rfl)
  haveI tRNΩ : IsScalarTower ↥R ↥N' Ω := IsScalarTower.of_algebraMap_eq (fun _ => rfl)
  haveI tRLΩ : IsScalarTower ↥R ↥L Ω := IsScalarTower.of_algebraMap_eq (fun _ => rfl)
  haveI tNLΩ : IsScalarTower ↥N' ↥L Ω := IsScalarTower.of_algebraMap_eq (fun _ => rfl)
  haveI tNFΩ : IsScalarTower ↥N' ↥F₀ Ω := IsScalarTower.of_algebraMap_eq (fun _ => rfl)
  haveI tFLΩ : IsScalarTower ↥F₀ ↥L Ω := IsScalarTower.of_algebraMap_eq (fun _ => rfl)

  have intN_L : ∀ x : ↥L, IsIntegral ↥N' x ↔ IsIntegral ↥N' (x : Ω) := fun x =>
    (isIntegral_algHom_iff (IsScalarTower.toAlgHom ↥N' ↥L Ω) Subtype.val_injective).symm
  have intN_F : ∀ x : ↥F₀, IsIntegral ↥N' x ↔ IsIntegral ↥N' (x : Ω) := fun x =>
    (isIntegral_algHom_iff (IsScalarTower.toAlgHom ↥N' ↥F₀ Ω) Subtype.val_injective).symm

  haveI hNint : Algebra.IsIntegral ↥R ↥N' := ⟨fun y =>
    (isIntegral_algHom_iff (IsScalarTower.toAlgHom ↥R ↥N' Ω) Subtype.val_injective).mp y.2.2⟩
  have intR_of_intN : ∀ x : Ω, IsIntegral ↥N' x → IsIntegral ↥R x := fun x hx => isIntegral_trans x hx
  have intN_of_intR : ∀ x : Ω, IsIntegral ↥R x → IsIntegral ↥N' x := fun x hx => hx.tower_top

  haveI hNfin : Module.Finite ↥R ↥N' := by
    let M : Submodule ↥R Ω := Submodule.span ↥R (↑s : Set Ω)
    haveI : IsNoetherian ↥R ↥M := isNoetherian_of_fg_of_noetherian M (Submodule.fg_span s.finite_toSet)
    let ι : ↥N' →ₗ[↥R] ↥M :=
      { toFun := fun x => ⟨(x : Ω), hs x ((hNN' x).mpr x.2)⟩
        map_add' := fun _ _ => rfl
        map_smul' := fun _ _ => rfl }
    have hι : Function.Injective ι := fun x y h =>
      Subtype.ext (show (x : Ω) = y from congrArg (fun m : ↥M => (m : Ω)) h)
    exact Module.Finite.of_injective ι hι
  haveI hNnoeth : IsNoetherianRing ↥N' := by
    haveI : Algebra.FiniteType ↥R ↥N' := Module.Finite.finiteType ↥N'
    exact Algebra.FiniteType.isNoetherianRing ↥R ↥N'

  haveI hNF₀ : IsFractionRing ↥N' ↥F₀ := by
    refine { map_units := ?_, surj := ?_, exists_of_eq := ?_ }
    · rintro ⟨y, hy⟩
      have hy0 : (algebraMap ↥N' ↥F₀ y) ≠ 0 := by
        intro h
        apply nonZeroDivisors.ne_zero hy
        exact Subtype.ext (show (y : Ω) = 0 from congrArg (fun z : ↥F₀ => (z : Ω)) h)
      exact isUnit_iff_ne_zero.mpr hy0
    · rintro ⟨z, hz⟩
      obtain ⟨r, hr, d, hd, hd0, hzd⟩ := hfrac z hz
      refine ⟨(⟨r, hRN hr⟩, ⟨⟨d, hRN hd⟩, mem_nonZeroDivisors_of_ne_zero (fun h => hd0 (congrArg Subtype.val h))⟩), ?_⟩
      exact Subtype.ext hzd
    · intro x y h
      have hxy : x = y := Subtype.ext (show (x : Ω) = y from congrArg (fun z : ↥F₀ => (z : Ω)) h)
      exact ⟨1, by rw [hxy]⟩

  haveI hNic : IsIntegrallyClosed ↥N' := by
    refine (isIntegrallyClosed_iff ↥F₀).mpr fun {x} hx => ?_
    exact ⟨⟨(x : Ω), x.2, intR_of_intN _ ((intN_F x).mp hx)⟩, rfl⟩

  haveI hLfin : Module.Finite ↥F₀ ↥L := by
    let M : Submodule ↥F₀ Ω := Submodule.span ↥F₀ (↑u : Set Ω)
    haveI : IsNoetherian ↥F₀ ↥M := isNoetherian_of_fg_of_noetherian M (Submodule.fg_span u.finite_toSet)
    let ι : ↥L →ₗ[↥F₀] ↥M :=
      { toFun := fun x => ⟨(x : Ω), hu x x.2⟩
        map_add' := fun _ _ => rfl
        map_smul' := fun _ _ => rfl }
    have hι : Function.Injective ι := fun x y h =>
      Subtype.ext (show (x : Ω) = y from congrArg (fun m : ↥M => (m : Ω)) h)
    exact Module.Finite.of_injective ι hι
  haveI : CharZero ↥F₀ := (algebraMap ↥F₀ Ω).charZero
  haveI : Algebra.IsSeparable ↥F₀ ↥L := Algebra.IsAlgebraic.isSeparable_of_perfectField

  haveI hBic : IsIntegralClosure ↥B' ↥N' ↥L :=
    { algebraMap_injective := fun x y h =>
        Subtype.ext (show (x : Ω) = y from congrArg (fun z : ↥L => (z : Ω)) h)
      isIntegral_iff := fun {x} => by
        constructor
        · intro hx
          exact ⟨⟨(x : Ω), x.2, intR_of_intN _ ((intN_L x).mp hx)⟩, rfl⟩
        · rintro ⟨y, rfl⟩
          exact (intN_L _).mpr (intN_of_intR _ y.2.2) }

  haveI hBfin : Module.Finite ↥N' ↥B' := IsIntegralClosure.finite ↥N' ↥F₀ ↥L ↥B'

  obtain ⟨t₀, ht₀⟩ := hBfin.fg_top
  let val : ↥B' →ₗ[↥N'] Ω :=
    { toFun := fun c => (c : Ω)
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  let t : Finset Ω := Finset.image (fun c : ↥B' => ((c : ↥B') : Ω)) t₀
  refine ⟨t, ?_, ?_⟩
  · intro c hc
    obtain ⟨b, -, hbc⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hc)
    rw [← hbc]
    exact (hBB' _).mpr b.2
  · intro x hxB
    have hxB' : x ∈ B' := (hBB' x).mp hxB
    have hmem : (⟨x, hxB'⟩ : ↥B') ∈ Submodule.span ↥N' (↑t₀ : Set ↥B') := by
      rw [ht₀]; exact Submodule.mem_top
    have himg := Submodule.mem_map_of_mem (f := val) hmem
    rw [Submodule.map_span] at himg
    have hsub : (val '' (↑t₀ : Set ↥B')) ⊆ (↑t : Set Ω) := by
      rintro _ ⟨b, hb, rfl⟩
      exact Finset.mem_coe.mpr (Finset.mem_image.mpr ⟨b, Finset.mem_coe.mp hb, rfl⟩)
    have hx' : x ∈ Submodule.span ↥N' (↑t : Set Ω) := Submodule.span_mono hsub himg
    obtain ⟨f₀, hf₀⟩ := Submodule.mem_span_finset.mp hx'
    have hsum : ∑ i ∈ t, f₀ i • i = x := by
      first
        | exact hf₀.2
        | exact hf₀
    refine ⟨fun c => ((f₀ c : ↥N') : Ω), fun c _ => (hNN' _).mpr (f₀ c).2, ?_⟩
    rw [← hsum]
    refine Finset.sum_congr rfl fun c _ => ?_
    exact Algebra.smul_def (f₀ c) c

end S_Subfield_exists_finset_subset_forall_eq_sum_mul_of_isIntegral_of_span
end P2MW

-- merged from Theorems/Thm_Subfield_exists_finset_subset_forall_eq_sum_mul_of_isIntegral_of_span.lean
section
set_option synthInstance.maxHeartbeats 400000
set_option maxHeartbeats 800000
set_option autoImplicit false

theorem Subfield.exists_finset_subset_forall_eq_sum_mul_of_isIntegral_of_span
    {Ω : Type*} [Field Ω] [CharZero Ω]
    (R : Subring Ω) (hR : IsNoetherianRing ↥R)
    (F₀ L : Subfield Ω) (hRF : R ≤ F₀.toSubring) (hFL : F₀ ≤ L)
    (hfrac : ∀ x ∈ F₀, ∃ r ∈ R, ∃ d ∈ R, d ≠ 0 ∧ x * d = r)
    (N B : Set Ω) (hN : ∀ x, x ∈ N ↔ x ∈ F₀ ∧ IsIntegral ↥R x) (hB : ∀ x, x ∈ B ↔ x ∈ L ∧ IsIntegral ↥R x)
    (s : Finset Ω) (hs : ∀ x ∈ N, x ∈ Submodule.span ↥R (↑s : Set Ω))
    (u : Finset Ω) (hu : ∀ x ∈ L, x ∈ Submodule.span ↥F₀ (↑u : Set Ω)) :
    ∃ t : Finset Ω, (↑t : Set Ω) ⊆ B ∧
      ∀ x ∈ B, ∃ f : Ω → Ω, (∀ c ∈ t, f c ∈ N) ∧ x = ∑ c ∈ t, f c * c := by p2m_exact_reverting @_root_.P2MW.S_Subfield_exists_finset_subset_forall_eq_sum_mul_of_isIntegral_of_span.solution

end
