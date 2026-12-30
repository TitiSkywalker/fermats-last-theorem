module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Localization
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Quotient
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.Presentation.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Convex.SimplicialComplex.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Hypergraph.Basic
import Mathlib.Combinatorics.Quiver.Subquiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Nilpotent
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.ExteriorAlgebra.OfAlternating
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Definability
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.SlashInvariantForms
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Shrink
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Coalgebra.MulOpposite
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.HopfAlgebra.Quotient
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Data.TreeSet.Raw.Basic
import Std.Http.Data.Headers
import Std.Sat.AIG.Basic
import Std.Sat.CNF.Basic
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_PDivisibleGroup_Basic
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped TensorProduct
open Coalgebra Bialgebra WithConv

universe u v w x

namespace PDivisibleGroup.Hopf

section NSMulBialg

variable (R : Type u) [CommRing R] (A : Type v) [CommRing A] [Bialgebra R A]

theorem nsmulAlgHom_comp_nsmulAlgHom (m n : ℕ) :
    (nsmulAlgHom R A m).comp (nsmulAlgHom R A n) = nsmulAlgHom R A (m * n) := by
  rw [nsmulAlgHom_mul]
  apply WithConv.toConv_injective
  rw [toConv_ofConv]
  exact (toConv_pow_eq_toConv_comp_nsmulAlgHom (nsmulAlgHom R A m) n).symm

theorem nsmulAlgHom_nsmulAlgHom_apply (m n : ℕ) (a : A) :
    nsmulAlgHom R A m (nsmulAlgHom R A n a) = nsmulAlgHom R A (m * n) a :=
  DFunLike.congr_fun (nsmulAlgHom_comp_nsmulAlgHom R A m n) a

variable [Coalgebra.IsCocomm R A]

noncomputable def nsmulBialgHom (n : ℕ) : A →ₐc[R] A := ((toConv (BialgHom.id R A)) ^ n).ofConv

theorem toAlgHom_nsmulBialgHom (n : ℕ) :
    (nsmulBialgHom R A n : A →ₐ[R] A) = nsmulAlgHom R A n := by
  have h := BialgHom.toAlgHom_convPow (toConv (BialgHom.id R A)) n
  apply WithConv.toConv_injective
  exact h

@[simp] theorem nsmulBialgHom_apply (n : ℕ) (a : A) : nsmulBialgHom R A n a = nsmulAlgHom R A n a :=
  DFunLike.congr_fun (toAlgHom_nsmulBialgHom R A n) a

theorem map_comp_comulAlgHom_nsmulAlgHom (n : ℕ) :
    (Algebra.TensorProduct.map (nsmulAlgHom R A n) (nsmulAlgHom R A n)).comp (comulAlgHom R A) =
      (comulAlgHom R A).comp (nsmulAlgHom R A n) := by
  have h := BialgHom.map_comp_comulAlgHom (nsmulBialgHom R A n)
  rw [toAlgHom_nsmulBialgHom] at h
  exact h

end NSMulBialg

section OneStep

variable {R : Type u} [CommRing R] {A : Type v} [CommRing A] [Bialgebra R A]
variable {B : Type w} [CommRing B] [Bialgebra R B]

theorem counit_bialgHom_apply (π : A →ₐc[R] B) (a : A) : counit (R := R) (π a) = counit (R := R) a :=
  CoalgHomClass.counit_comp_apply π a

theorem map_augIdeal_le (π : A →ₐc[R] B) : (augIdeal R A).map (π : A →ₐ[R] B) ≤ augIdeal R B := by
  rw [Ideal.map_le_iff_le_comap]
  intro a ha
  change π a ∈ augIdeal R B
  rw [mem_augIdeal_iff, counit_bialgHom_apply, (mem_augIdeal_iff R A a).1 ha]

theorem map_augIdeal_of_surjective (π : A →ₐc[R] B) (hπ : Function.Surjective π) :
    (augIdeal R A).map (π : A →ₐ[R] B) = augIdeal R B := by
  refine le_antisymm (map_augIdeal_le π) fun b hb => ?_
  obtain ⟨a, rfl⟩ := hπ b
  have ha : a - algebraMap R A (counit (R := R) a) ∈ augIdeal R A :=
    sub_algebraMap_counit_mem_augIdeal R A a
  have hb0 : counit (R := R) a = 0 := by rwa [mem_augIdeal_iff, counit_bialgHom_apply] at hb
  have : (π : A →ₐ[R] B) (a - algebraMap R A (counit (R := R) a)) = π a := by
    rw [hb0, map_zero, sub_zero]; rfl
  rw [← this]
  exact Ideal.mem_map_of_mem _ ha

