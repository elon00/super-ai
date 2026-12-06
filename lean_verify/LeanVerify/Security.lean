import LeanVerify.Invariants
namespace LeanVerify
theorem super_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : super_aiMint st amt val = none := by
  simp [super_aiMint, hLock]

theorem super_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * super_aiUnitCostWei) : super_aiMint st amt val = none := by
  unfold super_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem super_ai_zero_owner_rejected (st : ContractState) :
    super_aiAcceptOwner st 0 = none := by
  simp [super_aiAcceptOwner]
end LeanVerify
