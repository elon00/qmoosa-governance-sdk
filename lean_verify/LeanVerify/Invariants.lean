import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_governance_sdkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_governance_sdkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
