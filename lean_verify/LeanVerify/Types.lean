-- Grounded in qmoosa-governance-sdk (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_governance_sdkUnitCostWei : Nat := 100000
def qmoosa_governance_sdkMaxCap : Nat := 10000
def qmoosa_governance_sdkDecimals : Nat := 18
inductive QmoosaGovernanceSdkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
