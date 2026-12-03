import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Affine
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCechCup
import P2M.Util
namespace P2MW.S_AlgebraicGeometry_OModulePresheaf_one_cup_and_cup_one

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

noncomputable section

p2m_open "CategoryTheory AlgebraicGeometry P2MW.S_AlgebraicGeometry_OModulePresheaf_one_cup_and_cup_one.AlgebraicGeometry"

universe u

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Spec Scheme Scheme.OrderedAffineCover OModulePresheaf OModulePresheaf.unit Scheme.TwoAffineOpenCover Scheme.TwoAffineOpenCover.algebraOfHom"
p2m_open "AlgebraicGeometry"

namespace Scheme
p2m_export "AlgebraicGeometry.Scheme" "Γ Opens OrderedAffineCover TwoAffineOpenCover TwoAffineOpenCover.algebraOfHom"
namespace OrderedAffineCover
p2m_export "AlgebraicGeometry.Scheme.OrderedAffineCover" "Idx inter face inter_le_inter_face U frontFace backFace frontFace_apply backFace_apply inter_le_inter_frontFace inter_le_inter_backFace"
p2m_open "AlgebraicGeometry.Scheme.OrderedAffineCover AlgebraicGeometry.Scheme"

variable {V : Scheme.{u}} (K : V.OrderedAffineCover)

