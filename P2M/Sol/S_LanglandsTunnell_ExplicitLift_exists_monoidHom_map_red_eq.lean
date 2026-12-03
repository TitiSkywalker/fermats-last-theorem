import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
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
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_LanglandsTunnell_ExplicitLift
import Theorems.Thm_LanglandsTunnell_ExplicitLift_map_red_injOn_closure
import Theorems.Thm_LanglandsTunnell_ExplicitLift_exists_mem_closure_map_red_eq_of_det_ne_zero
namespace P2MW.S_LanglandsTunnell_ExplicitLift_exists_monoidHom_map_red_eq

set_option autoImplicit false

open scoped MatrixGroups

noncomputable section

namespace LanglandsTunnell
p2m_export "LanglandsTunnell" "ExplicitLift.map_red_injOn_closure ExplicitLift.exists_mem_closure_map_red_eq_of_det_ne_zero"
namespace ExplicitLift
p2m_export "LanglandsTunnell.ExplicitLift" "map_red_injOn_closure exists_mem_closure_map_red_eq_of_det_ne_zero"
namespace SEC
p2m_open "LanglandsTunnell.ExplicitLift LanglandsTunnell"

open FLT.ExplicitLift

abbrev G48 : Submonoid (Matrix (Fin 2) (Fin 2) (ℤ√(-2))) :=
  Submonoid.closure ({FLT.ExplicitLift.Slift, FLT.ExplicitLift.Tlift} : Set (Matrix (Fin 2) (Fin 2) (ℤ√(-2))))

noncomputable def lift (g : GL (Fin 2) (ZMod 3)) : Matrix (Fin 2) (Fin 2) (ℤ√(-2)) :=
  (LanglandsTunnell.ExplicitLift.exists_mem_closure_map_red_eq_of_det_ne_zero
    (g : Matrix (Fin 2) (Fin 2) (ZMod 3)) (g.det_ne_zero)).choose

theorem lift_mem (g : GL (Fin 2) (ZMod 3)) : lift g ∈ G48 :=
  (LanglandsTunnell.ExplicitLift.exists_mem_closure_map_red_eq_of_det_ne_zero
    (g : Matrix (Fin 2) (Fin 2) (ZMod 3)) (g.det_ne_zero)).choose_spec.1

theorem lift_map (g : GL (Fin 2) (ZMod 3)) :
    (lift g).map red = (g : Matrix (Fin 2) (Fin 2) (ZMod 3)) :=
  (LanglandsTunnell.ExplicitLift.exists_mem_closure_map_red_eq_of_det_ne_zero
    (g : Matrix (Fin 2) (Fin 2) (ZMod 3)) (g.det_ne_zero)).choose_spec.2

theorem map_mul_red (A B : Matrix (Fin 2) (Fin 2) (ℤ√(-2))) :
    (A * B).map red = A.map red * B.map red := Matrix.map_mul

theorem lift_one : lift 1 = 1 := by
  apply LanglandsTunnell.ExplicitLift.map_red_injOn_closure (lift_mem 1) (Submonoid.one_mem _)
  show (lift 1).map red = (1 : Matrix (Fin 2) (Fin 2) (ℤ√(-2))).map red
  rw [lift_map, Units.val_one, Matrix.map_one _ (map_zero red) (map_one red)]

theorem lift_mul (g h : GL (Fin 2) (ZMod 3)) : lift (g * h) = lift g * lift h := by
  apply LanglandsTunnell.ExplicitLift.map_red_injOn_closure (lift_mem (g * h))
    (Submonoid.mul_mem _ (lift_mem g) (lift_mem h))
  show (lift (g * h)).map red = (lift g * lift h).map red
  rw [map_mul_red, lift_map, lift_map, lift_map, Units.val_mul]

noncomputable def liftUnit (g : GL (Fin 2) (ZMod 3)) : GL (Fin 2) (ℤ√(-2)) where
  val := lift g
  inv := lift g⁻¹
  val_inv := by rw [← lift_mul, mul_inv_cancel, lift_one]
  inv_val := by rw [← lift_mul, inv_mul_cancel, lift_one]

noncomputable def psi : GL (Fin 2) (ZMod 3) →* GL (Fin 2) (ℤ√(-2)) where
  toFun := liftUnit
  map_one' := Units.ext lift_one
  map_mul' g h := Units.ext (lift_mul g h)

theorem map_red_psi (g : GL (Fin 2) (ZMod 3)) : Matrix.GeneralLinearGroup.map red (psi g) = g := by
  apply Units.ext
  change red.mapMatrix (lift g) = (g : Matrix (Fin 2) (Fin 2) (ZMod 3))
  rw [RingHom.mapMatrix_apply, lift_map]

theorem psi_mem (g : GL (Fin 2) (ZMod 3)) : ((psi g : GL (Fin 2) (ℤ√(-2))) : Matrix (Fin 2) (Fin 2) (ℤ√(-2))) ∈ G48 :=
  lift_mem g

end LanglandsTunnell.ExplicitLift.SEC

open LanglandsTunnell.ExplicitLift.SEC in
theorem solution :
    ∃ Ψ : GL (Fin 2) (ZMod 3) →* GL (Fin 2) (ℤ√(-2)),
      (∀ g : GL (Fin 2) (ZMod 3), Matrix.GeneralLinearGroup.map FLT.ExplicitLift.red (Ψ g) = g) ∧
      (∀ g : GL (Fin 2) (ZMod 3), ((Ψ g : GL (Fin 2) (ℤ√(-2))) : Matrix (Fin 2) (Fin 2) (ℤ√(-2))) ∈
        Submonoid.closure
          ({FLT.ExplicitLift.Slift, FLT.ExplicitLift.Tlift} : Set (Matrix (Fin 2) (Fin 2) (ℤ√(-2))))) :=
  ⟨psi, map_red_psi, psi_mem⟩

end
