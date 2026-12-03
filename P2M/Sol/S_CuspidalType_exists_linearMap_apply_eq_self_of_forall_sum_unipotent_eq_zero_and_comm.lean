import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.ModelTheory.Bundled
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Maschke
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Action
import Mathlib.LinearAlgebra.Projectivization.Cardinality
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.ElementarySubstructures
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RepresentationTheory.Semisimple
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_CuspidalType_IsCuspidalOfType
import P2M.Util
namespace P2MW.S_CuspidalType_exists_linearMap_apply_eq_self_of_forall_sum_unipotent_eq_zero_and_comm

set_option autoImplicit false

namespace CuspProjSol

open CuspidalType

variable {q : ℕ} [Fact q.Prime] {K : Type*} [Field K] {V : Type*} [AddCommGroup V] [Module K V]

theorem unipotent_mul (s t : ZMod q) : unipotent q s * unipotent q t = unipotent q (s + t) := by
  apply Units.ext
  rw [Units.val_mul]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [unipotent, Matrix.mul_apply, Fin.sum_univ_two, add_comm]

variable (ρ : Representation K (GL2 q) V)

noncomputable def uniSum : V →ₗ[K] V := ∑ t : ZMod q, ρ (unipotent q t)

theorem uniSum_apply (v : V) : uniSum ρ v = ∑ t : ZMod q, ρ (unipotent q t) v := by
  simp [uniSum, LinearMap.sum_apply]

theorem rho_unipotent_uniSum (s : ZMod q) (v : V) :
    ρ (unipotent q s) (uniSum ρ v) = uniSum ρ v := by
  rw [uniSum_apply, map_sum]
  have h : ∀ t : ZMod q, ρ (unipotent q s) (ρ (unipotent q t) v) = ρ (unipotent q (s + t)) v := by
    intro t
    rw [← unipotent_mul, map_mul, Module.End.mul_apply]
  simp_rw [h]
  exact Fintype.sum_equiv (Equiv.addLeft s) _ _ (fun t => rfl)

theorem uniSum_uniSum (v : V) : uniSum ρ (uniSum ρ v) = (q : K) • uniSum ρ v := by
  rw [uniSum_apply ρ (uniSum ρ v)]
  simp_rw [rho_unipotent_uniSum]
  rw [Finset.sum_const, Finset.card_univ, ZMod.card, ← Nat.cast_smul_eq_nsmul K]

theorem sum_mul_apply (g : GL2 q) (v : V) :
    (∑ t : ZMod q, ρ (unipotent q t) * ρ g) v = uniSum ρ (ρ g v) := by
  rw [← Finset.sum_mul, Module.End.mul_apply]
  rfl

def cusp : Submodule K V where
  carrier := {v | ∀ g : GL2 q, uniSum ρ (ρ g v) = 0}
  zero_mem' := by
    intro g
    simp
  add_mem' := by
    intro a b ha hb g
    simp only [Set.mem_setOf_eq] at ha hb
    simp [map_add, ha g, hb g]
  smul_mem' := by
    intro c v hv g
    simp only [Set.mem_setOf_eq] at hv
    simp [map_smul, hv g]

theorem cusp_stable (g : GL2 q) {v : V} (hv : v ∈ cusp ρ) : ρ g v ∈ cusp ρ := by
  intro h
  have h1 : ρ h (ρ g v) = ρ (h * g) v := by
    rw [map_mul, Module.End.mul_apply]
  rw [h1]
  exact hv (h * g)

def eisSet : Set V := {x | ∃ (g : GL2 q) (w : V), x = ρ g (uniSum ρ w)}

def eis : Submodule K V := Submodule.span K (eisSet ρ)

theorem uniSum_mem_eis (w : V) : uniSum ρ w ∈ eis ρ :=
  Submodule.subset_span ⟨1, w, by simp⟩

