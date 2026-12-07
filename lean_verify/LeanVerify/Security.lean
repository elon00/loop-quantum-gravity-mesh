import LeanVerify.Invariants
namespace LeanVerify
theorem loop_quantum_gravity_mesh_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : loop_quantum_gravity_meshMint st amt val = none := by
  simp [loop_quantum_gravity_meshMint, hLock]

theorem loop_quantum_gravity_mesh_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * loop_quantum_gravity_meshUnitCostWei) : loop_quantum_gravity_meshMint st amt val = none := by
  unfold loop_quantum_gravity_meshMint
  simp [Nat.not_le_of_lt hUnder]

theorem loop_quantum_gravity_mesh_zero_owner_rejected (st : ContractState) :
    loop_quantum_gravity_meshAcceptOwner st 0 = none := by
  simp [loop_quantum_gravity_meshAcceptOwner]
end LeanVerify
