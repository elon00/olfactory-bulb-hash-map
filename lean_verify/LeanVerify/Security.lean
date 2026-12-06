import LeanVerify.Invariants
namespace LeanVerify
theorem olfactory_bulb_hash_map_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : olfactory_bulb_hash_mapMint st amt val = none := by
  simp [olfactory_bulb_hash_mapMint, hLock]

theorem olfactory_bulb_hash_map_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * olfactory_bulb_hash_mapUnitCostWei) : olfactory_bulb_hash_mapMint st amt val = none := by
  unfold olfactory_bulb_hash_mapMint
  simp [Nat.not_le_of_lt hUnder]

theorem olfactory_bulb_hash_map_zero_owner_rejected (st : ContractState) :
    olfactory_bulb_hash_mapAcceptOwner st 0 = none := by
  simp [olfactory_bulb_hash_mapAcceptOwner]
end LeanVerify
