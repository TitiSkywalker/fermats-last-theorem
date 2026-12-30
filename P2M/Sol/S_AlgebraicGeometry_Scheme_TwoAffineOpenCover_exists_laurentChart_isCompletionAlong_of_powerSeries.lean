module
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Bicategory.CatEnriched
import Mathlib.CategoryTheory.Bicategory.Free
import Mathlib.CategoryTheory.Category.Factorisation
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Sites.Descent.DescentDataPrime
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.Language
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Ordinal.Notation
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
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_AlgebraicGeometry_TwoChartCechLaurentChart
public import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCoverSectional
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
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Scheme_TwoAffineOpenCover_exists_laurentChart_isCompletionAlong_of_powerSeries

universe u v

open CategoryTheory

open AlgebraicGeometry in
theorem solution {R : Type u} [CommRing R] {X : AlgebraicGeometry.Scheme.{u}} (𝒱 : X.TwoAffineOpenCover)
    (c : X ⟶ AlgebraicGeometry.Spec (.of R))
    {ι : Type v} (σ : ι → (AlgebraicGeometry.Spec (.of R) ⟶ X)) (h : 𝒱.IsSectional c σ) (i : ι)
    (θ : (𝒱.cover c).A0 →+* PowerSeries R) (hθC : ∀ r : R, θ (algebraMap R (𝒱.cover c).A0 r) = PowerSeries.C r)
    (hθ0 : ∀ (n : ℕ) (a : (𝒱.cover c).A0), (∀ k : ℕ, k < n → PowerSeries.coeff k (θ a) = 0) ↔
      a ∈ RingHom.ker (AlgebraicGeometry.Scheme.TwoAffineOpenCover.sectionAlgHom
        (σ i) (h.comp_eq i) (h.range_subset i)).toRingHom ^ n)
    (hθs : ∀ (n : ℕ) (p : PowerSeries R), ∃ a : (𝒱.cover c).A0, ∀ k : ℕ, k < n →
      PowerSeries.coeff k (θ a) = PowerSeries.coeff k p) :
    ∃ Λ : (𝒱.cover c).LaurentChart,
      (∀ a : (𝒱.cover c).A0, Λ.expand ((𝒱.cover c).ρ0 a) = HahnSeries.ofPowerSeries ℤ R (θ a)) ∧
        Λ.IsCompletionAlong (𝒱.cover c).ρ0
          (AlgebraicGeometry.Scheme.TwoAffineOpenCover.sectionAlgHom (σ i) (h.comp_eq i) (h.range_subset i)) := by
  classical
  have hU0 : IsAffineOpen 𝒱.U0 := 𝒱.isAffineOpen_U0

  have hle : ∀ j : ι, (⊤ : (Spec (.of R)).Opens) ≤ (σ j) ⁻¹ᵁ 𝒱.U0 := fun j x _ => h.range_subset j ⟨x, rfl⟩
  let e : ∀ j : ι, Γ(X, 𝒱.U0) →+* R := fun j =>
    ((σ j).appLE 𝒱.U0 ⊤ (hle j) ≫ (Scheme.ΓSpecIso (.of R)).hom).hom
  have he : ∀ j : ι,
      (Scheme.TwoAffineOpenCover.sectionAlgHom (σ j) (h.comp_eq j) (h.range_subset j)).toRingHom = e j :=
    fun j => rfl
  have he_app : ∀ (j : ι) (a : Γ(X, 𝒱.U0)),
      e j a = (Scheme.ΓSpecIso (.of R)).hom.hom (((σ j).appLE 𝒱.U0 ⊤ (hle j)).hom a) :=
    fun j a => rfl
  have hsurj : ∀ j : ι, Function.Surjective (e j) := fun j r =>
    ⟨((Scheme.ΓSpecIso (.of R)).inv ≫ c.appLE ⊤ 𝒱.U0 le_top).hom r,
      (Scheme.TwoAffineOpenCover.sectionAlgHom (σ j) (h.comp_eq j) (h.range_subset j)).commutes r⟩

  have hθ0' : ∀ (n : ℕ) (a : Γ(X, 𝒱.U0)), (∀ k : ℕ, k < n → PowerSeries.coeff k (θ a) = 0) ↔
      a ∈ RingHom.ker (e i) ^ n := hθ0
  have hθs' : ∀ (n : ℕ) (p : PowerSeries R), ∃ a : Γ(X, 𝒱.U0), ∀ k : ℕ, k < n →
      PowerSeries.coeff k (θ a) = PowerSeries.coeff k p := hθs

  have char : ∀ (j : ι) (y : ↥(Spec (.of R))) (𝔮 : ↥(Spec Γ(X, 𝒱.U0))),
      hU0.fromSpec.base 𝔮 = (σ j).base y → ∀ a : Γ(X, 𝒱.U0), a ∈ 𝔮.asIdeal ↔ e j a ∈ y.asIdeal := by
    intro j y 𝔮 hq a
    have h1 : a ∉ 𝔮.asIdeal ↔ hU0.fromSpec.base 𝔮 ∈ X.basicOpen a := by
      rw [← PrimeSpectrum.mem_basicOpen]
      change 𝔮 ∈ PrimeSpectrum.basicOpen a ↔ 𝔮 ∈ hU0.fromSpec ⁻¹ᵁ X.basicOpen a
      rw [hU0.fromSpec_preimage_basicOpen]
      exact Iff.rfl
    have h2 : (σ j).base y ∈ X.basicOpen a ↔ e j a ∉ y.asIdeal := by
      rw [he_app, ← PrimeSpectrum.mem_basicOpen, ← basicOpen_eq_of_affine, Iso.hom_inv_id_apply]
      change y ∈ (σ j) ⁻¹ᵁ X.basicOpen a ↔ _
      rw [Scheme.preimage_basicOpen, Scheme.Hom.appLE, CommRingCat.comp_apply, Scheme.basicOpen_res]
      exact ⟨fun hy => ⟨trivial, hy⟩, fun hy => hy.2⟩
    have h3 := h1.trans (hq ▸ h2)
    constructor
    · intro ha
      by_contra hb
      exact (h3.mpr hb) ha
    · intro hb
      by_contra ha
      exact (h3.mp ha) hb

  have step1 : ∀ (j : ι) (y : ↥(Spec (.of R))) (𝔮 : ↥(Spec Γ(X, 𝒱.U0))),
      hU0.fromSpec.base 𝔮 = (σ j).base y → RingHom.ker (e j) ≤ 𝔮.asIdeal := by
    intro j y 𝔮 hq a ha
    rw [char j y 𝔮 hq a]
    rw [RingHom.mem_ker] at ha
    rw [ha]
    exact Ideal.zero_mem _

  have step1' : ∀ (j : ι) (𝔭 : ↥(Spec Γ(X, 𝒱.U0))), RingHom.ker (e j) ≤ 𝔭.asIdeal →
      hU0.fromSpec.base 𝔭 ∈ Set.range (σ j).base := by
    intro j 𝔭 hp'
    have hsurj := hsurj j
    haveI hprime : (Ideal.map (e j) 𝔭.asIdeal).IsPrime := Ideal.map_isPrime_of_surjective hsurj hp'
    let y : ↥(Spec (.of R)) := ⟨Ideal.map (e j) 𝔭.asIdeal, hprime⟩
    obtain ⟨𝔮, hq⟩ : (σ j).base y ∈ Set.range hU0.fromSpec.base := by
      rw [hU0.range_fromSpec]
      exact h.range_subset j ⟨y, rfl⟩
    refine ⟨y, ?_⟩
    rw [← hq]
    congr 1
    refine PrimeSpectrum.ext (Ideal.ext fun a => ?_)
    rw [char j y 𝔮 hq a]
    change e j a ∈ Ideal.map (e j) 𝔭.asIdeal ↔ a ∈ 𝔭.asIdeal
    rw [← Ideal.mem_comap, Ideal.comap_map_of_surjective _ hsurj]
    constructor
    · intro ha
      obtain ⟨b, hb, c', hc', rfl⟩ := Submodule.mem_sup.mp ha
      exact 𝔭.asIdeal.add_mem hb (hp' (by simp only [Ideal.mem_comap] at hc'; exact hc'))
    · exact fun ha => Submodule.mem_sup_left ha

  let ψ : Γ(X, 𝒱.U0) →+* LaurentSeries R := (HahnSeries.ofPowerSeries ℤ R).comp θ
  let ψ' : Γ(X, 𝒱.U0) ⟶ CommRingCat.of (LaurentSeries R) := CommRingCat.ofHom ψ
  let g : Spec (.of (LaurentSeries R)) ⟶ X := Spec.map ψ' ≫ hU0.fromSpec
  have hg0 : ∀ z, g.base z ∈ 𝒱.U0 := by
    intro z
    have : g.base z ∈ Set.range ⇑hU0.fromSpec := ⟨(Spec.map ψ').base z, (Scheme.Hom.comp_apply _ _ z).symm⟩
    rwa [hU0.range_fromSpec] at this

  have hθI : ∀ a : Γ(X, 𝒱.U0), a ∈ RingHom.ker (e i) → PowerSeries.X ∣ θ a := by
    intro a ha
    rw [PowerSeries.X_dvd_iff, ← PowerSeries.coeff_zero_eq_constantCoeff_apply]
    exact (hθ0' 1 a).mpr (by simpa only [pow_one] using ha) 0 zero_lt_one
  obtain ⟨t₀, ht₀⟩ := hθs' 2 PowerSeries.X
  have ht₀I : t₀ ∈ RingHom.ker (e i) := by
    have := (hθ0' 1 t₀).mp (fun k hk => by
      obtain rfl : k = 0 := by omega
      rw [ht₀ 0 (by norm_num), PowerSeries.coeff_zero_X])
    simpa only [pow_one] using this
  have ht₀unit : IsUnit (ψ t₀) := by
    obtain ⟨u, hu⟩ := (hθI t₀ ht₀I)
    have hu1 : PowerSeries.constantCoeff u = 1 := by
      have := ht₀ 1 (by norm_num)
      rw [hu, PowerSeries.coeff_succ_X_mul, PowerSeries.coeff_one_X, PowerSeries.coeff_zero_eq_constantCoeff_apply]
        at this
      exact this
    have huu : IsUnit u := PowerSeries.isUnit_iff_constantCoeff.mpr (hu1 ▸ isUnit_one)
    change IsUnit (HahnSeries.ofPowerSeries ℤ R (θ t₀))
    rw [hu, map_mul, HahnSeries.ofPowerSeries_X]
    refine IsUnit.mul ?_ (huu.map _)
    exact isUnit_iff_exists_inv.mpr ⟨HahnSeries.single (-1 : ℤ) (1 : R), by
      rw [HahnSeries.single_mul_single, add_neg_cancel, mul_one, HahnSeries.single_zero_one]⟩

  have hg1 : ∀ z, g.base z ∈ 𝒱.U1 := by
    intro z
    by_contra hz
    have hz' : g.base z ∈ (𝒱.U1 : Set X)ᶜ := hz
    rw [h.compl_eq_iUnion, Set.mem_iUnion] at hz'
    obtain ⟨j, y, hy⟩ := hz'
    set 𝔮 : ↥(Spec Γ(X, 𝒱.U0)) := (Spec.map ψ').base z with h𝔮
    have hgz : g.base z = hU0.fromSpec.base 𝔮 := Scheme.Hom.comp_apply _ _ z
    have hq𝔮 : 𝔮.asIdeal = Ideal.comap ψ z.asIdeal := rfl
    have hIj : RingHom.ker (e j) ≤ Ideal.comap ψ z.asIdeal :=
      hq𝔮 ▸ step1 j y 𝔮 (hgz.symm.trans hy.symm)
    by_cases hji : j = i
    · subst hji
      have : ψ t₀ ∈ z.asIdeal := hIj ht₀I
      exact z.isPrime.ne_top (Ideal.eq_top_of_isUnit_mem _ this ht₀unit)
    ·
      have hzP : Ideal.comap (HahnSeries.ofPowerSeries ℤ R) z.asIdeal ≠ ⊤ :=
        (Ideal.comap_isPrime (HahnSeries.ofPowerSeries ℤ R) z.asIdeal).ne_top
      obtain ⟨M, hM, hzM⟩ := Ideal.exists_le_maximal _ hzP
      have hXM : PowerSeries.X ∈ M := by
        by_contra hX
        obtain ⟨w, m, hm, hwm⟩ := hM.exists_inv hX
        have hmu : IsUnit m := by
          rw [PowerSeries.isUnit_iff_constantCoeff]
          have : PowerSeries.constantCoeff m = 1 := by
            have := congrArg PowerSeries.constantCoeff hwm
            simpa using this
          rw [this]; exact isUnit_one
        exact hM.ne_top (Ideal.eq_top_of_isUnit_mem _ hm hmu)
      haveI : (Ideal.comap θ M).IsPrime := Ideal.comap_isPrime θ M
      let 𝔭 : ↥(Spec Γ(X, 𝒱.U0)) := ⟨Ideal.comap θ M, inferInstance⟩
      have hIi𝔭 : RingHom.ker (e i) ≤ 𝔭.asIdeal := fun a ha => by
        change θ a ∈ M
        obtain ⟨u, hu⟩ := hθI a ha
        rw [hu]; exact M.mul_mem_right _ hXM
      have hIj𝔭 : RingHom.ker (e j) ≤ 𝔭.asIdeal := hIj.trans (fun a ha => by
        change θ a ∈ M
        exact hzM ha)
      obtain ⟨yi, hyi⟩ := step1' i 𝔭 hIi𝔭
      obtain ⟨yj, hyj⟩ := step1' j 𝔭 hIj𝔭
      exact Set.disjoint_left.mp (h.pairwise_disjoint hji) ⟨yj, hyj⟩ ⟨yi, hyi⟩
  have hgle : (⊤ : (Spec (.of (LaurentSeries R))).Opens) ≤ g ⁻¹ᵁ (𝒱.U0 ⊓ 𝒱.U1) :=
    fun z _ => ⟨hg0 z, hg1 z⟩

  let E : Γ(X, 𝒱.U0 ⊓ 𝒱.U1) ⟶ CommRingCat.of (LaurentSeries R) :=
    g.appLE (𝒱.U0 ⊓ 𝒱.U1) ⊤ hgle ≫ (Scheme.ΓSpecIso (.of (LaurentSeries R))).hom
  have hE : ∀ a : (𝒱.cover c).A0, E.hom ((𝒱.cover c).ρ0 a) = ψ a := by
    intro a
    change ((X.presheaf.map (homOfLE (inf_le_left : 𝒱.U0 ⊓ 𝒱.U1 ≤ 𝒱.U0)).op ≫
      g.appLE (𝒱.U0 ⊓ 𝒱.U1) ⊤ hgle) ≫ (Scheme.ΓSpecIso (.of (LaurentSeries R))).hom).hom a = ψ a
    rw [Scheme.Hom.map_appLE]
    rw [show g.appLE 𝒱.U0 ⊤ (fun z _ => hg0 z) =
        hU0.fromSpec.appLE 𝒱.U0 ⊤ (by rw [hU0.fromSpec_preimage_self]) ≫ (Spec.map ψ').appLE ⊤ ⊤ le_rfl from
      (Scheme.Hom.appLE_comp_appLE _ _ _ _ _ _ _).symm]
    have h1 : hU0.fromSpec.appLE 𝒱.U0 ⊤ (by rw [hU0.fromSpec_preimage_self]) = (Scheme.ΓSpecIso Γ(X, 𝒱.U0)).inv := by
      rw [Scheme.Hom.appLE, hU0.fromSpec_app_self, Category.assoc, ← Functor.map_comp]
      convert Category.comp_id _
      rfl
    have h2 : (Spec.map ψ').appLE ⊤ ⊤ le_rfl = (Spec.map ψ').appTop := by
      rw [Scheme.Hom.appLE, Scheme.Hom.appTop]
      convert Category.comp_id _
      rfl
      rfl
      rfl
    rw [h1, h2, Category.assoc, Scheme.ΓSpecIso_naturality, Iso.inv_hom_id_assoc]
    rfl
  refine ⟨{ expand := E.hom, expand_algebraMap := fun r => ?_ }, hE, ?_⟩
  · change E.hom (algebraMap R (𝒱.cover c).A01 r) = _
    rw [← (𝒱.cover c).ρ0.commutes r, hE]
    change HahnSeries.ofPowerSeries ℤ R (θ (algebraMap R (𝒱.cover c).A0 r)) = _
    rw [hθC, HahnSeries.ofPowerSeries_C]
  · refine ⟨fun b => ⟨θ b, (hE b).symm⟩, fun n p => ?_, fun n b => ?_⟩
    · obtain ⟨a, ha⟩ := hθs n p
      refine ⟨a, fun k hk => ?_⟩
      change (E.hom ((𝒱.cover c).ρ0 a)).coeff k = _
      rw [hE]
      change (HahnSeries.ofPowerSeries ℤ R (θ a)).coeff k = _
      rw [HahnSeries.ofPowerSeries_apply_coeff]
      exact ha k hk
    · refine Iff.trans (forall₂_congr fun k _ => ?_) (hθ0 n b)
      change (E.hom ((𝒱.cover c).ρ0 b)).coeff k = 0 ↔ _
      rw [hE]
      change (HahnSeries.ofPowerSeries ℤ R (θ b)).coeff k = 0 ↔ _
      rw [HahnSeries.ofPowerSeries_apply_coeff]