theorem bialgHom_mem_augIdeal (π : A →ₐc[R] B) {a : A} (ha : a ∈ augIdeal R A) : π a ∈ augIdeal R B := by
  rw [mem_augIdeal_iff, counit_bialgHom_apply, (mem_augIdeal_iff R A a).1 ha]

theorem map_torsionIdeal_le (π : A →ₐc[R] B) (n : ℕ) :
    (torsionIdeal R A n).map (π : A →ₐ[R] B) ≤ torsionIdeal R B n := by
  rw [torsionIdeal, Ideal.map_le_iff_le_comap, Ideal.map_le_iff_le_comap]
  intro a ha
  change π (nsmulAlgHom R A n a) ∈ torsionIdeal R B n
  rw [← nsmulAlgHom_bialgHom_apply]
  exact nsmulAlgHom_mem_torsionIdeal R B (bialgHom_mem_augIdeal π ha) n

theorem map_torsionIdeal_of_surjective (π : A →ₐc[R] B) (hπ : Function.Surjective π) (n : ℕ) :
    (torsionIdeal R A n).map (π : A →ₐ[R] B) = torsionIdeal R B n := by
  refine le_antisymm (map_torsionIdeal_le π n) ?_
  rw [torsionIdeal, ← map_augIdeal_of_surjective π hπ, Ideal.map_le_iff_le_comap,
    Ideal.map_le_iff_le_comap]
  intro a ha
  change nsmulAlgHom R B n (π a) ∈ (torsionIdeal R A n).map (π : A →ₐ[R] B)
  rw [nsmulAlgHom_bialgHom_apply]
  exact Ideal.mem_map_of_mem _ (nsmulAlgHom_mem_torsionIdeal R A ha n)

theorem torsionIdeal_mul_le (m n : ℕ) : torsionIdeal R A (m * n) ≤ torsionIdeal R A m := by
  rw [torsionIdeal, Ideal.map_le_iff_le_comap]
  intro a ha
  change nsmulAlgHom R A (m * n) a ∈ torsionIdeal R A m
  rw [← nsmulAlgHom_nsmulAlgHom_apply]
  exact nsmulAlgHom_mem_torsionIdeal R A (nsmulAlgHom_mem_augIdeal R A ha n) m

theorem torsionIdeal_le_of_dvd {m n : ℕ} (h : m ∣ n) : torsionIdeal R A n ≤ torsionIdeal R A m := by
  obtain ⟨c, rfl⟩ := h
  exact torsionIdeal_mul_le m c

theorem nsmulAlgHom_eq_of_ker_eq_torsionIdeal (π : A →ₐc[R] B) (hπ : Function.Surjective π) (n : ℕ)
    (hker : RingHom.ker (π : A →ₐ[R] B) = torsionIdeal R A n) :
    nsmulAlgHom R B n = (Algebra.ofId R B).comp (counitAlgHom R B) := by
  refine AlgHom.ext fun b => ?_
  obtain ⟨a, rfl⟩ := hπ b
  have hdec : a = algebraMap R _ (counit (R := R) a) + (a - algebraMap R _ (counit (R := R) a)) := by
    abel
  have hkill : π (nsmulAlgHom R A n (a - algebraMap R _ (counit (R := R) a))) = 0 := by
    have hmem : nsmulAlgHom R A n (a - algebraMap R _ (counit (R := R) a)) ∈
        RingHom.ker (π : A →ₐ[R] B) := by
      rw [hker]
      exact nsmulAlgHom_mem_torsionIdeal R A (sub_algebraMap_counit_mem_augIdeal R A a) n
    exact hmem
  rw [nsmulAlgHom_bialgHom_apply]
  conv_lhs => rw [hdec]
  rw [map_add, map_add, nsmulAlgHom_algebraMap, hkill, add_zero, AlgHom.comp_apply, Algebra.ofId_apply,
    Bialgebra.counitAlgHom_apply, counit_bialgHom_apply]
  exact (π : A →ₐ[R] B).commutes _

