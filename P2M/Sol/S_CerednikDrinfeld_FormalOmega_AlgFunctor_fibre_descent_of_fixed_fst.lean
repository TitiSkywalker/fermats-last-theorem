import Definitions.Def_CerednikDrinfeld_SchemeNilpPoints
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_AlgFunctor_fibre_descent_of_fixed_fst

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry CerednikDrinfeld.FormalOmega

theorem solution
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (C G : AlgFunctor 𝒪)

    (Γ : Type) [Group Γ]
    (cact : ∀ (B : Type) [CommRing B] [Algebra 𝒪 B], Γ → C.obj B → C.obj B)
    (gact : ∀ (B : Type) [CommRing B] [Algebra 𝒪 B], Γ → G.obj B → G.obj B → Prop)
    (hcact_mul : ∀ (B : Type) [CommRing B] [Algebra 𝒪 B] (γ γ' : Γ) (c : C.obj B), cact B (γ' * γ) c = cact B γ' (cact B γ c))
    (hgact_total : ∀ (B : Type) [CommRing B] [Algebra 𝒪 B] (γ : Γ) (x : G.obj B), ∃ x', gact B γ x x')
    (hgact_mul : ∀ (B : Type) [CommRing B] [Algebra 𝒪 B] (γ γ' : Γ) (x y z : G.obj B), gact B γ x y → gact B γ' y z → gact B (γ' * γ) x z)
    (Γ' : Subgroup Γ)

    (𝒳' 𝒳 : Scheme.{0}) (f' : 𝒳' ⟶ Spec (CommRingCat.of 𝒪)) (f : 𝒳 ⟶ Spec (CommRingCat.of 𝒪))
    (p : 𝒳' ⟶ 𝒳) (hp : p ≫ f = f')
    (a : Γ → (𝒳' ⟶ 𝒳')) (ha_over : ∀ γ, a γ ≫ f' = f') (ha_p : ∀ γ, a γ ≫ p = p)

    (hp_geom : ∀ (k : Type) [Field k] [IsAlgClosed k] [Algebra 𝒪 k] (hk : IsNilpotent (algebraMap 𝒪 k π)),
      Function.Surjective ((Scheme.nilpPoints.mapHom f' f p hp).app k) ∧
      ∀ y y' : (Scheme.nilpPoints f').obj k, (Scheme.nilpPoints.mapHom f' f p hp).app k y = (Scheme.nilpPoints.mapHom f' f p hp).app k y' ↔
        ∃ γ : Γ, y' = (Scheme.nilpPoints.mapHom f' f' (a γ) (ha_over γ)).app k y)

    (Θ' : ∀ (B : Type) [CommRing B] [Algebra 𝒪 B], IsNilpotent (algebraMap 𝒪 B π) → (AlgFunctor.prod C G).obj B → (Scheme.nilpPoints f').obj B)
    (hΘ'_eqv : ∀ (B : Type) [CommRing B] [Algebra 𝒪 B] (hB : IsNilpotent (algebraMap 𝒪 B π)) (γ : Γ) (c : C.obj B) (x x' : G.obj B),
      gact B γ x x' → Θ' B hB (cact B γ c, x') = (Scheme.nilpPoints.mapHom f' f' (a γ) (ha_over γ)).app B (Θ' B hB (c, x)))

    (ceq : ∀ (k : Type) [Field k] [IsAlgClosed k] [Algebra 𝒪 k], C.obj k → C.obj k → Prop)
    (hΘ'_geom : ∀ (k : Type) [Field k] [IsAlgClosed k] [Algebra 𝒪 k] (hk : IsNilpotent (algebraMap 𝒪 k π)),
      (∀ (c : C.obj k) (y : (Scheme.nilpPoints f').obj k), ∃ x : G.obj k, Θ' k hk (c, x) = y) ∧
      ∀ (c c' : C.obj k) (x x' : G.obj k), Θ' k hk (c, x) = Θ' k hk (c', x') → ∃ γ ∈ Γ', ceq k (cact k γ c) c' ∧ gact k γ x x')

    (hlift : ∀ (k : Type) [Field k] [IsAlgClosed k] [Algebra 𝒪 k] (γ : Γ) (c : C.obj k),
      ceq k (cact k γ c) c → ∃ z : Γ, cact k (z * γ) c = c ∧ ∀ x : G.obj k, gact k z x x)
    :

    let Θ : ∀ (B : Type) [CommRing B] [Algebra 𝒪 B], IsNilpotent (algebraMap 𝒪 B π) → (AlgFunctor.prod C G).obj B → (Scheme.nilpPoints f).obj B :=
      fun B _ _ hB x => (Scheme.nilpPoints.mapHom f' f p hp).app B (Θ' B hB x)
    ∀ (k : Type) [Field k] [IsAlgClosed k] [Algebra 𝒪 k] (hk : IsNilpotent (algebraMap 𝒪 k π)) (c : C.obj k),
      (∀ y : (Scheme.nilpPoints f).obj k, ∃ x : G.obj k, Θ k hk (c, x) = y) ∧
      ∀ x x' : G.obj k, Θ k hk (c, x) = Θ k hk (c, x') ↔ ∃ γ : Γ, cact k γ c = c ∧ gact k γ x x' := by
  intro Θ k _ _ _ hk c
  have pa : ∀ (γ : Γ) (y : (Scheme.nilpPoints f').obj k),
      (Scheme.nilpPoints.mapHom f' f p hp).app k ((Scheme.nilpPoints.mapHom f' f' (a γ) (ha_over γ)).app k y) =
        (Scheme.nilpPoints.mapHom f' f p hp).app k y := by
    intro γ y
    apply Subtype.ext
    show (y.1 ≫ a γ) ≫ p = y.1 ≫ p
    rw [Category.assoc, ha_p]
  obtain ⟨hsurjp, hfibp⟩ := hp_geom k hk
  obtain ⟨hsurj', hfib'⟩ := hΘ'_geom k hk
  refine ⟨fun y => ?_, fun x x' => ⟨fun h => ?_, ?_⟩⟩
  · obtain ⟨y', hy'⟩ := hsurjp y
    obtain ⟨x, hx⟩ := hsurj' c y'
    exact ⟨x, by show (Scheme.nilpPoints.mapHom f' f p hp).app k (Θ' k hk (c, x)) = y; rw [hx, hy']⟩
  ·
    obtain ⟨γ, hγ⟩ := (hfibp (Θ' k hk (c, x)) (Θ' k hk (c, x'))).1 h
    obtain ⟨x₁, hx₁⟩ := hgact_total k γ x
    have h1 : Θ' k hk (cact k γ c, x₁) = Θ' k hk (c, x') := by rw [hΘ'_eqv k hk γ c x x₁ hx₁, ← hγ]
    obtain ⟨γ', -, hceq, hg'⟩ := hfib' (cact k γ c) c x₁ x' h1
    rw [← hcact_mul] at hceq
    obtain ⟨z, hz, hzid⟩ := hlift k (γ' * γ) c hceq
    refine ⟨z * (γ' * γ), hz, ?_⟩
    exact hgact_mul k (γ' * γ) z x x' x' (hgact_mul k γ γ' x x₁ x' hx₁ hg') (hzid x')
  · rintro ⟨γ, hγc, hγx⟩
    show (Scheme.nilpPoints.mapHom f' f p hp).app k (Θ' k hk (c, x)) = (Scheme.nilpPoints.mapHom f' f p hp).app k (Θ' k hk (c, x'))
    have := hΘ'_eqv k hk γ c x x' hγx
    rw [hγc] at this
    rw [this, pa]
