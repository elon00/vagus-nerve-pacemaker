import LeanVerify.Transitions
namespace LeanVerify
def vagus_nerve_pacemakerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= vagus_nerve_pacemakerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
