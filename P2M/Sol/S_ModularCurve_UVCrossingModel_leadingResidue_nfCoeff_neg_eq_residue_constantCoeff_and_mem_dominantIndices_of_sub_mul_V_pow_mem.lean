import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Sub.Prod
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib
import Definitions.Def_ModularCurve_UVCrossingInitialForm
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
import Definitions.Def_ModularCurve_UVCrossingDominantIndices
namespace P2MW.S_ModularCurve_UVCrossingModel_leadingResidue_nfCoeff_neg_eq_residue_constantCoeff_and_mem_dominantIndices_of_sub_mul_V_pow_mem
set_option autoImplicit false

universe u

open ModularCurve ModularCurve.UVCrossingModel

namespace X5

variable {W : Type u} [CommRing W]

theorem snd_eq_single_of_mem_antidiagonal_single_one {j : ℕ} {p : (Fin 2 →₀ ℕ) × (Fin 2 →₀ ℕ)}
    (hp : p ∈ Finset.HasAntidiagonal.antidiagonal (Finsupp.single (1 : Fin 2) j)) :
    p.2 = Finsupp.single (1 : Fin 2) (p.2 1) := by
  rw [Finset.HasAntidiagonal.mem_antidiagonal] at hp
  have h0 : p.1 0 + p.2 0 = 0 := by
    have := DFunLike.congr_fun hp 0
    simpa [Finsupp.add_apply, Finsupp.single_apply] using this
  ext i
  fin_cases i
  · simp only [Fin.zero_eta, Finsupp.single_apply, Fin.one_eq_zero_iff, OfNat.ofNat_ne_one, if_false]
    omega
  · simp

theorem dvd_coeff_single_one_of_mem (ϖ : W) (e : ℕ) (he : 1 ≤ e)
    (F : MvPowerSeries (Fin 2) W)
    (hF : F ∈ Ideal.span ({MvPowerSeries.C ϖ, MvPowerSeries.X 0,
        (MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1 - MvPowerSeries.C (ϖ ^ e)} :
          Set (MvPowerSeries (Fin 2) W))) :
    ∀ j : ℕ, ϖ ∣ MvPowerSeries.coeff (Finsupp.single (1 : Fin 2) j) F := by
  refine Submodule.span_induction
    (p := fun F _ => ∀ j : ℕ, ϖ ∣ MvPowerSeries.coeff (Finsupp.single (1 : Fin 2) j) F) ?_ ?_ ?_ ?_ hF
  · intro G hG j
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hG
    rcases hG with rfl | rfl | rfl
    · rw [MvPowerSeries.coeff_C]
      split_ifs <;> simp
    · have hX : MvPowerSeries.coeff (Finsupp.single (1 : Fin 2) j) (MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) = 0 := by
        rw [MvPowerSeries.coeff_X, if_neg]
        intro h
        have := DFunLike.congr_fun h 0
        simp at this
      rw [hX]; exact dvd_zero ϖ
    · have hX : MvPowerSeries.coeff (Finsupp.single (1 : Fin 2) j)
          ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1) = 0 := by
        rw [MvPowerSeries.X, MvPowerSeries.X, MvPowerSeries.monomial_mul_monomial, MvPowerSeries.coeff_monomial,
          if_neg]
        intro h
        have := DFunLike.congr_fun h 0
        simp at this
      rw [map_sub, hX, zero_sub, MvPowerSeries.coeff_C]
      split_ifs with h
      · exact (dvd_neg).mpr (dvd_pow_self ϖ (by omega))
      · simp
  · intro j; simp
  · intro G H _ _ hG hH j
    rw [map_add]
    exact dvd_add (hG j) (hH j)
  · intro S G _ hG j
    rw [smul_eq_mul, MvPowerSeries.coeff_mul]
    refine Finset.dvd_sum fun p hp => ?_
    rw [snd_eq_single_of_mem_antidiagonal_single_one hp]
    exact dvd_mul_of_dvd_right (hG _) _

theorem nfExponent_neg (n : ℕ) : nfExponent (-(n : ℤ)) = Finsupp.single (1 : Fin 2) n := by
  rcases n with _ | n
  · show nfExponent 0 = _
    simp [nfExponent]
  · rfl

theorem nfCoeff_neg {W : Type u} [CommRing W] (ab : PowerSeries W × PowerSeries W)
    (hb : PowerSeries.constantCoeff ab.2 = 0) (n : ℕ) :
    MvPowerSeries.coeff (Finsupp.single (1 : Fin 2) n) (inU ab.1 + inV ab.2) = nfCoeff ab (-(n : ℤ)) := by
  rw [map_add, coeff_inU, coeff_inV]
  simp only [Finsupp.single_apply]
  rcases n with _ | n
  · show _ = nfCoeff ab 0
    simp only [nfCoeff]
    simp [hb]
  · show _ = nfCoeff ab (Int.negSucc n)
    simp [nfCoeff]

