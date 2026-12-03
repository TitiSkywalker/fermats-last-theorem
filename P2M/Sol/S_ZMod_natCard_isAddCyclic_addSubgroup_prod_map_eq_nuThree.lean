import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.Category.Profinite.Nobeling.Basic
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_GenusNumerics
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
namespace P2MW.S_ZMod_natCard_isAddCyclic_addSubgroup_prod_map_eq_nuThree

set_option autoImplicit false
set_option maxHeartbeats 6400000

open ModularCurve

namespace L3zCore

variable {n : ℕ} [NeZero n]

theorem nsmul_self_eq_zero (v : (ZMod n × ZMod n)) : n • v = 0 := by
  ext <;> simp [nsmul_eq_mul, ZMod.natCast_self]

theorem map_zmod_smul (τ : (ZMod n × ZMod n) →+ (ZMod n × ZMod n)) (c : ZMod n) (v : (ZMod n × ZMod n)) : τ (c • v) = c • τ v := by
  rw [← ZMod.natCast_zmod_val c, Nat.cast_smul_eq_nsmul, Nat.cast_smul_eq_nsmul, map_nsmul]

theorem eq_zero_of_smul_eq_zero {v : (ZMod n × ZMod n)} (hv : addOrderOf v = n) {c : ZMod n} (hc : c • v = 0) : c = 0 := by
  rw [← ZMod.natCast_zmod_val c, Nat.cast_smul_eq_nsmul] at hc
  have hdvd : addOrderOf v ∣ c.val := addOrderOf_dvd_of_nsmul_eq_zero hc
  rw [hv] at hdvd
  have hval : c.val = 0 := Nat.eq_zero_of_dvd_of_lt hdvd (ZMod.val_lt c)
  exact (ZMod.val_eq_zero c).mp hval

def eig (τ : (ZMod n × ZMod n) →+ (ZMod n × ZMod n)) (k : ZMod n) : AddSubgroup (ZMod n × ZMod n) where
  carrier := {v | τ v = k • v}
  zero_mem' := by simp only [Set.mem_setOf_eq, map_zero, smul_zero]
  add_mem' ha hb := by
    simp only [Set.mem_setOf_eq] at ha hb ⊢; rw [map_add, ha, hb, smul_add]
  neg_mem' ha := by
    simp only [Set.mem_setOf_eq] at ha ⊢; rw [map_neg, ha, smul_neg]

theorem mem_eig (τ : (ZMod n × ZMod n) →+ (ZMod n × ZMod n)) (k : ZMod n) (v : (ZMod n × ZMod n)) : v ∈ eig τ k ↔ τ v = k • v := Iff.rfl

def shift (τ : (ZMod n × ZMod n) →+ (ZMod n × ZMod n)) (k : ZMod n) : (ZMod n × ZMod n) →+ (ZMod n × ZMod n) where
  toFun v := τ v - k • v
  map_zero' := by simp only [map_zero, smul_zero, sub_zero]
  map_add' v w := by simp only [map_add, smul_add]; abel

theorem shift_apply (τ : (ZMod n × ZMod n) →+ (ZMod n × ZMod n)) (k : ZMod n) (v : (ZMod n × ZMod n)) : shift τ k v = τ v - k • v := rfl

theorem ker_shift (τ : (ZMod n × ZMod n) →+ (ZMod n × ZMod n)) (k : ZMod n) : (shift τ k).ker = eig τ k := by
  ext v
  rw [AddMonoidHom.mem_ker, shift_apply, sub_eq_zero, mem_eig]

section Quadratic

variable (τ : (ZMod n × ZMod n) →+ (ZMod n × ZMod n)) (s : ZMod n) (hτ : ∀ v, τ (τ v) = s • τ v - v)
include hτ

theorem τ_injective : Function.Injective τ := fun a b h => by
  have ha : a = s • τ a - τ (τ a) := by rw [hτ]; abel
  have hb : b = s • τ b - τ (τ b) := by rw [hτ]; abel
  rw [ha, hb, h]

theorem root_of_eigen {v : (ZMod n × ZMod n)} (hv : addOrderOf v = n) {k : ZMod n} (hk : τ v = k • v) :
    k * k = s * k - 1 := by
  have h1 : τ (τ v) = (k * k) • v := by rw [hk, map_zmod_smul, hk, smul_smul]
  have h2 : τ (τ v) = (s * k - 1) • v := by rw [hτ, hk, smul_smul, sub_smul, one_smul]
  have h3 : (k * k - (s * k - 1)) • v = 0 := by rw [sub_smul, ← h1, ← h2, sub_self]
  exact sub_eq_zero.mp (eq_zero_of_smul_eq_zero hv h3)

