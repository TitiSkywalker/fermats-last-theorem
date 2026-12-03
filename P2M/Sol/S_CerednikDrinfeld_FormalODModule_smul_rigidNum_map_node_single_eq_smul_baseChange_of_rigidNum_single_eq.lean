import Mathlib.Algebra.Azumaya.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.TotallySplit
import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
import Definitions.Def_MvFormalGroup_CartierModule
import Definitions.Def_MvFormalGroup_CartierModuleHomothety
import Definitions.Def_MvFormalGroup_CartierModuleWittAction
import Definitions.Def_MvFormalGroup_CartierModuleIntVerschiebung
import Definitions.Def_MvFormalGroup_CartierModuleBaseChange
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneDatum
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlanePoints
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneChartRings
import Definitions.Def_CerednikDrinfeld_DrinfeldQuadruple
import Definitions.Def_CerednikDrinfeld_GradedCartierModuleData
import Definitions.Def_CerednikDrinfeld_GradedCartierNModule
import Definitions.Def_CerednikDrinfeld_CartierModuleModel
import Definitions.Def_CerednikDrinfeld_CartierQuadruple
import Definitions.Def_CerednikDrinfeld_EdgeFamilyConstants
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
namespace P2MW.S_CerednikDrinfeld_FormalODModule_smul_rigidNum_map_node_single_eq_smul_baseChange_of_rigidNum_single_eq

set_option autoImplicit false

open scoped TensorProduct
open LT.LatticeTree CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.FormalOmega MvFormalGroup MvFormalGroup.CartierModule

open scoped PadicInt Padic

namespace RhoCompat

open CerednikDrinfeld CerednikDrinfeld.GradedCartierModuleData MvFormalGroup MvFormalGroup.CartierModule CerednikDrinfeld.SpecialFormal

variable {p : ℕ} [Fact p.Prime]

