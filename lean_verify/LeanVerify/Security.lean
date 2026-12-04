import LeanVerify.Invariants
namespace LeanVerify
theorem flee_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fleeMint st amt val = none := by
  simp [fleeMint, hLock]

theorem flee_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fleeUnitCostWei) : fleeMint st amt val = none := by
  unfold fleeMint
  simp [Nat.not_le_of_lt hUnder]

theorem flee_zero_owner_rejected (st : ContractState) :
    fleeAcceptOwner st 0 = none := by
  simp [fleeAcceptOwner]
end LeanVerify
