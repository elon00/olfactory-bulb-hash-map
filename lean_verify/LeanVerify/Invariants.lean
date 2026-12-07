import LeanVerify.Transitions
namespace LeanVerify
def olfactory_bulb_hash_mapSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= olfactory_bulb_hash_mapMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
