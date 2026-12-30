module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.CentroidHom
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.LinearPMap
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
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
import Mathlib.Data.PNat.Order
import Mathlib.Data.Rat.Star
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.CliffordAlgebra.SpinGroup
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
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.NormalClosure
public import Mathlib.RingTheory.Perfectoid.BDeRham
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
public import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Star.LinearMap
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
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
namespace P2MW.S_QuaternionAlgebra_IsOrder_star_mem_and_exists_int_trd_nrd

set_option autoImplicit false

open scoped Quaternion
open QuaternionAlgebra
open Polynomial

namespace PoleStarInt

variable {a b : ℚ}

def subalg (Λ : Submodule ℤ ℍ[ℚ, a, b]) (hΛ : IsOrder Λ) : Subalgebra ℤ ℍ[ℚ, a, b] where
  carrier := Λ
  mul_mem' hx hy := hΛ.mul_mem hx hy
  one_mem' := hΛ.one_mem
  add_mem' hx hy := Λ.add_mem hx hy
  zero_mem' := Λ.zero_mem
  algebraMap_mem' z := by
    have : (algebraMap ℤ ℍ[ℚ, a, b] z) = z • (1 : ℍ[ℚ, a, b]) := by simp
    rw [this]
    exact Λ.smul_mem z hΛ.one_mem

theorem isIntegral_of_mem {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : IsOrder Λ) {x : ℍ[ℚ, a, b]}
    (hx : x ∈ Λ) : IsIntegral ℤ x := by
  have hS : (subalg Λ hΛ).toSubmodule = Λ := by
    ext y; rfl
  exact IsIntegral.of_mem_of_fg (subalg Λ hΛ) (by rw [hS]; exact hΛ.fg) x hx

theorem quad_rel (x : ℍ[ℚ, a, b]) :
    x * x - (trd x) • x + (nrd x) • (1 : ℍ[ℚ, a, b]) = 0 := by
  obtain ⟨x₀, x₁, x₂, x₃⟩ := x
  ext <;> simp [trd, QuaternionAlgebra.mk_mul_mk] <;> ring

noncomputable def redPoly (x : ℍ[ℚ, a, b]) : ℚ[X] := X ^ 2 - C (trd x) * X + C (nrd x)

theorem degree_lt_two (x : ℍ[ℚ, a, b]) : (C (trd x) * X : ℚ[X]).degree < (X ^ 2 : ℚ[X]).degree := by
  rw [degree_X_pow]
  exact lt_of_le_of_lt (degree_C_mul_X_le _) (by exact_mod_cast Nat.one_lt_two)

theorem redPoly_monic (x : ℍ[ℚ, a, b]) : (redPoly x).Monic := by
  unfold redPoly
  have h1 := degree_lt_two x
  have hm1 : (X ^ 2 - C (trd x) * X : ℚ[X]).Monic := (monic_X_pow 2).sub_of_left h1
  have hdeg : (X ^ 2 - C (trd x) * X : ℚ[X]).degree = 2 := by
    rw [degree_sub_eq_left_of_degree_lt h1, degree_X_pow]; rfl
  exact hm1.add_of_left (by rw [hdeg]; exact lt_of_le_of_lt degree_C_le (by exact_mod_cast Nat.two_pos))

theorem redPoly_coeff_one (x : ℍ[ℚ, a, b]) : (redPoly x).coeff 1 = - trd x := by
  simp [redPoly, coeff_X_pow]

theorem redPoly_coeff_zero (x : ℍ[ℚ, a, b]) : (redPoly x).coeff 0 = nrd x := by
  simp [redPoly, coeff_X_pow]

theorem aeval_redPoly (x : ℍ[ℚ, a, b]) : aeval x (redPoly x) = 0 := by
  simp only [redPoly, map_add, map_sub, map_mul, aeval_X_pow, aeval_C, aeval_X]
  have := quad_rel x
  rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul, pow_two]
  exact this

theorem trd_coe (r : ℚ) : trd ((r : ℚ) : ℍ[ℚ, a, b]) = 2 * r := by
  simp [trd]

