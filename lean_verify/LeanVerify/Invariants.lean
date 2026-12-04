import LeanVerify.Transitions
namespace LeanVerify
def niobSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= niobMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
