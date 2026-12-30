module
public import Definitions.Def_AlgebraicGeometry_KwCartierDlogFixednessEngine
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
import Batteries.Data.NameSet
import Mathlib.Algebra.Category.ModuleCat.ChangeOfRings
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.Algebra.Tropical.Basic
import Mathlib.Algebra.WithConv
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.CategoryTheory.Sites.Precoverage
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Quiver.Subquiver
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder.DegLex
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Set.PowersetCard
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.Nilpotent
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Booleanisation
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Shrink
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.Descriptive.Tree
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.Sheaves.Init
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicCurve_kw_cart_C_pow_smul_D_eq_zero

set_option autoImplicit false

noncomputable section

open AlgebraicCurve.KwPke AlgebraicCurve.KwCart AlgebraicCurve.KwCfx

namespace CartMintSol

variable {K F : Type*} [Field K] [Field F] [Algebra K F]
variable {ℓ : ℕ} [hℓ : Fact ℓ.Prime] [CharP F ℓ]
variable (t : F) (hdt : KaehlerDifferential.D K F t ≠ 0)
  (hspan : Submodule.span F {KaehlerDifferential.D K F t} = ⊤)
  (hsep : ∀ x : F, IsSeparable (kw_pke_expansionField (ℓ := ℓ) t).toSubfield x)
  (hdeg : (minpoly (kw_pke_pthPowers F ℓ) t).natDegree = ℓ)

private def CC : Ω[F⁄K] →+ Ω[F⁄K] :=
  AddMonoidHom.mk' (kw_cart_C (K := K) t hdt hspan hsep hdeg)
    (fun ω ω' => kw_cart_C_add t hdt hspan hsep hdeg ω ω')

private theorem CC_apply (ω : Ω[F⁄K]) :
    CC t hdt hspan hsep hdeg ω = kw_cart_C (K := K) t hdt hspan hsep hdeg ω := rfl

private theorem CC_semilinear (a : F) (ω : Ω[F⁄K]) :
    CC t hdt hspan hsep hdeg (a ^ ℓ • ω) = a • CC t hdt hspan hsep hdeg ω :=
  kw_cart_C_semilinear t hdt hspan hsep hdeg a ω

private theorem repr_pow_basis {k : ℕ} (hk : k < ℓ) :
    kw_cart_repr t hsep hdeg (t ^ k)
      = fun j : Fin ℓ => if j = ⟨k, hk⟩ then 1 else 0 := by
  refine kw_cart_repr_unique t hsep hdeg ?_
  rw [Finset.sum_eq_single (⟨k, hk⟩ : Fin ℓ)]
  · simp
  · intro j _ hj
    simp [hj]
  · intro hmem
    exact absurd (Finset.mem_univ _) hmem

private theorem repr_pow_top_eq_zero {k : ℕ} (hk : k + 1 < ℓ) :
    kw_cart_repr t hsep hdeg (t ^ k)
      ⟨ℓ - 1, by have := hℓ.out.pos; omega⟩ = 0 := by
  have hklt : k < ℓ := by omega
  rw [repr_pow_basis t hsep hdeg hklt]
  have hne : (⟨ℓ - 1, by have := hℓ.out.pos; omega⟩ : Fin ℓ) ≠ ⟨k, hklt⟩ := by
    intro he
    have hv : ℓ - 1 = k := by injection he
    omega
  exact if_neg hne

private theorem root_zero : kw_cart_root (0 : kw_pke_pthPowers F ℓ) = 0 :=
  kw_cart_root_unique (by simp [zero_pow hℓ.out.ne_zero])

private theorem C_pow_smul_Dt {k : ℕ} (hk : k + 1 < ℓ) :
    kw_cart_C (K := K) t hdt hspan hsep hdeg
      (t ^ k • KaehlerDifferential.D K F t) = 0 := by
  have hcoord : kw_cart_dtCoord t hdt hspan
      (t ^ k • KaehlerDifferential.D K F t) = t ^ k :=
    kw_cart_dtCoord_unique t hdt hspan rfl
  rw [kw_cart_C, hcoord, repr_pow_top_eq_zero t hsep hdeg hk, root_zero, zero_smul]

private theorem C_D_eq_zero (f : F) :
    kw_cart_C (K := K) t hdt hspan hsep hdeg (KaehlerDifferential.D K F f) = 0 := by
  rw [kw_cfx_D_eq t hsep hdeg f, kw_cfx_fstarOf, Finset.sum_smul, ← CC_apply, map_sum]
  refine Finset.sum_eq_zero fun i _ => ?_
  rcases Nat.eq_zero_or_pos (i : ℕ) with h0 | hpos
  · simp [h0]
  · obtain ⟨w, hw⟩ := (kw_pke_mem_pthPowers_iff F ℓ).mp
      (kw_cart_repr t hsep hdeg f i).2
    have hcast : (((i : ℕ) : F)) ^ ℓ = ((i : ℕ) : F) := kw_cfx_t4_natCast_pow (i : ℕ)
    have hsplit : ((i : ℕ) : F) * ((kw_cart_repr t hsep hdeg f i : F))
        * t ^ ((i : ℕ) - 1) = (((i : ℕ) : F) * w) ^ ℓ * t ^ ((i : ℕ) - 1) := by
      rw [mul_pow, hcast, hw]
    have hlt : ((i : ℕ) - 1) + 1 < ℓ := by
      have h2 := i.isLt
      omega
    rw [hsplit, mul_smul, CC_semilinear, CC_apply,
      C_pow_smul_Dt t hdt hspan hsep hdeg hlt, smul_zero]

