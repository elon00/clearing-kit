-- Grounded in clearing-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def clearing_kitUnitCostWei : Nat := 100000
def clearing_kitMaxCap : Nat := 10000
def clearing_kitDecimals : Nat := 18
inductive ClearingKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