theorem nVarpi_nMk {B : Type} [CommRing B] {j : Zp2 p →+* B} (D : GradedCartierModuleData p B j)
    (m m' : D.M) : D.nVarpi (D.nMk (m, m')) = D.nMk (D.varpi m, D.varpi m') := rfl

theorem nMap_nVarpi {B B' : Type} [CommRing B] [CommRing B'] {j : Zp2 p →+* B} {j' : Zp2 p →+* B'}
    (D : GradedCartierModuleData p B j) (D' : GradedCartierModuleData p B' j')
    (f : D.M →+ D'.M) (hV : ∀ x, f (D.verschiebung x) = D'.verschiebung (f x))
    (hPi : ∀ x, f (D.varpi x) = D'.varpi (f x)) (z : D.NMod) :
    D.nMap D' f hV hPi (D.nVarpi z) = D'.nVarpi (D.nMap D' f hV hPi z) := by
  obtain ⟨⟨m, m'⟩, rfl⟩ := D.nMk_surjective z
  rw [nVarpi_nMk, nMap_nMk, nMap_nMk, nVarpi_nMk, hPi, hPi]

theorem nMap_comp_apply {B1 B2 B3 : Type} [CommRing B1] [CommRing B2] [CommRing B3]
    {j1 : Zp2 p →+* B1} {j2 : Zp2 p →+* B2} {j3 : Zp2 p →+* B3}
    (D1 : GradedCartierModuleData p B1 j1) (D2 : GradedCartierModuleData p B2 j2)
    (D3 : GradedCartierModuleData p B3 j3)
    (f : D1.M →+ D2.M) (hfV : ∀ x, f (D1.verschiebung x) = D2.verschiebung (f x))
    (hfPi : ∀ x, f (D1.varpi x) = D2.varpi (f x))
    (g : D2.M →+ D3.M) (hgV : ∀ x, g (D2.verschiebung x) = D3.verschiebung (g x))
    (hgPi : ∀ x, g (D2.varpi x) = D3.varpi (g x))
    (hcV : ∀ x, (g.comp f) (D1.verschiebung x) = D3.verschiebung ((g.comp f) x))
    (hcPi : ∀ x, (g.comp f) (D1.varpi x) = D3.varpi ((g.comp f) x)) (z : D1.NMod) :
    D1.nMap D3 (g.comp f) hcV hcPi z = D2.nMap D3 g hgV hgPi (D1.nMap D2 f hfV hfPi z) := by
  obtain ⟨⟨a, b⟩, rfl⟩ := D1.nMk_surjective z
  rw [nMap_nMk, nMap_nMk, nMap_nMk]
  rfl

theorem nMap_congr {B B' : Type} [CommRing B] [CommRing B'] {j : Zp2 p →+* B} {j' : Zp2 p →+* B'}
    (D : GradedCartierModuleData p B j) (D' : GradedCartierModuleData p B' j')
    (f g : D.M →+ D'.M) (hfg : ∀ x, f x = g x) (hV hPi hV' hPi') (z : D.NMod) :
    D.nMap D' f hV hPi z = D.nMap D' g hV' hPi' z := by
  obtain ⟨⟨a, b⟩, rfl⟩ := D.nMk_surjective z
  rw [nMap_nMk, nMap_nMk, hfg, hfg]

theorem comp_compat {M1 M2 M3 : Type} [AddCommGroup M1] [AddCommGroup M2] [AddCommGroup M3]
    (f : M1 →+ M2) (g : M2 →+ M3) (V1 : M1 → M1) (V2 : M2 → M2) (V3 : M3 → M3)
    (hf : ∀ x, f (V1 x) = V2 (f x)) (hg : ∀ x, g (V2 x) = V3 (g x)) :
    ∀ x, (g.comp f) (V1 x) = V3 ((g.comp f) x) := fun x => by
  show g (f (V1 x)) = V3 (g (f x))
  rw [hf, hg]

section bc
variable {R S T : Type} [CommRing R] [CommRing S] [CommRing T] {d : ℕ}

end bc

theorem vec2_map {α β : Type} (f : α → β) (a b : α) (i : Fin 2) : f (![a, b] i) = ![f a, f b] i := by
  fin_cases i <;> rfl

end RhoCompat

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 2000 in
open CerednikDrinfeld.GradedCartierModuleData in
theorem solution
(p : ℕ) [Fact p.Prime] (k : Type) [Field k] [CharP k p] [IsAlgClosed k]
(ι : Zp2 p →+* WittVector p k)
(Φ : FormalODModule p (WittVector p k ⧸ pIdeal p (WittVector p k)))
(hΦ : Φ.IsSpecial ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι))
(hΦ4 : Φ.HasHeight 4)
(h0Φ : Φ.lieZero ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) ≤ LinearMap.ker Φ.lieVarpi)
(hcΦ : IsCompl (Φ.gradedPiece ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) 0) (Φ.gradedPiece ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) 1))
(rΦ : (Fin 2 → ℤ_[p]) →+ (Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ).NMod)
(hrΦ : ∀ (L : (Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ).M →+ (Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ).NMod)
  (hL : (Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ).IsCanonicalLMap L),
  Set.BijOn rΦ Set.univ ((Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ).etaPiece L hL.isCartierLMap.map_verschiebung 0 : Set _))
(g : Matrix.GeneralLinearGroup (Fin 2) ℚ_[p])
(hg : (g : Matrix (Fin 2) (Fin 2) ℚ_[p]) = Matrix.diagonal ![algebraMap ℤ_[p] ℚ_[p] (p : ℤ_[p]), 1])
(X : FormalODModule p (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))) (γ : Fin 2 → CartierModule p X.F)
(hγ : X.IsHomogeneousVBasis (structureMap ι ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k))))) γ)
(hγa : X.HasStructureConstants γ (EdgeFamily.edgeRingConstants p (WittVector p k ⧸ pIdeal p (WittVector p k))))
(hXs : X.IsSpecial (structureMap ι ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))))) (hX4 : X.HasHeight 4)

