import Definitions.Def_CerednikDrinfeld_QMModuli
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Definitions.Def_AlgebraicGeometry_FormalGroupAlongSection
import Definitions.Def_CerednikDrinfeld_ShimuraCurve
import Definitions.Def_JacJ1Iface
import Definitions.Def_MvFormalGroup_NegV2
import Definitions.Def_GoodReductionJacobian_BareDeformation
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
namespace P2MW.S_GoodReductionJacobian_BareDeformation_nsmulPt_eq_one_of_mul_inv_one_pushPt_comp

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian QuaternionAlgebra CerednikDrinfeld CerednikDrinfeld.QM CerednikDrinfeld.SpecialFormal IsLocalRing

open scoped Quaternion TensorProduct NumberField

universe u

namespace E162LVd3

variable {R : Type u} [CommRing R] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)}

theorem nsmulPt_eq_pow (L : RelativeGroupLaw R f) {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R))
    (n : ℕ) (P : SchemeHomOver t f) :
    letI := L.pointGroup t
    nsmulPt L t n P = P ^ n := by
  letI := L.pointGroup t
  induction n with
  | zero => rw [pow_zero]; rfl
  | succ n ih =>
    rw [pow_succ, ← ih]; rfl

theorem map_nsmulPt_of_map_mul {R' : Type u} [CommRing R'] {A' : Scheme.{u}}
    {f' : A' ⟶ Spec (CommRingCat.of R')}
    (L : RelativeGroupLaw R f) (L' : RelativeGroupLaw R' f')
    {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) {T' : Scheme.{u}} (t' : T' ⟶ Spec (CommRingCat.of R'))
    (σ : SchemeHomOver t f → SchemeHomOver t' f')
    (hσ : ∀ P Q, σ (L.mul t P Q) = L'.mul t' (σ P) (σ Q)) (n : ℕ) (P : SchemeHomOver t f) :
    σ (nsmulPt L t n P) = nsmulPt L' t' n (σ P) ∧ σ (L.one t) = L'.one t' := by
  letI := L.pointGroup t
  letI := L'.pointGroup t'
  let σ' : SchemeHomOver t f →* SchemeHomOver t' f' := MonoidHom.mk' σ hσ
  refine ⟨?_, ?_⟩
  · rw [nsmulPt_eq_pow, nsmulPt_eq_pow]
    exact map_pow σ' P n
  · exact map_one σ'

end E162LVd3

open E162LVd3 in
theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ}
    (B B₀ : Type) [CommRing B] [CommRing B₀] [Algebra B B₀]
    (E₀ : FakeEllipticCurve Λ N B₀) (D : BareDeformation E₀.f E₀.L B)
    {ι : Type} (φ : ι → (D.A ⟶ D.A)) (hφ : ∀ i, φ i ≫ D.f = D.f)
    (hφ_hom : ∀ (i : ι) {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of B)) (P Q : SchemeHomOver t D.f),
      pushPt (φ i) (hφ i) (D.L.mul t P Q) = D.L.mul t (pushPt (φ i) (hφ i) P) (pushPt (φ i) (hφ i) Q)) :
    (∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of B)) (P Q : SchemeHomOver t D.f),
        nsmulPt D.L t N P = D.L.one t → nsmulPt D.L t N Q = D.L.one t →
          nsmulPt D.L t N (D.L.mul t P Q) = D.L.one t ∧ nsmulPt D.L t N (D.L.inv t P) = D.L.one t) ∧
    (∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of B)), nsmulPt D.L t N (D.L.one t) = D.L.one t) ∧
    (∀ (i : ι) {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of B)) (P : SchemeHomOver t D.f),
        nsmulPt D.L t N P = D.L.one t → nsmulPt D.L t N (pushPt (φ i) (hφ i) P) = D.L.one t) ∧
    (∀ {T : Scheme.{0}} (t' : T ⟶ Spec (CommRingCat.of B₀)) (P : SchemeHomOver t' E₀.f),
        FactorsThrough E₀.lev P →
          nsmulPt D.L (t' ≫ Spec.map (CommRingCat.ofHom (algebraMap B B₀))) N
              ⟨P.1 ≫ D.g, by rw [Category.assoc, D.cart.w, ← Category.assoc, P.2]⟩
            = D.L.one (t' ≫ Spec.map (CommRingCat.ofHom (algebraMap B B₀)))) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro T t P Q hP hQ
    letI := D.L.pointGroup t
    rw [nsmulPt_eq_pow] at hP hQ
    change P ^ N = 1 at hP
    change Q ^ N = 1 at hQ
    have hc : Commute P Q := D.comm t P Q
    refine ⟨?_, ?_⟩
    · rw [nsmulPt_eq_pow]
      show (P * Q) ^ N = 1
      rw [hc.mul_pow, hP, hQ, one_mul]
    · rw [nsmulPt_eq_pow]
      show (P⁻¹) ^ N = 1
      rw [inv_pow, hP, inv_one]
  · intro T t
    letI := D.L.pointGroup t
    rw [nsmulPt_eq_pow]
    exact one_pow N
  · intro i T t P hP
    have h := (map_nsmulPt_of_map_mul D.L D.L t t (pushPt (φ i) (hφ i)) (hφ_hom i t) N P)
    rw [← h.1, hP, h.2]
  · intro T t' P hP
    have hσ := map_nsmulPt_of_map_mul E₀.L D.L t' (t' ≫ Spec.map (CommRingCat.ofHom (algebraMap B B₀)))
      (fun P => ⟨P.1 ≫ D.g, by rw [Category.assoc, D.cart.w, ← Category.assoc, P.2]⟩)
      (fun P Q => Subtype.ext (D.hom t' P Q)) N P
    rw [← hσ.1, E₀.lev_torsion t' P hP, hσ.2]
