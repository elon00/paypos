import LeanVerify.Invariants
namespace LeanVerify
theorem paypos_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : payposMint st amt val = none := by
  simp [payposMint, hLock]

theorem paypos_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * payposUnitCostWei) : payposMint st amt val = none := by
  unfold payposMint
  simp [Nat.not_le_of_lt hUnder]

theorem paypos_zero_owner_rejected (st : ContractState) :
    payposAcceptOwner st 0 = none := by
  simp [payposAcceptOwner]
end LeanVerify
