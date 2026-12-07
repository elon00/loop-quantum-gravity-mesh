import LeanVerify.Security
namespace LeanVerify
theorem loop_quantum_gravity_mesh_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : loop_quantum_gravity_meshMint st amt val = some st') :
    st'.totalSupply <= loop_quantum_gravity_meshMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold loop_quantum_gravity_meshMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem loop_quantum_gravity_mesh_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : loop_quantum_gravity_meshMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold loop_quantum_gravity_meshMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