theorem nsmulAlgHom_apply_of_ker_eq_torsionIdeal (π : A →ₐc[R] B) (hπ : Function.Surjective π) (n : ℕ)
    (hker : RingHom.ker (π : A →ₐ[R] B) = torsionIdeal R A n) (b : B) :
    nsmulAlgHom R B n b = algebraMap R B (counit (R := R) b) := by
  rw [nsmulAlgHom_eq_of_ker_eq_torsionIdeal π hπ n hker]
  rfl

theorem torsionIdeal_eq_bot_of_ker_eq_torsionIdeal (π : A →ₐc[R] B) (hπ : Function.Surjective π)
    (n : ℕ) (hker : RingHom.ker (π : A →ₐ[R] B) = torsionIdeal R A n) :
    torsionIdeal R B n = ⊥ := by
  rw [← le_bot_iff, torsionIdeal, Ideal.map_le_iff_le_comap]
  intro b hb
  change nsmulAlgHom R B n b ∈ (⊥ : Ideal B)
  rw [nsmulAlgHom_apply_of_ker_eq_torsionIdeal π hπ n hker, (mem_augIdeal_iff R B b).1 hb, map_zero]
  exact Ideal.zero_mem _

theorem comp_injective_of_surjective (π : A →ₐc[R] B) (hπ : Function.Surjective π)
    {L : Type x} [Semiring L] [Algebra R L] :
    Function.Injective fun g : B →ₐ[R] L => g.comp (π : A →ₐ[R] B) := by
  intro g g' hgg'
  refine AlgHom.ext fun b => ?_
  obtain ⟨a, rfl⟩ := hπ b
  exact DFunLike.congr_fun hgg' a

theorem exists_comp_eq_of_pow_eq_one (π : A →ₐc[R] B) (hπ : Function.Surjective π) (n : ℕ)
    (hker : RingHom.ker (π : A →ₐ[R] B) = torsionIdeal R A n)
    {L : Type x} [CommRing L] [Algebra R L] (f : WithConv (A →ₐ[R] L)) (hf : f ^ n = 1) :
    ∃ g : B →ₐ[R] L, g.comp (π : A →ₐ[R] B) = f.ofConv := by
  have hle : RingHom.ker (π : A →ₐ[R] B).toRingHom ≤ RingHom.ker f.ofConv.toRingHom := by
    intro a ha
    have ha' : a ∈ torsionIdeal R A n := by
      rw [← hker]
      exact ha
    exact apply_eq_zero_of_mem_torsionIdeal_of_pow_eq_one R A f n hf ha'
  exact ⟨AlgHom.liftOfSurjective (π : A →ₐ[R] B) hπ f.ofConv hle, AlgHom.liftOfSurjective_comp _ _ _ _⟩

end OneStep

end PDivisibleGroup.Hopf

namespace PDivisibleGroup.Tower

variable {R : Type u} [CommRing R] {L : ℕ → Type v} [∀ w, CommRing (L w)] [∀ w, HopfAlgebra R (L w)]

noncomputable def transitionLE (t : ∀ w, L (w + 1) →ₐc[R] L w) (v : ℕ) : ∀ u : ℕ, L (v + u) →ₐc[R] L v
  | 0 => BialgHom.id R (L v)
  | u + 1 => (transitionLE t v u).comp (t (v + u))

variable (t : ∀ w, L (w + 1) →ₐc[R] L w)

@[simp] theorem transitionLE_zero (v : ℕ) : transitionLE t v 0 = BialgHom.id R (L v) := rfl

theorem transitionLE_succ (v u : ℕ) : transitionLE t v (u + 1) = (transitionLE t v u).comp (t (v + u)) := rfl

theorem transitionLE_succ_apply (v u : ℕ) (a : L (v + u + 1)) :
    transitionLE t v (u + 1) a = transitionLE t v u (t (v + u) a) := rfl

@[simp] theorem transitionLE_one (v : ℕ) : transitionLE t v 1 = t v := by
  rw [transitionLE_succ, transitionLE_zero]
  rfl

theorem counit_transitionLE (v u : ℕ) (a : L (v + u)) :
    counit (R := R) (transitionLE t v u a) = counit (R := R) a :=
  Hopf.counit_bialgHom_apply _ a

