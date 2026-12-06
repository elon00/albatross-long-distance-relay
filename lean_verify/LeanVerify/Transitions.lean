import LeanVerify.State
namespace LeanVerify
def albatross_long_distance_relayMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * albatross_long_distance_relayUnitCostWei then none
  else if st.totalSupply + amount > albatross_long_distance_relayMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def albatross_long_distance_relayAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
