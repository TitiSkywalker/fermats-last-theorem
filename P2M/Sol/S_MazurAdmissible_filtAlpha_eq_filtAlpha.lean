import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_MazurAdmissible_GaloisModule
import P2M.Util
namespace P2MW.S_MazurAdmissible_filtAlpha_eq_filtAlpha

set_option autoImplicit false

noncomputable section

namespace MazurAdmissible
p2m_export "MazurAdmissible" "OpenAction IsTrivialStep IsCyclotomicStep AdmissibleChain filtAlpha filtLength"
p2m_open "MazurAdmissible"

variable {M : Type*} [AddCommGroup M]
local notation "Qbar" => AlgebraicClosure ℚ

section JH

local notation "Gal" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

namespace OpenAction p2m_export "MazurAdmissible.OpenAction" "φ mk" end OpenAction
namespace OpenAction
p2m_open_scoped "MazurAdmissible.OpenAction" in

private def _root_.MazurAdmissible.OpenAction.toRep (Φ : OpenAction M) : Representation ℤ Gal M where
  toFun σ := (Φ.φ σ : M ≃+ M).toAddMonoidHom.toIntLinearMap
  map_one' := by
    ext x
    show Φ.φ 1 x = x
    rw [map_one]
    rfl
  map_mul' σ τ := by
    ext x
    show Φ.φ (σ * τ) x = Φ.φ σ (Φ.φ τ x)

    have h := congrArg (fun e : AddAut M => e x) (map_mul Φ.φ σ τ)
    exact h.trans rfl

end OpenAction
p2m_export "MazurAdmissible" "OpenAction.toRep"
p2m_open_scoped "MazurAdmissible.OpenAction" in
@[scoped simp] theorem OpenAction.toRep_apply (Φ : OpenAction M) (σ : Gal) (x : M) :
    Φ.toRep σ x = Φ.φ σ x := rfl

p2m_reactivate "P2MW.S_MazurAdmissible_filtAlpha_eq_filtAlpha.MazurAdmissible.OpenAction"
namespace OpenAction
p2m_open_scoped "MazurAdmissible.OpenAction" in

private def _root_.MazurAdmissible.OpenAction.V (Φ : OpenAction M) : Type _ := M

end OpenAction
p2m_export "MazurAdmissible" "OpenAction.V"
p2m_open_scoped "MazurAdmissible.OpenAction" in
scoped instance OpenAction.instAddCommGroupV (Φ : OpenAction M) : AddCommGroup Φ.V :=
  inferInstanceAs (AddCommGroup M)

p2m_reactivate "P2MW.S_MazurAdmissible_filtAlpha_eq_filtAlpha.MazurAdmissible.OpenAction"
p2m_open_scoped "MazurAdmissible.OpenAction" in
noncomputable scoped instance OpenAction.instModuleV (Φ : OpenAction M) : Module (MonoidAlgebra ℤ Gal) Φ.V :=
  Module.compHom M Φ.toRep.asAlgebraHom.toRingHom

p2m_reactivate "P2MW.S_MazurAdmissible_filtAlpha_eq_filtAlpha.MazurAdmissible.OpenAction"
p2m_open_scoped "MazurAdmissible.OpenAction" in
theorem OpenAction.smul_def (Φ : OpenAction M) (r : MonoidAlgebra ℤ Gal) (v : Φ.V) :
    r • v = (Φ.toRep.asAlgebraHom r (show M from v) : M) := rfl

p2m_open_scoped "MazurAdmissible.OpenAction" in
theorem OpenAction.of_smul (Φ : OpenAction M) (g : Gal) (v : Φ.V) :
    MonoidAlgebra.of ℤ Gal g • v = (Φ.φ g (show M from v) : M) := by
  rw [OpenAction.smul_def, Representation.asAlgebraHom_of, OpenAction.toRep_apply]

namespace OpenAction
p2m_open_scoped "MazurAdmissible.OpenAction" in

private def _root_.MazurAdmissible.OpenAction.toSub (Φ : OpenAction M) (S : AddSubgroup M)
    (hS : ∀ σ : Gal, ∀ x ∈ S, Φ.φ σ x ∈ S) : Submodule (MonoidAlgebra ℤ Gal) Φ.V where
  carrier := (S : Set M)
  add_mem' {a b} ha hb := S.add_mem ha hb
  zero_mem' := S.zero_mem
  smul_mem' r v hv := by
    change (show M from v) ∈ S at hv
    induction r using MonoidAlgebra.induction_on with
    | of g => rw [OpenAction.of_smul]; exact hS g _ hv
    | add x y hx hy => rw [add_smul]; exact S.add_mem hx hy
    | smul r x hx =>
        rw [OpenAction.smul_def, map_smul, LinearMap.smul_apply, ← OpenAction.smul_def]
        exact S.zsmul_mem hx r