theorem exists_int_trd_nrd {x : ℍ[ℚ, a, b]} (hint : IsIntegral ℤ x) :
    ∃ t n : ℤ, trd x = (t : ℚ) ∧ nrd x = (n : ℚ) := by
  obtain ⟨p, hp, hpx⟩ := hint
  have hpx' : aeval x p = 0 := hpx
  set pQ : ℚ[X] := p.map (algebraMap ℤ ℚ) with hpQ
  have hpQx : aeval x pQ = 0 := by rw [hpQ, aeval_map_algebraMap]; exact hpx'
  have hfm := redPoly_monic x
  set r : ℚ[X] := pQ %ₘ redPoly x with hr
  have hdiv : r + redPoly x * (pQ /ₘ redPoly x) = pQ := modByMonic_add_div pQ (redPoly x)
  have hrx : aeval x r = 0 := by
    have := congr_arg (aeval x) hdiv
    rw [map_add, map_mul, aeval_redPoly, zero_mul, add_zero, hpQx] at this
    exact this
  have hrdeg : r.degree ≤ 1 := by
    have h2 : (redPoly x).degree = 2 := by
      unfold redPoly; compute_degree!
    have := degree_modByMonic_lt pQ hfm
    rw [h2] at this
    exact Order.le_of_lt_succ (by exact_mod_cast this)
  have hr_eq : r = C (r.coeff 1) * X + C (r.coeff 0) := eq_X_add_C_of_degree_le_one hrdeg
  have hrx' : (r.coeff 1) • x + (r.coeff 0) • (1 : ℍ[ℚ, a, b]) = 0 := by
    rw [hr_eq] at hrx
    simp only [map_add, map_mul, aeval_C, aeval_X] at hrx
    rwa [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul] at hrx
  by_cases h1 : r.coeff 1 = 0
  ·
    have h0 : r.coeff 0 = 0 := by
      rw [h1, zero_smul, zero_add, ← Algebra.algebraMap_eq_smul_one] at hrx'
      exact (algebraMap ℚ ℍ[ℚ, a, b]).injective (by rw [map_zero]; exact hrx')
    have hr0 : r = 0 := by rw [hr_eq, h1, h0]; simp
    have hdvd : redPoly x ∣ pQ := (modByMonic_eq_zero_iff_dvd hfm).mp hr0
    obtain ⟨g', hg'⟩ := IsIntegrallyClosed.eq_map_mul_C_of_dvd ℚ hp hdvd
    rw [hfm.leadingCoeff, C_1, mul_one] at hg'
    refine ⟨-(g'.coeff 1), g'.coeff 0, ?_, ?_⟩
    · have := congr_arg (fun q : ℚ[X] => q.coeff 1) hg'
      simp only [coeff_map, redPoly_coeff_one, eq_intCast] at this
      push_cast
      linarith
    · have := congr_arg (fun q : ℚ[X] => q.coeff 0) hg'
      simp only [coeff_map, redPoly_coeff_zero] at this
      exact this.symm
  ·
    set c : ℚ := -(r.coeff 0) / (r.coeff 1) with hc
    have hxc : x = ((c : ℚ) : ℍ[ℚ, a, b]) := by
      have : x = (r.coeff 1)⁻¹ • (-( (r.coeff 0) • (1 : ℍ[ℚ, a, b]))) := by
        rw [← eq_neg_iff_add_eq_zero] at hrx'
        rw [← hrx', smul_smul, inv_mul_cancel₀ h1, one_smul]
      rw [this, hc]
      ext <;> simp <;> ring
    have hcint : IsIntegral ℤ c := by
      have : IsIntegral ℤ (algebraMap ℚ ℍ[ℚ, a, b] c) := by
        rw [show algebraMap ℚ ℍ[ℚ, a, b] c = ((c : ℚ) : ℍ[ℚ, a, b]) from rfl, ← hxc]
        exact ⟨p, hp, hpx⟩
      exact (isIntegral_algebraMap_iff (QuaternionAlgebra.coe_injective)).mp this
    obtain ⟨m, hm⟩ := IsIntegrallyClosed.isIntegral_iff.mp hcint
    have hm' : (m : ℚ) = c := hm
    refine ⟨2 * m, m * m, ?_, ?_⟩
    · rw [hxc, trd_coe, ← hm']; push_cast; ring
    · rw [hxc, nrd_coe, ← hm']; push_cast; ring

end PoleStarInt

theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : IsOrder Λ) {x : ℍ[ℚ, a, b]} (hx : x ∈ Λ) :
    star x ∈ Λ ∧ ∃ t n : ℤ, trd x = (t : ℚ) ∧ nrd x = (n : ℚ) := by
  have key : ∃ t n : ℤ, trd x = (t : ℚ) ∧ nrd x = (n : ℚ) :=
    PoleStarInt.exists_int_trd_nrd (PoleStarInt.isIntegral_of_mem hΛ hx)
  refine ⟨?_, key⟩
  obtain ⟨t, n, ht, hn⟩ := key
  have hstar : star x = ((trd x : ℚ) : ℍ[ℚ, a, b]) - x := by
    rw [← add_star_eq_coe_trd]; abel
  rw [hstar, ht]
  refine Λ.sub_mem ?_ hx
  have : (((t : ℤ) : ℚ) : ℍ[ℚ, a, b]) = t • (1 : ℍ[ℚ, a, b]) := by
    rw [← Int.cast_smul_eq_zsmul ℚ, Algebra.smul_def, mul_one]; rfl
  rw [this]
  exact Λ.smul_mem t hΛ.one_mem
