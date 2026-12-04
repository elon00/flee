-- Grounded in flee (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fleeUnitCostWei : Nat := 1
def fleeMaxCap : Nat := 10000
def fleeDecimals : Nat := 9
inductive FleeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
