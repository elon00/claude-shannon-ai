import LeanVerify.Invariants
namespace LeanVerify
theorem claude_shannon_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : claude_shannon_aiMint st amt val = none := by
  simp [claude_shannon_aiMint, hLock]

theorem claude_shannon_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * claude_shannon_aiUnitCostWei) : claude_shannon_aiMint st amt val = none := by
  unfold claude_shannon_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem claude_shannon_ai_zero_owner_rejected (st : ContractState) :
    claude_shannon_aiAcceptOwner st 0 = none := by
  simp [claude_shannon_aiAcceptOwner]
end LeanVerify
