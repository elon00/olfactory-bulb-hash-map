import LeanVerify.Security
namespace LeanVerify
theorem olfactory_bulb_hash_map_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : olfactory_bulb_hash_mapMint st amt val = some st') :
    st'.totalSupply <= olfactory_bulb_hash_mapMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold olfactory_bulb_hash_mapMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem olfactory_bulb_hash_map_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : olfactory_bulb_hash_mapMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold olfactory_bulb_hash_mapMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