theorem Idx.ext' {i : ℕ} {t t' : K.Idx i} (h : ∀ m : Fin (i + 1), t.1 m = t'.1 m) : t = t' :=
  Subtype.ext (funext h)

theorem face_apply {i : ℕ} (s : K.Idx (i + 1)) (j : Fin (i + 2)) (m : Fin (i + 1)) :
    (K.face s j).1 m = s.1 (j.succAbove m) := rfl

private theorem _root_.Fin.val_succAbove_ite {n : ℕ} (p : Fin (n + 1)) (i : Fin n) :
    ((p.succAbove i : Fin (n + 1)) : ℕ) = if (i : ℕ) < p then (i : ℕ) else (i : ℕ) + 1 := by
  by_cases hlt : (i : ℕ) < p
  · rw [Fin.succAbove_of_castSucc_lt _ _ (Fin.lt_def.2 (by simpa using hlt)), if_pos hlt, Fin.val_castSucc]
  · rw [Fin.succAbove_of_le_castSucc _ _ (Fin.le_def.2 (by simpa using not_lt.1 hlt)), if_neg hlt,
      Fin.val_succ]

p2m_alias "P2MW.S_AlgebraicGeometry_OModulePresheaf_one_cup_and_cup_one.Fin.val_succAbove_ite" "Fin.val_succAbove_ite"
private theorem _root_.AlgebraicGeometry.Scheme.OrderedAffineCover.backFace_backFace (a b c ab bc n : ℕ) (hab : a + b = ab) (hbc : b + c = bc) (h₁ : ab + c = n)
    (h₂ : a + bc = n) (s : K.Idx n) :
    K.backFace b c bc hbc (K.backFace a bc n h₂ s) = K.backFace ab c n h₁ s := by
  apply Idx.ext'; intro m
  simp only [backFace_apply]
  refine congrArg s.1 (Fin.ext ?_); simp only [Fin.val_mk]; omega

p2m_export "AlgebraicGeometry.Scheme.OrderedAffineCover" "backFace_backFace"
private theorem _root_.AlgebraicGeometry.Scheme.OrderedAffineCover.backFace_self (b : ℕ) (h : 0 + b = b) (s : K.Idx b) : K.backFace 0 b b h s = s := by
  apply Idx.ext'; intro m
  simp only [backFace_apply]
  refine congrArg s.1 (Fin.ext ?_); simp only [Fin.val_mk]; omega

p2m_export "AlgebraicGeometry.Scheme.OrderedAffineCover" "backFace_self"
section Leibniz

variable (a b n : ℕ) (h : a + b = n) (s : K.Idx (n + 1))

private theorem _root_.AlgebraicGeometry.Scheme.OrderedAffineCover.frontFace_face_low (j : Fin (a + 1)) (hj : (j : ℕ) < n + 2) :
    K.frontFace a b n h (K.face s ⟨j, hj⟩)
      = K.face (K.frontFace (a + 1) b (n + 1) (by omega) s) (Fin.castSucc j) := by
  apply Idx.ext'; intro m
  simp only [frontFace_apply, face_apply]
  refine congrArg s.1 (Fin.ext ?_)
  simp only [Fin.val_succAbove_ite, Fin.val_castSucc]

p2m_export "AlgebraicGeometry.Scheme.OrderedAffineCover" "frontFace_face_low"
private theorem _root_.AlgebraicGeometry.Scheme.OrderedAffineCover.backFace_face_low (j : Fin (a + 1)) (hj : (j : ℕ) < n + 2) :
    K.backFace a b n h (K.face s ⟨j, hj⟩) = K.backFace (a + 1) b (n + 1) (by omega) s := by
  apply Idx.ext'; intro m
  simp only [backFace_apply, face_apply]
  refine congrArg s.1 (Fin.ext ?_)
  simp only [Fin.val_succAbove_ite]
  split_ifs <;> omega

p2m_export "AlgebraicGeometry.Scheme.OrderedAffineCover" "backFace_face_low"
private theorem _root_.AlgebraicGeometry.Scheme.OrderedAffineCover.frontFace_face_high (k : Fin (b + 1)) (hk : a + 1 + (k : ℕ) < n + 2) :
    K.frontFace a b n h (K.face s ⟨a + 1 + k, hk⟩) = K.frontFace a (b + 1) (n + 1) (by omega) s := by
  apply Idx.ext'; intro m
  simp only [frontFace_apply, face_apply]
  refine congrArg s.1 (Fin.ext ?_)
  simp only [Fin.val_succAbove_ite]
  split_ifs <;> omega

p2m_export "AlgebraicGeometry.Scheme.OrderedAffineCover" "frontFace_face_high"
private theorem _root_.AlgebraicGeometry.Scheme.OrderedAffineCover.backFace_face_high (k : Fin (b + 1)) (hk : a + 1 + (k : ℕ) < n + 2) :
    K.backFace a b n h (K.face s ⟨a + 1 + k, hk⟩)
      = K.face (K.backFace a (b + 1) (n + 1) (by omega) s) (Fin.succ k) := by
  apply Idx.ext'; intro m
  simp only [backFace_apply, face_apply]
  refine congrArg s.1 (Fin.ext ?_)
  simp only [Fin.val_succAbove_ite, Fin.val_succ]
  split_ifs <;> omega

p2m_export "AlgebraicGeometry.Scheme.OrderedAffineCover" "backFace_face_high"
private theorem _root_.AlgebraicGeometry.Scheme.OrderedAffineCover.frontFace_eq_face_last :
    K.frontFace a (b + 1) (n + 1) (by omega) s
      = K.face (K.frontFace (a + 1) b (n + 1) (by omega) s) (Fin.last (a + 1)) := by
  apply Idx.ext'; intro m
  simp only [frontFace_apply, face_apply, Fin.succAbove_last]
  rfl

p2m_export "AlgebraicGeometry.Scheme.OrderedAffineCover" "frontFace_eq_face_last"
private theorem _root_.AlgebraicGeometry.Scheme.OrderedAffineCover.backFace_eq_face_zero :
    K.backFace (a + 1) b (n + 1) (by omega) s
      = K.face (K.backFace a (b + 1) (n + 1) (by omega) s) 0 := by
  apply Idx.ext'; intro m
  simp only [backFace_apply, face_apply, Fin.succAbove_zero]
  refine congrArg s.1 (Fin.ext ?_)
  simp only [Fin.val_succ]
  omega

p2m_export "AlgebraicGeometry.Scheme.OrderedAffineCover" "backFace_eq_face_zero"
end Leibniz

end Scheme.OrderedAffineCover

namespace OModulePresheaf
p2m_export "AlgebraicGeometry.OModulePresheaf" "res_refl_apply res_res cochain d d_apply unit res res_smul obj cup"
p2m_open "AlgebraicGeometry.OModulePresheaf"

variable {R : Type u} [CommRing R] {V : Scheme.{u}} {π : V ⟶ Spec (.of R)}
variable (F : OModulePresheaf π) (K : V.OrderedAffineCover)

def urest {i : ℕ} (α : (unit π).cochain K i) (t : K.Idx i) {U : V.Opens} (h : U ≤ K.inter t) : Γ(V, U) :=
  (V.presheaf.map (homOfLE h).op).hom (α t)

private def _root_.AlgebraicGeometry.OModulePresheaf.rest {i : ℕ} (c : F.cochain K i) (t : K.Idx i) {U : V.Opens} (h : U ≤ K.inter t) : F.obj U :=
  F.res h (c t)

p2m_export "AlgebraicGeometry.OModulePresheaf" "rest"
private theorem _root_.AlgebraicGeometry.OModulePresheaf.rest_congr {i : ℕ} (c : F.cochain K i) {t t' : K.Idx i} (e : t = t') {U : V.Opens}
    (h : U ≤ K.inter t) (h' : U ≤ K.inter t') : F.rest K c t h = F.rest K c t' h' := by
  subst e; rfl

p2m_export "AlgebraicGeometry.OModulePresheaf" "rest_congr"
omit F in
theorem urest_self {i : ℕ} (α : (unit π).cochain K i) (t : K.Idx i) (h : K.inter t ≤ K.inter t) :
    urest K α t h = α t :=
  (unit π).res_refl_apply (K.inter t) (α t)

theorem rest_self {i : ℕ} (c : F.cochain K i) (t : K.Idx i) (h : K.inter t ≤ K.inter t) :
    F.rest K c t h = c t :=
  F.res_refl_apply (K.inter t) (c t)

omit F in
theorem map_urest {i : ℕ} (α : (unit π).cochain K i) (t : K.Idx i) {U U' : V.Opens} (h : U' ≤ K.inter t)
    (h' : U ≤ U') : (V.presheaf.map (homOfLE h').op).hom (urest K α t h) = urest K α t (h'.trans h) :=
  (unit π).res_res h' h (α t)

private theorem _root_.AlgebraicGeometry.OModulePresheaf.res_rest {i : ℕ} (c : F.cochain K i) (t : K.Idx i) {U U' : V.Opens} (h : U' ≤ K.inter t)
    (h' : U ≤ U') : F.res h' (F.rest K c t h) = F.rest K c t (h'.trans h) :=
  F.res_res h' h (c t)

p2m_export "AlgebraicGeometry.OModulePresheaf" "res_rest"
omit F in
theorem unit_rest_eq_urest {i : ℕ} (α : (unit π).cochain K i) (t : K.Idx i) {U : V.Opens} (h : U ≤ K.inter t) :
    (unit π).rest K α t h = urest K α t h := rfl

theorem res_urest_smul {U U' : V.Opens} (h' : U ≤ U') (x : Γ(V, U')) (m : F.obj U') :
    F.res h' (x • m) = (V.presheaf.map (homOfLE h').op).hom x • F.res h' m :=
  F.res_smul h' x m

