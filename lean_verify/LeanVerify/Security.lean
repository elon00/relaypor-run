import LeanVerify.Invariants
namespace LeanVerify
theorem relaypor_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : relaypor_runMint st amt val = none := by
  simp [relaypor_runMint, hLock]

theorem relaypor_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * relaypor_runUnitCostWei) : relaypor_runMint st amt val = none := by
  unfold relaypor_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem relaypor_run_zero_owner_rejected (st : ContractState) :
    relaypor_runAcceptOwner st 0 = none := by
  simp [relaypor_runAcceptOwner]
end LeanVerify