end X5

theorem solution
    {W : Type u} [CommRing W] [IsDomain W] [IsDiscreteValuationRing W] [IsAdicComplete (IsLocalRing.maximalIdeal W) W]
    (ϖ : W) (hϖ : Irreducible ϖ) (e : ℕ) (he : 1 ≤ e) (q : ℕ) (hq : 1 ≤ q)
    (x : UVCrossingModel W (ϖ ^ e)) (hx : x ≠ 0)
    (ab : PowerSeries W × PowerSeries W) (hb : PowerSeries.constantCoeff ab.2 = 0)
    (habx : mk (ϖ ^ e) (inU ab.1 + inV ab.2) = x)
    (γ : UVCrossingModel W (ϖ ^ e)) (hγ : IsUnit γ) (n : ℕ)
    (hxγ : x - γ * V (ϖ ^ e) ^ n ∈ Ideal.span {const (ϖ ^ e) ϖ, U (ϖ ^ e)})
    (G : MvPowerSeries (Fin 2) W) (hG : mk (ϖ ^ e) G = γ) :
    leadingResidue ϖ (nfCoeff ab (-(n : ℤ))) = IsLocalRing.residue W (MvPowerSeries.constantCoeff G) ∧
      (-(n : ℤ)) ∈ dominantIndices (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) (q * e) ab := by
  classical

  have hmem : inU ab.1 + inV ab.2 - G * MvPowerSeries.X 1 ^ n ∈
      Ideal.span ({MvPowerSeries.C ϖ, MvPowerSeries.X 0,
        (MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1 - MvPowerSeries.C (ϖ ^ e)} :
          Set (MvPowerSeries (Fin 2) W)) := by
    have h1 : mk (ϖ ^ e) (inU ab.1 + inV ab.2 - G * MvPowerSeries.X 1 ^ n)
        ∈ Ideal.span {const (ϖ ^ e) ϖ, U (ϖ ^ e)} := by
      rw [map_sub, map_mul, map_pow, habx, hG]
      exact hxγ
    have h2 : Ideal.span {const (ϖ ^ e) ϖ, U (ϖ ^ e)}
        = Ideal.map (mk (ϖ ^ e)) (Ideal.span {MvPowerSeries.C ϖ, (MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W)}) := by
      rw [Ideal.map_span, Set.image_insert_eq, Set.image_singleton]
      rfl
    rw [h2, Ideal.mem_map_iff_of_surjective _ (mk_surjective _)] at h1
    obtain ⟨Pp, hP, hPeq⟩ := h1
    have h3 : Pp - (inU ab.1 + inV ab.2 - G * MvPowerSeries.X 1 ^ n) ∈ uvCrossingIdeal W (ϖ ^ e) :=
      (Ideal.Quotient.eq).mp hPeq
    have h4 : inU ab.1 + inV ab.2 - G * MvPowerSeries.X 1 ^ n
        = Pp - (Pp - (inU ab.1 + inV ab.2 - G * MvPowerSeries.X 1 ^ n)) := by ring
    rw [h4]
    refine Ideal.sub_mem _ (Ideal.span_mono ?_ hP) (Ideal.span_mono ?_ h3)
    · intro y hy
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hy ⊢
      tauto
    · intro y hy
      simp only [Set.mem_singleton_iff] at hy
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
      exact Or.inr (Or.inr hy)

  have hdvd := X5.dvd_coeff_single_one_of_mem ϖ e he _ hmem n
  have hcoeffGX : MvPowerSeries.coeff (Finsupp.single (1 : Fin 2) n) (G * MvPowerSeries.X 1 ^ n)
      = MvPowerSeries.constantCoeff G := by
    rw [MvPowerSeries.X_pow_eq, MvPowerSeries.coeff_mul_monomial, if_pos le_rfl, tsub_self, mul_one,
      MvPowerSeries.coeff_zero_eq_constantCoeff]
  rw [map_sub, X5.nfCoeff_neg ab hb n, hcoeffGX] at hdvd
  have hβ : nfCoeff ab (-(n : ℤ)) - MvPowerSeries.constantCoeff G ∈ IsLocalRing.maximalIdeal W := by
    rw [Irreducible.maximalIdeal_eq hϖ, Ideal.mem_span_singleton]
    exact hdvd
  have hres : IsLocalRing.residue W (nfCoeff ab (-(n : ℤ))) = IsLocalRing.residue W (MvPowerSeries.constantCoeff G) := by
    rw [← sub_eq_zero, ← map_sub, IsLocalRing.residue_eq_zero_iff]
    exact hβ

  have hG0 : IsLocalRing.residue W (MvPowerSeries.constantCoeff G) ≠ 0 := by
    let φ : UVCrossingModel W (ϖ ^ e) →+* IsLocalRing.ResidueField W :=
      Ideal.Quotient.lift (uvCrossingIdeal W (ϖ ^ e))
        ((IsLocalRing.residue W).comp (MvPowerSeries.constantCoeff : MvPowerSeries (Fin 2) W →+* W)) (by
          intro a ha
          rw [Ideal.mem_span_singleton] at ha
          obtain ⟨c, rfl⟩ := ha
          rw [RingHom.comp_apply, map_mul, map_mul, map_sub, map_mul, MvPowerSeries.constantCoeff_X,
            MvPowerSeries.constantCoeff_X, MvPowerSeries.constantCoeff_C, zero_mul, zero_sub, map_neg,
            (IsLocalRing.residue_eq_zero_iff _).mpr, neg_zero, zero_mul]
          rw [Irreducible.maximalIdeal_eq hϖ, Ideal.mem_span_singleton]
          exact dvd_pow_self ϖ (by omega))
    have hφ : φ γ = IsLocalRing.residue W (MvPowerSeries.constantCoeff G) := by
      rw [← hG]
      rfl
    rw [← hφ]
    exact (hγ.map φ).ne_zero
  have hunitβ : IsUnit (nfCoeff ab (-(n : ℤ))) := by
    by_contra h
    have hm : nfCoeff ab (-(n : ℤ)) ∈ IsLocalRing.maximalIdeal W :=
      (IsLocalRing.mem_maximalIdeal _).mpr (mem_nonunits_iff.mpr h)
    rw [← IsLocalRing.residue_eq_zero_iff] at hm
    exact hG0 (hres ▸ hm)

  have hlr : leadingResidue ϖ (nfCoeff ab (-(n : ℤ))) = IsLocalRing.residue W (nfCoeff ab (-(n : ℤ))) := by
    have hne : nfCoeff ab (-(n : ℤ)) ≠ 0 := hunitβ.ne_zero
    rw [leadingResidue, if_neg hne]
    have hm0 : multiplicity ϖ (nfCoeff ab (-(n : ℤ))) = 0 :=
      multiplicity_eq_zero.mpr (fun h => hϖ.not_isUnit (isUnit_of_dvd_unit h hunitβ))
    have h := pow_multiplicity_mul_unitPart ϖ (nfCoeff ab (-(n : ℤ)))
    rw [hm0, pow_zero, one_mul] at h
    rw [h]
  refine ⟨hlr.trans hres, ?_⟩

  have hval : (q : ℕ∞) * IsDiscreteValuationRing.addVal W (nfCoeff ab (-(n : ℤ))) = 0 := by
    have h0 : IsDiscreteValuationRing.addVal W (nfCoeff ab (-(n : ℤ))) = 0 := by
      refine le_antisymm ?_ (by simp)
      rw [← (IsDiscreteValuationRing.addVal W).map_one]
      exact IsDiscreteValuationRing.addVal_le_iff_dvd.mpr (isUnit_iff_dvd_one.mp hunitβ)
    rw [h0, mul_zero]
  have hwt : annulusWeight (q * e) (q * e) (nfExponent (-(n : ℤ))) = 0 := by
    rw [X5.nfExponent_neg]
    simp [annulusWeight]
  show termOrder _ (q * e) (q * e) ab (-(n : ℤ)) = repGaussOrder _ (q * e) (q * e) (inU ab.1 + inV ab.2)
  have hterm : termOrder (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) (q * e) ab (-(n : ℤ)) = 0 := by
    simp only [termOrder, hwt, Nat.cast_zero, add_zero]
    exact hval
  rw [hterm]
  refine le_antisymm (by simp) ?_
  have h := repGaussOrder_le (fun w => (q : ℕ∞) * IsDiscreteValuationRing.addVal W w) (q * e) (q * e)
    (inU ab.1 + inV ab.2) (nfExponent (-(n : ℤ)))
  rw [hwt, X5.nfExponent_neg, X5.nfCoeff_neg ab hb n] at h
  simp only [Nat.cast_zero, add_zero] at h
  rw [hval] at h
  exact h