theorem cup_apply_rest (a b n : ℕ) (h : a + b = n) (α : (unit π).cochain K a) (β : F.cochain K b)
    (s : K.Idx n) :
    F.cup K a b n h α β s
      = urest K α (K.frontFace a b n h s) (K.inter_le_inter_frontFace a b n h s)
          • F.rest K β (K.backFace a b n h s) (K.inter_le_inter_backFace a b n h s) := rfl

private theorem _root_.AlgebraicGeometry.OModulePresheaf.rest_cup (a b n : ℕ) (h : a + b = n) (α : (unit π).cochain K a) (β : F.cochain K b)
    (t : K.Idx n) {U : V.Opens} (h' : U ≤ K.inter t) :
    F.rest K (F.cup K a b n h α β) t h'
      = urest K α (K.frontFace a b n h t) (h'.trans (K.inter_le_inter_frontFace a b n h t))
          • F.rest K β (K.backFace a b n h t) (h'.trans (K.inter_le_inter_backFace a b n h t)) := by
  show F.res h' (F.cup K a b n h α β t) = _
  rw [cup_apply_rest, res_urest_smul, map_urest, res_rest]

p2m_export "AlgebraicGeometry.OModulePresheaf" "rest_cup"
private theorem _root_.AlgebraicGeometry.OModulePresheaf.rest_d {i : ℕ} (c : F.cochain K i) (t : K.Idx (i + 1)) {U : V.Opens} (h' : U ≤ K.inter t) :
    F.rest K (F.d K i c) t h'
      = ∑ j : Fin (i + 2), ((-1 : ℤ) ^ (j : ℕ)) • F.rest K c (K.face t j) (h'.trans (K.inter_le_inter_face t j)) := by
  show F.res h' (F.d K i c t) = _
  rw [d_apply, map_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [map_zsmul]; exact congrArg _ (F.res_rest K c _ _ h')

p2m_export "AlgebraicGeometry.OModulePresheaf" "rest_d"
omit F in
theorem urest_one (t : K.Idx 0) {U : V.Opens} (h : U ≤ K.inter t) :
    urest (π := π) K (fun s => (1 : Γ(V, K.inter s))) t h = 1 :=
  map_one (V.presheaf.map (homOfLE h).op).hom

omit F in
theorem urest_add {i : ℕ} (α α' : (unit π).cochain K i) (t : K.Idx i) {U : V.Opens} (h : U ≤ K.inter t) :
    urest K (α + α') t h = urest K α t h + urest K α' t h :=
  map_add (V.presheaf.map (homOfLE h).op).hom (α t) (α' t)

theorem rest_add {i : ℕ} (c c' : F.cochain K i) (t : K.Idx i) {U : V.Opens} (h : U ≤ K.inter t) :
    F.rest K (c + c') t h = F.rest K c t h + F.rest K c' t h :=
  map_add (F.res h) (c t) (c' t)

theorem rest_smul {i : ℕ} (r : R) (c : F.cochain K i) (t : K.Idx i) {U : V.Opens} (h : U ≤ K.inter t) :
    F.rest K (r • c) t h = r • F.rest K c t h :=
  map_smul (F.res h) r (c t)

section Bilinear

variable (a b n : ℕ) (h : a + b = n)

private theorem _root_.AlgebraicGeometry.OModulePresheaf.cup_add_left (α α' : (unit π).cochain K a) (β : F.cochain K b) :
    F.cup K a b n h (α + α') β = F.cup K a b n h α β + F.cup K a b n h α' β := by
  funext s
  simp only [Pi.add_apply, cup_apply_rest, urest_add, add_smul]

p2m_export "AlgebraicGeometry.OModulePresheaf" "cup_add_left"
private theorem _root_.AlgebraicGeometry.OModulePresheaf.cup_add_right (α : (unit π).cochain K a) (β β' : F.cochain K b) :
    F.cup K a b n h α (β + β') = F.cup K a b n h α β + F.cup K a b n h α β' := by
  funext s
  simp only [Pi.add_apply, cup_apply_rest, rest_add, smul_add]

p2m_export "AlgebraicGeometry.OModulePresheaf" "cup_add_right"
private theorem _root_.AlgebraicGeometry.OModulePresheaf.cup_smul_left (r : R) (α : (unit π).cochain K a) (β : F.cochain K b) :
    F.cup K a b n h (r • α) β = r • F.cup K a b n h α β := by
  funext s
  letI := Scheme.TwoAffineOpenCover.algebraOfHom π (K.inter s)
  have e : urest K (r • α) (K.frontFace a b n h s) (K.inter_le_inter_frontFace a b n h s)
      = r • urest K α (K.frontFace a b n h s) (K.inter_le_inter_frontFace a b n h s) :=
    map_smul ((unit π).res (K.inter_le_inter_frontFace a b n h s)) r (α _)
  simp only [Pi.smul_apply, cup_apply_rest]
  rw [e, smul_assoc]

p2m_export "AlgebraicGeometry.OModulePresheaf" "cup_smul_left"
private theorem _root_.AlgebraicGeometry.OModulePresheaf.cup_smul_right (r : R) (α : (unit π).cochain K a) (β : F.cochain K b) :
    F.cup K a b n h α (r • β) = r • F.cup K a b n h α β := by
  funext s
  letI := Scheme.TwoAffineOpenCover.algebraOfHom π (K.inter s)
  simp only [Pi.smul_apply, cup_apply_rest, rest_smul]
  exact smul_algebra_smul_comm r _ _

p2m_export "AlgebraicGeometry.OModulePresheaf" "cup_smul_right"

private def _root_.AlgebraicGeometry.OModulePresheaf.cupₗ : (unit π).cochain K a →ₗ[R] F.cochain K b →ₗ[R] F.cochain K n :=
  LinearMap.mk₂ R (F.cup K a b n h) (F.cup_add_left K a b n h) (F.cup_smul_left K a b n h)
    (F.cup_add_right K a b n h) (F.cup_smul_right K a b n h)

p2m_export "AlgebraicGeometry.OModulePresheaf" "cupₗ"
end Bilinear

end OModulePresheaf

namespace OModulePresheaf
p2m_export "AlgebraicGeometry.OModulePresheaf" "res_refl_apply res_res cochain d d_apply unit res res_smul obj cup"
p2m_open "AlgebraicGeometry.OModulePresheaf"

variable {R : Type u} [CommRing R] {V : Scheme.{u}} {π : V ⟶ Spec (.of R)}
variable (F : OModulePresheaf π) (K : V.OrderedAffineCover)

private theorem _root_.AlgebraicGeometry.OModulePresheaf.one_cup (b : ℕ) (h : 0 + b = b) (β : F.cochain K b) :
    F.cup K 0 b b h (fun s => (1 : Γ(V, K.inter s))) β = β := by
  funext s
  rw [cup_apply_rest, urest_one, one_smul, F.rest_congr K β (K.backFace_self b h s) _ le_rfl, rest_self]

p2m_export "AlgebraicGeometry.OModulePresheaf" "one_cup"
omit F in
theorem cup_one (a : ℕ) (h : a + 0 = a) (α : (unit π).cochain K a) :
    (unit π).cup K a 0 a h α (fun s => (1 : Γ(V, K.inter s))) = α := by
  funext s
  rw [cup_apply_rest, unit_rest_eq_urest, urest_one]
  show urest K α (K.frontFace a 0 a h s) (K.inter_le_inter_frontFace a 0 a h s) * 1 = α s
  rw [mul_one]
  exact urest_self K α s _

private theorem _root_.AlgebraicGeometry.OModulePresheaf.one_cup_and_cup_one' :
    (∀ (b : ℕ) (β : F.cochain K b),
        F.cup K 0 b b (Nat.zero_add b) (fun s => (1 : Γ(V, K.inter s))) β = β) ∧
      (∀ (a : ℕ) (α : (unit π).cochain K a),
        (unit π).cup K a 0 a (Nat.add_zero a) α (fun s => (1 : Γ(V, K.inter s))) = α) :=
  ⟨fun b β => F.one_cup K b _ β, fun a α => cup_one K a _ α⟩

p2m_export "AlgebraicGeometry.OModulePresheaf" "one_cup_and_cup_one'"

omit F K in
private theorem zsmul_smul_zsmul {A M : Type*} [CommRing A] [AddCommGroup M] [Module A M]
    (z z' : ℤ) (x : A) (m : M) : z • (x • (z' • m)) = (z * z') • (x • m) := by
  rw [smul_comm x z' m, smul_smul]

omit F K in
private theorem _root_.Fin.sum_univ_split_low_high {M : Type*} [AddCommMonoid M] (a b n : ℕ)
    (e : (a + 1) + (b + 1) = n + 2) (f : Fin (n + 2) → M) :
    ∑ j, f j = ∑ j : Fin (a + 1), f ⟨j, by omega⟩ + ∑ k : Fin (b + 1), f ⟨a + 1 + k, by omega⟩ := by
  rw [← Equiv.sum_comp (finCongr e), Fin.sum_univ_add]
  rfl

p2m_alias "P2MW.S_AlgebraicGeometry_OModulePresheaf_one_cup_and_cup_one.Fin.sum_univ_split_low_high" "Fin.sum_univ_split_low_high"
end OModulePresheaf

end AlgebraicGeometry

p2m_open "CategoryTheory AlgebraicGeometry P2MW.S_AlgebraicGeometry_OModulePresheaf_one_cup_and_cup_one.AlgebraicGeometry"

theorem solution
    {R : Type u} [CommRing R] {V : Scheme.{u}} {π : V ⟶ Spec (CommRingCat.of R)} (F : OModulePresheaf π)
    (𝒦 : V.OrderedAffineCover) :
    (∀ (b : ℕ) (β : F.cochain 𝒦 b),
        F.cup 𝒦 0 b b (Nat.zero_add b) (fun s => (1 : Γ(V, 𝒦.inter s))) β = β) ∧
      (∀ (a : ℕ) (α : (OModulePresheaf.unit π).cochain 𝒦 a),
        (OModulePresheaf.unit π).cup 𝒦 a 0 a (Nat.add_zero a) α (fun s => (1 : Γ(V, 𝒦.inter s))) = α) := by
  exact F.one_cup_and_cup_one' 𝒦
