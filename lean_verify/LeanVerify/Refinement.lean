import LeanVerify.Correctness
namespace LeanVerify
def loop_quantum_gravity_meshInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (loop_quantum_gravity_meshMint loop_quantum_gravity_meshInit 2 (2 * loop_quantum_gravity_meshUnitCostWei)).isSome = true := by decide
example : loop_quantum_gravity_meshMint { loop_quantum_gravity_meshInit with locked := 2 } 1 loop_quantum_gravity_meshUnitCostWei = none := by decide
example : loop_quantum_gravity_meshAcceptOwner loop_quantum_gravity_meshInit 0 = none := by decide
end LeanVerify
