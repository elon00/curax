-- Grounded in curax (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def curaxUnitCostWei : Nat := 1
def curaxMaxCap : Nat := 10000
def curaxDecimals : Nat := 9
inductive CuraxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
