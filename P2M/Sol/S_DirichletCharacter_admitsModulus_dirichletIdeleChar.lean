import Definitions.Def_HeckeCharacter_FiniteOrder
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.Ring.WithZero
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Data.FinEnum
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Definitions.Def_DirichletCharacter_DirichletIdeleChar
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
namespace P2MW.S_DirichletCharacter_admitsModulus_dirichletIdeleChar

set_option autoImplicit false

set_option autoImplicit false

noncomputable section

open NumberField IsDedekindDomain IsDedekindDomain.HeightOneSpectrum WithZero
open Rat.HeightOneSpectrum NumberField.AdelicLevel RatIdele
open scoped Topology

namespace P124

local notation "𝔸ℚ" => AdeleRing (𝓞 ℚ) ℚ
local notation "𝔸ℚf" => FiniteAdeleRing (𝓞 ℚ) ℚ

attribute [local instance] RatIdele.fact_prime_of_mem_primeFactors

def finCongr (N : ℕ) : Set 𝔸ℚf :=
  {y | y ∈ integralFiniteAdeles (𝓞 ℚ) ℚ ∧ ∀ v : HeightOneSpectrum (𝓞 ℚ), natGenerator v ∣ N →
    Valued.v (y v - 1) ≤ Valued.v (((N : ℕ) : v.adicCompletion ℚ))}

def congrNhd (N : ℕ) : Set (𝔸ℚ)ˣ :=
  {x | (x : 𝔸ℚ).2 ∈ finCongr N ∧ ((x⁻¹ : (𝔸ℚ)ˣ) : 𝔸ℚ).2 ∈ integralFiniteAdeles (𝓞 ℚ) ℚ ∧ 0 < archCoord x}

variable {N : ℕ} {x : (𝔸ℚ)ˣ}

theorem valued_snd_eq_one (hx : x ∈ congrNhd N) (v : HeightOneSpectrum (𝓞 ℚ)) :
    Valued.v ((x : 𝔸ℚ).2 v) = 1 := by
  rw [valued_snd_eq, ordAt_eq_zero_of_le_one ((mem_adicCompletionIntegers (𝓞 ℚ) ℚ v).mp (hx.1.1 v))
    ((mem_adicCompletionIntegers (𝓞 ℚ) ℚ v).mp (hx.2.1 v))]
  rfl

theorem ρ_eq_one (hx : x ∈ congrNhd N) : ρ x = 1 :=
  ρ_eq_of_isNormalizer ⟨fun v => by rw [valued_snd_eq_one hx v, map_one],
    by rw [Rat.cast_one, mul_one]; exact hx.2.2⟩

theorem valued_natCast_eq_valued_pow (N : ℕ) [NeZero N] (p : ℕ) [hp : Fact p.Prime] :
    Valued.v (((N : ℕ) : ((primesEquiv (R := 𝓞 ℚ)).symm ⟨p, hp.out⟩).adicCompletion ℚ))
      = Valued.v ((((p : ℕ) : ((primesEquiv (R := 𝓞 ℚ)).symm ⟨p, hp.out⟩).adicCompletion ℚ)) ^ N.factorization p) := by
  set v := (primesEquiv (R := 𝓞 ℚ)).symm ⟨p, hp.out⟩ with hv
  have hgen : natGenerator v = p := natGenerator_primesEquiv_symm ⟨p, hp.out⟩
  conv_lhs => rw [← Nat.ordProj_mul_ordCompl_eq_self N p]
  rw [Nat.cast_mul, map_mul, Nat.cast_pow]
  have hm : Valued.v (((N / p ^ N.factorization p : ℕ) : v.adicCompletion ℚ)) = 1 := by
    rw [← map_natCast (algebraMap ℚ (v.adicCompletion ℚ)), valued_algebraMap_rat]
    refine valuation_natCast_of_not_dvd v ?_
    rw [hgen]
    exact Nat.not_dvd_ordCompl hp.out (NeZero.ne N)
  rw [hm, mul_one]

set_option maxHeartbeats 3200000 in

