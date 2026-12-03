import Mathlib.Algebra.Lie.BaseChange
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.HopfAlgebra.TensorProduct
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Smooth.Fiber
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.Valuation.Extension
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.TensorProduct
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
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
import Mathlib.Analysis.Normed.Field.Dense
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
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.RingedSpace.OpenImmersion
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.TensorProduct
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Etale.Locus
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Equalizer
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Kaehler.TensorProduct
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.Smooth.Local
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_isSmoothAt_of_isSmoothAt_fiber

set_option autoImplicit false
set_option maxHeartbeats 3200000
set_option synthInstance.maxHeartbeats 400000

universe u

open TensorProduct

namespace PtwiseSmooth

theorem includeRight_surjective_of_residueField (Rp Sq : Type u) [CommRing Rp] [IsLocalRing Rp] [CommRing Sq]
    [Algebra Rp Sq] :
    Function.Surjective (Algebra.TensorProduct.includeRight :
      Sq →ₐ[Rp] IsLocalRing.ResidueField Rp ⊗[Rp] Sq) := by
  intro z
  induction z using TensorProduct.induction_on with
  | zero => exact ⟨0, map_zero _⟩
  | tmul c t =>
    obtain ⟨a, rfl⟩ := IsLocalRing.residue_surjective c
    refine ⟨a • t, ?_⟩
    rw [map_smul, Algebra.TensorProduct.includeRight_apply, TensorProduct.smul_tmul', Algebra.smul_def, mul_one]
    rfl
  | add x y hx hy =>
    obtain ⟨s, rfl⟩ := hx; obtain ⟨t, rfl⟩ := hy
    exact ⟨s + t, map_add _ _ _⟩

end PtwiseSmooth

open PtwiseSmooth in
theorem solution
    {R S : Type u} [CommRing R] [CommRing S] [Algebra R S] [Module.Flat R S] [Algebra.FinitePresentation R S]
    (p : Ideal R) [p.IsPrime] (q : Ideal S) [q.IsPrime] [q.LiesOver p]
    (Q : Ideal (p.Fiber S)) [Q.IsPrime]
    (hQ : Q.comap (Algebra.TensorProduct.includeRight : S →ₐ[R] p.Fiber S).toRingHom = q)
    [Algebra.IsSmoothAt p.ResidueField Q] :
    Algebra.IsSmoothAt R q := by
  classical

  let Rp := Localization.AtPrime p
  let Sp := Localization (Algebra.algebraMapSubmonoid S p.primeCompl)
  let Sq := Localization.AtPrime q
  letI instRpSq : Algebra Rp Sq := Localization.AtPrime.algebraOfLiesOver p q
  have hle : Algebra.algebraMapSubmonoid S p.primeCompl ≤ q.primeCompl := by
    rintro _ ⟨x, hx, rfl⟩ h
    apply hx
    have : x ∈ q.under R := Ideal.mem_comap.mpr h
    rwa [← Ideal.over_def q p] at this
  let f : Sp →ₐ[S] Sq := IsLocalization.liftAlgHom (M := Algebra.algebraMapSubmonoid S p.primeCompl)
    (f := Algebra.ofId S Sq) (fun y => IsLocalization.map_units Sq ⟨y.1, hle y.2⟩)
  letI instSpSq : Algebra Sp Sq := f.toRingHom.toAlgebra
  haveI : IsScalarTower S Sp Sq := IsScalarTower.of_algebraMap_eq fun s => (f.commutes s).symm
  haveI : IsScalarTower R Sp Sq := IsScalarTower.to₁₃₄ R S Sp Sq
  haveI : IsLocalization (Algebra.algebraMapSubmonoid Sp q.primeCompl) Sq :=
    IsLocalization.isLocalization_of_submonoid_le Sp Sq (Algebra.algebraMapSubmonoid S p.primeCompl) q.primeCompl hle
  haveI : Algebra.IsPushout R Rp S Sp := (Algebra.isPushout_of_isLocalization p.primeCompl Rp S Sp).symm
  haveI : Algebra.FinitePresentation Rp Sp := Algebra.FinitePresentation.equiv (Algebra.IsPushout.equiv R Rp S Sp)

  letI instSF : Algebra S (p.Fiber S) := Algebra.TensorProduct.rightAlgebra
  let T : Type u := (p.Fiber S) ⊗[S] Sq
  let M : Submonoid (p.Fiber S) := Algebra.algebraMapSubmonoid (p.Fiber S) q.primeCompl
  haveI : IsLocalization M T := IsLocalization.tensor Sq q.primeCompl
  have halg : ∀ s : S, algebraMap S (p.Fiber S) s = (Algebra.TensorProduct.includeRight : S →ₐ[R] p.Fiber S) s :=
    fun _ => rfl
  have hMQ : Disjoint (M : Set (p.Fiber S)) (Q : Set (p.Fiber S)) := by
    rw [Set.disjoint_left]
    rintro _ ⟨s, hs, rfl⟩ hsQ
    apply hs
    rw [← hQ]
    exact hsQ
  haveI hQT : (Q.map (algebraMap (p.Fiber S) T)).IsPrime := IsLocalization.isPrime_of_isPrime_disjoint M T Q ‹_› hMQ
  haveI : Nontrivial T := nontrivial_of_ne 0 1 fun h =>
    hQT.ne_top ((Ideal.eq_top_iff_one _).mpr (by rw [← h]; exact Ideal.zero_mem _))

  let κ := p.ResidueField
  let e : κ ⊗[R] S ≃ₐ[S] S ⊗[R] κ := { Algebra.TensorProduct.comm R κ S with commutes' := fun _ => rfl }
  let e₁ : T ≃ₐ[S] Sq ⊗[S] (κ ⊗[R] S) := Algebra.TensorProduct.comm S (κ ⊗[R] S) Sq
  let e₂ : Sq ⊗[S] (κ ⊗[R] S) ≃ₐ[S] Sq ⊗[S] (S ⊗[R] κ) :=
    Algebra.TensorProduct.congr (AlgEquiv.refl : Sq ≃ₐ[S] Sq) e
  let e₃ : Sq ⊗[S] (S ⊗[R] κ) ≃ₐ[S] Sq ⊗[R] κ := Algebra.TensorProduct.cancelBaseChange R S S Sq κ
  let e₄ : Sq ⊗[R] κ ≃ₐ[R] κ ⊗[R] Sq := Algebra.TensorProduct.comm R Sq κ
  let e₅ : κ ⊗[R] Sq ≃ₐ[R] κ ⊗[Rp] Sq := Algebra.TensorProduct.equivOfCompatibleSMul Rp R R κ Sq
  let e' : T ≃ₐ[R] κ ⊗[Rp] Sq :=
    (((e₁.trans e₂).trans e₃).restrictScalars R).trans (e₄.trans e₅)
  haveI : IsLocalRing T := by
    refine IsLocalRing.of_surjective' (e'.symm.toRingEquiv.toRingHom.comp
      (Algebra.TensorProduct.includeRight (R := Rp) (A := κ) (B := Sq)).toRingHom) ?_
    exact e'.symm.surjective.comp (includeRight_surjective_of_residueField Rp Sq)

  let P : Ideal (p.Fiber S) := (IsLocalRing.maximalIdeal T).comap (algebraMap (p.Fiber S) T)
  haveI hP : P.IsPrime := Ideal.comap_isPrime _ _
  have hQP : Q ≤ P := le_trans Ideal.le_comap_map (Ideal.comap_mono (IsLocalRing.le_maximalIdeal hQT.ne_top))
  have hMP : Disjoint (M : Set (p.Fiber S)) (P : Set (p.Fiber S)) := by
    rw [Set.disjoint_left]
    intro y hy hyP
    exact (IsLocalRing.mem_maximalIdeal _).mp hyP (IsLocalization.map_units T ⟨y, hy⟩)
  have hPq : P.comap (Algebra.TensorProduct.includeRight : S →ₐ[R] p.Fiber S).toRingHom = q := by
    apply le_antisymm
    · intro s hs
      by_contra hsq
      exact Set.disjoint_left.mp hMP ⟨s, hsq, rfl⟩ hs
    · rw [← hQ]
      exact Ideal.comap_mono hQP
  have hPQ : P = Q := by
    have h := (PrimeSpectrum.preimageEquivFiber R S ⟨p, ‹_›⟩).symm.injective
      (a₁ := ⟨P, hP⟩) (a₂ := ⟨Q, ‹_›⟩) (Subtype.ext (PrimeSpectrum.ext (hPq.trans hQ.symm)))
    exact congrArg PrimeSpectrum.asIdeal h

  haveI : IsLocalization.AtPrime T Q := by
    refine IsLocalization.of_le M Q.primeCompl (fun y hy hyQ => Set.disjoint_left.mp hMQ hy hyQ) ?_
    intro y hy
    by_contra h
    apply hy
    rw [← hPQ]
    exact (IsLocalRing.mem_maximalIdeal _).mpr h

  haveI : IsScalarTower κ (p.Fiber S) T := inferInstance
  let eQ : Localization.AtPrime Q ≃ₐ[p.Fiber S] T :=
    IsLocalization.algEquiv Q.primeCompl (Localization.AtPrime Q) T
  have hsm : Algebra.FormallySmooth κ (Localization.AtPrime Q) := ‹Algebra.IsSmoothAt κ Q›
  haveI : Algebra.FormallySmooth κ T :=
    @Algebra.FormallySmooth.of_equiv κ _ (Localization.AtPrime Q) T _ _ _ _ hsm (eQ.restrictScalars κ)

  have hcomm : ((e' : T →ₐ[R] κ ⊗[Rp] Sq).comp (IsScalarTower.toAlgHom R κ T)).comp (IsScalarTower.toAlgHom R R κ) =
      ((IsScalarTower.toAlgHom R κ (κ ⊗[Rp] Sq))).comp (IsScalarTower.toAlgHom R R κ) := by
    ext
  have hcomm' : (e' : T →ₐ[R] κ ⊗[Rp] Sq).comp (IsScalarTower.toAlgHom R κ T) = IsScalarTower.toAlgHom R κ (κ ⊗[Rp] Sq) :=
    Ideal.ResidueField.algHom_ext hcomm
  let e'' : T ≃ₐ[κ] κ ⊗[Rp] Sq :=
    AlgEquiv.ofRingEquiv (f := e'.toRingEquiv) (fun c => congrArg (fun g => g c) hcomm')
  haveI : Algebra.FormallySmooth (IsLocalRing.ResidueField Rp) (IsLocalRing.ResidueField Rp ⊗[Rp] Sq) :=
    @Algebra.FormallySmooth.of_equiv κ _ T (κ ⊗[Rp] Sq) _ _ _ _ ‹Algebra.FormallySmooth κ T› e''

  haveI : IsScalarTower Rp Sp Sq := IsScalarTower.of_algebraMap_eq' (IsLocalization.ringHom_ext p.primeCompl (by
    rw [RingHom.comp_assoc, ← IsScalarTower.algebraMap_eq R Rp Sp, ← IsScalarTower.algebraMap_eq R Sp Sq,
      ← IsScalarTower.algebraMap_eq R Rp Sq]))
  haveI : Algebra.FormallySmooth Rp Sq :=
    Algebra.FormallySmooth.of_formallySmooth_residueField_tensor (Algebra.algebraMapSubmonoid Sp q.primeCompl)
  exact Algebra.FormallySmooth.comp R Rp Sq

end S_Algebra_isSmoothAt_of_isSmoothAt_fiber
end P2MW

-- merged from Theorems/Thm_Algebra_isSmoothAt_of_isSmoothAt_fiber.lean
section
set_option autoImplicit false

universe u

theorem Algebra.isSmoothAt_of_isSmoothAt_fiber
    {R S : Type u} [CommRing R] [CommRing S] [Algebra R S] [Module.Flat R S] [Algebra.FinitePresentation R S]
    (p : Ideal R) [p.IsPrime] (q : Ideal S) [q.IsPrime] [q.LiesOver p]
    (Q : Ideal (p.Fiber S)) [Q.IsPrime]
    (hQ : Q.comap (Algebra.TensorProduct.includeRight : S →ₐ[R] p.Fiber S).toRingHom = q)
    [Algebra.IsSmoothAt p.ResidueField Q] :
    Algebra.IsSmoothAt R q := by p2m_exact_reverting @_root_.P2MW.S_Algebra_isSmoothAt_of_isSmoothAt_fiber.solution

end
