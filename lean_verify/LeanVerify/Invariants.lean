import LeanVerify.Transitions
namespace LeanVerify
def relaypor_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= relaypor_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
