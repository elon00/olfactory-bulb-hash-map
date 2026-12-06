-- Grounded in olfactory-bulb-hash-map (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def olfactory_bulb_hash_mapUnitCostWei : Nat := 100000
def olfactory_bulb_hash_mapMaxCap : Nat := 10000
def olfactory_bulb_hash_mapDecimals : Nat := 18
inductive OlfactoryBulbHashMapErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
