import Definitions.Def_CerednikDrinfeld_EquivariantUniformization
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Data.Int.Star
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.Seq.Defs
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Instances.PNat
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
namespace P2MW.S_CerednikDrinfeld_Mumford_EquivariantUniformization_coeffMap_eq_of_actZ_eq_one_of_gal_eFull_eq

set_option autoImplicit false

open ModularCurve CerednikDrinfeld CerednikDrinfeld.Mumford

theorem solution
    {E V : Type} [Fintype E] [DecidableEq V]
    {r : ℕ} [Fact r.Prime] {D : DegeneracyData E V}
    {A : ValuationSubring (AlgebraicClosure ℚ)} {hA : A.LiesOverPrime r}
    {T : Type} [AddCommGroup T] {S : Type} [Group S]
    {scalar : S →* ↥(A.decompositionSubgroup ℚ)}
    {actZ : S →* (↥(ribbonKernel D) ≃ₗ[ℤ] ↥(ribbonKernel D))} {gal : S →* AddAut T}
    (𝒰 : EquivariantUniformization r D A hA T S scalar actZ gal)
    (σ : S) (hσ : actZ σ = 1)
    (s : A.valuation.Completion ≃ₐ[ℚ] A.valuation.Completion)
    (hs : ∀ c, s c = (scalar σ) • c)
    (hiso : ∀ c, Valued.v (s c) = Valued.v c)
    (u : 𝒰.P.TorusPoints) (hu : gal σ (𝒰.eFull u) = 𝒰.eFull u) :
    𝒰.P.coeffMap (s : A.valuation.Completion →+* A.valuation.Completion) u = u := by
  classical
  letI instField : Field A.valuation.Completion := inferInstance
  letI instCR : CommRing A.valuation.Completion := inferInstance
  set sR : A.valuation.Completion →+* A.valuation.Completion :=
    (s : A.valuation.Completion →+* A.valuation.Completion) with hsR

  have hpos : ∀ y : ↥(ribbonKernel D), ribbonGram D y y = 0 → y = 0 := by
    intro y hy
    rw [ribbonGram_apply] at hy
    have hterm : ∀ e ∈ (Finset.univ : Finset E), (0 : ℤ) ≤ (D.w e : ℤ) * (y.1 e * y.1 e) :=
      fun e _ => mul_nonneg (by exact_mod_cast (D.w e).pos.le) (mul_self_nonneg _)
    have hzero := (Finset.sum_eq_zero_iff_of_nonneg hterm).mp hy
    refine Subtype.ext (funext fun e => ?_)
    have he := hzero e (Finset.mem_univ e)
    have hw : (D.w e : ℤ) ≠ 0 := by exact_mod_cast (D.w e).pos.ne'
    have := (mul_eq_zero.mp he).resolve_left hw
    simpa using mul_self_eq_zero.mp this

  have hpre : 𝒰.P.precomp (((actZ σ)⁻¹ : ↥(ribbonKernel D) ≃ₗ[ℤ] ↥(ribbonKernel D)) :
      ↥(ribbonKernel D) →ₗ[ℤ] ↥(ribbonKernel D)) u = u := by
    refine LinearMap.ext fun z => ?_
    rw [PeriodDatum.precomp_apply, hσ, inv_one]
    rfl

  have h2 : 𝒰.eFull (𝒰.P.coeffMap sR u) =
      𝒰.eFull u := by
    have h := 𝒰.eFull_equiv σ s hs u
    rw [hpre] at h
    rw [h, hu]

  have h3 : 𝒰.P.coeffMap sR u - u ∈
      𝒰.P.periodLattice := by
    rw [← 𝒰.eFull_ker, map_sub, h2, sub_self]
  obtain ⟨y, hy⟩ := LinearMap.mem_range.mp h3

  have h4 := LinearMap.congr_fun hy y
  rw [PeriodDatum.QL_apply, LinearMap.sub_apply, PeriodDatum.coeffMap_apply] at h4
  have h5 : Units.map (algebraMap (↥𝒰.K) A.valuation.Completion).toMonoidHom
      (Additive.toMul (𝒰.P.Q y y)) =
      Units.map (sR :
        A.valuation.Completion →* A.valuation.Completion) (Additive.toMul (u y)) /
        Additive.toMul (u y) := by
    have := congrArg Additive.toMul h4
    rwa [← ofMul_toMul (𝒰.P.Q y y), unitsBaseChange_apply, toMul_ofMul, toMul_sub,
      toMul_ofMul] at this
  have h6 : Valued.v ((((Additive.toMul (𝒰.P.Q y y) : (↥𝒰.K)ˣ) : ↥𝒰.K) :
        A.valuation.Completion)) =
      Valued.v (s ((Additive.toMul (u y) : (A.valuation.Completion)ˣ) : A.valuation.Completion)) /
        Valued.v ((Additive.toMul (u y) : (A.valuation.Completion)ˣ) : A.valuation.Completion) := by
    have := congrArg (fun x : (A.valuation.Completion)ˣ => Valued.v (x : A.valuation.Completion)) h5
    simp [Units.val_div_eq_div_val, map_div₀] at this
    exact this
  rw [hiso, div_self ((Valuation.ne_zero_iff _).mpr (Units.ne_zero _))] at h6

  have h7 : Valued.v ((r : ℕ) : A.valuation.Completion) ^ (ribbonGram D y y) = 1 := by
    rw [← 𝒰.P.ord_Q y y, ← h6]
    have := 𝒰.ord_spec (Additive.toMul (𝒰.P.Q y y))
    rw [ofMul_toMul] at this
    exact this.symm

  have hr1 : Valued.v ((r : ℕ) : A.valuation.Completion) < 1 := by
    have hc : ((r : ℕ) : A.valuation.Completion) =
        ((WithVal.toVal A.valuation ((r : ℕ) : AlgebraicClosure ℚ) : WithVal A.valuation) :
          A.valuation.Completion) := by
      rw [WithVal.toVal_natCast,
        ← map_natCast (UniformSpace.Completion.coeRingHom (α := WithVal A.valuation)) r]
      rfl
    rw [hc, Valued.valuedCompletion_apply, WithVal.valued_toVal]
    exact (A.mem_nonunits_iff).mp hA
  have hr0 : Valued.v ((r : ℕ) : A.valuation.Completion) ≠ 0 := by
    rw [Valuation.ne_zero_iff, Nat.cast_ne_zero]
    exact (Fact.out : r.Prime).ne_zero

  have hnn : 0 ≤ ribbonGram D y y := by
    rw [ribbonGram_apply]
    exact Finset.sum_nonneg fun e _ =>
      mul_nonneg (by exact_mod_cast (D.w e).pos.le) (mul_self_nonneg _)
  have hG : ribbonGram D y y = 0 := by
    obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le hnn
    rw [hn] at h7 ⊢
    rw [zpow_natCast] at h7
    by_contra hne
    exact (pow_lt_one₀ zero_le' hr1 (by exact_mod_cast hne)).ne h7
  have hy0 : y = 0 := hpos y hG

  have hfin : 𝒰.P.coeffMap sR u - u = 0 := by
    rw [← hy, hy0, LinearMap.map_zero]
  exact sub_eq_zero.mp hfin
