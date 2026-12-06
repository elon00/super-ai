-- Grounded in super-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def super_aiUnitCostWei : Nat := 1
def super_aiMaxCap : Nat := 10000
def super_aiDecimals : Nat := 9
inductive SuperAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
