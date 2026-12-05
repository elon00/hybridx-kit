import LeanVerify.Transitions
namespace LeanVerify
def hybridx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hybridx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
