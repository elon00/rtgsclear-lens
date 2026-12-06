import LeanVerify.Invariants
namespace LeanVerify
theorem rtgsclear_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rtgsclear_lensMint st amt val = none := by
  simp [rtgsclear_lensMint, hLock]

theorem rtgsclear_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rtgsclear_lensUnitCostWei) : rtgsclear_lensMint st amt val = none := by
  unfold rtgsclear_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem rtgsclear_lens_zero_owner_rejected (st : ContractState) :
    rtgsclear_lensAcceptOwner st 0 = none := by
  simp [rtgsclear_lensAcceptOwner]
end LeanVerify
