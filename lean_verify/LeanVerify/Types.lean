-- Grounded in bytex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bytexUnitCostWei : Nat := 1
def bytexMaxCap : Nat := 10000
def bytexDecimals : Nat := 9
inductive BytexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
