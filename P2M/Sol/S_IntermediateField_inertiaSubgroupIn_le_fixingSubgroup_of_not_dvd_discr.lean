import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.NumberField.Discriminant.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.Valuation.LocalSubring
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.RingedSpace.OpenImmersion
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.Discriminant.Defs
import Mathlib.NumberTheory.NumberField.EquivReindex
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalRing.LocalSubring
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.Integral
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.Tactic.ModCases
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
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
namespace P2MW.S_IntermediateField_inertiaSubgroupIn_le_fixingSubgroup_of_not_dvd_discr

set_option autoImplicit false

open scoped Pointwise
open NumberField

namespace S15
namespace Bridge

namespace MuInert

variable {K L : Type*} [Field K] [Field L] [Algebra K L]

lemma mem_inertiaSubgroupIn_iff {A : ValuationSubring L} {σ : L ≃ₐ[K] L} :
    σ ∈ A.inertiaSubgroupIn K ↔
      ∃ h : σ ∈ A.decompositionSubgroup K,
        (⟨σ, h⟩ : A.decompositionSubgroup K) ∈ A.inertiaSubgroup K := by
  constructor
  · rintro ⟨⟨τ, hτ⟩, hτI, rfl⟩
    exact ⟨hτ, hτI⟩
  · rintro ⟨h, hI⟩
    exact ⟨⟨σ, h⟩, hI, rfl⟩

theorem apply_sub_self_mem_nonunits {A : ValuationSubring L}
    {σ : L ≃ₐ[K] L} (hσ : σ ∈ A.inertiaSubgroupIn K) {x : L} (hx : x ∈ A) :
    σ x - x ∈ A.nonunits := by
  obtain ⟨hd, hI⟩ := mem_inertiaSubgroupIn_iff.mp hσ
  set a : A := ⟨x, hx⟩
  set g : A.decompositionSubgroup K := ⟨σ, hd⟩
  have hker : MulSemiringAction.toRingAut (A.decompositionSubgroup K)
      (IsLocalRing.ResidueField A) g = 1 := MonoidHom.mem_ker.mp hI
  have happ : (MulSemiringAction.toRingAut (A.decompositionSubgroup K)
      (IsLocalRing.ResidueField A) g) (IsLocalRing.residue A a)
      = g • (IsLocalRing.residue A a) := rfl
  have hres : IsLocalRing.residue A (g • a) = IsLocalRing.residue A a := by
    rw [IsLocalRing.ResidueField.residue_smul, ← happ, hker]
    rfl
  have hmem : g • a - a ∈ IsLocalRing.maximalIdeal A := by
    have h0 : IsLocalRing.residue A (g • a - a) = 0 := by
      rw [map_sub, hres, sub_self]
    exact Ideal.Quotient.eq_zero_iff_mem.mp h0
  have hcoe : ((g • a - a : A) : L) = σ x - x := rfl
  have := (ValuationSubring.coe_mem_nonunits_iff (A := A)).mpr hmem
  rwa [hcoe] at this

