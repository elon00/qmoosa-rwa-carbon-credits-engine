import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_rwa_carbon_credits_engineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_rwa_carbon_credits_engineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
