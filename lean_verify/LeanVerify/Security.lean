import LeanVerify.Invariants
namespace LeanVerify
theorem mirage_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mirage_lensMint st amt val = none := by
  simp [mirage_lensMint, hLock]

theorem mirage_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mirage_lensUnitCostWei) : mirage_lensMint st amt val = none := by
  unfold mirage_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem mirage_lens_zero_owner_rejected (st : ContractState) :
    mirage_lensAcceptOwner st 0 = none := by
  simp [mirage_lensAcceptOwner]
end LeanVerify
