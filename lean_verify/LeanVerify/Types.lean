-- Grounded in flashq (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def flashqUnitCostWei : Nat := 100000
def flashqMaxCap : Nat := 10000
def flashqDecimals : Nat := 18
inductive FlashqErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
