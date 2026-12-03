import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.ModCases
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_MazurPrincipleCore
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
namespace P2MW.S_RibetLevelLowering_natCard_quotient_eq_natCard_quotient_of_eisenstein_ker_of_eisenstein_coker

set_option autoImplicit false
open ModularCurve

theorem solution
    {X : Type*} [AddCommGroup X] [Module HeckeAlg X]
    {Ψ : Type*} [AddCommGroup Ψ] [Module HeckeAlg Ψ]
    (θ : X →ₗ[HeckeAlg] Ψ) (η : HeckeAlg) (S : Finset Nat.Primes)
    (hker : ∀ x : X, θ x = 0 → ∀ ℓ : Nat.Primes, ℓ ∉ S →
      ∃ y : X, (heckeGen ℓ - (((ℓ : ℕ) : HeckeAlg) + 1)) • x = η • y)
    (hcoker : ∀ (ψ : Ψ) (ℓ : Nat.Primes), ℓ ∉ S →
      ∃ x : X, (heckeGen ℓ - (((ℓ : ℕ) : HeckeAlg) + 1)) • ψ = θ x)
    (𝔪 : Ideal HeckeAlg) [𝔪.IsMaximal] (heis : ¬ IsEventuallyEisenstein 𝔪) (hη : η ∈ 𝔪) :
    Nat.card (X ⧸ (𝔪 • (⊤ : Submodule HeckeAlg X))) =
      Nat.card (Ψ ⧸ (𝔪 • (⊤ : Submodule HeckeAlg Ψ))) := by
  classical

  have hℓ : ∃ ℓ : Nat.Primes, ℓ ∉ S ∧ heckeGen ℓ - (((ℓ : ℕ) : HeckeAlg) + 1) ∉ 𝔪 := by
    by_contra h
    push Not at h
    exact heis ⟨S, fun ℓ hℓS => h ℓ hℓS⟩
  obtain ⟨ℓ₀, hℓ₀S, hu⟩ := hℓ
  obtain ⟨v, m, hm, hvm⟩ := Ideal.IsMaximal.exists_inv ‹𝔪.IsMaximal› hu
  set u : HeckeAlg := heckeGen ℓ₀ - (((ℓ₀ : ℕ) : HeckeAlg) + 1) with hudef
  set MX : Submodule HeckeAlg X := 𝔪 • (⊤ : Submodule HeckeAlg X) with hMX
  set MΨ : Submodule HeckeAlg Ψ := 𝔪 • (⊤ : Submodule HeckeAlg Ψ) with hMΨ
  have hmemX : ∀ (c : HeckeAlg) (x : X), c ∈ 𝔪 → c • x ∈ MX := fun c x hc =>
    Submodule.smul_mem_smul hc Submodule.mem_top
  have hmemΨ : ∀ (c : HeckeAlg) (ψ : Ψ), c ∈ 𝔪 → c • ψ ∈ MΨ := fun c ψ hc =>
    Submodule.smul_mem_smul hc Submodule.mem_top

  have hvuX : ∀ x : X, (v * u) • x - x ∈ MX := by
    intro x
    have h : (v * u) • x - x = (-m) • x := by
      have : v * u = 1 - m := by rw [← hvm]; ring
      rw [this, sub_smul, one_smul, neg_smul]; abel
    rw [h]; exact hmemX _ _ (𝔪.neg_mem hm)
  have hvuΨ : ∀ ψ : Ψ, (v * u) • ψ - ψ ∈ MΨ := by
    intro ψ
    have h : (v * u) • ψ - ψ = (-m) • ψ := by
      have : v * u = 1 - m := by rw [← hvm]; ring
      rw [this, sub_smul, one_smul, neg_smul]; abel
    rw [h]; exact hmemΨ _ _ (𝔪.neg_mem hm)

  have hθM : MX ≤ MΨ.comap θ := by
    rw [hMX, Submodule.smul_le]
    intro c hc x _
    simp only [Submodule.mem_comap, map_smul]
    exact hmemΨ c _ hc
  let θbar : (X ⧸ MX) →ₗ[HeckeAlg] (Ψ ⧸ MΨ) := Submodule.mapQ MX MΨ θ hθM

  have hsurj : Function.Surjective θbar := by
    intro ψb
    obtain ⟨ψ, rfl⟩ := Submodule.mkQ_surjective MΨ ψb
    obtain ⟨x, hx⟩ := hcoker ψ ℓ₀ hℓ₀S
    refine ⟨Submodule.Quotient.mk (v • x), ?_⟩
    show Submodule.mapQ MX MΨ θ hθM (Submodule.Quotient.mk (v • x)) = Submodule.Quotient.mk ψ
    rw [Submodule.mapQ_apply, Submodule.Quotient.eq, map_smul, ← hx, ← mul_smul]
    exact hvuΨ ψ

  have hlift : ∀ ψ' : Ψ, ψ' ∈ MΨ → ∃ x' ∈ MX, u • ψ' = θ x' := by
    intro ψ' hψ'
    rw [hMΨ] at hψ'
    refine Submodule.smul_induction_on (p := fun ψ' => ∃ x' ∈ MX, u • ψ' = θ x') hψ' ?_ ?_
    · intro c hc ψ _
      obtain ⟨x₁, hx₁⟩ := hcoker ψ ℓ₀ hℓ₀S
      refine ⟨c • x₁, hmemX c x₁ hc, ?_⟩
      rw [map_smul, ← hx₁, smul_comm]
    · intro ψ₁ ψ₂ h₁ h₂
      obtain ⟨x₁, hx₁M, hx₁⟩ := h₁
      obtain ⟨x₂, hx₂M, hx₂⟩ := h₂
      exact ⟨x₁ + x₂, MX.add_mem hx₁M hx₂M, by rw [smul_add, map_add, hx₁, hx₂]⟩

  have hinj : Function.Injective θbar := by
    rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff]
    intro xb hxb
    obtain ⟨x, rfl⟩ := Submodule.mkQ_surjective MX xb
    rw [LinearMap.mem_ker] at hxb
    change Submodule.mapQ MX MΨ θ hθM (Submodule.Quotient.mk x) = 0 at hxb
    rw [Submodule.mapQ_apply, Submodule.Quotient.mk_eq_zero] at hxb
    rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
    obtain ⟨x', hx'M, hx'⟩ := hlift (θ x) hxb
    have hk : θ (u • x - x') = 0 := by rw [map_sub, map_smul, hx', sub_self]
    obtain ⟨y, hy⟩ := hker _ hk ℓ₀ hℓ₀S

    have huux : u • (u • x) ∈ MX := by
      have : u • (u • x) = η • y + u • x' := by
        rw [← hudef] at hy
        rw [← hy, smul_sub, sub_add_cancel]
      rw [this]
      exact MX.add_mem (hmemX η y hη) (MX.smul_mem u hx'M)

    have hux : u • x ∈ MX := by
      have h1 : u • x = (v * u) • (u • x) - ((v * u) • (u • x) - u • x) := by abel
      rw [h1]
      refine MX.sub_mem ?_ (hvuX (u • x))
      rw [mul_smul]; exact MX.smul_mem v huux
    have h2 : x = (v * u) • x - ((v * u) • x - x) := by abel
    rw [h2]
    refine MX.sub_mem ?_ (hvuX x)
    rw [mul_smul]; exact MX.smul_mem v hux
  exact Nat.card_congr (LinearEquiv.ofBijective θbar ⟨hinj, hsurj⟩).toEquiv
