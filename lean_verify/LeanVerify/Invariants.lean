import LeanVerify.Transitions
namespace LeanVerify
def tum_mpc_custody_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tum_mpc_custody_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
