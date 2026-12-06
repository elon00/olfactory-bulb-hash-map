import LeanVerify.Correctness
namespace LeanVerify
def olfactory_bulb_hash_mapInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (olfactory_bulb_hash_mapMint olfactory_bulb_hash_mapInit 2 (2 * olfactory_bulb_hash_mapUnitCostWei)).isSome = true := by decide
example : olfactory_bulb_hash_mapMint { olfactory_bulb_hash_mapInit with locked := 2 } 1 olfactory_bulb_hash_mapUnitCostWei = none := by decide
example : olfactory_bulb_hash_mapAcceptOwner olfactory_bulb_hash_mapInit 0 = none := by decide
end LeanVerify
