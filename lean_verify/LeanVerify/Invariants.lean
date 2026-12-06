import LeanVerify.Transitions
namespace LeanVerify
def wormhole_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wormhole_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
