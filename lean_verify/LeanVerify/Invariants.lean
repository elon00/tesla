import LeanVerify.Transitions
namespace LeanVerify
def teslaSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= teslaMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
