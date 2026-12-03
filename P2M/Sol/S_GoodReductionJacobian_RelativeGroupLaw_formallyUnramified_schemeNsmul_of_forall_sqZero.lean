import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.AlgebraicGeometry.Morphisms.FormallyUnramified
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_GoodReductionJacobian_RelativeGroupLawKernel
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
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_formallyUnramified_schemeNsmul_of_forall_sqZero

open CategoryTheory AlgebraicGeometry NeronModelInfra GoodReductionJacobian

universe u

theorem solution
    {R : Type u} [CommRing R] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)}
    (G : RelativeGroupLaw R f)
    (hcomm : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x y : SchemeHomOver t f),
      G.mul t x y = G.mul t y x)
    (n : ℕ)
    (hTF : ∀ (R' S' : CommRingCat.{u}) (φ : R' ⟶ S'), Function.Surjective φ →
      RingHom.ker φ.hom ^ 2 = ⊥ →
      ∀ (t : Spec R' ⟶ Spec (CommRingCat.of R)) (k : SchemeHomOver t f),
        schemeHomOverComp (Spec.map φ) rfl k = G.one (Spec.map φ ≫ t) →
        G.nsmul t n k = G.one t → k = G.one t) :
    FormallyUnramified (G.schemeNsmul n) := by

  have schemeHomOverComp_idPoint : ∀ {T : Scheme.{u}} {t : T ⟶ Spec (CommRingCat.of R)}
      (x : SchemeHomOver t f), schemeHomOverComp x.1 x.2 (RelativeGroupLaw.idPoint (f := f)) = x :=
    fun x => Subtype.ext (Category.comp_id x.1)
  have nsmul_coe : ∀ {T : Scheme.{u}} {t : T ⟶ Spec (CommRingCat.of R)} (m : ℕ) (x : SchemeHomOver t f),
      (G.nsmul t m x).1 = x.1 ≫ G.schemeNsmul m := by
    intro T t m x
    have h : schemeHomOverComp x.1 x.2 (G.nsmul f m RelativeGroupLaw.idPoint)
        = G.nsmul t m (schemeHomOverComp x.1 x.2 RelativeGroupLaw.idPoint) :=
      G.nsmul_natural f t x.1 x.2 m RelativeGroupLaw.idPoint
    rw [schemeHomOverComp_idPoint] at h
    exact (congrArg Subtype.val h).symm

  have pow_eq_nsmul : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (m : ℕ) (x : SchemeHomOver t f),
      (letI := G.pointGroup t; x ^ m) = G.nsmul t m x := by
    intro T t m x
    letI := G.pointGroup t
    induction m with
    | zero => rfl
    | succ m ih => rw [pow_succ, ih, G.nsmul_succ]; rfl
  refine FormallyUnramified.of_hom_ext _ (fun R' S' φ hsurj hker g₁ g₂ hred hcomp => ?_)

  let t : Spec R' ⟶ Spec (CommRingCat.of R) := g₁ ≫ f
  have ht₂ : g₂ ≫ f = t := by
    have h₁ : g₁ ≫ f = g₁ ≫ G.schemeNsmul n ≫ f := by rw [G.schemeNsmul_over]
    have h₂ : g₂ ≫ f = g₂ ≫ G.schemeNsmul n ≫ f := by rw [G.schemeNsmul_over]
    rw [h₂, ← Category.assoc, ← hcomp, Category.assoc, ← h₁]
  let x₁ : SchemeHomOver t f := ⟨g₁, rfl⟩
  let x₂ : SchemeHomOver t f := ⟨g₂, ht₂⟩
  letI : CommGroup (SchemeHomOver t f) :=
    { G.pointGroup t with mul_comm := hcomm t }
  have hnpow : x₁ ^ n = x₂ ^ n := by
    rw [pow_eq_nsmul, pow_eq_nsmul]
    exact Subtype.ext (((nsmul_coe n x₁).trans hcomp).trans (nsmul_coe n x₂).symm)
  let k : SchemeHomOver t f := x₁ * x₂⁻¹
  have hknpow : G.nsmul t n k = G.one t := by
    rw [← pow_eq_nsmul]
    show (x₁ * x₂⁻¹) ^ n = 1
    rw [← div_eq_mul_inv, div_pow, hnpow, div_self']

  let t' : Spec S' ⟶ Spec (CommRingCat.of R) := Spec.map φ ≫ t
  letI grp' : Group (SchemeHomOver t' f) := G.pointGroup t'
  let red : SchemeHomOver t f →* SchemeHomOver t' f :=
    { toFun := schemeHomOverComp (Spec.map φ) rfl
      map_one' := G.one_natural t t' (Spec.map φ) rfl
      map_mul' := fun x y => G.mul_natural t t' (Spec.map φ) rfl x y }
  have hkred : schemeHomOverComp (Spec.map φ) rfl k = G.one (Spec.map φ ≫ t) := by
    have hx₁₂ : red x₁ = red x₂ := Subtype.ext hred
    show red (x₁ * x₂⁻¹) = 1
    rw [map_mul, map_inv, hx₁₂, mul_inv_cancel]
  have hkone : k = G.one t := hTF R' S' φ hsurj hker t k hkred hknpow
  have hx : x₁ = x₂ := by
    have : x₁ * x₂⁻¹ = 1 := hkone
    exact mul_inv_eq_one.mp this
  exact congrArg Subtype.val hx
