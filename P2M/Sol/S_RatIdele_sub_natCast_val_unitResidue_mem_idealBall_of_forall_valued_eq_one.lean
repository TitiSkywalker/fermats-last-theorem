import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.ValuativeRel
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.Compactum
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.DirichletCharacter.Bounds
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.HeightOneSpectrum
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_DirichletCharacter_DirichletIdeleChar
import Definitions.Def_AdelicDock_LocalEmbedding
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
namespace P2MW.S_RatIdele_sub_natCast_val_unitResidue_mem_idealBall_of_forall_valued_eq_one

set_option autoImplicit false

open NumberField IsDedekindDomain NumberField.AdelicLevel AdelicDock

namespace KRResidue

noncomputable section

theorem eq_padicPlace (w : HeightOneSpectrum (𝓞 ℚ)) :
    ∃ (p : ℕ) (hp : p.Prime), w = @padicPlace p ⟨hp⟩ := by
  refine ⟨Rat.HeightOneSpectrum.natGenerator (R := 𝓞 ℚ) w, Rat.HeightOneSpectrum.prime_natGenerator w, ?_⟩
  show w = (Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ)).symm _
  exact ((Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ)).symm_apply_apply w).symm

theorem natGenerator_padicPlace (p : ℕ) [Fact p.Prime] :
    Rat.HeightOneSpectrum.natGenerator (R := 𝓞 ℚ) (padicPlace p) = p :=
  congrArg Subtype.val ((Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ)).apply_symm_apply ⟨p, Fact.out⟩)

theorem equivPi_apply_eq_natCast_val {M : ℕ} (hM : M ≠ 0) (r : ZMod M) (q : M.primeFactors) :
    ZMod.equivPi M hM r q = ((r.val : ℕ) : ZMod ((q : ℕ) ^ M.factorization q)) := by
  haveI : NeZero M := ⟨hM⟩
  conv_lhs => rw [← ZMod.natCast_zmod_val r, map_natCast]
  rfl

theorem ρ_finIncl_eq_one (u : (FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ)
    (hu : ∀ v : HeightOneSpectrum (𝓞 ℚ), Valued.v ((u : FiniteAdeleRing (𝓞 ℚ) ℚ) v) = 1) :
    RatIdele.ρ (Units.map (finIncl (𝓞 ℚ) ℚ) u) = 1 := by
  refine RatIdele.ρ_eq_of_isNormalizer ⟨fun v => ?_, ?_⟩
  · rw [map_one, Units.coe_map, finIncl_apply_snd]; exact hu v
  · rw [RatIdele.archCoord_finIncl, Rat.cast_one, mul_one]; exact one_pos

theorem unitAt_finIncl (u : (FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ)
    (hu : ∀ v : HeightOneSpectrum (𝓞 ℚ), Valued.v ((u : FiniteAdeleRing (𝓞 ℚ) ℚ) v) = 1) (v : HeightOneSpectrum (𝓞 ℚ)) :
    RatIdele.unitAt v (Units.map (finIncl (𝓞 ℚ) ℚ) u) = (u : FiniteAdeleRing (𝓞 ℚ) ℚ) v := by
  unfold RatIdele.unitAt
  rw [ρ_finIncl_eq_one u hu, map_one, inv_one, mul_one, Units.coe_map, finIncl_apply_snd]

theorem padicRingEquiv_unitPadicAt (p : ℕ) [hp : Fact p.Prime] (x : (AdeleRing (𝓞 ℚ) ℚ)ˣ) :
    padicRingEquiv p ((RatIdele.unitPadicAt p x : ℤ_[p]) : ℚ_[p]) = RatIdele.unitAt (padicPlace p) x := by
  unfold RatIdele.unitPadicAt
  have h1 : (((PadicInt.adicCompletionIntegersEquiv (𝓞 ℚ) ⟨p, hp.out⟩).symm.toAlgEquiv.toRingEquiv
      (RatIdele.unitIntAt ((Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ)).symm ⟨p, hp.out⟩) x) : ℤ_[p]) : ℚ_[p])
      = (Padic.adicCompletionEquiv (𝓞 ℚ) ⟨p, hp.out⟩).symm
          (RatIdele.unitIntAt ((Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ)).symm ⟨p, hp.out⟩) x :
            ((Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ)).symm ⟨p, hp.out⟩).adicCompletion ℚ) :=
    PadicInt.coe_adicCompletionIntegersEquiv_symm_apply (R := 𝓞 ℚ) ⟨p, hp.out⟩ _
  rw [h1, padicRingEquiv_apply]
  show (Padic.adicCompletionEquiv (𝓞 ℚ) ⟨p, hp.out⟩) ((Padic.adicCompletionEquiv (𝓞 ℚ) ⟨p, hp.out⟩).symm _) = _
  rw [ContinuousAlgEquiv.apply_symm_apply, RatIdele.coe_unitIntAt]
  rfl