end OpenAction
p2m_export "MazurAdmissible" "OpenAction.toSub"
p2m_open_scoped "MazurAdmissible.OpenAction" in
theorem OpenAction.toSub_toAddSubgroup (Φ : OpenAction M) (S : AddSubgroup M)
    (hS : ∀ σ : Gal, ∀ x ∈ S, Φ.φ σ x ∈ S) :
    (Φ.toSub S hS).toAddSubgroup = S := SetLike.coe_injective rfl

namespace OpenAction
p2m_open_scoped "MazurAdmissible.OpenAction" in
private theorem _root_.MazurAdmissible.OpenAction.toSub_mono (Φ : OpenAction M) {S T : AddSubgroup M}
    (hS : ∀ σ : Gal, ∀ x ∈ S, Φ.φ σ x ∈ S) (hT : ∀ σ : Gal, ∀ x ∈ T, Φ.φ σ x ∈ T) (h : S ≤ T) :
    Φ.toSub S hS ≤ Φ.toSub T hT := fun _ hv => h hv

end OpenAction
p2m_export "MazurAdmissible" "OpenAction.toSub_mono"
namespace OpenAction
p2m_open_scoped "MazurAdmissible.OpenAction" in
private theorem _root_.MazurAdmissible.OpenAction.toSub_congr (Φ : OpenAction M) {S T : AddSubgroup M}
    (hS : ∀ σ : Gal, ∀ x ∈ S, Φ.φ σ x ∈ S) (hT : ∀ σ : Gal, ∀ x ∈ T, Φ.φ σ x ∈ T) (h : S = T) :
    Φ.toSub S hS = Φ.toSub T hT := by
  subst h; rfl

end OpenAction
p2m_export "MazurAdmissible" "OpenAction.toSub_congr"
namespace OpenAction
p2m_open_scoped "MazurAdmissible.OpenAction" in

private theorem _root_.MazurAdmissible.OpenAction.natCard_toSub_quot (Φ : OpenAction M) {S T : AddSubgroup M}
    (hS : ∀ σ : Gal, ∀ x ∈ S, Φ.φ σ x ∈ S) (hT : ∀ σ : Gal, ∀ x ∈ T, Φ.φ σ x ∈ T) :
    Nat.card (↥(Φ.toSub T hT) ⧸ Submodule.comap (Φ.toSub T hT).subtype (Φ.toSub S hS)) =
      Nat.card (↥T ⧸ S.addSubgroupOf T) := by
  show (Φ.toSub S hS).toAddSubgroup.relIndex (Φ.toSub T hT).toAddSubgroup = S.relIndex T
  rw [OpenAction.toSub_toAddSubgroup, OpenAction.toSub_toAddSubgroup]
  rfl

end OpenAction
p2m_export "MazurAdmissible" "OpenAction.natCard_toSub_quot"

theorem isSimpleModule_of_natCard_prime {R N : Type*} [Ring R] [AddCommGroup N] [Module R N]
    {q : ℕ} (hq : q.Prime) (h : Nat.card N = q) : IsSimpleModule R N := by
  haveI : Finite N := Nat.finite_of_card_ne_zero (h ▸ hq.ne_zero)
  haveI : Nontrivial N := Finite.one_lt_card_iff_nontrivial.mp (h ▸ hq.one_lt)
  have key : ∀ P : Submodule R N, P = ⊥ ∨ P = ⊤ := fun P => by
    have hdvd : Nat.card P ∣ q := h ▸ P.toAddSubgroup.card_addSubgroup_dvd_card
    rcases (Nat.dvd_prime hq).mp hdvd with h1 | hP
    · left
      rw [eq_bot_iff]
      intro x hx
      have hs : Subsingleton P := (Nat.card_eq_one_iff_unique.mp h1).1
      have : (⟨x, hx⟩ : P) = 0 := Subsingleton.elim _ _
      simpa using congrArg Subtype.val this
    · right
      apply Submodule.toAddSubgroup_injective
      rw [Submodule.top_toAddSubgroup]
      exact AddSubgroup.eq_top_of_card_eq _ (hP.trans h.symm)
  haveI : IsSimpleOrder (Submodule R N) := ⟨key⟩
  exact ⟨⟩

