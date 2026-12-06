import LeanVerify.Correctness
namespace LeanVerify
def tum_mpc_custody_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tum_mpc_custody_aiMint tum_mpc_custody_aiInit 2 (2 * tum_mpc_custody_aiUnitCostWei)).isSome = true := by decide
example : tum_mpc_custody_aiMint { tum_mpc_custody_aiInit with locked := 2 } 1 tum_mpc_custody_aiUnitCostWei = none := by decide
example : tum_mpc_custody_aiAcceptOwner tum_mpc_custody_aiInit 0 = none := by decide
end LeanVerify
