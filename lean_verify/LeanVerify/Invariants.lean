import LeanVerify.Transitions
namespace LeanVerify
def bell_inequality_verifierSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bell_inequality_verifierMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