theorem transitionLE_surjective (ht : ∀ w, Function.Surjective (t w)) (v : ℕ) :
    ∀ u, Function.Surjective (transitionLE t v u)
  | 0 => Function.surjective_id
  | u + 1 => by
    rw [transitionLE_succ, BialgHom.coe_comp]
    exact (transitionLE_surjective ht v u).comp (ht (v + u))

section Exactness

variable {t} {p : ℕ}
variable (ht : ∀ w, Function.Surjective (t w))
  (hkerL : ∀ w, RingHom.ker (t w) = Hopf.torsionIdeal R (L (w + 1)) (p ^ w))

include ht hkerL

theorem nsmulAlgHom_pow_apply (w : ℕ) (b : L w) :
    Hopf.nsmulAlgHom R (L w) (p ^ w) b = algebraMap R (L w) (counit (R := R) b) :=
  Hopf.nsmulAlgHom_apply_of_ker_eq_torsionIdeal (t w) (ht w) (p ^ w) (hkerL w) b

theorem torsionIdeal_pow_self (w : ℕ) : Hopf.torsionIdeal R (L w) (p ^ w) = ⊥ :=
  Hopf.torsionIdeal_eq_bot_of_ker_eq_torsionIdeal (t w) (ht w) (p ^ w) (hkerL w)

theorem ker_transitionLE (v : ℕ) :
    ∀ u, RingHom.ker (transitionLE t v u) = Hopf.torsionIdeal R (L (v + u)) (p ^ v)
  | 0 => by
    show RingHom.ker (BialgHom.id R (L v)) = Hopf.torsionIdeal R (L v) (p ^ v)
    rw [torsionIdeal_pow_self ht hkerL v]
    ext a
    rw [RingHom.mem_ker, Ideal.mem_bot]
    rfl
  | u + 1 => by
    have ih := ker_transitionLE v u
    show RingHom.ker (transitionLE t v (u + 1)) = Hopf.torsionIdeal R (L (v + u + 1)) (p ^ v)
    change RingHom.ker ((transitionLE t v u : L (v + u) →ₐ[R] L v).toRingHom.comp
        (t (v + u) : L (v + u + 1) →ₐ[R] L (v + u)).toRingHom) = _
    rw [← RingHom.comap_ker]
    change Ideal.comap (t (v + u) : L (v + u + 1) →ₐ[R] L (v + u)) (RingHom.ker (transitionLE t v u)) = _
    rw [ih, ← Hopf.map_torsionIdeal_of_surjective (t (v + u)) (ht (v + u)) (p ^ v),
      Ideal.comap_map_of_surjective (t (v + u) : L (v + u + 1) →ₐ[R] L (v + u)) (ht (v + u))]
    refine le_antisymm (sup_le le_rfl ?_) le_sup_left
    intro a ha
    have ha' : a ∈ RingHom.ker (t (v + u)) := ha
    rw [hkerL (v + u)] at ha'
    exact Hopf.torsionIdeal_le_of_dvd (pow_dvd_pow p (Nat.le_add_right v u)) ha'

end Exactness

section OfLE

noncomputable def levelCast : ∀ {n m : ℕ}, n = m → (L n ≃ₐc[R] L m)
  | _, _, rfl => BialgEquiv.refl R _

@[simp] theorem levelCast_rfl (n : ℕ) : (levelCast rfl : L n ≃ₐc[R] L n) = BialgEquiv.refl R (L n) := rfl

noncomputable def transitionOfLE (a : ℕ) : ∀ b : ℕ, a ≤ b → (L b →ₐc[R] L a)
  | 0, h => ((levelCast (Nat.le_zero.1 h).symm : L 0 ≃ₐc[R] L a) : L 0 →ₐc[R] L a)
  | b + 1, h =>
    if hab : a = b + 1 then ((levelCast hab : L a ≃ₐc[R] L (b + 1)).symm : L (b + 1) →ₐc[R] L a)
    else (transitionOfLE a b (by omega)).comp (t b)

theorem transitionOfLE_self (a : ℕ) (h : a ≤ a) : transitionOfLE t a a h = BialgHom.id R (L a) := by
  cases a with
  | zero => rfl
  | succ a =>
    show (if hab : a + 1 = a + 1 then _ else _) = _
    rw [dif_pos rfl]
    rfl

