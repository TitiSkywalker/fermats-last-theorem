import Definitions.Def_AutomorphicForm_ArchDerivCasimir
import Mathlib.Algebra.Ring.WithZero
import Mathlib.RingTheory.LaurentSeries
import Definitions.Def_AutomorphicForm_SmoothAutomorphicFnAt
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
namespace P2MW.S_AutomorphicForm_exists_depth_forall_apply_mul_lowerUnipotentGL2_eq_of_sum_translate

set_option autoImplicit false

open NumberField NumberField.AdelicLevel AutomorphicForm IsDedekindDomain
open scoped Classical

noncomputable section

namespace RS24

variable (K : Type) [Field K] [NumberField K]

theorem exists_le_exp_nat (x : WithZero (Multiplicative ℤ)) : ∃ k : ℕ, x ≤ WithZero.exp (k : ℤ) := by
  by_cases hx : x = 0
  · exact ⟨0, by rw [hx]; exact zero_le'⟩
  · obtain ⟨u, rfl⟩ : ∃ u : Multiplicative ℤ, (u : WithZero (Multiplicative ℤ)) = x :=
      ⟨_, WithZero.coe_unzero hx⟩
    refine ⟨(Multiplicative.toAdd u).toNat, ?_⟩
    show (u : WithZero (Multiplicative ℤ)) ≤
      ((Multiplicative.ofAdd ((Multiplicative.toAdd u).toNat : ℤ) : Multiplicative ℤ) : WithZero (Multiplicative ℤ))
    rw [WithZero.coe_le_coe]
    conv_lhs => rw [← ofAdd_toAdd u]
    rw [Multiplicative.ofAdd_le]
    exact Int.self_le_toNat _

def ordAt (N : Ideal (𝓞 K)) (v : HeightOneSpectrum (𝓞 K)) : ℕ :=
  (Associates.mk v.asIdeal).count (Associates.mk N).factors

theorem idealBound_eq_exp_neg_ordAt {N : Ideal (𝓞 K)} (hN : N ≠ ⊥) (v : HeightOneSpectrum (𝓞 K)) :
    idealBound (𝓞 K) N v = WithZero.exp (-(ordAt K N v : ℤ)) :=
  idealBound_of_ne_bot hN v

theorem exists_forall_mul_mem_idealBall {N : Ideal (𝓞 K)} (hN : N ≠ ⊥) (S : Finset (HeightOneSpectrum (𝓞 K)))
    (b : FiniteAdeleRing (𝓞 K) K) :
    ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n → ∀ c : FiniteAdeleRing (𝓞 K) K,
      (∀ w : HeightOneSpectrum (𝓞 K), w ∉ S → c w = 0) →
      (∀ v ∈ S, Valued.v (c v) ≤ WithZero.exp (-(n : ℤ))) →
      c * b ∈ idealBall (𝓞 K) K N := by
  choose k hk using fun v : HeightOneSpectrum (𝓞 K) => exists_le_exp_nat (Valued.v (b v))
  refine ⟨∑ v ∈ S, (k v + ordAt K N v), fun n hn c hc0 hcS w => ?_⟩
  rw [coe_mul_apply, map_mul]
  by_cases hw : w ∈ S
  · have hkle : k w + ordAt K N w ≤ n :=
      (Finset.single_le_sum (f := fun v => k v + ordAt K N v) (fun _ _ => Nat.zero_le _) hw).trans hn
    calc Valued.v (c w) * Valued.v (b w)
        ≤ WithZero.exp (-(n : ℤ)) * WithZero.exp (k w : ℤ) := mul_le_mul' (hcS w hw) (hk w)
      _ = WithZero.exp (-(n : ℤ) + k w) := (WithZero.exp_add _ _).symm
      _ ≤ WithZero.exp (-(ordAt K N w : ℤ)) := by
          rw [WithZero.exp_le_exp]; omega
      _ = idealBound (𝓞 K) N w := (idealBound_eq_exp_neg_ordAt K hN w).symm
  · rw [hc0 w hw, map_zero, zero_mul]
    exact zero_le'

