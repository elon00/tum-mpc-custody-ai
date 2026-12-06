-- Grounded in tum-mpc-custody-ai (contracts/TUMMPCProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def tum_mpc_custody_aiUnitCostWei : Nat := 100000
def tum_mpc_custody_aiMaxCap : Nat := 10000
def tum_mpc_custody_aiDecimals : Nat := 9
inductive TumMpcCustodyAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
