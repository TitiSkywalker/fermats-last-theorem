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
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Definitions.Def_CerednikDrinfeld_GradedCartierNModule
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
import Definitions.Def_MvFormalGroup_CartierModuleIntVerschiebung
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneDatum
import Definitions.Def_CerednikDrinfeld_DrinfeldQuadruple
import Definitions.Def_CerednikDrinfeld_CartierModuleModel
import Definitions.Def_CerednikDrinfeld_CartierQuadruple
namespace P2MW.S_CerednikDrinfeld_SpecialFormal_Rigidified_exists_forall_stalkMap_tmul_eq_mk_of_tangent_germ

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.FormalOmega

open scoped PadicInt Padic

namespace StalkPi

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.GradedCartierModuleData MvFormalGroup MvFormalGroup.CartierModule

section Datum

variable {p : ℕ} [Fact p.Prime] {B : Type} [CommRing B] {j : Zp2 p →+* B}

end Datum

section Tangent

variable {p : ℕ} [Fact p.Prime]

theorem tangent_eq_of_mkQ_eq {S : Type} [CommRing S] (X : FormalODModule p S) (jS : Zp2 p →+* S)
    (hc : IsCompl (X.gradedPiece jS 0) (X.gradedPiece jS 1)) (m m' : CartierModule p X.F)
    (h : (X.toGradedCartierModuleData jS hc).vRange.mkQ m = (X.toGradedCartierModuleData jS hc).vRange.mkQ m') :
    tangent m = tangent m' := by
  rw [Submodule.mkQ_apply, Submodule.mkQ_apply, Submodule.Quotient.eq] at h
  obtain ⟨y, hy⟩ := ((X.toGradedCartierModuleData jS hc).mem_vRange_iff _).mp h
  have hy' : verschiebungInt y = m - m' := hy
  have : tangent (m - m') = 0 := by
    rw [← hy']
    exact tangent_verschiebungInt y
  rwa [map_sub, sub_eq_zero] at this

end Tangent

section Loc

end Loc

end StalkPi

namespace StalkCont

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.GradedCartierModuleData MvFormalGroup MvFormalGroup.CartierModule

theorem awayToLoc_algebraMap {B : Type} [CommRing B] (y : PrimeSpectrum B) (f₀ : B) (hf₀ : f₀ ∉ y.asIdeal) (b : B) :
    Rigidified.awayToLoc y f₀ hf₀ (algebraMap B (Rigidified.Baway f₀) b) = Rigidified.locHom y b := by
  unfold Rigidified.awayToLoc
  exact IsLocalization.Away.lift_eq f₀ _ b

theorem not_mem_of_mul_not_mem_left {B : Type} [CommRing B] {y : PrimeSpectrum B} {a b : B}
    (h : a * b ∉ y.asIdeal) : a ∉ y.asIdeal := fun ha => h (y.asIdeal.mul_mem_right b ha)

theorem not_mem_of_mul_not_mem_right {B : Type} [CommRing B] {y : PrimeSpectrum B} {a b : B}
    (h : a * b ∉ y.asIdeal) : b ∉ y.asIdeal := fun hb => h (y.asIdeal.mul_mem_left a hb)

theorem cont_core {B : Type} [CommRing B] (x : PrimeSpectrum B) (P : Submodule B (Fin 2 → B))
    (f₀ : B) (hf₀ : f₀ ∉ x.asIdeal) (τ : Fin 2 → Rigidified.Baway f₀)
    (sx : ↥P) (bx : x.asIdeal.primeCompl)
    (hsx : ∀ i, Rigidified.locHom x ((sx : Fin 2 → B) i) =
      Rigidified.locHom x (bx : B) * Rigidified.awayToLoc x f₀ hf₀ (τ i)) :
    ∃ (f : B) (s : ↥P), f ∉ x.asIdeal ∧ (∀ y : PrimeSpectrum B, f ∉ y.asIdeal → f₀ ∉ y.asIdeal) ∧
      ∀ (y : PrimeSpectrum B) (hy : f ∉ y.asIdeal) (hf₀y : f₀ ∉ y.asIdeal) (sy : ↥P)
        (by_ : y.asIdeal.primeCompl),
        (∀ i, Rigidified.locHom y ((sy : Fin 2 → B) i) =
          Rigidified.locHom y (by_ : B) * Rigidified.awayToLoc y f₀ hf₀y (τ i)) →
        LocalizedModule.mk sy by_ = LocalizedModule.mk s ⟨f, hy⟩ := by

  obtain ⟨⟨a₀, d₀⟩, h₀⟩ := IsLocalization.surj (Submonoid.powers f₀) (τ 0)
  obtain ⟨⟨a₁, d₁⟩, h₁⟩ := IsLocalization.surj (Submonoid.powers f₀) (τ 1)
  obtain ⟨n₀, hn₀⟩ := (Submonoid.mem_powers_iff _ _).mp d₀.2
  obtain ⟨n₁, hn₁⟩ := (Submonoid.mem_powers_iff _ _).mp d₁.2
  have hd : ∀ y : PrimeSpectrum B, f₀ ∉ y.asIdeal → (d₀ : B) * (d₁ : B) ∉ y.asIdeal := by
    intro y hy hdy
    rw [← hn₀, ← hn₁, ← pow_add] at hdy
    exact hy (y.isPrime.mem_of_pow_mem _ hdy)

  have hτ0 : ∀ (y : PrimeSpectrum B) (hf₀y : f₀ ∉ y.asIdeal),
      Rigidified.awayToLoc y f₀ hf₀y (τ 0) * Rigidified.locHom y ((d₀ : B) * (d₁ : B)) =
        Rigidified.locHom y (a₀ * (d₁ : B)) := by
    intro y hf₀y
    have := congrArg (Rigidified.awayToLoc y f₀ hf₀y) h₀
    rw [map_mul, awayToLoc_algebraMap, awayToLoc_algebraMap] at this
    rw [map_mul, map_mul, ← mul_assoc, this]
  have hτ1 : ∀ (y : PrimeSpectrum B) (hf₀y : f₀ ∉ y.asIdeal),
      Rigidified.awayToLoc y f₀ hf₀y (τ 1) * Rigidified.locHom y ((d₀ : B) * (d₁ : B)) =
        Rigidified.locHom y (a₁ * (d₀ : B)) := by
    intro y hf₀y
    have := congrArg (Rigidified.awayToLoc y f₀ hf₀y) h₁
    rw [map_mul, awayToLoc_algebraMap, awayToLoc_algebraMap] at this
    rw [map_mul, map_mul, mul_comm (Rigidified.locHom y (d₀ : B)), ← mul_assoc, this]

  have germ : ∀ (y : PrimeSpectrum B) (hf₀y : f₀ ∉ y.asIdeal) (sy : ↥P) (by_ : y.asIdeal.primeCompl),
      (∀ i, Rigidified.locHom y ((sy : Fin 2 → B) i) =
        Rigidified.locHom y (by_ : B) * Rigidified.awayToLoc y f₀ hf₀y (τ i)) →
      ∃ e : y.asIdeal.primeCompl,
        (e : B) * ((sy : Fin 2 → B) 0 * ((d₀ : B) * (d₁ : B))) = (e : B) * ((by_ : B) * (a₀ * (d₁ : B))) ∧
        (e : B) * ((sy : Fin 2 → B) 1 * ((d₀ : B) * (d₁ : B))) = (e : B) * ((by_ : B) * (a₁ * (d₀ : B))) := by
    intro y hf₀y sy by_ hsy
    have k0 : Rigidified.locHom y ((sy : Fin 2 → B) 0 * ((d₀ : B) * (d₁ : B))) =
        Rigidified.locHom y ((by_ : B) * (a₀ * (d₁ : B))) := by
      rw [map_mul, hsy 0, mul_assoc, hτ0 y hf₀y, ← map_mul]
    have k1 : Rigidified.locHom y ((sy : Fin 2 → B) 1 * ((d₀ : B) * (d₁ : B))) =
        Rigidified.locHom y ((by_ : B) * (a₁ * (d₀ : B))) := by
      rw [map_mul, hsy 1, mul_assoc, hτ1 y hf₀y, ← map_mul]
    obtain ⟨e₀, he₀⟩ := (IsLocalization.eq_iff_exists y.asIdeal.primeCompl (Localization.AtPrime y.asIdeal)).mp k0
    obtain ⟨e₁, he₁⟩ := (IsLocalization.eq_iff_exists y.asIdeal.primeCompl (Localization.AtPrime y.asIdeal)).mp k1
    refine ⟨e₀ * e₁, ?_, ?_⟩
    · simp only [Submonoid.coe_mul]; linear_combination (e₁ : B) * he₀
    · simp only [Submonoid.coe_mul]; linear_combination (e₀ : B) * he₁

  obtain ⟨c, hc0, hc1⟩ := germ x hf₀ sx bx hsx
  refine ⟨f₀ * ((bx : B) * (c : B)), (f₀ * (c : B)) • sx, ?_, fun y hy => not_mem_of_mul_not_mem_left hy, ?_⟩
  · intro hmem
    rcases x.isPrime.mem_or_mem hmem with h | h
    · exact hf₀ h
    rcases x.isPrime.mem_or_mem h with h | h
    · exact bx.2 h
    · exact c.2 h
  intro y hy hf₀y sy by_ hsy
  have hbx : (bx : B) ∉ y.asIdeal := not_mem_of_mul_not_mem_left (not_mem_of_mul_not_mem_right hy)
  have hcy : (c : B) ∉ y.asIdeal := not_mem_of_mul_not_mem_right (not_mem_of_mul_not_mem_right hy)
  obtain ⟨e, he0, he1⟩ := germ y hf₀y sy by_ hsy
  rw [LocalizedModule.mk_eq]
  refine ⟨e * ⟨(d₀ : B) * (d₁ : B), hd y hf₀y⟩ * ⟨(c : B), hcy⟩, ?_⟩
  apply Subtype.ext
  funext i
  change ((e : B) * ((d₀ : B) * (d₁ : B)) * (c : B)) * ((f₀ * ((bx : B) * (c : B))) * (sy : Fin 2 → B) i) =
    ((e : B) * ((d₀ : B) * (d₁ : B)) * (c : B)) * ((by_ : B) * ((f₀ * (c : B)) * (sx : Fin 2 → B) i))
  fin_cases i
  · simp only [Fin.zero_eta]
    linear_combination (f₀ * (bx : B) * (c : B) * (c : B)) * he0 - (f₀ * (by_ : B) * (e : B) * (c : B)) * hc0
  · simp only [Fin.mk_one]
    linear_combination (f₀ * (bx : B) * (c : B) * (c : B)) * he1 - (f₀ * (by_ : B) * (e : B) * (c : B)) * hc1

end StalkCont

theorem solution
    (p : ℕ) [Fact p.Prime] {O : Type} [CommRing O] (ι : Zp2 p →+* O)
    (Φ : FormalODModule p (O ⧸ pIdeal p O))
    (hΦ : Φ.IsSpecial (Rigidified.jbar ι)) (hΦ4 : Φ.HasHeight 4)
    (hcΦ : IsCompl (Φ.gradedPiece (Rigidified.jbar ι) 0) (Φ.gradedPiece (Rigidified.jbar ι) 1))
    (rΦ : (Fin 2 → ℤ_[p]) →+ (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).NMod)
    (hLΦ : ∃ L : (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).M →+
        (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).NMod,
      (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).IsCanonicalLMap L)
    (hrΦ : ∀ (L : (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).M →+
        (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).NMod)
      (hL : (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).IsCanonicalLMap L),
      Set.BijOn rΦ Set.univ
        ((Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).etaPiece L
          hL.isCartierLMap.map_verschiebung 0 : Set _))
    {B : Type} [CommRing B] [IsNoetherianRing B] [Algebra ℤ_[p] B] (ψ : O →+* B)
    (hB : IsNilpotent (p : B))
    (t : Rigidified p Φ B) (ht : t.IsAdmissible ι ψ)
    (N₀ N₁ : PrimeSpectrum B → Submodule ℤ_[p] (Fin 2 → ℚ_[p]))
    (hN₀ : ∀ (x : PrimeSpectrum B) (v : Fin 2 → ℚ_[p]), v ∈ N₀ x ↔
          ∃ (f : B) (_ : f ∉ x.asIdeal) (hc : t.IsGradedS ι ψ (Rigidified.awayHom f))
            (hcb : t.IsGradedSbar ι ψ (Rigidified.awayHom f)) (hcΦf : Rigidified.IsGradedPhiS (Φ := Φ) ι ψ (Rigidified.awayHom f))
            (L : _) (hL : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData _ hc).IsCanonicalLMap L),
            ∃ z, t.IsEtaSection ι hcΦ rΦ ψ ht.2.2.1 (Rigidified.awayHom f) hc hcb hcΦf L hL 0 z v)
    (hN₁ : ∀ (x : PrimeSpectrum B) (v : Fin 2 → ℚ_[p]), v ∈ N₁ x ↔
          ∃ (f : B) (_ : f ∉ x.asIdeal) (hc : t.IsGradedS ι ψ (Rigidified.awayHom f))
            (hcb : t.IsGradedSbar ι ψ (Rigidified.awayHom f)) (hcΦf : Rigidified.IsGradedPhiS (Φ := Φ) ι ψ (Rigidified.awayHom f))
            (L : _) (hL : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData _ hc).IsCanonicalLMap L),
            ∃ z, t.IsEtaSection ι hcΦ rΦ ψ ht.2.2.1 (Rigidified.awayHom f) hc hcb hcΦf L hL 1 z v)
    (hfull₀ : ∀ x, LT.LatticeTree.IsFullLattice (N₀ x)) (hfull₁ : ∀ x, LT.LatticeTree.IsFullLattice (N₁ x))
    (hle : ∀ x, N₀ x ≤ N₁ x) (hsmul : ∀ x, ∀ v ∈ N₁ x, algebraMap ℤ_[p] ℚ_[p] (p : ℤ_[p]) • v ∈ N₀ x)
    (Pi₀ : ↥(t.X.lieZero (structureMap ι ψ)) →ₗ[B] ↥(t.X.lieOne (structureMap ι ψ))) (Pi₁ : ↥(t.X.lieOne (structureMap ι ψ)) →ₗ[B] ↥(t.X.lieZero (structureMap ι ψ)))
    (hPi₀ : ∀ s : ↥(t.X.lieZero (structureMap ι ψ)), ((Pi₀ s : ↥(t.X.lieOne (structureMap ι ψ))) : t.X.Lie) = t.X.lieVarpi (s : t.X.Lie))
    (hPi₁ : ∀ s : ↥(t.X.lieOne (structureMap ι ψ)), ((Pi₁ s : ↥(t.X.lieZero (structureMap ι ψ))) : t.X.Lie) = t.X.lieVarpi (s : t.X.Lie))
    (u₀ : ∀ x : PrimeSpectrum B,
          FormalOmega.latticeBaseChange ℤ_[p] ℚ_[p] (FormalOmega.locRing B x) ⟨N₀ x, hfull₀ x⟩ →ₗ[FormalOmega.locRing B x]
            FormalOmega.stalk B x ↥(t.X.lieZero (structureMap ι ψ)))
    (u₁ : ∀ x : PrimeSpectrum B,
          FormalOmega.latticeBaseChange ℤ_[p] ℚ_[p] (FormalOmega.locRing B x) ⟨N₁ x, hfull₁ x⟩ →ₗ[FormalOmega.locRing B x]
            FormalOmega.stalk B x ↥(t.X.lieOne (structureMap ι ψ)))
    (hg₀ :
      (∀ (x : PrimeSpectrum B) (v : Fin 2 → ℚ_[p]) (hv : v ∈ N₀ x) (f : B) (hf : f ∉ x.asIdeal)
          (hc : t.IsGradedS ι ψ (Rigidified.awayHom f)) (hcb : t.IsGradedSbar ι ψ (Rigidified.awayHom f))
          (hcΦf : Rigidified.IsGradedPhiS (Φ := Φ) ι ψ (Rigidified.awayHom f))
          (L : _) (hL : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData _ hc).IsCanonicalLMap L)
          (z : _) (hz : t.IsEtaSection ι hcΦ rΦ ψ ht.2.2.1 (Rigidified.awayHom f) hc hcb hcΦf L hL 0 z v),
        ∃ (m : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData _ hc).M) (s : ↥(t.X.lieZero (structureMap ι ψ)))
          (b : x.asIdeal.primeCompl),
          ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData _ hc).vRange.mkQ m =
            ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData _ hc).u L
              hL.isCartierLMap.map_verschiebung ⟨z, (AddSubgroup.mem_inf.mp hz.1).1⟩ ∧
          u₀ x ((1 : FormalOmega.locRing B x) ⊗ₜ[ℤ_[p]] (⟨v, hv⟩ : ↥(N₀ x))) = LocalizedModule.mk s b ∧
          ∀ i, Rigidified.locHom x ((s : t.X.Lie) i) =
            Rigidified.locHom x (b : B) * Rigidified.awayToLoc x f hf (MvFormalGroup.CartierModule.tangent m i)))
    (hg₁ :
      (∀ (x : PrimeSpectrum B) (v : Fin 2 → ℚ_[p]) (hv : v ∈ N₁ x) (f : B) (hf : f ∉ x.asIdeal)
          (hc : t.IsGradedS ι ψ (Rigidified.awayHom f)) (hcb : t.IsGradedSbar ι ψ (Rigidified.awayHom f))
          (hcΦf : Rigidified.IsGradedPhiS (Φ := Φ) ι ψ (Rigidified.awayHom f))
          (L : _) (hL : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData _ hc).IsCanonicalLMap L)
          (z : _) (hz : t.IsEtaSection ι hcΦ rΦ ψ ht.2.2.1 (Rigidified.awayHom f) hc hcb hcΦf L hL 1 z v),
        ∃ (m : ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData _ hc).M) (s : ↥(t.X.lieOne (structureMap ι ψ)))
          (b : x.asIdeal.primeCompl),
          ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData _ hc).vRange.mkQ m =
            ((t.XS (Rigidified.awayHom f)).toGradedCartierModuleData _ hc).u L
              hL.isCartierLMap.map_verschiebung ⟨z, (AddSubgroup.mem_inf.mp hz.1).1⟩ ∧
          u₁ x ((1 : FormalOmega.locRing B x) ⊗ₜ[ℤ_[p]] (⟨v, hv⟩ : ↥(N₁ x))) = LocalizedModule.mk s b ∧
          ∀ i, Rigidified.locHom x ((s : t.X.Lie) i) =
            Rigidified.locHom x (b : B) * Rigidified.awayToLoc x f hf (MvFormalGroup.CartierModule.tangent m i))) :
    (∀ (x : PrimeSpectrum B) (v : Fin 2 → ℚ_[p]), v ∈ N₀ x →
          ∃ (f : B) (s : ↥(t.X.lieZero (structureMap ι ψ))), f ∉ x.asIdeal ∧ ∀ (y : PrimeSpectrum B) (hy : f ∉ y.asIdeal),
            ∃ hv : v ∈ N₀ y, u₀ y ((1 : FormalOmega.locRing B y) ⊗ₜ[ℤ_[p]] (⟨v, hv⟩ : ↥(N₀ y))) = LocalizedModule.mk s ⟨f, hy⟩) ∧
      (∀ (x : PrimeSpectrum B) (v : Fin 2 → ℚ_[p]), v ∈ N₁ x →
          ∃ (f : B) (s : ↥(t.X.lieOne (structureMap ι ψ))), f ∉ x.asIdeal ∧ ∀ (y : PrimeSpectrum B) (hy : f ∉ y.asIdeal),
            ∃ hv : v ∈ N₁ y, u₁ y ((1 : FormalOmega.locRing B y) ⊗ₜ[ℤ_[p]] (⟨v, hv⟩ : ↥(N₁ y))) = LocalizedModule.mk s ⟨f, hy⟩) := by
  refine ⟨fun x v hv => ?_, fun x v hv => ?_⟩
  · obtain ⟨f₀, hf₀, hc, hcb, hcΦf, L, hL, z, hz⟩ := (hN₀ x v).mp hv
    obtain ⟨mx, sx, bx, hmx, hux, hsx⟩ := hg₀ x v hv f₀ hf₀ hc hcb hcΦf L hL z hz
    obtain ⟨f, s, hfx, hf₀_of, H⟩ :=
      StalkCont.cont_core x _ f₀ hf₀ (MvFormalGroup.CartierModule.tangent mx) sx bx hsx
    refine ⟨f, s, hfx, fun y hy => ?_⟩
    have hf₀y := hf₀_of y hy
    have hvy : v ∈ N₀ y := (hN₀ y v).mpr ⟨f₀, hf₀y, hc, hcb, hcΦf, L, hL, z, hz⟩
    refine ⟨hvy, ?_⟩
    obtain ⟨my, sy, by_, hmy, huy, hsy⟩ := hg₀ y v hvy f₀ hf₀y hc hcb hcΦf L hL z hz
    rw [huy]
    have htan : MvFormalGroup.CartierModule.tangent my = MvFormalGroup.CartierModule.tangent mx :=
      StalkPi.tangent_eq_of_mkQ_eq (t.XS (Rigidified.awayHom f₀)) (Rigidified.jS ι ψ (Rigidified.awayHom f₀)) hc
        my mx (hmy.trans hmx.symm)
    exact H y hy hf₀y sy by_ (fun i => by rw [← htan]; exact hsy i)
  · obtain ⟨f₀, hf₀, hc, hcb, hcΦf, L, hL, z, hz⟩ := (hN₁ x v).mp hv
    obtain ⟨mx, sx, bx, hmx, hux, hsx⟩ := hg₁ x v hv f₀ hf₀ hc hcb hcΦf L hL z hz
    obtain ⟨f, s, hfx, hf₀_of, H⟩ :=
      StalkCont.cont_core x _ f₀ hf₀ (MvFormalGroup.CartierModule.tangent mx) sx bx hsx
    refine ⟨f, s, hfx, fun y hy => ?_⟩
    have hf₀y := hf₀_of y hy
    have hvy : v ∈ N₁ y := (hN₁ y v).mpr ⟨f₀, hf₀y, hc, hcb, hcΦf, L, hL, z, hz⟩
    refine ⟨hvy, ?_⟩
    obtain ⟨my, sy, by_, hmy, huy, hsy⟩ := hg₁ y v hvy f₀ hf₀y hc hcb hcΦf L hL z hz
    rw [huy]
    have htan : MvFormalGroup.CartierModule.tangent my = MvFormalGroup.CartierModule.tangent mx :=
      StalkPi.tangent_eq_of_mkQ_eq (t.XS (Rigidified.awayHom f₀)) (Rigidified.jS ι ψ (Rigidified.awayHom f₀)) hc
        my mx (hmy.trans hmx.symm)
    exact H y hy hf₀y sy by_ (fun i => by rw [← htan]; exact hsy i)
