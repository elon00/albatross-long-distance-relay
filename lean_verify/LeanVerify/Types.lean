-- Grounded in albatross-long-distance-relay (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def albatross_long_distance_relayUnitCostWei : Nat := 100000
def albatross_long_distance_relayMaxCap : Nat := 10000
def albatross_long_distance_relayDecimals : Nat := 18
inductive AlbatrossLongDistanceRelayErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