theorem eis_stable (g : GL2 q) {v : V} (hv : v ∈ eis ρ) : ρ g v ∈ eis ρ := by
  have hle : (eis ρ).map (ρ g) ≤ eis ρ := by
    rw [eis, Submodule.map_span]
    apply Submodule.span_le.mpr
    rintro _ ⟨x, ⟨h, w, rfl⟩, rfl⟩
    refine Submodule.subset_span ⟨g * h, w, ?_⟩
    rw [map_mul, Module.End.mul_apply]
  exact hle (Submodule.mem_map_of_mem hv)

def cuspSub : Subrepresentation ρ :=
  ⟨cusp ρ, fun g _ hv => cusp_stable ρ g hv⟩

def eisSub : Subrepresentation ρ :=
  ⟨eis ρ, fun g _ hv => eis_stable ρ g hv⟩

theorem uniSum_mem_sub (σ : Subrepresentation ρ) {v : V} (hv : v ∈ σ.toSubmodule) :
    uniSum ρ v ∈ σ.toSubmodule := by
  rw [uniSum_apply]
  exact Submodule.sum_mem _ (fun t _ => σ.apply_mem_toSubmodule _ hv)

theorem isCompl_toSubmodule {σ τ : Subrepresentation ρ} (h : IsCompl σ τ) :
    IsCompl σ.toSubmodule τ.toSubmodule := by
  constructor
  · rw [disjoint_iff]
    have h1 := h.disjoint
    rw [disjoint_iff] at h1
    exact congrArg Subrepresentation.toSubmodule h1
  · rw [codisjoint_iff]
    have h1 := h.codisjoint
    rw [codisjoint_iff] at h1
    exact congrArg Subrepresentation.toSubmodule h1

scoped instance instFiniteGL2 : Finite (GL2 q) := by
  unfold GL2 Matrix.GeneralLinearGroup
  infer_instance

theorem neZero_card [CharZero K] : NeZero (Nat.card (GL2 q) : K) := by
  refine ⟨?_⟩
  have h : 0 < Nat.card (GL2 q) := Nat.card_pos
  exact_mod_cast h.ne'

theorem isCompl_cusp_eis [CharZero K] : IsCompl (cusp ρ) (eis ρ) := by
  haveI := neZero_card (q := q) (K := K)
  have hqne : (q : K) ≠ 0 := by exact_mod_cast (Fact.out : q.Prime).ne_zero
  refine ⟨?_, ?_⟩
  ·
    obtain ⟨U'', hU''⟩ := ComplementedLattice.exists_isCompl (cuspSub ρ ⊓ eisSub ρ)
    have hc : IsCompl (cusp ρ ⊓ eis ρ) U''.toSubmodule := isCompl_toSubmodule ρ hU''
    have h1 : ∀ w : V, uniSum ρ w ∈ U''.toSubmodule := by
      intro w
      have hmem : uniSum ρ w ∈ (cusp ρ ⊓ eis ρ) ⊔ U''.toSubmodule := by
        rw [hc.sup_eq_top]; exact Submodule.mem_top
      obtain ⟨a, ha, b, hb, hab⟩ := Submodule.mem_sup.mp hmem
      have hNa : uniSum ρ a = 0 := by
        have := (Submodule.mem_inf.mp ha).1 1
        simpa using this
      have hq : (q : K) • uniSum ρ w = uniSum ρ b := by
        rw [← uniSum_uniSum, ← hab, map_add, hNa, zero_add]
      have hw : uniSum ρ w = (q : K)⁻¹ • uniSum ρ b := by
        rw [← hq, smul_smul, inv_mul_cancel₀ hqne, one_smul]
      rw [hw]
      exact Submodule.smul_mem _ _ (uniSum_mem_sub ρ U'' hb)
    have h2 : eis ρ ≤ U''.toSubmodule := by
      rw [eis]
      apply Submodule.span_le.mpr
      rintro _ ⟨g, w, rfl⟩
      exact U''.apply_mem_toSubmodule g (h1 w)
    have h3 := hc.disjoint
    rw [disjoint_iff] at h3 ⊢
    refine le_bot_iff.mp ?_
    calc cusp ρ ⊓ eis ρ = (cusp ρ ⊓ eis ρ) ⊓ eis ρ := by rw [inf_assoc, inf_idem]
      _ ≤ (cusp ρ ⊓ eis ρ) ⊓ U''.toSubmodule := inf_le_inf_left _ h2
      _ = ⊥ := h3
  ·
    obtain ⟨W, hW⟩ := ComplementedLattice.exists_isCompl (eisSub ρ)
    have hc : IsCompl (eis ρ) W.toSubmodule := isCompl_toSubmodule ρ hW
    have hWc : W.toSubmodule ≤ cusp ρ := by
      intro w hw g
      have h1 : uniSum ρ (ρ g w) ∈ W.toSubmodule := uniSum_mem_sub ρ W (W.apply_mem_toSubmodule g hw)
      have h2 : uniSum ρ (ρ g w) ∈ eis ρ := uniSum_mem_eis ρ _
      have h3 := hc.disjoint
      rw [disjoint_iff] at h3
      have h4 : uniSum ρ (ρ g w) ∈ eis ρ ⊓ W.toSubmodule := Submodule.mem_inf.mpr ⟨h2, h1⟩
      rw [h3] at h4
      exact (Submodule.mem_bot K).mp h4
    have h3 := hc.codisjoint
    rw [codisjoint_iff] at h3 ⊢
    refine top_le_iff.mp ?_
    calc (⊤ : Submodule K V) = eis ρ ⊔ W.toSubmodule := h3.symm
      _ ≤ eis ρ ⊔ cusp ρ := sup_le_sup_left hWc _
      _ = cusp ρ ⊔ eis ρ := sup_comm _ _

