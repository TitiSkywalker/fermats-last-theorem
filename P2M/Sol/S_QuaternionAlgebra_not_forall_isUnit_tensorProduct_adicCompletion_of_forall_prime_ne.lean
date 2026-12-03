import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.GroupTheory.Nilpotent
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.HeightOneSpectrum
import Mathlib.NumberTheory.Padics.ValuativeRel
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib
import Definitions.Def_Submodule_LocalBox
import Definitions.Def_QuaternionAlgebra_Order_FiniteIdele
import Lean.Compiler.LCNF.Main
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinDo.For
import Lean.Elab.BuiltinDo.If
import Lean.Elab.BuiltinDo.Jump
import Lean.Elab.BuiltinDo.Let
import Lean.Elab.BuiltinDo.Match
import Lean.Elab.BuiltinDo.MatchExpr
import Lean.Elab.BuiltinDo.Misc
import Lean.Elab.BuiltinDo.Repeat
import Lean.Elab.BuiltinDo.TryCatch
import Lean.Elab.BuiltinEvalCommand
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.DocString
import Lean.Elab.ErrorExplanation
import Lean.Elab.Extra
import Lean.Elab.GenInjective
import Lean.Elab.GuardMsgs
import Lean.Elab.Idbg
import Lean.Elab.Inductive
import Lean.Elab.InfoTrees
import Lean.Elab.InheritDoc
import Lean.Elab.LetRec
import Lean.Elab.Macro
import Lean.Elab.MacroRules
import Lean.Elab.MatchExpr
import Lean.Elab.Mixfix
import Lean.Elab.Print
import Lean.Elab.Quotation
import Lean.Elab.RecommendedSpelling
import Lean.Elab.StructInst
import Lean.Elab.Structure
import Lean.Elab.Tactic.AsAuxLemma
import Lean.Elab.Tactic.BVDecide.BVTrace
import Lean.Elab.Tactic.BVDecide.Normalize
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Rewrite
import Lean.Elab.Tactic.Conv.Unfold
import Lean.Elab.Tactic.Decide
import Lean.Elab.Tactic.DiscrTreeKey
import Lean.Elab.Tactic.Do.Internal.VCGen.Frontend
import Lean.Elab.Tactic.Do.ProofMode.Cases
import Lean.Elab.Tactic.Do.ProofMode.Clear
import Lean.Elab.Tactic.Do.ProofMode.Constructor
import Lean.Elab.Tactic.Do.ProofMode.Delab
import Lean.Elab.Tactic.Do.ProofMode.Exfalso
import Lean.Elab.Tactic.Do.ProofMode.Have
import Lean.Elab.Tactic.Do.ProofMode.LeftRight
import Lean.Elab.Tactic.Do.ProofMode.Refine
import Lean.Elab.Tactic.Do.ProofMode.RenameI
import Lean.Elab.Tactic.Do.ProofMode.Revert
import Lean.Elab.Tactic.Do.ProofMode.Specialize
import Lean.Elab.Tactic.Do.Spec
import Lean.Elab.Tactic.Do.Syntax
import Lean.Elab.Tactic.ExposeNames
import Lean.Elab.Tactic.Generalize
import Lean.Elab.Tactic.Grind.BuiltinTactic
import Lean.Elab.Tactic.Grind.Cbv
import Lean.Elab.Tactic.Grind.DSimp
import Lean.Elab.Tactic.Grind.DSimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Have
import Lean.Elab.Tactic.Grind.Lint
import Lean.Elab.Tactic.Grind.RegisterSymDSimp
import Lean.Elab.Tactic.Grind.RegisterSymSimp
import Lean.Elab.Tactic.Grind.Rewrite
import Lean.Elab.Tactic.Grind.ShowState
import Lean.Elab.Tactic.Grind.SimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Sym
import Lean.Elab.Tactic.Grind.Trace
import Lean.Elab.Tactic.Guard
import Lean.Elab.Tactic.Impossible
import Lean.Elab.Tactic.Injection
import Lean.Elab.Tactic.Match
import Lean.Elab.Tactic.NormCast
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Delta
import Lean.Elab.Tactic.Do.Internal.VCGen.Driver
import Lean.Elab.Tactic.Do.Internal.VCGen.FrameProcAttr
import Lean.Elab.Tactic.Do.ProofMode.Assumption
import Lean.Elab.Tactic.Do.ProofMode.Frame
import Lean.Elab.Tactic.Do.ProofMode.Intro
import Lean.Elab.Tactic.Do.ProofMode.Pure
import Lean.Elab.Tactic.Do.VCGen
import Lean.Elab.Tactic.Do.VCGen.SuggestInvariant
import Lean.Elab.Tactic.Grind.Filter
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
namespace P2MW.S_QuaternionAlgebra_not_forall_isUnit_tensorProduct_adicCompletion_of_forall_prime_ne

