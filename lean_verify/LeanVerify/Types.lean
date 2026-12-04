-- Grounded in paypos (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def payposUnitCostWei : Nat := 100000
def payposMaxCap : Nat := 10000
def payposDecimals : Nat := 18
inductive PayposErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
