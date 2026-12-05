-- Grounded in tesla (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def teslaUnitCostWei : Nat := 1
def teslaMaxCap : Nat := 10000
def teslaDecimals : Nat := 9
inductive TeslaErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
