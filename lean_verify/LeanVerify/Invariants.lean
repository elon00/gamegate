import LeanVerify.Transitions
namespace LeanVerify
def gamegateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gamegateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