namespace AdmissibleChain p2m_export "MazurAdmissible.AdmissibleChain" "tag hmono step n mk hact htop hbot hcard" end AdmissibleChain
namespace AdmissibleChain
p2m_open_scoped "MazurAdmissible.AdmissibleChain" in

private theorem _root_.MazurAdmissible.AdmissibleChain.step_stable {q : ℕ} (hq : q.Prime) {Φ : OpenAction M} (c : AdmissibleChain q Φ)
    (i : Fin (c.n + 1)) : ∀ σ : Gal, ∀ x ∈ c.step i, Φ.φ σ x ∈ c.step i := by
  haveI : Fact q.Prime := ⟨hq⟩
  induction i using Fin.induction with
  | zero => intro σ x hx; rw [c.hbot] at hx ⊢; rw [AddSubgroup.mem_bot] at hx; subst hx; simp
  | succ i _ =>
    intro σ x hx
    have hact := c.hact i
    by_cases htag : c.tag i = true
    · rw [if_pos htag] at hact
      have h := hact σ x hx
      have := (c.step i.succ).add_mem (c.hmono i h) hx
      rwa [sub_add_cancel] at this
    · rw [if_neg htag] at hact
      obtain ⟨ζ, hζ⟩ : ∃ ζ : Qbar, IsPrimitiveRoot ζ q := by
        obtain ⟨ζ, hζ⟩ := IsAlgClosed.exists_root (Polynomial.cyclotomic q Qbar) (by
          rw [Polynomial.degree_cyclotomic]
          exact_mod_cast (Nat.totient_pos.mpr hq.pos).ne')
        exact ⟨ζ, Polynomial.isRoot_cyclotomic_iff.mp hζ⟩
      obtain ⟨a, -, ha⟩ := hζ.eq_pow_of_pow_eq_one (ξ := σ ζ) (by rw [← map_pow, hζ.pow_eq_one, map_one])
      have h := hact σ ζ hζ a ha.symm x hx
      have := (c.step i.succ).add_mem (c.hmono i h) ((c.step i.succ).nsmul_mem hx a)
      rwa [sub_add_cancel] at this

end AdmissibleChain
p2m_export "MazurAdmissible" "AdmissibleChain.step_stable"
namespace AdmissibleChain
p2m_open_scoped "MazurAdmissible.AdmissibleChain" in

private def _root_.MazurAdmissible.AdmissibleChain.toCompositionSeries {q : ℕ} (hq : q.Prime) {Φ : OpenAction M} (c : AdmissibleChain q Φ) :
    CompositionSeries (Submodule (MonoidAlgebra ℤ Gal) Φ.V) where
  length := c.n
  toFun i := Φ.toSub (c.step i) (c.step_stable hq i)
  step i := by
    show Φ.toSub (c.step i.castSucc) (c.step_stable hq _) ⋖ Φ.toSub (c.step i.succ) (c.step_stable hq _)
    rw [covBy_iff_quot_is_simple (Φ.toSub_mono _ _ (c.hmono i))]
    exact isSimpleModule_of_natCard_prime hq ((Φ.natCard_toSub_quot _ _).trans (c.hcard i))

end AdmissibleChain
p2m_export "MazurAdmissible" "AdmissibleChain.toCompositionSeries"

def TrivQuot (Φ : OpenAction M) (X Y : Submodule (MonoidAlgebra ℤ Gal) Φ.V) : Prop :=
  ∀ g : Gal, ∀ v ∈ Y, MonoidAlgebra.of ℤ Gal g • v - v ∈ X

theorem trivQuot_toSub_iff (Φ : OpenAction M) {S T : AddSubgroup M}
    (hS : ∀ σ : Gal, ∀ x ∈ S, Φ.φ σ x ∈ S) (hT : ∀ σ : Gal, ∀ x ∈ T, Φ.φ σ x ∈ T) :
    TrivQuot Φ (Φ.toSub S hS) (Φ.toSub T hT) ↔ IsTrivialStep Φ S T := by
  constructor
  · intro h σ x hx
    have h' := h σ x hx
    rw [OpenAction.of_smul] at h'
    exact h'
  · intro h g v hv
    rw [OpenAction.of_smul]
    exact h g _ hv

theorem trivQuot_iff_quotient (Φ : OpenAction M) {X Y : Submodule (MonoidAlgebra ℤ Gal) Φ.V} :
    TrivQuot Φ X Y ↔ ∀ g : Gal, ∀ z : ↥Y ⧸ Submodule.comap Y.subtype X,
      MonoidAlgebra.of ℤ Gal g • z = z := by
  constructor
  · intro h g z
    obtain ⟨y, rfl⟩ := Submodule.Quotient.mk_surjective _ z
    rw [← Submodule.Quotient.mk_smul, eq_comm, Submodule.Quotient.eq, Submodule.mem_comap,
      Submodule.subtype_apply, Submodule.coe_sub, Submodule.coe_smul]
    have := X.neg_mem (h g y y.2)
    rwa [neg_sub] at this
  · intro h g v hv
    have h' := h g (Submodule.Quotient.mk ⟨v, hv⟩)
    rw [← Submodule.Quotient.mk_smul, eq_comm, Submodule.Quotient.eq, Submodule.mem_comap,
      Submodule.subtype_apply, Submodule.coe_sub, Submodule.coe_smul] at h'
    have := X.neg_mem h'
    rwa [neg_sub] at this

theorem trivQuot_iff_of_iso (Φ : OpenAction M) {X₁ Y₁ X₂ Y₂ : Submodule (MonoidAlgebra ℤ Gal) Φ.V}
    (h : JordanHolderLattice.Iso (X₁, Y₁) (X₂, Y₂)) : TrivQuot Φ X₁ Y₁ ↔ TrivQuot Φ X₂ Y₂ := by
  obtain ⟨e⟩ : Nonempty ((↥Y₁ ⧸ Submodule.comap Y₁.subtype X₁) ≃ₗ[MonoidAlgebra ℤ Gal]
      (↥Y₂ ⧸ Submodule.comap Y₂.subtype X₂)) := ⟨JordanHolderLattice.Iso.linearEquiv h⟩
  rw [trivQuot_iff_quotient, trivQuot_iff_quotient]
  constructor
  · intro H g z
    apply e.symm.injective
    rw [LinearEquiv.map_smul]
    exact H g (e.symm z)
  · intro H g z
    apply e.injective
    rw [LinearEquiv.map_smul]
    exact H g (e z)

end JH
p2m_reactivate "P2MW.S_MazurAdmissible_filtAlpha_eq_filtAlpha.MazurAdmissible.OpenAction"

section Splice

local notation "Gal" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

variable {q : ℕ} {Φ : OpenAction M} {N : AddSubgroup M}
  {ΦN : OpenAction ↥N} {ΦQ : OpenAction (M ⧸ N)}
  (cN : AdmissibleChain q ΦN) (cQ : AdmissibleChain q ΦQ)

variable {cN cQ}

end Splice
p2m_reactivate "P2MW.S_MazurAdmissible_filtAlpha_eq_filtAlpha.MazurAdmissible.OpenAction"

section Splice2

local notation "Gal" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

variable {q : ℕ} {Φ : OpenAction M} {N : AddSubgroup M}
  {ΦN : OpenAction ↥N} {ΦQ : OpenAction (M ⧸ N)}

variable (hq : q.Prime)
  (hΦN : ∀ (σ : Gal) (x : ↥N), (ΦN.φ σ x : M) = Φ.φ σ x)
  (hΦQ : ∀ (σ : Gal) (x : M), ΦQ.φ σ (QuotientAddGroup.mk x) = QuotientAddGroup.mk (Φ.φ σ x))
  (cN : AdmissibleChain q ΦN) (cQ : AdmissibleChain q ΦQ)

end Splice2
p2m_reactivate "P2MW.S_MazurAdmissible_filtAlpha_eq_filtAlpha.MazurAdmissible.OpenAction"

theorem not_isTrivialStep_of_isCyclotomicStep {q : ℕ} (hq : q.Prime) (hq2 : q ≠ 2)
    (Φ : OpenAction M) {A B : AddSubgroup M} (hAB : A ≤ B)
    (hcard : Nat.card (↥B ⧸ A.addSubgroupOf B) = q)
    (hcyc : IsCyclotomicStep q Φ A B) : ¬ IsTrivialStep Φ A B := by
  intro htriv
  haveI : Fact q.Prime := ⟨hq⟩

  obtain ⟨ζ, hζ⟩ : ∃ ζ : Qbar, IsPrimitiveRoot ζ q := by
    obtain ⟨ζ, hζ⟩ := IsAlgClosed.exists_root (Polynomial.cyclotomic q Qbar) (by
      rw [Polynomial.degree_cyclotomic]
      exact_mod_cast (Nat.totient_pos.mpr hq.pos).ne')
    exact ⟨ζ, Polynomial.isRoot_cyclotomic_iff.mp hζ⟩
  have hζ2 : IsPrimitiveRoot (ζ ^ 2) q :=
    hζ.pow_of_coprime 2 ((Nat.coprime_primes Nat.prime_two hq).mpr hq2.symm)
  haveI : Algebra.IsAlgebraic ℚ Qbar := AlgebraicClosure.isAlgebraic ℚ
  haveI : Normal ℚ Qbar := ⟨fun x => IsAlgClosed.splits _⟩
  have hirr := Polynomial.cyclotomic.irreducible_rat hq.pos
  have hmin : minpoly ℚ (ζ ^ 2) = minpoly ℚ ζ := by
    rw [← hζ2.minpoly_eq_cyclotomic_of_irreducible hirr, ← hζ.minpoly_eq_cyclotomic_of_irreducible hirr]
  obtain ⟨σ, hσ⟩ := MulAction.mem_orbit_iff.mp ((Normal.minpoly_eq_iff_mem_orbit Qbar).mp hmin)

  have hσ' : σ ζ = ζ ^ 2 := hσ

  have hBA : B ≤ A := fun x hx => by
    have h1 := htriv σ x hx
    have h2 := hcyc σ ζ hζ 2 hσ' x hx
    have h3 := A.sub_mem h1 h2
    rwa [sub_sub_sub_cancel_left, two_nsmul, add_sub_cancel_right] at h3

  have hidx : (A.addSubgroupOf B).index = q := hcard
  rw [AddSubgroup.addSubgroupOf_eq_top.mpr hBA, AddSubgroup.index_top] at hidx
  exact hq.one_lt.ne hidx

end MazurAdmissible
p2m_reactivate "P2MW.S_MazurAdmissible_filtAlpha_eq_filtAlpha.MazurAdmissible.OpenAction P2MW.S_MazurAdmissible_filtAlpha_eq_filtAlpha.MazurAdmissible"

p2m_open "MazurAdmissible P2MW.S_MazurAdmissible_filtAlpha_eq_filtAlpha.MazurAdmissible"

theorem solution
    {M : Type*} [AddCommGroup M] {q : ℕ} (hq : q.Prime) (hq2 : q ≠ 2) {Φ : OpenAction M}
    (c c' : AdmissibleChain q Φ) : filtAlpha c = filtAlpha c' := by
  classical
  have hhead : (c.toCompositionSeries hq).head = (c'.toCompositionSeries hq).head := by
    show Φ.toSub (c.step 0) (c.step_stable hq 0) = Φ.toSub (c'.step 0) (c'.step_stable hq 0)
    exact Φ.toSub_congr _ _ (c.hbot.trans c'.hbot.symm)
  have hlast : (c.toCompositionSeries hq).last = (c'.toCompositionSeries hq).last := by
    show Φ.toSub (c.step (Fin.last c.n)) (c.step_stable hq _) =
      Φ.toSub (c'.step (Fin.last c'.n)) (c'.step_stable hq _)
    exact Φ.toSub_congr _ _ (c.htop.trans c'.htop.symm)
  obtain ⟨f, hf⟩ := CompositionSeries.jordan_holder _ _ hhead hlast

  have key : ∀ (d : AdmissibleChain q Φ) (i : Fin d.n), d.tag i = true ↔
      TrivQuot Φ (Φ.toSub (d.step i.castSucc) (d.step_stable hq _))
        (Φ.toSub (d.step i.succ) (d.step_stable hq _)) := by
    intro d i
    rw [trivQuot_toSub_iff]
    have hact := d.hact i
    constructor
    · intro ht; rwa [if_pos ht] at hact
    · intro htriv
      by_contra ht
      rw [if_neg ht] at hact
      exact not_isTrivialStep_of_isCyclotomicStep hq hq2 Φ (d.hmono i) (d.hcard i) hact htriv
  unfold filtAlpha
  refine Finset.card_equiv f fun i => ?_
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  exact (key c i).trans ((trivQuot_iff_of_iso Φ (hf i)).trans (key c' (f i)).symm)
