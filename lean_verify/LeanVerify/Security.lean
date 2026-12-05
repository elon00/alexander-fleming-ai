import LeanVerify.Invariants
namespace LeanVerify
theorem alexander_fleming_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : alexander_fleming_aiMint st amt val = none := by
  simp [alexander_fleming_aiMint, hLock]

theorem alexander_fleming_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * alexander_fleming_aiUnitCostWei) : alexander_fleming_aiMint st amt val = none := by
  unfold alexander_fleming_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem alexander_fleming_ai_zero_owner_rejected (st : ContractState) :
    alexander_fleming_aiAcceptOwner st 0 = none := by
  simp [alexander_fleming_aiAcceptOwner]
end LeanVerify