def E21 : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K) := !![0, 0; 1, 0]

theorem lowerUnipotentGL2_val_eq (γ : AdeleRing (𝓞 K) K) :
    ((lowerUnipotentGL2 γ : GL (Fin 2) (AdeleRing (𝓞 K) K)) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) =
      1 + γ • E21 K := by
  rw [lowerUnipotentGL2_coe]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [E21]

theorem lowerUnipotentGL2_inv (γ : AdeleRing (𝓞 K) K) :
    (lowerUnipotentGL2 γ : GL (Fin 2) (AdeleRing (𝓞 K) K))⁻¹ = lowerUnipotentGL2 (-γ) := by
  rw [inv_eq_iff_mul_eq_one, ← lowerUnipotentGL2_add, add_neg_cancel, lowerUnipotentGL2_zero]

def Bmat (A : GL (Fin 2) (AdeleRing (𝓞 K) K)) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K) :=
  ((A⁻¹ : GL (Fin 2) (AdeleRing (𝓞 K) K)) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) * E21 K *
    (A : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K))

theorem conj_lowerUnipotentGL2_val (A : GL (Fin 2) (AdeleRing (𝓞 K) K)) (γ : AdeleRing (𝓞 K) K) :
    ((A⁻¹ * lowerUnipotentGL2 γ * A : GL (Fin 2) (AdeleRing (𝓞 K) K)) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) =
      1 + γ • Bmat K A := by
  rw [Units.val_mul, Units.val_mul, lowerUnipotentGL2_val_eq, Bmat, Matrix.mul_add, Matrix.mul_one,
    Matrix.add_mul, Units.inv_mul, Matrix.mul_smul, Matrix.smul_mul]

theorem conj_lowerUnipotentGL2_inv_val (A : GL (Fin 2) (AdeleRing (𝓞 K) K)) (γ : AdeleRing (𝓞 K) K) :
    (((A⁻¹ * lowerUnipotentGL2 γ * A)⁻¹ : GL (Fin 2) (AdeleRing (𝓞 K) K)) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) =
      1 + (-γ) • Bmat K A := by
  rw [mul_inv_rev, mul_inv_rev, inv_inv, ← mul_assoc, lowerUnipotentGL2_inv, conj_lowerUnipotentGL2_val]

theorem glFin_apply_of_val_eq_one_add_smul (g : GL (Fin 2) (AdeleRing (𝓞 K) K)) (γ : AdeleRing (𝓞 K) K)
    (B : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K))
    (hg : (g : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) = 1 + γ • B) (p q : Fin 2) :
    (glFin (𝓞 K) K g : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K)) p q =
      (1 : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K)) p q + γ.2 * (B p q).2 := by
  rw [glFin_apply, hg, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Matrix.one_apply, Matrix.one_apply]
  split_ifs <;> rfl

theorem glArch_lowerUnipotentGL2_eq_one (γ : AdeleRing (𝓞 K) K) (hγ : γ.1 = 0) :
    glArch (𝓞 K) K (lowerUnipotentGL2 γ) = 1 := by
  refine Matrix.GeneralLinearGroup.ext fun i j => ?_
  rw [AdelicLevel.glArch_apply, lowerUnipotentGL2_coe, Units.val_one]
  fin_cases i <;> fin_cases j <;> first | rfl | simp [hγ] | simp [hγ, Prod.fst_one, Prod.fst_zero]

