import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_governance_sdk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_governance_sdkMint st amt val = none := by
  simp [qmoosa_governance_sdkMint, hLock]

theorem qmoosa_governance_sdk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_governance_sdkUnitCostWei) : qmoosa_governance_sdkMint st amt val = none := by
  unfold qmoosa_governance_sdkMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_governance_sdk_zero_owner_rejected (st : ContractState) :
    qmoosa_governance_sdkAcceptOwner st 0 = none := by
  simp [qmoosa_governance_sdkAcceptOwner]
end LeanVerify
