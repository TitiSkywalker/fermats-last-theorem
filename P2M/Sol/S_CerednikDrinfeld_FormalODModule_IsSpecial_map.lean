module
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.ColimitFunctor
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Submodule
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Field.Shrink
import Mathlib.Algebra.Field.ULift
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Quotient
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.Module.GradedModule
import Mathlib.Algebra.Module.Presentation.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.Modules.Tilde
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.Sites.SmallAffineZariski
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.NonDegenerateSimplicesSubcomplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.CStarAlgebra.lpSpace
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Affine.ContinuousAffineMap
import Mathlib.Analysis.Normed.Algebra.TrivSqZeroExt
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.Normed.Module.PiTensorProduct.ProjectiveSeminorm
import Mathlib.Analysis.Normed.Module.Shrink
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Presentable.Directed
import Mathlib.CategoryTheory.Subfunctor.SubmonoidFunctor
import Mathlib.Combinatorics.Colex
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Graph.Subgraph
import Mathlib.Combinatorics.Matroid.Minor.Order
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Computability.Reduce
import Mathlib.Computability.TuringDegree
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.PEquiv
import Mathlib.Data.PNat.Factors
import Mathlib.Data.PSigma.Order
import Mathlib.Data.Semiquot
import Mathlib.Data.Seq.Defs
import Mathlib.Data.Sigma.Order
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Diffeology.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.ExteriorAlgebra.OfAlternating
import Mathlib.LinearAlgebra.FreeModule.ModN
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.Irreducible
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.PartialEquiv
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Concept
import Mathlib.Order.Filter.FilterProduct
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Interval.Lex
import Mathlib.Order.NonemptyFiniteChains
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Shrink
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Lex
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.Isocrystal
import Mathlib.SetTheory.ZFC.Basic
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
public import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.DiscreteQuotient
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.Specialization
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Mathlib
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
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_FormalODModule_IsSpecial_map

set_option autoImplicit false

universe u v

open MvPowerSeries CerednikDrinfeld CerednikDrinfeld.SpecialFormal

open TensorProduct

namespace SBC

variable {B : Type u} [CommRing B] {B' : Type v} [CommRing B']

def iota [Algebra B B'] : (Fin 2 → B) →ₗ[B] (Fin 2 → B') where
  toFun v i := algebraMap B B' (v i)
  map_add' v w := by funext i; simp
  map_smul' c v := by funext i; simp [Algebra.smul_def]

