-- Grounded in claude-shannon-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def claude_shannon_aiUnitCostWei : Nat := 1
def claude_shannon_aiMaxCap : Nat := 10000
def claude_shannon_aiDecimals : Nat := 9
inductive ClaudeShannonAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