set_option autoImplicit false

open scoped Quaternion TensorProduct
open IsDedekindDomain NumberField

namespace A1Transport

theorem false_of_ringHom_matrix {S T : Type*} [Semiring S] [Ring T] [Nontrivial T]
    (φ : Matrix (Fin 2) (Fin 2) S →+* T) (hT : ∀ x : T, x ≠ 0 → IsUnit x) : False := by
  have hzero : ∀ x y : T, x * y = 0 → x = 0 ∨ y = 0 := by
    intro x y hxy
    by_cases hx : x = 0
    · exact Or.inl hx
    · obtain ⟨u, rfl⟩ := hT x hx
      refine Or.inr ?_
      have h := congrArg (fun z => ((u⁻¹ : Tˣ) : T) * z) hxy
      simpa only [Units.inv_mul_cancel_left, mul_zero] using h
  have e01 : Matrix.single (0 : Fin 2) (0 : Fin 2) (1 : S) * Matrix.single 1 1 1 = 0 := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Matrix.single]
  have e00 : Matrix.single (0 : Fin 2) (0 : Fin 2) (1 : S) =
      Matrix.single 0 1 1 * Matrix.single 1 1 1 * Matrix.single 1 0 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.single]
  have e11 : Matrix.single (1 : Fin 2) (1 : Fin 2) (1 : S) =
      Matrix.single 1 0 1 * Matrix.single 0 0 1 * Matrix.single 0 1 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.single]
  have hone : (1 : Matrix (Fin 2) (Fin 2) S) = Matrix.single 0 0 1 + Matrix.single 1 1 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.single]
  have hboth : φ (Matrix.single 0 0 1) = 0 ∧ φ (Matrix.single 1 1 1) = 0 := by
    have h01 : φ (Matrix.single 0 0 1) * φ (Matrix.single 1 1 1) = 0 := by rw [← map_mul, e01, map_zero]
    rcases hzero _ _ h01 with h | h
    · refine ⟨h, ?_⟩
      rw [e11, map_mul, map_mul, h, mul_zero, zero_mul]
    · refine ⟨?_, h⟩
      rw [e00, map_mul, map_mul, h, mul_zero, zero_mul]
  have h10 : (φ 1 : T) = 0 := by rw [hone, map_add, hboth.1, hboth.2, add_zero]
  exact one_ne_zero ((map_one φ).symm.trans h10)

theorem one_tmul_commute {R A B : Type*} [CommRing R] [Ring A] [Algebra R A] [CommRing B] [Algebra R B]
    (r : B) (w : A ⊗[R] B) : Commute ((1 : A) ⊗ₜ[R] r) w := by
  induction w using TensorProduct.induction_on with
  | zero => exact Commute.zero_right _
  | tmul x s =>
    show ((1 : A) ⊗ₜ[R] r) * (x ⊗ₜ[R] s) = (x ⊗ₜ[R] s) * ((1 : A) ⊗ₜ[R] r)
    rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one, mul_comm]
  | add x y hx hy => exact Commute.add_right hx hy

