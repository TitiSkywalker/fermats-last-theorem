import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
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
import Mathlib.LinearAlgebra.Dimension.Torsion.Finite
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_HeckeModule_IharaDataAt
import Theorems.Thm_IharaTower_iharaClauseAt_and_isIharaDataAt_cornerRung
namespace P2MW.S_IharaTower_iharaClauseAt_cornerRung_one

set_option autoImplicit false

open IharaLemma IharaTower IharaTower.RungAssembly in

theorem solution
    {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪]
    {V V' : Type} [AddCommGroup V] [Module 𝒪 V] [AddCommGroup V'] [Module 𝒪 V']
    {𝕋 𝕋' : Type} [CommRing 𝕋] [CommRing 𝕋'] [Algebra 𝒪 𝕋] [Algebra 𝒪 𝕋']
    [Module 𝕋 V] [Module 𝕋' V'] [IsScalarTower 𝒪 𝕋 V] [IsScalarTower 𝒪 𝕋' V']
    (S : IdempotentSplitting 𝕋) (S' : IdempotentSplitting 𝕋') (i₀ : Fin S.n) (i₀' : Fin S'.n)
    (P : IharaTower.LevelPairing (𝒪 := 𝒪) (S.CornerRing i₀) ↥(cornerSubmodule (M := V) (S.e i₀)))
    (P' : IharaTower.LevelPairing (𝒪 := 𝒪) (S'.CornerRing i₀') ↥(cornerSubmodule (M := V') (S'.e i₀')))
    (iα : ↥(cornerSubmodule (M := V) (S.e i₀)) →ₗ[𝒪] ↥(cornerSubmodule (M := V') (S'.e i₀')))
    (jα : ↥(cornerSubmodule (M := V') (S'.e i₀')) →ₗ[𝒪] ↥(cornerSubmodule (M := V) (S.e i₀)))
    (Δ₀ : S.CornerRing i₀)
    (hadj : ∀ (m' : ↥(cornerSubmodule (M := V') (S'.e i₀'))) (m : ↥(cornerSubmodule (M := V) (S.e i₀))),
      P.B (jα m') m = P'.B m' (iα m))
    (hji : ∀ m : ↥(cornerSubmodule (M := V) (S.e i₀)), jα (iα m) = Δ₀ • m)
    (res : S'.CornerRing i₀' →ₐ[𝒪] S.CornerRing i₀) (πT : S.CornerRing i₀ →ₐ[𝒪] 𝒪)
    [Module.Finite 𝒪 ↥(cornerSubmodule (M := V) (S.e i₀))]
    [Module.Free 𝒪 ↥(cornerSubmodule (M := V) (S.e i₀))]
    [Module.Finite 𝒪 ↥(cornerSubmodule (M := V') (S'.e i₀'))]
    [Module.Free 𝒪 ↥(cornerSubmodule (M := V') (S'.e i₀'))]
    {ϖ : 𝒪} (hϖ : Irreducible ϖ)
    (hres : ∀ (v : ↥(cornerSubmodule (M := V) (S.e i₀))) (x : ↥(cornerSubmodule (M := V') (S'.e i₀'))),
      iα v = ϖ • x → ∃ v₁, v = ϖ • v₁)
    (hjeq : ∀ (t' : S'.CornerRing i₀') (m' : ↥(cornerSubmodule (M := V') (S'.e i₀'))), jα (t' • m') = res t' • jα m')
    (hsat' : ∀ (a : 𝒪) (m' : ↥(cornerSubmodule (M := V') (S'.e i₀'))), a ≠ 0 →
      a • m' ∈ (RingHom.ker (πT.comp res) • ⊤ :
        Submodule (S'.CornerRing i₀') ↥(cornerSubmodule (M := V') (S'.e i₀'))).restrictScalars 𝒪 →
      m' ∈ (RingHom.ker (πT.comp res) • ⊤ :
        Submodule (S'.CornerRing i₀') ↥(cornerSubmodule (M := V') (S'.e i₀'))).restrictScalars 𝒪)
    (hrank : Module.finrank 𝒪
        ((Submodule.torsionBySet (S'.CornerRing i₀') ↥(cornerSubmodule (M := V') (S'.e i₀'))
          ↑(RingHom.ker (πT.comp res))).restrictScalars 𝒪)
      ≤ Module.finrank 𝒪
        ((Submodule.torsionBySet (S.CornerRing i₀) ↥(cornerSubmodule (M := V) (S.e i₀))
          ↑(RingHom.ker πT)).restrictScalars 𝒪)) :
    Submodule.map iα ((Submodule.torsionBySet (S.CornerRing i₀) ↥(cornerSubmodule (M := V) (S.e i₀))
        ↑(RingHom.ker πT)).restrictScalars 𝒪) =
      (Submodule.torsionBySet (S'.CornerRing i₀') ↥(cornerSubmodule (M := V') (S'.e i₀'))
        ↑(RingHom.ker (πT.comp res))).restrictScalars 𝒪 ∧
    ∃ L : LegDatum (T := S.CornerRing i₀) (T' := S'.CornerRing i₀')
        (M := ↥(cornerSubmodule (M := V) (S.e i₀))) (M' := ↥(cornerSubmodule (M := V') (S'.e i₀'))) (𝒪 := 𝒪) P P' 1,
      L.iLeg = ![iα] ∧ L.jLeg = ![jα] ∧ L.table = ![![Δ₀]] ∧
      IharaTower.IharaClauseAt (IharaTower.cornerRung S S' i₀ i₀' P P' L ![1] res) πT (πT.comp res) ∧
      IharaTower.IsIharaDataAt (IharaTower.cornerRung S S' i₀ i₀' P P' L ![1] res) πT (πT.comp res) := by
  let L : LegDatum (T := S.CornerRing i₀) (T' := S'.CornerRing i₀')
      (M := ↥(cornerSubmodule (M := V) (S.e i₀))) (M' := ↥(cornerSubmodule (M := V') (S'.e i₀'))) (𝒪 := 𝒪) P P' 1 :=
    ⟨![iα], ![jα], fun k m' m => by fin_cases k; exact hadj m' m, ![![Δ₀]],
      fun k k' m => by fin_cases k; fin_cases k'; simpa using hji m⟩
  have hiComb : ∀ v, iComb L ![1] v = iα v := fun v => by
    simp [iComb, L]
  have hjComb : ∀ m', jComb L ![1] m' = jα m' := fun m' => by
    simp [jComb, L]
  have key := IharaTower.iharaClauseAt_and_isIharaDataAt_cornerRung S S' i₀ i₀' P P' L ![1] res πT hϖ
    (fun v x h => hres v x (by rwa [hiComb] at h))
    (fun t' m' => by rw [hjComb, hjComb, hjeq]) hsat' hrank
  refine ⟨?_, L, rfl, rfl, rfl, key.1, key.2⟩
  have h1 := key.1
  rw [IharaTower.IharaClauseAt, IharaTower.cornerRung_i] at h1
  have hext : iComb L ![1] = iα := LinearMap.ext hiComb
  rwa [hext] at h1
