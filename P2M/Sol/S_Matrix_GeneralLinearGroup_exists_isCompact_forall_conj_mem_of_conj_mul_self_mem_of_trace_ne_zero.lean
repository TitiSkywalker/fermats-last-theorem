import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.Instances
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Galois.IsFundamentalgroup
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.TopCommRingCat
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Galois.Topology
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Matrix_GeneralLinearGroup_exists_isCompact_forall_conj_mem_of_conj_mul_self_mem_of_trace_ne_zero

set_option autoImplicit false

namespace CHUniformBound

open Matrix

variable {𝕜 : Type*} [Field 𝕜]

theorem sq_eq (t : Matrix (Fin 2) (Fin 2) 𝕜) :
    t * t = Matrix.trace t • t - Matrix.det t • (1 : Matrix (Fin 2) (Fin 2) 𝕜) := by
  ext i j
  rw [Matrix.trace_fin_two, Matrix.det_fin_two]
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply] <;> ring

theorem conj_eq (t x xinv : Matrix (Fin 2) (Fin 2) 𝕜) (hx : xinv * x = 1) (ht : Matrix.trace t ≠ 0) :
    xinv * t * x =
      (Matrix.trace t)⁻¹ • (xinv * (t * t) * x + Matrix.det t • (1 : Matrix (Fin 2) (Fin 2) 𝕜)) := by
  have e : t = (Matrix.trace t)⁻¹ • (t * t + Matrix.det t • (1 : Matrix (Fin 2) (Fin 2) 𝕜)) := by
    rw [sq_eq, sub_add_cancel, smul_smul, inv_mul_cancel₀ ht, one_smul]
  conv_lhs => rw [e]
  rw [Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul,
    Matrix.mul_one, hx]

theorem trace_inv_val (t : GL (Fin 2) 𝕜) :
    Matrix.trace (((t⁻¹ : GL (Fin 2) 𝕜)) : Matrix (Fin 2) (Fin 2) 𝕜) =
      Matrix.trace ((t : GL (Fin 2) 𝕜) : Matrix (Fin 2) (Fin 2) 𝕜) /
        Matrix.det ((t : GL (Fin 2) 𝕜) : Matrix (Fin 2) (Fin 2) 𝕜) := by
  have hdet : Matrix.det ((t : GL (Fin 2) 𝕜) : Matrix (Fin 2) (Fin 2) 𝕜) ≠ 0 :=
    ((Matrix.isUnit_iff_isUnit_det _).1 t.isUnit).ne_zero
  have hinv : (((t⁻¹ : GL (Fin 2) 𝕜)) : Matrix (Fin 2) (Fin 2) 𝕜) = ((t : GL (Fin 2) 𝕜) : Matrix (Fin 2) (Fin 2) 𝕜)⁻¹ :=
    (Matrix.coe_units_inv t)
  rw [hinv, Matrix.inv_def, Matrix.trace_smul, Matrix.adjugate_fin_two, Matrix.trace_fin_two, Matrix.trace_fin_two]
  simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val',
    Matrix.cons_val_fin_one, Ring.inverse_eq_inv', smul_eq_mul]
  rw [div_eq_inv_mul, add_comm]

end CHUniformBound

