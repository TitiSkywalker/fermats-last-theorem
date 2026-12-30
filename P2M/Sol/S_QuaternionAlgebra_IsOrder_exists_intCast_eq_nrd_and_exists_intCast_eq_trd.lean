module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.BitVec
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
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
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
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
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime
import Mathlib
public import Definitions.Def_QuaternionAlgebra_Order
public import Definitions.Def_QuaternionAlgebra_ReducedNorm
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
namespace P2MW.S_QuaternionAlgebra_IsOrder_exists_intCast_eq_nrd_and_exists_intCast_eq_trd

set_option autoImplicit false

open scoped Quaternion
open Polynomial

namespace IntChi

variable {a b : ℚ}

def subalg {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : QuaternionAlgebra.IsOrder Λ) : Subalgebra ℤ ℍ[ℚ, a, b] where
  carrier := Λ
  mul_mem' hx hy := hΛ.mul_mem hx hy
  one_mem' := hΛ.one_mem
  add_mem' hx hy := Λ.add_mem hx hy
  zero_mem' := Λ.zero_mem
  algebraMap_mem' n := by
    rw [show algebraMap ℤ ℍ[ℚ, a, b] n = (n : ℤ) • (1 : ℍ[ℚ, a, b]) by rw [zsmul_one]; rfl]
    exact Λ.smul_mem n hΛ.one_mem

