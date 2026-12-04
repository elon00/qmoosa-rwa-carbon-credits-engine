import LeanVerify.State
namespace LeanVerify
def qmoosa_rwa_carbon_credits_engineMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * qmoosa_rwa_carbon_credits_engineUnitCostWei then none
  else if st.totalSupply + amount > qmoosa_rwa_carbon_credits_engineMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def qmoosa_rwa_carbon_credits_engineAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
