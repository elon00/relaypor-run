import LeanVerify.Security
namespace LeanVerify
theorem relaypor_run_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : relaypor_runMint st amt val = some st') :
    st'.totalSupply <= relaypor_runMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold relaypor_runMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem relaypor_run_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : relaypor_runMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold relaypor_runMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
