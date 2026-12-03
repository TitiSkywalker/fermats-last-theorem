import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Artinian
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.QuasiAffine
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_forall_generalLinearGroup_eq_one_of_forall_le_of_isNoetherian

set_option autoImplicit false
set_option linter.unusedSectionVars false

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_exists_forall_generalLinearGroup_eq_one_of_forall_le_of_isNoetherian.AlgebraicGeometry TopologicalSpace Opposite"

universe u

noncomputable section

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "IsLocallyNoetherian Scheme IsLocallyNoetherian.component_noetherian IsNoetherian"
namespace KernelTowerStabilization
p2m_open "AlgebraicGeometry"

section Vanishing

variable {G : Scheme.{u}}

abbrev res (U : G.Opens) (e : Γ(G, ⊤)) : Γ(G, U) :=
  G.presheaf.map (homOfLE le_top).op e

theorem app_res {T : Scheme.{u}} (x : T ⟶ G) (U : G.Opens) (e : Γ(G, ⊤)) :
    x.app U (res U e) = T.presheaf.map (homOfLE le_top).op (x.appTop e) := by
  have h := x.naturality (homOfLE (le_top : U ≤ ⊤)).op
  have h' := congrArg (fun φ => φ.hom e) h
  simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply] at h'
  exact h'

theorem eq_zero_of_forall_res_eq_zero {T : Scheme.{u}} (x : T ⟶ G) {ι : Type*} (U : ι → G.Opens)
    (hU : ∀ g : G, ∃ i, g ∈ U i) (s : Γ(T, ⊤))
    (hs : ∀ i, T.presheaf.map (homOfLE (le_top : x ⁻¹ᵁ U i ≤ ⊤)).op s = 0) : s = 0 := by
  apply TopCat.Presheaf.IsSheaf.section_ext T.IsSheaf
  intro t _
  obtain ⟨i, hi⟩ := hU (x.base t)
  refine ⟨x ⁻¹ᵁ U i, le_top, hi, ?_⟩
  rw [hs i, map_zero]

end Vanishing

section Stabilization

variable {G : Scheme.{u}}

def Kills {A : ℕ → Type*} (e : ∀ n, A n → Γ(G, ⊤)) (n : ℕ) {T : Scheme.{u}} (x : T ⟶ G) : Prop :=
  ∀ a, x.appTop (e n a) = 0

def J {A : ℕ → Type*} (e : ∀ n, A n → Γ(G, ⊤)) (U : G.Opens) (n : ℕ) : Ideal Γ(G, U) :=
  Ideal.span (⋃ m ∈ Set.Iic n, Set.range fun a : A m => res U (e m a))

theorem J_mono {A : ℕ → Type*} (e : ∀ n, A n → Γ(G, ⊤)) (U : G.Opens) : Monotone (J e U) := by
  intro n n' h
  apply Ideal.span_mono
  intro s hs
  simp only [Set.mem_iUnion, Set.mem_Iic, Set.mem_range, exists_prop] at hs ⊢
  obtain ⟨m, hm, a, ha⟩ := hs
  exact ⟨m, hm.trans h, a, ha⟩

theorem res_mem_J {A : ℕ → Type*} (e : ∀ n, A n → Γ(G, ⊤)) (U : G.Opens) {m n : ℕ} (h : m ≤ n)
    (a : A m) : res U (e m a) ∈ J e U n := by
  apply Ideal.subset_span
  simp only [Set.mem_iUnion, Set.mem_Iic, Set.mem_range, exists_prop]
  exact ⟨m, h, a, rfl⟩

theorem exists_J_stable {A : ℕ → Type*} (e : ∀ n, A n → Γ(G, ⊤)) (U : G.Opens)
    [IsNoetherianRing Γ(G, U)] : ∃ N, ∀ n, N ≤ n → J e U N = J e U n :=
  (monotone_stabilizes_iff_noetherian.mpr inferInstance) ⟨J e U, J_mono e U⟩

