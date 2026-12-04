import LeanVerify.Transitions
namespace LeanVerify
def quantaiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= quantaiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
