-- Grounded in loop-quantum-gravity-mesh (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def loop_quantum_gravity_meshUnitCostWei : Nat := 100000
def loop_quantum_gravity_meshMaxCap : Nat := 10000
def loop_quantum_gravity_meshDecimals : Nat := 18
inductive LoopQuantumGravityMeshErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
