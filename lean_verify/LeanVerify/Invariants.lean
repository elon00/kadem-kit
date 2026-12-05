import LeanVerify.Transitions
namespace LeanVerify
def kadem_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kadem_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
