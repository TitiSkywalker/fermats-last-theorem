import Definitions.Def_FLTPrelim_GaloisRep
import Definitions.Def_FLTPrelim_Ramification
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
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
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
namespace P2MW.S_AddSubgroup_eq_atP_filtration_of_cyclic_stable_inertia_nontrivial

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point ValuationSubring

private lemma zsmul_pow_nat_eq_zero {P : Type*} [AddCommGroup P] {p m : ℕ}
    {x : P} (hx : p ^ m • x = 0) : ((p : ℤ) ^ m) • x = 0 := by
  have : ((p : ℤ) ^ m) = ((p ^ m : ℕ) : ℤ) := by push_cast; ring
  rw [this, natCast_zsmul, hx]

theorem solution
    (W : WeierstrassCurve ℤ) (p : ℕ) [Fact p.Prime]
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
    (m : ℕ) (hm : 1 ≤ m)
    (K : AddSubgroup ((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).Point)
    (hKcard : Nat.card K = p ^ m) (hK1 : IsAddCyclic K)
    (hKtors : ∀ x ∈ K, p ^ m • x = 0)
    (hKstab : ∀ σ ∈ A.inertiaSubgroupIn ℚ, ∀ x ∈ K, σ • x ∈ K)
    (hNontriv : ∃ τ ∈ A.inertiaSubgroupIn ℚ, ∃ x ∈ K, p • x = 0 ∧ τ • x ≠ x)
    (F : AddSubgroup ((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).Point)
    (hFabs : ∀ σ ∈ A.inertiaSubgroupIn ℚ,
      ∀ y : ((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).Point,
      p ^ m • y = 0 → σ • y - y ∈ F) :
    K ≤ F := by
  have hp : p.Prime := Fact.out

  have _ := hA; have _ := hm; have _ := hKcard
  by_contra hKF

  obtain ⟨τ, hτ, x₀, hx₀K, hpx₀, hτx₀⟩ := hNontriv

  obtain ⟨g, hg⟩ := hK1.exists_generator
  set k := (g : ((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).Point)
  have hkK : k ∈ K := g.2

  have hKk : ∀ y ∈ K, ∃ n : ℤ, n • k = y := by
    intro y hy
    obtain ⟨n, hn⟩ := AddSubgroup.mem_zmultiples_iff.mp (hg ⟨y, hy⟩)
    refine ⟨n, ?_⟩
    have := congrArg (K.subtype) hn
    simpa using this

  have hkF : k ∉ F := by
    intro hkF
    apply hKF
    intro y hy
    obtain ⟨n, rfl⟩ := hKk y hy
    exact F.zsmul_mem hkF n

  have hk0 : ((p : ℤ) ^ m) • k = 0 := zsmul_pow_nat_eq_zero (hKtors k hkK)

  obtain ⟨a, ha⟩ := hKk (τ • k) (hKstab τ hτ k hkK)

  have hdiffF : (a - 1) • k ∈ F := by
    have h1 : (a - 1) • k = τ • k - k := by
      rw [sub_zsmul, one_zsmul, ha, ← sub_eq_add_neg]
    rw [h1]
    exact hFabs τ hτ k (hKtors k hkK)

  have hpdvd : (p : ℤ) ∣ (a - 1) := by
    by_contra hnd
    have hcop : IsCoprime ((p : ℤ) ^ m) (a - 1) :=
      (((Nat.prime_iff_prime_int.mp hp).coprime_iff_not_dvd).mpr hnd).pow_left
    obtain ⟨u, v, huv⟩ := hcop

    have hkeq : k = v • ((a - 1) • k) := by
      calc k = (1 : ℤ) • k := (one_zsmul k).symm
        _ = (u * (p : ℤ) ^ m + v * (a - 1)) • k := by rw [huv]
        _ = u • ((p : ℤ) ^ m • k) + v • ((a - 1) • k) := by
            rw [add_zsmul, mul_zsmul, mul_zsmul]
        _ = v • ((a - 1) • k) := by rw [hk0, zsmul_zero, zero_add]
    exact hkF (hkeq ▸ F.zsmul_mem hdiffF v)

  obtain ⟨b, rfl⟩ := hKk x₀ hx₀K
  have hτx₀eq : τ • (b • k) = a • (b • k) := by
    rw [algEquiv_smul_zsmul, ← ha]; exact zsmul_comm k a b

  obtain ⟨d, hd⟩ := hpdvd
  apply hτx₀
  have hkey : (a - 1) • (b • k) = 0 := by
    rw [hd, mul_comm, mul_zsmul, natCast_zsmul, hpx₀, zsmul_zero]
  rw [hτx₀eq]
  calc a • (b • k) = (a - 1) • (b • k) + (1 : ℤ) • (b • k) := by
        rw [← add_zsmul, sub_add_cancel]
    _ = b • k := by rw [hkey, zero_add, one_zsmul]