theorem transitionOfLE_succ (a b : ℕ) (hab : a ≤ b) (h : a ≤ b + 1) :
    transitionOfLE t a (b + 1) h = (transitionOfLE t a b hab).comp (t b) := by
  show (if hab : a = b + 1 then _ else _) = _
  rw [dif_neg (by omega)]

theorem transitionOfLE_succ_self (a : ℕ) (h : a ≤ a + 1) : transitionOfLE t a (a + 1) h = t a := by
  rw [transitionOfLE_succ t a a le_rfl h, transitionOfLE_self]
  rfl

theorem transitionOfLE_eq_comp_left (a : ℕ) :
    ∀ (b : ℕ) (h : a + 1 ≤ b), transitionOfLE t a b (by omega) = (t a).comp (transitionOfLE t (a + 1) b h)
  | 0, h => absurd h (by omega)
  | b + 1, h => by
    by_cases hab : a = b
    · subst hab
      rw [transitionOfLE_succ_self, transitionOfLE_self]
      rfl
    · rw [transitionOfLE_succ t a b (by omega), transitionOfLE_succ t (a + 1) b (by omega),
        transitionOfLE_eq_comp_left a b (by omega)]
      rfl

theorem transitionLE_eq_transitionOfLE (a : ℕ) :
    ∀ u : ℕ, transitionLE t a u = transitionOfLE t a (a + u) (Nat.le_add_right a u)
  | 0 => (transitionOfLE_self t a le_rfl).symm
  | u + 1 => by
    rw [transitionLE_succ, transitionLE_eq_transitionOfLE a u]
    exact (transitionOfLE_succ t a (a + u) (Nat.le_add_right a u) _).symm

theorem transitionOfLE_surjective (ht : ∀ w, Function.Surjective (t w)) (a : ℕ) :
    ∀ (b : ℕ) (h : a ≤ b), Function.Surjective (transitionOfLE t a b h)
  | 0, h => by
    obtain rfl : a = 0 := Nat.le_zero.1 h
    exact Function.surjective_id
  | b + 1, h => by
    by_cases hab : a = b + 1
    · subst hab
      rw [transitionOfLE_self]
      exact Function.surjective_id
    · rw [transitionOfLE_succ t a b (by omega), BialgHom.coe_comp]
      exact (transitionOfLE_surjective ht a b (by omega)).comp (ht b)

variable {t} {p : ℕ}
variable (ht : ∀ w, Function.Surjective (t w))
  (hkerL : ∀ w, RingHom.ker (t w) = Hopf.torsionIdeal R (L (w + 1)) (p ^ w))

include ht hkerL

theorem ker_transitionOfLE (a : ℕ) :
    ∀ (b : ℕ) (h : a ≤ b), RingHom.ker (transitionOfLE t a b h) = Hopf.torsionIdeal R (L b) (p ^ a)
  | 0, h => by
    obtain rfl : a = 0 := Nat.le_zero.1 h
    rw [transitionOfLE_self, torsionIdeal_pow_self ht hkerL 0]
    ext x
    rw [RingHom.mem_ker, Ideal.mem_bot]
    rfl
  | b + 1, h => by
    by_cases hab : a = b + 1
    · subst hab
      rw [transitionOfLE_self, torsionIdeal_pow_self ht hkerL (b + 1)]
      ext x
      rw [RingHom.mem_ker, Ideal.mem_bot]
      rfl
    · have ih := ker_transitionOfLE a b (by omega)
      rw [transitionOfLE_succ t a b (by omega)]
      change RingHom.ker ((transitionOfLE t a b _ : L b →ₐ[R] L a).toRingHom.comp
          (t b : L (b + 1) →ₐ[R] L b).toRingHom) = _
      rw [← RingHom.comap_ker]
      change Ideal.comap (t b : L (b + 1) →ₐ[R] L b) (RingHom.ker (transitionOfLE t a b _)) = _
      rw [ih, ← Hopf.map_torsionIdeal_of_surjective (t b) (ht b) (p ^ a),
        Ideal.comap_map_of_surjective (t b : L (b + 1) →ₐ[R] L b) (ht b)]
      refine le_antisymm (sup_le le_rfl ?_) le_sup_left
      intro x hx
      have hx' : x ∈ RingHom.ker (t b) := hx
      rw [hkerL b] at hx'
      exact Hopf.torsionIdeal_le_of_dvd (pow_dvd_pow p (show a ≤ b by omega)) hx'

end OfLE

end PDivisibleGroup.Tower