open CHUniformBound in
theorem solution
    {𝕜 : Type*} [RCLike 𝕜]
    (T : Set (GL (Fin 2) 𝕜)) (hT : IsCompact T)
    (hTtr : ∀ t ∈ T, Matrix.trace ((t : GL (Fin 2) 𝕜) : Matrix (Fin 2) (Fin 2) 𝕜) ≠ 0)
    (B : Set (GL (Fin 2) 𝕜)) (hB : IsCompact B) :
    ∃ B' : Set (GL (Fin 2) 𝕜), IsCompact B' ∧
      ∀ t ∈ T, ∀ x : GL (Fin 2) 𝕜, x⁻¹ * (t * t) * x ∈ B → x⁻¹ * t * x ∈ B' := by

  set val : GL (Fin 2) 𝕜 → Matrix (Fin 2) (Fin 2) 𝕜 := fun g => (g : Matrix (Fin 2) (Fin 2) 𝕜) with hval
  have hcval : Continuous val := Units.continuous_val
  have hcinv : Continuous fun g : GL (Fin 2) 𝕜 => g⁻¹ := continuous_inv

  set V : GL (Fin 2) 𝕜 × GL (Fin 2) 𝕜 → Matrix (Fin 2) (Fin 2) 𝕜 := fun p =>
    (Matrix.trace (val p.1))⁻¹ • (val p.2 + Matrix.det (val p.1) • (1 : Matrix (Fin 2) (Fin 2) 𝕜)) with hV
  set W : GL (Fin 2) 𝕜 × GL (Fin 2) 𝕜 → Matrix (Fin 2) (Fin 2) 𝕜 := fun p =>
    (Matrix.trace (val p.1⁻¹))⁻¹ • (val p.2⁻¹ + Matrix.det (val p.1⁻¹) • (1 : Matrix (Fin 2) (Fin 2) 𝕜)) with hW
  have htr : Continuous fun m : Matrix (Fin 2) (Fin 2) 𝕜 => Matrix.trace m := by
    have : (fun m : Matrix (Fin 2) (Fin 2) 𝕜 => Matrix.trace m) = fun m => m 0 0 + m 1 1 := by
      funext m; rw [Matrix.trace_fin_two]
    rw [this]; fun_prop
  have hdetc : Continuous fun m : Matrix (Fin 2) (Fin 2) 𝕜 => Matrix.det m := continuous_id.matrix_det
  have hTtr' : ∀ p ∈ T ×ˢ B, Matrix.trace (val p.1) ≠ 0 := fun p hp => hTtr p.1 hp.1
  have hTtr'' : ∀ p ∈ T ×ˢ B, Matrix.trace (val p.1⁻¹) ≠ 0 := by
    intro p hp
    show Matrix.trace (((p.1⁻¹ : GL (Fin 2) 𝕜)) : Matrix (Fin 2) (Fin 2) 𝕜) ≠ 0
    rw [trace_inv_val]
    exact div_ne_zero (hTtr p.1 hp.1) ((Matrix.isUnit_iff_isUnit_det _).1 p.1.isUnit).ne_zero
  have hVc : ContinuousOn V (T ×ˢ B) := by
    refine ContinuousOn.fun_smul ?_ ?_
    · exact ((htr.comp (hcval.comp continuous_fst)).continuousOn).inv₀ hTtr'
    · exact ((hcval.comp continuous_snd).add
        ((hdetc.comp (hcval.comp continuous_fst)).smul continuous_const)).continuousOn
  have hWc : ContinuousOn W (T ×ˢ B) := by
    refine ContinuousOn.fun_smul ?_ ?_
    · exact ((htr.comp (hcval.comp (hcinv.comp continuous_fst))).continuousOn).inv₀ hTtr''
    · exact ((hcval.comp (hcinv.comp continuous_snd)).add
        ((hdetc.comp (hcval.comp (hcinv.comp continuous_fst))).smul continuous_const)).continuousOn
  have hTB : IsCompact (T ×ˢ B) := hT.prod hB
  set M₁ := V '' (T ×ˢ B) with hM₁
  set M₂ := W '' (T ×ˢ B) with hM₂
  have hM₁ : IsCompact M₁ := hTB.image_of_continuousOn hVc
  have hM₂ : IsCompact M₂ := hTB.image_of_continuousOn hWc

  set B' : Set (GL (Fin 2) 𝕜) :=
    (Units.embedProduct (Matrix (Fin 2) (Fin 2) 𝕜)) ⁻¹' (M₁ ×ˢ (MulOpposite.op '' M₂)) with hB'
  have hB'c : IsCompact B' :=
    Units.isClosedEmbedding_embedProduct.isCompact_preimage (hM₁.prod (hM₂.image MulOpposite.continuous_op))
  refine ⟨B', hB'c, fun t ht x hx => ?_⟩
  have hx1 : val x⁻¹ * val x = 1 := by
    show (((x⁻¹ : GL (Fin 2) 𝕜)) : Matrix (Fin 2) (Fin 2) 𝕜) * (x : Matrix (Fin 2) (Fin 2) 𝕜) = 1
    rw [← Units.val_mul, inv_mul_cancel, Units.val_one]
  refine ⟨⟨(t, x⁻¹ * (t * t) * x), ⟨ht, hx⟩, ?_⟩, ⟨W (t, x⁻¹ * (t * t) * x), ⟨_, ⟨ht, hx⟩, rfl⟩, ?_⟩⟩
  ·
    show V (t, x⁻¹ * (t * t) * x) = ((x⁻¹ * t * x : GL (Fin 2) 𝕜) : Matrix (Fin 2) (Fin 2) 𝕜)
    simp only [hV, hval, Units.val_mul]
    exact (conj_eq _ _ _ hx1 (hTtr t ht)).symm
  ·
    show MulOpposite.op (W (t, x⁻¹ * (t * t) * x)) = MulOpposite.op (((x⁻¹ * t * x)⁻¹ : GL (Fin 2) 𝕜) : Matrix (Fin 2) (Fin 2) 𝕜)
    congr 1
    have e1 : (x⁻¹ * t * x)⁻¹ = x⁻¹ * t⁻¹ * x := by group
    have e2 : (x⁻¹ * (t * t) * x)⁻¹ = x⁻¹ * (t⁻¹ * t⁻¹) * x := by group
    rw [e1]
    simp only [hW, hval, e2, Units.val_mul]
    exact (conj_eq _ _ _ hx1 (hTtr'' (t, x⁻¹ * (t * t) * x) ⟨ht, hx⟩)).symm

end S_Matrix_GeneralLinearGroup_exists_isCompact_forall_conj_mem_of_conj_mul_self_mem_of_trace_ne_zero
end P2MW

-- merged from Theorems/Thm_Matrix_GeneralLinearGroup_exists_isCompact_forall_conj_mem_of_conj_mul_self_mem_of_trace_ne_zero.lean
section
set_option autoImplicit false

theorem Matrix.GeneralLinearGroup.exists_isCompact_forall_conj_mem_of_conj_mul_self_mem_of_trace_ne_zero
    {𝕜 : Type*} [RCLike 𝕜]
    (T : Set (GL (Fin 2) 𝕜)) (hT : IsCompact T)
    (hTtr : ∀ t ∈ T, Matrix.trace ((t : GL (Fin 2) 𝕜) : Matrix (Fin 2) (Fin 2) 𝕜) ≠ 0)
    (B : Set (GL (Fin 2) 𝕜)) (hB : IsCompact B) :
    ∃ B' : Set (GL (Fin 2) 𝕜), IsCompact B' ∧
      ∀ t ∈ T, ∀ x : GL (Fin 2) 𝕜, x⁻¹ * (t * t) * x ∈ B → x⁻¹ * t * x ∈ B' := by p2m_exact_reverting @_root_.P2MW.S_Matrix_GeneralLinearGroup_exists_isCompact_forall_conj_mem_of_conj_mul_self_mem_of_trace_ne_zero.solution

end
