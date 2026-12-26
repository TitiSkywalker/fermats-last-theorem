module
public import Mathlib
public import Definitions.Def_CuspidalType_IsCuspidalOfType
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspidalType_torus_unitsMap_algebraMap

set_option autoImplicit false

p2m_open "Polynomial CuspidalType P2MW.S_CuspidalType_torus_unitsMap_algebraMap.CuspidalType"

namespace CuspidalType
p2m_export "CuspidalType" "GL2 scalarElem quadBasis torus"
namespace TorusAPI
p2m_open "CuspidalType"

variable (q : ℕ) [Fact q.Prime]

theorem coe_torus (α : (GaloisField q 2)ˣ) :
    ((torus q α : GL2 q) : Matrix (Fin 2) (Fin 2) (ZMod q)) =
      LinearMap.toMatrix (quadBasis q) (quadBasis q) (Algebra.lmul (ZMod q) (GaloisField q 2) (α : GaloisField q 2)) :=
  rfl

theorem coe_scalarElem (c : (ZMod q)ˣ) :
    ((scalarElem q c : GL2 q) : Matrix (Fin 2) (Fin 2) (ZMod q)) = Matrix.scalar (Fin 2) (c : ZMod q) :=
  rfl

theorem toMatrix_lmul_algebraMap (c : ZMod q) :
    LinearMap.toMatrix (quadBasis q) (quadBasis q)
        (Algebra.lmul (ZMod q) (GaloisField q 2) (algebraMap (ZMod q) (GaloisField q 2) c)) =
      Matrix.scalar (Fin 2) c := by
  ext i j
  rw [LinearMap.toMatrix_apply]
  change (quadBasis q).repr (algebraMap (ZMod q) (GaloisField q 2) c * (quadBasis q) j) i = _
  rw [← Algebra.smul_def, map_smul, Module.Basis.repr_self, Finsupp.smul_apply, Finsupp.single_apply,
    Matrix.scalar_apply, Matrix.diagonal_apply]
  by_cases h : i = j
  · subst h; simp
  · rw [if_neg (Ne.symm h), if_neg h, smul_zero]

theorem torus_unitsMap_algebraMap (c : (ZMod q)ˣ) :
    torus q (Units.map (algebraMap (ZMod q) (GaloisField q 2)).toMonoidHom c) = scalarElem q c := by
  apply Units.ext
  rw [coe_torus, coe_scalarElem]
  exact toMatrix_lmul_algebraMap q (c : ZMod q)

variable {q}

end CuspidalType.TorusAPI

theorem solution (q : ℕ) [Fact q.Prime] (c : (ZMod q)ˣ) :
    torus q (Units.map (algebraMap (ZMod q) (GaloisField q 2)).toMonoidHom c) = scalarElem q c :=
  CuspidalType.TorusAPI.torus_unitsMap_algebraMap q c
