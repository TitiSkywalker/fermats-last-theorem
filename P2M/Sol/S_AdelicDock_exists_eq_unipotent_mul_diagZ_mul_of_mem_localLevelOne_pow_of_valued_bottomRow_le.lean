import Definitions.Def_UnramifiedWhittaker_HeckeRecursion
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.Ring.WithZero
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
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
attribute [-ext] IsDedekindDomain.HeightOneSpectrum.adicCompletion.ext
namespace P2MW.S_AdelicDock_exists_eq_unipotent_mul_diagZ_mul_of_mem_localLevelOne_pow_of_valued_bottomRow_le

set_option autoImplicit false

open IsDedekindDomain NumberField AdelicDock UnramifiedWhittaker

noncomputable section

namespace K1Struct

variable {F : Type} [Field F] [NumberField F] {v : HeightOneSpectrum (𝓞 F)}

local notation "Kv" => (HeightOneSpectrum.adicCompletion F v)
local notation "G" => (GL (Fin 2) (HeightOneSpectrum.adicCompletion F v))
local notation "Mat" => (Matrix (Fin 2) (Fin 2) (HeightOneSpectrum.adicCompletion F v))

theorem coe_unipotent (y : Kv) : ((unipotent y : G) : Mat) = !![1, y; 0, 1] := rfl

theorem coe_diagZ (ϖ : Kv) (hπ : ϖ ≠ 0) (n : ℤ) : ((diagZ ϖ hπ n : G) : Mat) = !![ϖ ^ n, 0; 0, 1] := rfl

theorem v_zpow_uniformizer {ϖ : Kv} (hϖ : Valued.v ϖ = WithZero.exp (-1 : ℤ)) (n : ℤ) :
    Valued.v (ϖ ^ n) = WithZero.exp (-n) := by
  rw [map_zpow₀, hϖ, ← WithZero.exp_zsmul]
  congr 1
  simp

theorem mem_integers_iff (x : Kv) : x ∈ v.adicCompletionIntegers F ↔ Valued.v x ≤ 1 :=
  HeightOneSpectrum.mem_adicCompletionIntegers (𝓞 F) F v

theorem idealBound_pow (m : ℕ) : AdelicLevel.idealBound (𝓞 F) (v.asIdeal ^ m) v = WithZero.exp (-(m : ℤ)) := by
  classical
  have hN : v.asIdeal ^ m ≠ ⊥ := pow_ne_zero _ v.ne_bot
  rw [AdelicLevel.idealBound_of_ne_bot hN, Associates.mk_pow,
    Associates.count_pow (Associates.mk_ne_zero.mpr v.ne_bot) (Associates.irreducible_mk.mpr v.irreducible),
    Associates.count_self (Associates.irreducible_mk.mpr v.irreducible)]
  simp