theorem toZModPow_unitPadicAt_eq_one {p : ℕ} [hp : Fact p.Prime] {k : ℕ} (hρ : ρ x = 1)
    (hv : Valued.v ((x : 𝔸ℚ).2 ((primesEquiv (R := 𝓞 ℚ)).symm ⟨p, hp.out⟩) - 1)
      ≤ Valued.v ((((p : ℕ) : ((primesEquiv (R := 𝓞 ℚ)).symm ⟨p, hp.out⟩).adicCompletion ℚ)) ^ k)) :
    PadicInt.toZModPow k (unitPadicAt p x) = 1 := by
  set v := (primesEquiv (R := 𝓞 ℚ)).symm ⟨p, hp.out⟩ with hvdef
  set e := (PadicInt.adicCompletionIntegersEquiv (𝓞 ℚ) ⟨p, hp.out⟩).symm.toAlgEquiv.toRingEquiv with he
  have hp0 : ((p : ℕ) : v.adicCompletion ℚ) ≠ 0 := natCast_adicCompletion_ne_zero v hp.out.ne_zero
  have hpk0 : ((p : ℕ) : v.adicCompletion ℚ) ^ k ≠ 0 := pow_ne_zero _ hp0

  have hw : ((x : 𝔸ℚ).2 v - 1) * (((p : ℕ) : v.adicCompletion ℚ) ^ k)⁻¹ ∈ v.adicCompletionIntegers ℚ := by
    rw [mem_adicCompletionIntegers, map_mul, map_inv₀]
    exact mul_inv_le_one_of_le₀ hv zero_le'
  set w : v.adicCompletionIntegers ℚ := ⟨_, hw⟩ with hwdef
  have hunit : unitIntAt v x - 1 = ((p : ℕ) : v.adicCompletionIntegers ℚ) ^ k * w := by
    apply Subtype.ext
    show unitAt v x - 1 = (((p : ℕ) : v.adicCompletion ℚ)) ^ k * (((x : 𝔸ℚ).2 v - 1) * (((p : ℕ) : v.adicCompletion ℚ) ^ k)⁻¹)
    rw [mul_comm, inv_mul_cancel_right₀ hpk0]
    unfold unitAt
    rw [hρ, map_one, inv_one, mul_one]
  have hker : unitPadicAt p x - 1 ∈ RingHom.ker (PadicInt.toZModPow (p := p) k) := by
    rw [PadicInt.ker_toZModPow, Ideal.mem_span_singleton']
    refine ⟨e w, ?_⟩
    show e w * (p : ℤ_[p]) ^ k = e (unitIntAt v x) - 1
    rw [← map_one e, ← map_sub, hunit, map_mul, map_pow, map_natCast, mul_comm]
  rwa [RingHom.mem_ker, map_sub, map_one, sub_eq_zero] at hker

theorem unitResidue_eq_one_of_mem_congrNhd [NeZero N] (hx : x ∈ congrNhd N) : unitResidue N x = 1 := by
  apply (ZMod.equivPi N (NeZero.ne N)).injective
  rw [equivPi_unitResidue, map_one]
  funext p
  show PadicInt.toZModPow (N.factorization p) (unitPadicAt p x) = 1
  have hdvd : natGenerator ((primesEquiv (R := 𝓞 ℚ)).symm ⟨p, (fact_prime_of_mem_primeFactors p).out⟩) ∣ N := by
    rw [natGenerator_primesEquiv_symm]
    exact Nat.dvd_of_mem_primeFactors p.2
  refine toZModPow_unitPadicAt_eq_one (ρ_eq_one hx) ?_
  rw [← valued_natCast_eq_valued_pow N p]
  exact hx.1.2 _ hdvd

theorem valued_natCast_eq_exp_neg_idealMultiplicity (N : ℕ) [NeZero N] (v : HeightOneSpectrum (𝓞 ℚ)) :
    Valued.v (((N : ℕ) : v.adicCompletion ℚ))
      = exp (-(HeckeCharacter.idealMultiplicity ℚ v (Ideal.span {((N : ℕ) : 𝓞 ℚ)}) : ℤ)) := by
  rw [← map_natCast (algebraMap ℚ (v.adicCompletion ℚ)), valued_algebraMap_rat,
    show ((N : ℕ) : ℚ) = algebraMap (𝓞 ℚ) ℚ ((N : ℕ) : 𝓞 ℚ) from (map_natCast (algebraMap (𝓞 ℚ) ℚ) N).symm,
    valuation_of_algebraMap, intValuation_if_neg v (Nat.cast_ne_zero.mpr (NeZero.ne N))]
  rfl

theorem mem_congrNhd_of_modulus {N : ℕ} [NeZero N] {u : (𝔸ℚ)ˣ} (hu : (u : 𝔸ℚ).1 = 1)
    (hv : ∀ v : HeightOneSpectrum (𝓞 ℚ), Valued.v ((u : 𝔸ℚ).2 v) = 1 ∧
      Valued.v ((u : 𝔸ℚ).2 v - 1)
        ≤ exp (-(HeckeCharacter.idealMultiplicity ℚ v (Ideal.span {((N : ℕ) : 𝓞 ℚ)}) : ℤ))) :
    u ∈ congrNhd N := by
  refine ⟨⟨fun v => (mem_adicCompletionIntegers (𝓞 ℚ) ℚ v).mpr (hv v).1.le, fun v _ => ?_⟩, fun v => ?_, ?_⟩
  · rw [valued_natCast_eq_exp_neg_idealMultiplicity]
    exact (hv v).2
  · rw [mem_adicCompletionIntegers]
    have h := valued_snd_inv_mul u v
    rw [(hv v).1, mul_one] at h
    exact h.le
  · unfold archCoord
    rw [hu, show (1 : InfiniteAdeleRing ℚ) Rat.infinitePlace = 1 from rfl, map_one]
    exact one_pos

section Thm

variable [NeZero N] (χ : DirichletCharacter ℂ N)

theorem admitsModulus_dirichletIdeleChar_port :
    HeckeCharacter.AdmitsModulus ℚ (DirichletCharacter.dirichletIdeleChar χ) (Ideal.span {((N : ℕ) : 𝓞 ℚ)}) := fun _ hu hv =>
  DirichletCharacter.dirichletIdeleChar_eq_one_of_unitResidue_eq_one χ (unitResidue_eq_one_of_mem_congrNhd (mem_congrNhd_of_modulus hu hv))

end Thm

end P124

end

open NumberField IsDedekindDomain

theorem solution {N : ℕ} [NeZero N] (χ : DirichletCharacter ℂ N) :
    HeckeCharacter.AdmitsModulus ℚ χ.dirichletIdeleChar (Ideal.span {((N : ℕ) : 𝓞 ℚ)}) :=
  P124.admitsModulus_dirichletIdeleChar_port χ
