import LeanVerify.Correctness
namespace LeanVerify
def albatross_long_distance_relayInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (albatross_long_distance_relayMint albatross_long_distance_relayInit 2 (2 * albatross_long_distance_relayUnitCostWei)).isSome = true := by decide
example : albatross_long_distance_relayMint { albatross_long_distance_relayInit with locked := 2 } 1 albatross_long_distance_relayUnitCostWei = none := by decide
example : albatross_long_distance_relayAcceptOwner albatross_long_distance_relayInit 0 = none := by decide
end LeanVerify
