import LeanVerify.Transitions
namespace LeanVerify
def payposSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= payposMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