theorem structure_lemma (ϖ : v.adicCompletionIntegers F) (hπ : (ϖ : Kv) ≠ 0)
    (hϖ : Valued.v (ϖ : Kv) = WithZero.exp (-1 : ℤ)) (m : ℕ)
    (hB : AdelicLevel.idealBound (𝓞 F) (v.asIdeal ^ m) v < 1) (g : G)
    (hc : Valued.v ((g : Mat) 1 0) ≤ AdelicLevel.idealBound (𝓞 F) (v.asIdeal ^ m) v)
    (hd : Valued.v ((g : Mat) 1 1 - 1) ≤ AdelicLevel.idealBound (𝓞 F) (v.asIdeal ^ m) v) :
    ∃ (x : Kv) (n : ℤ) (k : G), k ∈ localLevelOne (𝓞 F) F v (v.asIdeal ^ m) ∧
      g = unipotent x * diagZ (ϖ : Kv) hπ n * k ∧ Valued.v ((g : Mat).det) = WithZero.exp (-n) := by
  set B := AdelicLevel.idealBound (𝓞 F) (v.asIdeal ^ m) v with hBdef
  set a : Kv := (g : Mat) 0 0 with ha
  set b : Kv := (g : Mat) 0 1 with hb
  set c : Kv := (g : Mat) 1 0 with hcdef
  set d : Kv := (g : Mat) 1 1 with hddef
  have hc' : Valued.v c ≤ B := hc
  have hd' : Valued.v (d - 1) ≤ B := hd
  have hd1 : Valued.v d = 1 := by
    have := Valuation.map_one_add_of_lt Valued.v (lt_of_le_of_lt hd' hB)
    rwa [add_sub_cancel] at this
  have hd0 : d ≠ 0 := fun h => by rw [h, map_zero] at hd1; exact zero_ne_one hd1
  have hD : (g : Mat).det = a * d - b * c := by rw [Matrix.det_fin_two]
  have hD0 : (g : Mat).det ≠ 0 := by
    rw [← Matrix.GeneralLinearGroup.val_det_apply]; exact (Matrix.GeneralLinearGroup.det g).ne_zero
  set y : Kv := (g : Mat).det / d with hy
  have hy0 : y ≠ 0 := div_ne_zero hD0 hd0
  have hvy0 : Valued.v y ≠ 0 := (Valuation.ne_zero_iff _).mpr hy0
  set n : ℤ := -(Valued.v y).log with hn
  have hvy : Valued.v y = WithZero.exp (-n) := by rw [hn, neg_neg, WithZero.exp_log hvy0]
  have hϖn : Valued.v ((ϖ : Kv) ^ n) = WithZero.exp (-n) := v_zpow_uniformizer hϖ n
  have hϖn0 : (ϖ : Kv) ^ n ≠ 0 := zpow_ne_zero n hπ
  set u : Kv := y / (ϖ : Kv) ^ n with hu
  have hvu : Valued.v u = 1 := by rw [hu, map_div₀, hvy, hϖn, div_self WithZero.exp_ne_zero]
  have hu0 : u ≠ 0 := fun h => by rw [h, map_zero] at hvu; exact zero_ne_one hvu
  have hB1 : B ≤ 1 := hB.le

  have hdetk : (!![u, 0; c, d] : Mat).det ≠ 0 := by
    rw [Matrix.det_fin_two_of]; simp [hu0, hd0]
  refine ⟨b / d, n, Matrix.GeneralLinearGroup.mkOfDetNeZero _ hdetk, ?_, ?_, ?_⟩
  ·
    rw [mem_localLevelOne_iff]
    have hinvdet : (!![u⁻¹, 0; -(c / (u * d)), d⁻¹] : Mat).det ≠ 0 := by
      rw [Matrix.det_fin_two_of]; simp [hu0, hd0]
    have hinv : (Matrix.GeneralLinearGroup.mkOfDetNeZero _ hdetk : G)⁻¹ =
        Matrix.GeneralLinearGroup.mkOfDetNeZero _ hinvdet := by
      apply inv_eq_of_mul_eq_one_right
      apply Units.ext
      simp only [Units.val_mul, Units.val_one, Matrix.GeneralLinearGroup.mkOfDetNeZero]
      ext i j
      fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring
    constructor
    · refine ⟨fun i j => ?_, ?_, ?_⟩
      · fin_cases i <;> fin_cases j <;>
          simp only [Matrix.GeneralLinearGroup.mkOfDetNeZero, Matrix.of_apply, Matrix.cons_val',
            Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
            mem_integers_iff]
        · exact hvu.le
        · simp
        · exact hc'.trans hB1
        · exact hd1.le
      · simpa [Matrix.GeneralLinearGroup.mkOfDetNeZero] using hc'
      · simpa [Matrix.GeneralLinearGroup.mkOfDetNeZero] using hd'
    · rw [hinv]
      refine ⟨fun i j => ?_, ?_, ?_⟩
      · fin_cases i <;> fin_cases j <;> rw [mem_integers_iff]
        · show Valued.v u⁻¹ ≤ 1
          rw [map_inv₀, hvu, inv_one]
        · show Valued.v (0 : Kv) ≤ 1
          simp
        · show Valued.v (-(c / (u * d))) ≤ 1
          rw [Valuation.map_neg, map_div₀, map_mul, hvu, hd1, one_mul, div_one]; exact hc'.trans hB1
        · show Valued.v d⁻¹ ≤ 1
          rw [map_inv₀, hd1, inv_one]
      · show Valued.v (-(c / (u * d))) ≤ B
        rw [Valuation.map_neg, map_div₀, map_mul, hvu, hd1, one_mul, div_one]; exact hc'
      · show Valued.v (d⁻¹ - 1) ≤ B
        have : d⁻¹ - 1 = -((d - 1) / d) := by field_simp; ring
        rw [this, Valuation.map_neg, map_div₀, hd1, div_one]; exact hd'
  ·
    apply Units.ext
    simp only [Units.val_mul, coe_unipotent, coe_diagZ, Matrix.GeneralLinearGroup.mkOfDetNeZero]
    ext i j
    fin_cases i <;> fin_cases j
    · show a = _
      simp [Matrix.mul_apply, Fin.sum_univ_two]
      rw [hu, hy, hD]; field_simp; ring
    · show b = _
      simp [Matrix.mul_apply, Fin.sum_univ_two]
      field_simp
    · show c = _
      simp [Matrix.mul_apply, Fin.sum_univ_two]
    · show d = _
      simp [Matrix.mul_apply, Fin.sum_univ_two]
  ·
    have : (g : Mat).det = y * d := by rw [hy]; field_simp
    rw [this, map_mul, hvy, hd1, mul_one]

end K1Struct

open K1Struct in
theorem solution
    (F : Type) [Field F] [NumberField F] (v : HeightOneSpectrum (𝓞 F))
    (ϖ : v.adicCompletionIntegers F) (hπ : (ϖ : v.adicCompletion F) ≠ 0)
    (hϖ : Valued.v (ϖ : v.adicCompletion F) = WithZero.exp (-1 : ℤ))
    (m : ℕ) (hm : 1 ≤ m) (g : GL (Fin 2) (v.adicCompletion F))
    (hc : Valued.v ((g : Matrix (Fin 2) (Fin 2) (v.adicCompletion F)) 1 0) ≤ WithZero.exp (-(m : ℤ)))
    (hd : Valued.v ((g : Matrix (Fin 2) (Fin 2) (v.adicCompletion F)) 1 1 - 1) ≤ WithZero.exp (-(m : ℤ))) :
    ∃ (x : v.adicCompletion F) (n : ℤ) (k : GL (Fin 2) (v.adicCompletion F)),
      k ∈ localLevelOne (𝓞 F) F v (v.asIdeal ^ m) ∧
      g = unipotent x * diagZ (ϖ : v.adicCompletion F) hπ n * k ∧
      Valued.v (g : Matrix (Fin 2) (Fin 2) (v.adicCompletion F)).det = WithZero.exp (-n) := by
  have hBm : AdelicLevel.idealBound (𝓞 F) (v.asIdeal ^ m) v = WithZero.exp (-(m : ℤ)) := idealBound_pow m
  have hB : AdelicLevel.idealBound (𝓞 F) (v.asIdeal ^ m) v < 1 := by
    rw [hBm, ← WithZero.exp_zero, WithZero.exp_lt_exp]; omega
  exact structure_lemma ϖ hπ hϖ m hB g (by rw [hBm]; exact hc) (by rw [hBm]; exact hd)

end
