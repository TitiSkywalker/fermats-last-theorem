module
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Lean.Compiler.LCNF.Main
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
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
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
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
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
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
import Lean.Elab.Tactic.Ext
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
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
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
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Homology.Additive
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Triangulated.Basic
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.PartrecCode
import Mathlib.Computability.RegularExpressions
import Mathlib.Data.BitVec
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Jordan
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Binomial
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basic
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
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_SpecialFormal_Rigidified_exists_isAdmissible_isIsomorphic_eta_eq_of_isODHom_comp_eq_id

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal

namespace ETAREBASE

open MvPowerSeries (subst HasSubst hasSubst_of_constantCoeff_zero constantCoeff coe_substAlgHom)

section CC0
variable {R : Type} [CommRing R]

theorem mem_span_X_of_constantCoeff_eq_zero (f : MvPowerSeries (Fin 2) R) (hf : constantCoeff f = 0) :
    f ∈ Ideal.span (Set.range (fun i : Fin 2 => (MvPowerSeries.X i : MvPowerSeries (Fin 2) R))) := by
  classical

  let f₁ : MvPowerSeries (Fin 2) R := fun m => if m 0 = 0 then f m else 0
  have h0 : (MvPowerSeries.X (0 : Fin 2) : MvPowerSeries (Fin 2) R) ∣ (f - f₁) := by
    rw [MvPowerSeries.X_dvd_iff]
    intro m hm
    show (f - f₁) m = 0
    simp only [f₁]
    change f m - (if m 0 = 0 then f m else 0) = 0
    rw [if_pos hm, sub_self]
  have h1 : (MvPowerSeries.X (1 : Fin 2) : MvPowerSeries (Fin 2) R) ∣ f₁ := by
    rw [MvPowerSeries.X_dvd_iff]
    intro m hm
    change (if m 0 = 0 then f m else 0) = 0
    by_cases h : m 0 = 0
    · rw [if_pos h]
      have hm0 : m = 0 := by
        ext i; fin_cases i
        · exact h
        · exact hm
      rw [hm0]; exact hf
    · rw [if_neg h]
  obtain ⟨g₀, hg₀⟩ := h0
  obtain ⟨g₁, hg₁⟩ := h1
  have hf' : f = MvPowerSeries.X 0 * g₀ + MvPowerSeries.X 1 * g₁ := by rw [← hg₀, ← hg₁]; ring
  rw [hf']
  refine Ideal.add_mem _ (Ideal.mul_mem_right _ _ (Ideal.subset_span ⟨0, rfl⟩))
    (Ideal.mul_mem_right _ _ (Ideal.subset_span ⟨1, rfl⟩))

theorem subst_mem_span_range (φ : Series R) (hφ : ∀ i, constantCoeff (φ i) = 0)
    (f : MvPowerSeries (Fin 2) R) (hf : constantCoeff f = 0) :
    subst φ f ∈ Ideal.span (Set.range φ) := by
  have hmem := mem_span_X_of_constantCoeff_eq_zero f hf
  rw [← coe_substAlgHom (hasSubst_of_constantCoeff_zero hφ)]
  refine Submodule.span_induction (p := fun g _ => (MvPowerSeries.substAlgHom (hasSubst_of_constantCoeff_zero hφ)) g ∈ Ideal.span (Set.range φ)) ?_ ?_ ?_ ?_ hmem
  · rintro _ ⟨i, rfl⟩
    rw [coe_substAlgHom, MvPowerSeries.subst_X (hasSubst_of_constantCoeff_zero hφ)]
    exact Ideal.subset_span ⟨i, rfl⟩
  · show (MvPowerSeries.substAlgHom (hasSubst_of_constantCoeff_zero hφ)) 0 ∈ _
    rw [map_zero]; exact zero_mem _
  · intro x y _ _ hx hy
    show (MvPowerSeries.substAlgHom (hasSubst_of_constantCoeff_zero hφ)) (x + y) ∈ _
    rw [map_add]; exact Ideal.add_mem _ hx hy
  · intro a x _ hx
    show (MvPowerSeries.substAlgHom (hasSubst_of_constantCoeff_zero hφ)) (a • x) ∈ _
    rw [smul_eq_mul, map_mul]; exact Ideal.mul_mem_left _ _ hx

theorem span_range_comp_le (ψ φ : Series R) (hψ : ∀ i, constantCoeff (ψ i) = 0) (hφ : ∀ i, constantCoeff (φ i) = 0) :
    Ideal.span (Set.range (ψ.comp φ)) ≤ Ideal.span (Set.range φ) := by
  rw [Ideal.span_le]
  rintro _ ⟨i, rfl⟩
  exact subst_mem_span_range φ hφ (ψ i) (hψ i)

theorem span_range_comp_eq (u v φ : Series R) (hu : ∀ i, constantCoeff (u i) = 0) (hv : ∀ i, constantCoeff (v i) = 0)
    (hφ : ∀ i, constantCoeff (φ i) = 0) (huv : u.comp v = Series.id R) :
    Ideal.span (Set.range (v.comp φ)) = Ideal.span (Set.range φ) := by
  apply le_antisymm (span_range_comp_le v φ hv hφ)
  have h : φ = u.comp (v.comp φ) := by
    rw [← Series.comp_assoc _ _ _ hv hφ, huv, Series.id_comp _ hφ]
  conv_lhs => rw [h]
  exact span_range_comp_le u (v.comp φ) hu (Series.constantCoeff_comp hv hφ)

end CC0

section Kernel
variable {R : Type} [CommRing R]

theorem hasKernelOfDegree_comp_of_inv (u v φ : Series R) (hu : ∀ i, constantCoeff (u i) = 0)
    (hv : ∀ i, constantCoeff (v i) = 0) (hφ : ∀ i, constantCoeff (φ i) = 0) (huv : u.comp v = Series.id R)
    {d : ℕ} (h : FormalODModule.HasKernelOfDegree φ d) :
    FormalODModule.HasKernelOfDegree (v.comp φ) d := by
  obtain ⟨hfin, hproj, hrank⟩ := h
  have hI : Ideal.span (Set.range (v.comp φ)) = Ideal.span (Set.range φ) := span_range_comp_eq u v φ hu hv hφ huv
  refine ⟨?_, ?_, fun κ _ f => ?_⟩
  · show Module.Finite R (MvPowerSeries (Fin 2) R ⧸ Ideal.span (Set.range (v.comp φ)))
    rw [hI]; exact hfin
  · show Module.Projective R (MvPowerSeries (Fin 2) R ⧸ Ideal.span (Set.range (v.comp φ)))
    rw [hI]; exact hproj
  · have hIf : Ideal.span (Set.range ((v.comp φ).map f)) = Ideal.span (Set.range (φ.map f)) := by
      rw [Series.map_comp f _ _ hφ]
      have hu' : ∀ i, constantCoeff ((u.map f) i) = 0 := fun i => by
        show constantCoeff (MvPowerSeries.map f (u i)) = 0
        rw [MvPowerSeries.constantCoeff_map, hu i, map_zero]
      have hv' : ∀ i, constantCoeff ((v.map f) i) = 0 := fun i => by
        show constantCoeff (MvPowerSeries.map f (v i)) = 0
        rw [MvPowerSeries.constantCoeff_map, hv i, map_zero]
      have hφ' : ∀ i, constantCoeff ((φ.map f) i) = 0 := fun i => by
        show constantCoeff (MvPowerSeries.map f (φ i)) = 0
        rw [MvPowerSeries.constantCoeff_map, hφ i, map_zero]
      have huv' : (u.map f).comp (v.map f) = Series.id κ := by
        rw [← Series.map_comp f _ _ hv, huv, Series.map_id]
      exact span_range_comp_eq (u.map f) (v.map f) (φ.map f) hu' hv' hφ' huv'
    show Module.finrank κ (MvPowerSeries (Fin 2) κ ⧸ Ideal.span (Set.range ((v.comp φ).map f))) = d
    rw [hIf]; exact hrank κ f

end Kernel

end ETAREBASE

open ETAREBASE in
theorem solution
    {p : ℕ} [Fact p.Prime] {O : Type} [CommRing O] (ι : Zp2 p →+* O) {Φ : FormalODModule p (O ⧸ pIdeal p O)}
    {M : ModuliPackage.{0, 0} p O}
    (η : ∀ (B : Type) [CommRing B] (ψ : O →+* B) (hB : IsNilpotent (p : B)), Rigidified p Φ B → M.obj B ψ hB)
    (hη : ∀ (B : Type) [CommRing B] [IsNoetherianRing B] (ψ : O →+* B) (hB : IsNilpotent (p : B))
        (t t' : Rigidified p Φ B), t.IsAdmissible ι ψ → t'.IsAdmissible ι ψ →
        (η B ψ hB t = η B ψ hB t' ↔ t.IsIsomorphic t'))

    (B : Type) [CommRing B] [IsNoetherianRing B] (χ : O →+* B) (hBp : IsNilpotent (p : B))
    (X X' : FormalODModule p B) (u v : Series B)
    (hu : FormalODModule.IsODHom X X' u) (hv : FormalODModule.IsODHom X' X v)
    (hvu : v.comp u = Series.id B) (huv : u.comp v = Series.id B)
    (t' : Rigidified p Φ B) (ht'X : t'.X = X') (hadm' : t'.IsAdmissible ι χ)
    (hXs : X.IsSpecial (structureMap ι χ)) (hX4 : X.HasHeight 4) :
    ∃ t : Rigidified p Φ B,
      t.X = X ∧ t.n = t'.n ∧
      t.ρ = (Series.map (Ideal.Quotient.mk (pIdeal p B)) v).comp t'.ρ ∧
      t.IsAdmissible ι χ ∧ t'.IsIsomorphic t ∧ t.IsIsomorphic t' ∧
      η B χ hBp t = η B χ hBp t'  := by
  classical
  subst ht'X
  set mk := Ideal.Quotient.mk (pIdeal p B) with hmk

  let t : Rigidified p Φ B := { X := X, n := t'.n, ρ := (Series.map mk v).comp t'.ρ }
  have cρ' : ∀ i, MvPowerSeries.constantCoeff (t'.ρ i) = 0 := hadm'.constantCoeff_ρ
  have hub : FormalODModule.IsODHom (X.map mk) (t'.X.map mk) (u.map mk) := hu.map mk
  have hvb : FormalODModule.IsODHom (t'.X.map mk) (X.map mk) (v.map mk) := hv.map mk
  have huvb : (u.map mk).comp (v.map mk) = Series.id _ := by
    rw [← Series.map_comp mk _ _ hv.constantCoeff, huv, Series.map_id]

  have hadm : t.IsAdmissible ι χ := by
    refine ⟨hXs, hX4, ?_, ?_⟩
    · exact hvb.comp hadm'.2.2.1
    · exact hasKernelOfDegree_comp_of_inv (u.map mk) (v.map mk) t'.ρ hub.constantCoeff hvb.constantCoeff cρ' huvb hadm'.2.2.2

  have hiso1 : t'.IsIsomorphic t := by
    refine ⟨v, u, 0, hv, hu, huv, hvu, ?_⟩
    rfl

  have hiso2 : t.IsIsomorphic t' := by
    refine ⟨u, v, 0, hu, hv, hvu, huv, ?_⟩
    show ((t'.X.map mk).act ((p : Zp2 p) ^ (0 + t'.n))).comp ((u.map mk).comp ((v.map mk).comp t'.ρ)) =
      ((t'.X.map mk).act ((p : Zp2 p) ^ (0 + t'.n))).comp t'.ρ
    rw [← Series.comp_assoc _ _ _ hvb.constantCoeff cρ', huvb, Series.id_comp _ cρ']
  have hη1 := (hη B χ hBp t t' hadm hadm').mpr hiso2
  exact ⟨t, rfl, rfl, rfl, hadm, hiso1, hiso2, hη1⟩