theorem isLevelOneMatrix_of_entries {N : Ideal (𝓞 K)}
    (m : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K)) (c : FiniteAdeleRing (𝓞 K) K)
    (b : Fin 2 → Fin 2 → FiniteAdeleRing (𝓞 K) K)
    (hm : ∀ p q, m p q = (1 : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K)) p q + c * b p q)
    (hb : ∀ p q, c * b p q ∈ idealBall (𝓞 K) K N) :
    IsLevelOneMatrix (𝓞 K) K N m where
  integral p q := by
    rw [hm]
    refine add_mem_integralFiniteAdeles ?_ (idealBall_subset_integralFiniteAdeles N (hb p q))
    rw [Matrix.one_apply]
    split_ifs
    · exact one_mem_integralFiniteAdeles
    · exact zero_mem_integralFiniteAdeles
  lowerLeft := by
    rw [hm, Matrix.one_apply_ne (by decide), zero_add]
    exact hb 1 0
  lowerRight := by
    rw [hm, Matrix.one_apply_eq, add_sub_cancel_left]
    exact hb 1 1

theorem exists_depth_conj_lowerUnipotentGL2_mem_levelOne
    (N : Ideal (𝓞 K)) (hN : N ≠ ⊥) (S : Finset (HeightOneSpectrum (𝓞 K)))
    {r : ℕ} (A : Fin r → AdelicGL2 (𝓞 K) K) :
    ∃ nS : ℕ, 0 < nS ∧ ∀ γ : AdeleRing (𝓞 K) K, γ.1 = 0 →
      (∀ w : HeightOneSpectrum (𝓞 K), w ∉ S → γ.2 w = 0) →
      (∀ v ∈ S, Valued.v (γ.2 v) ≤ WithZero.exp (-(nS : ℤ))) →
      ∀ i, (A i)⁻¹ * lowerUnipotentGL2 γ * A i ∈ levelOne (𝓞 K) K N ⊓ finiteAdelicGL2Subgroup K := by

  choose n₀ hn₀ using fun s : Fin r × Fin 2 × Fin 2 × Bool =>
    exists_forall_mul_mem_idealBall K hN S
      (if s.2.2.2 then ((Bmat K (A s.1)) s.2.1 s.2.2.1).2 else (-(Bmat K (A s.1)) s.2.1 s.2.2.1).2)
  refine ⟨1 + ∑ s, n₀ s, by omega, fun γ hγ1 hγ0 hγS i => ?_⟩
  have hle : ∀ s, n₀ s ≤ 1 + ∑ s, n₀ s := fun s => by
    have := Finset.single_le_sum (f := n₀) (fun _ _ => Nat.zero_le _) (Finset.mem_univ s)
    omega
  have key : ∀ (p q : Fin 2) (sgn : Bool),
      γ.2 * (if sgn then ((Bmat K (A i)) p q).2 else (-(Bmat K (A i)) p q).2) ∈ idealBall (𝓞 K) K N :=
    fun p q sgn => hn₀ (i, p, q, sgn) _ (hle _) γ.2 hγ0 hγS
  refine Subgroup.mem_inf.mpr ⟨?_, ?_⟩
  · rw [mem_levelOne_iff, mem_finiteLevelOne_iff]
    constructor
    · refine isLevelOneMatrix_of_entries K _ γ.2 (fun p q => ((Bmat K (A i)) p q).2)
        (glFin_apply_of_val_eq_one_add_smul K _ γ _ (conj_lowerUnipotentGL2_val K (A i) γ)) fun p q => ?_
      simpa using key p q true
    · rw [← map_inv]
      refine isLevelOneMatrix_of_entries K _ (-γ).2 (fun p q => ((Bmat K (A i)) p q).2)
        (glFin_apply_of_val_eq_one_add_smul K _ (-γ) _ (conj_lowerUnipotentGL2_inv_val K (A i) γ)) fun p q => ?_
      have h := key p q false
      simp only [Bool.false_eq_true, ↓reduceIte] at h
      have e : (-γ).2 * ((Bmat K (A i)) p q).2 = γ.2 * ((-(Bmat K (A i))) p q).2 := by
        show -γ.2 * (Bmat K (A i) p q).2 = γ.2 * -((Bmat K (A i) p q).2)
        ring
      rw [e]
      exact h
  · rw [mem_finiteAdelicGL2Subgroup_iff, map_mul, map_mul, map_inv, glArch_lowerUnipotentGL2_eq_one K γ hγ1,
      mul_one, inv_mul_cancel]

