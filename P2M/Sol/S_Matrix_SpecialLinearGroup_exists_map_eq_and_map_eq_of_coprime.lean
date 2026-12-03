import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Seq.Defs
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Mon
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
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Sol.S_ModularCurve_surjective_specialLinearGroup_map_zmod

namespace P2MW.S_Matrix_SpecialLinearGroup_exists_map_eq_and_map_eq_of_coprime

open scoped MatrixGroups

namespace SL2CRTLift

noncomputable section

variable {m M : ℕ}

abbrev crt (h : m.Coprime M) : ZMod (m * M) ≃+* ZMod m × ZMod M := ZMod.chineseRemainder h

def π₁ (h : m.Coprime M) : ZMod (m * M) →+* ZMod m := (RingHom.fst _ _).comp (crt h).toRingHom

def π₂ (h : m.Coprime M) : ZMod (m * M) →+* ZMod M := (RingHom.snd _ _).comp (crt h).toRingHom

theorem π₁_apply (h : m.Coprime M) (x : ZMod (m * M)) : π₁ h x = (crt h x).1 := rfl

theorem π₂_apply (h : m.Coprime M) (x : ZMod (m * M)) : π₂ h x = (crt h x).2 := rfl

theorem crt_apply_eq (h : m.Coprime M) (x : ZMod (m * M)) : crt h x = (π₁ h x, π₂ h x) := rfl

def crtMat (h : m.Coprime M) (A : SL(2, ZMod m)) (B : SL(2, ZMod M)) :
    Matrix (Fin 2) (Fin 2) (ZMod (m * M)) :=
  Matrix.of fun i j => (crt h).symm (A i j, B i j)

theorem π₁_crtMat (h : m.Coprime M) (A : SL(2, ZMod m)) (B : SL(2, ZMod M)) (i j : Fin 2) :
    π₁ h (crtMat h A B i j) = A i j := by
  simp [π₁_apply, crtMat]

theorem π₂_crtMat (h : m.Coprime M) (A : SL(2, ZMod m)) (B : SL(2, ZMod M)) (i j : Fin 2) :
    π₂ h (crtMat h A B i j) = B i j := by
  simp [π₂_apply, crtMat]

theorem mapMatrix_π₁_crtMat (h : m.Coprime M) (A : SL(2, ZMod m)) (B : SL(2, ZMod M)) :
    (π₁ h).mapMatrix (crtMat h A B) = (A : Matrix (Fin 2) (Fin 2) (ZMod m)) := by
  ext i j
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply]
  exact π₁_crtMat h A B i j

theorem mapMatrix_π₂_crtMat (h : m.Coprime M) (A : SL(2, ZMod m)) (B : SL(2, ZMod M)) :
    (π₂ h).mapMatrix (crtMat h A B) = (B : Matrix (Fin 2) (Fin 2) (ZMod M)) := by
  ext i j
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply]
  exact π₂_crtMat h A B i j

theorem det_crtMat (h : m.Coprime M) (A : SL(2, ZMod m)) (B : SL(2, ZMod M)) :
    (crtMat h A B).det = 1 := by
  apply (crt h).injective
  rw [map_one, crt_apply_eq, RingHom.map_det, RingHom.map_det, mapMatrix_π₁_crtMat,
    mapMatrix_π₂_crtMat, Matrix.SpecialLinearGroup.det_coe, Matrix.SpecialLinearGroup.det_coe]
  rfl

def crtSL (h : m.Coprime M) (A : SL(2, ZMod m)) (B : SL(2, ZMod M)) : SL(2, ZMod (m * M)) :=
  ⟨crtMat h A B, det_crtMat h A B⟩

theorem π₁_intCast (h : m.Coprime M) (k : ℤ) : π₁ h (k : ZMod (m * M)) = (k : ZMod m) :=
  map_intCast (π₁ h) k

theorem π₂_intCast (h : m.Coprime M) (k : ℤ) : π₂ h (k : ZMod (m * M)) = (k : ZMod M) :=
  map_intCast (π₂ h) k

theorem main (m M : ℕ) [NeZero m] [NeZero M] (hmM : Nat.Coprime m M)
    (A : SL(2, ZMod m)) (B : SL(2, ZMod M)) :
    ∃ γ : SL(2, ℤ), Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod m)) γ = A ∧
      Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod M)) γ = B := by
  haveI : NeZero (m * M) := ⟨mul_ne_zero (NeZero.ne m) (NeZero.ne M)⟩
  obtain ⟨γ, hγ⟩ := ModularCurve.surjective_specialLinearGroup_map_zmod (m * M) (crtSL hmM A B)

  have hent : ∀ i j : Fin 2, ((γ i j : ℤ) : ZMod (m * M)) = crtMat hmM A B i j := by
    intro i j
    have := congrArg (fun Y : SL(2, ZMod (m * M)) => Y i j) hγ
    simp at this
    exact this
  refine ⟨γ, ?_, ?_⟩
  · ext i j
    have h1 : (Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod m)) γ) i j = ((γ i j : ℤ) : ZMod m) := by
      simp
    rw [h1, ← π₁_intCast hmM, hent, π₁_crtMat]
  · ext i j
    have h1 : (Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod M)) γ) i j = ((γ i j : ℤ) : ZMod M) := by
      simp
    rw [h1, ← π₂_intCast hmM, hent, π₂_crtMat]

end

end SL2CRTLift

theorem solution
    (m M : ℕ) [NeZero m] [NeZero M] (hmM : Nat.Coprime m M)
    (A : SL(2, ZMod m)) (B : SL(2, ZMod M)) :
    ∃ γ : SL(2, ℤ), Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod m)) γ = A ∧
      Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod M)) γ = B :=
  SL2CRTLift.main m M hmM A B

end S_Matrix_SpecialLinearGroup_exists_map_eq_and_map_eq_of_coprime
end P2MW

-- merged from Theorems/Thm_Matrix_SpecialLinearGroup_exists_map_eq_and_map_eq_of_coprime.lean
section
open scoped MatrixGroups

theorem Matrix.SpecialLinearGroup.exists_map_eq_and_map_eq_of_coprime
    (m M : ℕ) [NeZero m] [NeZero M] (hmM : Nat.Coprime m M)
    (A : SL(2, ZMod m)) (B : SL(2, ZMod M)) :
    ∃ γ : SL(2, ℤ), Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod m)) γ = A ∧
      Matrix.SpecialLinearGroup.map (Int.castRingHom (ZMod M)) γ = B := by p2m_exact_reverting @_root_.P2MW.S_Matrix_SpecialLinearGroup_exists_map_eq_and_map_eq_of_coprime.solution

end
