import LeanVerify.Transitions
namespace LeanVerify
def albatross_long_distance_relaySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= albatross_long_distance_relayMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