theorem aeval_charQuad (x : ℍ[ℚ, a, b]) :
    aeval x (X ^ 2 - C (QuaternionAlgebra.trd x) * X + C (QuaternionAlgebra.nrd x) : ℚ[X]) = 0 := by
  simp only [map_add, map_sub, map_mul, aeval_X, aeval_C, map_pow]
  rw [sq, Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, smul_one_mul]
  have h1 := QuaternionAlgebra.add_star_eq_coe_trd x
  have h2 := QuaternionAlgebra.star_mul_eq_coe_nrd x
  have hc : ∀ s : ℚ, s • (1 : ℍ[ℚ, a, b]) = ((s : ℚ) : ℍ[ℚ, a, b]) := fun s => by
    rw [← QuaternionAlgebra.coe_one, QuaternionAlgebra.smul_coe, mul_one]
  have hc' : ∀ s : ℚ, s • x = ((s : ℚ) : ℍ[ℚ, a, b]) * x := fun s => (QuaternionAlgebra.coe_mul_eq_smul s x).symm
  rw [hc, hc', ← h1, ← h2, add_mul]
  abel

theorem main {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : QuaternionAlgebra.IsOrder Λ) {x : ℍ[ℚ, a, b]} (hx : x ∈ Λ) :
    (∃ n : ℤ, (n : ℚ) = QuaternionAlgebra.nrd x) ∧ ∃ t : ℤ, (t : ℚ) = QuaternionAlgebra.trd x := by
  set t := QuaternionAlgebra.trd x
  set n := QuaternionAlgebra.nrd x

  have hint : IsIntegral ℤ x := IsIntegral.of_mem_of_fg (subalg hΛ) hΛ.fg x hx
  obtain ⟨f, hfm, hfx⟩ := hint

  set g : ℚ[X] := X ^ 2 - C t * X + C n with hg
  have hgm : g.Monic := by
    rw [hg]; nontriviality ℚ
    refine Monic.add_of_left (Monic.sub_of_left (monic_X_pow 2) ?_) ?_
    · exact (degree_C_mul_X_le _).trans_lt (by rw [degree_X_pow]; norm_num)
    · exact (degree_C_le).trans_lt (by
        rw [degree_sub_eq_left_of_degree_lt] <;> rw [degree_X_pow] <;> [norm_num; exact (degree_C_mul_X_le _).trans_lt (by norm_num)])
  have hgdeg : g.natDegree = 2 := by
    rw [hg]; compute_degree!
  have hgx : aeval x g = 0 := aeval_charQuad x
  have hintQ : IsIntegral ℚ x := ⟨g, hgm, by rw [← aeval_def]; exact hgx⟩
  have hfx' : aeval x f = 0 := by rw [aeval_def]; exact hfx
  set μ := minpoly ℚ x with hμ
  have hμg : μ ∣ g := minpoly.dvd ℚ x hgx
  have hμf : μ ∣ f.map (algebraMap ℤ ℚ) := by
    refine minpoly.dvd ℚ x ?_
    rw [aeval_map_algebraMap]; exact hfx'
  have hμm : μ.Monic := minpoly.monic hintQ

  obtain ⟨μZ, hμZ⟩ := IsIntegrallyClosed.eq_map_mul_C_of_dvd ℚ hfm hμf
  rw [hμm.leadingCoeff, C_1, mul_one] at hμZ

  have hμpos : 0 < μ.natDegree := minpoly.natDegree_pos hintQ
  have hμle : μ.natDegree ≤ 2 := by
    rw [← hgdeg]; exact natDegree_le_of_dvd hμg hgm.ne_zero
  have hcoeffZ : ∀ i, ∃ z : ℤ, (z : ℚ) = μ.coeff i := fun i => ⟨μZ.coeff i, by rw [← hμZ, coeff_map]; rfl⟩
  rcases Nat.lt_or_ge μ.natDegree 2 with h1 | h2
  ·
    have hd1 : μ.natDegree = 1 := by omega
    have hμeq := hμm.eq_X_add_C hd1
    obtain ⟨c, hc⟩ := hcoeffZ 0
    have hxc : x = (((-c : ℤ) : ℚ) : ℍ[ℚ, a, b]) := by
      have := minpoly.aeval ℚ x
      rw [← hμ, hμeq] at this
      simp only [map_add, aeval_X, aeval_C] at this
      rw [Algebra.algebraMap_eq_smul_one, ← hc] at this
      have : x = -((c : ℚ) • (1 : ℍ[ℚ, a, b])) := eq_neg_of_add_eq_zero_left this
      rw [this, ← QuaternionAlgebra.coe_one, QuaternionAlgebra.smul_coe, mul_one, ← QuaternionAlgebra.coe_neg]
      push_cast; ring_nf
    refine ⟨⟨(-c) ^ 2, ?_⟩, ⟨2 * (-c), ?_⟩⟩
    · show ((((-c) ^ 2 : ℤ)) : ℚ) = QuaternionAlgebra.nrd x
      rw [hxc, QuaternionAlgebra.nrd_coe]; push_cast; ring
    · show (((2 * (-c) : ℤ)) : ℚ) = QuaternionAlgebra.trd x
      rw [hxc]; simp [QuaternionAlgebra.trd]
  ·
    have hd2 : μ.natDegree = 2 := le_antisymm hμle h2
    have hμg' : μ = g := by
      refine eq_of_monic_of_associated hμm hgm ?_
      exact associated_of_dvd_of_natDegree_le hμg hgm.ne_zero (by rw [hd2, hgdeg])
    obtain ⟨z0, hz0⟩ := hcoeffZ 0
    obtain ⟨z1, hz1⟩ := hcoeffZ 1
    have hg0 : g.coeff 0 = n := by rw [hg]; simp
    have hg1 : g.coeff 1 = -t := by rw [hg]; simp [coeff_X_pow, coeff_X]
    refine ⟨⟨z0, ?_⟩, ⟨-z1, ?_⟩⟩
    · rw [hz0, hμg', hg0]
    · push_cast; rw [hz1, hμg', hg1, neg_neg]

end IntChi

theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : QuaternionAlgebra.IsOrder Λ)
    {x : ℍ[ℚ, a, b]} (hx : x ∈ Λ) :
    (∃ n : ℤ, (n : ℚ) = QuaternionAlgebra.nrd x) ∧ ∃ t : ℤ, (t : ℚ) = QuaternionAlgebra.trd x :=
  IntChi.main hΛ hx