private theorem C_pow_pred_smul_D (g : F) :
    kw_cart_C (K := K) t hdt hspan hsep hdeg
      (g ^ (ℓ - 1) • KaehlerDifferential.D K F g) = KaehlerDifferential.D K F g := by
  rcases eq_or_ne g 0 with rfl | hg
  · rw [map_zero, smul_zero, ← CC_apply, map_zero]
  · obtain ⟨q, rfl⟩ : ∃ q, ℓ = q + 1 :=
      ⟨ℓ - 1, by have := hℓ.out.one_lt; omega⟩
    rw [Nat.add_sub_cancel]
    have hkey : g ^ q • KaehlerDifferential.D K F g
        = g ^ (q + 1) • (g⁻¹ • KaehlerDifferential.D K F g) := by
      rw [smul_smul, pow_succ, mul_assoc, mul_inv_cancel₀ hg, mul_one]
    have hfix := kw_cfx_C_dlog_fixed (K := K) t hdt hspan hsep hdeg hg
    rw [AlgebraicCurve.kw_hwcd_dlog] at hfix
    rw [hkey, kw_cart_C_semilinear, hfix, smul_smul, mul_inv_cancel₀ hg, one_smul]

private theorem C_dlog_fixed_all (g : F) :
    kw_cart_C (K := K) t hdt hspan hsep hdeg
      (g⁻¹ • KaehlerDifferential.D K F g) = g⁻¹ • KaehlerDifferential.D K F g := by
  rcases eq_or_ne g 0 with rfl | hg
  · rw [map_zero, smul_zero, ← CC_apply, map_zero]
  · have h := kw_cfx_C_dlog_fixed (K := K) t hdt hspan hsep hdeg hg
    simpa only [AlgebraicCurve.kw_hwcd_dlog] using h

private theorem C_pow_smul_D_eq_zero (g : F) {i : ℕ} (hi : i + 1 < ℓ) :
    kw_cart_C (K := K) t hdt hspan hsep hdeg
      (g ^ i • KaehlerDifferential.D K F g) = 0 := by
  have hne : ((i + 1 : ℕ) : F) ≠ 0 := by
    intro h0
    have hdvd := (CharP.cast_eq_zero_iff F ℓ (i + 1)).1 h0
    exact absurd (Nat.le_of_dvd (Nat.succ_pos i) hdvd) (not_le.2 hi)
  have hleib : KaehlerDifferential.D K F (g ^ (i + 1))
      = ((i + 1 : ℕ) : F) • (g ^ i • KaehlerDifferential.D K F g) := by
    rw [(KaehlerDifferential.D K F).leibniz_pow g (i + 1), Nat.add_sub_cancel,
      Nat.cast_smul_eq_nsmul]
  have hcp : (((i + 1 : ℕ) : F)⁻¹) ^ ℓ = ((i + 1 : ℕ) : F)⁻¹ := by
    rw [inv_pow, ← frobenius_def, map_natCast]
  have hrew : g ^ i • KaehlerDifferential.D K F g
      = (((i + 1 : ℕ) : F)⁻¹) ^ ℓ • KaehlerDifferential.D K F (g ^ (i + 1)) := by
    rw [hcp, hleib, smul_smul, inv_mul_cancel₀ hne, one_smul]
  rw [hrew, kw_cart_C_semilinear, C_D_eq_zero t hdt hspan hsep hdeg, smul_zero]

private theorem C_digits (g : F) (a : Fin ℓ → F) :
    kw_cart_C (K := K) t hdt hspan hsep hdeg
      ((∑ i : Fin ℓ, a i ^ ℓ * g ^ (i : ℕ)) • KaehlerDifferential.D K F g) =
      a ⟨ℓ - 1, Nat.sub_lt (Fact.out : ℓ.Prime).pos Nat.one_pos⟩ •
        KaehlerDifferential.D K F g := by
  have hp : ℓ.Prime := Fact.out
  rw [Finset.sum_smul, ← CC_apply, map_sum,
    Finset.sum_eq_single (⟨ℓ - 1, Nat.sub_lt hp.pos Nat.one_pos⟩ : Fin ℓ)]
  · rw [mul_smul, CC_semilinear, CC_apply, C_pow_pred_smul_D t hdt hspan hsep hdeg g]
  · intro i _ hi
    have hi' : (i : ℕ) ≠ ℓ - 1 := fun h => hi (Fin.ext h)
    have hlt : (i : ℕ) + 1 < ℓ := by
      have := i.isLt
      omega
    rw [mul_smul, CC_semilinear, CC_apply,
      C_pow_smul_D_eq_zero t hdt hspan hsep hdeg g hlt, smul_zero]
  · intro h
    exact absurd (Finset.mem_univ _) h

end CartMintSol

theorem solution {K F : Type*} [Field K] [Field F]
    [Algebra K F] {ℓ : ℕ} [Fact ℓ.Prime] [CharP F ℓ] (t : F)
    (hdt : KaehlerDifferential.D K F t ≠ 0)
    (hspan : Submodule.span F {KaehlerDifferential.D K F t} = ⊤)
    (hsep : ∀ x : F,
      IsSeparable (AlgebraicCurve.KwPke.kw_pke_expansionField (ℓ := ℓ) t).toSubfield x)
    (hdeg : (minpoly (AlgebraicCurve.KwPke.kw_pke_pthPowers F ℓ) t).natDegree = ℓ)
    (g : F) {i : ℕ} (hi : i + 1 < ℓ) :
    AlgebraicCurve.KwCart.kw_cart_C (K := K) t hdt hspan hsep hdeg
      (g ^ i • KaehlerDifferential.D K F g) = 0 :=
  CartMintSol.C_pow_smul_D_eq_zero t hdt hspan hsep hdeg g hi
