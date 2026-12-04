import LeanVerify.Transitions
namespace LeanVerify
def flashqSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= flashqMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