theorem invertible_span_image [Algebra B B'] (Z O : Submodule B (Fin 2 → B)) (h : IsCompl Z O)
    [Module.Invertible B Z] :
    Module.Invertible B' (Submodule.span B' ((iota (B := B) (B' := B')) '' (Z : Set (Fin 2 → B)))) := by
  classical
  let P := Fin 2 → B'
  let ι : (Fin 2 → B) →ₗ[B] P := iota
  let SZ : Submodule B' P := Submodule.span B' (ι '' (Z : Set (Fin 2 → B)))
  let ψ : Z →ₗ[B] P := ι ∘ₗ Z.subtype
  let φ : B' ⊗[B] Z →ₗ[B'] P := TensorProduct.AlgebraTensorModule.lift
    { toFun := fun b => b • ψ
      map_add' := fun b c => add_smul b c ψ
      map_smul' := fun c b => by simp [mul_smul] }
  have hφ : ∀ (b : B') (z : Z), φ (b ⊗ₜ z) = b • ι z := fun b z => rfl
  let r : (Fin 2 → B) →ₗ[B] Z := Z.linearProjOfIsCompl O h
  have hr : ∀ z : Z, r z = z := fun z => Submodule.linearProjOfIsCompl_apply_left h z
  let s : P →ₗ[B'] B' ⊗[B] Z :=
    (Pi.basisFun B' (Fin 2)).constr B' fun i => (1 : B') ⊗ₜ r (Pi.single i 1)
  have hs_apply : ∀ w : P, s w = ∑ i, w i • ((1 : B') ⊗ₜ[B] r (Pi.single i 1)) := by
    intro w
    simp only [s, Module.Basis.constr_apply_fintype, Module.Basis.equivFun_apply]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Pi.basisFun_repr]
  have hs : ∀ x, s (φ x) = x := by
    intro x
    induction x using TensorProduct.induction_on with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy]
    | tmul b z =>
        rw [hφ, map_smul, hs_apply]
        have : ∀ i, ι z i • ((1 : B') ⊗ₜ[B] r (Pi.single i 1)) = (1 : B') ⊗ₜ[B] ((z : Fin 2 → B) i • r (Pi.single i 1)) := by
          intro i
          change algebraMap B B' ((z : Fin 2 → B) i) • ((1 : B') ⊗ₜ[B] r (Pi.single i 1)) = _
          rw [algebraMap_smul, TensorProduct.tmul_smul]
        simp_rw [this]
        rw [← TensorProduct.tmul_sum]
        have hz : (∑ i, (z : Fin 2 → B) i • r (Pi.single i 1)) = z := by
          have h1 : (∑ i, (z : Fin 2 → B) i • (Pi.single i 1 : Fin 2 → B)) = z := by
            simpa [Pi.basisFun_apply] using (Pi.basisFun B (Fin 2)).sum_repr (z : Fin 2 → B)
          calc (∑ i, (z : Fin 2 → B) i • r (Pi.single i 1)) = r (∑ i, (z : Fin 2 → B) i • (Pi.single i 1 : Fin 2 → B)) := by
                simp [map_sum]
            _ = z := by rw [h1, hr]
        rw [hz, TensorProduct.smul_tmul', smul_eq_mul, mul_one]
  have hinj : Function.Injective φ := fun x y hxy => by rw [← hs x, ← hs y, hxy]
  have hrange : LinearMap.range φ = SZ := by
    apply le_antisymm
    · rintro _ ⟨x, rfl⟩
      induction x using TensorProduct.induction_on with
      | zero => simp
      | add x y hx hy => rw [map_add]; exact SZ.add_mem hx hy
      | tmul b z => rw [hφ]; exact SZ.smul_mem b (Submodule.subset_span ⟨z, z.2, rfl⟩)
    · rw [Submodule.span_le]
      rintro _ ⟨z, hz, rfl⟩
      exact ⟨(1 : B') ⊗ₜ ⟨z, hz⟩, by rw [hφ, one_smul]⟩
  let e : B' ⊗[B] Z ≃ₗ[B'] SZ :=
    LinearEquiv.ofBijective (LinearMap.codRestrict SZ φ fun x => hrange ▸ ⟨x, rfl⟩)
      ⟨fun x y hxy => hinj (congrArg Subtype.val hxy),
       fun ⟨w, hw⟩ => by obtain ⟨x, rfl⟩ := (hrange ▸ hw : w ∈ LinearMap.range φ); exact ⟨x, rfl⟩⟩
  exact Module.Invertible.congr e

theorem exists_isUnit_sub_frobenius (p : ℕ) [hp : Fact p.Prime] :
    ∃ a : Zp2 p, IsUnit (a - WittVector.frobenius a) := by
  classical
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := (GaloisField p 2)ˣ)
  refine ⟨WittVector.teichmuller p (g : GaloisField p 2), ?_⟩
  apply WittVector.isUnit_of_coeff_zero_ne_zero
  have hc : (WittVector.teichmuller p (g : GaloisField p 2) -
      WittVector.frobenius (WittVector.teichmuller p (g : GaloisField p 2))).coeff 0 =
      (g : GaloisField p 2) - (g : GaloisField p 2) ^ p := by
    change (WittVector.constantCoeff : WittVector p (GaloisField p 2) →+* GaloisField p 2)
      (WittVector.teichmuller p (g : GaloisField p 2) -
        WittVector.frobenius (WittVector.teichmuller p (g : GaloisField p 2))) = _
    rw [map_sub]
    change (WittVector.teichmuller p (g : GaloisField p 2)).coeff 0 -
      (WittVector.frobenius (WittVector.teichmuller p (g : GaloisField p 2))).coeff 0 = _
    rw [WittVector.coeff_frobenius_charP, WittVector.teichmuller_coeff_zero]
  rw [hc, sub_ne_zero]
  intro heq
  have hgp : g ^ p = g := Units.ext (by rw [Units.val_pow_eq_pow_val]; exact heq.symm)
  have h1 : g ^ (p - 1) = 1 := by
    have hp1 : p - 1 + 1 = p := Nat.sub_add_cancel hp.out.one_le
    have : g ^ (p - 1) * g = 1 * g := by rw [← pow_succ, hp1, hgp, one_mul]
    exact mul_right_cancel this
  have hord : orderOf g = Nat.card (GaloisField p 2)ˣ := orderOf_eq_card_of_forall_mem_zpowers hg
  have hcardK : Nat.card (GaloisField p 2) = p ^ 2 := GaloisField.card p 2 two_ne_zero
  have hcardU : Nat.card (GaloisField p 2)ˣ = p ^ 2 - 1 := by
    haveI := Fintype.ofFinite (GaloisField p 2)
    rw [Nat.card_eq_fintype_card, Fintype.card_units, ← Nat.card_eq_fintype_card, hcardK]
  have hdvd : orderOf g ∣ p - 1 := orderOf_dvd_of_pow_eq_one h1
  rw [hord, hcardU] at hdvd
  have hp2 : 2 ≤ p := hp.out.two_le
  have hle : p ^ 2 - 1 ≤ p - 1 := Nat.le_of_dvd (by omega) hdvd
  have h3 : p ^ 2 ≤ p := (tsub_le_tsub_iff_right hp.out.one_le).mp hle
  have h4 : p * p ≤ p * 1 := by rw [← pow_two, mul_one]; exact h3
  have h5 : p ≤ 1 := Nat.le_of_mul_le_mul_left h4 (by omega)
  omega

variable {p : ℕ} [Fact p.Prime]

theorem mem_lieZero_iff (j : Zp2 p →+* B) (X : FormalODModule p B) (v : Fin 2 → B) :
    v ∈ X.lieZero j ↔ ∀ a, X.lieAct a v = j a • v := by
  simp [FormalODModule.lieZero, Submodule.mem_iInf, sub_eq_zero]

theorem mem_lieOne_iff (j : Zp2 p →+* B) (X : FormalODModule p B) (v : Fin 2 → B) :
    v ∈ X.lieOne j ↔ ∀ a, X.lieAct a v = j (WittVector.frobenius a) • v := by
  simp [FormalODModule.lieOne, Submodule.mem_iInf, sub_eq_zero]

end SBC

open SBC in
theorem solution
    {p : ℕ} [Fact p.Prime] {B : Type u} [CommRing B] {B' : Type v} [CommRing B']
    (j : Zp2 p →+* B) (f : B →+* B') (X : FormalODModule p B) (hX : X.IsSpecial j) :
    (X.map f).IsSpecial (f.comp j) := by
  classical
  letI : Algebra B B' := f.toAlgebra
  obtain ⟨hcompl, hinv0, hinv1⟩ := hX
  let ι : (Fin 2 → B) →ₗ[B] (Fin 2 → B') := iota
  have hι : ∀ (v : Fin 2 → B) (i : Fin 2), ι v i = f (v i) := fun v i => rfl

  have hlin : ∀ a, MvFormalGroup.linearPart ((X.map f).act a) = (MvFormalGroup.linearPart (X.act a)).map f := by
    intro a; ext i k
    simp [MvFormalGroup.linearPart, Series.map, MvPowerSeries.coeff_map]
  have hlie : ∀ (a : Zp2 p) (v : Fin 2 → B), ι (X.lieAct a v) = (X.map f).lieAct a (ι v) := by
    intro a v; funext i
    change f ((MvFormalGroup.linearPart (X.act a)).mulVec v i) =
      (MvFormalGroup.linearPart ((X.map f).act a)).mulVec (fun k => f (v k)) i
    rw [RingHom.map_mulVec, hlin]
    rfl

  let SZ : Submodule B' (Fin 2 → B') := Submodule.span B' (ι '' (X.lieZero j : Set (Fin 2 → B)))
  let SO : Submodule B' (Fin 2 → B') := Submodule.span B' (ι '' (X.lieOne j : Set (Fin 2 → B)))

  have hSZ : SZ ≤ (X.map f).lieZero (f.comp j) := by
    rw [Submodule.span_le]
    rintro _ ⟨z, hz, rfl⟩
    rw [SetLike.mem_coe, mem_lieZero_iff]
    intro a
    rw [← hlie, (mem_lieZero_iff j X z).mp hz a, map_smul]
    exact algebraMap_smul B' (j a) (ι z)
  have hSO : SO ≤ (X.map f).lieOne (f.comp j) := by
    rw [Submodule.span_le]
    rintro _ ⟨z, hz, rfl⟩
    rw [SetLike.mem_coe, mem_lieOne_iff]
    intro a
    rw [← hlie, (mem_lieOne_iff j X z).mp hz a, map_smul]
    exact algebraMap_smul B' (j (WittVector.frobenius a)) (ι z)

  have hsup : SZ ⊔ SO = ⊤ := by
    rw [eq_top_iff]
    intro w _
    have hw : w = ∑ i, w i • ι (Pi.single i 1) := by
      conv_lhs => rw [← (Pi.basisFun B' (Fin 2)).sum_repr w]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Pi.basisFun_repr, Pi.basisFun_apply]
      congr 1
      funext k
      rw [hι]
      by_cases hk : k = i
      · subst hk; simp
      · simp [hk]
    rw [hw]
    refine Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ ?_
    have hei : (Pi.single i 1 : Fin 2 → B) ∈ X.lieZero j ⊔ X.lieOne j := by
      rw [hcompl.sup_eq_top]; trivial
    obtain ⟨z, hz, o, ho, hzo⟩ := Submodule.mem_sup.mp hei
    rw [← hzo, map_add]
    exact Submodule.add_mem_sup (Submodule.subset_span ⟨z, hz, rfl⟩) (Submodule.subset_span ⟨o, ho, rfl⟩)

  have hinf : (X.map f).lieZero (f.comp j) ⊓ (X.map f).lieOne (f.comp j) = ⊥ := by
    obtain ⟨a₀, ha₀⟩ := exists_isUnit_sub_frobenius p
    rw [eq_bot_iff]
    rintro v ⟨hv0, hv1⟩
    have h0 := (mem_lieZero_iff _ _ v).mp hv0 a₀
    have h1 := (mem_lieOne_iff _ _ v).mp hv1 a₀
    have hu : IsUnit ((f.comp j) (a₀ - WittVector.frobenius a₀)) := ha₀.map _
    have hzero : ((f.comp j) (a₀ - WittVector.frobenius a₀)) • v = 0 := by
      rw [map_sub, sub_smul, ← h0, ← h1, sub_self]
    exact (Submodule.mem_bot B').mpr ((hu.smul_eq_zero).mp hzero)

  have hZ : (X.map f).lieZero (f.comp j) = SZ := by
    refine le_antisymm (fun v hv => ?_) hSZ
    have : v ∈ SZ ⊔ SO := by rw [hsup]; trivial
    obtain ⟨s, hs, t, ht, rfl⟩ := Submodule.mem_sup.mp this
    have ht' : t ∈ (X.map f).lieZero (f.comp j) ⊓ (X.map f).lieOne (f.comp j) :=
      ⟨by simpa using ((X.map f).lieZero (f.comp j)).sub_mem hv (hSZ hs), hSO ht⟩
    rw [hinf] at ht'
    rw [(Submodule.mem_bot B').mp ht', add_zero]
    exact hs
  have hO : (X.map f).lieOne (f.comp j) = SO := by
    refine le_antisymm (fun v hv => ?_) hSO
    have : v ∈ SZ ⊔ SO := by rw [hsup]; trivial
    obtain ⟨s, hs, t, ht, rfl⟩ := Submodule.mem_sup.mp this
    have hs' : s ∈ (X.map f).lieZero (f.comp j) ⊓ (X.map f).lieOne (f.comp j) :=
      ⟨hSZ hs, by simpa using ((X.map f).lieOne (f.comp j)).sub_mem hv (hSO ht)⟩
    rw [hinf] at hs'
    rw [(Submodule.mem_bot B').mp hs', zero_add]
    exact ht
  refine ⟨?_, ?_, ?_⟩
  · exact IsCompl.of_eq hinf (by rw [hZ, hO, hsup])
  · rw [hZ]; haveI := hinv0; exact invertible_span_image (X.lieZero j) (X.lieOne j) hcompl
  · rw [hO]; haveI := hinv1; exact invertible_span_image (X.lieOne j) (X.lieZero j) hcompl.symm
