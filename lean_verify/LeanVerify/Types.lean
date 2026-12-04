-- Grounded in reapx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def reapxUnitCostWei : Nat := 1
def reapxMaxCap : Nat := 10000
def reapxDecimals : Nat := 9
inductive ReapxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
