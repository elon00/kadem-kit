-- Grounded in kadem-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def kadem_kitUnitCostWei : Nat := 100000
def kadem_kitMaxCap : Nat := 10000
def kadem_kitDecimals : Nat := 18
inductive KademKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
