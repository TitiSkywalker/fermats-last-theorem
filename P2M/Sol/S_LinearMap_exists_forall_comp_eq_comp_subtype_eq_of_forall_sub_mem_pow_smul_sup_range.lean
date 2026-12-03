import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Coalgebra.CoassocSimps
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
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
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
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

namespace P2MW.S_LinearMap_exists_forall_comp_eq_comp_subtype_eq_of_forall_sub_mem_pow_smul_sup_range

set_option autoImplicit false

universe u v w

namespace X1cAlg

theorem finite_hom_ker {B : Type u} [CommRing B] [IsNoetherianRing B] {GE GK : Type v}
    [AddCommGroup GE] [Module B GE] [AddCommGroup GK] [Module B GK] [Module.Finite B GK]
    {r : ℕ} (p : (Fin r → B) →ₗ[B] GE) : Module.Finite B (↥(LinearMap.ker p) →ₗ[B] GK) := by
  haveI : Module.Finite B ↥(LinearMap.ker p) := Module.Finite.of_fg (IsNoetherian.noetherian _)
  obtain ⟨n, π, hπ⟩ := Module.Finite.exists_fin' B ↥(LinearMap.ker p)
  haveI : Module.Finite B ((Fin n → B) →ₗ[B] GK) := Module.Finite.linearMap B B _ _
  refine Module.Finite.of_injective (LinearMap.lcomp B GK π) fun f g hfg => ?_
  ext s
  obtain ⟨v, rfl⟩ := hπ s
  exact congrArg (fun φ : (Fin n → B) →ₗ[B] GK => φ v) hfg

theorem exists_artinRees_lift {B : Type u} [CommRing B] [IsNoetherianRing B] {P : Type v} {Q : Type w}
    [AddCommGroup P] [Module B P] [AddCommGroup Q] [Module B Q] [Module.Finite B Q]
    (J : Ideal B) (L : P →ₗ[B] Q) :
    ∃ c : ℕ, ∀ (n : ℕ) (x : P), L x ∈ J ^ (n + c) • (⊤ : Submodule B Q) →
      ∃ z : P, z ∈ J ^ n • (⊤ : Submodule B P) ∧ L z = L x := by
  obtain ⟨c, hc⟩ := Ideal.exists_pow_inf_eq_pow_smul J (LinearMap.range L)
  refine ⟨c, fun n x hx => ?_⟩
  have hmem : L x ∈ J ^ (n + c) • (⊤ : Submodule B Q) ⊓ LinearMap.range L := ⟨hx, LinearMap.mem_range_self L x⟩
  rw [hc (n + c) (Nat.le_add_left c n), Nat.add_sub_cancel] at hmem
  have hle : J ^ n • (J ^ c • (⊤ : Submodule B Q) ⊓ LinearMap.range L) ≤ (J ^ n • (⊤ : Submodule B P)).map L := by
    rw [Submodule.map_smul'', Submodule.map_top]
    exact Submodule.smul_mono le_rfl inf_le_right
  obtain ⟨z, hz, hzx⟩ := hle hmem
  exact ⟨z, hz, hzx⟩

theorem comp_eq_zero_of_mem_pow_smul {B : Type u} [CommRing B] {GK : Type v} {F : Type w} {X : Type v}
    [AddCommGroup GK] [Module B GK] [AddCommGroup F] [Module B F] [AddCommGroup X] [Module B X]
    (J : Ideal B) (m : ℕ) (hF : J ^ m • (⊤ : Submodule B F) = ⊥) (lam : GK →ₗ[B] F)
    (ψ : X →ₗ[B] GK) (hψ : ψ ∈ J ^ m • (⊤ : Submodule B (X →ₗ[B] GK))) : lam ∘ₗ ψ = 0 := by
  induction hψ using Submodule.smul_induction_on' with
  | smul a ha f _ =>
    ext x
    rw [LinearMap.comp_apply, LinearMap.smul_apply, map_smul, LinearMap.zero_apply]
    have : a • lam (f x) ∈ J ^ m • (⊤ : Submodule B F) := Submodule.smul_mem_smul ha Submodule.mem_top
    rwa [hF, Submodule.mem_bot] at this
  | add f g _ _ hf hg => rw [LinearMap.comp_add, hf, hg, add_zero]

end X1cAlg

namespace X1cMain

variable {B : Type u} [CommRing B]

theorem anti_of_forall_succ_le {M : Type u} [AddCommGroup M] [Module B M]
    (N : ℕ → Submodule B M) (hN : ∀ n, N (n + 1) ≤ N n) (n m : ℕ) (hnm : n ≤ m) : N m ≤ N n := by
  induction m, hnm using Nat.le_induction with
  | base => exact le_rfl
  | succ m _ ih => exact (hN m).trans ih

