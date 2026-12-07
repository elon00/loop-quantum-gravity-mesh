import LeanVerify.State
namespace LeanVerify
def loop_quantum_gravity_meshMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * loop_quantum_gravity_meshUnitCostWei then none
  else if st.totalSupply + amount > loop_quantum_gravity_meshMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def loop_quantum_gravity_meshAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
