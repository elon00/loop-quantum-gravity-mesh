import LeanVerify.Transitions
namespace LeanVerify
def loop_quantum_gravity_meshSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= loop_quantum_gravity_meshMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
