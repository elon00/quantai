-- Grounded in quantai (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def quantaiUnitCostWei : Nat := 1
def quantaiMaxCap : Nat := 10000
def quantaiDecimals : Nat := 9
inductive QuantaiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