(f₀ : (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))) →+* (WittVector p k ⧸ pIdeal p (WittVector p k)))
(hf₀ : f₀.comp (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))) = RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))
(hf₀ξ : f₀ (EdgeFamily.edgeRingCharP.ξ p (WittVector p k ⧸ pIdeal p (WittVector p k))) = 0) (hf₀η : f₀ (EdgeFamily.edgeRingCharP.η p (WittVector p k ⧸ pIdeal p (WittVector p k))) = 0)
(m : ℕ) (ρ₀ : Series (WittVector p k ⧸ pIdeal p (WittVector p k)))
(hρ₀ : FormalODModule.IsIsogenyOfHeight Φ (X.map f₀) ρ₀ (4 * m))
(hOD₀ : FormalODModule.IsODHom (Rigidified.Φbar (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))))) (Rigidified.Xbar (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))))) (Rigidified.ρ (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))))))
(hcb : Rigidified.IsGradedSbar ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k))))
(hcΦg : Rigidified.IsGradedPhiS (Φ := Φ) ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k))))
(a : ℕ)
(hN : ∀ i : Fin 2,
    p ^ a • (Rigidified.rigidNum ι hcΦ rΦ (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) hOD₀ (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k))) hcb hcΦg) (Pi.single i 1) =
      p ^ (a + m) • (![((Rigidified.XbarS (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jSbar ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcb).nMk ((baseChange (reduceMap (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) (baseChange (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))) (baseChange f₀ (γ 0)))), 0),
          ((Rigidified.XbarS (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jSbar ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcb).nVarpi (((Rigidified.XbarS (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jSbar ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcb).nMk ((baseChange (reduceMap (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) (baseChange (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))) (baseChange f₀ (γ 1)))), 0))] i))
    (S : Type) [CommRing S] (y₀ : (WittVector p k ⧸ pIdeal p (WittVector p k)) →+* S) {S' : Type} [CommRing S'] (gS : S →+* S')
    (hOD' : FormalODModule.IsODHom (Rigidified.Φbar (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) ((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀)) (Rigidified.Xbar ((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀)) (Rigidified.ρ ((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀)))
    (hcb' : Rigidified.IsGradedSbar ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) ((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀) gS)
    (hcΦg' : Rigidified.IsGradedPhiS (Φ := Φ) ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) :
    ∀ i : Fin 2,
      p ^ a • Rigidified.rigidNum ι hcΦ rΦ (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) ((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀) hOD' gS hcb' hcΦg' (Pi.single i 1) =
        p ^ (a + m) • (![((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀).XbarS gS).toGradedCartierModuleData (Rigidified.jSbar ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcb').nMk (baseChange (reduceMap gS) (baseChange (Ideal.Quotient.mk (pIdeal p S)) (baseChange y₀ (baseChange f₀ (γ 0)))), 0),
            ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀).XbarS gS).toGradedCartierModuleData (Rigidified.jSbar ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcb').nVarpi (((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀).XbarS gS).toGradedCartierModuleData (Rigidified.jSbar ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcb').nMk (baseChange (reduceMap gS) (baseChange (Ideal.Quotient.mk (pIdeal p S)) (baseChange y₀ (baseChange f₀ (γ 1)))), 0))] i) := by
  classical

  let φ : (WittVector p k ⧸ pIdeal p (WittVector p k)) ⧸ pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)) →+* S' ⧸ pIdeal p S' := (reduceMap gS).comp (reduceMap y₀)
  have hring1 : (φ.comp (reduceMap (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k))))).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))) = ((reduceMap gS).comp (Ideal.Quotient.mk (pIdeal p S))).comp y₀ :=
    RingHom.ext fun x => rfl
  have hring2 : (φ.comp (reduceMap (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k))))).comp (residueMap (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) = (reduceMap gS).comp (residueMap (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k))))) :=
    RingHom.ext fun x => by
      obtain ⟨w, rfl⟩ := Ideal.Quotient.mk_surjective x
      rfl
  have hring3 : (φ.comp (reduceMap (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k))))).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))) = ((reduceMap gS).comp (reduceMap y₀)).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))) := by
    rw [Rigidified.reduceMap_id, RingHom.comp_id]

  have hXφ : ((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).XbarS (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).F.map φ = (((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀).XbarS gS).F := by
    show (((X.map f₀).F.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))).map (reduceMap (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k))))).map φ = (((X.map f₀).F.map y₀).map (Ideal.Quotient.mk (pIdeal p S))).map (reduceMap gS)
    simp only [map_map_ringHom]
    rw [← RingHom.comp_assoc, hring1, RingHom.comp_assoc]
  have hΦφ : (Rigidified.PhibarS (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).F.map φ = (Rigidified.PhibarS (Φ := Φ) (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS).F := by
    show ((Φ.F.map (residueMap (Ideal.Quotient.mk (pIdeal p (WittVector p k))))).map (reduceMap (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k))))).map φ = (Φ.F.map (residueMap (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))))).map (reduceMap gS)
    simp only [map_map_ringHom]
    rw [← RingHom.comp_assoc, hring2]

  let BCX : CartierModule p ((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).XbarS (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).F →+ CartierModule p (((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀).XbarS gS).F := baseChangeEq φ hXφ
  let BCΦ : CartierModule p (Rigidified.PhibarS (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).F →+
      CartierModule p (Rigidified.PhibarS (Φ := Φ) (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS).F := baseChangeEq φ hΦφ
  have hXV : ∀ x, BCX ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).XbarS (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jSbar ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcb).verschiebung x) = ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀).XbarS gS).toGradedCartierModuleData (Rigidified.jSbar ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcb').verschiebung (BCX x) := fun x =>
    baseChangeEq_verschiebungInt φ hXφ x
  have hXPi : ∀ x, BCX ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).XbarS (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jSbar ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcb).varpi x) = ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀).XbarS gS).toGradedCartierModuleData (Rigidified.jSbar ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcb').varpi (BCX x) := fun x =>
    baseChangeEq_endAct φ hXφ (φ := ((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).XbarS (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).varpiEnd) (ψ := (((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀).XbarS gS).varpiEnd) (fun i => by
      show MvPowerSeries.map (reduceMap gS) (MvPowerSeries.map (Ideal.Quotient.mk (pIdeal p S)) (MvPowerSeries.map y₀ (MvPowerSeries.map f₀ (X.varpi i)))) =
        MvPowerSeries.map φ (MvPowerSeries.map (reduceMap (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) (MvPowerSeries.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))) (MvPowerSeries.map f₀ (X.varpi i))))
      rw [MvPowerSeries.map_map, MvPowerSeries.map_map, MvPowerSeries.map_map, MvPowerSeries.map_map,
        MvPowerSeries.map_map, MvPowerSeries.map_map, hring1]) x
  have hΦV : ∀ x, BCΦ (((Rigidified.PhibarS (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jPhiS ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcΦg).verschiebung x) = ((Rigidified.PhibarS (Φ := Φ) (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS).toGradedCartierModuleData (Rigidified.jPhiS ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcΦg').verschiebung (BCΦ x) := fun x =>
    baseChangeEq_verschiebungInt φ hΦφ x
  have hΦPi : ∀ x, BCΦ (((Rigidified.PhibarS (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jPhiS ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcΦg).varpi x) = ((Rigidified.PhibarS (Φ := Φ) (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS).toGradedCartierModuleData (Rigidified.jPhiS ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcΦg').varpi (BCΦ x) := fun x =>
    baseChangeEq_endAct φ hΦφ (φ := (Rigidified.PhibarS (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).varpiEnd)
      (ψ := (Rigidified.PhibarS (Φ := Φ) (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS).varpiEnd) (fun i => by
      show MvPowerSeries.map (reduceMap gS) (MvPowerSeries.map (residueMap (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k))))) (Φ.varpi i)) =
        MvPowerSeries.map φ (MvPowerSeries.map (reduceMap (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) (MvPowerSeries.map (residueMap (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) (Φ.varpi i)))
      rw [MvPowerSeries.map_map, MvPowerSeries.map_map, MvPowerSeries.map_map, hring2]) x

  have hρV0 := Rigidified.rhoC_verschiebungInt (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) hOD₀.1 (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))
  have hρPi0 := Rigidified.rhoC_endAct_varpiEnd (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) hOD₀ (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))
  have hρV1 := Rigidified.rhoC_verschiebungInt (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) ((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀) hOD'.1 gS
  have hρPi1 := Rigidified.rhoC_endAct_varpiEnd (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) ((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀) hOD' gS
  have hbV0 := Rigidified.bcPhi_verschiebungInt (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))
  have hbPi0 := Rigidified.bcPhi_endAct_varpiEnd (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))
  have hbV1 := Rigidified.bcPhi_verschiebungInt (Φ := Φ) (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS
  have hbPi1 := Rigidified.bcPhi_endAct_varpiEnd (Φ := Φ) (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS

  have hsq1 : ∀ x, ((BCX).comp (Rigidified.rhoC (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) hOD₀.1 (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k))))) x =
      ((Rigidified.rhoC (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) ((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀) hOD'.1 gS).comp BCΦ) x := fun x => by
    show baseChangeEq φ hXφ (CartierModule.map ((hOD₀.1.map (reduceMap (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k))))).toHom) x) =
      CartierModule.map ((hOD'.1.map (reduceMap gS)).toHom) (baseChangeEq φ hΦφ x)
    exact baseChangeEq_map φ hΦφ hXφ (fun i => by
      show MvPowerSeries.map (reduceMap gS) (MvPowerSeries.map (reduceMap y₀) (MvPowerSeries.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))) (ρ₀ i))) =
        MvPowerSeries.map φ (MvPowerSeries.map (reduceMap (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) (MvPowerSeries.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))) (ρ₀ i)))
      rw [MvPowerSeries.map_map, MvPowerSeries.map_map, MvPowerSeries.map_map, MvPowerSeries.map_map, hring3]) x
  have hsq2 : ∀ u, ((BCΦ).comp (Rigidified.bcPhi (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k))))) u =
      (Rigidified.bcPhi (Φ := Φ) (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) u := fun u => by
    refine MvFormalGroup.CartierModule.ext (funext fun jj => ?_)
    show MvPowerSeries.map φ (MvPowerSeries.map (reduceMap (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) (MvPowerSeries.map (residueMap (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) (u.toPowerSeries jj))) =
      MvPowerSeries.map (reduceMap gS) (MvPowerSeries.map (residueMap (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k))))) (u.toPowerSeries jj))
    rw [MvPowerSeries.map_map, MvPowerSeries.map_map, MvPowerSeries.map_map, hring2]

  have hA : ∀ z, ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).XbarS (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jSbar ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcb).nMap ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀).XbarS gS).toGradedCartierModuleData (Rigidified.jSbar ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcb') BCX hXV hXPi) ((((Rigidified.PhibarS (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jPhiS ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcΦg).nMap (((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).XbarS (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jSbar ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcb) (Rigidified.rhoC (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) hOD₀.1 (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hρV0 hρPi0) z) = (((Rigidified.PhibarS (Φ := Φ) (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS).toGradedCartierModuleData (Rigidified.jPhiS ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcΦg').nMap ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀).XbarS gS).toGradedCartierModuleData (Rigidified.jSbar ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcb') (Rigidified.rhoC (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) ((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀) hOD'.1 gS) hρV1 hρPi1) ((((Rigidified.PhibarS (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jPhiS ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcΦg).nMap ((Rigidified.PhibarS (Φ := Φ) (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS).toGradedCartierModuleData (Rigidified.jPhiS ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcΦg') BCΦ hΦV hΦPi) z) := fun z => by
    rw [← RhoCompat.nMap_comp_apply ((Rigidified.PhibarS (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jPhiS ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcΦg) (((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).XbarS (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jSbar ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcb) ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀).XbarS gS).toGradedCartierModuleData (Rigidified.jSbar ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcb') (Rigidified.rhoC (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) hOD₀.1 (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hρV0 hρPi0 BCX hXV hXPi
        (RhoCompat.comp_compat (Rigidified.rhoC (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) hOD₀.1 (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) BCX _ _ _ hρV0 hXV) (RhoCompat.comp_compat (Rigidified.rhoC (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) hOD₀.1 (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) BCX _ _ _ hρPi0 hXPi) z,
      ← RhoCompat.nMap_comp_apply ((Rigidified.PhibarS (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jPhiS ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcΦg) ((Rigidified.PhibarS (Φ := Φ) (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS).toGradedCartierModuleData (Rigidified.jPhiS ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcΦg') ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀).XbarS gS).toGradedCartierModuleData (Rigidified.jSbar ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcb') BCΦ hΦV hΦPi (Rigidified.rhoC (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) ((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀) hOD'.1 gS) hρV1 hρPi1
        (RhoCompat.comp_compat BCΦ (Rigidified.rhoC (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) ((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀) hOD'.1 gS) _ _ _ hΦV hρV1) (RhoCompat.comp_compat BCΦ (Rigidified.rhoC (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) ((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀) hOD'.1 gS) _ _ _ hΦPi hρPi1) z]
    exact RhoCompat.nMap_congr ((Rigidified.PhibarS (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jPhiS ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcΦg) ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀).XbarS gS).toGradedCartierModuleData (Rigidified.jSbar ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcb') _ _ hsq1 _ _ _ _ z
  have hB : ∀ u, (((Rigidified.PhibarS (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jPhiS ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcΦg).nMap ((Rigidified.PhibarS (Φ := Φ) (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS).toGradedCartierModuleData (Rigidified.jPhiS ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcΦg') BCΦ hΦV hΦPi) (((Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ).nMap ((Rigidified.PhibarS (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jPhiS ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcΦg) (Rigidified.bcPhi (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hbV0 hbPi0) u) = ((Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ).nMap ((Rigidified.PhibarS (Φ := Φ) (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS).toGradedCartierModuleData (Rigidified.jPhiS ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcΦg') (Rigidified.bcPhi (Φ := Φ) (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hbV1 hbPi1) u := fun u => by
    rw [← RhoCompat.nMap_comp_apply (Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ) ((Rigidified.PhibarS (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jPhiS ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcΦg) ((Rigidified.PhibarS (Φ := Φ) (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS).toGradedCartierModuleData (Rigidified.jPhiS ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcΦg') (Rigidified.bcPhi (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hbV0 hbPi0 BCΦ hΦV hΦPi
        (RhoCompat.comp_compat (Rigidified.bcPhi (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) BCΦ _ _ _ hbV0 hΦV) (RhoCompat.comp_compat (Rigidified.bcPhi (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) BCΦ _ _ _ hbPi0 hΦPi) u]
    exact RhoCompat.nMap_congr (Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ) ((Rigidified.PhibarS (Φ := Φ) (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS).toGradedCartierModuleData (Rigidified.jPhiS ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcΦg') _ _ hsq2 _ _ _ _ u
  have hkey : ∀ w, Rigidified.rigidNum ι hcΦ rΦ (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) ((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀) hOD' gS hcb' hcΦg' w =
      ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).XbarS (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jSbar ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcb).nMap ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀).XbarS gS).toGradedCartierModuleData (Rigidified.jSbar ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcb') BCX hXV hXPi) (Rigidified.rigidNum ι hcΦ rΦ (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) hOD₀ (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k))) hcb hcΦg w) := by
    intro w
    show (((Rigidified.PhibarS (Φ := Φ) (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS).toGradedCartierModuleData (Rigidified.jPhiS ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcΦg').nMap ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀).XbarS gS).toGradedCartierModuleData (Rigidified.jSbar ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcb') (Rigidified.rhoC (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) ((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀) hOD'.1 gS) hρV1 hρPi1) (((Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ).nMap ((Rigidified.PhibarS (Φ := Φ) (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS).toGradedCartierModuleData (Rigidified.jPhiS ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcΦg') (Rigidified.bcPhi (Φ := Φ) (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hbV1 hbPi1) (rΦ w)) = ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).XbarS (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jSbar ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcb).nMap ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀).XbarS gS).toGradedCartierModuleData (Rigidified.jSbar ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcb') BCX hXV hXPi) ((((Rigidified.PhibarS (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jPhiS ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcΦg).nMap (((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).XbarS (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jSbar ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcb) (Rigidified.rhoC (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) hOD₀.1 (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hρV0 hρPi0) (((Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ).nMap ((Rigidified.PhibarS (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jPhiS ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcΦg) (Rigidified.bcPhi (Φ := Φ) (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hbV0 hbPi0) (rΦ w)))
    rw [hA, hB]

  have hvec : ∀ j : Fin 2, BCX (baseChange (reduceMap (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) (baseChange (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))) (baseChange f₀ (γ j)))) =
      baseChange (reduceMap gS) (baseChange (Ideal.Quotient.mk (pIdeal p S)) (baseChange y₀ (baseChange f₀ (γ j)))) := by
    intro j
    refine MvFormalGroup.CartierModule.ext (funext fun jj => ?_)
    show MvPowerSeries.map φ (MvPowerSeries.map (reduceMap (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) (MvPowerSeries.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))) (MvPowerSeries.map f₀ ((γ j).toPowerSeries jj)))) =
      MvPowerSeries.map (reduceMap gS) (MvPowerSeries.map (Ideal.Quotient.mk (pIdeal p S)) (MvPowerSeries.map y₀ (MvPowerSeries.map f₀ ((γ j).toPowerSeries jj))))
    rw [MvPowerSeries.map_map, MvPowerSeries.map_map, MvPowerSeries.map_map, MvPowerSeries.map_map,
      MvPowerSeries.map_map, MvPowerSeries.map_map, hring1]
  have hN0 : ∀ x, (((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).XbarS (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jSbar ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcb).nMap ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀).XbarS gS).toGradedCartierModuleData (Rigidified.jSbar ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcb') BCX hXV hXPi ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).XbarS (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jSbar ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcb).nMk (x, 0)) = ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀).XbarS gS).toGradedCartierModuleData (Rigidified.jSbar ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcb').nMk (BCX x, 0) := fun x => by
    rw [nMap_nMk, map_zero]
    try rfl

  intro i
  have key := congrArg ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).XbarS (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jSbar ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcb).nMap ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀).XbarS gS).toGradedCartierModuleData (Rigidified.jSbar ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcb') BCX hXV hXPi) (hN i)
  rw [map_nsmul, map_nsmul, ← hkey, RhoCompat.vec2_map ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).XbarS (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jSbar ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcb).nMap ((((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map y₀).XbarS gS).toGradedCartierModuleData (Rigidified.jSbar ι (y₀.comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) gS) hcb') BCX hXV hXPi),
    RhoCompat.nMap_nVarpi, hN0, hN0, hvec, hvec] at key
  exact key
