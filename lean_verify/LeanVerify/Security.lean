import LeanVerify.Invariants
namespace LeanVerify
theorem gamegate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gamegateMint st amt val = none := by
  simp [gamegateMint, hLock]

theorem gamegate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gamegateUnitCostWei) : gamegateMint st amt val = none := by
  unfold gamegateMint
  simp [Nat.not_le_of_lt hUnder]

theorem gamegate_zero_owner_rejected (st : ContractState) :
    gamegateAcceptOwner st 0 = none := by
  simp [gamegateAcceptOwner]
end LeanVerify
