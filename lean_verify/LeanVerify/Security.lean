import LeanVerify.Invariants
namespace LeanVerify
theorem tum_mpc_custody_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tum_mpc_custody_aiMint st amt val = none := by
  simp [tum_mpc_custody_aiMint, hLock]

theorem tum_mpc_custody_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tum_mpc_custody_aiUnitCostWei) : tum_mpc_custody_aiMint st amt val = none := by
  unfold tum_mpc_custody_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem tum_mpc_custody_ai_zero_owner_rejected (st : ContractState) :
    tum_mpc_custody_aiAcceptOwner st 0 = none := by
  simp [tum_mpc_custody_aiAcceptOwner]
end LeanVerify
