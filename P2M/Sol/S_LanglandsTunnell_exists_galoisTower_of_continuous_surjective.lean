import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Algebra.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Action.Continuous
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Instances.ZMod
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.WeakDual
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_LanglandsTunnell_GalRep
import P2M.Util
namespace P2MW.S_LanglandsTunnell_exists_galoisTower_of_continuous_surjective

set_option autoImplicit false

noncomputable section

namespace LanglandsTunnell
p2m_export "LanglandsTunnell" "galRep galRep_apply"
namespace P4
namespace TowerSol
p2m_open "LanglandsTunnell"

open scoped MatrixGroups

local notation "Γℚ" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
local notation "ℚbar" => AlgebraicClosure ℚ

variable (ρ : Γℚ →* GL (Fin 2) (ZMod 3))

theorem isClosed_ker (hcont : Continuous ρ) : IsClosed (ρ.ker : Set Γℚ) := by
  have : (ρ.ker : Set Γℚ) = ρ ⁻¹' {1} := by ext σ; exact MonoidHom.mem_ker
  rw [this]
  exact (isClosed_discrete _).preimage hcont

theorem isOpen_ker (hcont : Continuous ρ) : IsOpen (ρ.ker : Set Γℚ) := by
  have : (ρ.ker : Set Γℚ) = ρ ⁻¹' {1} := by ext σ; exact MonoidHom.mem_ker
  rw [this]
  exact (isOpen_discrete _).preimage hcont

def kerClosed (hcont : Continuous ρ) : ClosedSubgroup Γℚ := ⟨ρ.ker, isClosed_ker ρ hcont⟩

scoped instance kerClosed_normal (hcont : Continuous ρ) : (kerClosed ρ hcont).1.Normal :=
  inferInstanceAs ρ.ker.Normal

abbrev levelField (hcont : Continuous ρ) : IntermediateField ℚ ℚbar :=
  IntermediateField.fixedField (kerClosed ρ hcont).1

set_option backward.isDefEq.respectTransparency false in
theorem fixingSubgroup_levelField (hcont : Continuous ρ) :
    (levelField ρ hcont).fixingSubgroup = ρ.ker :=
  InfiniteGalois.fixingSubgroup_fixedField (kerClosed ρ hcont)

set_option backward.isDefEq.respectTransparency false in
theorem finiteDimensional_and_isGalois_levelField (hcont : Continuous ρ) :
    FiniteDimensional ℚ (levelField ρ hcont) ∧ IsGalois ℚ (levelField ρ hcont) := by
  rw [← InfiniteGalois.isOpen_and_normal_iff_finite_and_isGalois, fixingSubgroup_levelField]
  exact ⟨isOpen_ker ρ hcont, inferInstance⟩

scoped instance finiteDimensional_levelField (hcont : Continuous ρ) : FiniteDimensional ℚ (levelField ρ hcont) :=
  (finiteDimensional_and_isGalois_levelField ρ hcont).1

scoped instance isGalois_levelField (hcont : Continuous ρ) : IsGalois ℚ (levelField ρ hcont) :=
  (finiteDimensional_and_isGalois_levelField ρ hcont).2

scoped instance numberField_levelField (hcont : Continuous ρ) : NumberField (levelField ρ hcont) :=
  haveI : CharZero (levelField ρ hcont) := charZero_of_injective_algebraMap (algebraMap ℚ _).injective
  NumberField.mk

set_option backward.isDefEq.respectTransparency false in

def towerIso (hcont : Continuous ρ) (hsurj : Function.Surjective ρ) :
    ((levelField ρ hcont) ≃ₐ[ℚ] (levelField ρ hcont)) ≃* GL (Fin 2) (ZMod 3) :=
  (InfiniteGalois.normalAutEquivQuotient (kerClosed ρ hcont)).symm.trans
    (QuotientGroup.quotientKerEquivOfSurjective ρ hsurj)

set_option backward.isDefEq.respectTransparency false in

theorem galRep_towerIso (hcont : Continuous ρ) (hsurj : Function.Surjective ρ) :
    LanglandsTunnell.galRep (towerIso ρ hcont hsurj) = ρ := by
  ext1 σ
  rw [LanglandsTunnell.galRep_apply]
  show (QuotientGroup.quotientKerEquivOfSurjective ρ hsurj)
      ((InfiniteGalois.normalAutEquivQuotient (kerClosed ρ hcont)).symm
        (AlgEquiv.restrictNormalHom (F := ℚ) (K₁ := AlgebraicClosure ℚ) (levelField ρ hcont) σ)) = ρ σ
  rw [← InfiniteGalois.normalAutEquivQuotient_apply (kerClosed ρ hcont) σ, MulEquiv.symm_apply_apply]
  rfl

set_option backward.isDefEq.respectTransparency false in

theorem exists_tower_of_continuous_surjective (hcont : Continuous ρ) (hsurj : Function.Surjective ρ) :
    ∃ (L : IntermediateField ℚ ℚbar) (_ : NumberField ↥L) (_ : IsGalois ℚ ↥L)
      (e : (↥L ≃ₐ[ℚ] ↥L) ≃* GL (Fin 2) (ZMod 3)), LanglandsTunnell.galRep e = ρ :=
  ⟨levelField ρ hcont, inferInstance, inferInstance, towerIso ρ hcont hsurj, galRep_towerIso ρ hcont hsurj⟩

end LanglandsTunnell.P4.TowerSol
p2m_reactivate "P2MW.S_LanglandsTunnell_exists_galoisTower_of_continuous_surjective.LanglandsTunnell P2MW.S_LanglandsTunnell_exists_galoisTower_of_continuous_surjective.LanglandsTunnell.P4 P2MW.S_LanglandsTunnell_exists_galoisTower_of_continuous_surjective.LanglandsTunnell.P4.TowerSol"
p2m_reactivate "P2MW.S_LanglandsTunnell_exists_galoisTower_of_continuous_surjective.LanglandsTunnell P2MW.S_LanglandsTunnell_exists_galoisTower_of_continuous_surjective.LanglandsTunnell.P4"
p2m_reactivate "P2MW.S_LanglandsTunnell_exists_galoisTower_of_continuous_surjective.LanglandsTunnell"

end
p2m_reactivate "P2MW.S_LanglandsTunnell_exists_galoisTower_of_continuous_surjective.LanglandsTunnell P2MW.S_LanglandsTunnell_exists_galoisTower_of_continuous_surjective.LanglandsTunnell.P4 P2MW.S_LanglandsTunnell_exists_galoisTower_of_continuous_surjective.LanglandsTunnell.P4.TowerSol"

set_option autoImplicit false

open scoped MatrixGroups

theorem solution
    (ρ : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →* GL (Fin 2) (ZMod 3))
    (hcont : Continuous ρ) (hsurj : Function.Surjective ρ) :
    ∃ (L : IntermediateField ℚ (AlgebraicClosure ℚ)) (_ : NumberField ↥L) (_ : IsGalois ℚ ↥L)
      (e : (↥L ≃ₐ[ℚ] ↥L) ≃* GL (Fin 2) (ZMod 3)), LanglandsTunnell.galRep e = ρ :=
  LanglandsTunnell.P4.TowerSol.exists_tower_of_continuous_surjective ρ hcont hsurj

