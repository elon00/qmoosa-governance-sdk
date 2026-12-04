import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_governance_sdkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_governance_sdkMint qmoosa_governance_sdkInit 2 (2 * qmoosa_governance_sdkUnitCostWei)).isSome = true := by decide
example : qmoosa_governance_sdkMint { qmoosa_governance_sdkInit with locked := 2 } 1 qmoosa_governance_sdkUnitCostWei = none := by decide
example : qmoosa_governance_sdkAcceptOwner qmoosa_governance_sdkInit 0 = none := by decide
end LeanVerify
