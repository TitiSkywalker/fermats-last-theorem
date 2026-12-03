import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_DoubleCoset_natCard_fibre_quotient_eq_natCard_quotient_inf_map_conj

set_option autoImplicit false

open scoped Pointwise

namespace P2MWs13
namespace DoubleCosetFibration

variable {G : Type*} [Group G] {Γ U V : Subgroup G}

def conjStab (V : Subgroup G) (β : G) : Subgroup G :=
  V.map (MulAut.conj β).toMonoidHom

theorem mem_conjStab {V : Subgroup G} {β x : G} :
    x ∈ conjStab V β ↔ ∃ μ ∈ V, β * μ * β⁻¹ = x := by
  simp only [conjStab, Subgroup.mem_map, MulEquiv.coe_toMonoidHom, MulAut.conj_apply]

@[scoped simp]
theorem conjStab_bot (β : G) : conjStab (⊥ : Subgroup G) β = ⊥ :=
  Subgroup.map_bot _

@[scoped simp]
theorem conjStab_top (β : G) : conjStab (⊤ : Subgroup G) β = ⊤ :=
  Subgroup.map_top_of_surjective _ (MulAut.conj β).surjective

@[scoped simp]
theorem conjStab_one (V : Subgroup G) : conjStab V (1 : G) = V := by
  ext x
  simp only [mem_conjStab, one_mul, inv_one, mul_one, exists_eq_right]

def fibrationMap (hΓU : Γ ≤ U) :
    DoubleCoset.Quotient (Γ : Set G) (V : Set G) →
      DoubleCoset.Quotient (U : Set G) (V : Set G) :=
  Quotient.lift (fun g => DoubleCoset.mk U V g) fun a b hab => by
    obtain ⟨γ, hγ, v, hv, rfl⟩ := DoubleCoset.rel_iff.mp hab
    exact ((DoubleCoset.eq U V a _).mpr ⟨γ, hΓU hγ, v, hv, rfl⟩)

@[scoped simp]
theorem fibrationMap_mk (hΓU : Γ ≤ U) (g : G) :
    fibrationMap (V := V) hΓU (DoubleCoset.mk Γ V g) = DoubleCoset.mk U V g :=
  rfl

