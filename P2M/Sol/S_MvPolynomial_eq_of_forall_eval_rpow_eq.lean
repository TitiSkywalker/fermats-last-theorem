module
public import Mathlib
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_MvPolynomial_eq_of_forall_eval_rpow_eq

set_option autoImplicit false

namespace MvPolynomial
p2m_export "MvPolynomial" "X funext_set R ext C eval"
p2m_open "MvPolynomial"

end MvPolynomial

