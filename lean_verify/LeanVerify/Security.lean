import LeanVerify.Invariants
namespace LeanVerify
theorem reapx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : reapxMint st amt val = none := by
  simp [reapxMint, hLock]

theorem reapx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * reapxUnitCostWei) : reapxMint st amt val = none := by
  unfold reapxMint
  simp [Nat.not_le_of_lt hUnder]

theorem reapx_zero_owner_rejected (st : ContractState) :
    reapxAcceptOwner st 0 = none := by
  simp [reapxAcceptOwner]
end LeanVerify