theorem translateFamily_apply_mul_lowerUnipotentGL2
    (N : Ideal (𝓞 K)) (S : Finset (HeightOneSpectrum (𝓞 K)))
    (x₀ : AdelicGL2 (𝓞 K) K → ℂ)
    (hx₀lev : ∀ g : AdelicGL2 (𝓞 K) K, ∀ k ∈ levelOne (𝓞 K) K N ⊓ finiteAdelicGL2Subgroup K, x₀ (g * k) = x₀ g)
    {r : ℕ} (A : Fin r → AdelicGL2 (𝓞 K) K) (cs : Fin r → ℂ)
    (x : AdelicGL2 (𝓞 K) K → ℂ) (hxsum : ∀ g, x g = ∑ i, cs i * x₀ (g * A i))
    (γ : AdeleRing (𝓞 K) K)
    (hγ : ∀ i, (A i)⁻¹ * lowerUnipotentGL2 γ * A i ∈ levelOne (𝓞 K) K N ⊓ finiteAdelicGL2Subgroup K)
    (g : AdelicGL2 (𝓞 K) K) :
    x (g * lowerUnipotentGL2 γ) = x g := by
  rw [hxsum, hxsum]
  refine Finset.sum_congr rfl fun i _ => ?_
  congr 1
  have h := hx₀lev (g * A i) _ (hγ i)
  rw [show g * A i * ((A i)⁻¹ * lowerUnipotentGL2 γ * A i) = g * lowerUnipotentGL2 γ * A i from by group] at h
  exact h

section LCover

end LCover

section LCoverFinite

end LCoverFinite

section LCoverMain

variable {K}

variable (K)

end LCoverMain

end RS24

end

theorem solution
    (K : Type) [Field K] [NumberField K]
    (N : Ideal (𝓞 K)) (_hN : N ≠ ⊥) (S : Finset (HeightOneSpectrum (𝓞 K)))
    (x₀ : AdelicGL2 (𝓞 K) K → ℂ)
    (_hx₀lev : ∀ g : AdelicGL2 (𝓞 K) K, ∀ k ∈ levelOne (𝓞 K) K N ⊓ finiteAdelicGL2Subgroup K, x₀ (g * k) = x₀ g)
    (r : ℕ) (A : Fin r → AdelicGL2 (𝓞 K) K) (cs : Fin r → ℂ)
    (x : AdelicGL2 (𝓞 K) K → ℂ) (_hxsum : ∀ g, x g = ∑ i, cs i * x₀ (g * A i)) :
    ∃ n : ℕ, 0 < n ∧ ∀ (γ : AdeleRing (𝓞 K) K) (g : AdelicGL2 (𝓞 K) K), γ.1 = 0 →
      (∀ v : HeightOneSpectrum (𝓞 K), v ∉ S → γ.2 v = 0) →
      (∀ v ∈ S, Valued.v (γ.2 v) ≤
        ((Multiplicative.ofAdd (-(n : ℤ)) : Multiplicative ℤ) : WithZero (Multiplicative ℤ))) →
      x (g * lowerUnipotentGL2 γ) = x g := by
  obtain ⟨n, hn, hconj⟩ := RS24.exists_depth_conj_lowerUnipotentGL2_mem_levelOne K N _hN S A
  refine ⟨n, hn, fun γ g h1 h2 h3 => ?_⟩
  exact RS24.translateFamily_apply_mul_lowerUnipotentGL2 K N S x₀ _hx₀lev A cs x _hxsum γ
    (hconj γ h1 h2 h3) g
