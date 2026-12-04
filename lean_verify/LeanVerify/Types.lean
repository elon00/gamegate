-- Grounded in gamegate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gamegateUnitCostWei : Nat := 100000
def gamegateMaxCap : Nat := 10000
def gamegateDecimals : Nat := 18
inductive GamegateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
