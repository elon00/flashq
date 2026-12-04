import LeanVerify.Invariants
namespace LeanVerify
theorem flashq_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : flashqMint st amt val = none := by
  simp [flashqMint, hLock]

theorem flashq_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * flashqUnitCostWei) : flashqMint st amt val = none := by
  unfold flashqMint
  simp [Nat.not_le_of_lt hUnder]

theorem flashq_zero_owner_rejected (st : ContractState) :
    flashqAcceptOwner st 0 = none := by
  simp [flashqAcceptOwner]
end LeanVerify