end

end KRResidue

open KRResidue in
theorem solution
    (M : ℕ) [NeZero M] (u : (FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ)
    (hu : ∀ v : HeightOneSpectrum (𝓞 ℚ), Valued.v ((u : FiniteAdeleRing (𝓞 ℚ) ℚ) v) = 1) :
    (u : FiniteAdeleRing (𝓞 ℚ) ℚ)
        - ((RatIdele.unitResidue M (Units.map (NumberField.AdelicLevel.finIncl (𝓞 ℚ) ℚ) u)).val : FiniteAdeleRing (𝓞 ℚ) ℚ)
      ∈ NumberField.AdelicLevel.idealBall (𝓞 ℚ) ℚ (Ideal.span {((M : ℕ) : 𝓞 ℚ)}) := by
  classical
  have hM : M ≠ 0 := NeZero.ne M
  set x : (AdeleRing (𝓞 ℚ) ℚ)ˣ := Units.map (finIncl (𝓞 ℚ) ℚ) u with hx_def
  set r : ZMod M := RatIdele.unitResidue M x with hr_def
  intro w
  show Valued.v ((((u : FiniteAdeleRing (𝓞 ℚ) ℚ) - ((r.val : ℕ) : FiniteAdeleRing (𝓞 ℚ) ℚ)) : FiniteAdeleRing (𝓞 ℚ) ℚ) w)
    ≤ idealBound (𝓞 ℚ) (Ideal.span {((M : ℕ) : 𝓞 ℚ)}) w
  have hsub : (((u : FiniteAdeleRing (𝓞 ℚ) ℚ) - ((r.val : ℕ) : FiniteAdeleRing (𝓞 ℚ) ℚ)) : FiniteAdeleRing (𝓞 ℚ) ℚ) w
      = (u : FiniteAdeleRing (𝓞 ℚ) ℚ) w - ((r.val : ℕ) : w.adicCompletion ℚ) := by
    rw [coe_sub_apply, ← finAdeleEval_apply (𝓞 ℚ) ℚ w ((r.val : ℕ) : FiniteAdeleRing (𝓞 ℚ) ℚ), map_natCast]
  rw [hsub]
  obtain ⟨p, hp, rfl⟩ := eq_padicPlace w
  haveI : Fact p.Prime := ⟨hp⟩
  have hspan : Ideal.span {((M : ℕ) : 𝓞 ℚ)} = ratLevel M := rfl
  by_cases hpM : p ∣ M
  ·
    have hy : padicRingEquiv p ((RatIdele.unitPadicAt p x : ℤ_[p]) : ℚ_[p]) = (u : FiniteAdeleRing (𝓞 ℚ) ℚ) (padicPlace p) := by
      rw [padicRingEquiv_unitPadicAt, hx_def, unitAt_finIncl u hu]
    have hrew : (u : FiniteAdeleRing (𝓞 ℚ) ℚ) (padicPlace p) - ((r.val : ℕ) : (padicPlace p).adicCompletion ℚ)
        = padicRingEquiv p (((RatIdele.unitPadicAt p x - ((r.val : ℕ) : ℤ_[p]) : ℤ_[p]) : ℚ_[p])) := by
      rw [PadicInt.coe_sub, map_sub, hy, PadicInt.coe_natCast, map_natCast]
    rw [hrew, hspan, valued_coe_le_idealBound_iff p hM, ← PadicInt.ker_toZModPow, RingHom.mem_ker, map_sub,
      map_natCast, sub_eq_zero]

    let q : M.primeFactors := ⟨p, Nat.mem_primeFactors.mpr ⟨hp, hpM, hM⟩⟩
    have h1 : PadicInt.toZModPow (M.factorization p) (RatIdele.unitPadicAt p x) = RatIdele.unitResidues M x q := rfl
    rw [h1, ← RatIdele.equivPi_unitResidue, ← hr_def]
    exact equivPi_apply_eq_natCast_val hM r q
  ·
    have hndvd : ¬ (padicPlace p).asIdeal ∣ Ideal.span {((M : ℕ) : 𝓞 ℚ)} := by
      rw [Ideal.dvd_span_singleton, RatIdele.natCast_mem_asIdeal_iff, natGenerator_padicPlace]
      exact hpM
    have hne : Ideal.span {((M : ℕ) : 𝓞 ℚ)} ≠ ⊥ := by
      rw [Ne, Ideal.span_singleton_eq_bot]; exact_mod_cast hM
    rw [idealBound_eq_one_of_not_dvd hne hndvd]
    refine (Valuation.map_sub _ _ _).trans (max_le (hu _).le ?_)
    exact (HeightOneSpectrum.mem_adicCompletionIntegers _ _ _).mp (natCast_mem _ _)
