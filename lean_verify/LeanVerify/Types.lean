-- Grounded in dilit (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dilitUnitCostWei : Nat := 1
def dilitMaxCap : Nat := 10000
def dilitDecimals : Nat := 9
inductive DilitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
