-- Grounded in zkhom-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zkhom_runUnitCostWei : Nat := 100000
def zkhom_runMaxCap : Nat := 10000
def zkhom_runDecimals : Nat := 18
inductive ZkhomRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