theorem range_shift_le {k : ZMod n} (hk : k * k = s * k - 1) :
    (shift τ k).range ≤ eig τ (s - k) := by
  rintro w ⟨v, rfl⟩
  rw [mem_eig, shift_apply, map_sub, map_zmod_smul, hτ, smul_sub, smul_smul,
    show (s - k) * k = 1 by rw [sub_mul, hk]; ring, one_smul, sub_smul]
  abel

theorem sq_le_card_mul_card {k : ZMod n} (hk : k * k = s * k - 1) :
    n ^ 2 ≤ Nat.card (eig τ k) * Nat.card (eig τ (s - k)) := by
  have hN2 : Nat.card (ZMod n × ZMod n) = n ^ 2 := by rw [Nat.card_prod, Nat.card_zmod, sq]
  have hfirst : Nat.card (ZMod n × ZMod n) = Nat.card (shift τ k).ker * Nat.card (shift τ k).range := by
    rw [mul_comm, ← Nat.card_congr (QuotientAddGroup.quotientKerEquivRange (shift τ k)).toEquiv,
      ← AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup]
  rw [← hN2, hfirst, ker_shift]
  exact Nat.mul_le_mul_left _ (Nat.card_le_card_of_injective
    (AddSubgroup.inclusion (range_shift_le τ s hτ hk)) (AddSubgroup.inclusion_injective _))

theorem map_eig_eq (k : ZMod n) : (eig τ k).map τ = eig τ k := by
  haveI : Finite (eig τ k) := inferInstance
  have hle : (eig τ k).map τ ≤ eig τ k := by
    rintro _ ⟨v, hv, rfl⟩
    rw [SetLike.mem_coe, mem_eig] at hv
    rw [mem_eig, hv, map_zmod_smul, hv]
  exact AddSubgroup.eq_of_le_of_card_ge hle
    (Nat.card_congr ((eig τ k).equivMapOfInjective τ (τ_injective τ s hτ)).toEquiv).le

end Quadratic

