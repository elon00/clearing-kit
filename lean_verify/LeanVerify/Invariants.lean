import LeanVerify.Transitions
namespace LeanVerify
def clearing_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= clearing_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
