import LeanVerify.Correctness
namespace LeanVerify
def relaypor_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (relaypor_runMint relaypor_runInit 2 (2 * relaypor_runUnitCostWei)).isSome = true := by decide
example : relaypor_runMint { relaypor_runInit with locked := 2 } 1 relaypor_runUnitCostWei = none := by decide
example : relaypor_runAcceptOwner relaypor_runInit 0 = none := by decide
end LeanVerify
