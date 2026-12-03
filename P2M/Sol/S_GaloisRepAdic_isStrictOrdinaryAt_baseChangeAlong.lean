import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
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
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ModCases
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_GaloisRep_StrictOrdinary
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
namespace P2MW.S_GaloisRepAdic_isStrictOrdinaryAt_baseChangeAlong

set_option autoImplicit false

namespace P2mStrictBC

local notation "Γ" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

variable {A B : Type} [CommRing A] [IsLocalRing A] [CommRing B] [IsLocalRing B]
  (φ : A →+* B) (hφ : IsLocalHom φ) (ρ : GaloisRepAdic A)

noncomputable def tm (b : B) (v : ρ.V) : (ρ.baseChangeAlong φ hφ).V :=
  letI : Algebra A B := φ.toAlgebra
  b ⊗ₜ[A] v

theorem tm_sub (b : B) (v w : ρ.V) : tm φ hφ ρ b (v - w) = tm φ hφ ρ b v - tm φ hφ ρ b w := by
  letI : Algebra A B := φ.toAlgebra
  show b ⊗ₜ[A] (v - w) = b ⊗ₜ[A] v - b ⊗ₜ[A] w
  exact TensorProduct.tmul_sub b v w

theorem tm_smul (b : B) (c : A) (v : ρ.V) : tm φ hφ ρ b (c • v) = φ c • tm φ hφ ρ b v := by
  letI : Algebra A B := φ.toAlgebra
  show b ⊗ₜ[A] (c • v) = φ c • (b ⊗ₜ[A] v)
  rw [TensorProduct.tmul_smul, TensorProduct.smul_tmul', Algebra.smul_def, ← smul_eq_mul,
    TensorProduct.smul_tmul']
  rfl

theorem smul_tm (b b' : B) (v : ρ.V) : b' • tm φ hφ ρ b v = tm φ hφ ρ (b' * b) v := by
  letI : Algebra A B := φ.toAlgebra
  show b' • (b ⊗ₜ[A] v) = (b' * b) ⊗ₜ[A] v
  rw [TensorProduct.smul_tmul', smul_eq_mul]

theorem rho_tm (σ : Γ) (b : B) (v : ρ.V) :
    (ρ.baseChangeAlong φ hφ).ρ σ (tm φ hφ ρ b v) = tm φ hφ ρ b (ρ.ρ σ v) := by
  letI : Algebra A B := φ.toAlgebra
  show (ρ.ρ σ).baseChange B (b ⊗ₜ[A] v) = b ⊗ₜ[A] (ρ.ρ σ v)
  exact LinearMap.baseChange_tmul _ _ _

theorem tm_induction {C : (ρ.baseChangeAlong φ hφ).V → Prop} (h0 : C 0)
    (ht : ∀ (b : B) (v : ρ.V), C (tm φ hφ ρ b v)) (hadd : ∀ x y, C x → C y → C (x + y))
    (x : (ρ.baseChangeAlong φ hφ).V) : C x := by
  letI : Algebra A B := φ.toAlgebra
  induction x using TensorProduct.induction_on with
  | zero => exact h0
  | tmul b v => exact ht b v
  | add x y hx hy => exact hadd x y hx hy

noncomputable def bcBasis (e : Module.Basis (Fin 2) A ρ.V) : Module.Basis (Fin 2) B (ρ.baseChangeAlong φ hφ).V :=
  letI : Algebra A B := φ.toAlgebra
  Algebra.TensorProduct.basis B e

theorem bcBasis_apply (e : Module.Basis (Fin 2) A ρ.V) (i : Fin 2) :
    bcBasis φ hφ ρ e i = tm φ hφ ρ 1 (e i) := by
  letI : Algebra A B := φ.toAlgebra
  show Algebra.TensorProduct.basis B e i = (1 : B) ⊗ₜ[A] e i
  exact Algebra.TensorProduct.basis_apply e i

theorem tm_mem_span (w : ρ.V) (c : B) {v : ρ.V} (hv : v ∈ A ∙ w) :
    tm φ hφ ρ c v ∈ B ∙ tm φ hφ ρ 1 w := by
  obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.mp hv
  have e1 : tm φ hφ ρ c w = c • tm φ hφ ρ 1 w := by rw [smul_tm, mul_one]
  rw [tm_smul, e1]
  exact Submodule.smul_mem _ _ (Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _))

end P2mStrictBC

open P2mStrictBC in
theorem solution
    {A B : Type} [CommRing A] [IsLocalRing A] [CommRing B] [IsLocalRing B]
    (φ : A →+* B) (hφ : IsLocalHom φ) (ρ : GaloisRepAdic A)
    {p : ℕ} (h : ρ.IsStrictOrdinaryAt p) : (ρ.baseChangeAlong φ hφ).IsStrictOrdinaryAt p := by
  obtain ⟨hpA, h⟩ := h
  refine ⟨?_, fun P hP => ?_⟩
  ·
    have hnat : ((p : ℕ) : B) = φ (p : A) := by rw [map_natCast]
    rw [hnat]
    haveI := hφ
    exact map_nonunit φ (p : A) hpA
  obtain ⟨L, ⟨b, rfl⟩, hD, hI, hS⟩ := h P hP

  set w : (ρ.baseChangeAlong φ hφ).V := tm φ hφ ρ 1 (b 0) with hw
  have key : ∀ (c : B) {v : ρ.V}, v ∈ A ∙ b 0 → tm φ hφ ρ c v ∈ B ∙ w :=
    fun c v hv => tm_mem_span φ hφ ρ (b 0) c hv
  refine ⟨B ∙ w, ⟨bcBasis φ hφ ρ b, by rw [bcBasis_apply]⟩, ?_, ?_, ?_⟩
  ·
    intro σ hσ v hv
    obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hv
    rw [map_smul, hw, rho_tm]
    exact Submodule.smul_mem _ _ (key 1 (hD σ hσ _ (Submodule.mem_span_singleton_self _)))
  ·
    intro σ hσ v
    refine tm_induction φ hφ ρ (C := fun v => (ρ.baseChangeAlong φ hφ).ρ σ v - v ∈ B ∙ w)
      (by rw [map_zero, sub_zero]; exact Submodule.zero_mem _) (fun c u => ?_)
      (fun x y hx hy => ?_) v
    · rw [rho_tm, ← tm_sub]
      exact key c (hI σ hσ u)
    · rw [map_add, add_sub_add_comm]
      exact Submodule.add_mem _ hx hy
  ·
    intro σ hσ
    obtain ⟨x, z, hx, hz, hc⟩ := hS σ hσ
    refine ⟨φ x, φ z, ?_, ?_, ?_⟩
    · intro v hv
      obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hv
      rw [map_smul, hw, rho_tm, hx _ (Submodule.mem_span_singleton_self _), tm_smul, smul_smul,
        smul_smul, mul_comm]
    · intro v
      refine tm_induction φ hφ ρ
        (C := fun v => (ρ.baseChangeAlong φ hφ).ρ σ v - φ z • v ∈ B ∙ w)
        (by rw [map_zero, smul_zero, sub_zero]; exact Submodule.zero_mem _) (fun c u => ?_)
        (fun x y hx' hy' => ?_) v
      · rw [rho_tm, ← tm_smul, ← tm_sub]
        exact key c (hz u)
      · rw [map_add, smul_add, add_sub_add_comm]
        exact Submodule.add_mem _ hx' hy'
    · intro n a hμ
      obtain ⟨t, ht⟩ := Ideal.mem_span_singleton'.mp (hc n a hμ)
      refine Ideal.mem_span_singleton'.mpr ⟨φ t, ?_⟩
      have e1 : φ x - (a : B) * φ z = φ (x - (a : A) * z) := by
        rw [map_sub, map_mul, map_natCast]
      rw [e1, ← ht, map_mul, map_natCast]