theorem exists_decomp [CharZero K] (v : V) :
    ∃ a b : V, a ∈ cusp ρ ∧ b ∈ eis ρ ∧ v = a + b := by
  have hmem : v ∈ cusp ρ ⊔ eis ρ := by
    rw [(isCompl_cusp_eis ρ).sup_eq_top]; exact Submodule.mem_top
  obtain ⟨a, ha, b, hb, hab⟩ := Submodule.mem_sup.mp hmem
  exact ⟨a, b, ha, hb, hab.symm⟩

theorem proj_add [CharZero K] {a b : V} (ha : a ∈ cusp ρ) (hb : b ∈ eis ρ) :
    (cusp ρ).projection (eis ρ) (isCompl_cusp_eis ρ) (a + b) = a := by
  rw [map_add, Submodule.projection_apply_of_mem_right _ hb, add_zero]
  exact Submodule.projection_apply_left (isCompl_cusp_eis ρ) ⟨a, ha⟩

theorem comm_uniSum (T : V →ₗ[K] V) (hT : ∀ g : GL2 q, T ∘ₗ ρ g = ρ g ∘ₗ T) (v : V) :
    T (uniSum ρ v) = uniSum ρ (T v) := by
  rw [uniSum_apply, uniSum_apply, map_sum]
  refine Finset.sum_congr rfl (fun t _ => ?_)
  exact LinearMap.congr_fun (hT (unipotent q t)) v

theorem comm_cusp (T : V →ₗ[K] V) (hT : ∀ g : GL2 q, T ∘ₗ ρ g = ρ g ∘ₗ T) {v : V} (hv : v ∈ cusp ρ) :
    T v ∈ cusp ρ := by
  intro g
  have h1 : ρ g (T v) = T (ρ g v) := (LinearMap.congr_fun (hT g) v).symm
  rw [h1, ← comm_uniSum ρ T hT, hv g, map_zero]

theorem comm_eis (T : V →ₗ[K] V) (hT : ∀ g : GL2 q, T ∘ₗ ρ g = ρ g ∘ₗ T) {v : V} (hv : v ∈ eis ρ) :
    T v ∈ eis ρ := by
  have hle : (eis ρ).map T ≤ eis ρ := by
    rw [eis, Submodule.map_span]
    apply Submodule.span_le.mpr
    rintro _ ⟨x, ⟨h, w, rfl⟩, rfl⟩
    refine Submodule.subset_span ⟨h, T w, ?_⟩
    have h1 : T (ρ h (uniSum ρ w)) = ρ h (T (uniSum ρ w)) := LinearMap.congr_fun (hT h) _
    rw [h1, comm_uniSum ρ T hT]
  exact hle (Submodule.mem_map_of_mem hv)