def Fibre (hΓU : Γ ≤ U) (q : DoubleCoset.Quotient (U : Set G) (V : Set G)) : Type _ :=
  {x : DoubleCoset.Quotient (Γ : Set G) (V : Set G) // fibrationMap hΓU x = q}

theorem toFibre_mem (hΓU : Γ ≤ U) (β : G) (ν : U) :
    fibrationMap (V := V) hΓU (DoubleCoset.mk Γ V ((ν : G) * β)) = DoubleCoset.mk U V β := by
  rw [fibrationMap_mk]
  exact (DoubleCoset.eq U V ((ν : G) * β) β).mpr
    ⟨(ν : G)⁻¹, U.inv_mem ν.2, 1, V.one_mem, by group⟩

noncomputable def fibreEquiv (hΓU : Γ ≤ U) (β : G) :
    DoubleCoset.Quotient ((Γ.subgroupOf U : Subgroup U) : Set U)
        (((U ⊓ conjStab V β).subgroupOf U : Subgroup U) : Set U) ≃
      Fibre (V := V) hΓU (DoubleCoset.mk U V β) := by
  refine Equiv.ofBijective
    (Quotient.lift
      (fun ν : U =>
        (⟨DoubleCoset.mk Γ V ((ν : G) * β), toFibre_mem hΓU β ν⟩ :
          Fibre (V := V) hΓU (DoubleCoset.mk U V β)))
      ?_) ⟨?_, ?_⟩
  ·
    intro ν ν' hrel
    obtain ⟨a, ha, b, hb, hb'⟩ := DoubleCoset.rel_iff.mp hrel
    obtain ⟨μ, hμ, hμ'⟩ := mem_conjStab.mp (Subgroup.mem_subgroupOf.mp hb).2
    refine Subtype.ext ?_
    refine (DoubleCoset.eq Γ V ((ν : G) * β) ((ν' : G) * β)).mpr
      ⟨(a : G), Subgroup.mem_subgroupOf.mp ha, μ, hμ, ?_⟩
    have hcoe : (ν' : G) = (a : G) * (ν : G) * (b : G) := congrArg Subtype.val hb'
    rw [hcoe, ← hμ']
    group
  ·
    intro q q'
    induction q using Quotient.inductionOn' with
    | h ν =>
      induction q' using Quotient.inductionOn' with
      | h ν' =>
        intro hqq'
        have h1 : DoubleCoset.mk Γ V ((ν : G) * β) = DoubleCoset.mk Γ V ((ν' : G) * β) :=
          congrArg Subtype.val hqq'
        obtain ⟨γ, hγ, μ, hμ, key⟩ := (DoubleCoset.eq Γ V _ _).mp h1

        have h2 : (ν' : G) = γ * ((ν : G) * β) * μ * β⁻¹ := by
          rw [← key]; group
        have hkey : (ν : G)⁻¹ * γ⁻¹ * (ν' : G) = β * μ * β⁻¹ := by
          rw [h2]; group
        have hsU : (ν : G)⁻¹ * γ⁻¹ * (ν' : G) ∈ U :=
          U.mul_mem (U.mul_mem (U.inv_mem ν.2) (U.inv_mem (hΓU hγ))) ν'.2
        have hsconj : (ν : G)⁻¹ * γ⁻¹ * (ν' : G) ∈ conjStab V β :=
          mem_conjStab.mpr ⟨μ, hμ, hkey.symm⟩
        refine (DoubleCoset.eq (Γ.subgroupOf U) ((U ⊓ conjStab V β).subgroupOf U) ν ν').mpr
          ⟨⟨γ, hΓU hγ⟩, Subgroup.mem_subgroupOf.mpr hγ,
           ⟨(ν : G)⁻¹ * γ⁻¹ * (ν' : G), hsU⟩,
           Subgroup.mem_subgroupOf.mpr (Subgroup.mem_inf.mpr ⟨hsU, hsconj⟩), ?_⟩
        refine Subtype.ext ?_
        show (ν' : G) = γ * (ν : G) * ((ν : G)⁻¹ * γ⁻¹ * (ν' : G))
        group
  ·
    rintro ⟨x, hx⟩
    induction x using Quotient.inductionOn' with
    | h g =>
      rw [show (Quotient.mk'' g : DoubleCoset.Quotient (Γ : Set G) (V : Set G)) =
            DoubleCoset.mk Γ V g from rfl, fibrationMap_mk] at hx
      obtain ⟨u, hu, v, hv, hβ⟩ := (DoubleCoset.eq U V g β).mp hx
      refine ⟨Quotient.mk'' ⟨u⁻¹, U.inv_mem hu⟩, Subtype.ext ?_⟩
      show DoubleCoset.mk Γ V (u⁻¹ * β) = DoubleCoset.mk Γ V g
      exact (DoubleCoset.eq Γ V (u⁻¹ * β) g).mpr
        ⟨1, Γ.one_mem, v⁻¹, V.inv_mem hv, by rw [hβ]; group⟩

theorem card_fibre (hΓU : Γ ≤ U) (β : G) :
    Nat.card (Fibre (V := V) hΓU (DoubleCoset.mk U V β)) =
      Nat.card (DoubleCoset.Quotient ((Γ.subgroupOf U : Subgroup U) : Set U)
        (((U ⊓ conjStab V β).subgroupOf U : Subgroup U) : Set U)) :=
  (Nat.card_congr (fibreEquiv hΓU β)).symm

def fibreInlineEquiv (hΓU : Γ ≤ U) (β : G) :
    {q : DoubleCoset.Quotient (Γ : Set G) (V : Set G) //
        ∃ g : G, DoubleCoset.mk Γ V g = q ∧ DoubleCoset.mk U V g = DoubleCoset.mk U V β} ≃
      Fibre (V := V) hΓU (DoubleCoset.mk U V β) :=
  Equiv.subtypeEquivRight fun q => by
    constructor
    · rintro ⟨g, rfl, hg⟩
      rw [show DoubleCoset.mk Γ V g = (Quotient.mk'' g : DoubleCoset.Quotient (Γ : Set G) (V : Set G)) from rfl,
        fibrationMap_mk]
      exact hg
    · intro hq
      induction q using Quotient.inductionOn' with
      | h g => exact ⟨g, rfl, by rwa [fibrationMap_mk] at hq⟩

end P2MWs13.DoubleCosetFibration
p2m_reactivate "P2MW.S_DoubleCoset_natCard_fibre_quotient_eq_natCard_quotient_inf_map_conj.P2MWs13 P2MW.S_DoubleCoset_natCard_fibre_quotient_eq_natCard_quotient_inf_map_conj.P2MWs13.DoubleCosetFibration"
p2m_reactivate "P2MW.S_DoubleCoset_natCard_fibre_quotient_eq_natCard_quotient_inf_map_conj.P2MWs13"

open P2MWs13.DoubleCosetFibration in
theorem solution
    {G : Type*} [Group G] {Γ U : Subgroup G} (V : Subgroup G) (hΓU : Γ ≤ U) (β : G) :
    Nat.card {q : DoubleCoset.Quotient (Γ : Set G) (V : Set G) //
        ∃ g : G, DoubleCoset.mk Γ V g = q ∧ DoubleCoset.mk U V g = DoubleCoset.mk U V β}
      = Nat.card (DoubleCoset.Quotient ((Γ.subgroupOf U : Subgroup U) : Set U)
          (((U ⊓ V.map (MulAut.conj β).toMonoidHom).subgroupOf U : Subgroup U) : Set U)) :=
  (Nat.card_congr (fibreInlineEquiv (V := V) hΓU β)).trans (card_fibre hΓU β)

end S_DoubleCoset_natCard_fibre_quotient_eq_natCard_quotient_inf_map_conj
end P2MW

-- merged from Theorems/Thm_DoubleCoset_natCard_fibre_quotient_eq_natCard_quotient_inf_map_conj.lean
section
theorem DoubleCoset.natCard_fibre_quotient_eq_natCard_quotient_inf_map_conj
    {G : Type*} [Group G] {Γ U : Subgroup G} (V : Subgroup G) (hΓU : Γ ≤ U) (β : G) :
    Nat.card {q : DoubleCoset.Quotient (Γ : Set G) (V : Set G) //
        ∃ g : G, DoubleCoset.mk Γ V g = q ∧ DoubleCoset.mk U V g = DoubleCoset.mk U V β}
      = Nat.card (DoubleCoset.Quotient ((Γ.subgroupOf U : Subgroup U) : Set U)
          (((U ⊓ V.map (MulAut.conj β).toMonoidHom).subgroupOf U : Subgroup U) : Set U)) := by p2m_exact_reverting @_root_.P2MW.S_DoubleCoset_natCard_fibre_quotient_eq_natCard_quotient_inf_map_conj.solution

end
