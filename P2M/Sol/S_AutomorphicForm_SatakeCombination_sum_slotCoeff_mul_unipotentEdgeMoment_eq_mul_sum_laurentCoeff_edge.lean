import Mathlib.Algebra.Order.Floor.Div
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.Pi.Interval
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_AutomorphicForm_ArithCuspRealization
import Definitions.Def_AutomorphicForm_SatakeCombinationCoeff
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
namespace P2MW.S_AutomorphicForm_SatakeCombination_sum_slotCoeff_mul_unipotentEdgeMoment_eq_mul_sum_laurentCoeff_edge

set_option autoImplicit false

open IsDedekindDomain NumberField

namespace SlotPlaceAux

open LaurentPolynomial AutomorphicForm

abbrev LP := LaurentPolynomial ℂ

theorem satakePow_sum_prod {R : Type*} [CommRing R] (α β : R) :
    ∀ n : ℕ, satakePow n (α + β) (α * β) = α ^ n + β ^ n
  | 0 => by rw [satakePow_zero, pow_zero, pow_zero]; norm_num
  | 1 => by rw [satakePow_one, pow_one, pow_one]
  | (n + 2) => by
      rw [satakePow_add_two, satakePow_sum_prod α β (n + 1), satakePow_sum_prod α β n]
      ring

theorem map_satakePow {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) (s e : R) :
    ∀ n : ℕ, φ (satakePow n s e) = satakePow n (φ s) (φ e)
  | 0 => by rw [satakePow_zero, satakePow_zero, map_ofNat]
  | 1 => by rw [satakePow_one, satakePow_one]
  | (n + 2) => by
      rw [satakePow_add_two, satakePow_add_two, map_sub, map_mul, map_mul,
        map_satakePow φ s e (n + 1), map_satakePow φ s e n]

theorem natCast_eq_C (m : ℕ) : ((m : ℕ) : LP) = C (m : ℂ) := (map_natCast C m).symm

theorem T_add_T_neg_pow (f : ℤ) (k : ℕ) :
    ((T f + T (-f)) ^ k : LP) =
      ∑ m ∈ Finset.range (k + 1), C ((k.choose m : ℕ) : ℂ) * T (f * (2 * (m : ℤ) - k)) := by
  rw [add_pow]
  refine Finset.sum_congr rfl fun m hm => ?_
  have hmk : m ≤ k := Nat.lt_succ_iff.mp (Finset.mem_range.mp hm)
  rw [T_pow, T_pow, ← T_add, natCast_eq_C, mul_comm]
  congr 2
  push_cast [Nat.cast_sub hmk]
  ring

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  (ws : ∀ v : HeightOneSpectrum (𝓞 K), v.Extension (𝓞 L)) (v : HeightOneSpectrum (𝓞 K))

theorem one_le_slotDeg : 1 ≤ SatakeCombination.slotDeg K L ws v := by
  unfold SatakeCombination.slotDeg
  have h' : ((ws v).1.asIdeal).under (𝓞 K) = v.asIdeal := by
    have := congrArg HeightOneSpectrum.asIdeal (ws v).2
    simpa using this
  haveI : (ws v).1.asIdeal.LiesOver v.asIdeal := ⟨h'.symm⟩
  haveI : v.asIdeal.IsMaximal := v.isMaximal
  exact Ideal.inertiaDeg'_pos v.asIdeal (ws v).1.asIdeal