theorem card_pTorsion_le {p : ℕ} (hp : p.Prime) :
    Nat.card {v : (ZMod n × ZMod n) // p • v = 0} ≤ p ^ 2 := by
  have key : Nat.card {x : ZMod n // p • x = 0} ≤ p := by
    let S : AddSubgroup (ZMod n) :=
      { carrier := {x | p • x = 0}, zero_mem' := by simp,
        add_mem' := fun {a b} ha hb =>
          show p • (a + b) = 0 by rw [nsmul_add, ha, hb, add_zero],
        neg_mem' := fun {a} ha =>
          show p • (-a) = 0 by rw [smul_neg, ha, neg_zero] }
    haveI : IsAddCyclic S := AddSubgroup.isAddCyclic S
    have hexp : AddMonoid.exponent S ∣ p :=
      AddMonoid.exponent_dvd_of_forall_nsmul_eq_zero (fun g => Subtype.ext g.2)
    calc Nat.card {x : ZMod n // p • x = 0} = Nat.card S := rfl
      _ = AddMonoid.exponent S := IsAddCyclic.exponent_eq_card.symm
      _ ≤ p := Nat.le_of_dvd hp.pos hexp
  have e : {v : (ZMod n × ZMod n) // p • v = 0} ≃ {x : ZMod n // p • x = 0} × {y : ZMod n // p • y = 0} := by
    refine ⟨fun v => (⟨v.1.1, (Prod.mk_inj.mp v.2).1⟩, ⟨v.1.2, (Prod.mk_inj.mp v.2).2⟩),
      fun z => ⟨(z.1.1, z.2.1), Prod.ext z.1.2 z.2.2⟩, ?_, ?_⟩
    · intro v; exact Subtype.ext rfl
    · intro z; exact Prod.ext (Subtype.ext rfl) (Subtype.ext rfl)
  rw [Nat.card_congr e, Nat.card_prod, sq]
  exact Nat.mul_le_mul key key

theorem isAddCyclic_of_card_pTorsion_le {G : Type*} [AddCommGroup G]
    [Finite G] (h : ∀ p : ℕ, p.Prime → Nat.card {g : G // p • g = 0} ≤ p) :
    IsAddCyclic G := by
  classical
  obtain ⟨_⟩ := nonempty_fintype G
  let T : ℕ → AddSubgroup G := fun m =>
    { carrier := {g | m • g = 0}
      zero_mem' := by simp
      add_mem' := fun {a b} ha hb =>
        show m • (a + b) = 0 by rw [nsmul_add, ha, hb, add_zero]
      neg_mem' := fun {a} ha =>
        show m • (-a) = 0 by rw [smul_neg, ha, neg_zero] }
  have hTcard : ∀ m, Nat.card (T m) = Nat.card {g : G // m • g = 0} := fun m => rfl
  suffices hbound : ∀ m : ℕ, 0 < m → Nat.card (T m) ≤ m by
    refine isAddCyclic_of_card_nsmul_eq_zero_le (fun m hm => ?_)
    have hfs : (Finset.univ.filter (fun a : G => m • a = 0)).card
        = Fintype.card {g : G // m • g = 0} := (Fintype.card_subtype _).symm
    calc (Finset.univ.filter (fun a : G => m • a = 0)).card
        = Nat.card (T m) := hfs.trans (Nat.card_eq_fintype_card (α := T m)).symm
      _ ≤ m := hbound m hm
  intro m hm
  induction m using Nat.strong_induction_on with
  | _ m ih =>
  rcases eq_or_ne m 1 with rfl | hm1
  · have h1 : T 1 = ⊥ := by
      refine le_antisymm (fun g hg => ?_) bot_le
      exact AddSubgroup.mem_bot.mpr (one_nsmul g ▸ hg)
    rw [h1, AddSubgroup.card_bot]
  · obtain ⟨p, hp, hpm⟩ := Nat.exists_prime_and_dvd hm1
    have hmp : 0 < m / p := Nat.div_pos (Nat.le_of_dvd hm hpm) hp.pos
    have hmpm : m / p < m := Nat.div_lt_self hm hp.one_lt
    let φ : T m →+ T p :=
      { toFun := fun g => ⟨(m/p) • g.1, by
          show p • ((m/p) • g.1) = 0
          rw [← mul_nsmul', Nat.mul_div_cancel' hpm]; exact g.2⟩
        map_zero' := Subtype.ext (by simp)
        map_add' := fun a b => Subtype.ext (by simp) }
    have hkerφ : Nat.card φ.ker ≤ m / p := by
      have hψ : ∀ g : φ.ker, (m/p) • (g.1.1 : G) = 0 := fun g =>
        congrArg Subtype.val (φ.mem_ker.mp g.2)
      let ψ : φ.ker → T (m/p) := fun g => ⟨g.1.1, hψ g⟩
      have hψinj : Function.Injective ψ := fun a b hab => by
        have hv : (a.1.1 : G) = b.1.1 := congrArg (fun x : T (m/p) => (x : G)) hab
        exact Subtype.ext (Subtype.ext hv)
      exact le_trans (Nat.card_le_card_of_injective ψ hψinj) (ih (m/p) hmpm hmp)
    have himφ : Nat.card φ.range ≤ p :=
      le_trans (Nat.card_le_card_of_injective (AddSubgroup.subtype φ.range)
        (AddSubgroup.subtype_injective _)) ((hTcard p).symm ▸ h p hp)
    calc Nat.card (T m)
        = Nat.card φ.ker * Nat.card φ.range := by
          rw [mul_comm, ← Nat.card_congr (QuotientAddGroup.quotientKerEquivRange φ).toEquiv,
            ← AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup]
      _ ≤ (m/p) * p := Nat.mul_le_mul hkerφ himφ
      _ = m := Nat.div_mul_cancel hpm

theorem card_eig_pTorsion_le (τ : (ZMod n × ZMod n) →+ (ZMod n × ZMod n)) (k : ZMod n) {p : ℕ} (hp : p.Prime)
    (hns : ∃ v : (ZMod n × ZMod n), addOrderOf v = p ∧ ∀ m : ℕ, τ v ≠ m • v) :
    Nat.card {g : eig τ k // p • g = 0} ≤ p := by
  haveI : Fact p.Prime := ⟨hp⟩
  obtain ⟨v₀, hv₀, hv₀ns⟩ := hns

  have hv₀K : v₀ ∉ eig τ k := fun h => hv₀ns k.val (by
    rw [mem_eig] at h; rw [h, ← Nat.cast_smul_eq_nsmul (ZMod n), ZMod.natCast_zmod_val])
  let Z : AddSubgroup (ZMod n × ZMod n) := AddSubgroup.zmultiples v₀
  have hZcard : Nat.card Z = p := by rw [Nat.card_zmultiples, hv₀]
  haveI : Finite Z := Nat.finite_of_card_ne_zero (by rw [hZcard]; exact hp.ne_zero)

  let Kp : AddSubgroup (ZMod n × ZMod n) :=
    { carrier := {v | τ v = k • v ∧ p • v = 0}
      zero_mem' := by simp only [Set.mem_setOf_eq, map_zero, smul_zero, nsmul_zero, and_self]
      add_mem' := fun {a b} ha hb => by
        simp only [Set.mem_setOf_eq] at ha hb ⊢
        rw [map_add, ha.1, hb.1, smul_add, nsmul_add, ha.2, hb.2, add_zero]; exact ⟨rfl, rfl⟩
      neg_mem' := fun {a} ha => by
        simp only [Set.mem_setOf_eq] at ha ⊢
        rw [map_neg, ha.1, smul_neg, smul_neg, ha.2, neg_zero]; exact ⟨rfl, rfl⟩ }
  have hKp : Nat.card {g : eig τ k // p • g = 0} = Nat.card Kp := by
    refine Nat.card_congr ⟨fun g => ⟨g.1.1, g.1.2, ?_⟩, fun v => ⟨⟨v.1, v.2.1⟩, ?_⟩, ?_, ?_⟩
    · exact congrArg Subtype.val g.2
    · exact Subtype.ext v.2.2
    · intro g; rfl
    · intro v; rfl

  have hdisj : ∀ x, x ∈ Kp → x ∈ Z → x = 0 := by
    intro x hxK hxZ
    by_contra hx0

    have hpx : p • x = 0 := hxK.2
    have hordx : addOrderOf x = p :=
      (hp.eq_one_or_self_of_dvd _ (addOrderOf_dvd_of_nsmul_eq_zero hpx)).resolve_left
        (fun h1 => hx0 (AddMonoid.addOrderOf_eq_one_iff.mp h1))
    have hle : AddSubgroup.zmultiples x ≤ Z := AddSubgroup.zmultiples_le_of_mem hxZ
    have heq : AddSubgroup.zmultiples x = Z :=
      AddSubgroup.eq_of_le_of_card_ge hle (by rw [hZcard, Nat.card_zmultiples, hordx])
    have hv₀x : v₀ ∈ AddSubgroup.zmultiples x := by rw [heq]; exact AddSubgroup.mem_zmultiples v₀
    have hxk : AddSubgroup.zmultiples x ≤ eig τ k := AddSubgroup.zmultiples_le_of_mem hxK.1
    exact hv₀K (hxk hv₀x)

  let f : Kp × Z → {v : (ZMod n × ZMod n) // p • v = 0} := fun gz => ⟨gz.1.1 + gz.2.1, by
    obtain ⟨⟨g, hg⟩, ⟨z, hz⟩⟩ := gz
    obtain ⟨a, rfl⟩ := AddSubgroup.mem_zmultiples_iff.mp hz
    show p • (g + a • v₀) = 0
    rw [nsmul_add, hg.2, zero_add, smul_comm, ← hv₀, addOrderOf_nsmul_eq_zero, smul_zero]⟩
  have hf : Function.Injective f := by
    rintro ⟨⟨g, hg⟩, ⟨z, hz⟩⟩ ⟨⟨g', hg'⟩, ⟨z', hz'⟩⟩ h
    have h' : g + z = g' + z' := congrArg Subtype.val h
    have hd : g - g' = z' - z := sub_eq_sub_iff_add_eq_add.mpr (by rw [h', add_comm])
    have h0 : g - g' = 0 := hdisj _ (Kp.sub_mem hg hg') (hd ▸ Z.sub_mem hz' hz)
    have hg0 : g = g' := sub_eq_zero.mp h0
    have hz0 : z = z' := by rw [hg0] at h'; exact add_left_cancel h'
    subst hg0 hz0; rfl
  have hle := Nat.card_le_card_of_injective f hf
  rw [Nat.card_prod, hZcard] at hle
  have hle2 := le_trans hle (card_pTorsion_le hp)
  rw [sq] at hle2
  rw [hKp]
  exact Nat.le_of_mul_le_mul_right hle2 hp.pos

section Count

variable (τ : (ZMod n × ZMod n) →+ (ZMod n × ZMod n)) (s : ZMod n) (hτ : ∀ v, τ (τ v) = s • τ v - v)
  (hns : ∀ p : ℕ, p.Prime → p ∣ n → ∃ v : (ZMod n × ZMod n), addOrderOf v = p ∧ ∀ m : ℕ, τ v ≠ m • v)
include hτ hns

theorem eig_cyclic_card_le (k : ZMod n) : IsAddCyclic (eig τ k) ∧ Nat.card (eig τ k) ≤ n := by
  have step1 : ∀ p : ℕ, p.Prime → Nat.card {g : eig τ k // p • g = 0} ≤ p := by
    intro p hp
    by_cases hpn : p ∣ n
    · exact card_eig_pTorsion_le τ k hp (hns p hp hpn)
    · have hpn' : ∀ g : eig τ k, p • g = 0 → g = 0 := by
        intro g hg
        have hg' : p • (g : (ZMod n × ZMod n)) = 0 := congrArg Subtype.val hg
        have hgord : addOrderOf (g : (ZMod n × ZMod n)) ∣ Nat.gcd p n :=
          Nat.dvd_gcd (addOrderOf_dvd_of_nsmul_eq_zero hg')
            (addOrderOf_dvd_of_nsmul_eq_zero (nsmul_self_eq_zero (g : (ZMod n × ZMod n))))
        rw [(hp.coprime_iff_not_dvd.mpr hpn), Nat.dvd_one] at hgord
        refine Subtype.ext ?_
        have : (1:ℕ) • (g : (ZMod n × ZMod n)) = 0 := hgord ▸ addOrderOf_nsmul_eq_zero _
        simpa using this
      haveI hsub : Subsingleton {g : eig τ k // p • g = 0} :=
        ⟨fun a b => Subtype.ext ((hpn' a.1 a.2).trans (hpn' b.1 b.2).symm)⟩
      have hc1 : Nat.card {g : eig τ k // p • g = 0} = 1 :=
        Nat.card_of_subsingleton (⟨0, by simp only [nsmul_zero]⟩ : {g : eig τ k // p • g = 0})
      exact hc1 ▸ hp.one_lt.le
  have hcyc := isAddCyclic_of_card_pTorsion_le step1
  refine ⟨hcyc, ?_⟩
  have hexp : AddMonoid.exponent (eig τ k) ∣ n :=
    AddMonoid.exponent_dvd_of_forall_nsmul_eq_zero (fun g => Subtype.ext (nsmul_self_eq_zero (g : (ZMod n × ZMod n))))
  calc Nat.card (eig τ k) = AddMonoid.exponent (eig τ k) := IsAddCyclic.exponent_eq_card.symm
    _ ≤ n := Nat.le_of_dvd (Nat.pos_of_ne_zero (NeZero.ne n)) hexp

theorem eig_cyclic_card_eq {k : ZMod n} (hk : k * k = s * k - 1) :
    IsAddCyclic (eig τ k) ∧ Nat.card (eig τ k) = n := by
  obtain ⟨hc, hle⟩ := eig_cyclic_card_le τ s hτ hns k
  obtain ⟨_, hle'⟩ := eig_cyclic_card_le τ s hτ hns (s - k)
  have hge := sq_le_card_mul_card τ s hτ hk
  refine ⟨hc, le_antisymm hle ?_⟩
  have hmul := Nat.mul_le_mul hle hle'
  rw [sq] at hge
  nlinarith [hge, hmul, hle, hle', Nat.one_le_iff_ne_zero.mpr (NeZero.ne n)]

theorem card_stable_eq_card_roots :
    Nat.card {H : AddSubgroup (ZMod n × ZMod n) // IsAddCyclic H ∧ Nat.card H = n ∧ H.map τ = H}
      = Nat.card {k : ZMod n // k * k = s * k - 1} := by

  have gen : ∀ H : AddSubgroup (ZMod n × ZMod n), IsAddCyclic H → Nat.card H = n →
      ∃ v : (ZMod n × ZMod n), addOrderOf v = n ∧ AddSubgroup.zmultiples v = H := by
    intro H hc hcard
    haveI := hc
    haveI : Finite H := Nat.finite_of_card_ne_zero (by rw [hcard]; exact NeZero.ne n)
    obtain ⟨g, hg⟩ := (isAddCyclic_iff_exists_addOrderOf_eq_natCard (α := H)).mp hc
    have hgn : addOrderOf (g : (ZMod n × ZMod n)) = n := by
      rw [show addOrderOf (g : (ZMod n × ZMod n)) = addOrderOf g from
        addOrderOf_injective H.subtype H.subtype_injective g, hg, hcard]
    refine ⟨g, hgn, ?_⟩
    exact AddSubgroup.eq_of_le_of_card_ge (AddSubgroup.zmultiples_le_of_mem g.2)
      (by rw [hcard, Nat.card_zmultiples, hgn])
  symm
  refine Nat.card_eq_of_bijective
    (fun k : {k : ZMod n // k * k = s * k - 1} =>
      (⟨eig τ k.1, (eig_cyclic_card_eq τ s hτ hns k.2).1, (eig_cyclic_card_eq τ s hτ hns k.2).2,
        map_eig_eq τ s hτ k.1⟩ : {H : AddSubgroup (ZMod n × ZMod n) // IsAddCyclic H ∧ Nat.card H = n ∧ H.map τ = H}))
    ⟨?_, ?_⟩
  ·
    intro k k' h
    have h' : eig τ k.1 = eig τ k'.1 := congrArg Subtype.val h
    obtain ⟨v, hv, hvH⟩ := gen (eig τ k.1) (eig_cyclic_card_eq τ s hτ hns k.2).1
      (eig_cyclic_card_eq τ s hτ hns k.2).2
    have hv1 : τ v = k.1 • v := (mem_eig τ k.1 v).mp (hvH ▸ AddSubgroup.mem_zmultiples v)
    have hv2 : τ v = k'.1 • v := (mem_eig τ k'.1 v).mp (h' ▸ hvH ▸ AddSubgroup.mem_zmultiples v)
    refine Subtype.ext (sub_eq_zero.mp (eq_zero_of_smul_eq_zero hv ?_))
    rw [sub_smul, ← hv1, ← hv2, sub_self]
  ·
    rintro ⟨H, hc, hcard, hst⟩
    obtain ⟨v, hv, hvH⟩ := gen H hc hcard
    have hτv : τ v ∈ H := by rw [← hst]; exact AddSubgroup.mem_map_of_mem τ (hvH ▸ AddSubgroup.mem_zmultiples v)
    rw [← hvH, AddSubgroup.mem_zmultiples_iff] at hτv
    obtain ⟨a, ha⟩ := hτv
    have hk : τ v = (a : ZMod n) • v := by rw [Int.cast_smul_eq_zsmul, ha]
    have hroot : (a : ZMod n) * (a : ZMod n) = s * (a : ZMod n) - 1 := root_of_eigen τ s hτ hv hk
    refine ⟨⟨(a : ZMod n), hroot⟩, Subtype.ext ?_⟩

    show eig τ (a : ZMod n) = H
    haveI : Finite (eig τ (a : ZMod n)) := inferInstance
    symm
    refine AddSubgroup.eq_of_le_of_card_ge ?_ ?_
    · rw [← hvH]; exact AddSubgroup.zmultiples_le_of_mem ((mem_eig τ _ v).mpr hk)
    · rw [(eig_cyclic_card_eq τ s hτ hns hroot).2, hcard]

end Count

end L3zCore

open L3zCore in
theorem solution (n : ℕ) [NeZero n]
    (τ : ZMod n × ZMod n →+ ZMod n × ZMod n) (hτ : ∀ v, τ (τ v) + τ v + v = 0)
    (hns : ∀ p : ℕ, p.Prime → p ∣ n → ∃ v : ZMod n × ZMod n, addOrderOf v = p ∧ ∀ k : ℕ, τ v ≠ k • v) :
    Nat.card {H : AddSubgroup (ZMod n × ZMod n) // IsAddCyclic H ∧ Nat.card H = n ∧ H.map τ = H}
      = nuThree n := by
  have hτ' : ∀ v, τ (τ v) = (-1 : ZMod n) • τ v - v := fun v => by
    rw [neg_one_smul, ← sub_eq_zero, ← hτ v]; abel
  rw [card_stable_eq_card_roots τ (-1) hτ' hns, nuThree]
  exact Nat.card_congr (Equiv.subtypeEquivRight fun k => by
    constructor <;> intro h <;> linear_combination h)
