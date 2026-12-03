import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Quotient
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.NonUnitalNonAssocAlgebra
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Quotient
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Theorems.Thm_Representation_centralizer_eq_adjoin_and_isField_of_isSimple_of_forall_commute

namespace P2MW.S_Representation_exists_submodule_quotient_line_of_commutator_le_of_isPGroup

set_option autoImplicit false

universe u v

namespace S17L5a

variable {p : ℕ} [Fact p.Prime] {Γ : Type u} [Group Γ]
variable {V : Type v} [AddCommGroup V] [Module (ZMod p) V]

local notation "k" => ZMod p

noncomputable def quotRep (ρ : Representation k Γ V) (W : Submodule k V)
    (hW : ∀ (g : Γ) (v : V), v ∈ W → ρ g v ∈ W) : Representation k Γ (V ⧸ W) where
  toFun g := W.mapQ W (ρ g) (fun v hv => hW g v hv)
  map_one' := by
    apply LinearMap.ext
    intro q
    induction q using Submodule.Quotient.induction_on with
    | H v => rw [Submodule.mapQ_apply, map_one]; rfl
  map_mul' a b := by
    apply LinearMap.ext
    intro q
    induction q using Submodule.Quotient.induction_on with
    | H v => rw [Submodule.mapQ_apply, map_mul]; rfl

theorem quotRep_mkQ (ρ : Representation k Γ V) (W : Submodule k V)
    (hW : ∀ (g : Γ) (v : V), v ∈ W → ρ g v ∈ W) (g : Γ) (v : V) :
    quotRep ρ W hW g (W.mkQ v) = W.mkQ (ρ g v) := rfl

theorem exists_maximal_stable [Finite V] [Nontrivial V] (ρ : Representation k Γ V) :
    ∃ W : Submodule k V, (∀ (g : Γ) (v : V), v ∈ W → ρ g v ∈ W) ∧ W ≠ ⊤ ∧
      ∀ W' : Submodule k V, (∀ (g : Γ) (v : V), v ∈ W' → ρ g v ∈ W') → W' ≠ ⊤ → W ≤ W' → W' = W := by
  haveI : Finite (Submodule k V) :=
    Finite.of_injective (fun W : Submodule k V => (W : Set V)) SetLike.coe_injective
  have hbot : (∀ (g : Γ) (v : V), v ∈ (⊥ : Submodule k V) → ρ g v ∈ (⊥ : Submodule k V)) ∧ (⊥ : Submodule k V) ≠ ⊤ := by
    refine ⟨fun g v hv => ?_, bot_ne_top⟩
    rw [(Submodule.mem_bot k).mp hv, map_zero]
    exact Submodule.zero_mem _
  obtain ⟨W, -, hW⟩ := Finite.exists_le_maximal
    (p := fun W : Submodule k V => (∀ (g : Γ) (v : V), v ∈ W → ρ g v ∈ W) ∧ W ≠ ⊤) hbot
  exact ⟨W, hW.prop.1, hW.prop.2, fun W' h1 h2 hle => le_antisymm (hW.2 ⟨h1, h2⟩ hle) hle⟩

theorem quot_simple (ρ : Representation k Γ V) (W : Submodule k V)
    (hW : ∀ (g : Γ) (v : V), v ∈ W → ρ g v ∈ W)
    (hmax : ∀ W' : Submodule k V, (∀ (g : Γ) (v : V), v ∈ W' → ρ g v ∈ W') → W' ≠ ⊤ → W ≤ W' → W' = W)
    (W' : Submodule k (V ⧸ W)) (hW' : ∀ (g : Γ) (q : V ⧸ W), q ∈ W' → quotRep ρ W hW g q ∈ W') :
    W' = ⊥ ∨ W' = ⊤ := by
  let W'' : Submodule k V := W'.comap W.mkQ
  have hst : ∀ (g : Γ) (v : V), v ∈ W'' → ρ g v ∈ W'' := by
    intro g v hv
    show W.mkQ (ρ g v) ∈ W'
    rw [← quotRep_mkQ ρ W hW]
    exact hW' g _ hv
  have hle : W ≤ W'' := by
    intro w hw
    show W.mkQ w ∈ W'
    rw [Submodule.mkQ_apply, (Submodule.Quotient.mk_eq_zero W).mpr hw]
    exact Submodule.zero_mem _
  have hmap : W' = W''.map W.mkQ := (Submodule.map_comap_eq_of_surjective W.mkQ_surjective W').symm
  by_cases htop : W'' = ⊤
  · right
    rw [hmap, htop, Submodule.map_top, Submodule.range_mkQ]
  · left
    rw [hmap, hmax W'' hst htop hle, Submodule.mkQ_map_self]

