module
public import Definitions.Def_AlgebraicCurve_IsCurveOver
import Lean.Compiler.LCNF.Main
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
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
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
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
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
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
import Lean.Elab.Tactic.Ext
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
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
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
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
import Std.Time.DateTime.Timestamp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicCurve_CartierB_linearIndependent_of_cartier_fixed

set_option autoImplicit false

noncomputable section

private theorem exists_natCast_eq_of_pow_char_eq {K : Type*} [Field K] (p : ℕ)
    [Fact p.Prime] [CharP K p] {x : K} (hx : x ^ p = x) : ∃ m : ℕ, (m : K) = x := by
  haveI : ExpChar K p := .prime Fact.out
  classical
  by_contra hcon
  push Not at hcon
  have hcast : ∀ m : ℕ, (m : K) ^ p = (m : K) := by
    intro m
    induction m with
    | zero => rw [Nat.cast_zero, zero_pow ((Fact.out : p.Prime).pos.ne')]
    | succ k ih => rw [Nat.cast_succ, add_pow_char, ih, one_pow]
  have hlt : (Polynomial.X : Polynomial K).natDegree
      < (Polynomial.X ^ p : Polynomial K).natDegree := by
    rw [Polynomial.natDegree_X, Polynomial.natDegree_X_pow]
    exact (Fact.out : p.Prime).one_lt
  have hdeg : (Polynomial.X ^ p - Polynomial.X : Polynomial K).natDegree = p := by
    rw [Polynomial.natDegree_sub_eq_left_of_natDegree_lt hlt, Polynomial.natDegree_X_pow]
  have hq0 : (Polynomial.X ^ p - Polynomial.X : Polynomial K) ≠ 0 := by
    intro h0
    rw [h0, Polynomial.natDegree_zero] at hdeg
    exact (Fact.out : p.Prime).pos.ne' hdeg.symm
  have hroot : ∀ y : K, y ^ p = y →
      y ∈ (Polynomial.X ^ p - Polynomial.X : Polynomial K).roots := by
    intro y hy
    rw [Polynomial.mem_roots']
    exact ⟨hq0, by simp [hy]⟩
  have hxS : x ∉ (Finset.range p).image (Nat.cast : ℕ → K) := by
    simp only [Finset.mem_image]
    rintro ⟨m, -, hm⟩
    exact hcon m hm
  have himg : ((Finset.range p).image (Nat.cast : ℕ → K)).card = p := by
    rw [Finset.card_image_of_injOn
      (by rw [Finset.coe_range]; exact CharP.natCast_injOn_Iio K p), Finset.card_range]
  have hcard : (insert x ((Finset.range p).image (Nat.cast : ℕ → K))).card = p + 1 := by
    rw [Finset.card_insert_of_notMem hxS, himg]
  have hsub : insert x ((Finset.range p).image (Nat.cast : ℕ → K))
      ⊆ (Polynomial.X ^ p - Polynomial.X : Polynomial K).roots.toFinset := by
    intro y hy
    rw [Multiset.mem_toFinset]
    rcases Finset.mem_insert.mp hy with rfl | hy
    · exact hroot y hx
    · obtain ⟨m, -, rfl⟩ := Finset.mem_image.mp hy
      exact hroot _ (hcast m)
  have hle : (insert x ((Finset.range p).image (Nat.cast : ℕ → K))).card ≤ p :=
    ((Finset.card_le_card hsub).trans (Multiset.toFinset_card_le _)).trans
      ((Polynomial.card_roots' _).trans_eq hdeg)
  rw [hcard] at hle
  exact absurd hle (by omega)

theorem solution {K F : Type*} [Field K]
    [Field F] [Algebra K F] [AlgebraicCurve.IsCurveOver K F] (p : ℕ) [Fact p.Prime]
    [CharP K p] [PerfectField K] (C : Ω[F⁄K] →+ Ω[F⁄K])
    (hsemi : ∀ (f : F) (η : Ω[F⁄K]), C (f ^ p • η) = f • C η)
    {n : ℕ} {w : Fin n → Ω[F⁄K]} (hfix : ∀ i, C (w i) = w i)
    (hFp : ∀ c : Fin n → ℕ, ∑ i, c i • w i = 0 → ∀ i, p ∣ c i) :
    LinearIndependent K w := by
  classical
  haveI : ExpChar K p := .prime Fact.out
  haveI : PerfectRing K p := inferInstance
  have hsurj : ∀ y : K, ∃ x : K, x ^ p = y := by
    intro y
    obtain ⟨x, hx⟩ := (PerfectRing.bijective_frobenius (R := K) (p := p)).2 y
    exact ⟨x, hx⟩
  have hinj : ∀ x y : K, x ^ p = y ^ p → x = y := by
    intro x y hxy
    exact (PerfectRing.bijective_frobenius (R := K) (p := p)).1 hxy
  rw [linearIndependent_iff']
  intro s
  induction s using Finset.strongInductionOn with
  | _ s IH =>
    intro g hsum
    by_cases hall : ∀ i ∈ s, g i ≠ 0
    · rcases Finset.eq_empty_or_nonempty s with rfl | ⟨i₀, hi₀⟩
      · intro i hi
        exact absurd hi (Finset.notMem_empty i)
      · exfalso
        set h : Fin n → K := fun i => (g i₀)⁻¹ * g i with hh
        have hsum' : ∑ i ∈ s, h i • w i = 0 := by
          have e : ∀ i ∈ s, h i • w i = (g i₀)⁻¹ • (g i • w i) := by
            intro i _
            simp only [hh]
            exact mul_smul _ _ _
          rw [Finset.sum_congr rfl e, ← Finset.smul_sum, hsum, smul_zero]
        have hone : h i₀ = 1 := by
          simp only [hh]
          exact inv_mul_cancel₀ (hall i₀ hi₀)
        choose b hb using fun i => hsurj (h i)
        have hb₀ : b i₀ = 1 := by
          apply hinj
          rw [hb i₀, one_pow, hone]
        have hCterm : ∀ i ∈ s, C (h i • w i) = b i • w i := by
          intro i _
          have e1 : h i • w i = algebraMap K F (b i ^ p) • w i := by
            rw [algebraMap_smul, hb i]
          rw [e1, map_pow, hsemi, hfix, algebraMap_smul]
        have hrel2 : ∑ i ∈ s, b i • w i = 0 := by
          have e : ∑ i ∈ s, b i • w i = C (∑ i ∈ s, h i • w i) := by
            rw [map_sum]
            exact (Finset.sum_congr rfl hCterm).symm
          rw [e, hsum', map_zero]
        have hdiff : ∑ i ∈ s, (h i - b i) • w i = 0 := by
          have e : ∀ i ∈ s, (h i - b i) • w i = h i • w i - b i • w i := by
            intro i _
            exact sub_smul _ _ _
          rw [Finset.sum_congr rfl e, Finset.sum_sub_distrib, hsum', hrel2, sub_zero]
        have hi₀' : i₀ ∉ s.filter (fun i => h i - b i ≠ 0) := by
          intro hmem
          exact (Finset.mem_filter.mp hmem).2 (by rw [hone, hb₀, sub_self])
        have hss : s.filter (fun i => h i - b i ≠ 0) ⊂ s :=
          (Finset.ssubset_iff_of_subset (Finset.filter_subset _ _)).mpr ⟨i₀, hi₀, hi₀'⟩
        have hsum'' : ∑ i ∈ s.filter (fun i => h i - b i ≠ 0), (h i - b i) • w i = 0 := by
          calc ∑ i ∈ s.filter (fun i => h i - b i ≠ 0), (h i - b i) • w i
              = ∑ i ∈ s, (h i - b i) • w i := by
                apply Finset.sum_subset (Finset.filter_subset _ _)
                intro i hi hni
                have h0 : ¬h i - b i ≠ 0 := fun hne => hni (Finset.mem_filter.mpr ⟨hi, hne⟩)
                rw [not_not.mp h0, zero_smul]
            _ = 0 := hdiff
        have hzero := IH _ hss (fun i => h i - b i) hsum''
        have hhb : ∀ i ∈ s, h i = b i := by
          intro i hi
          by_contra hne
          have hmem : i ∈ s.filter (fun i => h i - b i ≠ 0) :=
            Finset.mem_filter.mpr ⟨hi, fun h0 => hne (sub_eq_zero.mp h0)⟩
          exact (Finset.mem_filter.mp hmem).2 (hzero i hmem)
        have hfpx : ∀ i ∈ s, h i ^ p = h i := by
          intro i hi
          calc h i ^ p = b i ^ p := by rw [hhb i hi]
            _ = h i := hb i
        have hm : ∀ i ∈ s, ∃ mm : ℕ, (mm : K) = h i := by
          intro i hi
          exact exists_natCast_eq_of_pow_char_eq p (hfpx i hi)
        choose! m hmk using hm
        have hrel3 : ∑ i, (if i ∈ s then m i else 0) • w i = 0 := by
          have e1 : ∑ i ∈ s, (if i ∈ s then m i else 0) • w i
              = ∑ i, (if i ∈ s then m i else 0) • w i := by
            apply Finset.sum_subset (Finset.subset_univ s)
            intro i _ hni
            rw [if_neg hni, zero_smul]
          have e2 : ∑ i ∈ s, (if i ∈ s then m i else 0) • w i = ∑ i ∈ s, h i • w i := by
            refine Finset.sum_congr rfl fun i hi => ?_
            rw [if_pos hi, ← hmk i hi, Nat.cast_smul_eq_nsmul K]
          rw [← e1, e2, hsum']
        have hdvd := hFp _ hrel3 i₀
        rw [if_pos hi₀] at hdvd
        have hcontra : ((m i₀ : ℕ) : K) = 0 := (CharP.cast_eq_zero_iff K p _).mpr hdvd
        rw [hmk i₀ hi₀, hone] at hcontra
        exact one_ne_zero hcontra
    · push Not at hall
      obtain ⟨j, hj, hgj⟩ := hall
      have hss : s.filter (fun i => g i ≠ 0) ⊂ s :=
        (Finset.ssubset_iff_of_subset (Finset.filter_subset _ _)).mpr
          ⟨j, hj, fun hmem => (Finset.mem_filter.mp hmem).2 hgj⟩
      have hsum' : ∑ i ∈ s.filter (fun i => g i ≠ 0), g i • w i = 0 := by
        calc ∑ i ∈ s.filter (fun i => g i ≠ 0), g i • w i = ∑ i ∈ s, g i • w i := by
              apply Finset.sum_subset (Finset.filter_subset _ _)
              intro i hi hni
              have h0 : ¬g i ≠ 0 := fun hne => hni (Finset.mem_filter.mpr ⟨hi, hne⟩)
              rw [not_not.mp h0, zero_smul]
          _ = 0 := hsum
      intro i hi
      by_cases hgi : g i = 0
      · exact hgi
      · exact IH _ hss g hsum' i (Finset.mem_filter.mpr ⟨hi, hgi⟩)

end