theorem sub_mem_of_forall_succ_sub_mem {M : Type u} [AddCommGroup M] [Module B M]
    (N : ℕ → Submodule B M) (hN : ∀ n, N (n + 1) ≤ N n)
    (x : ℕ → M) (hx : ∀ n, x (n + 1) - x n ∈ N n) (n m : ℕ) (hnm : n ≤ m) : x m - x n ∈ N n := by
  induction m, hnm using Nat.le_induction with
  | base => simp
  | succ m hnm ih =>
      have h1 : x (m + 1) - x m ∈ N n := anti_of_forall_succ_le N hN n m hnm (hx m)
      have : x (m + 1) - x n = (x (m + 1) - x m) + (x m - x n) := by abel
      rw [this]
      exact add_mem h1 ih

theorem pow_smul_top_anti (J : Ideal B) {M : Type u} [AddCommGroup M] [Module B M] {m n : ℕ} (h : m ≤ n) :
    J ^ n • (⊤ : Submodule B M) ≤ J ^ m • ⊤ :=
  Submodule.smul_mono_left (Ideal.pow_le_pow_right h)

end X1cMain

open X1cMain

theorem solution
    {B : Type u} [CommRing B] [IsNoetherianRing B] (J : Ideal B)
    {GE GK : Type u} [AddCommGroup GE] [Module B GE] [AddCommGroup GK] [Module B GK] [Module.Finite B GK]
    {r : ℕ} (p : (Fin r → B) →ₗ[B] GE) (hp : Function.Surjective p)
    (F E : ℕ → Type u) [∀ k, AddCommGroup (F k)] [∀ k, Module B (F k)] [∀ k, AddCommGroup (E k)] [∀ k, Module B (E k)]
    (φ : ∀ k, F (k + 1) →ₗ[B] F k) (hφs : ∀ k, Function.Surjective (φ k))
    (hφk : ∀ k, LinearMap.ker (φ k) = J ^ (k + 1) • (⊤ : Submodule B (F (k + 1))))
    (ε : ∀ k, F k →ₗ[B] E k) (ψE : ∀ k, GE →ₗ[B] E k) (lam : ∀ k, GK →ₗ[B] F k)
    (hlamc : ∀ k, φ k ∘ₗ lam (k + 1) = lam k) (hlamr : ∀ k, LinearMap.range (lam k) = LinearMap.ker (ε k))

    (ℓ : ∀ n, (Fin r → B) →ₗ[B] F n) (hℓε : ∀ n, ε n ∘ₗ ℓ n = ψE n ∘ₗ p) (hℓφ : ∀ n, φ n ∘ₗ ℓ (n + 1) = ℓ n)
    (δs : ∀ n, ↥(LinearMap.ker p) →ₗ[B] GK) (hδs : ∀ n, lam n ∘ₗ δs n = ℓ n ∘ₗ (LinearMap.ker p).subtype)
    (hδsc : ∀ n, δs (n + 1) - δs n ∈ J ^ (n + 1) • (⊤ : Submodule B (↥(LinearMap.ker p) →ₗ[B] GK)))

    (δ : ↥(LinearMap.ker p) →ₗ[B] GK)
    (hδ : ∀ n, δ - δs n ∈ J ^ (n + 1) • (⊤ : Submodule B (↥(LinearMap.ker p) →ₗ[B] GK)) ⊔
      LinearMap.range (LinearMap.lcomp B GK (LinearMap.ker p).subtype)) :
    ∃ ℓ' : ∀ k, (Fin r → B) →ₗ[B] F k,
      (∀ k, φ k ∘ₗ ℓ' (k + 1) = ℓ' k) ∧
      (∀ k, ε k ∘ₗ ℓ' k = ψE k ∘ₗ p) ∧
      (∀ k, ℓ' k ∘ₗ (LinearMap.ker p).subtype = lam k ∘ₗ δ) := by
  classical

  let L : ((Fin r → B) →ₗ[B] GK) →ₗ[B] (↥(LinearMap.ker p) →ₗ[B] GK) :=
    LinearMap.lcomp B GK (LinearMap.ker p).subtype
  have hL : ∀ ψ : (Fin r → B) →ₗ[B] GK, L ψ = ψ ∘ₗ (LinearMap.ker p).subtype := fun _ => rfl

  have hJF : ∀ k, J ^ (k + 1) • (⊤ : Submodule B (F k)) = ⊥ := by
    intro k
    have htop : (⊤ : Submodule B (F k)) = Submodule.map (φ k) ⊤ := by
      rw [Submodule.map_top, LinearMap.range_eq_top.mpr (hφs k)]
    rw [eq_bot_iff, htop, ← Submodule.map_smul'', ← hφk k]
    rintro x ⟨w, hw, rfl⟩
    rw [Submodule.mem_bot]
    exact hw
  have hεlam : ∀ k, ε k ∘ₗ lam k = 0 := by
    intro k
    ext x
    have hx : lam k x ∈ LinearMap.ker (ε k) := by rw [← hlamr k]; exact LinearMap.mem_range_self _ x
    exact hx
  have hkill : ∀ (k : ℕ) {X : Type u} [AddCommGroup X] [Module B X] (ψ : X →ₗ[B] GK) (m : ℕ), k + 1 ≤ m →
      ψ ∈ J ^ m • (⊤ : Submodule B (X →ₗ[B] GK)) → lam k ∘ₗ ψ = 0 := by
    intro k X _ _ ψ m hm hψ
    exact X1cAlg.comp_eq_zero_of_mem_pow_smul J (k + 1) (hJF k) (lam k) ψ (pow_smul_top_anti J hm hψ)

  have hy : ∀ n, ∃ w : (Fin r → B) →ₗ[B] GK,
      δ - δs n - L w ∈ J ^ (n + 1) • (⊤ : Submodule B (↥(LinearMap.ker p) →ₗ[B] GK)) := by
    intro n
    obtain ⟨η, hη, w, hw, hsum⟩ := Submodule.mem_sup.mp (hδ n)
    obtain ⟨w', rfl⟩ := LinearMap.mem_range.mp hw
    refine ⟨w', ?_⟩
    have : δ - δs n - L w' = η := by rw [← hsum]; abel
    rw [this]
    exact hη
  choose y hy using hy

  have hδs_tel : ∀ n m, n ≤ m → δs m - δs n ∈ J ^ (n + 1) • (⊤ : Submodule B (↥(LinearMap.ker p) →ₗ[B] GK)) :=
    sub_mem_of_forall_succ_sub_mem (fun n => J ^ (n + 1) • ⊤) (fun n => pow_smul_top_anti J (Nat.le_succ _)) δs hδsc

  haveI : Module.Finite B (↥(LinearMap.ker p) →ₗ[B] GK) := X1cAlg.finite_hom_ker p
  obtain ⟨c, hc⟩ := X1cAlg.exists_artinRees_lift J L

  have hz : ∀ n, ∃ z : (Fin r → B) →ₗ[B] GK,
      z ∈ J ^ (n + 2) • (⊤ : Submodule B ((Fin r → B) →ₗ[B] GK)) ∧ L z = L (y (n + 2 + c) - y (n + 1 + c)) := by
    intro n
    apply hc (n + 2) (y (n + 2 + c) - y (n + 1 + c))
    have e1 := hy (n + 2 + c)
    have e2 := hy (n + 1 + c)
    have e3 := hδs_tel (n + 1 + c) (n + 2 + c) (by omega)
    have : L (y (n + 2 + c) - y (n + 1 + c)) =
        (δ - δs (n + 1 + c) - L (y (n + 1 + c))) - (δ - δs (n + 2 + c) - L (y (n + 2 + c)))
          - (δs (n + 2 + c) - δs (n + 1 + c)) := by
      rw [map_sub]; abel
    rw [this]
    rw [show n + 1 + c + 1 = n + 2 + c from by omega] at e2 e3
    exact Submodule.sub_mem _ (Submodule.sub_mem _ e2 (pow_smul_top_anti J (by omega) e1)) e3
  choose z hzmem hzL using hz

  let φ' : ℕ → ((Fin r → B) →ₗ[B] GK) := fun n => y (1 + c) + ∑ i ∈ Finset.range n, z i
  have hφ'succ : ∀ n, φ' (n + 1) = φ' n + z n := by
    intro n
    simp only [φ', Finset.sum_range_succ]
    abel
  have hLφ' : ∀ n, L (φ' n) = L (y (n + 1 + c)) := by
    intro n
    induction n with
    | zero => simp only [φ', Finset.range_zero, Finset.sum_empty, add_zero, Nat.zero_add]
    | succ n ih =>
        rw [hφ'succ, map_add, ih, hzL, map_sub, show n + 2 + c = n + 1 + 1 + c from by omega]
        abel

  refine ⟨fun k => ℓ k + lam k ∘ₗ φ' k, fun k => ?_, fun k => ?_, fun k => ?_⟩
  ·
    show φ k ∘ₗ (ℓ (k + 1) + lam (k + 1) ∘ₗ φ' (k + 1)) = ℓ k + lam k ∘ₗ φ' k
    rw [LinearMap.comp_add, hℓφ, ← LinearMap.comp_assoc, hlamc, hφ'succ, LinearMap.comp_add,
      hkill k (z k) (k + 2) (by omega) (hzmem k), add_zero]
  ·
    show ε k ∘ₗ (ℓ k + lam k ∘ₗ φ' k) = ψE k ∘ₗ p
    rw [LinearMap.comp_add, hℓε, ← LinearMap.comp_assoc, hεlam, LinearMap.zero_comp, add_zero]
  ·
    show (ℓ k + lam k ∘ₗ φ' k) ∘ₗ (LinearMap.ker p).subtype = lam k ∘ₗ δ
    have hmem : δ - δs k - L (y (k + 1 + c)) ∈ J ^ (k + 1) • (⊤ : Submodule B (↥(LinearMap.ker p) →ₗ[B] GK)) := by
      have : δ - δs k - L (y (k + 1 + c)) = (δ - δs (k + 1 + c) - L (y (k + 1 + c))) + (δs (k + 1 + c) - δs k) := by abel
      rw [this]
      exact Submodule.add_mem _ (pow_smul_top_anti J (by omega) (hy (k + 1 + c))) (hδs_tel k (k + 1 + c) (by omega))
    have key := hkill k _ (k + 1) le_rfl hmem
    rw [LinearMap.comp_sub, LinearMap.comp_sub, sub_eq_zero, sub_eq_iff_eq_add] at key
    rw [LinearMap.add_comp, ← hδs k, LinearMap.comp_assoc, ← hL, hLφ', key, add_comm]

end S_LinearMap_exists_forall_comp_eq_comp_subtype_eq_of_forall_sub_mem_pow_smul_sup_range
end P2MW

-- merged from Theorems/Thm_LinearMap_exists_forall_comp_eq_comp_subtype_eq_of_forall_sub_mem_pow_smul_sup_range.lean
section
set_option autoImplicit false

universe u

theorem LinearMap.exists_forall_comp_eq_comp_subtype_eq_of_forall_sub_mem_pow_smul_sup_range
    {B : Type u} [CommRing B] [IsNoetherianRing B] (J : Ideal B)
    {GE GK : Type u} [AddCommGroup GE] [Module B GE] [AddCommGroup GK] [Module B GK] [Module.Finite B GK]
    {r : ℕ} (p : (Fin r → B) →ₗ[B] GE) (hp : Function.Surjective p)
    (F E : ℕ → Type u) [∀ k, AddCommGroup (F k)] [∀ k, Module B (F k)] [∀ k, AddCommGroup (E k)] [∀ k, Module B (E k)]
    (φ : ∀ k, F (k + 1) →ₗ[B] F k) (hφs : ∀ k, Function.Surjective (φ k))
    (hφk : ∀ k, LinearMap.ker (φ k) = J ^ (k + 1) • (⊤ : Submodule B (F (k + 1))))
    (ε : ∀ k, F k →ₗ[B] E k) (ψE : ∀ k, GE →ₗ[B] E k) (lam : ∀ k, GK →ₗ[B] F k)
    (hlamc : ∀ k, φ k ∘ₗ lam (k + 1) = lam k) (hlamr : ∀ k, LinearMap.range (lam k) = LinearMap.ker (ε k))

    (ℓ : ∀ n, (Fin r → B) →ₗ[B] F n) (hℓε : ∀ n, ε n ∘ₗ ℓ n = ψE n ∘ₗ p) (hℓφ : ∀ n, φ n ∘ₗ ℓ (n + 1) = ℓ n)
    (δs : ∀ n, ↥(LinearMap.ker p) →ₗ[B] GK) (hδs : ∀ n, lam n ∘ₗ δs n = ℓ n ∘ₗ (LinearMap.ker p).subtype)
    (hδsc : ∀ n, δs (n + 1) - δs n ∈ J ^ (n + 1) • (⊤ : Submodule B (↥(LinearMap.ker p) →ₗ[B] GK)))

    (δ : ↥(LinearMap.ker p) →ₗ[B] GK)
    (hδ : ∀ n, δ - δs n ∈ J ^ (n + 1) • (⊤ : Submodule B (↥(LinearMap.ker p) →ₗ[B] GK)) ⊔
      LinearMap.range (LinearMap.lcomp B GK (LinearMap.ker p).subtype)) :
    ∃ ℓ' : ∀ k, (Fin r → B) →ₗ[B] F k,
      (∀ k, φ k ∘ₗ ℓ' (k + 1) = ℓ' k) ∧
      (∀ k, ε k ∘ₗ ℓ' k = ψE k ∘ₗ p) ∧
      (∀ k, ℓ' k ∘ₗ (LinearMap.ker p).subtype = lam k ∘ₗ δ) := by p2m_exact_reverting @_root_.P2MW.S_LinearMap_exists_forall_comp_eq_comp_subtype_eq_of_forall_sub_mem_pow_smul_sup_range.solution

end
