module
public import Definitions.Def_LocalLanglands_HeckeCosetLocal
public import P2M.Util
public import P2M.Sol.S_LocalGL2_existsUnique_mem_doubleCoset_zpow
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open LocalGL2 HeckePair
theorem LocalGL2.existsUnique_mem_doubleCoset_zpow
    {R : Type*} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
    (ϖ : R) (hϖ0 : algebraMap R K ϖ ≠ 0) (hϖ : Irreducible ϖ) (g : GL (Fin 2) K) :
    ∃! p : ℤ × ℤ, p.1 ≤ p.2 ∧
      g ∈ doubleCoset (integralSubgroup R K) (diagPi ϖ hϖ0 ^ p.1 * localRepInf ϖ hϖ0 ^ p.2) := by p2m_exact_reverting @_root_.P2MW.S_LocalGL2_existsUnique_mem_doubleCoset_zpow.solution