theorem main [CharZero K]
    (Γ : Set (V →ₗ[K] V)) (hΓ : ∀ T ∈ Γ, ∀ g : CuspidalType.GL2 q, T ∘ₗ ρ g = ρ g ∘ₗ T) :
    ∃ eC : V →ₗ[K] V,
      (∀ v : V, (∀ g : CuspidalType.GL2 q, (∑ t : ZMod q, ρ (CuspidalType.unipotent q t) * ρ g) v = 0) →
        eC v = v) ∧
      (∀ g : CuspidalType.GL2 q, eC ∘ₗ ρ g = ρ g ∘ₗ eC) ∧
      (∀ T ∈ Γ, eC ∘ₗ T = T ∘ₗ eC) ∧
      (∀ (v : V) (g : CuspidalType.GL2 q),
        (∑ t : ZMod q, ρ (CuspidalType.unipotent q t) * ρ g) (eC v) = 0) := by
  have hc := isCompl_cusp_eis ρ
  refine ⟨(cusp ρ).projection (eis ρ) hc, ?_, ?_, ?_, ?_⟩
  · intro v hv
    have hv' : v ∈ cusp ρ := by
      intro g
      rw [← sum_mul_apply]
      exact hv g
    exact Submodule.projection_apply_left hc ⟨v, hv'⟩
  · intro g
    apply LinearMap.ext
    intro v
    obtain ⟨a, b, ha, hb, rfl⟩ := exists_decomp ρ v
    rw [LinearMap.comp_apply, LinearMap.comp_apply, map_add (ρ g), proj_add ρ ha hb,
      proj_add ρ (cusp_stable ρ g ha) (eis_stable ρ g hb)]
  · intro T hT
    apply LinearMap.ext
    intro v
    obtain ⟨a, b, ha, hb, rfl⟩ := exists_decomp ρ v
    rw [LinearMap.comp_apply, LinearMap.comp_apply, map_add T, proj_add ρ ha hb,
      proj_add ρ (comm_cusp ρ T (hΓ T hT) ha) (comm_eis ρ T (hΓ T hT) hb)]
  · intro v g
    rw [sum_mul_apply]
    have hmem : (cusp ρ).projection (eis ρ) hc v ∈ cusp ρ := Submodule.projection_apply_mem hc v
    exact hmem g

end CuspProjSol
p2m_reactivate "P2MW.S_CuspidalType_exists_linearMap_apply_eq_self_of_forall_sum_unipotent_eq_zero_and_comm.CuspProjSol"

theorem solution
    (q : ℕ) [Fact q.Prime] (K : Type*) [Field K] [CharZero K]
    (V : Type*) [AddCommGroup V] [Module K V]
    (ρ : Representation K (CuspidalType.GL2 q) V)
    (Γ : Set (V →ₗ[K] V)) (hΓ : ∀ T ∈ Γ, ∀ g : CuspidalType.GL2 q, T ∘ₗ ρ g = ρ g ∘ₗ T) :
    ∃ eC : V →ₗ[K] V,
      (∀ v : V, (∀ g : CuspidalType.GL2 q, (∑ t : ZMod q, ρ (CuspidalType.unipotent q t) * ρ g) v = 0) → eC v = v) ∧
      (∀ g : CuspidalType.GL2 q, eC ∘ₗ ρ g = ρ g ∘ₗ eC) ∧
      (∀ T ∈ Γ, eC ∘ₗ T = T ∘ₗ eC) ∧
      (∀ (v : V) (g : CuspidalType.GL2 q), (∑ t : ZMod q, ρ (CuspidalType.unipotent q t) * ρ g) (eC v) = 0) :=
  CuspProjSol.main ρ Γ hΓ
