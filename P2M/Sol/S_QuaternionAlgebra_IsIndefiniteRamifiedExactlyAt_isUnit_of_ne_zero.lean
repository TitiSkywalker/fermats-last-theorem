import Definitions.Def_CerednikDrinfeld_ShimuraCurve
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
namespace P2MW.S_QuaternionAlgebra_IsIndefiniteRamifiedExactlyAt_isUnit_of_ne_zero

set_option autoImplicit false

open scoped Quaternion MatrixGroups TensorProduct NumberField
open IsDedekindDomain QuaternionAlgebra CerednikDrinfeld

namespace DivBody

variable {a b : ℚ}

theorem isUnit_of_nrd_ne_zero {x : ℍ[ℚ, a, b]} (hx : nrd x ≠ 0) : IsUnit x := by
  refine ⟨⟨x, (nrd x)⁻¹ • star x, ?_, ?_⟩, rfl⟩
  · rw [mul_smul_comm, mul_star_eq_coe_nrd, QuaternionAlgebra.smul_coe, inv_mul_cancel₀ hx,
      QuaternionAlgebra.coe_one]
  · rw [smul_mul_assoc, star_mul_eq_coe_nrd, QuaternionAlgebra.smul_coe, inv_mul_cancel₀ hx,
      QuaternionAlgebra.coe_one]

end DivBody

open DivBody in
theorem solution {a b : ℚ} {q q' : ℕ}
    [Fact q.Prime] (hB : IsIndefiniteRamifiedExactlyAt a b q q')
    (x : ℍ[ℚ, a, b]) (hx : x ≠ 0) : IsUnit x := by
  classical
  have hq : q.Prime := Fact.out
  have hqO : ((q : ℕ) : 𝓞 ℚ) ≠ 0 := by exact_mod_cast hq.ne_zero
  have hqnu : ¬ IsUnit ((q : ℕ) : 𝓞 ℚ) := by
    intro h
    have h' := h.map (Rat.ringOfIntegersEquiv : 𝓞 ℚ ≃+* ℤ).toRingHom
    simp only [RingEquiv.toRingHom_eq_coe, map_natCast, Int.isUnit_iff] at h'
    rcases h' with h' | h'
    · exact hq.one_lt.ne' (by exact_mod_cast h')
    · have : (0 : ℤ) ≤ (q : ℕ) := Int.natCast_nonneg q
      omega
  obtain ⟨M, hMmax, hqM⟩ := Ideal.exists_le_maximal (Ideal.span {((q : ℕ) : 𝓞 ℚ)})
    (by rwa [Ne, Ideal.span_singleton_eq_top])
  have hqM' : ((q : ℕ) : 𝓞 ℚ) ∈ M := (Ideal.span_singleton_le_iff_mem M).mp hqM
  have hMne : M ≠ ⊥ := by
    intro hM; rw [hM, Ideal.mem_bot] at hqM'; exact hqO hqM'
  let v : HeightOneSpectrum (𝓞 ℚ) := ⟨M, hMmax.isPrime, hMne⟩
  have hqv : ((q : ℕ) : 𝓞 ℚ) ∈ v.asIdeal := hqM'
  have hloc := (hB.2 v).mpr (Or.inl hqv)
  apply isUnit_of_nrd_ne_zero
  intro hn
  have hinj : Function.Injective
      (Algebra.TensorProduct.includeLeft (R := ℚ) (S := ℚ) (A := ℍ[ℚ, a, b])
        (B := v.adicCompletion ℚ)) :=
    Algebra.TensorProduct.includeLeft_injective (S := ℚ) (algebraMap ℚ (v.adicCompletion ℚ)).injective
  set ιv := Algebra.TensorProduct.includeLeft (R := ℚ) (S := ℚ) (A := ℍ[ℚ, a, b])
        (B := v.adicCompletion ℚ) with hιv
  have hy : ιv x ≠ 0 := fun h => hx (hinj (by rw [h, map_zero]))
  have hu := hloc _ hy
  have hprod : ιv x * ιv (star x) = 0 := by
    rw [← map_mul, mul_star_eq_coe_nrd, hn, QuaternionAlgebra.coe_zero, map_zero]
  have hstar : ιv (star x) = 0 := hu.mul_right_eq_zero.mp hprod
  have : star x = 0 := hinj (by rw [hstar, map_zero])
  exact hx (by simpa using congrArg star this)