theorem sum_slotCoeff_mul_functional (Φ : LP →ₗ[ℂ] ℂ) (ξ σr : ℂ)
    (hσ : σr ^ 2 = HeckeEigensystem.cNorm v * ξ)
    (hNws : Ideal.absNorm (ws v).1.asIdeal = Ideal.absNorm v.asIdeal ^ SatakeCombination.slotDeg K L ws v)
    (k j : ℕ) :
    ∑ r ∈ (SatakeCombination.slotWord K L ws v k j).support,
      SatakeCombination.slotCoeff K L ws v k j r *
        (Φ ((T 1 + T (-1)) ^ r 0) * σr ^ r 0 * ξ ^ r 1) =
      Φ ((T (SatakeCombination.slotDeg K L ws v) + T (-(SatakeCombination.slotDeg K L ws v : ℤ))) ^ k) *
        σr ^ (SatakeCombination.slotDeg K L ws v * k) * ξ ^ (SatakeCombination.slotDeg K L ws v * j) := by
  have hΦC : ∀ (a : ℂ) (p : LP), Φ (C a * p) = a * Φ p := fun a p => by
    rw [← smul_eq_C_mul, map_smul, smul_eq_mul]
  set f : ℕ := SatakeCombination.slotDeg K L ws v with hf
  have hf1 : 1 ≤ f := one_le_slotDeg K L ws v
  set N : ℂ := HeckeEigensystem.cNorm v with hN
  have hN0 : N ≠ 0 := HeckeEigensystem.cNorm_ne_zero v
  have hNw : (Ideal.absNorm (ws v).1.asIdeal : ℂ) = N ^ f := by
    rw [hN, HeckeEigensystem.cNorm, hNws]; push_cast; rfl

  set α : LP := C σr * T 1 with hα
  set β : LP := C σr * T (-1) with hβ
  set X : LP := C σr * (T 1 + T (-1)) with hX
  set Y : LP := C (σr ^ 2) with hY
  have hXab : X = α + β := by rw [hX, hα, hβ, mul_add]
  have hYab : Y = α * β := by
    rw [hY, hα, hβ, mul_mul_mul_comm, ← T_add, add_neg_cancel, T_zero, mul_one, ← map_mul, sq]
  let g : Fin 2 → LP := ![X, Y]

  have hterm : ∀ r ∈ (SatakeCombination.slotWord K L ws v k j).support,
      SatakeCombination.slotCoeff K L ws v k j r * (Φ ((T 1 + T (-1)) ^ r 0) * σr ^ r 0 * ξ ^ r 1) =
        ((N ^ f) ^ j)⁻¹ * Φ (C ((SatakeCombination.slotWord K L ws v k j).coeff r) * ∏ i, g i ^ r i) := by
    intro r _
    have hXY : ∏ i, g i ^ r i = C (σr ^ r 0 * (σr ^ 2) ^ r 1) * (T 1 + T (-1)) ^ r 0 := by
      rw [Fin.prod_univ_two]
      simp only [g, Matrix.cons_val_zero, Matrix.cons_val_one]
      rw [hX, hY, mul_pow, ← map_pow, ← map_pow, map_mul]
      ring
    have hR : Φ (C ((SatakeCombination.slotWord K L ws v k j).coeff r) * ∏ i, g i ^ r i) =
        (SatakeCombination.slotWord K L ws v k j).coeff r * ((σr ^ r 0 * (σr ^ 2) ^ r 1) *
          Φ ((T 1 + T (-1)) ^ r 0)) := by
      rw [hXY]
      conv_lhs => rw [← mul_assoc, ← map_mul]
      rw [hΦC, mul_assoc]
    have hNv : ((Ideal.absNorm v.asIdeal : ℕ) : ℂ) = N := by rw [hN]; rfl
    rw [hR, SatakeCombination.slotCoeff, hNw, hNv, show (σr ^ 2) ^ r 1 = N ^ r 1 * ξ ^ r 1 by rw [hσ, mul_pow]]
    field_simp
  rw [Finset.sum_congr rfl hterm, ← Finset.mul_sum, ← map_sum]

  have heval : ∑ r ∈ (SatakeCombination.slotWord K L ws v k j).support,
      C ((SatakeCombination.slotWord K L ws v k j).coeff r) * ∏ i, g i ^ r i =
        MvPolynomial.eval₂ C g (SatakeCombination.slotWord K L ws v k j) :=
    (MvPolynomial.eval₂_eq' C g _).symm
  rw [heval]

  have hsw : SatakeCombination.slotWord K L ws v k j =
      satakePow f (MvPolynomial.X 0) (MvPolynomial.X 1) ^ k * ((MvPolynomial.X 1) ^ f) ^ j := by
    rw [SatakeCombination.slotWord, SatakeCombination.univWord, Nat.sub_add_cancel hf1]
  have h1 : MvPolynomial.eval₂ C g (SatakeCombination.slotWord K L ws v k j) =
      satakePow f X Y ^ k * (Y ^ f) ^ j := by
    rw [hsw, ← MvPolynomial.coe_eval₂Hom, map_mul, map_pow, map_pow, map_pow, map_satakePow]
    simp [g]
  have h2 : satakePow f X Y = C (σr ^ f) * (T f + T (-(f : ℤ))) := by
    rw [hXab, hYab, satakePow_sum_prod, hα, hβ, mul_pow, mul_pow, ← map_pow, T_pow, T_pow, mul_one,
      mul_neg_one, mul_add]
  have h3 : Φ (MvPolynomial.eval₂ C g (SatakeCombination.slotWord K L ws v k j)) =
      (σr ^ f) ^ k * ((σr ^ 2) ^ f) ^ j * Φ ((T f + T (-(f : ℤ))) ^ k) := by
    rw [h1, h2, hY, mul_pow, ← map_pow, ← map_pow, ← map_pow, mul_right_comm, ← map_mul, hΦC]
  rw [h3, show ((σr ^ 2) ^ f) ^ j = (N ^ f) ^ j * (ξ ^ f) ^ j by rw [hσ, mul_pow, mul_pow]]
  field_simp
  ring

end SlotPlaceAux

namespace SlotPlaceAux

open LaurentPolynomial

noncomputable def Ew (g : ℕ) (p : LP) : ℂ := p.coeff.sum fun n c => c * (1 + (-1 : ℂ) ^ (g * n.natAbs))

theorem Ew_add (g : ℕ) (p q : LP) : Ew g (p + q) = Ew g p + Ew g q :=
  Finsupp.sum_add_index (fun n _ => zero_mul _) (fun n _ r r' => add_mul r r' _)

theorem Ew_C_mul_T (g : ℕ) (c : ℂ) (n : ℤ) : Ew g (C c * T n) = c * (1 + (-1 : ℂ) ^ (g * n.natAbs)) := by
  rw [← single_eq_C_mul_T]
  exact Finsupp.sum_single_index (zero_mul _)

theorem Ew_C_mul (g : ℕ) (c : ℂ) (p : LP) : Ew g (C c * p) = c * Ew g p := by
  induction p using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [mul_add, Ew_add, Ew_add, hp, hq, mul_add]
  | C_mul_T n s => rw [← mul_assoc, ← map_mul, Ew_C_mul_T, Ew_C_mul_T, mul_assoc]

noncomputable def E (g : ℕ) : LP →ₗ[ℂ] ℂ where
  toFun := Ew g
  map_add' := Ew_add g
  map_smul' c p := by rw [smul_eq_C_mul, Ew_C_mul, RingHom.id_apply, smul_eq_mul]

theorem E_apply (g : ℕ) (p : LP) : E g p = Ew g p := rfl

theorem neg_one_pow_eq_of_even_iff {m n : ℕ} (h : Even m ↔ Even n) : (-1 : ℂ) ^ m = (-1) ^ n := by
  rcases Nat.even_or_odd m with hm | hm
  · rw [hm.neg_one_pow, (h.mp hm).neg_one_pow]
  · have hn : Odd n := Nat.not_even_iff_odd.mp fun hn => Nat.not_even_iff_odd.mpr hm (h.mpr hn)
    rw [hm.neg_one_pow, hn.neg_one_pow]

theorem even_natAbs_two_mul_sub (m a : ℕ) : Even ((2 * (m : ℤ) - a).natAbs) ↔ Even a := by
  rw [Int.natAbs_even, Int.even_sub]
  simp only [even_two_mul, true_iff]
  exact Int.even_coe_nat a

theorem E_T_add_T_neg_pow (g : ℕ) (f : ℤ) (a : ℕ) :
    E g ((T f + T (-f)) ^ a) = (1 + (-1 : ℂ) ^ (g * f.natAbs * a)) * 2 ^ a := by
  rw [T_add_T_neg_pow, map_sum]
  have key : ∀ m ∈ Finset.range (a + 1),
      E g (C ((a.choose m : ℕ) : ℂ) * T (f * (2 * (m : ℤ) - a))) =
        (1 + (-1 : ℂ) ^ (g * f.natAbs * a)) * ((a.choose m : ℕ) : ℂ) := by
    intro m _
    rw [E_apply, Ew_C_mul_T, mul_comm]
    congr 2
    apply neg_one_pow_eq_of_even_iff
    rw [Int.natAbs_mul, ← mul_assoc]
    simp only [Nat.even_mul, even_natAbs_two_mul_sub]
  rw [Finset.sum_congr rfl key, ← Finset.mul_sum]
  congr 1
  have h := Nat.sum_range_choose a
  exact_mod_cast h

theorem support_C_mul_T_subset (c : ℂ) (n : ℤ) : (C c * T n : LP).coeff.support ⊆ {n} := by
  rw [← single_eq_C_mul_T]
  exact Finsupp.support_single_subset

theorem support_T_add_T_neg_pow_subset (k : ℕ) :
    ((T 1 + T (-1)) ^ k : LP).coeff.support ⊆ Finset.Icc (-(k : ℤ)) k := by
  rw [T_add_T_neg_pow]
  intro n hn
  rw [AddMonoidAlgebra.coeff_sum] at hn
  obtain ⟨m, hm, hmn⟩ := Finset.mem_biUnion.mp (Finsupp.support_finsetSum hn)
  have hn' := support_C_mul_T_subset _ _ hmn
  rw [Finset.mem_singleton] at hn'
  have hmk : m ≤ k := Nat.lt_succ_iff.mp (Finset.mem_range.mp hm)
  rw [hn', Finset.mem_Icc]
  constructor <;> omega

theorem momentB_eq (N ξ σ : ℂ) (hσ : σ ^ 2 = N * ξ) (a : ℕ) :
    (1 + (-1 : ℂ) ^ a) * (4 * (N * ξ)) ^ (a / 2) = (1 + (-1 : ℂ) ^ a) * 2 ^ a * σ ^ a := by
  rcases Nat.even_or_odd a with ha | ha
  · obtain ⟨m, rfl⟩ := ha
    rw [show (m + m) / 2 = m by omega, ← hσ, show m + m = 2 * m by ring, pow_mul, pow_mul, pow_mul]
    rw [mul_pow]
    norm_num
    ring
  · rw [Odd.neg_one_pow ha]
    ring

end SlotPlaceAux

open SlotPlaceAux LaurentPolynomial AutomorphicForm in
theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (ws : ∀ v : HeightOneSpectrum (𝓞 K), v.Extension (𝓞 L))
    (v : HeightOneSpectrum (𝓞 K)) (w' : HeightOneSpectrum (𝓞 L))
    (ξ ζ σr s : ℂ)
    (hσ : σr ^ 2 = HeckeEigensystem.cNorm v * ξ)
    (hs : ((Real.sqrt (Ideal.absNorm w'.asIdeal : ℝ) : ℂ) * s) = σr ^ SatakeCombination.slotDeg K L ws v)
    (hζ : ξ ^ SatakeCombination.slotDeg K L ws v = ζ)
    (hNws : Ideal.absNorm (ws v).1.asIdeal = Ideal.absNorm v.asIdeal ^ SatakeCombination.slotDeg K L ws v)
    (k j : ℕ) :
    ∑ r ∈ (SatakeCombination.slotWord K L ws v k j).support,
      SatakeCombination.slotCoeff K L ws v k j r *
        ((1 + (-1 : ℂ) ^ r 0) * (4 * (HeckeEigensystem.cNorm v * ξ)) ^ (r 0 / 2) * ξ ^ r 1) =
      ((Real.sqrt (Ideal.absNorm w'.asIdeal : ℝ) : ℂ) * s) ^ k * ζ ^ j *
        ∑ n ∈ Finset.Icc (-(k : ℤ)) k,
          ((LaurentPolynomial.T 1 + LaurentPolynomial.T (-1)) ^ k : LaurentPolynomial ℂ).coeff n *
            (1 + (-1 : ℂ) ^ (SatakeCombination.slotDeg K L ws v * n.natAbs)) := by

  have hsum : ∀ r ∈ (SatakeCombination.slotWord K L ws v k j).support,
      SatakeCombination.slotCoeff K L ws v k j r *
        ((1 + (-1 : ℂ) ^ r 0) * (4 * (HeckeEigensystem.cNorm v * ξ)) ^ (r 0 / 2) * ξ ^ r 1) =
      SatakeCombination.slotCoeff K L ws v k j r *
        (E 1 ((T 1 + T (-1)) ^ r 0) * σr ^ r 0 * ξ ^ r 1) := by
    intro r _
    rw [momentB_eq _ _ _ hσ, E_T_add_T_neg_pow]
    simp
  rw [Finset.sum_congr rfl hsum, sum_slotCoeff_mul_functional K L ws v (E 1) ξ σr hσ hNws k j,
    E_T_add_T_neg_pow, Int.natAbs_natCast, one_mul]

  have hR : ∑ n ∈ Finset.Icc (-(k : ℤ)) k,
      ((T 1 + T (-1)) ^ k : LaurentPolynomial ℂ).coeff n *
        (1 + (-1 : ℂ) ^ (SatakeCombination.slotDeg K L ws v * n.natAbs)) =
      E (SatakeCombination.slotDeg K L ws v) ((T 1 + T (-1)) ^ k) := by
    rw [E_apply, Ew, Finsupp.sum]
    symm
    exact Finset.sum_subset (support_T_add_T_neg_pow_subset k) fun n _ hn => by
      rw [Finsupp.notMem_support_iff.mp hn, zero_mul]
  rw [hR, E_T_add_T_neg_pow, ← hζ, ← pow_mul, hs, ← pow_mul]
  simp only [Int.natAbs_one, mul_one]
  ring