theorem primesEquiv_ne_of_not_mem (v : HeightOneSpectrum (𝓞 ℚ)) (p : ℕ) (hv : ((p : ℕ) : 𝓞 ℚ) ∉ v.asIdeal) :
    ((Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ) v : Nat.Primes) : ℕ) ≠ p := by
  intro hPp
  apply hv
  have h1 : Rat.HeightOneSpectrum.natGenerator v ∣ p := by
    rw [show Rat.HeightOneSpectrum.natGenerator v = ((Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ) v : Nat.Primes) : ℕ)
      from rfl, hPp]
  have h2 := (Rat.HeightOneSpectrum.natGenerator_dvd_iff v).mp h1
  rwa [← map_natCast (Rat.IsIntegralClosure.intEquiv (𝓞 ℚ)) p, Ideal.apply_mem_of_equiv_iff] at h2

end A1Transport

open A1Transport in

theorem solution
    (p : ℕ) [Fact p.Prime] (O : Type*) [Ring O] [Module.Free ℤ O] [Module.Finite ℤ O]
    (hsplit : ∀ ℓ : ℕ, [Fact ℓ.Prime] → ℓ ≠ p →
      Nonempty (ℤ_[ℓ] ⊗[ℤ] O ≃ₐ[ℤ_[ℓ]] Matrix (Fin 2) (Fin 2) ℤ_[ℓ]))
    {a b : ℚ} (e : ℚ ⊗[ℤ] O ≃ₐ[ℚ] ℍ[ℚ, a, b])
    (v : HeightOneSpectrum (𝓞 ℚ)) (hv : ((p : ℕ) : 𝓞 ℚ) ∉ v.asIdeal) :
    ¬ ∀ x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ, x ≠ 0 → IsUnit x := by
  intro hdiv
  classical
  set P : Nat.Primes := Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ) v with hPdef
  haveI : Fact (P : ℕ).Prime := ⟨P.2⟩
  have hne : (P : ℕ) ≠ p := primesEquiv_ne_of_not_mem v p hv
  obtain ⟨ψ⟩ := hsplit P hne
  haveI : Nontrivial (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) :=
    Algebra.TensorProduct.nontrivial_of_algebraMap_injective_of_flat_left ℚ ℍ[ℚ, a, b] (v.adicCompletion ℚ)
      (algebraMap ℚ (v.adicCompletion ℚ)).injective

  let κ : ℚ_[P] →+* v.adicCompletion ℚ :=
    (Rat.HeightOneSpectrum.adicCompletion.padicEquiv (R := 𝓞 ℚ) v).symm.toAlgEquiv.toRingEquiv.toRingHom
  let f : ℤ_[P] →+* ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ :=
    (Algebra.TensorProduct.includeRight : v.adicCompletion ℚ →ₐ[ℚ] ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ).toRingHom.comp
      (κ.comp PadicInt.Coe.ringHom)

  let g : O →+* ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ :=
    (Algebra.TensorProduct.includeLeftRingHom : ℍ[ℚ, a, b] →+* ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ).comp
      (e.toRingEquiv.toRingHom.comp
        (Algebra.TensorProduct.includeRight : O →ₐ[ℤ] ℚ ⊗[ℤ] O).toRingHom)
  have hf : ∀ x : ℤ_[P], f x = (1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] κ (x : ℚ_[P]) := fun x => rfl
  have hfg : ∀ x y, Commute (f.toIntAlgHom x) (g.toIntAlgHom y) := by
    intro x y
    rw [RingHom.toIntAlgHom_apply, RingHom.toIntAlgHom_apply, hf]
    exact one_tmul_commute _ _
  let J := Algebra.TensorProduct.lift f.toIntAlgHom g.toIntAlgHom hfg
  exact false_of_ringHom_matrix (J.toRingHom.comp ψ.symm.toRingEquiv.toRingHom) hdiv
