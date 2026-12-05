import LeanVerify.Transitions
namespace LeanVerify
def claude_shannon_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= claude_shannon_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
