-- Grounded in relaypor-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def relaypor_runUnitCostWei : Nat := 100000
def relaypor_runMaxCap : Nat := 10000
def relaypor_runDecimals : Nat := 18
inductive RelayporRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
