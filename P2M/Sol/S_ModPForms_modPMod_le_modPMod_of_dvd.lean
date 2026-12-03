import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_CuspForm_ModPForms
import P2M.Util
namespace P2MW.S_ModPForms_modPMod_le_modPMod_of_dvd
set_option autoImplicit false
set_option maxHeartbeats 6400000
set_option synthInstance.maxHeartbeats 1600000

namespace ModPForms
p2m_export "ModPForms" "modPCusp modPMod"
namespace LevelIncl
p2m_open "ModPForms"
open scoped MatrixGroups

variable {M N : ℕ} (k : ℤ)

theorem Gamma0_le_of_dvd (hMN : M ∣ N) :
    CongruenceSubgroup.Gamma0 N ≤ CongruenceSubgroup.Gamma0 M := fun A hA => by
  rw [CongruenceSubgroup.Gamma0_mem] at hA ⊢
  have h := congrArg (ZMod.castHom hMN (ZMod M)) hA
  rwa [map_intCast, map_zero] at h

theorem Gamma0GL_le_of_dvd (hMN : M ∣ N) :
    ((CongruenceSubgroup.Gamma0 N : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)) ≤
      ((CongruenceSubgroup.Gamma0 M : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)) :=
  Subgroup.map_mono (Gamma0_le_of_dvd hMN)

def restrictCusp (hMN : M ∣ N) (f : CuspForm (CongruenceSubgroup.Gamma0 M) k) :
    CuspForm (CongruenceSubgroup.Gamma0 N) k where
  toFun := ⇑f
  slash_action_eq' := fun γ hγ => SlashInvariantFormClass.slash_action_eq f γ (Gamma0GL_le_of_dvd hMN hγ)
  holo' := CuspFormClass.holo f
  zero_at_cusps' := fun hc => CuspFormClass.zero_at_cusps f (hc.mono (Gamma0GL_le_of_dvd hMN))

def restrictMod (hMN : M ∣ N) (f : ModularForm (CongruenceSubgroup.Gamma0 M) k) :
    ModularForm (CongruenceSubgroup.Gamma0 N) k where
  toFun := ⇑f
  slash_action_eq' := fun γ hγ => SlashInvariantFormClass.slash_action_eq f γ (Gamma0GL_le_of_dvd hMN hγ)
  holo' := ModularFormClass.holo f
  bdd_at_cusps' := fun hc => ModularFormClass.bdd_at_cusps f (hc.mono (Gamma0GL_le_of_dvd hMN))

@[scoped simp] theorem coe_restrictCusp (hMN : M ∣ N) (f : CuspForm (CongruenceSubgroup.Gamma0 M) k) :
    ⇑(restrictCusp k hMN f) = ⇑f := rfl
@[scoped simp] theorem coe_restrictMod (hMN : M ∣ N) (f : ModularForm (CongruenceSubgroup.Gamma0 M) k) :
    ⇑(restrictMod k hMN f) = ⇑f := rfl

theorem modPMod_le_modPMod_of_dvd (M N : ℕ) (hMN : M ∣ N) (k : ℤ) (F : Type) [Field F] :
    ModPForms.modPMod M k F ≤ ModPForms.modPMod N k F := by
  refine Submodule.span_mono ?_
  rintro φ ⟨f, a, ha, rfl⟩
  exact ⟨restrictMod k hMN f, a, fun n => by rw [coe_restrictMod]; exact ha n, rfl⟩

end ModPForms.LevelIncl
p2m_reactivate "P2MW.S_ModPForms_modPMod_le_modPMod_of_dvd.ModPForms P2MW.S_ModPForms_modPMod_le_modPMod_of_dvd.ModPForms.LevelIncl"
p2m_reactivate "P2MW.S_ModPForms_modPMod_le_modPMod_of_dvd.ModPForms"

theorem solution (M N : ℕ) (hMN : M ∣ N) (k : ℤ) (F : Type) [Field F] :
    ModPForms.modPMod M k F ≤ ModPForms.modPMod N k F :=
  ModPForms.LevelIncl.modPMod_le_modPMod_of_dvd M N hMN k F