theorem J_le_ker {A : ℕ → Type*} (e : ∀ n, A n → Γ(G, ⊤)) (U : G.Opens) (n : ℕ)
    {T : Scheme.{u}} (x : T ⟶ G) (hx : ∀ m ≤ n, Kills e m x) :
    J e U n ≤ RingHom.ker (x.app U).hom := by
  apply Ideal.span_le.mpr
  intro s hs
  simp only [Set.mem_iUnion, Set.mem_Iic, Set.mem_range, exists_prop] at hs
  obtain ⟨m, hm, a, rfl⟩ := hs
  rw [SetLike.mem_coe, RingHom.mem_ker, app_res, hx m hm a, map_zero]

theorem exists_forall_kills_of_isNoetherian [IsNoetherian G] {A : ℕ → Type*}
    (e : ∀ n, A n → Γ(G, ⊤)) :
    ∃ N : ℕ, ∀ {T : Scheme.{u}} (x : T ⟶ G), (∀ n ≤ N, Kills e n x) → ∀ n, Kills e n x := by

  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun U : G.affineOpens => (U.1 : Set G))
    (fun U => U.1.2) (fun g _ => by
      obtain ⟨_, ⟨U, hU, rfl⟩, hgU, -⟩ :=
        G.isBasis_affineOpens.exists_subset_of_mem_open (Set.mem_univ g) isOpen_univ
      exact Set.mem_iUnion.mpr ⟨⟨U, hU⟩, hgU⟩)

  have hst : ∀ U : G.affineOpens, ∃ N, ∀ n, N ≤ n → J e U.1 N = J e U.1 n := fun U => by
    haveI : IsNoetherianRing Γ(G, U) := IsLocallyNoetherian.component_noetherian U
    exact exists_J_stable e U.1
  choose Nf hNf using hst
  refine ⟨t.sup Nf, fun {T} x hx n a => ?_⟩
  by_cases hn : n ≤ t.sup Nf
  · exact hx n hn a
  push Not at hn
  apply eq_zero_of_forall_res_eq_zero x (fun U : t => (U.1.1 : G.Opens))
  · intro g
    obtain ⟨U, hU, hgU⟩ := Set.mem_iUnion₂.mp (ht (Set.mem_univ g))
    exact ⟨⟨U, hU⟩, hgU⟩
  · rintro ⟨U, hU⟩
    have hle : Nf U ≤ t.sup Nf := Finset.le_sup hU
    have h1 : res U.1 (e n a) ∈ J e U.1 (t.sup Nf) := by
      have h2 : res U.1 (e n a) ∈ J e U.1 n := res_mem_J e U.1 le_rfl a
      rw [← hNf U n (hle.trans hn.le)] at h2
      exact J_mono e U.1 hle h2
    have h3 := J_le_ker e U.1 (t.sup Nf) x hx h1
    rw [RingHom.mem_ker, app_res] at h3
    exact h3

end Stabilization

section Matrix

variable {G : Scheme.{u}}

def eqns (d : ℕ → ℕ) (ρ : ∀ (n : ℕ) {T : Scheme.{u}}, (T ⟶ G) → GL (Fin (d n)) Γ(T, ⊤)) (n : ℕ)
    (ij : Fin (d n) × Fin (d n)) : Γ(G, ⊤) :=
  (ρ n (𝟙 G) : Matrix (Fin (d n)) (Fin (d n)) Γ(G, ⊤)) ij.1 ij.2 -
    (1 : Matrix (Fin (d n)) (Fin (d n)) Γ(G, ⊤)) ij.1 ij.2

