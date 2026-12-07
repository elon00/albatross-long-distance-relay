import LeanVerify.Invariants
namespace LeanVerify
theorem albatross_long_distance_relay_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : albatross_long_distance_relayMint st amt val = none := by
  simp [albatross_long_distance_relayMint, hLock]

theorem albatross_long_distance_relay_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * albatross_long_distance_relayUnitCostWei) : albatross_long_distance_relayMint st amt val = none := by
  unfold albatross_long_distance_relayMint
  simp [Nat.not_le_of_lt hUnder]

theorem albatross_long_distance_relay_zero_owner_rejected (st : ContractState) :
    albatross_long_distance_relayAcceptOwner st 0 = none := by
  simp [albatross_long_distance_relayAcceptOwner]
end LeanVerify