theorem mul_mem_nonunits {A : ValuationSubring L} {a b : L} (ha : a ∈ A.nonunits) (hb : b ∈ A) :
    a * b ∈ A.nonunits := by
  have ha' : a ∈ A := A.nonunits_subset ha
  have h1 : (⟨a, ha'⟩ : A) ∈ IsLocalRing.maximalIdeal A :=
    ValuationSubring.coe_mem_nonunits_iff.mp ha
  have h2 : (⟨a, ha'⟩ * ⟨b, hb⟩ : A) ∈ IsLocalRing.maximalIdeal A :=
    Ideal.mul_mem_right _ _ h1
  exact ValuationSubring.coe_mem_nonunits_iff.mpr h2

end MuInert

theorem mem_of_isIntegral (P : ValuationSubring (AlgebraicClosure ℚ)) {x : AlgebraicClosure ℚ}
    (hx : IsIntegral ℤ x) : x ∈ P := by

  obtain ⟨f, hf, hfx⟩ := hx
  have hx' : IsIntegral P x := by
    refine ⟨f.map (Int.castRingHom P), hf.map _, ?_⟩
    rw [Polynomial.eval₂_map,
      RingHom.ext_int ((algebraMap P (AlgebraicClosure ℚ)).comp (Int.castRingHom P))
        (algebraMap ℤ (AlgebraicClosure ℚ))]
    exact hfx
  obtain ⟨y, hy⟩ :=
    (IsIntegrallyClosed.isIntegral_iff (R := P) (K := AlgebraicClosure ℚ)).mp hx'
  rw [← hy]
  exact y.2

open MuInert in
theorem inertia_le_fixingSubgroup
    (F : IntermediateField ℚ (AlgebraicClosure ℚ)) [hFd : FiniteDimensional ℚ F]
    (q : ℕ) (hq : q.Prime)
    (hdisc : haveI : NumberField F := @NumberField.mk _ _ inferInstance hFd;
             ¬ (q : ℤ) ∣ NumberField.discr F)
    (P : ValuationSubring (AlgebraicClosure ℚ)) (hP : P.LiesOverPrime q) :
    P.inertiaSubgroupIn ℚ ≤ F.fixingSubgroup := by
  classical
  haveI : NumberField F := @NumberField.mk _ _ inferInstance hFd
  intro σ hσ
  rw [IntermediateField.mem_fixingSubgroup_iff]
  by_contra hne

  set τ₀ : F →ₐ[ℚ] AlgebraicClosure ℚ := F.val with hτ₀
  set τ₁ : F →ₐ[ℚ] AlgebraicClosure ℚ :=
    (σ : AlgebraicClosure ℚ →ₐ[ℚ] AlgebraicClosure ℚ).comp F.val with hτ₁
  have hτ : τ₁ ≠ τ₀ := by
    intro h
    apply hne
    intro x hx
    have := DFunLike.congr_fun h ⟨x, hx⟩
    simp [hτ₀, hτ₁] at this
    exact this

  set b := integralBasis F with hb
  have hcard : Fintype.card (Module.Free.ChooseBasisIndex ℤ (𝓞 F))
      = Fintype.card (F →ₐ[ℚ] AlgebraicClosure ℚ) := by
    rw [AlgHom.card ℚ F (AlgebraicClosure ℚ), Module.finrank_eq_card_basis b]
  set e : Module.Free.ChooseBasisIndex ℤ (𝓞 F) ≃ (F →ₐ[ℚ] AlgebraicClosure ℚ) :=
    Fintype.equivOfCardEq hcard with he
  set M := Algebra.embeddingsMatrixReindex ℚ (AlgebraicClosure ℚ) (⇑b) e with hM
  have hdisc_eq : algebraMap ℚ (AlgebraicClosure ℚ) (Algebra.discr ℚ b) = M.det ^ 2 :=
    Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two ℚ (AlgebraicClosure ℚ) b e
  have hMij : ∀ i j, M i j = (e j) (b i) := by
    intro i j
    simp [hM, Algebra.embeddingsMatrixReindex, Algebra.embeddingsMatrix_apply,
      Matrix.reindex_apply, Matrix.submatrix_apply]

  have hint : ∀ i j, M i j ∈ P := by
    intro i j
    rw [hMij, hb, integralBasis_apply]
    exact mem_of_isIntegral P
      (map_isIntegral_int (e j : F →+* AlgebraicClosure ℚ)
        (RingOfIntegers.isIntegral_coe ((RingOfIntegers.basis F) i)))

  set MP : Matrix (Module.Free.ChooseBasisIndex ℤ (𝓞 F)) (Module.Free.ChooseBasisIndex ℤ (𝓞 F)) P :=
    fun i j => ⟨M i j, hint i j⟩ with hMP_def
  have hMP : (P.subtype).mapMatrix MP = M := by
    ext i j; rfl
  have hdetP : ((MP.det : P) : AlgebraicClosure ℚ) = M.det := by
    change P.subtype MP.det = M.det
    rw [RingHom.map_det, hMP]

  set j₀ := e.symm τ₀ with hj₀
  set j₁ := e.symm τ₁ with hj₁
  have hj : j₀ ≠ j₁ := fun h => hτ (e.symm.injective h).symm
  have hbP : ∀ i, ((b i : F) : AlgebraicClosure ℚ) ∈ P := by
    intro i
    have := hint i j₀
    rwa [hMij, hj₀, Equiv.apply_symm_apply] at this
  have hcong : ∀ i, IsLocalRing.residue P (MP i j₁) = IsLocalRing.residue P (MP i j₀) := by
    intro i
    apply Ideal.Quotient.eq.mpr
    rw [← ValuationSubring.coe_mem_nonunits_iff]
    have h1 : (((MP i j₁ - MP i j₀ : P)) : AlgebraicClosure ℚ)
        = σ ((b i : F) : AlgebraicClosure ℚ) - ((b i : F) : AlgebraicClosure ℚ) := by
      change M i j₁ - M i j₀ = _
      rw [hMij, hMij, hj₀, hj₁, Equiv.apply_symm_apply, Equiv.apply_symm_apply]
      rfl
    rw [h1]
    exact apply_sub_self_mem_nonunits hσ (hbP i)

  have hres : IsLocalRing.residue P MP.det = 0 := by
    rw [RingHom.map_det]
    refine Matrix.det_zero_of_column_eq hj (fun k => ?_)
    rw [RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.map_apply]
    exact (hcong k).symm
  have hdet : M.det ∈ P.nonunits := by
    rw [← hdetP]
    exact ValuationSubring.coe_mem_nonunits_iff.mpr (Ideal.Quotient.eq_zero_iff_mem.mp hres)
  have hdet2 : M.det ^ 2 ∈ P.nonunits := by
    rw [pow_two]
    exact mul_mem_nonunits hdet (P.nonunits_subset hdet)

  have hd : ((NumberField.discr F : ℤ) : AlgebraicClosure ℚ) ∈ P.nonunits := by
    have h1 : ((NumberField.discr F : ℤ) : AlgebraicClosure ℚ)
        = algebraMap ℚ (AlgebraicClosure ℚ) (Algebra.discr ℚ b) := by
      rw [hb, ← coe_discr, map_intCast]
    rw [h1, hdisc_eq]
    exact hdet2

  have hcop : IsCoprime (q : ℤ) (NumberField.discr F) :=
    (Irreducible.coprime_iff_not_dvd (Nat.prime_iff_prime_int.mp hq).irreducible).mpr hdisc
  obtain ⟨u, w, huw⟩ := hcop
  have hone : (1 : AlgebraicClosure ℚ) ∈ P.nonunits := by
    have e1 : (1 : AlgebraicClosure ℚ)
        = (q : AlgebraicClosure ℚ) * (u : AlgebraicClosure ℚ)
          + ((NumberField.discr F : ℤ) : AlgebraicClosure ℚ) * (w : AlgebraicClosure ℚ) := by
      have := congrArg (fun z : ℤ => (z : AlgebraicClosure ℚ)) huw
      push_cast at this
      linear_combination -this
    rw [e1]
    exact add_mem (mul_mem_nonunits hP (intCast_mem P.toSubring _))
      (mul_mem_nonunits hd (intCast_mem P.toSubring _))
  rw [ValuationSubring.mem_nonunits_iff, map_one] at hone
  exact lt_irrefl 1 hone

end S15.Bridge

theorem solution
    (F : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ F]
    (q : ℕ) (hq : q.Prime)
    (hdisc : haveI : NumberField F := @NumberField.mk _ _ inferInstance ‹FiniteDimensional ℚ F›;
             ¬ (q : ℤ) ∣ NumberField.discr F)
    (P : ValuationSubring (AlgebraicClosure ℚ)) (hP : P.LiesOverPrime q) :
    P.inertiaSubgroupIn ℚ ≤ F.fixingSubgroup :=
  S15.Bridge.inertia_le_fixingSubgroup F q hq hdisc P hP