theorem eq_one_iff_kills (d : ℕ → ℕ)
    (ρ : ∀ (n : ℕ) {T : Scheme.{u}}, (T ⟶ G) → GL (Fin (d n)) Γ(T, ⊤))
    (hρ : ∀ (n : ℕ) {T T' : Scheme.{u}} (ψ : T' ⟶ T) (x : T ⟶ G),
      ρ n (ψ ≫ x) = Matrix.GeneralLinearGroup.map ψ.appTop.hom (ρ n x))
    (n : ℕ) {T : Scheme.{u}} (x : T ⟶ G) :
    ρ n x = 1 ↔ Kills (eqns d ρ) n x := by
  have hx : ρ n x = Matrix.GeneralLinearGroup.map x.appTop.hom (ρ n (𝟙 G)) := by
    rw [← hρ n x (𝟙 G), Category.comp_id]
  constructor
  · intro h ij
    have h1 : (ρ n x : Matrix (Fin (d n)) (Fin (d n)) Γ(T, ⊤)) ij.1 ij.2 =
        (1 : GL (Fin (d n)) Γ(T, ⊤)) ij.1 ij.2 := by rw [h]
    rw [hx, Matrix.GeneralLinearGroup.map_apply] at h1
    simp only [eqns, map_sub, h1, Units.val_one]
    rw [Matrix.one_apply, Matrix.one_apply]
    split_ifs <;> simp
  · intro h
    apply Units.ext
    ext i j
    have h1 := h (i, j)
    simp only [eqns, map_sub, sub_eq_zero] at h1
    rw [hx, Matrix.GeneralLinearGroup.map_apply, h1, Units.val_one, Matrix.one_apply,
      Matrix.one_apply]
    split_ifs <;> simp

end Matrix

end AlgebraicGeometry.KernelTowerStabilization

end

open AlgebraicGeometry.KernelTowerStabilization in
theorem solution
    {G : Scheme.{u}} [IsNoetherian G] (d : ℕ → ℕ)
    (ρ : ∀ (n : ℕ) {T : Scheme.{u}}, (T ⟶ G) → GL (Fin (d n)) Γ(T, ⊤))
    (hρ : ∀ (n : ℕ) {T T' : Scheme.{u}} (ψ : T' ⟶ T) (x : T ⟶ G),
      ρ n (ψ ≫ x) = Matrix.GeneralLinearGroup.map ψ.appTop.hom (ρ n x)) :
    ∃ N : ℕ, ∀ {T : Scheme.{u}} (x : T ⟶ G), (∀ n ≤ N, ρ n x = 1) → ∀ n, ρ n x = 1 := by
  obtain ⟨N, hN⟩ := exists_forall_kills_of_isNoetherian (G := G) (eqns d ρ)
  refine ⟨N, fun {T} x hx n => ?_⟩
  rw [eq_one_iff_kills d ρ hρ]
  exact hN x (fun m hm => (eq_one_iff_kills d ρ hρ m x).mp (hx m hm)) n

end S_AlgebraicGeometry_exists_forall_generalLinearGroup_eq_one_of_forall_le_of_isNoetherian
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_forall_generalLinearGroup_eq_one_of_forall_le_of_isNoetherian.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.exists_forall_generalLinearGroup_eq_one_of_forall_le_of_isNoetherian
    {G : Scheme.{u}} [IsNoetherian G] (d : ℕ → ℕ)
    (ρ : ∀ (n : ℕ) {T : Scheme.{u}}, (T ⟶ G) → GL (Fin (d n)) Γ(T, ⊤))
    (hρ : ∀ (n : ℕ) {T T' : Scheme.{u}} (ψ : T' ⟶ T) (x : T ⟶ G),
      ρ n (ψ ≫ x) = Matrix.GeneralLinearGroup.map ψ.appTop.hom (ρ n x)) :
    ∃ N : ℕ, ∀ {T : Scheme.{u}} (x : T ⟶ G), (∀ n ≤ N, ρ n x = 1) → ∀ n, ρ n x = 1 := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_forall_generalLinearGroup_eq_one_of_forall_le_of_isNoetherian.solution

end
