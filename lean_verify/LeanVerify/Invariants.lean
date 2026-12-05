import LeanVerify.Transitions
namespace LeanVerify
def guardian_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= guardian_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
