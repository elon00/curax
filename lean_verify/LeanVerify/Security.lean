import LeanVerify.Invariants
namespace LeanVerify
theorem curax_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : curaxMint st amt val = none := by
  simp [curaxMint, hLock]

theorem curax_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * curaxUnitCostWei) : curaxMint st amt val = none := by
  unfold curaxMint
  simp [Nat.not_le_of_lt hUnder]

theorem curax_zero_owner_rejected (st : ContractState) :
    curaxAcceptOwner st 0 = none := by
  simp [curaxAcceptOwner]
end LeanVerify
