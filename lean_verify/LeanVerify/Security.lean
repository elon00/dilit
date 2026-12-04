import LeanVerify.Invariants
namespace LeanVerify
theorem dilit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dilitMint st amt val = none := by
  simp [dilitMint, hLock]

theorem dilit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dilitUnitCostWei) : dilitMint st amt val = none := by
  unfold dilitMint
  simp [Nat.not_le_of_lt hUnder]

theorem dilit_zero_owner_rejected (st : ContractState) :
    dilitAcceptOwner st 0 = none := by
  simp [dilitAcceptOwner]
end LeanVerify
