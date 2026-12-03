import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RepresentationTheory.Homological.GroupHomology.Functoriality
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Homological.GroupHomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Rep_nonempty_res_free_iso_free

set_option autoImplicit false
universe u
open CategoryTheory Rep

set_option maxHeartbeats 3200000

noncomputable section

namespace P2mS26K7c
open MulAction

variable {G : Type*} [Group G] (S : Subgroup G)

abbrev Ω : Type _ := orbitRel.Quotient S G

lemma out_mk_mem (g : G) : g * ((Quotient.mk (orbitRel S G) g : Ω S).out)⁻¹ ∈ S := by
  have h : (orbitRel S G) ((Quotient.mk (orbitRel S G) g : Ω S).out) g :=
    Quotient.exact (Quotient.out_eq (Quotient.mk (orbitRel S G) g))
  rw [orbitRel_apply, mem_orbit_iff] at h
  obtain ⟨s, hs⟩ := h
  rw [← hs, Subgroup.smul_def, smul_eq_mul, mul_inv_rev, ← mul_assoc, mul_inv_cancel, one_mul]
  exact S.inv_mem s.2

noncomputable def ψ : G ≃ Ω S × S where
  toFun g := (Quotient.mk (orbitRel S G) g, ⟨g * ((Quotient.mk (orbitRel S G) g : Ω S).out)⁻¹, out_mk_mem S g⟩)
  invFun p := (p.2 : G) * p.1.out
  left_inv g := by
    change (g * _⁻¹) * _ = g
    rw [inv_mul_cancel_right]
  right_inv p := by
    obtain ⟨ω, s⟩ := p
    have hω : Quotient.mk (orbitRel S G) ((s : G) * ω.out) = ω := by
      conv_rhs => rw [← Quotient.out_eq ω]
      apply Quotient.sound
      exact MulAction.mem_orbit _ s
    refine Prod.ext hω (Subtype.ext ?_)
    change (s : G) * ω.out * ((Quotient.mk (orbitRel S G) ((s : G) * ω.out) : Ω S).out)⁻¹ = s
    rw [hω, mul_inv_cancel_right]

lemma ψ_snd_coe (g : G) : ((ψ S g).2 : G) = g * ((Quotient.mk (orbitRel S G) g : Ω S).out)⁻¹ := rfl

lemma ψ_smul (s : S) (g : G) : ψ S ((s : G) * g) = ((ψ S g).1, s * (ψ S g).2) := by
  have hq : Quotient.mk (orbitRel S G) ((s : G) * g) = Quotient.mk (orbitRel S G) g := by
    apply Quotient.sound
    exact MulAction.mem_orbit _ s
  refine Prod.ext hq (Subtype.ext ?_)
  rw [ψ_snd_coe, Subgroup.coe_mul, ψ_snd_coe, hq, mul_assoc]

end P2mS26K7c

theorem solution {k G : Type u} [CommRing k] [Group G] (S : Subgroup G) (α : Type u) :
    ∃ β : Type u, Nonempty (Rep.res S.subtype (Rep.free k G α) ≅ Rep.free k S β) := by
  classical
  refine ⟨α × P2mS26K7c.Ω S, ⟨?_⟩⟩
  let ψ := P2mS26K7c.ψ S

  let Φ : (α →₀ MonoidAlgebra k G) ≃ₗ[k] ((α × P2mS26K7c.Ω S) →₀ MonoidAlgebra k S) :=
    (Finsupp.mapRange.linearEquiv (MonoidAlgebra.coeffLinearEquiv k)).trans <|
      ((Finsupp.curryLinearEquiv k).symm.trans
        ((Finsupp.domLCongr ((Equiv.prodCongr (Equiv.refl α) ψ).trans (Equiv.prodAssoc α _ S).symm)).trans
          (Finsupp.curryLinearEquiv k))).trans
        (Finsupp.mapRange.linearEquiv (MonoidAlgebra.coeffLinearEquiv k).symm)
  have hΦ : ∀ (a : α) (g : G) (r : k),
      Φ (Finsupp.single a (MonoidAlgebra.single g r)) =
        Finsupp.single (a, (ψ g).1) (MonoidAlgebra.single (ψ g).2 r) := by
    intro a g r
    simp [Φ, Finsupp.curryLinearEquiv, Finsupp.domLCongr_apply, Finsupp.domCongr_apply, Finsupp.equivMapDomain_single]
  have hequiv : ∀ s : S, Φ.toLinearMap ∘ₗ (Rep.res S.subtype (Rep.free k G α)).ρ s = (Rep.free k S (α × P2mS26K7c.Ω S)).ρ s ∘ₗ Φ.toLinearMap := by
    intro s
    apply Finsupp.lhom_ext
    intro a f
    induction f using MonoidAlgebra.induction_linear with
    | zero => simp
    | add f f' hf hf' => rw [Finsupp.single_add, map_add, map_add, hf, hf']
    | single g r =>
      change Φ (Representation.free k G α (s : G) (Finsupp.single a (MonoidAlgebra.single g r)))
        = Representation.free k S (α × P2mS26K7c.Ω S) s (Φ (Finsupp.single a (MonoidAlgebra.single g r)))
      rw [Representation.free_single_single, hΦ, hΦ, Representation.free_single_single, P2mS26K7c.ψ_smul]
  have hequiv' : ∀ (s : S) x, Φ ((Rep.res S.subtype (Rep.free k G α)).ρ s x) = (Rep.free k S (α × P2mS26K7c.Ω S)).ρ s (Φ x) :=
    fun s x => LinearMap.congr_fun (hequiv s) x
  have hequiv_symm : ∀ s : S, Φ.symm.toLinearMap ∘ₗ (Rep.free k S (α × P2mS26K7c.Ω S)).ρ s = (Rep.res S.subtype (Rep.free k G α)).ρ s ∘ₗ Φ.symm.toLinearMap := by
    intro s
    apply LinearMap.ext
    intro y
    obtain ⟨x, rfl⟩ := Φ.surjective y
    change Φ.symm (_ ) = _
    rw [← hequiv', Φ.symm_apply_apply]
    change _ = (Rep.res S.subtype (Rep.free k G α)).ρ s (Φ.symm (Φ x))
    rw [Φ.symm_apply_apply]
  exact
    { hom := Rep.ofHom ⟨Φ.toLinearMap, hequiv⟩
      inv := Rep.ofHom ⟨Φ.symm.toLinearMap, hequiv_symm⟩
      hom_inv_id := Rep.hom_ext (Representation.IntertwiningMap.ext (LinearMap.ext fun x => Φ.symm_apply_apply x))
      inv_hom_id := Rep.hom_ext (Representation.IntertwiningMap.ext (LinearMap.ext fun y => Φ.apply_symm_apply y)) }

end

end S_Rep_nonempty_res_free_iso_free
end P2MW

-- merged from Theorems/Thm_Rep_nonempty_res_free_iso_free.lean
section
set_option autoImplicit false
universe u
open CategoryTheory Rep
theorem Rep.nonempty_res_free_iso_free {k G : Type u} [CommRing k] [Group G] (S : Subgroup G) (α : Type u) :
    ∃ β : Type u, Nonempty (Rep.res S.subtype (Rep.free k G α) ≅ Rep.free k S β) := by p2m_exact_reverting @_root_.P2MW.S_Rep_nonempty_res_free_iso_free.solution

end