theorem prime_dvd_natCard {Q : Type*} [AddCommGroup Q] [Module k Q] [Finite Q] [Nontrivial Q] :
    p ∣ Nat.card Q := by
  have hp : p.Prime := Fact.out
  obtain ⟨q, hq⟩ := exists_ne (0 : Q)
  have hkill : p • q = 0 := by
    rw [← Nat.cast_smul_eq_nsmul k p q, ZMod.natCast_self, zero_smul]
  have horder : addOrderOf q ∣ p := addOrderOf_dvd_of_nsmul_eq_zero hkill
  have hone : addOrderOf q ≠ 1 := fun h => hq (AddMonoid.addOrderOf_eq_one_iff.mp h)
  have hqp : addOrderOf q = p := ((Nat.dvd_prime hp).mp horder).resolve_left hone
  calc p = addOrderOf q := hqp.symm
    _ ∣ Nat.card Q := addOrderOf_dvd_natCard q

theorem apply_eq_self_of_mem {Q : Type*} [AddCommGroup Q] [Module k Q] [Finite Q] [Nontrivial Q]
    (τ : Representation k Γ Q) (P : Subgroup Γ) [P.Normal] (hP : IsPGroup p ↥P)
    (hsimple : ∀ W : Submodule k Q, (∀ (g : Γ) (q : Q), q ∈ W → τ g q ∈ W) → W = ⊥ ∨ W = ⊤)
    {n : Γ} (hn : n ∈ P) (q : Q) : τ n q = q := by

  let Fix : Submodule k Q :=
    { carrier := {q | ∀ n : Γ, n ∈ P → τ n q = q}
      add_mem' := fun {a b} ha hb n hn => by rw [map_add, ha n hn, hb n hn]
      zero_mem' := fun n _ => map_zero _
      smul_mem' := fun c {a} ha n hn => by rw [map_smul, ha n hn] }
  have hstable : ∀ (g : Γ) (q : Q), q ∈ Fix → τ g q ∈ Fix := by
    intro g q hq m hm
    have hconj : g⁻¹ * m * g ∈ P := by
      have h := Subgroup.Normal.conj_mem inferInstance m hm g⁻¹
      rwa [inv_inv] at h
    calc τ m (τ g q) = τ (m * g) q := by rw [map_mul]; rfl
      _ = τ (g * (g⁻¹ * m * g)) q := by rw [mul_assoc g⁻¹ m g, mul_inv_cancel_left]
      _ = τ g (τ (g⁻¹ * m * g) q) := by rw [map_mul]; rfl
      _ = τ g q := by rw [hq _ hconj]

  letI : MulAction ↥P Q := MulAction.compHom Q ((τ : Γ →* Module.End k Q).comp P.subtype)
  have hsmul : ∀ (m : ↥P) (q : Q), m • q = τ (m : Γ) q := fun _ _ => rfl
  have h0 : (0 : Q) ∈ MulAction.fixedPoints (↥P) Q := fun m => by rw [hsmul, map_zero]
  obtain ⟨b, hbfix, hb0⟩ := hP.exists_fixed_point_of_prime_dvd_card_of_fixed_point Q prime_dvd_natCard h0
  have hbmem : b ∈ Fix := fun m hm => by rw [← hsmul ⟨m, hm⟩ b]; exact hbfix ⟨m, hm⟩
  rcases hsimple Fix hstable with hbot | htop
  · exfalso
    rw [hbot] at hbmem
    exact hb0 ((Submodule.mem_bot k).mp hbmem).symm
  · have hq : q ∈ Fix := by rw [htop]; exact Submodule.mem_top
    exact hq n hn

end S17L5a

open S17L5a in
theorem solution
    (p : ℕ) [Fact p.Prime]
    {Γ : Type u} [Group Γ] [Finite Γ] (P : Subgroup Γ) [P.Normal] (hP : IsPGroup p ↥P)
    (hcomm : ∀ a b : Γ, a⁻¹ * b⁻¹ * a * b ∈ P)
    {V : Type v} [AddCommGroup V] [Module (ZMod p) V] [Finite V] [Nontrivial V]
    (ρ : Representation (ZMod p) Γ V) :
    ∃ W : Submodule (ZMod p) V, (∀ (g : Γ) (v : V), v ∈ W → ρ g v ∈ W) ∧ W ≠ ⊤ ∧
      ∃ (F : Type) (_ : Field F) (_ : Fintype F) (_ : Module F (V ⧸ W)) (r : ℕ),
        0 < r ∧ Fintype.card F = p ^ r ∧
        (∀ (m : ℕ) (q : V ⧸ W), (m : F) • q = m • q) ∧
        Module.finrank F (V ⧸ W) = 1 ∧
        (∀ g : Γ, ∃ a : F, ∀ v : V, W.mkQ (ρ g v) = a • W.mkQ v) := by
  classical

  obtain ⟨W, hW, hWtop, hmax⟩ := exists_maximal_stable ρ
  let Q := V ⧸ W
  haveI : Finite Q := Finite.of_surjective W.mkQ W.mkQ_surjective
  let τ : Representation (ZMod p) Γ Q := quotRep ρ W hW
  have hτ : ∀ (g : Γ) (v : V), τ g (W.mkQ v) = W.mkQ (ρ g v) := fun g v => rfl
  haveI : Nontrivial Q := by
    obtain ⟨v, hv⟩ : ∃ v : V, v ∉ W := by
      by_contra h
      exact hWtop (eq_top_iff.mpr fun v _ => not_not.mp (not_exists.mp h v))
    exact nontrivial_of_ne (W.mkQ v) 0 (fun h0 => hv ((Submodule.Quotient.mk_eq_zero W).mp h0))
  have hsimple : ∀ W' : Submodule (ZMod p) Q, (∀ (g : Γ) (q : Q), q ∈ W' → τ g q ∈ W') → W' = ⊥ ∨ W' = ⊤ :=
    quot_simple ρ W hW hmax

  have htriv : ∀ n ∈ P, ∀ q : Q, τ n q = q := fun n hn q => apply_eq_self_of_mem τ P hP hsimple hn q
  have hcommτ : ∀ a b : Γ, τ a * τ b = τ b * τ a := by
    intro a b
    have hid : τ (a⁻¹ * b⁻¹ * a * b) = 1 := LinearMap.ext fun q => htriv _ (hcomm a b) q
    have hab : b * a * (a⁻¹ * b⁻¹ * a * b) = a * b := by group
    calc τ a * τ b = τ (a * b) := (map_mul τ a b).symm
      _ = τ (b * a * (a⁻¹ * b⁻¹ * a * b)) := by rw [hab]
      _ = τ b * τ a := by rw [map_mul, map_mul, hid, mul_one]

  obtain ⟨hCadj, hCfield, hCbij⟩ :=
    Representation.centralizer_eq_adjoin_and_isField_of_isSimple_of_forall_commute τ hsimple hcommτ
  set C := Subalgebra.centralizer (ZMod p) (Set.range (τ : Γ → Module.End (ZMod p) Q)) with hC
  letI : Field ↥C := hCfield.toField
  haveI : Finite (Module.End (ZMod p) Q) :=
    Finite.of_injective (fun f : Module.End (ZMod p) Q => (f : Q → Q)) (fun f g h => LinearMap.ext (congrFun h))
  letI : Fintype ↥C := Fintype.ofFinite ↥C

  haveI : CharP ↥C p := charP_of_injective_algebraMap (algebraMap (ZMod p) ↥C).injective p
  obtain ⟨r, -, hr⟩ := FiniteField.card ↥C p

  let F := GaloisField p r
  haveI : Finite F := Module.finite_of_finite (ZMod p)
  letI : Fintype F := Fintype.ofFinite F
  have hr' : Nat.card ↥C = p ^ (r : ℕ) := by rw [← Fintype.card_eq_nat_card]; exact hr
  have hrF : Fintype.card F = p ^ (r : ℕ) := by rw [Fintype.card_eq_nat_card]; exact GaloisField.card p r r.ne_zero
  let e : ↥C ≃ₐ[ZMod p] F := GaloisField.algEquivGaloisField p r hr'
  let f : F →+* Module.End (ZMod p) Q := (C.val : ↥C →ₐ[ZMod p] Module.End (ZMod p) Q).toRingHom.comp e.symm.toAlgHom.toRingHom
  have hf : ∀ c : ↥C, f (e c) = (c : Module.End (ZMod p) Q) := by
    intro c
    simp [f]
  letI modF : Module F Q := Module.compHom Q f
  have hsmulF : ∀ (a : F) (q : Q), a • q = f a q := fun _ _ => rfl
  refine ⟨W, hW, hWtop, F, inferInstance, inferInstance, modF, (r : ℕ), r.pos, hrF, ?_, ?_, ?_⟩
  ·
    intro m q
    rw [hsmulF, map_natCast, Module.End.natCast_apply]
  ·
    obtain ⟨v, hv⟩ := exists_ne (0 : Q)
    refine finrank_eq_one_iff'.mpr ⟨v, hv, fun w => ?_⟩
    obtain ⟨φ, hφ⟩ := (hCbij v hv).2 w
    refine ⟨e φ, ?_⟩
    rw [hsmulF, hf]
    exact hφ
  ·
    intro g
    have hg : (τ g : Module.End (ZMod p) Q) ∈ C := by
      rw [hCadj]
      exact Algebra.subset_adjoin ⟨g, rfl⟩
    refine ⟨e ⟨τ g, hg⟩, fun v => ?_⟩
    rw [hsmulF, hf, ← hτ]

end S_Representation_exists_submodule_quotient_line_of_commutator_le_of_isPGroup
end P2MW

-- merged from Theorems/Thm_Representation_exists_submodule_quotient_line_of_commutator_le_of_isPGroup.lean
section
set_option autoImplicit false

universe u v

theorem Representation.exists_submodule_quotient_line_of_commutator_le_of_isPGroup
    (p : ℕ) [Fact p.Prime]
    {Γ : Type u} [Group Γ] [Finite Γ] (P : Subgroup Γ) [P.Normal] (hP : IsPGroup p ↥P)
    (hcomm : ∀ a b : Γ, a⁻¹ * b⁻¹ * a * b ∈ P)
    {V : Type v} [AddCommGroup V] [Module (ZMod p) V] [Finite V] [Nontrivial V]
    (ρ : Representation (ZMod p) Γ V) :
    ∃ W : Submodule (ZMod p) V, (∀ (g : Γ) (v : V), v ∈ W → ρ g v ∈ W) ∧ W ≠ ⊤ ∧
      ∃ (F : Type) (_ : Field F) (_ : Fintype F) (_ : Module F (V ⧸ W)) (r : ℕ),
        0 < r ∧ Fintype.card F = p ^ r ∧
        (∀ (m : ℕ) (q : V ⧸ W), (m : F) • q = m • q) ∧
        Module.finrank F (V ⧸ W) = 1 ∧
        (∀ g : Γ, ∃ a : F, ∀ v : V, W.mkQ (ρ g v) = a • W.mkQ v) := by p2m_exact_reverting @_root_.P2MW.S_Representation_exists_submodule_quotient_line_of_commutator_le_of_isPGroup.solution

end
